import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 4000000
namespace FlipAtlas3

def graph6 (s : String) (i j : Nat) : Bool :=
  if i == j then false else
    let a := min i j
    let b := max i j
    let k := b * (b-1) / 2 + a
    let c := s.toList[k/6+1]?.getD '?'
    (c.toNat-63).testBit (5-k%6)

def oriented (s : String) (flip : Bool) (i j : Nat) : Bool :=
  if i == j then false else graph6 s i j != flip

def described (core : List Nat) (attachments : List (Nat × List Nat))
    (outside : List (Nat × Nat)) (i j : Nat) : Bool :=
  i != j && ((core.contains i && core.contains j) ||
    attachments.any (fun (v, ns) => (v == i && ns.contains j) || (v == j && ns.contains i)) ||
    outside.any (fun (a,b) => (a == i && b == j) || (a == j && b == i)))

theorem g1 : ∀ i j : Fin 8, oriented "G??}^k" true i j =
  described [0,1,2,3,4] [(5,[0,1]),(6,[2,3]),(7,[4])] [] i j := by decide

theorem g2 : ∀ i j : Fin 8, oriented "G??y|[" true i j =
  described [0,1,2,3,4] [(5,[0,1]),(6,[0,2]),(7,[1,3])] [] i j := by decide

theorem g3 : ∀ i j : Fin 8, oriented "G?Kyy{" false i j =
  described [3,4,5,6,7] [(0,[]),(1,[6,7]),(2,[4,5])] [] i j := by decide

theorem g4 : ∀ i j : Fin 9, oriented "H??@}^r" true i j =
  described [0,1,2,3,4,5] [(6,[0,1]),(7,[2,3]),(8,[4,5])] [] i j := by decide

theorem g5 : ∀ i j : Fin 9, oriented "H??x}^N" false i j =
  described [4,5,6,7,8] [(0,[7,8]),(1,[7,8]),(2,[5,6]),(3,[5,6])] [] i j := by decide

theorem g6 : ∀ i j : Fin 9, oriented "H??y|^N" false i j =
  described [4,5,6,7,8] [(0,[7,8]),(1,[6,8]),(2,[5,7]),(3,[5,6])] [] i j := by decide

theorem g7 : ∀ i j : Fin 10, oriented "I???@~N{w" true i j =
  described [0,1,2,3,4,5,6] [(7,[0,1]),(8,[2,3]),(9,[4,5])] [] i j := by decide

theorem g8 : ∀ i j : Fin 8, oriented "G?Ku]W" true i j =
  described [0,1,2,3] [(4,[0,1]),(5,[0,1]),(6,[2,3]),(7,[2,3])] [(4,5),(6,7)] i j := by decide

theorem g9 : ∀ i j : Fin 8, oriented "G??}^o" true i j =
  described [0,1,2,3,4] [(5,[0,1]),(6,[2,3]),(7,[])] [(5,7),(6,7)] i j := by decide

theorem g10 : ∀ i j : Fin 9, oriented "H??@}^{" true i j =
  described [0,1,2,3,4,5] [(6,[0,1]),(7,[2,3]),(8,[])] [(6,8),(7,8)] i j := by decide

theorem root_budget (r m : Nat) (hr : 5 ≤ r ∧ r ≤ 7) (hm : 1 ≤ m ∧ m ≤ 2) :
  r*(r-1)/2+1 ≤ (11-m)*(11-m) := by
  have h : r = 5 ∨ r = 6 ∨ r = 7 := by omega
  have h' : m = 1 ∨ m = 2 := by omega
  rcases h with h | h | h <;> rcases h' with h' | h' <;> subst r <;> subst m <;> decide

theorem blocks_budget : 6+10*16+15+1 ≤ 16*16 := by decide

theorem guard_common {V : Type} (adj : V → V → Prop) (C R : V → Prop) (x y : V)
    (cover : ∀ z, adj x z → adj y z → C z ∨ R z)
    (zero : ∀ z, R z → adj x z → adj y z → False) :
    ∀ z, adj x z → adj y z → C z := by
  intro z hx hy
  rcases cover z hx hy with hc | hr
  · exact hc
  · exact False.elim (zero z hr hx hy)

#print axioms g1
#print axioms g2
#print axioms g3
#print axioms g4
#print axioms g5
#print axioms g6
#print axioms g7
#print axioms g8
#print axioms g9
#print axioms g10
#print axioms root_budget
#print axioms blocks_budget
#print axioms guard_common
end FlipAtlas3
