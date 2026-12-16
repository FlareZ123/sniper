import Std

/-! Representation-sensitive restricted sumsets when one summand is symmetric.
The bound works with noninjective doubling and hence also in even-order groups.
Only commutative cancellative additive algebra and finite lists are used. -/
namespace SymmetricRestrictedGeneral87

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

private theorem filter_nodup {α : Type} (p : α → Bool) {L : List α}
    (h : L.Nodup) : (L.filter p).Nodup := by
  induction L with
  | nil => simp
  | cons a l ih =>
    rw [List.nodup_cons] at h
    by_cases hp : p a = true
    · simp [hp,List.nodup_cons,ih h.2]
      exact fun ha => h.1 ha
    · simp [hp,ih h.2]

private theorem partition_length {α : Type} (p : α → Bool) (L : List α) :
    (L.filter p).length + (L.filter (fun x => !p x)).length = L.length := by
  induction L with
  | nil => simp
  | cons a l ih =>
    cases hp : p a <;> simp [hp] <;> omega

/-- R contains every distinct-summand sum; N contains every possible left
summand of a fixed ordinary sum a+b. With R and N duplicate-free, their
lengths are the corresponding cardinalities. Cancellation guarantees one
representation per possible left summand. -/
theorem representation_sensitive_bound {α : Type} [DecidableEq α]
    (add : α → α → α) (reflect : α → α) (t : α) (A B R N : List α)
    (assoc : ∀ a b c, add (add a b) c = add a (add b c))
    (comm : ∀ a b, add a b = add b a)
    (cancelR : ∀ ⦃a b c⦄, add a c = add b c → a = b)
    (hA : A.Nodup) (hB : B.Nodup)
    (hreflect : ∀ x ∈ B, reflect x ∈ B)
    (hcenter : ∀ x, add x (reflect x) = t)
    (a b : α) (ha : a ∈ A) (hb : b ∈ B)
    (hR : ∀ x ∈ A, ∀ y ∈ B, x ≠ y → add x y ∈ R)
    (hN : ∀ x ∈ A, ∀ y ∈ B, add x y = add a b → x ∈ N) :
    A.length + B.length ≤ R.length + N.length + 2 := by
  let c := reflect b
  have hc : c ∈ B := hreflect b hb
  have hbc : add b c = t := hcenter b
  have cancelL : ∀ ⦃x y z⦄, add z x = add z y → x = y := by
    intro x y z h
    apply cancelR (c := z)
    rw [comm x z, comm y z, h]
  let L := (B.erase a).map (add a)
  let P := A.erase c
  let test : α → Bool := fun x => decide (add c x ∈ L)
  let O := P.filter test
  let K := P.filter (fun x => !test x)
  let J := K.map (add c)
  have hP : P.Nodup := hA.erase c
  have hL : L.Nodup := map_nodup (add a) (fun _ _ h => cancelL h) (hB.erase a)
  have hJ : J.Nodup := map_nodup (add c) (fun _ _ h => cancelL h) (filter_nodup _ hP)
  have hO : O.Nodup := filter_nodup _ hP
  have hdis : ∀ z ∈ L, ∀ w ∈ J, z ≠ w := by
    intro z hz w hw he
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hw
    have ht := (List.mem_filter.mp hx).2
    have hnot : ¬add c x ∈ L := by simpa [test] using ht
    exact hnot (he ▸ hz)
  have hsub : L ++ J ⊆ R := by
    intro z hz
    rcases List.mem_append.mp hz with hz | hz
    · obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hz
      obtain ⟨hya,hyB⟩ := hB.mem_erase_iff.mp hy
      exact hR a ha y hyB (Ne.symm hya)
    · obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hz
      obtain ⟨hxc,hxA⟩ := hA.mem_erase_iff.mp (List.mem_filter.mp hx).1
      rw [comm]
      exact hR x hxA c hc hxc
  have hon : O ⊆ N := by
    intro x hx
    obtain ⟨hxP,ht⟩ := List.mem_filter.mp hx
    have hxL : add c x ∈ L := by simpa [test] using ht
    obtain ⟨y,hy,he⟩ := List.mem_map.mp hxL
    have hyB := List.mem_of_mem_erase hy
    have hz : add x (reflect y) = add a b := by
      apply cancelR (c := c)
      calc
        add (add x (reflect y)) c = add c (add x (reflect y)) := comm _ _
        _ = add (add c x) (reflect y) := (assoc _ _ _).symm
        _ = add (add a y) (reflect y) := by rw [he]
        _ = add a (add y (reflect y)) := assoc _ _ _
        _ = add a t := by rw [hcenter]
        _ = add (add a b) c := by rw [assoc,hbc]
    exact hN x (List.mem_of_mem_erase hxP) (reflect y) (hreflect y hyB) hz
  have hlen := (List.nodup_append.mpr ⟨hL,hJ,hdis⟩).length_le_of_subset hsub
  have hrep := hO.length_le_of_subset hon
  have hpart : O.length + K.length = P.length := partition_length test P
  have hlenL : B.length ≤ L.length + 1 := by
    simp [L,List.length_erase]
    split <;> omega
  have hlenP : A.length ≤ P.length + 1 := by
    simp [P,List.length_erase]
    split <;> omega
  have hlenJ : J.length = K.length := by simp [J]
  rw [List.length_append,hlenJ] at hlen
  omega

#print axioms representation_sensitive_bound
end SymmetricRestrictedGeneral87
