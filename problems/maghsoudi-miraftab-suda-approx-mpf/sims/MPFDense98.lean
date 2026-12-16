import Std

namespace MPFDense98

/-- Scalar bound for the retained exceptional witness rows. -/
theorem retained_core_bound (u l c r g : Nat)
    (hul : u + l ≤ g) (hcr : c ≤ r) (hcl : c ≤ l)
    (hgr : 4*r ≤ g) :
    u*u + 4*(u*r) + 4*(c*l) + 4*(c*r) + 2*(r*r) ≤
      g*g + 4*(g*r) + 2*(r*r) := by
  have hu : u ≤ g := by omega
  have huc : u + c ≤ g := by omega
  have ha : u*u ≤ u*g := Nat.mul_le_mul_left u hu
  have hb : 4*(c*r) ≤ c*g := by
    have h := Nat.mul_le_mul_left c hgr
    simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h
  have hc : u*g+c*g ≤ g*g := by
    simpa [Nat.add_mul] using Nat.mul_le_mul_right g huc
  have hd : c*l ≤ l*r := by
    simpa [Nat.mul_comm] using Nat.mul_le_mul_right l hcr
  have he : u*r+l*r ≤ g*r := by
    simpa [Nat.add_mul] using Nat.mul_le_mul_right r hul
  omega

structure Q where
  num : Nat
  den : Nat

def qa (x y : Q) : Q := ⟨x.num*y.den+y.num*x.den, x.den*y.den⟩
def qm (x y : Q) : Q := ⟨x.num*y.num, x.den*y.den⟩
def lt (x y : Q) : Prop := x.num*y.den < y.num*x.den
infixl:65 " +q " => qa
infixl:70 " *q " => qm
infix:50 " <q " => lt

def h : Q := ⟨247,1000⟩
def r : Q := ⟨13,400⟩
def q : Q := ⟨387,400⟩
def b : Q := ⟨1232,100000⟩
def E : Q := ⟨311,100000⟩
def J : Q := ⟨571,100000⟩
def d : Q := ⟨1,2000⟩
def gamma : Q := ⟨139,2000⟩
def tau : Q := ⟨41,1000⟩
def S : Q := h *q r +q b
def Lplus : Q := ⟨403,1000⟩ *q gamma *q ⟨1722,2000⟩ +q ⟨1172,1000⟩ *q gamma *q gamma *q ⟨1,2⟩
def Lminus : Q := ⟨5393,1000⟩ *q d
def margin : Q := ⟨7,10000⟩
def half : Q := ⟨1,2⟩

theorem b_bound : lt d (b *q ⟨99,100⟩ *q tau) := by unfold lt; decide
theorem rectangle_gap : lt d (⟨2,5⟩ *q tau *q tau) := by unfold lt; decide
theorem balance0 : lt (⟨2,1⟩ *q h +q E +q margin) half := by unfold lt; decide
theorem balance1 : lt (q *q q *q half +q ⟨2,1⟩ *q h *q r +q b *q q +q E +q margin) half := by unfold lt; decide
theorem balance2 : lt ((q *q q +q r *q r) *q half +q b +q E +q margin) half := by unfold lt; decide
theorem packing_large : lt (S +q E +q margin +q Lminus) Lplus := by unfold lt; decide
theorem packing_small : lt (⟨1,4⟩ +q ⟨7,2⟩ *q gamma +q S +q J +q margin) (half +q ⟨17,4⟩ *q gamma *q gamma) := by unfold lt; decide
theorem small_geometry : lt (⟨7,1⟩ *q gamma) ⟨1,1⟩ := by unfold lt; decide

#print axioms retained_core_bound
#print axioms b_bound
#print axioms rectangle_gap
#print axioms balance0
#print axioms balance1
#print axioms balance2
#print axioms packing_large
#print axioms packing_small
#print axioms small_geometry

end MPFDense98
