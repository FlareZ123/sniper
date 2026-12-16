import Lean
import Std
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace HexDoubleLeak26

def bx (a b : Bool) : Bool := Bool.xor a b

def recH (a ap b g gp : Bool) : Prop :=
  ((bx ap gp) && (bx b gp)) = bx ((bx a g) && (bx b g)) (bx a g)

def recV (a b bp g gp : Bool) : Prop :=
  ((bx a gp) && (bx bp gp)) = bx ((bx a g) && (bx b g)) (bx b g)

-- The triangular parity operator factors as the diagonal difference of
-- the mixed rectangle difference (all signs coincide mod 2).
theorem parity_factor (a b c d e f g : Int)
    (h : (a+b+c+d+f+g)%2=0) :
    (a+b+c+e)%2=(d+f+g+e)%2 := by omega

theorem triangle_product (h a b : Bool)
    (h1 : !(h && bx h a)=true) (h2 : !(h && bx h b)=true)
    (h3 : !((bx h a) && (bx h b))=true) : h=(a && b) := by
  cases h <;> cases a <;> cases b <;> simp [bx] at *

theorem station_gamma (a ap b bp g gp : Bool)
    (hs : g=gp) (hh : recH a ap b g gp) (hv : recV a b bp g gp) : a=b := by
  cases a <;> cases ap <;> cases b <;> cases bp <;> cases g <;> cases gp <;>
    simp [recH,recV,bx] at *

theorem station_alpha (a ap b bp g gp : Bool)
    (hs : a=ap) (hh : recH a ap b g gp) (hv : recV a b bp g gp) : b=gp := by
  cases a <;> cases ap <;> cases b <;> cases bp <;> cases g <;> cases gp <;>
    simp [recH,recV,bx] at *

theorem station_beta (a ap b bp g gp : Bool)
    (hs : b=bp) (hh : recH a ap b g gp) (hv : recV a b bp g gp) : a=gp := by
  cases a <;> cases ap <;> cases b <;> cases bp <;> cases g <;> cases gp <;>
    simp [recH,recV,bx] at *

-- Conversely the three station constraints suffice for the two recurrences.
theorem stations_sufficient (a ap b bp g gp : Bool)
    (hg : g=gp → a=b) (ha : a=ap → b=gp) (hb : b=bp → a=gp) :
    recH a ap b g gp ∧ recV a b bp g gp := by
  cases a <;> cases ap <;> cases b <;> cases bp <;> cases g <;> cases gp <;>
    simp [recH,recV,bx] at *

theorem even_two_candidates (a b : Nat) (h : a+b<=1)
    (he : (a+b)%2=0) : a=0 ∧ b=0 := by omega

theorem double_density (H R Z : Nat) (hr : 2*R=6*H) (hz : 6*Z<=R) :
    2*(H+R+Z)<=9*H ∧ 4*H<=H+R+Z := by omega

#print axioms parity_factor
#print axioms triangle_product
#print axioms station_gamma
#print axioms station_alpha
#print axioms station_beta
#print axioms stations_sufficient
#print axioms even_two_candidates
#print axioms double_density
end HexDoubleLeak26
