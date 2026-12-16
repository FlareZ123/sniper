import Std
namespace NonTightFusion142

theorem saturation (n p t0 t1 j c r0 m W M : Nat)
    (hp : p <= n) (ha : j = 3+t0) (ht : t1+j<=5)
    (hf : p+t0+t1=n+2) (_hq : 2<=t0+t1)
    (hr : r0<=j) (hc : c+j+2*t0+m<=10)
    (hb : 12<=c+t0+2*r0) (hm : M+2*t0+m=j+1)
    (hw : M+W=c+1) :
    p=n /\ t0+t1=2 /\ r0=j /\ m<=1 /\
    (6<=c+3*t0 /\ c+3*t0<=7) := by omega

theorem defect_counts (t0 ell c eta m M W p1 : Nat)
    (ht : t0+ell=2) (hc : c+3*t0+eta=7)
    (hm : M+2*t0+m=4+t0) (hw : M+W=c+1)
    (hp : p1+ell=c) (_he : eta<=1) (_hm' : m<=eta) :
    M+m=ell+2 /\ W+eta=2*ell+m /\ p1+eta=2*ell+1 := by omega

-- Scalar prefix-form identity for fusing two zero-total cycle words xX,xY
-- into XY and the isolated doubled word xx. fx,fy are the internal forms.
theorem two_cycle_fusion (fx fy bx gx byy gy bi gi : Bool)
    (hbx : bx=bi) (hgx : gx=gi) (_hby : byy=bi) (hgy : gy=gi) :
    ((fx ^^ (gx && bi)) ^^ (fy ^^ (gy && bi))) =
      (((fx ^^ fy) ^^ (gy && bx)) ^^ (gi && bi)) := by
  subst bx; subst gx; subst byy; subst gy
  cases fx <;> cases fy <;> cases bi <;> cases gi <;> decide

theorem path_cycle_fusion (fy gy bi gi : Bool) (hg : gy=gi) :
    (fy ^^ (gy && bi)) = (fy ^^ (gi && bi)) := by subst gy; rfl

theorem tree_after_fusion (t ell m : Nat) (h : t+ell=3)
    (hm : m=2*t+ell) (ht : 1<=t) : 2*(t-1)+ell+1=m-1 := by omega

theorem perturbation_bound (rho rho' drop rank' : Nat)
    (h : rho=10) (hd : drop<=2) (hl : rho<=rho'+drop)
    (hu : rho'<=rank') (hr : rank'<=8) : rho'=8 /\ rank'=8 := by omega

#print axioms saturation
#print axioms defect_counts
#print axioms two_cycle_fusion
#print axioms path_cycle_fusion
#print axioms tree_after_fusion
#print axioms perturbation_bound
end NonTightFusion142
