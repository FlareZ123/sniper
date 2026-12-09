import FifthUpper9

set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option linter.unusedVariables false

namespace GreedyBh9

def quarticCoeffs : Nat → Int × Int × Int × Int
  | 0 => (5,8,7,6)
  | 1 => (5,7,7,9)
  | 2 => (4,10,6,4)
  | 3 => (7,5,9,3)
  | 4 => (6,6,8,8)
  | _ => (6,6,8,6)

def quarticNumerator (h : Int) (r : Nat) : Int :=
  let (a,b,c,d) := quarticCoeffs r
  2*h^4+a*h^3+b*h^2+c*h+d

theorem fifth_published_formula (n : Int) (r : Nat) (hr : r < 6) :
    6*target5 n r = quarticNumerator (H n r) r := by
  rcases (show r=0 ∨ r=1 ∨ r=2 ∨ r=3 ∨ r=4 ∨ r=5 by omega) with rfl|rfl|rfl|rfl|rfl|rfl <;>
    simp [target5,W4,W3,W2,H,A,B,C,Q,I,J,K,qoff,ioff,joff,kslope,koff,quarticNumerator,quarticCoeffs,Int.pow_succ] <;> grind

theorem prefix_published_formula (n : Int) (r : Nat) (hn : 1 ≤ n) (hr : r < 6) :
    W4 n r = ((H n r+3)/2)*(H n r)^2+(3*H n r+2)/2 := by
  have hw := W4_closed n r hn hr
  have ha : A n r = (H n r+3)/2 := by
    rcases (show r=0 ∨ r=1 ∨ r=2 ∨ r=3 ∨ r=4 ∨ r=5 by omega) with rfl|rfl|rfl|rfl|rfl|rfl <;>
      simp [H,A] <;> omega
  have hc : H n r+C n r+1 = (3*H n r+2)/2 := by
    rcases (show r=0 ∨ r=1 ∨ r=2 ∨ r=3 ∨ r=4 ∨ r=5 by omega) with rfl|rfl|rfl|rfl|rfl|rfl <;>
      simp [H,C] <;> omega
  rw [ha] at hw
  omega

theorem h_residue (h : Int) (hh : 6 ≤ h) : ∃ n : Int, ∃ r : Nat, 1 ≤ n ∧ r<6 ∧ H n r=h ∧ (r:Int)=h%6 := by
  let n := h/6
  let r := (h%6).toNat
  have h0 := Int.emod_nonneg h (show (6:Int)≠0 by decide)
  have h1 := Int.emod_lt_of_pos h (show (0:Int)<6 by decide)
  have he := Int.ediv_mul_add_emod h 6
  have hcast := Int.toNat_of_nonneg h0
  refine ⟨n,r,by dsimp [n]; omega,by dsimp [r]; omega,?_,by exact hcast⟩
  unfold H; dsimp [n,r]; omega

#print axioms fifth_published_formula
#print axioms prefix_published_formula
#print axioms h_residue
end GreedyBh9
