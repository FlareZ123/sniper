import Std

set_option warningAsError true
set_option autoImplicit false
namespace LauBound91

-- All path positions are one-based. L >= 1 is the number of edges.
def edge (L i : Nat) : Nat :=
  if i % 2 = 1 then (i+1)/2 else (L+1)/2 + i/2

def baseVertex (L i : Nat) : Nat := 2*L-i

def vertex (L i : Nat) : Nat :=
  if i % 2 = 0 then baseVertex L (i-1)
  else if i+1 < L then baseVertex L (i+1)
  else baseVertex L i

def weight (L i : Nat) : Nat := edge L i + edge L (i+1) + vertex L i

theorem edge_range {L i : Nat} (hi : 1 ≤ i) (hL : i ≤ L) :
    1 ≤ edge L i ∧ edge L i ≤ L := by
  unfold edge
  split <;> omega

theorem edge_injective {L i j : Nat} (hi : 1 ≤ i) (hj : 1 ≤ j)
    (hiL : i ≤ L) (hjL : j ≤ L) (he : edge L i = edge L j) : i = j := by
  unfold edge at he
  split at he <;> split at he <;> omega

theorem edge_surjective {L x : Nat} (hx : 1 ≤ x) (hxL : x ≤ L) :
    ∃ i, 1 ≤ i ∧ i ≤ L ∧ edge L i = x := by
  by_cases h : x ≤ (L+1)/2
  · refine ⟨2*x-1, ?_, ?_, ?_⟩
    · omega
    · omega
    · unfold edge; split <;> omega
  · refine ⟨2*(x-(L+1)/2), ?_, ?_, ?_⟩
    · omega
    · omega
    · unfold edge; split <;> omega

theorem consecutive_sum {L i : Nat} :
    edge L i + edge L (i+1) = (L+1)/2+i+1 := by
  unfold edge
  split <;> split <;> omega

def swapIndex (L i : Nat) : Nat :=
  if i % 2 = 0 then i-1 else if i+1 < L then i+1 else i

theorem swap_range {L i : Nat} (hi : 1 ≤ i) (hiL : i < L) :
    1 ≤ swapIndex L i ∧ swapIndex L i < L := by
  unfold swapIndex; split <;> (try split) <;> omega

theorem swap_involution {L i : Nat} (hi : 1 ≤ i) (hiL : i < L) :
    swapIndex L (swapIndex L i) = i := by
  unfold swapIndex
  split <;> (try split) <;> (try split) <;> (try split) <;> omega

theorem vertex_via_swap {L i : Nat} : vertex L i = 2*L-swapIndex L i := by
  unfold vertex baseVertex swapIndex; split <;> (try split) <;> (try split) <;> rfl

theorem vertex_range {L i : Nat} (hi : 1 ≤ i) (hiL : i < L) :
    L < vertex L i ∧ vertex L i < 2*L := by
  rw [vertex_via_swap]; have := swap_range hi hiL; omega

theorem vertex_injective {L i j : Nat} (hi : 1 ≤ i) (hj : 1 ≤ j)
    (hiL : i < L) (hjL : j < L) (he : vertex L i = vertex L j) : i = j := by
  rw [vertex_via_swap,vertex_via_swap] at he
  have ri := swap_range hi hiL
  have rj := swap_range hj hjL
  have h : swapIndex L i = swapIndex L j := by omega
  have h2 := congrArg (swapIndex L) h
  rw [swap_involution hi hiL,swap_involution hj hjL] at h2
  exact h2

theorem vertex_surjective {L x : Nat} (hx : L < x) (hxL : x < 2*L) :
    ∃ i, 1 ≤ i ∧ i < L ∧ vertex L i = x := by
  have h1 : 1 ≤ 2*L-x := by omega
  have h2 : 2*L-x < L := by omega
  refine ⟨swapIndex L (2*L-x), (swap_range h1 h2).1, (swap_range h1 h2).2, ?_⟩
  rw [vertex_via_swap,swap_involution h1 h2]; omega

def center (L : Nat) : Nat := 2*L+(L+1)/2+1

theorem weight_even {L i : Nat} (hi : 1 ≤ i) (hiL : i < L) (he : i % 2 = 0) :
    weight L i = center L+1 := by
  unfold weight; rw [consecutive_sum]; unfold vertex baseVertex center
  simp only [he, ite_eq_left]; omega

theorem weight_odd_paired {L i : Nat} (hi : 1 ≤ i) (hiL : i+1 < L) (he : i % 2 = 1) :
    weight L i + 1 = center L := by
  unfold weight; rw [consecutive_sum]; unfold vertex baseVertex center
  have hne : ¬ i % 2 = 0 := by omega
  simp only [hne, ite_false, hiL, ite_eq_left]; omega

theorem weight_last_odd {L i : Nat} (hi : 1 ≤ i) (hiL : i+1 = L) (he : i % 2 = 1) :
    weight L i = center L := by
  unfold weight; rw [consecutive_sum]; unfold vertex baseVertex center
  have hne : ¬ i % 2 = 0 := by omega
  have hlt : ¬ i+1 < L := by omega
  simp only [hne, ite_false, hlt]; omega

theorem weight_three {L i : Nat} (hi : 1 ≤ i) (hiL : i < L) :
    weight L i = center L+1 ∨ weight L i+1 = center L ∨ weight L i = center L := by
  by_cases h : i % 2 = 0
  · exact Or.inl (weight_even hi hiL h)
  · have ho : i % 2 = 1 := by omega
    by_cases h2 : i+1 < L
    · exact Or.inr (Or.inl (weight_odd_paired hi h2 ho))
    · exact Or.inr (Or.inr (weight_last_odd hi (by omega) ho))

theorem proper_internal {L i : Nat} (hi : 1 ≤ i) (hiL : i+1 < L) :
    weight L i ≠ weight L (i+1) := by
  by_cases h : i % 2 = 0
  · have a := weight_even hi (by omega : i<L) h
    have ho : (i+1) % 2 = 1 := by omega
    by_cases h2 : i+2 < L
    · have b := weight_odd_paired (by omega : 1≤i+1) (by omega : i+1+1<L) ho
      omega
    · have b := weight_last_odd (by omega : 1≤i+1) (by omega : i+1+1=L) ho
      omega
  · have a := weight_odd_paired hi hiL (by omega : i%2=1)
    have b := weight_even (by omega : 1≤i+1) hiL (by omega : (i+1)%2=0)
    omega

-- A selected reservoir vertex has even position, at least two edges
-- away from the endpoints, with both neighboring odd positions paired.
def reservoir (L i : Nat) : Prop := 2 ≤ i ∧ i+3 ≤ L ∧ i%2=0

theorem reservoir_neighbors {L i : Nat} (h : reservoir L i) :
    weight L (i-1)+1 = center L ∧ weight L (i+1)+1 = center L := by
  rcases h with ⟨h1,h2,h3⟩
  exact ⟨weight_odd_paired (by omega) (by omega) (by omega),
    weight_odd_paired (by omega) (by omega) (by omega)⟩

theorem reservoir_interior {L i : Nat} (h : reservoir L i) : 1 < i ∧ i+1 < L := by
  rcases h with ⟨h1,h2,_⟩; omega

theorem reservoir_independent {L i j : Nat} (h : reservoir L i) (h' : reservoir L j) :
    i+1 ≠ j := by
  rcases h with ⟨_,_,a⟩; rcases h' with ⟨_,_,b⟩; omega

theorem reservoir_collision_unique {L i j a w : Nat}
    (h1 : a+edge L i+edge L (i+1)=w)
    (h2 : a+edge L j+edge L (j+1)=w) : i=j := by
  have h1' : a+(edge L i+edge L (i+1))=w := by omega
  have h2' : a+(edge L j+edge L (j+1))=w := by omega
  rw [consecutive_sum] at h1' h2'; omega

def reservoirCount (L : Nat) : Nat := (L-3)/2

theorem reservoir_count_lower (L : Nat) : L ≤ 2*reservoirCount L+4 := by
  unfold reservoirCount; omega

theorem reservoir_enumeration {L j : Nat} (hj : 1≤j) (hL : j≤reservoirCount L) :
    reservoir L (2*j) := by
  unfold reservoirCount at hL; unfold reservoir; omega

theorem reservoir_exhaust {L i : Nat} (h : reservoir L i) :
    ∃ j, 1≤j ∧ j≤reservoirCount L ∧ i=2*j := by
  rcases h with ⟨h1,h2,h3⟩
  refine ⟨i/2, ?_, ?_, ?_⟩ <;> (try unfold reservoirCount) <;> omega

def countR (ls : List Nat) : Nat := (ls.map reservoirCount).sum

theorem reservoir_sum_bound (ls : List Nat) : ls.sum ≤ 2*countR ls + 4*ls.length := by
  induction ls with
  | nil => simp [countR]
  | cons L ls ih =>
    have h := reservoir_count_lower L
    simp only [List.sum_cons,List.length_cons,countR,List.map_cons] at ih ⊢
    omega

-- Suppression identities are checked separately from the graph-theoretic
-- construction; R is the reservoir size.
theorem general_short_graph_bound {n m h p d R : Nat}
    (hm : m+h=n+p) (hr : m≤2*R+4*p)
    (small : R<h+d+p) : n < 3*h+2*d+5*p := by omega

theorem unified_graph_bound {n h p d : Nat} (hh : 1≤h)
    (hcases : n<3*h+2*d+5*p ∨ n≤3*p+2*h) :
    n≤3*h+2*d+5*p-1 := by omega

-- The excess s=mu-c may be negative if there are tree components;
-- integers avoid truncation in the no-isolates leaf estimate.
theorem leaf_bound {n s c h p d l : Int}
    (hh : h≤2*s+2*l+c) (hp : p=h+s) (hd : d≤2*s+l+2)
    (bound : n<3*h+2*d+5*p) : n≤25*s+18*l+8*c+3 := by omega

theorem leaf_many_vertices_bound {n s c h p l : Int}
    (hh : h≤2*s+2*l+c) (hp : p=h+s) (hpos : 1≤h) (ppos : 0≤p)
    (dpos : 0≤2*s+l+2) (bound : n≤3*p+2*h) :
    n≤25*s+18*l+8*c+3 := by omega

theorem short_graph_bound {n m s h p d R : Nat}
    (hm : m=n+s) (hp : p=h+s) (hr : m≤2*R+4*p)
    (small : R<h+d+p) : n < 3*h+2*d+5*p := by omega

theorem degree_two_bound {n s c h p d : Nat}
    (hh : h≤2*s+c) (hp : p=h+s) (hd : d≤2*s+2)
    (bound : n<3*h+2*d+5*p) : n≤25*s+8*c+3 := by omega

theorem even_graph_bound {n s c h p d : Nat}
    (hh : h≤s+c) (hp : p=h+s) (hd : d≤2*s+2)
    (bound : n<3*h+2*d+5*p) : n≤17*s+8*c+3 := by omega

theorem many_vertices_bound {s c h p : Nat}
    (hh : h≤2*s+c) (hp : p=h+s) : 3*p+2*h ≤ 13*s+5*c := by omega

theorem many_vertices_even_bound {s c h p : Nat}
    (hh : h≤s+c) (hp : p=h+s) : 3*p+2*h ≤ 8*s+5*c := by omega

#print axioms edge_range
#print axioms edge_injective
#print axioms edge_surjective
#print axioms consecutive_sum
#print axioms swap_range
#print axioms swap_involution
#print axioms vertex_range
#print axioms vertex_injective
#print axioms vertex_surjective
#print axioms weight_three
#print axioms proper_internal
#print axioms reservoir_neighbors
#print axioms reservoir_interior
#print axioms reservoir_independent
#print axioms reservoir_collision_unique
#print axioms reservoir_enumeration
#print axioms reservoir_exhaust
#print axioms reservoir_sum_bound
#print axioms general_short_graph_bound
#print axioms unified_graph_bound
#print axioms leaf_bound
#print axioms leaf_many_vertices_bound
#print axioms short_graph_bound
#print axioms degree_two_bound
#print axioms even_graph_bound
#print axioms many_vertices_bound
#print axioms many_vertices_even_bound

end LauBound91
