import Std
namespace MultiHubUpperEndpoint64

-- Accounting after isolating q peripheral vertices, with m ordinary vertices.
theorem edge_budget (q m h E b r bstar : Int)
    (hh : 2*h=q*(q-1)) (hr : r=q*m+h-E+b)
    (hb : bstar=r-q*(m-1)) : 2*b=2*bstar+2*E-q*(q+1) := by grind

-- Cross pairs of exceptional singleton components are counted at most twice.
theorem cross_ge_singletons (q l cross : Int) (hq : 3<=q)
    (hl : 0<=l) (h : l*(q-1)<=2*cross) : l<=cross := by
  have h1 : 0<=l*(q-3) := Int.mul_nonneg hl (by omega)
  grind

theorem cross_strict (q l cross : Int) (hq : 4<=q)
    (hl : 0<l) (h : l*(q-1)<=2*cross) : l<cross := by
  have h1 : 0<l*(q-3) := Int.mul_pos hl (by omega)
  grind

theorem two_terminal_bound (k e : Int) (hk : 3<=k)
    (he : 2*e<=k*(k-1)+4) : 2*e<k*(k+1) := by grind

-- Exact singleton signed difference, old b negatives and two positive routes,
-- reference b-1 negatives with two boundary labels.
def signedSingle (b sigma Q2 Q3 : Int) : Int :=
  (-2*b+4+sigma)*Q2 + (2*b-4-2*sigma)*Q3

def referenceSingle (b Q2 Q3 : Int) : Int :=
  (-2*b+4)*Q2 + (2*b-6)*Q3

theorem singleton_difference (b sigma Q2 Q3 : Int) :
    signedSingle b sigma Q2 Q3-referenceSingle b Q2 Q3 =
      sigma*(Q2-2*Q3)+2*Q3 := by
  unfold signedSingle referenceSingle
  grind

-- Local degree bound for marked pairs, then the virtual-degree correction.
theorem marked_pair_local (d p sigma : Int) (hd : 0<=d)
    (h : d<=sigma+p) : d*(d-1)<=d*(sigma-1)+d*p := by
  have h1 : 0<=d*(sigma+p-d) := Int.mul_nonneg hd (by omega)
  grind

theorem virtual_correction (d p sigma : Int) (hp : 0<=p)
    (hp2 : p<=2) (hd : d<=sigma+p) : d*p<=(sigma+2)*p := by
  have h1 : 0<=(sigma+2-d)*p := Int.mul_nonneg (by omega) hp
  grind

-- Aggregate marked-label budget, as used in the geometric series.
theorem mark_budget (sigma L b C1 C2 : Int) (hs : 2<=sigma)
    (hL : 0<=L) (hb : b<=L) (h1 : C1<=sigma+2)
    (h2 : C2<=b*(sigma-1)+2*(sigma+2)) :
    2*(C1*L+C2)<=sigma*(5*L+8) := by
  have h3 : 0<=(sigma+2-C1)*L := Int.mul_nonneg (by omega) hL
  have h4 : 0<=(L-b)*(sigma-1) := Int.mul_nonneg (by omega) (by omega)
  have h5 : 0<=(sigma-2)*L := Int.mul_nonneg (by omega) hL
  grind

theorem margin_window (M bstar L : Int) (hM : 512<=M)
    (h : 16*bstar<=M) (hL : L=bstar+3) : 14*L<=M := by omega

-- The strict rational geometric-tail bound, cleared of its denominator.
theorem strict_geometric_margin (M L : Int) (hM : 269<=M)
    (hL : 0<=L) (h : 14*L<=M) :
    (10*L+16)*(M-L)<(M-4)*(M-3*L) := by
  have hp : 0<M := by omega
  have h0 : 0<=10*L+16 := by omega
  have h1 : 0<=(10*L+16)*L := Int.mul_nonneg h0 hL
  have h2 : 0<(11*(M-4)-14*(10*L+16))*M :=
    Int.mul_pos (by omega) hp
  have h3 : 0<=(M-4)*(14*(M-3*L)-11*M) :=
    Int.mul_nonneg (by omega) (by omega)
  grind

theorem singleton_lower (sigma M Q2 Q3 : Int)
    (hs : 0<sigma) (hQ : 0<Q3) (hr : Q2=1+(M-2)*Q3) :
    sigma*(M-4)*Q3 < sigma*(Q2-2*Q3)+2*Q3 := by
  subst Q2
  have h : sigma*(1+(M-2)*Q3-2*Q3)+2*Q3 =
      sigma*(M-4)*Q3+sigma+2*Q3 := by grind
  omega

-- Two distinct excursion families dominate the comparison bound if the
-- ordinary missing budget is at most 1/16 at the limiting path scale.
theorem excursion_margin (Q R b : Int) (hQ : 0<Q) (h : 8*b*R<=Q) :
    Q < 2*(Q-2*b*R) := by grind

#print axioms edge_budget
#print axioms cross_ge_singletons
#print axioms cross_strict
#print axioms two_terminal_bound
#print axioms singleton_difference
#print axioms marked_pair_local
#print axioms virtual_correction
#print axioms mark_budget
#print axioms margin_window
#print axioms strict_geometric_margin
#print axioms singleton_lower
#print axioms excursion_margin
end MultiHubUpperEndpoint64
