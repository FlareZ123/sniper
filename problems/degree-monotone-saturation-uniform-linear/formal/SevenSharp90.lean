import Std
import Lean

set_option warningAsError true
namespace SevenSharp90

-- A130's good cubic rows after removing the mixed P4.
def rows : List (Int × Int × Int × Int) := [(1,1,2,0),(1,2,1,0),(1,3,0,0),(2,2,2,1),(2,3,1,1),(2,4,0,1),(3,3,0,2),(3,3,0,3),(3,3,2,2),(3,4,1,2),(3,5,0,2),(4,4,0,4),(4,4,2,3),(4,5,1,3),(4,6,0,3),(5,5,0,5),(5,7,0,4)]
def g (r : Int × Int × Int × Int) : Int := let (h,t,s,e):=r; 4*(e-h)+3*t+s-h
def f (r : Int × Int × Int × Int) : Int := let (h,t,s,e):=r; 36*(e-h)+25*t+9*s-13*h

theorem row_liabilities : rows.all (fun r => if r=(1,1,2,0) then f r = -6 else f r ≥ 3*r.2.2.1) = true := by decide

theorem g_budget (p C delta E a D t h sA PA L K gsum : Int)
    (hC : C=a+h+D) (hD : D=a+delta)
    (hSlots : t+2*E+sA+PA+L=3*a+D)
    (hId : 2*p-C=2*delta+2*E+gsum-PA-5*L)
    (hForestRows : 12*gsum≥12*(a-K-E)+h-t) :
    24*p-13*C≥22*delta+14*E+sA-11*PA-59*L+6*a-12*K := by omega

theorem one_anomaly_component_budget (G delta E a sA PA L K : Int)
    (hG : G≥22*delta+14*E+sA-11*PA-59*L+6*a-12*K)
    (hd : delta≥0) (he : E≥0) (hs : sA≥0)
    (hpa : 0≤PA ∧ PA≤2) (hl : 0≤L ∧ L≤1)
    (hex : L=0 ∨ PA=0) (hK : 2*K≤a+2)
    (ha : a≥2) (hSpecial : PA+L>0 → K=1 ∧ delta≥1 ∧ E≥a-1) : G≥-12-13*L := by omega

theorem lower47 (p C n e L G : Int)
    (hp : p=4*e-5*n) (hC : 2*C=n+p+2*L) (hG : G=24*p-13*C)
    (h : G≥-12-13*L) : 35*e≥47*n-6 := by omega

theorem active_slots (v E delta : Int) (hv : v≥4) (he : E≥v-1) :
    3*(4*v+delta-2*E) ≤ 10*E+3*delta := by omega

theorem open_component_slots (v E delta : Int) (he : E≥v-1) (hd : delta≥1) :
    4*v+delta-2*E ≤ 2*E+5*delta := by omega

theorem f_budget1 (F delta E PA L bad : Int)
    (h : F≥16*delta+14*E-11*PA-47*L-bad)
    (hb : bad≤40*E+12*delta+20) : F≥4*delta-26*E-11*PA-47*L-20 := by omega

theorem f_budget2 (F delta E PA L bad : Int)
    (h : F≥16*delta+14*E-11*PA-47*L-bad)
    (hb : bad≤24*E+60*delta+108) : F≥-44*delta-10*E-11*PA-47*L-108 := by omega

theorem sharp_mix (p C delta E PA L F G : Int)
    (hF : F=18*p-13*C) (hG : G=24*p-13*C)
    (hg : G≥22*delta+14*E-11*PA-59*L-12)
    (h1 : F≥4*delta-26*E-11*PA-47*L-20)
    (h2 : F≥-44*delta-10*E-11*PA-47*L-108) :
    488*p-299*C≥-253*PA-1229*L-937 := by omega

theorem lower921 (p C n e PA L : Int)
    (hp : p=4*e-5*n) (hC : 2*C=n+p+2*L)
    (h : 488*p-299*C≥-253*PA-1229*L-937)
    (hpa : 0≤PA ∧ PA≤2) (hl : 0≤L ∧ L≤1) (hex : L=0 ∨ PA=0) :
    677*e≥921*n-933 := by omega

theorem quartic_sharp (p C n e PA L F : Int)
    (hp : p=4*e-5*n) (hC : 2*C=n+p+2*L)
    (hF : F=18*p-13*C) (h : F≥-11*PA-47*L-108)
    (hpa : 0≤PA ∧ PA≤2) (hl : 0≤L ∧ L≤1) (hex : L=0 ∨ PA=0) :
    46*e≥64*n-142 := by omega

-- Comparisons use the two fixed-threshold author-level exact formulae as hypotheses.
def c6 (n : Nat) : Nat := [0,11,10,9,4,11,6,13,8,3,10,9][n%12]!
def c5 (n : Nat) : Nat := [0,5,10,9,8,7][n%6]!
def h6 (n : Nat) : Nat := if n=6 then 14 else if n=7 then 13 else if n=15 then 20 else (5*n+c6 n)/4
def h5 (n : Nat) : Nat := if n=9 then 11 else (7*n+c5 n)/6

theorem c6le (n : Nat) : c6 n≤13 := by
  have h : n%12<12 := Nat.mod_lt _ (by decide)
  unfold c6
  have hr : n%12=0 ∨ n%12=1 ∨ n%12=2 ∨ n%12=3 ∨ n%12=4 ∨ n%12=5 ∨ n%12=6 ∨ n%12=7 ∨ n%12=8 ∨ n%12=9 ∨ n%12=10 ∨ n%12=11 := by omega
  rcases hr with h'|h'|h'|h'|h'|h'|h'|h'|h'|h'|h'|h' <;> simp [h']

theorem c5le (n : Nat) : c5 n≤10 := by
  have h : n%6<6 := Nat.mod_lt _ (by decide)
  unfold c5
  have hr : n%6=0 ∨ n%6=1 ∨ n%6=2 ∨ n%6=3 ∨ n%6=4 ∨ n%6=5 := by omega
  rcases hr with h'|h'|h'|h'|h'|h' <;> simp [h']

theorem strict5to6 (n : Nat) (hn : n≥6) : h6 n>h5 n := by
  by_cases hn' : n<32
  · have hsmall : ∀ i : Fin 32, 6≤i.val → h6 i.val>h5 i.val := by decide
    exact hsmall ⟨n,hn'⟩ hn
  · unfold h6 h5
    simp [show n≠6 by omega,show n≠7 by omega,show n≠15 by omega,show n≠9 by omega]
    have hb := c5le n
    omega

theorem strict6to7 (n e : Nat) (hn : n≥32) (he : 35*e+6≥47*n) : e>h6 n := by
  by_cases hh : n<37
  · have hsmall : ∀ i : Fin 37, 32≤i.val → 35*h6 i.val+6<47*i.val := by decide
    have hb : 35*h6 n+6<47*n := by simpa using hsmall ⟨n,hh⟩ hn
    omega
  · unfold h6
    simp [show n≠6 by omega,show n≠7 by omega,show n≠15 by omega]
    have hb := c6le n
    omega

#print axioms row_liabilities
#print axioms g_budget
#print axioms one_anomaly_component_budget
#print axioms lower47
#print axioms active_slots
#print axioms open_component_slots
#print axioms f_budget1
#print axioms f_budget2
#print axioms sharp_mix
#print axioms lower921
#print axioms quartic_sharp
#print axioms strict5to6
#print axioms strict6to7
end SevenSharp90
