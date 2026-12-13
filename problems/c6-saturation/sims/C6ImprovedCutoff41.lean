import Std
namespace C6ImprovedCutoff41

theorem supportLinear (r T B : Nat) (hT : 4 ≤ T) (hB : B≤r)
    (hr : 0<r) (hcount : r*(r-1) ≤ 2*r*(T-1)+(T-2)*B) : r≤3*T-3 := by
  have h1 := Nat.mul_le_mul_left (T-2) hB
  have h2 : r*(r-1) ≤ 2*r*(T-1)+(T-2)*r := Nat.le_trans hcount (Nat.add_le_add_left h1 _)
  have he : 2*r*(T-1)+(T-2)*r = r*(3*T-4) := by
    have h : 2*(T-1)+(T-2)=3*T-4 := by omega
    calc
      2*r*(T-1)+(T-2)*r = r*(2*(T-1)+(T-2)) := by
        rw [Nat.mul_add]
        ac_rfl
      _ = r*(3*T-4) := by rw [h]
  rw [he] at h2
  have h3 := Nat.le_of_mul_le_mul_left h2 hr
  omega

theorem donorDegreeFive (d : Int) (hd : 5≤d) : 3*(d-3)-(d-1)≥1 := by omega
theorem donorDegreeFourSlack : (3:Nat)+2-2≥1 := by decide
theorem donorDegreeFourPure : (3:Nat)-1≥1 := by decide
theorem donorDegreeThree : (2:Nat)-1≥1 := by decide
theorem leafDegreeFour (d : Int) (hd : 4≤d) : 9*d-21-4*(d-1)≥1 := by omega

theorem edgeBudget (D b m a1 a2 a4 a5 a6 ellB ellI : Int)
    (hD : D≤1) (hB : 3*ellB≤2*a1) (hI : ellI≤a2)
    (ha1 : 0≤a1) (hlong : a4+2*a5+3*a6≤78)
    (h : D=3+m+2*a1+a2-a4-2*a5-3*a6-4*b-ellB-ellI) :
    m≤4*b+76 := by omega

theorem orderBudget (n b m a1 ellB extra : Int)
    (hm : m≤4*b+76) (ha1 : 0≤a1) (hB : 3*ellB≤2*a1)
    (he : extra≤78) (hn : n≤b+2*m-2*a1+ellB+extra) : n≤9*b+230 := by omega

theorem dischargeBudget (b h k f D T : Int) (hd : D≤1)
    (hcharge : 6*D≥6-6*f+b-h-k-60-30*h-6*(5+T)*k) :
    b≤31*h+(31+6*T)*k+6*f+60 := by
  simp [Int.mul_add,Int.add_mul] at hcharge ⊢
  omega

def F : Int := 1+290*(1+289+289^2+289^3+289^4)
def M : Int := 1+290*(1+289+289^2)
def K : Int := 3*F+146+5*M*(3*290-3)

theorem constants : F=2029993858091 ∧ M=24305191 ∧ K=6195344577404 := by decide

theorem branchCutoff (b h k f : Int) (hf : f≤F) (hk : k≤K)
    (hhigh : 290*h≤8*b+152)
    (hb : b≤31*h+(31+6*290)*k+6*f+60) : b≤75842838352905257 := by
  have hF : F=2029993858091 := constants.1
  have hK : K=6195344577404 := constants.2.2
  rw [hF] at hf
  rw [hK] at hk
  omega

theorem finalCutoff (n b c D : Int) (hb : b≤75842838352905257)
    (hn : n≤9*b+230) (hc : 3*c=n+D) (hd : D≤1) :
    n≤682585545176147543 ∧ c≤227528515058715848 := by omega

#print axioms supportLinear
#print axioms donorDegreeFive
#print axioms donorDegreeFourSlack
#print axioms donorDegreeFourPure
#print axioms donorDegreeThree
#print axioms leafDegreeFour
#print axioms edgeBudget
#print axioms orderBudget
#print axioms dischargeBudget
#print axioms constants
#print axioms branchCutoff
#print axioms finalCutoff
end C6ImprovedCutoff41
