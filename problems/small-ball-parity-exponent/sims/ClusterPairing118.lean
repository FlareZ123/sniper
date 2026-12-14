import Std

/-! Generic labeled pairing correspondence and division-free uniform-fiber transfer.
    The analytic small-ball theorem also uses nonformalized Euclidean and external inputs. -/
namespace ClusterPairing118
variable {α : Type}
private theorem all_pos (s : α → Bool) (a : List α)
    (h : ∀ x ∈ a, s x = true) : a.filter s = a :=
  List.filter_eq_self.mpr h
private theorem all_neg (s : α → Bool) (a : List α)
    (h : ∀ x ∈ a, s x = false) : a.filter s = [] := by
  apply List.filter_eq_nil_iff.mpr
  intro x hx
  simp [h x hx]
private theorem pair_sign_maps (s : α → Bool) (p : List (α × α))
    (hs : ∀ x ∈ p, s x.1 = true ∧ s x.2 = false) :
    (∀ x ∈ p.map Prod.fst, s x = true) ∧
    (∀ x ∈ p.map Prod.snd, s x = false) := by
  constructor
  · intro x hx
    obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hx
    exact (hs y hy).1
  · intro x hx
    obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hx
    exact (hs y hy).2
theorem pairing_to_orders (l : List α) (s : α → Bool) (p : List (α × α))
    (hp : (p.map Prod.fst ++ p.map Prod.snd).Perm l)
    (hs : ∀ x ∈ p, s x.1 = true ∧ s x.2 = false) :
    (p.map Prod.fst).Perm (l.filter s) ∧
    (p.map Prod.snd).Perm (l.filter (fun x => !s x)) := by
  obtain ⟨hpos, hneg⟩ := pair_sign_maps s p hs
  constructor
  · have h := hp.filter s
    simpa [List.filter_append, all_pos s _ hpos, all_neg s _ hneg] using h
  · have h := hp.filter (fun x => !s x)
    have hp' : ∀ x ∈ p.map Prod.fst, (!s x) = false := by
      intro x hx; simp [hpos x hx]
    have hn' : ∀ x ∈ p.map Prod.snd, (!s x) = true := by
      intro x hx; simp [hneg x hx]
    simpa [List.filter_append, all_neg _ _ hp', all_pos _ _ hn'] using h
theorem orders_to_pairing (l : List α) (s : α → Bool) (a b : List α)
    (ha : a.Perm (l.filter s)) (hb : b.Perm (l.filter (fun x => !s x)))
    (he : (l.filter s).length = (l.filter (fun x => !s x)).length) :
    let p := a.zip b
    (p.map Prod.fst = a) ∧ (p.map Prod.snd = b) ∧
    (p.map Prod.fst ++ p.map Prod.snd).Perm l ∧
    (∀ x ∈ p, s x.1 = true ∧ s x.2 = false) := by
  have hab : a.length = b.length := ha.length_eq.trans (he.trans hb.length_eq.symm)
  dsimp
  have hfst := List.map_fst_zip (Nat.le_of_eq hab)
  have hsnd := List.map_snd_zip (Nat.le_of_eq hab.symm)
  refine ⟨hfst, hsnd, ?_, ?_⟩
  · rw [hfst, hsnd]
    exact (ha.append hb).trans (List.filter_append_perm s l)
  · intro x hx
    have hx1 : x.1 ∈ a := by
      rw [← hfst]; exact List.mem_map.mpr ⟨x, hx, rfl⟩
    have hx2 : x.2 ∈ b := by
      rw [← hsnd]; exact List.mem_map.mpr ⟨x, hx, rfl⟩
    have h1 := (List.mem_filter.mp (ha.mem_iff.mp hx1)).2
    have h2 := (List.mem_filter.mp (hb.mem_iff.mp hx2)).2
    exact ⟨h1, by simpa using h2⟩
theorem pairing_orders_injective (p q : List (α × α))
    (h1 : p.map Prod.fst = q.map Prod.fst)
    (h2 : p.map Prod.snd = q.map Prod.snd) : p = q := by
  calc
    p = (p.map Prod.fst).zip (p.map Prod.snd) := List.zip_of_prod rfl rfl
    _ = (q.map Prod.fst).zip (q.map Prod.snd) := by rw [h1,h2]
    _ = q := (List.zip_of_prod rfl rfl).symm
theorem uniform_fiber_transfer (M P S B C G : Nat)
    (hm : 0 < M) (ht : C*M = P*S) (hg : P*B ≤ G*M) :
    C*B ≤ G*S := by
  apply Nat.le_of_mul_le_mul_right (c := M) _ hm
  calc
    C*B*M = C*M*B := by ac_rfl
    _ = P*S*B := by rw [ht]
    _ = P*B*S := by ac_rfl
    _ ≤ G*M*S := Nat.mul_le_mul_right S hg
    _ = G*S*M := by ac_rfl
theorem pairing_balanced (l : List α) (s : α → Bool) (p : List (α × α))
    (hp : (p.map Prod.fst ++ p.map Prod.snd).Perm l)
    (hs : ∀ x ∈ p, s x.1 = true ∧ s x.2 = false) :
    (l.filter s).length = (l.filter (fun x => !s x)).length := by
  obtain ⟨h1,h2⟩ := pairing_to_orders l s p hp hs
  calc
    (l.filter s).length = (p.map Prod.fst).length := h1.length_eq.symm
    _ = (p.map Prod.snd).length := by simp
    _ = (l.filter (fun x => !s x)).length := h2.length_eq
#print axioms pairing_to_orders
#print axioms orders_to_pairing
#print axioms pairing_orders_injective
#print axioms uniform_fiber_transfer
#print axioms pairing_balanced
end ClusterPairing118
