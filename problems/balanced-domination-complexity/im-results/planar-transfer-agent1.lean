import Std
namespace BalancedDominationPlanarAgent1

def Ternary (x : Int) : Prop := -1 <= x /\ x <= 1

def Normalized (x z : Int) : Prop := x = 0 \/ x = z

theorem crossing_sound (a b c d p : Int)
    (h0 : p-a+b=0) (h1 : p-a+d=0) (h2 : p+b-c=0) :
    c=a /\ d=b /\ p=a-b := by omega

theorem crossing_complete (a b z : Int) (hz : Ternary z)
    (ha : Normalized a z) (hb : Normalized b z) :
    Ternary (a-b) /\ (a-b)-a+b=0 /\ (a-b)+b-a=0 := by
  unfold Normalized at ha hb
  unfold Ternary at *
  rcases ha with ha | ha <;> rcases hb with hb | hb <;> omega

-- Agent 36's six-edge split, reconstructed including its exact weight.
theorem split_contract (a b c d e f g L R : Int)
    (h1 : a+b+c=0) (h2 : b+c+d=0) (h3 : c+d+e=0)
    (h4 : d+e+f=0) (h5 : e+f+g=0)
    (hl : a+b+L=0) (hr : g+f+R=0) :
    g=a /\ b=R /\ c=L /\ d=a /\ e=R /\ f=L /\ a+L+R=0 /\
    a+b+c+d+e+f+g=a := by omega

theorem split_safe (x L R : Int)
    (hx : Ternary x) (hL : Ternary L) (hR : Ternary R)
    (eq : x+L+R=0) :
    Ternary (x+R) /\ Ternary (R+L) /\ Ternary (L+x) := by
  unfold Ternary at *
  omega

theorem boolean_row_split (x z u : Int)
    (hz : Ternary z) (hx : Normalized x z) (hu : 2*x-z-u=0) :
    Ternary (x-z) /\ Ternary (x-u) := by
  unfold Normalized at hx
  unfold Ternary at *
  rcases hx with hx | hx <;> omega

theorem clause_row_split (x y w z : Int)
    (hz : Ternary z) (hx : Normalized x z) (hy : Normalized y z)
    (hw : Normalized w z) (eq : x+y+w-z=0) :
    Ternary (x+y) /\ Ternary (w-z) := by
  unfold Normalized at *
  unfold Ternary at *
  rcases hx with hx | hx <;> rcases hy with hy | hy <;>
    rcases hw with hw | hw <;> omega

#print axioms crossing_sound
#print axioms crossing_complete
#print axioms split_contract
#print axioms split_safe
#print axioms boolean_row_split
#print axioms clause_row_split

end BalancedDominationPlanarAgent1
