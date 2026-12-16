import Mathlib

/- A 4 by 7 by 7 witness found by placing four 13-point layers.
   This checks a lower bound only. Each planar determinant is compared
   using natural numbers, avoiding signed subtraction in the computation. -/
namespace Box52
set_option maxHeartbeats 10000000
set_option maxRecDepth 8000
abbrev P := ℕ × ℕ × ℕ

def points : List P := [
  (0, 0, 1), (0, 0, 3), (0, 1, 3), (0, 1, 5), (0, 2, 0),
  (0, 2, 1), (0, 3, 5), (0, 3, 6), (0, 4, 0), (0, 4, 2),
  (0, 5, 4), (0, 5, 6), (0, 6, 2), (1, 0, 2), (1, 0, 4),
  (1, 1, 4), (1, 1, 6), (1, 2, 0), (1, 3, 5), (1, 3, 6),
  (1, 4, 0), (1, 4, 1), (1, 5, 3), (1, 5, 5), (1, 6, 1),
  (1, 6, 3), (2, 0, 2), (2, 0, 4), (2, 1, 0), (2, 1, 2),
  (2, 2, 6), (2, 3, 0), (2, 3, 1), (2, 4, 5), (2, 4, 6),
  (2, 5, 1), (2, 5, 3), (2, 6, 3), (2, 6, 5), (3, 0, 3),
  (3, 0, 5), (3, 1, 1), (3, 1, 3), (3, 2, 5), (3, 2, 6),
  (3, 3, 0), (3, 3, 1), (3, 4, 4), (3, 4, 6), (3, 5, 0),
  (3, 5, 2), (3, 6, 4)]

def detNE (a b c d e f : ℕ) : Bool :=
  a*d + c*f + e*b != a*f + c*b + e*d

def test (p q r : P) : Bool :=
  detNE p.1 p.2.1 q.1 q.2.1 r.1 r.2.1 ||
  detNE p.1 p.2.2 q.1 q.2.2 r.1 r.2.2 ||
  detNE p.2.1 p.2.2 q.2.1 q.2.2 r.2.1 r.2.2

def pairs (p : P) : List P → Bool
  | [] => true
  | q::qs => qs.all (test p q) && pairs p qs

def triples : List P → Bool
  | [] => true
  | p::ps => pairs p ps && triples ps

theorem count : points.length = 52 := by decide +kernel
theorem distinct : points.Nodup := by decide +kernel
theorem inside : ∀ p ∈ points, p.1 ≤ 3 ∧ p.2.1 ≤ 6 ∧ p.2.2 ≤ 6 := by decide +kernel
theorem checked : triples points = true := by decide +kernel
lemma checkPairs (p : P) (ps : List P) (h : pairs p ps = true)
    (j k : ℕ) (jk : j < k) (hk : k < ps.length) :
    test p ps[j] ps[k] = true := by
  induction ps generalizing j k with
  | nil => simp at hk
  | cons q qs ih =>
    rw [pairs, Bool.and_eq_true] at h
    cases k with
    | zero => omega
    | succ k =>
      have hk' : k < qs.length := by simpa using hk
      cases j with
      | zero => exact List.all_eq_true.mp h.1 _ (List.getElem_mem hk')
      | succ j => exact ih h.2 j k (by omega) hk'

lemma checkTriples (ps : List P) (h : triples ps = true)
    (i j k : ℕ) (ij : i < j) (jk : j < k) (hk : k < ps.length) :
    test ps[i] ps[j] ps[k] = true := by
  induction ps generalizing i j k with
  | nil => simp at hk
  | cons p qs ih =>
    rw [triples, Bool.and_eq_true] at h
    cases k with
    | zero => omega
    | succ k =>
      have hk' : k < qs.length := by simpa using hk
      cases j with
      | zero => omega
      | succ j =>
        cases i with
        | zero => exact checkPairs p qs h.1 j k (by omega) hk'
        | succ i => exact ih h.2 i j k (by omega) (by omega) hk'

lemma vanish {a b c d e f : ℕ} (u : ℝ)
    (hx : (c : ℝ) - a = u * ((e : ℝ) - a))
    (hy : (d : ℝ) - b = u * ((f : ℝ) - b)) :
    detNE a b c d e f = false := by
  have v : (a:ℝ)*d + c*f + e*b = (a:ℝ)*f + c*b + e*d := by
    linear_combination ((f:ℝ)-b) * hx + ((a:ℝ)-e) * hy
  have h : a*d + c*f + e*b = a*f + c*b + e*d := by exact_mod_cast v
  simp [detNE,h]

def onLine (p q r : P) : Prop :=
  ∃ u : ℝ, (q.1:ℝ)-p.1 = u*((r.1:ℝ)-p.1) ∧
    (q.2.1:ℝ)-p.2.1 = u*((r.2.1:ℝ)-p.2.1) ∧
    (q.2.2:ℝ)-p.2.2 = u*((r.2.2:ℝ)-p.2.2)

theorem sound (ps : List P) (h : triples ps = true)
    (i j k : ℕ) (ij : i < j) (jk : j < k) (hk : k < ps.length) :
    ¬ onLine ps[i] ps[j] ps[k] := by
  rintro ⟨u,hx,hy,hz⟩
  have e := checkTriples ps h i j k ij jk hk
  rw [test,vanish u hx hy,vanish u hx hz,vanish u hy hz] at e
  contradiction

/-- A 52-point configuration in the integer box. No real affine line
    through the first and third of any three indices contains the second. -/
theorem lower_bound :
    ∃ S : List P, S.length = 52 ∧ S.Nodup ∧
      (∀ p ∈ S, p.1 ≤ 3 ∧ p.2.1 ≤ 6 ∧ p.2.2 ≤ 6) ∧
      ∀ (i j k : ℕ) (hij : i < j) (hjk : j < k) (hk : k < S.length),
        ¬ onLine S[i] S[j] S[k] :=
  ⟨points,count,distinct,inside,sound points checked⟩

end Box52
#check Box52.lower_bound
#print axioms Box52.lower_bound
