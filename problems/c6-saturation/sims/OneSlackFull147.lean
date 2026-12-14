import Std.Tactic

-- Arithmetic layer only; graph classifications and cycle-space independence
-- are established in the accompanying manuscript, not in this file.
theorem extended_payment147 (b r H W s f e rL g gp eta : Int)
    (hf : f=2*b-2+2*r-s) (he : e=b+2*r-2+W) (hr : rL=r+H)
    (hh : H>=b-g) (hg : gp<=r+W+s) (hd : eta=g-gp) :
    f<=e+rL+eta := by omega

theorem y_rank147 (r q : Int) (hr : r>=3-q)
    (h : q=1) : r>=2 := by omega

theorem y_two_groups147 (r W gp : Int) 
    (hg : gp<=2) (h : r+W>=1) : gp<=r+W+1 := by omega

theorem square_BB_residual147 (H W : Int) (hh : H>=2) (hw : W>=0)
    (h : 3-H-W>0) : H=2 ∧ W=0 := by omega

theorem BB_high_residual147 (b r H W g : Int) (hh : H>=b-g)
    (hg : g<=3) (hr : r>=1) (hw : W>=0) (h : b-r-H-W-1>0) : W=0 := by omega

theorem mixed_extended147 (fL fN EN EJ EM EI rho rb eta : Int)
    (hn : fL+fN>=rho+EJ+EM) (hp : fN<=EN+rb+eta)
    (hl : fL+rb+eta<=rho+EI+3) : (EJ-EN)+(EM-EI)<=3 := by omega

theorem mixed_half_extended147 (fL fN EN EJ EM EI rho rb eta : Int)
    (hn : fL+fN>=rho+EJ+EM) (hp : fN<=EN+rb+eta)
    (hl : fL+rb+eta<=rho+EI/2+4) : EJ-EN+EM<=EI/2+4 := by omega

theorem all_nonL_extended_equality147 (f EN EJ EM rho rb eta z : Int)
    (hn : f>=rho+EJ+EM) (hp : f<=EN+rb+eta)
    (hr : rho>=rb+eta+z) (he : EJ>=EN) (hm : EM>=0) (hz : z>=0) :
    EJ=EN ∧ EM=0 ∧ z=0 ∧ f=EN+rb+eta ∧ rho=rb+eta := by omega

#print axioms extended_payment147
#print axioms y_rank147
#print axioms y_two_groups147
#print axioms square_BB_residual147
#print axioms BB_high_residual147
#print axioms mixed_extended147
#print axioms mixed_half_extended147
#print axioms all_nonL_extended_equality147
