import Std

namespace AllDoubleRigidity22

/- The geometric input is an all-double witness family in each orientation.
   These lemmas certify the exact finite-cardinality/inequality consequences,
   not the matroid geometry itself. -/

theorem coupling (k eX eY gX gY fX fY : Nat)
    (hx : k + fX <= eX + gX) (hy : k + fY <= eY + gY)
    (ux : eX + gY <= k) (uy : eY + gX <= k) :
    fX = 0 ∧ fY = 0 ∧ gX = gY ∧ eX + gX = k ∧ eY + gY = k := by
  omega

theorem allDoubleCount (k c g b : Nat)
    (hk : k = 2 * (c + g)) (hb : b = g + 2*c) :
    2*b = k + 2*c := by omega

theorem fullSlotSaturation (k d e g ext : Nat)
    (he : e + g = k) (hcount : e + ext = 2*k + d) :
    ext = k + d + g := by omega

theorem allDirtyCount (k c g d : Nat)
    (hk : k = 2*(c+g)) (hd : d = 2*c+g) :
    d+g=k := by omega

theorem fullPairIncidence (k q ext : Nat)
    (he : ext = 2*k) (hq : q = k+ext) : q = 3*k := by omega

theorem capGroupSix (q d u : Nat)
    (hq : 4+d+u <= q) (cap : q <= 6)
    (hd : d+u = 2) : q=6 := by omega

/- A coincident pair with exactly one OO gives a clean vertex with two
   CC external arcs. CC arcs are bad, and a clean vertex has <=1 bad arc. -/
theorem singleOOImpossible (cc bad : Nat) (hc : 2 <= cc)
    (hb : cc <= bad) (clean : bad <= 1) : False := by omega

/- m = k/2; the nonshared line has q>=5 paired rows and each of its
   2*q points has two distinct opposite paired incidences. -/
theorem nonsharedBound (m q : Nat) (hq : 5 <= q) (hi : 4*q <= m) :
    20 <= m := by omega

/- In a fully shared family the 3*k distinct paired intersections and
   at least 2 singleton incidences per line use >= 10*m unordered pairs.
   Check the finite integer boundary m<21 without native_decide. -/
theorem sharedBound : ∀ m : Fin 21, 0 < m.val →
    m.val * (m.val - 1) < 20 * m.val := by decide

theorem arbitraryCapBound (m k : Nat) (hm : 0 < m) (hk : k=2*m)
    (h : 20 <= m ∨ 20*m <= m*(m-1)) : 40 <= k := by
  rcases h with h | h
  · omega
  · by_cases hb : m < 21
    · have hf := sharedBound ⟨m,hb⟩ hm
      exact False.elim ((Nat.not_lt_of_ge h) hf)
    · omega

theorem capThirteenBound (m k q : Nat) (hk : k=2*m) (hq : q=6)
    (h : 4*q <= m) : 48 <= k := by omega

/- If all selected q=6, no shared line at actual line size <=13:
   two opposite centers force two distinct singleton points. -/
theorem capThirteenNonshared (size q singletons : Nat)
    (hsize : size <= 13) (hq : q=6)
    (hs : 2*q+singletons <= size) (hshared : 2 <= singletons) : False := by omega

/- Algebraic form of the 9/8 discrepancy route: first k-c swaps, then
   floor((18k-2)/8), provided W>0 and W<=2*k. -/
theorem routeBound (k c w d : Nat) (hk : 3 <= k) (hc : c <= k)
    (hw : w <= 2*k) (hd : 8*d <= 9*w-2)
    (hlarge : k+7 < 4*c) : k-c+d <= 3*(k-1) := by omega

theorem routeCoincidenceLimit (k c : Nat) (h : ¬ k+7 < 4*c) :
    c <= (k+7)/4 := by omega

#print axioms coupling
#print axioms allDoubleCount
#print axioms fullSlotSaturation
#print axioms allDirtyCount
#print axioms fullPairIncidence
#print axioms capGroupSix
#print axioms singleOOImpossible
#print axioms nonsharedBound
#print axioms sharedBound
#print axioms arbitraryCapBound
#print axioms capThirteenBound
#print axioms capThirteenNonshared
#print axioms routeBound
#print axioms routeCoincidenceLimit

end AllDoubleRigidity22
