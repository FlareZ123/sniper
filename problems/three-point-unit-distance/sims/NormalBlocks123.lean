import Std

set_option warningAsError true
set_option autoImplicit false

namespace NormalBlocks123

/-- The overlap characterization of a block in a group action. The theorem
below needs only this property, not the group axioms themselves. -/
def Block {G X : Type} (act : G → X → X) (B : X → Prop) : Prop :=
  ∀ g, (∃ x, B x ∧ B (act g x)) → ∀ x, B (act g x) ↔ B x

def MinimalAt {G X : Type} (act : G → X → X) (base : X)
    (B : X → Prop) : Prop :=
  Block act B ∧ B base ∧ (∃ z, B z ∧ z ≠ base) ∧
  ∀ C : X → Prop, Block act C → C base → (∃ z, C z ∧ z ≠ base) →
    (∀ x, C x → B x) → ∀ x, B x → C x

theorem block_intersection {G X : Type} {act : G → X → X}
    {B C : X → Prop} (hB : Block act B) (hC : Block act C) :
    Block act (fun x => B x ∧ C x) := by
  intro g h x
  obtain ⟨z, ⟨hzB, hzC⟩, ⟨hgzB, hgzC⟩⟩ := h
  have b := hB g ⟨z, hzB, hgzB⟩ x
  have c := hC g ⟨z, hzC, hgzC⟩ x
  exact and_congr b c

/-- A G-invariant equivalence relation has block equivalence classes. Apply
with the equivalence relation of lying in the same normal-subgroup orbit. -/
theorem invariant_class_block {G X : Type} (act : G → X → X)
    (R : X → X → Prop) (hR : Equivalence R)
    (inv : ∀ g x y, R (act g x) (act g y) ↔ R x y) (base : X) :
    Block act (fun x => R base x) := by
  intro g h x
  obtain ⟨z, h₁, h₂⟩ := h
  have h₃ : R (act g base) (act g z) := (inv g base z).2 h₁
  have h₄ : R base (act g base) := hR.trans h₂ (hR.symm h₃)
  constructor
  · intro hx
    exact (inv g base x).1 (hR.trans (hR.symm h₄) hx)
  · intro hx
    exact hR.trans h₄ ((inv g base x).2 hx)

/-- Distinct minimal nontrivial blocks through a fixed base meet only there. -/
theorem minimal_blocks_disjoint {G X : Type} {act : G → X → X}
    {base : X} {B C : X → Prop} (hB : MinimalAt act base B)
    (hC : MinimalAt act base C) (different : B ≠ C)
    {z : X} (hzB : B z) (hzC : C z) : z = base := by
  apply Classical.byContradiction
  intro hne
  have hInt : Block act (fun x => B x ∧ C x) :=
    block_intersection hB.1 hC.1
  have hbase : B base ∧ C base := ⟨hB.2.1,hC.2.1⟩
  have hnt : ∃ t, (B t ∧ C t) ∧ t ≠ base := ⟨z,⟨hzB,hzC⟩,hne⟩
  have bc : ∀ x, B x → C x := by
    intro x hx
    exact (hB.2.2.2 _ hInt hbase hnt (fun _ h => h.1) x hx).2
  have cb : ∀ x, C x → B x := by
    intro x hx
    exact (hC.2.2.2 _ hInt hbase hnt (fun _ h => h.2) x hx).1
  apply different
  funext x
  exact propext ⟨bc x,cb x⟩

def pairList {X : Type} (p : X × X) : List X := [p.1,p.2]

theorem pairList_nodup {X : Type} (p : X × X) (h : p.1 ≠ p.2) :
    (pairList p).Nodup := by
  simp [pairList, h]

theorem packed_pairs_nodup {X : Type} (xs : List (X × X))
    (hin : ∀ p ∈ xs, p.1 ≠ p.2)
    (hout : xs.Pairwise (fun p q => ∀ a ∈ pairList p, ∀ b ∈ pairList q, a ≠ b)) :
    (xs.flatMap pairList).Nodup := by
  induction xs with
  | nil => simp
  | cons p ps ih =>
    rw [List.pairwise_cons] at hout
    simp only [List.flatMap_cons, List.nodup_append]
    refine ⟨pairList_nodup p (hin p (by simp)), ih (fun q hq => hin q (by simp [hq])) hout.2, ?_⟩
    intro a ha b hb
    obtain ⟨q,hq,hbq⟩ := List.mem_flatMap.mp hb
    exact hout.1 q hq a ha b hbq

theorem packed_pairs_length {X : Type} (xs : List (X × X)) :
    (xs.flatMap pairList).length = 2 * xs.length := by
  induction xs with
  | nil => simp
  | cons p ps ih => simp [pairList, ih, Nat.mul_succ]

/-- Two distinct representatives per minimal block inject into the non-base
conjugates, so twice the number of blocks cannot exceed their count. -/
theorem packed_pairs_bound {X : Type} (xs : List (X × X)) (others : List X)
    (hin : ∀ p ∈ xs, p.1 ≠ p.2)
    (hout : xs.Pairwise (fun p q => ∀ a ∈ pairList p, ∀ b ∈ pairList q, a ≠ b))
    (hsub : ∀ p ∈ xs, ∀ x ∈ pairList p, x ∈ others) :
    2 * xs.length ≤ others.length := by
  have hN := packed_pairs_nodup xs hin hout
  have hS : xs.flatMap pairList ⊆ others := by
    intro x hx
    obtain ⟨p,hp,hxp⟩ := List.mem_flatMap.mp hx
    exact hsub p hp x hxp
  have h := hN.length_le_of_subset hS
  rwa [packed_pairs_length] at h

/-- General finite cover inequality: a list of centers covered by b lists
of length at most c has cardinality at most c*b, if centers are distinct. -/
theorem bounded_cover {X : Type} (centers : List X) (fibers : List (List X))
    (c : Nat) (hd : centers.Nodup) (hs : centers ⊆ fibers.flatten)
    (hc : ∀ l ∈ fibers, l.length ≤ c) :
    centers.length ≤ c * fibers.length := by
  have hlen : fibers.flatten.length ≤ c * fibers.length := by
    clear hs hd centers
    induction fibers with
    | nil => simp
    | cons l ls ih =>
      have h₁ := hc l (by simp)
      have h₂ := ih (fun t ht => hc t (by simp [ht]))
      simp only [List.flatten_cons, List.length_append, List.length_cons, Nat.mul_succ]
      omega
  exact Nat.le_trans (hd.length_le_of_subset hs) hlen

/-- A nontrivial block of an odd transitive degree has at least three points. -/
theorem odd_divisor_three {d k : Nat} (hd : d % 2 = 1) (hk : k ∣ d) (h : 2 ≤ k) :
    3 ≤ k := by
  apply Classical.byContradiction
  intro hn
  have hk2 : k = 2 := by omega
  subst k
  obtain ⟨r, hr⟩ := hk
  omega

theorem odd_small_degree {d k : Nat} (hd : d % 2 = 1) (hk : k ∣ d)
    (hp : 0 < k) (hle : k ≤ 2) : k = 1 := by
  apply Classical.byContradiction
  intro hne
  have ht := odd_divisor_three hd hk (by omega)
  omega

/-- The odd-coordinate-degree filter survives any multiquadratic normal
closure enlargement. This is only the arithmetic part of that filter. -/
theorem odd_two_power_degree {d k s : Nat} (hd : d % 2 = 1)
    (hkd : k ∣ d) (hkp : k ∣ 2 ^ s) : k = 1 := by
  have hg : Nat.Coprime 2 d := by
    unfold Nat.Coprime
    rw [Nat.gcd_rec, hd, Nat.gcd_one_left]
  have hp := hg.pow_left s
  have hkg : k ∣ Nat.gcd (2 ^ s) d := Nat.dvd_gcd hkp hkd
  change Nat.gcd (2 ^ s) d = 1 at hp
  rw [hp] at hkg
  exact Nat.dvd_one.mp hkg

#print axioms block_intersection
#print axioms invariant_class_block
#print axioms minimal_blocks_disjoint
#print axioms pairList_nodup
#print axioms packed_pairs_nodup
#print axioms packed_pairs_length
#print axioms packed_pairs_bound
#print axioms bounded_cover
#print axioms odd_divisor_three
#print axioms odd_small_degree
#print axioms odd_two_power_degree

end NormalBlocks123
