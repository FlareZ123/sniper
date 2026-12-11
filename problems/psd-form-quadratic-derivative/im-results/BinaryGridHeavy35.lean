import Std
set_option maxHeartbeats 2000000
namespace BinaryGridHeavy35
def choose (n k : Nat) : Nat :=
  if k > n then 0 else (List.range k).foldl (fun a j => a*(n-j)/(j+1)) 1
def shift (p : List Int) (a : Int) : List Int :=
  (List.range p.length).map fun k =>
    (List.range p.length).foldl (fun s i => if k <= i then s+p[i]! * Int.ofNat (choose i k) * a^(i-k) else s) 0
theorem first_shift : shift [448,10304,83712,285312,419008,224128,-1494592,925056,175616] 1 =
  [628992,2743104,7619520,16522240,23790848,20517248,9898048,2329984,175616] := by decide +kernel
theorem second_shift : shift [-424,-2040,-14220,1520,672] 4 = [33208,129192,68532,12272,672] := by decide +kernel
theorem first_positive : ([628992,2743104,7619520,16522240,23790848,20517248,9898048,2329984,175616] : List Int).all (fun a => a > 0) = true := by decide +kernel
theorem second_positive : ([33208,129192,68532,12272,672] : List Int).all (fun a => a > 0) = true := by decide +kernel
theorem coverage : (6 : Rat)^2 > 16*2 ∧ 8/7 > (1:Rat) ∧ (8/7 : Rat) < 8 ∧ (15 : Rat)*1-8>0 := by decide +kernel
theorem variance_margins : (28+5*(1:Rat)-5*(8/7)^2*6/8)/7 > 0 ∧ (96 : Rat)*4^2+944*4-4>0 := by decide +kernel
#print axioms first_shift
#print axioms second_shift
#print axioms first_positive
#print axioms second_positive
#print axioms coverage
#print axioms variance_margins
end BinaryGridHeavy35
