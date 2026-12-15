import Std
namespace IncidenceCutoff113
-- Charges are scaled by six, degrees and incidences are nonnegative integers.
theorem b_no_h2 (d s : Int) (hd : d >= 4) (hs : s <= d-1) :
    6*d-21 >= s := by omega
theorem b_one_h2 (d s : Int) (hd : d >= 4) (hs : s <= d) :
    6*d-18 >= s := by omega
theorem b_small_direct (s : Int) (hs : s <= 2) : 3 >= s := by omega
theorem a_nonleaf (d s : Int) (hd : d >= 3) (hs : s >= 1)
    (h : d >= 5 ∨ s >= 2) : 2*d+4*s-12 >= s := by omega
theorem a_deg4_short : (2*4+4*1-12+2 : Int) >= 1 := by decide
theorem a_leaf (d s : Int) (hd : d >= 3) (hs : s >= 1)
    (h : d >= 5 ∨ s >= 2) : 4*d+14*s-30 >= s := by omega
theorem a_leaf_one_hub (d : Int) (hd : d >= 3) :
    9*d+9-30-5*(d-2) >= 1 := by omega
theorem incidence (D f h k l T J : Int) (hD : D <= J)
    (hcharge : 6*D >= 6-6*f-30*h-30*k+T*h-2*l-3-4*h) :
    T*h-34*h <= 6*(J-1+f+5*k)+2*l+3 := by omega
theorem branch_bound (D f b h k J : Int) (hD : D <= J)
    (hcharge : 6*D >= 6-6*f+b-h-k-1-30*h-30*k) :
    b <= 31*h+31*k+6*f+6*J-5 := by omega
theorem chain_bound (D J m b a1 a2 a4 a5 a6 eB eI t : Int)
    (hD : D <= J) (h1 : a1 >= 0) (_h2 : a2 >= 0)
    (hB : 3*eB <= 2*a1) (hI : eI <= a2)
    (hL : a4+2*a5+3*a6 <= 23+t)
    (hdef : D=3+m+2*a1+a2-a4-2*a5-3*a6-4*b-eB-eI) :
    m <= 4*b+J+20+t := by omega
theorem order_bound (n m b J t : Int)
    (hm : m <= 4*b+J+20+t) (hn : n <= b+2*m+23+t) :
    n <= 9*b+2*J+63+3*t := by omega
def F : Int := 1+41+41*40^4
def M : Int := 1+40^3
def K (t : Int) : Int := 2*F+42+5*M+2*t
def H (J t : Int) : Int := (6*(J-1+F+5*K t)+2*(21+t)+3)/7
def B (J t : Int) : Int := 31*H J t+31*K t+6*F+6*J-5
def C (J t : Int) : Int := max F (9*B J t+2*J+63+3*t)
def L2 (J : Int) : Int := C (J+40) (J+9)+(J+23)*C (J+2) 1
def global (J : Int) : Int := C (J+40) (J+9)+(J+23)*L2 (J+2)
theorem constants : F=104960042 ∧ M=64001 ∧ K 0=210240131 := by decide
theorem minimum_bounds : H 1 0=990994889 ∧ B 1 0=37868045873 ∧ C 1 0=340812412922 := by decide
theorem rank_bound : (C 1 0+1)/3=113604137641 := by decide
theorem marked_values : C 44 13=340812465031 ∧ C 46 15=340812471845 ∧ C 8 1=340812418060 := by decide
theorem global_bound : L2 6=10224372595585 ∧ global 4=276398872545826 := by decide
end IncidenceCutoff113
#print axioms IncidenceCutoff113.b_no_h2
#print axioms IncidenceCutoff113.b_one_h2
#print axioms IncidenceCutoff113.b_small_direct
#print axioms IncidenceCutoff113.a_nonleaf
#print axioms IncidenceCutoff113.a_deg4_short
#print axioms IncidenceCutoff113.a_leaf
#print axioms IncidenceCutoff113.a_leaf_one_hub
#print axioms IncidenceCutoff113.incidence
#print axioms IncidenceCutoff113.branch_bound
#print axioms IncidenceCutoff113.chain_bound
#print axioms IncidenceCutoff113.order_bound
#print axioms IncidenceCutoff113.constants
#print axioms IncidenceCutoff113.minimum_bounds
#print axioms IncidenceCutoff113.rank_bound
#print axioms IncidenceCutoff113.marked_values
#print axioms IncidenceCutoff113.global_bound
