import Std
namespace GohM3Agent120

def triples6 : List (List Nat) :=
  [[0,1,2],[0,1,3],[0,1,4],[0,1,5],
   [0,2,3],[0,2,4],[0,2,5],
   [0,3,4],[0,3,5],[0,4,5],
   [1,2,3],[1,2,4],[1,2,5],
   [1,3,4],[1,3,5],[1,4,5],
   [2,3,4],[2,3,5],[2,4,5],[3,4,5]]

def sumset6 (B : List Nat) : List Nat :=
  (List.range 6).filter (fun z =>
    B.any (fun x => B.any (fun y => decide ((x+y)%6=z))))

theorem three_subset_sumset_ne_four :
    ∀ B, B ∈ triples6 → (sumset6 B).length ≠ 4 := by
  decide

theorem m3_uv_options (u v s : Nat)
    (hu : 3 ≤ u) (hv : 5 ≤ v) (hs : u+v=s) (hsmax : s ≤ 11) :
    (u=3 ∧ v=6 ∧ s=9) ∨
    (u=4 ∧ v=5 ∧ s=9) ∨
    (u=4 ∧ v=6 ∧ s=10) ∨
    (u=4 ∧ v=7 ∧ s=11) ∨
    (u=5 ∧ v=5 ∧ s=10) ∨
    (u=5 ∧ v=6 ∧ s=11) ∨
    (u=6 ∧ v=5 ∧ s=11) := by omega

#print axioms three_subset_sumset_ne_four
#print axioms m3_uv_options
end GohM3Agent120
