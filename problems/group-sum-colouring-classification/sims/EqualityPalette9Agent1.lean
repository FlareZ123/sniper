import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace EqualityPalette9
structure Z where
  a : Int
  b : Int
  deriving DecidableEq, Repr
def zero : Z := ⟨0,0⟩
def one : Z := ⟨1,0⟩
def add (x y : Z) : Z := ⟨x.a+y.a,x.b+y.b⟩
def mul (x y : Z) : Z := ⟨x.a*y.a-x.b*y.b,x.a*y.b+x.b*y.a-x.b*y.b⟩
def zeta (n : Int) : Z := if n % 3 = 0 then one else if n % 3 = 1 then ⟨0,1⟩ else ⟨-1,-1⟩
def res (a : Nat) : Int := Int.ofNat (a / 3)
def rel (a b : Nat) : Nat := if a=b then 0 else if (res b-res a)%3=0 then 1 else ((res b-res a)%3).toNat+1
def reps : List Nat := [0,1,3,6]
def colors : List Nat := List.range 9
structure T where
  e : Int
  w : Int
  vals : List Z
  deriving DecidableEq, Repr
def val (x : T) (a b : Nat) : Z := mul (zeta (res a*x.w)) (x.vals[rel a b]?.getD zero)
def edge (s : Int) : T := ⟨-s,0,[zero,one,one,one]⟩
def ser (x y : T) : T := ⟨y.e,x.w+x.e+y.w,reps.map fun b => colors.foldl (fun acc c => add acc (mul (mul (val x 0 c) (zeta (res c*x.e))) (val y c b))) zero⟩
def par (x y : T) : T := ⟨x.e,x.w+y.w,reps.map fun b => mul (val x 0 b) (val y 0 b)⟩
def d1 (s : Int) : T := ser (edge s) (edge (-s))
def diamond (s : Int) (m : Nat) : T := (List.replicate m (d1 s)).foldl par ⟨s,0,[one,one,one,one]⟩
def E := edge (-1)
def Ep := edge 1
def D := diamond (-1) 2
def Dp := diamond 1 2
def A := ser (ser D D) D
def Bmid := par Ep (ser (diamond 1 3) Ep)
def Bside := ser (ser (ser E Bmid) E) Ep
def B := ser (ser E Ep) (par (d1 (-1)) Bside)
def W := par A B
def C := ser (ser (ser (ser (ser E Dp) Dp) Ep) E) Dp
def Fsub := par (d1 1) (ser (ser (ser Dp Dp) Ep) E)
def F := ser (ser E Ep) (par E (ser E Fsub))
theorem A_values : A = ⟨-1,4,[⟨162,0⟩,⟨189,0⟩,zero,zero]⟩ := by decide
theorem B_values : B = ⟨-1,0,[⟨-48,0⟩,zero,⟨-1216,-464⟩,⟨-752,464⟩]⟩ := by decide
theorem C_values : C = ⟨1,-3,[⟨1458,0⟩,⟨1431,0⟩,zero,zero]⟩ := by decide
theorem F_values : F = ⟨1,-3,[⟨108,0⟩,zero,⟨-1536,-876⟩,⟨-660,876⟩]⟩ := by decide
theorem W_values : W = ⟨-1,4,[⟨-7776,0⟩,zero,zero,zero]⟩ := by rw [W,A_values,B_values]; decide
theorem zero_values : par (par E C) F = ⟨1,-6,[zero,zero,zero,zero]⟩ := by rw [C_values,F_values]; decide
#print axioms A_values
#print axioms B_values
#print axioms C_values
#print axioms F_values
#print axioms W_values
#print axioms zero_values
end EqualityPalette9
