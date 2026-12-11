import Std
namespace MatchingCatenary71

-- All variables here are integer budgets; products such as h*B are
-- supplied as their exact values by the manuscript's parameterization.
theorem anchor_residual (q n h HB : Nat)
    (hq : HB+h ≤ q) (hn : 2 ≤ n) :
    HB ≤ q-h ∧ 1 ≤ n-1 := by omega

theorem atom_anchor_bridge (q n h HB p t : Nat)
    (hq : HB+h+p ≤ q) (hn : t+2 ≤ n) :
    HB ≤ q-p-h ∧ 1 ≤ n-t-1 := by omega

-- Choose one small quotient p in a short all-small construction so its
-- deletion still leaves the anchor and an infinite-column residual.
-- U is 2h-1, T=B*U, HB=h*B, and q lies between h(B+2) and (B+1)U.
theorem choose_small_bridge (q h U T HB : Nat)
    (hh : h ≤ U) (ht : HB+h ≤ T)
    (hlo : HB+2*h ≤ q) (hhi : q ≤ T+U) :
    ∃ p, h ≤ p ∧ p ≤ U ∧ q-p ≤ T ∧ HB+h+p ≤ q := by
  refine ⟨max h (q-T), ?_, ?_, ?_, ?_⟩ <;> omega

-- The special high-quotient zero-residue carry construction has a
-- residue-zero last trivial atom that is directly adjacent to the anchor.
theorem carry_bridge (q d h HB n : Nat)
    (hq : HB+2*h+d ≤ q) (hn : 3 ≤ n) :
    let p := q-d-HB-h
    h ≤ p ∧ HB ≤ q-p-h ∧ 1 ≤ n-2 := by
  dsimp
  omega

-- B>=2,h>=2 imply B(2h-1)>=h(B+1), the allocation inequality.
theorem block_capacity (B h : Nat) (hB : 2 ≤ B) (hh : 2 ≤ h) :
    h*(B+1) ≤ (2*h-1)*B := by
  have h1 : h ≤ 2*(h-1) := by omega
  have h2 := Nat.mul_le_mul_right (h-1) hB
  have h3 : h ≤ B*(h-1) := Nat.le_trans h1 h2
  have he : 2*h-1 = h+(h-1) := by omega
  rw [he,Nat.add_mul,Nat.mul_add,Nat.mul_one,Nat.mul_comm h B,Nat.mul_comm (h-1) B]
  omega

-- q>Q=(2h-1)(B+1) and d<=B(h-1) imply q>=h(B+2)+d.
theorem high_carry_budget (B h q d : Nat) (hh : 1 ≤ h)
    (hd : d ≤ B*(h-1)) (hq : (2*h-1)*(B+1) < q) :
    h*(B+2)+d ≤ q := by
  have he : 2*h-1 = h+(h-1) := by omega
  rw [he,Nat.add_mul,Nat.mul_add,Nat.mul_one,Nat.mul_add,Nat.mul_one,
    Nat.mul_comm h B,Nat.mul_comm (h-1) B] at hq
  rw [Nat.mul_add,Nat.mul_comm h B]
  omega

-- Hinge capacity for one trivial block: all but the last upgrade have
-- gain k; last upgrade has gain delta. Given the count of full blocks,
-- the total gain is this affine identity.
theorem gain_identity (k e f delta : Nat) (hf : f ≤ e) :
    k*(e-f)+delta*f+k*f = k*e+delta*f := by
  have he : e-f+f=e := by omega
  have hh : k*(e-f)+k*f=k*e := by rw [← Nat.mul_add, he]
  omega

#print axioms anchor_residual
#print axioms atom_anchor_bridge
#print axioms choose_small_bridge
#print axioms carry_bridge
#print axioms block_capacity
#print axioms high_carry_budget
#print axioms gain_identity
end MatchingCatenary71
