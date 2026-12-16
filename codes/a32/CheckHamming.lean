import A32Bound2508

/- Independent check that the theorem applies to binary functions with
   Mathlib's own Hamming distance. No structural assumptions on the code. -/
namespace CheckHamming
open Finset

abbrev BinaryWord := Fin 32 → Fin 2
def support (x : BinaryWord) := univ.filter fun i => x i ≠ 0

lemma unique : Function.Injective support := by
  intro x y h
  funext i
  have e : i ∈ support x ↔ i ∈ support y := by rw [h]
  simp [support] at e
  omega

lemma distance (x y : BinaryWord) :
    hammingDist x y = (support x \ support y).card + (support y \ support x).card := by
  have e : univ.filter (fun i => x i ≠ y i) =
      (support x \ support y) ∪ (support y \ support x) := by
    ext i
    simp [support]
    omega
  have h : Disjoint (support x \ support y) (support y \ support x) := by
    rw [disjoint_left]
    intro i ha hb
    exact (mem_sdiff.mp ha).2 (mem_sdiff.mp hb).1
  exact (congrArg Finset.card e).trans (card_union_of_disjoint h)

theorem bound (C : Finset (Fin 32 → Fin 2))
    (weight : ∀ x ∈ C, hammingNorm x = 15)
    (sep : ∀ x ∈ C, ∀ y ∈ C, x ≠ y → 12 ≤ hammingDist x y) :
    C.card ≤ 2508 := by
  have e : (C.image support).card = C.card := card_image_of_injective C unique
  rw [← e]
  apply A32.upper_bound_2508
  · intro s hs
    obtain ⟨x,hx,rfl⟩ := mem_image.mp hs
    exact weight x hx
  · intro s hs t ht h
    obtain ⟨x,hx,rfl⟩ := mem_image.mp hs
    obtain ⟨y,hy,rfl⟩ := mem_image.mp ht
    rw [← distance]
    exact sep x hx y hy (fun eq => h (congrArg support eq))
end CheckHamming
#check CheckHamming.bound
#print axioms CheckHamming.bound
