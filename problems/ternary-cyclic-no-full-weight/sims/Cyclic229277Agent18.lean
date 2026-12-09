import Std
namespace Cyclic229277Agent18
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def coeff (p : List Nat) (i : Nat) : Nat := p[i]?.getD 0

def mulCoeff (a b : List Nat) (k : Nat) : Nat :=
  ((List.range (k+1)).foldl (fun s i => s + coeff a i * coeff b (k-i)) 0) % 3

def mul (a b : List Nat) : List Nat :=
  (List.range (a.length + b.length - 1)).map (mulCoeff a b)

def digits (s : String) : List Nat := s.toList.map (fun c => c.toNat - '0'.toNat)
def xm1 (n : Nat) : List Nat := [2] ++ List.replicate (n-1) 0 ++ [1]
def scale (c : Nat) (a : List Nat) : List Nat := a.map (fun z => c*z % 3)
def primeTrial (n : Nat) : Bool := n > 1 && (List.range n).all (fun k => k < 2 || n % k != 0)
def powmod (a m n : Nat) : Nat := (List.range m).foldl (fun z _ => z*a % n) 1

def f0 := digits "21"

namespace N229
def f1 := digits "2200212002112201211222222010120102021110010112112202101201"
def f3 := digits "2012021011221220200222101020120201111112212011221001210011"
def f2 := digits "2112201210012202200000010220202222021200001021121102010111"
def f4 := digits "2220201022122102000012101111010110200000011011200212011221"
def g := digits "20221202121110221002212221000102002202022022222200002221000021110000111111011010110010200021112110021102221210121101"
def q := digits "210122002011102000011012102021100202121201021121012112112001210012101102100121012202011100111211110120202121202012"
def w := digits "1212222112122122221221122222121112122212112222212222121222212222212221221222212122221211122221222222212221112112121121211211122212222222122221112122221212222122122212222212222121222212222211212221211121222221122122221221211222212"
theorem prime : primeTrial 229 = true := by decide
theorem order : powmod 3 57 229 = 1 ∧ (List.range 56).all (fun i => powmod 3 (i+1) 229 != 1) = true := by decide
theorem degrees : [f1.length, f2.length, f3.length, f4.length] = [58,58,58,58] := by decide
theorem monic : [f0,f1,f2,f3,f4].all (fun p => p.getLast? == some 1) = true := by decide
theorem factor_product : mul (mul (mul (mul f0 f1) f2) f3) f4 = xm1 229 := by decide
theorem recip1 : f3 = scale 2 f1.reverse := by decide
theorem recip2 : f4 = scale 2 f2.reverse := by decide
theorem g_product : g = mul (mul f0 f1) f3 := by decide
theorem w_product : w = mul g q := by decide
theorem full : w.length = 229 ∧ w.all (fun a => a == 1 || a == 2) = true := by decide
#print axioms prime
#print axioms order
#print axioms degrees
#print axioms monic
#print axioms factor_product
#print axioms recip1
#print axioms recip2
#print axioms g_product
#print axioms w_product
#print axioms full
end N229

namespace N277
def f1 := digits "2221201000111222210201011210112220210220011001220001100022100102001101"
def f3 := digits "2022001020021100022000112002200110210111220212202010211112220002012111"
def f2 := digits "2120011002202111002022012112202110212010021211211001021012001102222211"
def f4 := digits "2211111022001202102002212212100201210221011221201101002221011002200121"
def g := digits "20211021112022021020211010011202221201110020200200021101101011120110112202201222020220221000100101002220121110122002022101021011012221022101"
def q := digits "212220100202221220202002111111200220012212101122122110020120112100002202120012120122120110121010121201100010222122122110201122212110222022"
def w := digits "1222212222212212211212222222222222222222222112122222212212222222212212221222222212222222222221212222212121222222222222222222222122222211222222112222221222222222222222222222121212222212122222222222212222222122212212222222212212222221211222222222222222222222212112212212222212222"
theorem prime : primeTrial 277 = true := by decide
theorem order : powmod 3 69 277 = 1 ∧ (List.range 68).all (fun i => powmod 3 (i+1) 277 != 1) = true := by decide
theorem degrees : [f1.length, f2.length, f3.length, f4.length] = [70,70,70,70] := by decide
theorem monic : [f0,f1,f2,f3,f4].all (fun p => p.getLast? == some 1) = true := by decide
theorem factor_product : mul (mul (mul (mul f0 f1) f2) f3) f4 = xm1 277 := by decide
theorem recip1 : f3 = scale 2 f1.reverse := by decide
theorem recip2 : f4 = scale 2 f2.reverse := by decide
theorem g_product : g = mul (mul f0 f1) f3 := by decide
theorem w_product : w = mul g q := by decide
theorem full : w.length = 277 ∧ w.all (fun a => a == 1 || a == 2) = true := by decide
#print axioms prime
#print axioms order
#print axioms degrees
#print axioms monic
#print axioms factor_product
#print axioms recip1
#print axioms recip2
#print axioms g_product
#print axioms w_product
#print axioms full
end N277
end Cyclic229277Agent18
