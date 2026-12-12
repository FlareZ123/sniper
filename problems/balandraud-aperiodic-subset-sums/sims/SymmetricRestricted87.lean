import Std

/-! Finite-list proof of restricted doubling for a centrally symmetric set.
No external restricted-sum theorem, no Mathlib dependency.
The hypotheses below are the elementary algebraic properties of addition in an
abelian group of odd order. A reflection is x ↦ t − x.
-/
namespace SymmetricRestricted87

private theorem map_nodup {α β : Type} (f : α → β)
    (inj : ∀ ⦃x y⦄, f x = f y → x = y) {L : List α}
    (h : L.Nodup) : (L.map f).Nodup := by
  induction L with
  | nil => simp
  | cons a l ih =>
    rw [List.nodup_cons] at h
    rw [List.map_cons, List.nodup_cons]
    refine ⟨?_, ih h.2⟩
    intro hm
    obtain ⟨b, hb, heq⟩ := List.mem_map.mp hm
    exact h.1 (inj heq ▸ hb)

def Restricted {α : Type} (add : α → α → α) (A : List α) (z : α) : Prop :=
  ∃ x ∈ A, ∃ y ∈ A, x ≠ y ∧ add x y = z

/-- Two translated copies of a symmetric list, with their distinguished
points removed, are disjoint. The result gives the sharp 2|A|-3 bound. -/
theorem symmetric_restricted_double {α : Type} [DecidableEq α]
    (add : α → α → α) (reflect : α → α) (t : α) (A C : List α)
    (assoc : ∀ a b c, add (add a b) c = add a (add b c))
    (comm : ∀ a b, add a b = add b a)
    (cancelR : ∀ ⦃a b c⦄, add a c = add b c → a = b)
    (double_inj : ∀ ⦃a b⦄, add a a = add b b → a = b)
    (hA : A.Nodup) (hsize : 2 ≤ A.length)
    (hreflect : ∀ x ∈ A, reflect x ∈ A)
    (hcenter : ∀ x, add x (reflect x) = t)
    (u : α) (hu : u ∈ A)
    (missing : ¬ Restricted add A (add u u))
    (hC : ∀ z, Restricted add A z → z ∈ C) :
    2 * A.length ≤ C.length + 3 := by
  let v := reflect u
  have hv : v ∈ A := hreflect u hu
  have huv : add u v = t := hcenter u
  have cancelL : ∀ ⦃a b c⦄, add c a = add c b → a = b := by
    intro a b c h
    apply cancelR (c := c)
    rw [comm a c, comm b c, h]
  have unique : ∀ x ∈ A, ∀ y ∈ A, add x y = add u u → x = u ∧ y = u := by
    intro x hx y hy he
    have hxy : x = y := by
      by_cases h : x = y
      · exact h
      · exact False.elim (missing ⟨x, hx, y, hy, h, he⟩)
    subst y
    have hxu : x = u := double_inj he
    exact ⟨hxu, hxu⟩
  have hne : u ≠ v := by
    intro he
    have allu : A ⊆ [u] := by
      intro x hx
      have hsum : add x (reflect x) = add u u := by rw [hcenter, ← huv, ← he]
      have hx' := (unique x hx (reflect x) (hreflect x hx) hsum).1
      simp [hx']
    have hle := hA.length_le_of_subset allu
    simp at hle
    omega
  have overlap : ∀ x ∈ A, ∀ y ∈ A, add u x = add v y → y = u ∧ x = v := by
    intro x hx y hy hxy
    have hsum : add y (reflect x) = add u u := by
      apply cancelR (c := v)
      calc
        add (add y (reflect x)) v = add v (add y (reflect x)) := comm _ _
        _ = add (add v y) (reflect x) := (assoc _ _ _).symm
        _ = add (add u x) (reflect x) := by rw [hxy]
        _ = add u (add x (reflect x)) := assoc _ _ _
        _ = add u t := by rw [hcenter]
        _ = add (add u u) v := by rw [assoc, huv]
    have hyu := (unique y hy (reflect x) (hreflect x hx) hsum).1
    have hxv : x = v := by
      apply cancelL (c := u)
      rw [hxy, hyu, comm v u]
    exact ⟨hyu,hxv⟩
  let L := (A.erase u).map (add u)
  let R := ((A.erase v).erase u).map (add v)
  have hL : L.Nodup := map_nodup (add u) (fun _ _ h => cancelL h) (hA.erase u)
  have hR : R.Nodup := map_nodup (add v) (fun _ _ h => cancelL h) ((hA.erase v).erase u)
  have hdis : ∀ z ∈ L, ∀ w ∈ R, z ≠ w := by
    intro z hz w hw he
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hz
    obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hw
    have hyA := List.mem_of_mem_erase (List.mem_of_mem_erase hy)
    have hyu := (overlap x (List.mem_of_mem_erase hx) y hyA he).1
    exact ((hA.erase v).not_mem_erase) (hyu ▸ hy)
  have hsub : L ++ R ⊆ C := by
    intro z hz
    rcases List.mem_append.mp hz with hz | hz
    · obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hz
      obtain ⟨hxu,hxA⟩ := hA.mem_erase_iff.mp hx
      exact hC _ ⟨u,hu,x,hxA,Ne.symm hxu,rfl⟩
    · obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hz
      obtain ⟨_,hy'⟩ := (hA.erase v).mem_erase_iff.mp hy
      obtain ⟨hyv,hyA⟩ := hA.mem_erase_iff.mp hy'
      exact hC _ ⟨v,hv,y,hyA,Ne.symm hyv,rfl⟩
  have hnodup : (L ++ R).Nodup := List.nodup_append.mpr ⟨hL,hR,hdis⟩
  have hlen := hnodup.length_le_of_subset hsub
  have hu' : u ∈ A.erase v := (List.mem_erase_of_ne hne).mpr hu
  have hlenL : L.length = A.length - 1 := by
    simp [L,List.length_erase_of_mem hu]
  have hlenR : R.length = A.length - 2 := by
    simp [R,List.length_erase_of_mem hu',List.length_erase_of_mem hv]
    omega
  rw [List.length_append,hlenL,hlenR] at hlen
  omega

#print axioms symmetric_restricted_double
end SymmetricRestricted87
