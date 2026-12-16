import Lean

def B61 : List Nat := List.range 12
def C61 : List Nat := (List.range 10).map (· + 21)
def sums61 (A B : List Nat) : List Nat :=
  (A.flatMap fun a => B.map fun b => (a+b)%61).eraseDups
def S61 : List Nat := sums61 B61 (B61 ++ C61)
def CC61 : List Nat := sums61 C61 C61

theorem literal_clique61 :
    B61.length = 12 ∧ C61.length = 10 ∧ S61.length = 42 ∧
    (B61.filter C61.contains).isEmpty = true ∧
    (CC61.filter S61.contains).isEmpty = true := by decide

theorem ratio61 : 7 * B61.length * (2*C61.length-1) = 38 * S61.length := by decide

theorem strict_gap61 : 38*43 < 234*7 := by decide

-- Disjoint difference sets and Cauchy--Davenport imply this scalar bound.
theorem packing61 (b c d e : Nat) (hb : 0 < b) (hc : 0 < c)
    (hd : 2*c-1 ≤ d) (he : b+c-1 ≤ e) (h : d+2*e ≤ 61) : b+2*c ≤ 32 := by omega

#print axioms literal_clique61
#print axioms ratio61
#print axioms strict_gap61
#print axioms packing61
