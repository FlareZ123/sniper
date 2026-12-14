import Std

namespace EdgeKE33

-- A finite independent set represented by a list (distinctness is separate).
def Indep (A : Nat → Nat → Prop) (s : List Nat) : Prop :=
  ∀ x ∈ s, ∀ y ∈ s, ¬ A x y

-- Delete an undirected edge.
def Delete (A : Nat → Nat → Prop) (u w : Nat) (x y : Nat) : Prop :=
  A x y ∧ ¬ ((x = u ∧ y = w) ∨ (x = w ∧ y = u))

-- Replace the endpoint u of a critical nonmatching edge by its leaf partner v.
def swap (s : List Nat) (u v : Nat) : List Nat :=
  s.map (fun x => if x = u then v else x)

theorem swap_length (s : List Nat) (u v : Nat) :
    (swap s u v).length = s.length := by simp [swap]

theorem swap_independent (A : Nat → Nat → Prop) (s : List Nat)
    (u v w : Nat) (_huv : u ≠ v)
    (hsym : ∀ x y, A x y → A y x)
    (hloop : ∀ x, ¬ A x x)
    (hleaf : ∀ x, A v x → x = u)
    (hs : Indep (Delete A u w) s) : Indep A (swap s u v) := by
  intro x hx y hy hxy
  simp only [swap, List.mem_map] at hx hy
  obtain ⟨a, ha, rfl⟩ := hx
  obtain ⟨b, hb, rfl⟩ := hy
  by_cases h1 : a = u <;> by_cases h2 : b = u
  · simp [h1,h2] at hxy
    exact hloop v hxy
  · simp [h1,h2] at hxy
    exact h2 (hleaf b hxy)
  · simp [h1,h2] at hxy
    exact h1 (hleaf a (hsym a v hxy))
  · simp [h1,h2] at hxy
    apply hs a ha b hb
    exact ⟨hxy, by simp [h1,h2]⟩

-- Replacing u by v in a list avoiding v is injective on its elements.
theorem swap_injective_on (s : List Nat) (u v : Nat) (hv : v ∉ s)
    (a b : Nat) (ha : a ∈ s) (hb : b ∈ s)
    (h : (if a = u then v else a) = (if b = u then v else b)) : a = b := by
  by_cases h1 : a = u <;> by_cases h2 : b = u
  · omega
  · simp [h1,h2] at h
    subst b
    exact False.elim (hv hb)
  · simp [h1,h2] at h
    subst a
    exact False.elim (hv ha)
  · simpa [h1,h2] using h

theorem swap_nodup (s : List Nat) (u v : Nat) (hs : s.Nodup) (hv : v ∉ s) :
    (swap s u v).Nodup := by
  induction s with
  | nil => simp [swap]
  | cons a t ih =>
    simp only [List.nodup_cons] at hs
    simp only [swap, List.map_cons, List.nodup_cons]
    constructor
    · intro hm
      obtain ⟨b, hb, heq⟩ := List.mem_map.mp hm
      have hab : b = a := swap_injective_on (a::t) u v hv b a (by simp [hb]) (by simp) heq
      exact hs.1 (hab ▸ hb)
    · exact ih hs.2 (fun h => hv (by simp [h]))

-- The nonisolated critical subgraph contains all 2m matched vertices.
-- t is the number of its unmatched vertices, s the total unmatched count.
theorem defect_reduction (m s t a b d : Nat) (ht : t ≤ s)
    (ha : a + 1 = m+s) (hb : b + (s-t) = a)
    (hd : 2*b + d = 2*m+t) : t+d = 2 := by omega

theorem unmatched_at_most_one (m t d : Nat) (h : t+d=2)
    (hzero : d=0 → 2*m+t ≤ 2*m) : t≤1 := by
  by_cases h0 : d=0
  · have := hzero h0; omega
  · omega

-- p edges from K2 components; the other component(s) account for surplus ≤2.
theorem global_edge_bound (m t p e v d : Nat)
    (ht : t+d=2) (hv : v=2*m+t) (he : e+p≤v+d) : e≤2*m+2 := by omega

theorem vertex_edge_bound (m p e v : Nat) (hv : v=2*m+1)
    (he : e+p≤v) : e≤2*m+1 := by omega

-- Degree-3 excess yields the optional-vertex bound by handshaking.
theorem optional_edge_bound (e w b : Nat) (hb : b≤4)
    (hd : 2*e≤2*w+b) : e≤w+2 := by omega

-- Branch-set counting in a totally odd K4 subdivision.
theorem branch_score (k : Nat) (hk : k≤4) :
    2*k ≤ k*(k-1)+2 := by
  have h : k=0 ∨ k=1 ∨ k=2 ∨ k=3 ∨ k=4 := by omega
  rcases h with rfl | rfl | rfl | rfl | rfl <;> decide

theorem even_cut_optimal_branches (k : Nat) (hk : k≤4) (bonus : Nat)
    (hb : bonus≤1) (hm : bonus=1 → 2≤k)
    (hopt : 4+k*(k-1) ≤ 2*k+2*bonus) : k=2 ∧ bonus=1 := by
  have h : k=0 ∨ k=1 ∨ k=2 ∨ k=3 ∨ k=4 := by omega
  rcases h with rfl | rfl | rfl | rfl | rfl <;> simp_all <;> omega

theorem odd_cut_optimal_branches (k : Nat) (hk : k≤4) (bonus : Nat)
    (hb : bonus≤1) (hm : bonus=1 → k≤2)
    (hopt : 4+k*(k-1) ≤ 2*k+2*bonus) : (k=1 ∨ k=2) ∧ bonus=1 := by
  have h : k=0 ∨ k=1 ∨ k=2 ∨ k=3 ∨ k=4 := by omega
  rcases h with rfl | rfl | rfl | rfl | rfl <;> simp_all <;> omega

#print axioms swap_length
#print axioms swap_independent
#print axioms swap_injective_on
#print axioms swap_nodup
#print axioms defect_reduction
#print axioms unmatched_at_most_one
#print axioms global_edge_bound
#print axioms vertex_edge_bound
#print axioms optional_edge_bound
#print axioms branch_score
#print axioms even_cut_optimal_branches
#print axioms odd_cut_optimal_branches
end EdgeKE33
