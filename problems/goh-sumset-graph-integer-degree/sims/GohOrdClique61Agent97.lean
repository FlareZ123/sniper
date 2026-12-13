import Lean

def B61 : List Nat := List.range 13
def C61 : List Nat := (List.range 10).map (fun x => x+21)
def sums61 (A B : List Nat) : List Nat :=
  (A.flatMap fun a => B.map fun b => (a+b)%61).eraseDups
def S61 : List Nat := sums61 B61 (B61 ++ C61)
def rc61 (A : List Nat) : List Nat :=
  (A.flatMap fun a => (A.filter (fun b => a != b)).map (fun b => (a+b)%61)).eraseDups

theorem literal_ordclique61 :
    B61.length = 13 ∧ C61.length = 10 ∧ S61.length = 43 ∧
    (B61.filter C61.contains).isEmpty = true ∧
    (rc61 C61 |>.filter S61.contains).isEmpty = true ∧
    ((C61.filter (fun x => S61.contains (2*x%61))) = [21]) := by decide

theorem exact_ratio61 : 43 * B61.length * (C61.length-1) = 117 * S61.length := by decide

theorem weighted_clique_gate (c d h : Nat) (hc : 2 ≤ c) (hdiag : h ≤ 1)
    (hdeg : d + 1 ≤ c) (ht : 2*(c-1) ≤ 2*d+h) : d = c-1 := by omega

theorem truncated_pack (r e f : Nat)
    (he : e > 0 → r+f ≤ 1) (hf : f > 0 → r+e ≤ 1)
    (hr : r > 0 → e ≤ 1 ∧ f ≤ 1) : min 2 r + min 2 e + min 2 f ≤ 2 := by omega

theorem pack_scalar (b c : Nat) (hb : 2 ≤ b) (hc : 2 ≤ c)
    (h : min 61 (2*c-2) + 2 * min 61 (b+c-2) ≤ 61) : b+2*c ≤ 33 := by omega

#print axioms literal_ordclique61
#print axioms exact_ratio61
#print axioms weighted_clique_gate
#print axioms truncated_pack
#print axioms pack_scalar
