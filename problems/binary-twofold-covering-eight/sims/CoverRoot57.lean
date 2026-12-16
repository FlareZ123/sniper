import Std
namespace CoverRoot57
/-- Root of selected excess four in the folded 9-cube. The four shell sums
    and the odd-witness inequality imply at most seven selected distance-two
    neighbors, without using the excess histogram. -/
theorem rootShellCap (m2 m3 m4 e1 e2 e3 e4 : Int)
    (hm4 : m4 = 55 - m2 - m3)
    (he1 : e1 = 2*m2-9) (he2 : e2 = 3*m3-24)
    (he3 : e3 = 3*m2-4*m3+52) (he4 : e4 = m3-5*m2+23)
    (h1 : 0 ≤ e1) (h2 : 0 ≤ e2) (h3 : 0 ≤ e3) (h4 : 0 ≤ e4)
    (hw : m4 ≤ 3*(e3+e4)) : 5 ≤ m2 ∧ m2 ≤ 7 := by omega
/-- At every root the weighted layer witness capacity is at most three
    times the excess: an odd witness of excess 1 or 3 serves at most 3 or 5. -/
theorem oddWitnessCapacity (a b e : Int)
    (_ha : 0 ≤ a) (hb : 0 ≤ b) (he : a+3*b ≤ e) : 3*a+5*b ≤ 3*e := by omega
/-- Integer inverse of folded-cube adjacency. These row equations are
    the five possible distances; hence A times the distance kernel is 315 I. -/
def ker : Fin 5 → Int := fun d => if d=0 then 128 else if d=1 then 35 else if d=2 then -16 else if d=3 then -10 else 8

def rad (d j : Fin 5) : Int := (if j.val+1=d.val then d.val else 0) + (if j.val=min (d.val+1) 4 then 9-d.val else 0)
theorem inverseRows : ∀ d : Fin 5, (List.ofFn (fun j : Fin 5 => rad d j * ker j)).sum = (if d=0 then 315 else 0) := by decide
/-- With total excess 46, exact inverse yields the scalar row identity. -/
theorem inverseRowReduced (f z0 z1 z2 z3 z4 : Int)
    (ht : z0+z1+z2+z3+z4=46)
    (h : 315*f=70+128*z0+35*z1-16*z2-10*z3+8*z4) :
    105*f=146+40*z0+9*z1-8*z2-6*z3 := by omega
/-- Local ternary defect relation is a consequence of the exact inverse. -/
theorem inverseMod3 (f z0 z1 z2 z3 z4 : Int)
    (ht : z0+z1+z2+z3+z4=46)
    (h : 315*f=70+128*z0+35*z1-16*z2-10*z3+8*z4) :
    (z0+z2)%3=1 := by
  have hh:=inverseRowReduced f z0 z1 z2 z3 z4 ht h
  omega
#print axioms rootShellCap
#print axioms oddWitnessCapacity
#print axioms inverseRows
#print axioms inverseRowReduced
#print axioms inverseMod3
end CoverRoot57
