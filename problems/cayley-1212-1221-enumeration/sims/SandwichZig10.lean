import SandwichCycle10

set_option linter.unusedSimpArgs false

namespace SandwichCycle10

-- All positions are translated by k, leaving distinct prefix slots 0,...,k-1.
def zigL (k i : Nat) : Nat := k+4*i
def zigU (k i : Nat) : Nat := k+4*i+10
def zigPre (k j : Nat) : Nat := if 3≤j ∧ j%2=1 then k+4*j-7 else k-j
def zigPost (k j : Nat) : Nat := if j≤k-2 ∧ j%2=0 then k+4*j+15 else 5*k+10+j

def zigP (k j : Nat) : List Nat :=
  if j=1 then [zigPre k j,zigL k j,k+9,zigU k j,zigPost k j]
  else if j=k then [zigPre k j,zigL k j,5*k+3,zigU k j,zigPost k j]
  else [zigPre k j,zigL k j,zigU k j,zigPost k j]

def zigPred (k j : Nat) : Nat :=
  if j=1 then 2 else if j=k then k-1 else if j%2=1 then j-2 else j+2

-- Explicit symbolic formula for every edge of the even zigzag family.
set_option maxHeartbeats 0 in
theorem zig_edge_iff (k i j : Nat) (hk : 4≤k) (hk2 : k%2=0)
    (hi : 1≤i ∧ i≤k) (hj : 1≤j ∧ j≤k) :
    edge (zigL k) (zigU k) (zigP k) (fun _=>2) i j ↔ i=zigPred k j := by
  unfold edge zigP zigPred
  split
  · rename_i h; subst j
    simp [zigPre,zigPost,zigL,zigU,cnt,inside,List.countP_cons]
    repeat (first | omega | split)
  · rename_i h1
    split
    · rename_i h; subst j
      simp [zigPre,zigPost,zigL,zigU,cnt,inside,List.countP_cons,hk2,show ¬ k≤k-2 by omega]
      repeat (first | omega | split)
    · rename_i hjk
      by_cases hj2 : j%2=1
      · have hj3 : 3≤j := by omega
        simp [zigPre,zigPost,zigL,zigU,cnt,inside,List.countP_cons,hj2,hj3]
        repeat (first | omega | split)
      · have hje : j%2=0 := by omega
        have hjle : j≤k-2 := by omega
        simp [zigPre,zigPost,zigL,zigU,cnt,inside,List.countP_cons,hj2,hje,hjle]
        repeat (first | omega | split)

-- Each list is the literal chronological occurrence list of its label.
theorem zig_order (k j : Nat) (hk : 4≤k) (hk2 : k%2=0)
    (hj : 1≤j ∧ j≤k) : (zigP k j).Pairwise (· < ·) := by
  by_cases h1 : j=1
  · subst j; simp [zigP,zigL,zigU,zigPre,zigPost]; omega
  · by_cases hk' : j=k
    · subst j
      simp [zigP,h1,zigL,zigU,zigPre,zigPost,hk2,show ¬k≤k-2 by omega]; omega
    · by_cases ho : j%2=1
      · have h3 : 3≤j := by omega
        simp [zigP,h1,hk',zigL,zigU,zigPre,zigPost,ho,h3]; omega
      · have he : j%2=0 := by omega
        have hle : j≤k-2 := by omega
        simp [zigP,h1,hk',zigL,zigU,zigPre,zigPost,he,hle]; omega

-- Different labels never share a coordinate. This licenses sorting the
-- combined occurrence lists to obtain an ordinary equality word.
set_option maxHeartbeats 0 in
theorem zig_disjoint (k i j p : Nat) (hk : 4≤k) (hk2 : k%2=0)
    (hi : 1≤i ∧ i≤k) (hj : 1≤j ∧ j≤k) (hne : i≠j)
    (hp : p ∈ zigP k i) (hq : p ∈ zigP k j) : False := by
  unfold zigP at hp hq
  split at hp <;> (try split at hp) <;>
  split at hq <;> (try split at hq) <;>
  simp [zigPre,zigPost,zigL,zigU] at hp hq <;>
  repeat (first | omega | split at hp | split at hq | (rcases hp with hp|hp) | (rcases hq with hq|hq))

#print axioms zig_order
#print axioms zig_disjoint
#print axioms zig_edge_iff
end SandwichCycle10
