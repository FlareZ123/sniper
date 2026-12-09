import Std

namespace ExceptionWindow9

-- All polynomials are handled in the accompanying mathematical proof;
-- these declarations check the integer degree, characteristic and multiplicity arithmetic.
theorem degrees (e k a r u b m qA qR : Int)
    (ha : 2*a=4*e+1-k) (hr : 2*r=2*e+k+1)
    (hu : u=e+k+1) (hb : 2*b=8*e+3-k) (hm : m=e+k)
    (hA : qA=a+e-u) (hR : qR=r+e-u) :
    u+2*a=5*e+2 ∧ b+r=5*e+2 ∧ r+a=3*e+1 ∧
    2*r=m+e+1 ∧ 2*r-k=2*e+1 ∧
    2*qA=4*e-3*k-1 ∧ 2*qR=2*e-k-1 ∧
    qA+qR=3*e-2*k-1 ∧ a-e=qR+1 := by omega

theorem reverse_precision (e k m l d hdeg : Int)
    (hm : m=e+k) (hd : d=m-l) (hh : hdeg≤3*k+1-l) :
    e≤2*k+d+1-hdeg := by omega

theorem leading_ratio_impossible (e k m l d j p : Int)
    (he : 0<e) (hk : 0<k) (hm : m=e+k) (hd : d=m-l)
    (hl : 0<l) (hj : 2≤j) (hjd : j≤d+1) (hp : p=9*e+5)
    (hkb : 3*k≤4*e-1) : 0<m-(j-1) ∧ m-(j-1)<p := by omega

theorem first_order_denominators (e p j : Int)
    (he : 0<e) (hp : p=9*e+5) (hj : 2≤j) (hje : j<e) :
    0<j-1 ∧ j-1<p := by omega

theorem low_window (e k d : Int) (hd : 2*d=5*k-4*e-3)
    (h : e≤k+d+1) : 6*e+1≤7*k := by omega

theorem no_late_min (e k : Int) (he : 10≤e)
    (hs : 5*k≤4*e+3) (h : e≤k+1) : False := by omega

theorem high_window_degrees (e k qA qR : Int)
    (he : 2≤e) (hk : e+1≤k)
    (hA : 2*qA=4*e-3*k-1) (hR : 2*qR=2*e-k-1)
    (hnA : 0≤qA) (hnR : 0≤qR) :
    qA+qR<e ∧ qA<e ∧ qR<e ∧ 2*qA≤e-4 ∧ 2*qR≤e-2 := by omega

theorem invertible_coeffs (e p j : Int) (he : 1≤e) (hp : p=9*e+5)
    (hj : 0≤j) (hje : j<e) :
    0<5*(e+1)-4*j ∧ 5*(e+1)-4*j<p ∧
    0<6*(e+1)-4*j ∧ 6*(e+1)-4*j<p := by omega

theorem multiplicity_residue (e p qA qR i j : Int)
    (he : 2≤e) (hp : p=9*e+5)
    (hA : 2*qA≤e-4) (hR : 2*qR≤e-2)
    (hi : 0≤i ∧ i≤qA) (hj : 0≤j ∧ j≤qR) :
    -p<5*j-6*i ∧ 5*j-6*i<p := by omega

theorem common_power_multiplicities (i j : Nat) (h : 5*j=6*i) :
    i%5=0 ∧ j%6=0 ∧ i/5=j/6 := by omega

theorem fourth_power_degrees (e qA qR d v : Int)
    (he : 2≤e) (hA : 2*qA≤e-4) (hR : 2*qR≤e-2)
    (hd : 0≤d ∧ 5*d≤qA) (hv : v=qR+1) :
    4*d<e ∧ 3*d+v<e := by omega

theorem correction_nontrivial (e k qR v : Int)
    (he : 4≤e) (hk : 3*k≤4*e-1) (hR : 2*qR=2*e-k-1)
    (hv : v=qR+1) : 1<v := by omega

theorem fourth_power_contradiction (e d v : Int)
    (he : 2≤e) (hd : 0≤d) (hv : 1<v)
    (h1 : 4*d<e) (h2 : 3*d+v<e) :
    4*d<e+1 ∧ e+1<e+3*d+v ∧ e+3*d+v<2*e := by omega

theorem parity_upper (e k : Int) (he : e%2=0) (hk : k%2=1)
    (h : ¬ e+1≤k) : k≤e-1 := by omega

theorem unique_branch (e k s mult1 mult2 : Int)
    (hk : k≤e-1) (hs : 2*s=6*e+3-3*k)
    (h1 : s-e-1≤mult1) (h2 : e+4≤2*mult2) : e<mult1+mult2 := by omega

theorem multiplicity_threshold (e k s : Int)
    (hk : k≤e-1) (hs : 2*s=6*e+3-3*k) :
    e+4≤2*(s-e-1) := by omega

theorem window_nonempty (e k : Int) (hlo : 6*e+1≤7*k)
    (hhi : k≤e-1) : 8≤e := by omega

#print axioms degrees
#print axioms reverse_precision
#print axioms leading_ratio_impossible
#print axioms first_order_denominators
#print axioms low_window
#print axioms no_late_min
#print axioms high_window_degrees
#print axioms invertible_coeffs
#print axioms multiplicity_residue
#print axioms common_power_multiplicities
#print axioms fourth_power_degrees
#print axioms correction_nontrivial
#print axioms fourth_power_contradiction
#print axioms parity_upper
#print axioms unique_branch
#print axioms multiplicity_threshold
#print axioms window_nonempty
end ExceptionWindow9
