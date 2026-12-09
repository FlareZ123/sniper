import Std
namespace IntermediateOutside83

def choose (n k : Nat) : Nat :=
  if k > n then 0 else
    (List.range (min k (n-k))).foldl (fun a i => a*(n-i)/(i+1)) 1

def leading (p g h off : Nat) : Int × Nat :=
  let r := 2*h-1
  let N := 2*g-3
  let c0 := (p-1)*(p+2)/2
  let c1 := (p-1)*(p-2)/2
  let a := (if off==2 then c1 else c0)*choose N r
  let b := (if off==2 then c0 else c1)*choose N (r-1)
  ((p:Int)*((a:Int)-(b:Int)),p*(p-1)*choose (g-2) (h-1))

def margin (p g h off : Nat) : Bool :=
  let m := p*g
  let k := 2*p*h-off
  let l0 := (k-1)/(p*p)
  let (O,V) := leading p g h off
  let err := 4*m*choose (2*g/p) l0 * min (choose (k+2) 3) ((l0+1)*choose (k+1) 2)
  decide (err+V < O.natAbs)

def allMargins (p e : Nat) : Bool :=
  let g := p^e
  (List.range (((g-1)/2)/(p*p))).all fun i =>
    let h := p*p*(i+1)
    margin p g h 0 && margin p g h 2

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem tail3_3 : allMargins 3 3 = true := by decide +kernel
theorem tail3_4 : allMargins 3 4 = true := by decide +kernel
theorem tail3_5 : allMargins 3 5 = true := by decide +kernel
theorem tail3_6 : allMargins 3 6 = true := by decide +kernel
theorem tail5_3 : allMargins 5 3 = true := by decide +kernel
theorem tail5_4 : allMargins 5 4 = true := by decide +kernel
theorem tail7_3 : allMargins 7 3 = true := by decide +kernel
theorem tail11_3 : allMargins 11 3 = true := by decide +kernel

theorem numeratorDifference (t a w r0 u0 T0 l l' : Int)
    (h : a*T0=t+r0*u0) :
    (w-T0-2*u0*l)*(r0+2*a*l')-(w-T0-2*u0*l')*(r0+2*a*l)
      = 2*(t-a*w)*(l-l') := by grind

#print axioms tail3_3
#print axioms tail3_4
#print axioms tail3_5
#print axioms tail3_6
#print axioms tail5_3
#print axioms tail5_4
#print axioms tail7_3
#print axioms tail11_3
#print axioms numeratorDifference
end IntermediateOutside83
