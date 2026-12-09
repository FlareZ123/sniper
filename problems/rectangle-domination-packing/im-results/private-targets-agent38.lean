import Std

namespace PrivateTargets

def Closed {V : Type} (E : V → V → Prop) (u v : V) : Prop := u = v ∨ E u v

def HitsTargetEdges {V P : Type} (E : V → V → Prop)
    (left right : P → V) (D : List V) : Prop :=
  ∀ p, ∃ v, v ∈ D ∧ (Closed E v (left p) ∨ Closed E v (right p))

theorem isolation_lower {V P F : Type} (E : V → V → Prop)
    (left right : P → V) (inc : F → P → Prop) (charge : V → F)
    (D : List V) (tau : Nat)
    (hcharge : ∀ p v, (Closed E v (left p) ∨ Closed E v (right p)) → inc (charge v) p)
    (htrans : ∀ S : List F, (∀ p, ∃ f, f ∈ S ∧ inc f p) → tau ≤ S.length)
    (hD : HitsTargetEdges E left right D) : tau ≤ D.length := by
  have hcover : ∀ p, ∃ f, f ∈ D.map charge ∧ inc f p := by
    intro p
    obtain ⟨v, hv, hhit⟩ := hD p
    exact ⟨charge v, List.mem_map.mpr ⟨v, hv, rfl⟩, hcharge p v hhit⟩
  simpa using htrans (D.map charge) hcover

theorem disjoint_flatMap_nodup {P F : Type} (N : P → List F) (A : List P)
    (hn : ∀ p, p ∈ A → (N p).Nodup)
    (hd : A.Pairwise (fun p q => ∀ f, f ∈ N p → f ∈ N q → False)) :
    (A.flatMap N).Nodup := by
  induction A with
  | nil => simp
  | cons p A ih =>
    rw [List.pairwise_cons] at hd
    rw [List.flatMap_cons, List.nodup_append]
    refine ⟨hn p (by simp), ih (fun q hq => hn q (by simp [hq])) hd.2, ?_⟩
    intro f hf g hg heq
    subst g
    obtain ⟨q, hq, hfq⟩ := List.mem_flatMap.mp hg
    exact hd.1 q hq f hf hfq

theorem target_budget {P F : Type} (N : P → List F) (A : List P) (ground : List F)
    (t : Nat)
    (hn : ∀ p, p ∈ A → (N p).Nodup)
    (hd : A.Pairwise (fun p q => ∀ f, f ∈ N p → f ∈ N q → False))
    (hsub : ∀ p, p ∈ A → N p ⊆ ground)
    (hsize : ∀ p, p ∈ A → t ≤ (N p).length) :
    t * A.length ≤ ground.length := by
  have hflat : (A.flatMap N).Nodup := disjoint_flatMap_nodup N A hn hd
  have hsubset : A.flatMap N ⊆ ground := by
    intro f hf
    obtain ⟨p, hp, hfp⟩ := List.mem_flatMap.mp hf
    exact hsub p hp hfp
  have hupper := hflat.length_le_of_subset hsubset
  have hlower : t * A.length ≤ (A.flatMap N).length := by
    clear hflat hsubset hupper hn hd hsub
    induction A with
    | nil => simp
    | cons p A ih =>
      have hp := hsize p (by simp)
      have ha := ih (fun q hq => hsize q (by simp [hq]))
      simp only [List.length_cons, Nat.mul_succ, List.flatMap_cons, List.length_append]
      omega
  exact Nat.le_trans hlower hupper

theorem transversal_arithmetic (M S t q : Nat)
    (hM : M = 2 * t * q) (hS : S ≤ M) (h : M - S ≤ (t-1)*q)
    (ht : 1 ≤ t) : (t+1)*q ≤ S := by
  have ht' : t-1+1 = t := by omega
  have hq : (t-1)*q + q = t*q := by
    calc
      (t-1)*q + q = (t-1)*q + 1*q := by simp
      _ = (t-1+1)*q := by rw [Nat.add_mul]
      _ = t*q := by rw [ht']
  have hsum : (t+1)*q = t*q+q := by simp [Nat.add_mul]
  rw [Nat.mul_assoc] at hM
  omega

theorem diameter_three {V : Type} (E : V → V → Prop) (vertical horizontal : V → V)
    (hv : ∀ u, Closed E u (vertical u))
    (hh : ∀ v, Closed E (horizontal v) v)
    (hcross : ∀ u v, Closed E (vertical u) (horizontal v)) :
    ∀ u v, ∃ a b, Closed E u a ∧ Closed E a b ∧ Closed E b v := by
  intro u v
  exact ⟨vertical u, horizontal v, hv u, hcross u v, hh v⟩

#print axioms isolation_lower
#print axioms target_budget
#print axioms transversal_arithmetic
#print axioms diameter_three

end PrivateTargets
