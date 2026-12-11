import Std
namespace DomeDyadic71

def q (x y z : Int) : Int := 3*x*x+y*y+3*z*z

/-- Congruence on a finite residue triple, certified by exhaustive enumeration. -/
theorem residue4 (x y z : Fin 4) :
    let a := x.val; let b := y.val; let c := z.val
    ((3*a*a+b*b+3*c*c)%4=1 -> a%2=0 /\ b%2=1 /\ c%2=0) /\
    ((3*a*a+b*b+3*c*c)%4=0 ->
       (a%2=0 /\ b%2=0 /\ c%2=0) \/
       (a%2=1 /\ b%2=1 /\ c%2=0) \/
       (a%2=0 /\ b%2=1 /\ c%2=1)) := by decide +revert

/-- In a primitive level >=2 type-X vector, the remaining coordinate is 2 mod 4. -/
theorem residue8 (x y z : Fin 8) :
    let a := x.val; let b := y.val; let c := z.val
    ((3*a*a+b*b+3*c*c)%8=0 -> a%2=1 -> b%2=1 -> c%2=0 -> c%4=2) /\
    ((3*a*a+b*b+3*c*c)%8=0 -> a%2=0 -> b%2=1 -> c%2=1 -> a%4=2) := by decide +revert

/-- Numerator of either sixty-degree rotation preserves four times the norm. -/
theorem rotation_norm (x y z : Int) :
    q (x-y) (3*x+y) (2*z)=4*q x y z /\
    q (x+y) (-3*x+y) (2*z)=4*q x y z := by
  unfold q
  constructor <;> grind

/-- Among the two signed rotations of the odd coordinate pair, exactly one descends. -/
theorem descending_sign (x y : Int) (hx : x%2=1) (hy : y%2=1) :
    ((x-y)%4=0 /\ (3*x+y)%4=0 /\ (x+y)%4=2 /\ (-3*x+y)%4=2) \/
    ((x+y)%4=0 /\ (-3*x+y)%4=0 /\ (x-y)%4=2 /\ (3*x+y)%4=2) := by omega

/-- For q+r=2p at denominator two, the two odd pairs have opposite descending signs. -/
theorem opposite_sign (x y x' y' : Int) (hx : x%2=1) (hy : y%2=1)
    (hxx : (x+x')%4=0) (hyy : (y+y')%4=2) :
    ((x-y)%4=0 -> (x'+y')%4=0) /\
    ((x+y)%4=0 -> (x'-y')%4=0) := by omega

/-- Three target direction relations in scaled integer coordinates. -/
theorem target_directions :
    q 2 2 0=16 /\ q 2 (-2) 0=16 /\ q 2 1 1=16 /\ q 2 (-1) (-1)=16 /\
    q 0 4 0=16 /\ q 0 2 2=16 /\ q 0 2 (-2)=16 := by decide +revert

/-- A tree of triangular relations with t triangle nodes and d direction nodes,
all direction degrees one or two, has t+2 boundary leaves. -/
theorem tree_leaves (t d d1 d2 : Nat) (he : 3*t+1=t+d)
    (hd : d1+d2=d) (hdeg : d1+2*d2=3*t) : d1=t+2 := by omega

#print axioms residue4
#print axioms residue8
#print axioms rotation_norm
#print axioms descending_sign
#print axioms opposite_sign
#print axioms target_directions
#print axioms tree_leaves
end DomeDyadic71
