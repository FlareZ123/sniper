import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0
def bv10Masks : List Nat := [4611,4229,8451,1285,1569,8353]
def bv10Rhs : List Bool := [true,false,true,false,false,true]
def xorParity (m s : Nat) : Bool :=
  ((List.range 15).foldl (fun b i => xor b (m.testBit i && s.testBit i)) false)
def satisfies (s : Nat) : Bool :=
  (bv10Masks.zip bv10Rhs).all fun p => xorParity p.1 s == p.2
theorem bv10_mask_xor : bv10Masks.foldl (fun a b => a ^^^ b) 0 = 0 := by decide
theorem bv10_rhs_xor : bv10Rhs.foldl xor false = true := by decide
theorem bv10_even_columns :
  (List.range 15).all (fun i => (bv10Masks.filter fun m => m.testBit i).length % 2 == 0) = true := by decide
theorem bv10_comass_linear (h t2 t1 t0 : Int)
  (e1 : 6*h+t2=6) (e2 : 4*t2+3*t1=24) (e3 : t2+3*t1+6*t0=15) :
  6*t0 = 9-18*h := by omega
theorem bv10_comass_scaled (d h t2 t1 t0 : Int)
  (e1 : 6*h+t2=6*d) (e2 : 4*t2+3*t1=24*d) (e3 : t2+3*t1+6*t0=15*d)
  (ht : 0 ≤ t0) : 2*h ≤ d := by omega
#print axioms bv10_mask_xor
#print axioms bv10_rhs_xor
#print axioms bv10_even_columns
#print axioms bv10_comass_linear
#print axioms bv10_comass_scaled
