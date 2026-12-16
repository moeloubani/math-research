import Mathlib

/- A box witness.
   This checks a lower bound only. Each planar determinant is compared
   using natural numbers, avoiding signed subtraction in the computation. -/
namespace Box5
set_option maxHeartbeats 10000000
set_option maxRecDepth 8000
abbrev P := ℕ × ℕ × ℕ

def points : List P := [
  (0, 0, 1), (0, 0, 2), (0, 1, 0), (0, 1, 4), (0, 2, 0),
  (0, 2, 5), (0, 4, 1), (0, 4, 6), (0, 5, 2), (0, 5, 6),
  (0, 6, 4), (0, 6, 5), (1, 0, 4), (1, 0, 6), (1, 1, 1),
  (1, 1, 4), (1, 2, 5), (1, 2, 6), (1, 4, 0), (1, 4, 1),
  (1, 5, 2), (1, 5, 5), (1, 6, 0), (1, 6, 2), (2, 0, 1),
  (2, 0, 5), (2, 1, 0), (2, 1, 6), (2, 2, 2), (2, 2, 4),
  (2, 4, 2), (2, 4, 4), (2, 5, 0), (2, 5, 6), (2, 6, 1),
  (2, 6, 5), (3, 0, 0), (3, 0, 2), (3, 1, 2), (3, 1, 5),
  (3, 2, 0), (3, 2, 1), (3, 4, 5), (3, 4, 6), (3, 5, 1),
  (3, 5, 4), (3, 6, 4), (3, 6, 6), (4, 0, 4), (4, 0, 5),
  (4, 1, 2), (4, 1, 6), (4, 2, 1), (4, 2, 6), (4, 4, 0),
  (4, 4, 5), (4, 5, 0), (4, 5, 4), (4, 6, 1), (4, 6, 2)]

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

theorem count : points.length = 60 := by decide +kernel
theorem distinct : points.Nodup := by decide +kernel
theorem inside : ∀ p ∈ points, p.1 ≤ 4 ∧ p.2.1 ≤ 6 ∧ p.2.2 ≤ 6 ∧ p.2.1 ≠ 3 ∧ p.2.2 ≠ 3 := by decide +kernel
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

/-- A 60-point configuration in the integer box. No real affine line
    through the first and third of any three indices contains the second. -/
theorem lower_bound :
    ∃ S : List P, S.length = 60 ∧ S.Nodup ∧
      (∀ p ∈ S, p.1 ≤ 4 ∧ p.2.1 ≤ 6 ∧ p.2.2 ≤ 6 ∧ p.2.1 ≠ 3 ∧ p.2.2 ≠ 3) ∧
      ∀ (i j k : ℕ) (hij : i < j) (hjk : j < k) (hk : k < S.length),
        ¬ onLine S[i] S[j] S[k] :=
  ⟨points,count,distinct,inside,sound points checked⟩

end Box5
#check Box5.lower_bound
#print axioms Box5.lower_bound



/- A box witness.
   This checks a lower bound only. Each planar determinant is compared
   using natural numbers, avoiding signed subtraction in the computation. -/
namespace Box6
set_option maxHeartbeats 10000000
set_option maxRecDepth 8000
abbrev P := ℕ × ℕ × ℕ

def points : List P := [
  (0, 0, 0), (0, 0, 2), (0, 1, 4), (0, 1, 5), (0, 2, 1),
  (0, 2, 3), (0, 3, 0), (0, 3, 6), (0, 4, 3), (0, 4, 5),
  (0, 5, 1), (0, 5, 2), (0, 6, 4), (0, 6, 6), (1, 0, 4),
  (1, 1, 6), (1, 2, 4), (1, 2, 5), (1, 3, 0), (1, 3, 6),
  (1, 4, 1), (1, 4, 2), (1, 5, 0), (1, 6, 2), (2, 0, 1),
  (2, 0, 2), (2, 1, 1), (2, 1, 6), (2, 2, 6), (2, 4, 0),
  (2, 5, 0), (2, 5, 5), (2, 6, 4), (2, 6, 5), (3, 0, 4),
  (3, 0, 5), (3, 1, 0), (3, 1, 1), (3, 2, 0), (3, 4, 6),
  (3, 5, 5), (3, 5, 6), (3, 6, 1), (3, 6, 2), (4, 0, 3),
  (4, 0, 5), (4, 1, 4), (4, 2, 4), (4, 2, 6), (4, 4, 0),
  (4, 4, 2), (4, 5, 2), (4, 6, 1), (4, 6, 3), (5, 0, 0),
  (5, 0, 3), (5, 1, 2), (5, 1, 5), (5, 2, 0), (5, 2, 5),
  (5, 3, 2), (5, 3, 4), (5, 4, 1), (5, 4, 6), (5, 5, 1),
  (5, 5, 4), (5, 6, 3), (5, 6, 6)]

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

theorem count : points.length = 68 := by decide +kernel
theorem distinct : points.Nodup := by decide +kernel
theorem inside : ∀ p ∈ points, p.1 ≤ 5 ∧ p.2.1 ≤ 6 ∧ p.2.2 ≤ 6 := by decide +kernel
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

/-- A 68-point configuration in the integer box. No real affine line
    through the first and third of any three indices contains the second. -/
theorem lower_bound :
    ∃ S : List P, S.length = 68 ∧ S.Nodup ∧
      (∀ p ∈ S, p.1 ≤ 5 ∧ p.2.1 ≤ 6 ∧ p.2.2 ≤ 6) ∧
      ∀ (i j k : ℕ) (hij : i < j) (hjk : j < k) (hk : k < S.length),
        ¬ onLine S[i] S[j] S[k] :=
  ⟨points,count,distinct,inside,sound points checked⟩

end Box6
#check Box6.lower_bound
#print axioms Box6.lower_bound

namespace Box5

def Legal (S : List P) : Prop :=
  S.Nodup ∧
  (∀ p ∈ S, p.1 ≤ 4 ∧ p.2.1 ≤ 6 ∧ p.2.2 ≤ 6 ∧ p.2.1 ≠ 3 ∧ p.2.2 ≠ 3) ∧
  ∀ (i j k : ℕ) (hij : i < j) (hjk : j < k) (hk : k < S.length),
    ¬ onLine S[i] S[j] S[k]

def xy (p : P) := (p.1, p.2.1)

lemma vertical {p q r : P} (a : xy p = xy q) (b : xy p = xy r) (h : p ≠ r) :
    onLine p q r := by
  obtain ⟨x,y,z⟩ := p
  obtain ⟨x',y',z'⟩ := q
  obtain ⟨x'',y'',z''⟩ := r
  simp only [xy, Prod.mk.injEq] at a b
  obtain ⟨rfl,rfl⟩ := a
  obtain ⟨rfl,rfl⟩ := b
  have nz : (z'' : ℝ) - z ≠ 0 := sub_ne_zero.mpr (by
    exact_mod_cast (show z'' ≠ z by intro e; subst z''; exact h rfl))
  refine ⟨((z' : ℝ) - z) / ((z'' : ℝ) - z), ?_, ?_, ?_⟩
  · simp
  · simp
  · exact (div_mul_cancel₀ _ nz).symm

theorem upper_bound (S : List P) (h : Legal S) : S.length ≤ 60 := by
  let t := Finset.range 5 ×ˢ ((Finset.range 7).erase 3)
  let f := fun i : Fin S.length => xy (S.get i)
  have maps : ∀ i ∈ Finset.univ, f i ∈ t := by
    intro i _
    have m := h.2.1 (S.get i) (List.get_mem S i)
    exact Finset.mem_product.mpr ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le m.1),
      Finset.mem_erase.mpr ⟨m.2.2.2.1, Finset.mem_range.mpr (Nat.lt_succ_of_le m.2.1)⟩⟩
  have bound : ∀ b ∈ t, (Finset.univ.filter (fun i => f i = b)).card ≤ 2 := by
    intro b _
    let F := Finset.univ.filter (fun i => f i = b)
    by_cases hn : F.Nonempty
    · let i := F.min' hn
      let k := F.max' hn
      have hi : i ∈ F := F.min'_mem hn
      have hk : k ∈ F := F.max'_mem hn
      have sub : F ⊆ {i,k} := by
        intro j hj
        by_contra bad
        simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at bad
        have ij : i < j := lt_of_le_of_ne (F.min'_le j hj) (Ne.symm bad.1)
        have jk : j < k := lt_of_le_of_ne (F.le_max' j hj) bad.2
        have eq : ∀ l ∈ F, f l = b := fun l hl => (Finset.mem_filter.mp hl).2
        have ne : S.get i ≠ S.get k := fun he =>
          (ne_of_lt (lt_trans ij jk)) (h.1.get_inj_iff.mp he)
        exact (h.2.2 i.val j.val k.val ij jk k.isLt)
          (vertical ((eq i hi).trans (eq j hj).symm) ((eq i hi).trans (eq k hk).symm) ne)
      exact (Finset.card_le_card sub).trans Finset.card_le_two
    · change F.card ≤ 2
      simp [Finset.not_nonempty_iff_eq_empty.mp hn]
  have H := Finset.card_le_mul_card_image_of_maps_to maps 2 bound
  have ht : t.card = 30 := by decide +kernel
  simpa only [Finset.card_univ, Fintype.card_fin, ht] using H

theorem exact_maximum :
    (∃ S : List P, S.length = 60 ∧ Legal S) ∧ (∀ S, Legal S → S.length ≤ 60) :=
  ⟨lower_bound, upper_bound⟩

end Box5
#print axioms Box5.exact_maximum
