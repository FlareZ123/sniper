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

-- Combined ambient consequence directly from the divisibility and sum gates.
theorem full_ambient (a b c d M H p q : Int)
    (hp : 10001<=p) (hq : 1<=q) (hH : 3<=H)
    (hdiv : q^3 ∣ H*(H-1)*(H-2)) (hab : b<a) (hbc : c<b)
    (hs : q*(a+b+c-3)=3*H*p) (hM : a<=M) (hd : d=M+H-2) : 10285<=d := by
  have hpos : 0<H*(H-1)*(H-2) := Int.mul_pos (Int.mul_pos (by omega) (by omega)) (by omega)
  have hprod := Int.le_of_dvd hpos hdiv
  have hl := H_lower H q hH hq hprod
  have hgap : 0<q*(2*a-b-c) := Int.mul_pos (by omega) (by omega)
  have hbound : 0<=q*(M-a) := Int.mul_nonneg (by omega) (by omega)
  have he : 3*(q*(M+H-1)-H*(p+q)) - (q*(2*a-b-c)+3*(q*(M-a))) = q*(a+b+c-3)-3*H*p := by grind
  have hd1 : d+1=M+H-1 := by omega
  have hmean : q*(d+1)>H*(p+q) := by
    rw [hd1]
    omega
  exact ambient_lower d H p q hp (by omega) hl hmean

#print axioms full_ambient
#print axioms H_lower
#print axioms ambient_lower
end ScherbakAmbient18
