import Std.Tactic

namespace PlanarCapFive34

-- Only arithmetic obligations are formalized. The graph and map enumeration
-- are independent analytic/C++ arguments, not Lean theorems.
theorem lower_bounds (x b e : Nat)
    (hmin : 3 * (x+b) <= e) (hcap : e <= 5*x)
    (heuler : e + 4 <= 2*(2*x+b)) :
    b+4 <= x ∧ 3*b <= 2*x := by omega

theorem lower_even (x b q : Nat) (hb : b = 2*q)
    (h : 3*b <= 2*x) : 4*b <= 2*x+b := by omega

theorem lower_odd (x b q : Nat) (hb : b = 2*q+1)
    (h : 3*b <= 2*x) : 4*b+1 <= 2*x+b := by omega

theorem small_seven (x b : Nat) (hb : 7 <= b)
    (h1 : b+4 <= x) (h2 : 3*b <= 2*x) (hn : 2*x+b <= 30) :
    x=11 ∧ b=7 ∧ 2*x+b=29 := by omega

theorem small_nine (x b : Nat) (hb : 9 <= b)
    (h1 : b+4 <= x) (h2 : 3*b <= 2*x) (hn : 2*x+b <= 38) :
    x=14 ∧ b=9 ∧ 2*x+b=37 := by omega

theorem seven_edges (e : Nat) (h1 : 54<=e) (h2 : e+4<=58) : e=54 := by omega

theorem nine_edges (e : Nat) (h1 : 69<=e) (h2 : e+4<=74) : e=69 ∨ e=70 := by omega

theorem digon_interior (m a delta : Nat) (ha : 5<=a)
    (h : 5*m + 2 + a <= 6*m + delta) : 7 <= m+delta := by omega

theorem disjoint_digons (m n d e : Nat) (h1 : 7 <= m+d) (h2 : 7 <= n+e)
    (hd : d+e<=1) : 15<=m+n+2 := by omega

theorem seven_inner (e c : Nat) (h1 : e=11+c) (h2 : e<=12) :
    (c=0 ∧ e=11) ∨ (c=1 ∧ e=12) := by omega

theorem splice_shift (A C B D r j b : Int) (h : 8*r=j-b) :
    8*(A*B+r*(A+C)*D)=8*A*B-b*(A+C)*D+j*(A+C)*D := by
  calc
    8*(A*B+r*(A+C)*D) = 8*A*B+(8*r)*(A+C)*D := by
      rw [Int.mul_add]
      simp only [Int.mul_assoc]
    _ = 8*A*B+(j-b)*(A+C)*D := by rw [h]
    _ = 8*A*B-b*(A+C)*D+j*(A+C)*D := by
      rw [Int.sub_mul, Int.sub_mul]
      omega

def A : Nat := 1754460984151
def C : Nat := 3204816170363
def A2 : Nat := 712909487363
def Ap : Nat := 6613649078823708554597383
def Cp : Nat := 14323583209464311191024427
def P : Nat := 103203587303

theorem repeat_numbers : A = 17*P ∧ Ap = A2*(A+C)+A*A ∧ Cp = A*(A+2*C) := by decide

theorem repeat_units : Nat.gcd A C=1 ∧ Nat.gcd A Ap=1 ∧ Cp%A=0 := by decide

theorem gcd11 : Nat.gcd (Nat.gcd 8877886005223092398027911845830 8987779770400814854232112965990) 8955000526208640762789424094966 = 2 := by decide

theorem gcd13 : Nat.gcd 22557747797986793579964845269882158 21966810009434169949679128243857246 = 6 := by decide

theorem gcd15 : Nat.gcd 39112971133151774577925178674890367238 39430921185634365840169027499727354758 = 2 := by decide

theorem gcd17 : Nat.gcd 36043103449863812251097270978096854487774 30247399845345308715983860678362779582798 = 34 := by decide

theorem exceptional_residues :
    1085130435694684667054323259 % 17 = 5 ∧ P % 16 = 7 ∧
    (16*1085130435694684667054323259 - 17*608172782271690641420217467) % P = 35584697809 ∧
    802987090217585763386505 % P = 22267361163 := by decide

theorem small_residues : 846465 % 9 = 6 ∧ 363821957 % 5 = 2 ∧
    712909487363 % 49 = 24 ∧ 1203600429319903 % 81 = 79 := by decide

#print axioms lower_bounds
#print axioms lower_even
#print axioms lower_odd
#print axioms small_seven
#print axioms small_nine
#print axioms seven_edges
#print axioms nine_edges
#print axioms digon_interior
#print axioms disjoint_digons
#print axioms seven_inner
#print axioms splice_shift
#print axioms repeat_numbers
#print axioms repeat_units
#print axioms gcd11
#print axioms gcd13
#print axioms gcd15
#print axioms gcd17
#print axioms exceptional_residues
#print axioms small_residues
end PlanarCapFive34
