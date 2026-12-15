import Lean
namespace ScherbakAmbient18
set_option maxHeartbeats 0
set_option maxRecDepth 10000

-- The positive integral product of three consecutive H factors is at least q^3.
theorem H_lower (H q : Int) (hH : 3<=H) (hq : 1<=q)
    (hprod : q^3<=H*(H-1)*(H-2)) : q+2<=H := by
  by_cases hn : q+2<=H
  · exact hn
  have hb : H<=q+1 := by omega
  have h1 : 0<=(q+1-H)*(H-1)*(H-2) :=
    Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega)
  have h2 : 0<=(q-(H-1))*(q+1)*(H-2) :=
    Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega)
  have h3 : 0<=(q-1-(H-2))*(q+1)*q :=
    Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega)
  grind

-- Exact ambient lower bound after excluding p<=10000.
-- q*(d+1)>H*(p+q) is the cleared mean-distance inequality.
theorem ambient_lower (d H p q : Int) (hp : 10001<=p) (hq : 0<q)
    (hH : q+2<=H) (hd : q*(d+1)>H*(p+q)) : 10285<=d := by
  by_cases hn : 10285<=d
  · exact hn
  have hd' : d<=10284 := by omega
  have h1 : 0<=(H-q-2)*(p+q) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0<=q*(282-(d-p-1)) := Int.mul_nonneg (by omega) (by omega)
  have h3 : 0<=(q-141)*(q-141) := by
    by_cases h : 0<=q-141
    · exact Int.mul_nonneg h h
    · have hneg : 0<=141-q := by omega
      have hsq := Int.mul_nonneg hneg hneg
      grind
  grind

#print axioms H_lower
#print axioms ambient_lower
end ScherbakAmbient18
