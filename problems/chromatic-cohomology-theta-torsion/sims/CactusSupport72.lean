import Std

namespace CactusSupport72

abbrev Exp (n : Nat) := Fin n -> Nat

def term {n : Nat} (a : Exp n) (u v : Fin n) (m j : Nat) : Exp n :=
  fun k => a k + (if k = u then j else if k = v then m - 1 - j else 0)

def fits {n : Nat} (cap : Nat) (a : Exp n) : Prop := forall k, a k < cap

def act {n : Nat} (a : Exp n) (u v k : Fin n) : Prop :=
  a k > 0 \/ k = u \/ k = v

def lowerMul {n : Nat} (a : Exp n) (u v : Fin n) : Exp n :=
  fun k => if k = u \/ k = v then a k else a k - 1

def liftExp {n : Nat} (U : Fin n -> Bool) (b : Exp n) : Exp n :=
  fun k => if U k then b k + 1 else b k

def downExp {n : Nat} (a : Exp n) : Exp n := fun k => a k - 1

def lowerOK {n : Nat} (U : Fin n -> Bool) (cap : Nat) (b : Exp n) : Prop :=
  fits cap b /\ forall k, U k = false -> b k = 0

def upperOK {n : Nat} (U : Fin n -> Bool) (cap : Nat) (a : Exp n) : Prop :=
  fits cap a /\ forall k, (a k > 0) <-> U k = true

def upperMul {n : Nat} (U : Fin n -> Bool) (b : Exp n) (u v : Fin n) : Exp n :=
  fun k => if k = u \/ k = v then b k else if U k then b k + 1 else b k

-- A surviving monomial of the edge relation has both endpoint exponents positive.
theorem surviving_index {n m j : Nat} (a : Exp n) (u v : Fin n)
    (huv : u ≠ v) (hm : 4 <= m) (hj : j < m)
    (h : fits (m-1) (term a u v m j)) : 1 <= j /\ j <= m-2 := by
  have hu := h u
  have hv := h v
  have hvu : v ≠ u := Ne.symm huv
  simp [term, hvu] at hu hv
  omega

-- The surviving term lies entirely within the fixed positive-support summand.
theorem support_term {n m j : Nat} (a : Exp n) (u v k : Fin n)
    (hm : 4 <= m) (hj : 1 <= j) (hj' : j <= m-2) :
    term a u v m j k > 0 <-> act a u v k := by
  by_cases hku : k = u
  · simp [term, act, hku]; omega
  by_cases hkv : k = v
  · simp only [term, act, ite_eq_right hku, ite_eq_left hkv]; omega
  simp [term, act, hku, hkv]

-- Exact termwise identification after subtracting one from each supported exponent.
theorem shift_term {n m j : Nat} (a : Exp n) (u v : Fin n)
    (hm : 4 <= m) (hj : 1 <= j) (hj' : j <= m-2) :
    downExp (term a u v m j) = term (lowerMul a u v) u v (m-2) (j-1) := by
  funext k
  by_cases hku : k = u
  · simp [downExp, term, lowerMul, hku]; omega
  by_cases hkv : k = v
  · have hOr : k = u \/ k = v := Or.inr hkv
    simp only [downExp, term, lowerMul, ite_eq_right hku, ite_eq_left hkv, ite_eq_left hOr]; omega
  simp [downExp, term, lowerMul, hku, hkv]

-- The column's allowed upper indices are exactly those of the lower edge sum.
theorem shift_fits {n m j : Nat} (a : Exp n) (u v : Fin n)
    (hm : 4 <= m) (hj : 1 <= j) (hj' : j <= m-2) :
    fits (m-1) (term a u v m j) <->
    fits (m-2) (term (lowerMul a u v) u v (m-2) (j-1)) := by
  rw [<- shift_term a u v hm hj hj']
  constructor <;> intro h k <;> have hk := h k <;> simp [downExp] at * <;> omega

-- The upper/lower exponent map is a bijection for each support U.
theorem lift_down {n cap : Nat} (U : Fin n -> Bool) (a : Exp n)
    (h : upperOK U cap a) : liftExp U (downExp a) = a := by
  funext k
  have hk := h.2 k
  cases e : U k <;> simp [liftExp, downExp, e] at * <;> omega

theorem down_lift {n cap : Nat} (U : Fin n -> Bool) (b : Exp n)
    (h : lowerOK U cap b) : downExp (liftExp U b) = b := by
  funext k
  cases e : U k
  · have hb := h.2 k e; simp [downExp, liftExp, e, hb]
  · simp [downExp, liftExp, e]

theorem down_ok {n cap : Nat} (U : Fin n -> Bool) (a : Exp n)
    (hcap : 2 <= cap) (h : upperOK U cap a) : lowerOK U (cap-1) (downExp a) := by
  constructor
  · intro k; have hk := h.1 k; simp [downExp]; omega
  · intro k e; have hk := h.2 k; simp [e] at hk; simp [downExp]; omega

theorem lift_ok {n cap : Nat} (U : Fin n -> Bool) (b : Exp n)
    (h : lowerOK U cap b) : upperOK U (cap+1) (liftExp U b) := by
  constructor
  · intro k; have hk := h.1 k; simp [liftExp]; split <;> omega
  · intro k; cases e : U k
    · have hb := h.2 k e; simp [liftExp, e, hb]
    · simp [liftExp, e]

-- Conversely every lower-index edge multiplier lifts to the fixed upper support.
theorem lower_upper_mul {n cap : Nat} (U : Fin n -> Bool) (b : Exp n)
    (u v : Fin n) (h : lowerOK U cap b) : lowerMul (upperMul U b u v) u v = b := by
  funext k
  by_cases hkv : k = u \/ k = v
  · simp [lowerMul, upperMul, hkv]
  cases e : U k
  · have hb := h.2 k e; simp [lowerMul, upperMul, hkv, e, hb]
  · simp [lowerMul, upperMul, hkv, e]

theorem upper_mul_support {n cap : Nat} (U : Fin n -> Bool) (b : Exp n)
    (u v k : Fin n) (h : lowerOK U cap b) (hu : U u = true) (hv : U v = true) :
    act (upperMul U b u v) u v k <-> U k = true := by
  by_cases hku : k = u
  · subst k; simp [act, hu]
  by_cases hkv : k = v
  · subst k; simp [act, hv]
  cases e : U k
  · have hb := h.2 k e; simp [act, upperMul, hku, hkv, e, hb]
  · simp [act, upperMul, hku, hkv, e]

-- No edge-sum coefficient is lost or merged: j <-> j-1 is injective on its range.
theorem index_bijection (m j : Nat) (hm : 4 <= m) :
    (1 <= j /\ j <= m-2) <-> exists i : Nat, (i < m-2 /\ j = i+1) /\ forall k : Nat, (k < m-2 /\ j = k+1) -> k = i := by
  constructor
  · intro h; refine ⟨j-1, ⟨?_, ?_⟩, ?_⟩ <;> omega
  · rintro ⟨i, hi, _⟩; omega

#print axioms surviving_index
#print axioms support_term
#print axioms shift_term
#print axioms shift_fits
#print axioms lift_down
#print axioms down_lift
#print axioms down_ok
#print axioms lift_ok
#print axioms lower_upper_mul
#print axioms upper_mul_support
#print axioms index_bijection

end CactusSupport72

namespace CactusIntervals72

def interval (a b k : Int) : Prop := a <= k /\ k <= b

def shift (P : Int -> Prop) (s k : Int) : Prop := P (k-s)

def spread (P : Int -> Prop) (d k : Int) : Prop :=
  exists j : Int, 0 <= j /\ j <= d /\ P (k-j)

theorem spread_interval (a b d k : Int) (hab : a <= b) (hd : 0 <= d) :
    spread (interval a b) d k <-> interval a (b+d) k := by
  constructor
  · rintro ⟨j,hj,hjd,hk⟩; unfold interval at *; omega
  · intro hk; unfold interval at hk
    by_cases h : k <= b
    · refine ⟨0, by omega, hd, ?_⟩; unfold interval; omega
    · refine ⟨k-b, by omega, by omega, ?_⟩; unfold interval; omega

theorem joined_intervals (a b c d k : Int)
    (hab : a <= b) (hcd : c <= d) (h1 : a <= d+1) (h2 : c <= b+1) :
    interval a b k \/ interval c d k <-> interval (min a c) (max b d) k := by
  unfold interval
  omega

-- A connected cubic cactus with shortest odd cycle 2*r+1 has root-generator
-- top B and torsion interval [r+2,B+3-r].  Attaching an odd block 2*s+1
-- gives free shifts [0,2*s-1] and the entire decorated top strip [s+2,s+B+2].
theorem odd_attachment (B r s k : Int) (hr : 1 <= r) (hs : 1 <= s)
    (hB : 2*r-1 <= B) :
    spread (interval (r+2) (B+3-r)) (2*s-1) k \/ interval (s+2) (s+B+2) k
      <-> interval (min r s+2) (B+(2*s-1)+3-min r s) k := by
  rw [spread_interval _ _ _ _ (by omega) (by omega)]
  unfold interval
  omega

theorem even_attachment (B r d k : Int) (hr : 1 <= r) (hB : 2*r-1 <= B)
    (hd : 0 <= d) :
    spread (interval (r+2) (B+3-r)) d k <-> interval (r+2) (B+d+3-r) k := by
  rw [spread_interval _ _ _ _ (by omega) hd]
  unfold interval; omega

-- Tensoring two components with respective total-degree ceilings H,K,
-- and odd-girth parameters r,s; the union is gap-free and obeys the same formula.
theorem tensor_two_odd (H K r s k : Int) (hr : 1 <= r) (hs : 1 <= s)
    (hH : 2*r+1 <= H) (hK : 2*s+1 <= K) :
    spread (interval (r+2) (H+1-r)) K k \/
      spread (interval (s+2) (K+1-s)) H k
      <-> interval (min r s+2) (H+K+1-min r s) k := by
  rw [spread_interval _ _ _ _ (by omega) (by omega),
      spread_interval _ _ _ _ (by omega) (by omega)]
  unfold interval; omega

-- Consecutive induced supports sharing an old-cycle witness give intervals
-- that touch or overlap, irrespective of how much the new odd girth decreases.
theorem witness_step (a b c d w k : Int)
    (h1 : interval a b w) (h2 : interval c d (w+1)) :
    interval a b k \/ interval c d k <-> interval (min a c) (max b d) k := by
  have h1' := h1
  have h2' := h2
  unfold interval at h1' h2'
  exact joined_intervals a b c d k (by omega) (by omega) (by omega) (by omega)

-- Endpoint simplification: cactus Euler formula c=n-e+cycles.
theorem endpoint5 (n e c cycles r : Int) (h : c = n-e+cycles) :
    n+(n+c-cycles)+1-r = 3*n-e+1-r := by omega

theorem endpoint4 (n e c cycles : Int) (h : c = n-e+cycles) :
    n+c = 2*n-e+cycles := by omega

#print axioms spread_interval
#print axioms joined_intervals
#print axioms odd_attachment
#print axioms even_attachment
#print axioms tensor_two_odd
#print axioms witness_step
#print axioms endpoint5
#print axioms endpoint4

end CactusIntervals72
