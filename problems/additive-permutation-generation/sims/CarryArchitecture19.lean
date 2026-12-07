import Std
namespace CarryArchitecture19

-- A three-column literal tail matching with the first column in fixed order.
def Perm3 (a b c x y z : Int) : Prop :=
  (x=a ∧ y=b ∧ z=c) ∨ (x=a ∧ y=c ∧ z=b) ∨
  (x=b ∧ y=a ∧ z=c) ∨ (x=b ∧ y=c ∧ z=a) ∨
  (x=c ∧ y=a ∧ z=b) ∨ (x=c ∧ y=b ∧ z=a)
def TailOK (p0 p1 p2 q0 q1 q2 c0 c1 c2 : Int) : Prop :=
  ∃ x y z d e f : Int, Perm3 q0 q1 q2 x y z ∧ Perm3 c0 c1 c2 d e f ∧
    p0+x+d=0 ∧ p1+y+e=0 ∧ p2+z+f=0

def Family (R u v w z a : Int) : Prop :=
  (u = -R ∧ v = 0 ∧ w = 0 ∧ z = R ∧ a=0) ∨
  (u = -1 ∧ v = 0 ∧ w = 0 ∧ z = 1 ∧ a=0) ∨
  (u = -1 ∧ v = R-1 ∧ w = 1-R ∧ z = 1 ∧ a=0)

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem classify (R u v w z a : Int)
    (hr : 2 ≤ R) (hu : -R ≤ u) (hv : v ≤ R-1) (huv : u+1 ≤ v)
    (hw : -R+1 ≤ w) (hz : z ≤ R) (hwz : w+1 ≤ z)
    (ha : -R+1 ≤ a) (ha' : a ≤ R-1) (hs : u+v+w+z+a=0)
    (hA : TailOK R u v (-R) w z (-R) R a)
    (hB : TailOK (-R) (u+1) (v+1) R (w-1) (z-1) (-R) R a)
    (hC : TailOK (-R) (u+1) (v+1) (-R) w z R (R-1) (a-1))
    (hD : TailOK R u v R (w-1) (z-1) (-R) (1-R) (a+1)) : Family R u v w z a := by
  rcases hA with ⟨xA,yA,zA,dA,eA,fA,hAp,hAq,hA0,hA1,hA2⟩
  unfold Perm3 at hAp hAq
  rcases hAp with h|h|h|h|h|h <;> rcases h with ⟨rfl,rfl,rfl⟩ <;>
    rcases hAq with h|h|h|h|h|h <;> rcases h with ⟨rfl,rfl,rfl⟩
  all_goals try (clear hB hC hD; unfold Family; omega)
  all_goals rcases hB with ⟨xB,yB,zB,dB,eB,fB,hBp,hBq,hB0,hB1,hB2⟩
  all_goals unfold Perm3 at hBp hBq
  all_goals rcases hBp with h|h|h|h|h|h <;> rcases h with ⟨rfl,rfl,rfl⟩ <;>
    rcases hBq with h|h|h|h|h|h <;> rcases h with ⟨rfl,rfl,rfl⟩
  all_goals try (clear hC hD; unfold Family; omega)
  all_goals rcases hC with ⟨xC,yC,zC,dC,eC,fC,hCp,hCq,hC0,hC1,hC2⟩
  all_goals unfold Perm3 at hCp hCq
  all_goals rcases hCp with h|h|h|h|h|h <;> rcases h with ⟨rfl,rfl,rfl⟩ <;>
    rcases hCq with h|h|h|h|h|h <;> rcases h with ⟨rfl,rfl,rfl⟩
  all_goals try (clear hD; unfold Family; omega)
  all_goals rcases hD with ⟨xD,yD,zD,dD,eD,fD,hDp,hDq,hD0,hD1,hD2⟩
  all_goals unfold Perm3 at hDp hDq
  all_goals rcases hDp with h|h|h|h|h|h <;> rcases h with ⟨rfl,rfl,rfl⟩ <;>
    rcases hDq with h|h|h|h|h|h <;> rcases h with ⟨rfl,rfl,rfl⟩
  all_goals unfold Family
  all_goals omega

-- Membership of a specified row in a complete three-tail table.
def TailHas (p0 p1 p2 q0 q1 q2 c0 c1 c2 x y z : Int) : Prop :=
  ∃ q r s a b c : Int, Perm3 q0 q1 q2 q r s ∧ Perm3 c0 c1 c2 a b c ∧
    p0+q+a=0 ∧ p1+r+b=0 ∧ p2+s+c=0 ∧
    ((x=p0 ∧ y=q ∧ z=a) ∨ (x=p1 ∧ y=r ∧ z=b) ∨ (x=p2 ∧ y=s ∧ z=c))

-- A/B share c0 in an untyped tail. The C/D midpoint forces c0=0;
-- only the zero-third rows of the two tail tables need be inspected.
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem no_untyped (R u v w z a x0 x1 y0 ym c0 cm cp : Int)
    (hr : 2 ≤ R) (hf : Family R u v w z a)
    (hA : TailHas R u v (-R) w z (-R) R a x0 y0 c0)
    (hB : TailHas (-R) (u+1) (v+1) R (w-1) (z-1) (-R) R a x1 ym c0)
    (hc : cm=R ∨ cm=R-1 ∨ cm=a-1)
    (hd : cp= -R ∨ cp=1-R ∨ cp=a+1)
    (hc0 : c0= -R ∨ c0=R ∨ c0=a)
    (h0 : x0+y0+c0=0) (h1 : x1+ym+c0=0)
    (h2 : x1+y0+cm=0) (h3 : x0+ym+cp=0) : False := by
  have ha : a=0 := by unfold Family at hf; omega
  have hc' : c0=0 := by omega
  unfold Family at hf
  rcases hf with h|h|h <;> rcases h with ⟨hu,hv,hw,hz,ha'⟩ <;>
    rw [hu,hv,hw,hz,ha',hc'] at hA hB
  all_goals rcases hA with ⟨qA,rA,sA,aA,bA,cA,hAp,hAq,hA0,hA1,hA2,hAr⟩
  all_goals unfold Perm3 at hAp hAq
  all_goals rcases hAp with h|h|h|h|h|h <;> rcases h with ⟨rfl,rfl,rfl⟩ <;>
    rcases hAq with h|h|h|h|h|h <;> rcases h with ⟨rfl,rfl,rfl⟩
  all_goals try (clear hB; omega)
  all_goals rcases hB with ⟨qB,rB,sB,aB,bB,cB,hBp,hBq,hB0,hB1,hB2,hBr⟩
  all_goals unfold Perm3 at hBp hBq
  all_goals rcases hBp with h|h|h|h|h|h <;> rcases h with ⟨rfl,rfl,rfl⟩ <;>
    rcases hBq with h|h|h|h|h|h <;> rcases h with ⟨rfl,rfl,rfl⟩
  all_goals omega

-- Two tails cannot accommodate both zero-third-carry types.
theorem two_tails_impossible (R u : Int) (hr : 2 ≤ R)
    (hu : -R ≤ u) (hu' : u ≤ R-1)
    (hA : (R + (-R) = R ∨ R + (-u) = R) ∨ (R + (-R) = -R ∨ R + (-u) = -R))
    (hB : ((-R)+R = R ∨ (-R)+(-u-1)=R) ∨ ((-R)+R = -R ∨ (-R)+(-u-1) = -R)) : False := by omega

-- A fully local slot has a midpoint third column.
theorem midpoint_from_types (a0 a1 b0 bm c0 cm cp : Int)
    (hA : a0+b0+c0=0) (hB : a1+bm+c0=0)
    (hC : a1+b0+cm=0) (hD : a0+bm+cp=0) : cm+cp=2*c0 := by omega

def energy (L : List (Int × Int)) (t : Int) : Int := (L.map (fun p => (p.1+t*p.2)*(p.1+t*p.2))).sum
def squareSlope (L : List (Int × Int)) : Int := (L.map (fun p => p.2*p.2)).sum

theorem energy_identity (L : List (Int × Int)) : energy L 1 + energy L (-1) - 2*energy L 0 = 2*squareSlope L := by
  induction L with
  | nil => simp [energy,squareSlope]
  | cons p L ih =>
    simp [energy,squareSlope] at ih ⊢
    grind

theorem square_nonneg (x : Int) : 0 ≤ x*x := by
  by_cases hx : 0 ≤ x
  · exact Int.mul_nonneg hx hx
  · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)

theorem squareSlope_nonneg (L : List (Int × Int)) : 0 ≤ squareSlope L := by
  induction L with
  | nil => simp [squareSlope]
  | cons p L ih =>
    have h := square_nonneg p.2
    simp [squareSlope] at ih ⊢
    omega

theorem all_local_obstruction (L : List (Int × Int)) (hp : energy L 1 = energy L 0) (hm : energy L (-1) = energy L 0) : ∀ p ∈ L, p.2 = 0 := by
  have hz : squareSlope L = 0 := by have hi := energy_identity L; omega
  clear hp hm
  induction L with
  | nil => simp
  | cons p L ih =>
    have hn := squareSlope_nonneg L
    have hs := square_nonneg p.2
    simp [squareSlope] at hz hn
    have hzero : p.2*p.2 = 0 := by omega
    have htail : squareSlope L = 0 := by simp [squareSlope]; omega
    intro q hq
    simp only [List.mem_cons] at hq
    rcases hq with h|h
    · subst q; exact (Int.mul_eq_zero.mp hzero).elim id id
    · exact ih htail q h

#print axioms classify
#print axioms no_untyped
#print axioms two_tails_impossible
#print axioms midpoint_from_types
#print axioms energy_identity
#print axioms all_local_obstruction
end CarryArchitecture19
