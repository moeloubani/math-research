import Mathlib

/- A(32,12,15) ≤ 2508. This file requires only Mathlib.
   The integer kernels count both orientations of every switch pair.
   The final theorem is A32.upper_bound_2508. -/
namespace A32
open Finset
set_option maxHeartbeats 2000000

abbrev Bit := Fin 32
abbrev Word := Finset Bit
abbrev Code := Finset Word
abbrev Counts := Fin 4 → ℕ

def bits (x : Word) (i : Bit) : ℤ := if i ∈ x then 1 else 0

def color (x y : Word) (i : Bit) : Fin 4 :=
  if i ∈ x then (if i ∈ y then 0 else 1) else (if i ∈ y then 2 else 3)

def coef (u v : Fin 4) : ℤ :=
  if (u = 0 ∧ v = 3) ∨ (u = 3 ∧ v = 0) then 1
  else if (u = 1 ∧ v = 2) ∨ (u = 2 ∧ v = 1) then -1 else 0

lemma coef_eq (x y : Word) (i j : Bit) :
    coef (color x y i) (color x y j) =
    (bits x i - bits x j) * (bits y i - bits y j) := by
  unfold color bits
  split_ifs <;> decide

def hist (s : Word) (g : Bit → Fin 4) : Counts :=
  fun u => (s.filter (fun i => g i = u)).card

def cut (n : Counts) (u : Fin 4) : Counts := fun v => n v - if u = v then 1 else 0

lemma hist_erase (s : Word) (g : Bit → Fin 4) (i : Bit) (hi : i ∈ s) :
    hist (s.erase i) g = cut (hist s g) (g i) := by
  funext v
  unfold hist cut
  rw [filter_erase]
  by_cases h : g i = v
  · rw [ite_eq_left h, card_erase_of_mem (mem_filter.mpr ⟨hi,h⟩)]
  · rw [ite_eq_right h, Nat.sub_zero, erase_eq_of_notMem (by simp [h])]

lemma sum_hist (s : Word) (g : Bit → Fin 4) (f : Fin 4 → Counts → ℤ) :
    (∑ i ∈ s, f (g i) (hist (s.erase i) g)) =
      ∑ u, (hist s g u : ℤ) * f u (cut (hist s g) u) := by
  rw [← sum_fiberwise s g]
  apply sum_congr rfl
  intro u _
  calc
    _ = ∑ _i ∈ s.filter (fun i => g i = u), f u (cut (hist s g) u) := by
      apply sum_congr rfl
      intro i hi
      obtain ⟨his, h⟩ := mem_filter.mp hi
      rw [hist_erase s g i his, h]
    _ = _ := by simp [hist]

-- Recurrence for the unnormalized ordered-pair kernels.
def K : ℕ → ℕ → ℕ → ℕ → ℕ → ℤ
  | 0, _, _, _, _ => 1
  | r+1, a, b, c, d => 2 * ((a : ℤ) * d * K r (a-1) b c (d-1) -
      (b : ℤ) * c * K r a (b-1) (c-1) d)

def kernel (r : ℕ) (n : Counts) : ℤ := K r (n 0) (n 1) (n 2) (n 3)

lemma rec_hist (r : ℕ) (n : Counts) :
    (∑ u, (n u : ℤ) * ∑ v, (cut n u v : ℤ) *
      (coef u v * kernel r (cut (cut n u) v))) = kernel (r+1) n := by
  simp [Fin.sum_univ_succ, cut, coef, kernel, K]
  ring

def H (s : Word) (x y : Word) : Counts := hist s (color x y)

lemma step (r : ℕ) (s x y : Word) :
    kernel (r+1) (H s x y) = ∑ i ∈ s, ∑ j ∈ s.erase i,
      (bits x i - bits x j) * (bits y i - bits y j) *
      kernel r (H ((s.erase i).erase j) x y) := by
  let g := color x y
  simp only [← coef_eq, H]
  let f := fun (u : Fin 4) (n : Counts) =>
    ∑ v, (n v : ℤ) * (coef u v * kernel r (cut n v))
  symm
  calc
    _ = ∑ i ∈ s, f (g i) (hist (s.erase i) g) := by
      apply sum_congr rfl
      intro i _
      exact sum_hist (s.erase i) g (fun v n => coef (g i) v * kernel r n)
    _ = _ := (sum_hist s g f).trans (rec_hist r (hist s g))

-- Positivity for arbitrary signed weights lets us remove two bits at a time.
lemma psd (C : Code) (r : ℕ) (s : Word) (w : Word → ℤ) :
    0 ≤ ∑ x ∈ C, ∑ y ∈ C, w x * w y * kernel r (H s x y) := by
  induction r generalizing s w with
  | zero =>
    simp only [kernel, K, mul_one, ← sum_mul_sum]
    exact mul_self_nonneg _
  | succ r ih =>
    simp only [step, mul_sum]
    rw [show (∑ x ∈ C, ∑ y ∈ C, ∑ i ∈ s, ∑ j ∈ s.erase i,
        w x * w y * ((bits x i - bits x j) * (bits y i - bits y j) *
          kernel r (H ((s.erase i).erase j) x y))) =
        ∑ i ∈ s, ∑ j ∈ s.erase i, ∑ x ∈ C, ∑ y ∈ C,
        w x * w y * ((bits x i - bits x j) * (bits y i - bits y j) *
          kernel r (H ((s.erase i).erase j) x y)) from by
        conv_lhs => arg 2; ext x; rw [sum_comm]; arg 2; ext i; rw [sum_comm]
        rw [sum_comm]
        apply sum_congr rfl
        intro i _
        rw [sum_comm]]
    apply sum_nonneg
    intro i _
    apply sum_nonneg
    intro j _
    refine le_of_le_of_eq (ih ((s.erase i).erase j) (fun z => w z * (bits z i - bits z j))) ?_
    apply sum_congr rfl
    intro x _
    apply sum_congr rfl
    intro y _
    ring

def model (t : ℕ) : Counts := ![t, 15-t, 15-t, t+2]

def overlap (x y : Word) := (x ∩ y).card

def weight15 (C : Code) := ∀ x ∈ C, x.card = 15

def dist (x y : Word) := (x \ y).card + (y \ x).card

def separated (C : Code) := ∀ x ∈ C, ∀ y ∈ C, x ≠ y → 12 ≤ dist x y

lemma model_eq (x y : Word) (hx : x.card = 15) (hy : y.card = 15) :
    H univ x y = model (overlap x y) := by
  have ha : univ.filter (fun i => color x y i = 0) = x ∩ y := by
    ext i; rw [mem_filter]; by_cases h : i ∈ x <;> by_cases k : i ∈ y <;> simp [color, h, k]
  have hb : univ.filter (fun i => color x y i = 1) = x \ y := by
    ext i; rw [mem_filter]; by_cases h : i ∈ x <;> by_cases k : i ∈ y <;> simp [color, h, k]
  have hc : univ.filter (fun i => color x y i = 2) = y \ x := by
    ext i; rw [mem_filter]; by_cases h : i ∈ x <;> by_cases k : i ∈ y <;> simp [color, h, k]
  have hd : univ.filter (fun i => color x y i = 3) = univ \ (x ∪ y) := by
    ext i; rw [mem_filter]; by_cases h : i ∈ x <;> by_cases k : i ∈ y <;> simp [color, h, k]
  have h1 := card_sdiff_add_card_inter x y
  have h2 := card_sdiff_add_card_inter y x
  rw [inter_comm y x] at h2
  have h3 := card_union_add_card_inter x y
  funext u
  fin_cases u <;> simp [H, hist, model, overlap, ha, hb, hc, hd, card_sdiff_of_subset, Bit] <;> omega

def k (r t : ℕ) := kernel r (model t)

def total (C : Code) (f : ℕ → ℤ) := ∑ x ∈ C, ∑ y ∈ C, f (overlap x y)

lemma positive (C : Code) (hw : weight15 C) (r : ℕ) : 0 ≤ total C (k r) := by
  have h := psd C r univ (fun _ => 1)
  simp only [one_mul] at h
  refine le_of_le_of_eq h ?_
  unfold total
  apply sum_congr rfl
  intro x hx
  apply sum_congr rfl
  intro y hy
  rw [model_eq x y (hw x hx) (hw y hy)]
  rfl

-- The five-coordinate incidence matrix and its integral column sums.
def sets5 : Finset Word := powersetCard 5 (univ : Word)
def hit (T x : Word) : ℤ := if T ⊆ x then 1 else 0
def count5 (C : Code) (T : Word) := ∑ x ∈ C, hit T x
def bin5 (t : ℕ) : ℤ := t.choose 5

lemma sum_hit (x : Word) : (∑ T ∈ sets5, hit T x) = bin5 x.card := by
  have filter_eq : sets5.filter (fun T => T ⊆ x) = powersetCard 5 x := by
    ext T
    rw [mem_filter, sets5, mem_powersetCard, mem_powersetCard]
    simp [and_comm]
  unfold hit bin5
  rw [sum_boole, filter_eq, card_powersetCard]

lemma moment2 (C : Code) : total C bin5 = ∑ T ∈ sets5, (count5 C T)^2 := by
  unfold count5 total overlap
  simp only [sq, sum_mul_sum]
  conv_rhs => rw [sum_comm]; arg 2; ext x; rw [sum_comm]
  apply sum_congr rfl
  intro x _
  apply sum_congr rfl
  intro y _
  rw [← sum_hit]
  apply sum_congr rfl
  intro T _
  have hi : T ⊆ x ∩ y ↔ T ⊆ x ∧ T ⊆ y := by simp [Finset.subset_iff]; grind
  unfold hit
  split_ifs <;> first | rfl | omega | grind

lemma rounding (m : ℤ) : 75*m - 1406 ≤ m^2 := by
  have h : m ≤ 37 ∨ 38 ≤ m := by omega
  rcases h with h|h
  · nlinarith [mul_nonneg (show 0 ≤ 37-m by omega) (show 0 ≤ 38-m by omega)]
  · nlinarith [mul_nonneg (show 0 ≤ m-37 by omega) (show 0 ≤ m-38 by omega)]

def F (t : ℕ) : ℤ :=
  let z : ℤ := t
  (z-3)*(z-4)*(z-6)*(z-7)*(z-9)

lemma offdiag (t : ℕ) (ht : t ≤ 9) : F t ≤ 0 := by
  interval_cases t <;> decide +kernel

lemma momentSmall (C : Code) (hw : weight15 C) (hc : C.card = 2509) :
    (∑ T ∈ sets5, count5 C T) = 7534527 := by
  unfold count5
  rw [sum_comm]
  have h : bin5 15 = 3003 := by decide +kernel
  calc
    _ = ∑ _x ∈ C, (3003 : ℤ) := by
      apply sum_congr rfl
      intro x hx
      rw [sum_hit, hw x hx, h]
    _ = _ := by simp [hc]

lemma lowerSmall (C : Code) (hw : weight15 C) (hc : C.card = 2509) :
    281954869 ≤ total C bin5 := by
  have hs : sets5.card = 201376 := by
    rw [sets5, card_powersetCard, card_univ, Fintype.card_fin]
    decide +kernel
  have h := sum_le_sum (s := sets5) (fun T _ => rounding (count5 C T))
  rw [sum_sub_distrib, ← mul_sum, momentSmall C hw hc, sum_const, hs, ← moment2] at h
  norm_num at h
  exact h

lemma upperSmall (C : Code) (hw : weight15 C) (hd : separated C) (hc : C.card = 2509) :
    total C F ≤ 143073216 := by
  unfold total
  calc
    _ ≤ ∑ _x ∈ C, (57024 : ℤ) := by
      apply sum_le_sum
      intro x hx
      calc
        _ ≤ ∑ y ∈ C, if x = y then (57024 : ℤ) else 0 := by
          apply sum_le_sum
          intro y hy
          by_cases h : x = y
          · subst y
            rw [ite_eq_left rfl, overlap, inter_self, hw x hx]
            decide +kernel
          · rw [ite_eq_right h]
            apply offdiag
            have d := hd x hx y hy h
            have a := card_sdiff_add_card_inter x y
            have b := card_sdiff_add_card_inter y x
            rw [inter_comm y x, hw y hy] at b
            rw [hw x hx] at a
            unfold dist at d
            unfold overlap
            omega
        _ = _ := sum_ite_eq_of_mem C x (fun _ => (57024 : ℤ)) hx
    _ = _ := by simp [hc]

def kr (r a b : ℕ) : ℤ :=
  ∑ j ∈ range (r+1), (-1:ℤ)^j * a.choose j * b.choose (r-j)

lemma kr_neg (r a b : ℕ) :
    kr (r+1) (a+1) b = kr (r+1) a b - kr r a b := by
  unfold kr
  rw [sum_range_succ', sum_range_succ' (fun j => (-1:ℤ)^j * (a.choose j : ℤ) * (b.choose (r+1-j) : ℤ))]
  simp only [Nat.choose_zero_right, Nat.add_sub_add_right]
  rw [add_sub_right_comm, ← sum_sub_distrib]
  congr 1
  apply sum_congr rfl
  intro j _
  rw [Nat.choose_succ_succ, Nat.cast_add, pow_succ]
  ring

lemma kr_pos (r a b : ℕ) :
    kr (r+1) a (b+1) = kr (r+1) a b + kr r a b := by
  unfold kr
  rw [sum_range_succ, sum_range_succ (fun j => (-1:ℤ)^j * (a.choose j : ℤ) * (b.choose (r+1-j) : ℤ))]
  simp only [Nat.sub_self, Nat.choose_zero_right]
  rw [add_right_comm, ← sum_add_distrib]
  congr 1
  apply sum_congr rfl
  intro j hj
  have he : r+1-j = (r-j)+1 := by have := mem_range.mp hj; omega
  rw [he, Nat.choose_succ_succ, Nat.cast_add]
  ring

def negs (S : Word) (g : Bit → ℤ) := (S.filter fun i => g i = -1).card
def signedBits (g : Bit → ℤ) := ∀ i, g i = 1 ∨ g i = -1

lemma signedSum (S : Word) (g : Bit → ℤ) (hg : signedBits g) (r : ℕ) :
    (∑ T ∈ powersetCard r S, ∏ i ∈ T, g i) = kr r (negs S g) (S.card - negs S g) := by
  induction S using Finset.induction_on generalizing r with
  | empty =>
    cases r with
    | zero => simp [kr]
    | succ r =>
      have em : powersetCard (r+1) (∅ : Word) = ∅ := by
        ext T
        simp [mem_powersetCard]
        aesop
      rw [em,sum_empty]
      simp only [negs, filter_empty, card_empty, Nat.sub_zero, kr]
      symm
      apply sum_eq_zero
      intro j hj
      cases j <;> simp
  | @insert t S ht ih =>
    cases r with
    | zero => simp [kr]
    | succ r =>
      have no (U : Word) (hu : U ∈ powersetCard r S) : t ∉ U :=
        fun h => ht ((mem_powersetCard.mp hu).1 h)
      have inj : Set.InjOn (insert t : Word → Word) ↑(powersetCard r S) := by
        intro u hu v hv he
        simpa [no u hu, no v hv] using congrArg (fun x : Word => x.erase t) he
      have dis : Disjoint (powersetCard (r+1) S) ((powersetCard r S).image (insert t)) := by
        rw [disjoint_left]
        intro x hx he
        obtain ⟨u,_,rfl⟩ := mem_image.mp he
        exact ht ((mem_powersetCard.mp hx).1 (mem_insert_self _ _))
      have aux : (∑ U ∈ powersetCard r S, ∏ i ∈ insert t U, g i) =
          g t * ∑ U ∈ powersetCard r S, ∏ i ∈ U, g i := by
        rw [mul_sum]
        exact sum_congr rfl fun u hu => prod_insert (no u hu)
      rw [powersetCard_succ_insert ht, sum_union dis, sum_image inj,aux, ih,ih,card_insert_of_notMem ht]
      have le : negs S g ≤ S.card := card_filter_le _ _
      rcases hg t with ha|ha
      · have e : negs (insert t S) g = negs S g := by simp [negs, filter_insert, ha]
        rw [e, show S.card+1-negs S g = (S.card-negs S g)+1 by omega, kr_pos, ha, one_mul]
      · have e : negs (insert t S) g = negs S g + 1 := by
          simp [negs, filter_insert, ha, card_insert_of_notMem, ht]
        rw [e, Nat.add_sub_add_right, kr_neg, ha]
        ring

def signAt (x : Word) (i : Bit) : ℤ := if i ∈ x then -1 else 1
def chi (T x : Word) := ∏ i ∈ T, signAt x i
def X (C : Code) (T : Word) := ∑ x ∈ C, chi T x
def syndrome (C : Code) (i : Bit) := ∏ x ∈ C, signAt x i
def W (r t : ℕ) := kr r (30-2*t) (32-(30-2*t))

lemma sign_prod {α : Type} (A : Finset α) (f : α → ℤ) (hf : ∀ x, f x = 1 ∨ f x = -1) :
    (∏ x ∈ A, f x) = 1 ∨ (∏ x ∈ A, f x) = -1 := by
  classical
  induction A using Finset.induction_on with
  | empty => simp
  | @insert t A ht ih =>
    rw [prod_insert ht]
    rcases hf t with h|h <;> rcases ih with a|a <;> simp [h,a]

lemma sign_at (x : Word) : signedBits (signAt x) := by
  intro i
  unfold signAt
  split <;> simp

lemma signed_syn (C : Code) : signedBits (syndrome C) :=
  fun i => sign_prod C (fun x => signAt x i) (fun x => sign_at x i)

lemma firstW (C : Code) (hw : weight15 C) (hc : C.card = 2509) (r : ℕ) :
    (∑ T ∈ powersetCard r univ, X C T) = 2509 * kr r 15 17 := by
  unfold X chi
  rw [sum_comm]
  calc
    _ = ∑ _x ∈ C, kr r 15 17 := by
      apply sum_congr rfl
      intro x hx
      have e : negs univ (signAt x) = 15 := by
        have aux : univ.filter (fun i => signAt x i = -1) = x := by
          ext i
          by_cases hi : i ∈ x <;> simp [signAt,hi]
        rw [negs,aux,hw x hx]
      rw [signedSum _ _ (sign_at x),e,card_univ,Fintype.card_fin]
    _ = _ := by simp [hc]

lemma pairW (x y : Word) (hx : x.card = 15) (hy : y.card = 15) (r : ℕ) :
    (∑ T ∈ powersetCard r univ, chi T x * chi T y) = W r (overlap x y) := by
  let g := fun i => signAt x i * signAt y i
  have hg : signedBits g := by
    intro i
    by_cases a : i ∈ x <;> by_cases b : i ∈ y <;> simp [g,signAt,a,b]
  have u : univ.filter (fun i => g i = -1) = (x \ y) ∪ (y \ x) := by
    ext i
    by_cases a : i ∈ x <;> by_cases b : i ∈ y <;> simp [g,signAt,a,b]
  have d : Disjoint (x \ y) (y \ x) := by
    rw [disjoint_left]
    intro i hi hj
    exact (mem_sdiff.mp hi).2 (mem_sdiff.mp hj).1
  have e : negs univ g = 30 - 2 * overlap x y := by
    rw [negs, u, card_union_of_disjoint d, overlap]
    have a := card_sdiff_add_card_inter x y
    have b := card_sdiff_add_card_inter y x
    rw [inter_comm y x] at b
    omega
  simp only [chi,← prod_mul_distrib]
  rw [signedSum _ g hg,e,card_univ,Fintype.card_fin]
  rfl

lemma secondW (C : Code) (hw : weight15 C) (r : ℕ) :
    (∑ T ∈ powersetCard r univ, (X C T)^2) = total C (W r) := by
  unfold X total
  simp only [sq,sum_mul_sum]
  conv_lhs => rw [sum_comm]; arg 2; ext x; rw [sum_comm]
  apply sum_congr rfl
  intro x hx
  apply sum_congr rfl
  intro y hy
  exact pairW x y (hw x hx) (hw y hy) r

lemma parity (C : Code) (T : Word) :
    4 ∣ X C T - (C.card : ℤ) + 1 - ∏ i ∈ T, syndrome C i := by
  unfold syndrome
  rw [prod_comm]
  change 4 ∣ (∑ x ∈ C, chi T x) - (C.card : ℤ) + 1 - ∏ x ∈ C, chi T x
  have hs (x : Word) : chi T x = 1 ∨ chi T x = -1 := sign_prod T _ (sign_at x)
  induction C using Finset.induction_on with
  | empty => simp
  | @insert x C hx ih =>
    rw [sum_insert hx,prod_insert hx,card_insert_of_notMem hx,Nat.cast_add,Nat.cast_one]
    rcases hs x with a|a <;> rcases sign_prod C _ hs with b|b <;>
      simp only [a,b,one_mul,neg_mul,neg_neg] at * <;> omega

lemma pointW (C : Code) (hc : C.card = 2509) (T : Word)
    (a : ℤ) (ha : a = 3 ∨ a = 7) :
    2*a*X C T + (2-a^2) + 2*(∏ i ∈ T, syndrome C i) ≤ (X C T)^2 := by
  have h := parity C T
  rw [hc] at h
  rcases sign_prod T _ (signed_syn C) with u|u
  · have d : X C T - a ≤ -2 ∨ 2 ≤ X C T - a := by rcases ha with rfl|rfl <;> omega
    rw [u]
    rcases d with d|d <;> nlinarith
  · rw [u]
    nlinarith [sq_nonneg (X C T - a)]

lemma lowerW (C : Code) (hw : weight15 C) (hc : C.card = 2509)
    (r : ℕ) (a : ℤ) (ha : a = 3 ∨ a = 7) :
    2*a*(2509 * kr r 15 17) + ((32 : ℕ).choose r : ℤ)*(2-a^2) +
      2*kr r (negs univ (syndrome C)) (32-negs univ (syndrome C)) ≤ total C (W r) := by
  have h := sum_le_sum (s := powersetCard r univ) (fun T _ => pointW C hc T a ha)
  rw [sum_add_distrib,sum_add_distrib,← mul_sum,← mul_sum,firstW C hw hc,
    sum_const,card_powersetCard,signedSum _ _ (signed_syn C),card_univ,Fintype.card_fin,
    nsmul_eq_mul,secondW C hw] at h
  exact h

lemma syn_min (s : ℕ) (hs : s ≤ 32) :
    -10544638504785840 ≤
      1354631403510 * kr 4 s (32-s) + 294261400440 * kr 5 s (32-s) := by
  interval_cases s <;> decide +kernel

lemma jointW (C : Code) (hw : weight15 C) (hc : C.card = 2509) :
    677315701755 * 1471220 + 147130700220 * 1751708 - 10544638504785840 ≤
      677315701755 * total C (W 4) + 147130700220 * total C (W 5) := by
  have h4 := lowerW C hw hc 4 7 (Or.inr rfl)
  have h5 := lowerW C hw hc 5 3 (Or.inl rfl)
  have v4 : 2*7*(2509 * kr 4 15 17) + ((32 : ℕ).choose 4 : ℤ)*(2-7^2) = 1471220 := by decide +kernel
  have v5 : 2*3*(2509 * kr 5 15 17) + ((32 : ℕ).choose 5 : ℤ)*(2-3^2) = 1751708 := by decide +kernel
  rw [v4] at h4
  rw [v5] at h5
  have hs : negs univ (syndrome C) ≤ 32 := by
    have h : negs univ (syndrome C) ≤ (univ : Word).card := card_filter_le _ _
    rw [card_univ,Fintype.card_fin] at h
    exact h
  linarith only [h4,h5,syn_min _ hs]

lemma parity_id (t : ℕ) (ht : t ≤ 15) :
    1271746415520 * F t = -58530637103400 + 1947732837120 * bin5 t +
    677315701755 * W 4 t + 147130700220 * W 5 t +
    8992486980 * k 2 t + 119968853 * k 3 t := by
  interval_cases t <;> decide +kernel

lemma parity_sum (C : Code) (hw : weight15 C) (hc : C.card = 2509) :
    1271746415520 * total C F = -58530637103400 * 2509 * 2509 +
    1947732837120 * total C bin5 + 677315701755 * total C (W 4) +
    147130700220 * total C (W 5) + 8992486980 * total C (k 2) +
    119968853 * total C (k 3) := by
  have aux : (∑ _x ∈ C, ∑ _y ∈ C, ((-58530637103400) : ℤ)) =
      -58530637103400 * 2509 * 2509 := by simp [hc]
  rw [← aux]
  unfold total
  simp only [mul_sum, ← sum_add_distrib]
  apply sum_congr rfl
  intro x hx
  apply sum_congr rfl
  intro y _
  apply parity_id
  exact (card_le_card inter_subset_left).trans (hw x hx).le

lemma impossible2509 (C : Code) (hw : weight15 C) (hd : separated C)
    (hc : C.card = 2509) : False := by
  linarith only [parity_sum C hw hc, upperSmall C hw hd hc, lowerSmall C hw hc,
    jointW C hw hc, positive C hw 2, positive C hw 3]
/-- No balance assumption or restriction on the pair histogram is needed. -/
theorem upper_bound_2508 (C : Finset (Finset (Fin 32)))
    (hw : ∀ x ∈ C, x.card = 15)
    (hd : ∀ x ∈ C, ∀ y ∈ C, x ≠ y → 12 ≤ (x \ y).card + (y \ x).card) :
    C.card ≤ 2508 := by
  by_contra h
  obtain ⟨D, hD, hc⟩ := exists_subset_card_eq (show 2509 ≤ C.card by omega)
  exact impossible2509 D (fun x hx => hw x (hD hx))
    (fun x hx y hy => hd x (hD hx) y (hD hy)) hc

end A32

#check A32.upper_bound_2508
#print axioms A32.upper_bound_2508
