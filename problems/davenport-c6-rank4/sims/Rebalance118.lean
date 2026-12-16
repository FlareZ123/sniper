import Std

/- Arithmetic/finite binary support checks for the rebalancing theorem.
   These do not formalize the group-algebra or affine arguments. -/
namespace Rebalance118

theorem extreme_budget (p M z zC : Int)
    (_hp : 5 ≤ p) (hC : zC ≥ 4*p-5-M)
    (hz : z = 2*M+4+zC-3*p) (hcap : z ≤ 3*p-4) :
    M ≤ 2*p-3 := by omega

theorem equality_budget (p M z zC : Int)
    (_hp : 5 ≤ p) (hM : M = 2*p-3)
    (hC : zC ≥ 4*p-5-M)
    (hz : z = 2*M+4+zC-3*p) (hcap : z ≤ 3*p-4) :
    zC = 2*p-2 ∧ z = 3*p-4 := by omega

theorem p5_three_sat_counts (m a b c d : Int)
    (hm : 0 ≤ m ∧ m ≤ 1) (_ha : 0 ≤ a) (_hb : 0 ≤ b)
    (_hc : 0 ≤ c) (_hd : 0 ≤ d)
    (hs : 6+m+a+b+c+d=13)
    (hcap : 12+2*m+4 + (2*max a b+1)+(2*max c d+1) ≤ 26) :
    (m=1 ∧ a=b ∧ c=d) ∨
    (m=0 ∧ ((a=b ∧ (c=d+1 ∨ d=c+1)) ∨
             (c=d ∧ (a=b+1 ∨ b=a+1)))) := by
  omega

theorem final_multiplicities (a b c d : Int)
    (ha : 0 ≤ a ∧ a ≤ 2) (hb : 0 ≤ b ∧ b ≤ 2)
    (hc : 0 ≤ c ∧ c ≤ 2) (hd : 0 ≤ d ∧ d ≤ 2)
    (hs : a+b+c+d=7) :
    (a=1 ∧ b=2 ∧ c=2 ∧ d=2) ∨
    (a=2 ∧ b=1 ∧ c=2 ∧ d=2) ∨
    (a=2 ∧ b=2 ∧ c=1 ∧ d=2) ∨
    (a=2 ∧ b=2 ∧ c=2 ∧ d=1) := by omega

theorem balanced_pool_nilpotence (a b : Int)
    (_ha : 0 ≤ a) (_hb : 0 ≤ b) (hs : 1 ≤ a+b) :
    min 3 (a+2)+min 3 (b+2) ≥ 5 := by omega

theorem three_label_scalar : ∀ r s : Fin 5,
    r+s=1 → r*s+s*s=0 → s=0 ∧ r=1 := by decide

theorem repeated_contraction : ¬ ((0 : Fin 5)+(0 : Fin 5)=1) := by decide

-- The quotient labels of the four pools are 2,3,4,5 after deleting bit 1.
-- Every triple is independent, whereas all four xor to zero.
def pools : List Nat := [2,3,4,5]
def triples : List (Nat × Nat × Nat) := [(2,3,4),(2,3,5),(2,4,5),(3,4,5)]
theorem pool_triples_independent :
    triples.all (fun (a,b,c) => a != 0 && b != 0 && c != 0 &&
      a != b && a != c && b != c && (a ^^^ b ^^^ c) != 0) = true := by decide

theorem four_pool_relation : (2 ^^^ 3 ^^^ 4 ^^^ 5 : Nat)=0 := by decide

#print axioms extreme_budget
#print axioms equality_budget
#print axioms p5_three_sat_counts
#print axioms final_multiplicities
#print axioms balanced_pool_nilpotence
#print axioms three_label_scalar
#print axioms repeated_contraction
#print axioms pool_triples_independent
#print axioms four_pool_relation
end Rebalance118
