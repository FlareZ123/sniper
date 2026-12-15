import Std
namespace Hexagram137
def fac : Nat → Nat
 | 0 => 1
 | n+1 => (n+1)*fac n
theorem taylor_tail : 1571^23 * 2^48 < 1000^23 * fac 23 := by decide
theorem recurrence_margin : 413*16 + 1571 + 500 < 16000 := by decide
theorem final_rounding_margin : 10*(32+1)+4+2 < 1024 := by decide
theorem hex_strict : (576229730015201505 : Nat) < 2^59 := by decide
#print axioms taylor_tail
#print axioms recurrence_margin
#print axioms final_rounding_margin
#print axioms hex_strict
end Hexagram137
