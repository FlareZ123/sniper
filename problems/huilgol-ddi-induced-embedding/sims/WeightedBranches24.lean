import Std

namespace WeightedBranches24

/-- The nonnegative distance between two indices on a path. -/
def pathDist (a b : Nat) : Nat := (a-b)+(b-a)

/-- Exponent in the profile from a main-path vertex, or from a side leaf.
    A side leaf at depth a is attached at depth a-1. -/
def posExp (leaf : Bool) (a p : Nat) : Nat :=
  if leaf then pathDist (a-1) p + 2 else pathDist a p + 1

def negExp (shift a p : Nat) : Nat := a+p+1+shift

def mon (k e : Nat) : Int := if k=e then 1 else 0

def term (leaf : Bool) (shift a k p : Nat) : Int :=
  mon k (posExp leaf a p) - mon k (negExp shift a p)

/-- Sum over indices 1,...,r, in the notation of the manuscript. -/
def sum1 (r : Nat) (f : Nat -> Int) : Int :=
  match r with
  | 0 => 0
  | r+1 => sum1 r f + f (r+1)

def coeff (leaf : Bool) (shift a k r : Nat) (bits : Nat -> Int) : Int :=
  sum1 r (fun p => bits p * term leaf shift a k p)

/-- Positive exponents cannot catch the corresponding negative exponent.
    The bound a>=1 is needed only for a side leaf. -/
theorem pos_le (leaf : Bool) (a p : Nat) (ha : leaf = true -> 1 <= a) :
    posExp leaf a p <= a+p+1 := by
  cases leaf <;> simp [posExp, pathDist] at * <;> omega

theorem term_earlier_zero (leaf : Bool) (shift a p q : Nat)
    (hs : 1 <= shift) (ha : leaf = true -> 1 <= a) (hpq : p < q) :
    term leaf shift a (negExp shift a q) p = 0 := by
  have h := pos_le leaf a p ha
  have h1 : Not (negExp shift a q = posExp leaf a p) := by simp [negExp]; omega
  have h2 : Not (negExp shift a q = negExp shift a p) := by simp [negExp]; omega
  simp [term, mon, h1, h2]

theorem term_at (leaf : Bool) (shift a q : Nat) (hs : 1 <= shift) (ha : leaf = true -> 1 <= a) :
    term leaf shift a (negExp shift a q) q = -1 := by
  have h := pos_le leaf a q ha
  have h1 : Not (negExp shift a q = posExp leaf a q) := by simp [negExp]; omega
  simp [term, mon, h1]

theorem sum1_zero (r : Nat) (f : Nat -> Int)
    (h : forall p, 1 <= p -> p <= r -> f p = 0) : sum1 r f = 0 := by
  induction r with
  | zero => rfl
  | succ r ih =>
    rw [sum1, ih (fun p hp hpr => h p hp (by omega)), h (r+1) (by omega) (by omega)]
    rfl

theorem coeff_at_last (leaf : Bool) (shift a r q : Nat) (bits : Nat -> Int)
    (hs : 1 <= shift) (ha : leaf = true -> 1 <= a) (hq : 1 <= q) (hqr : q <= r)
    (hz : forall p, q < p -> p <= r -> bits p = 0) :
    coeff leaf shift a (negExp shift a q) r bits = -bits q := by
  induction r with
  | zero => omega
  | succ r ih =>
    by_cases h : q = r+1
    · subst q
      unfold coeff
      rw [sum1]
      have hzero : sum1 r (fun p => bits p * term leaf shift a (negExp shift a (r+1)) p) = 0 := by
        apply sum1_zero
        intro p hp hpr
        rw [term_earlier_zero leaf shift a p (r+1) hs ha (by omega)]
        simp
      rw [hzero, term_at leaf shift a (r+1) hs ha]
      omega
    · have hq' : q <= r := by omega
      have hr := ih hq' (fun p hp hpr => hz p hp (by omega))
      unfold coeff at *
      rw [sum1, hr, hz (r+1) (by omega) (by omega)]
      simp

/-- Exact triangular separation: the coefficient of the profile difference
    at exponent a+q+1+shift is the negated last unequal bit. The low-degree H
    contributions cannot affect this exponent when q>=1. -/
theorem last_bit_detected (leaf : Bool) (shift a r q : Nat) (bits : Nat -> Int)
    (hs : 1 <= shift) (ha : leaf = true -> 1 <= a) (hq : 1 <= q) (hqr : q <= r)
    (hz : forall p, q < p -> p <= r -> bits p = 0) (hne : Not (bits q = 0)) :
    negExp shift a q >= a+3 /\ Not (coeff leaf shift a (negExp shift a q) r bits = 0) := by
  constructor
  · simp [negExp]; omega
  · rw [coeff_at_last leaf shift a r q bits hs ha hq hqr hz]
    omega

/-- Equality of high profile coefficients gives a constant sequence of
    weighted root-profile coefficients, which vanishes by the top boundary. -/
theorem backward_zero (f : Nat -> Int) (L : Nat)
    (htop : f (L+1) = 0)
    (hstep : forall k, 1 <= k -> k <= L -> f (k+1) = f k) :
    forall k, 1 <= k -> k <= L+1 -> f k = 0 := by
  intro k hk hkL
  have h : forall d, k+d <= L+1 -> f (k+d) = f k := by
    intro d
    induction d with
    | zero => simp
    | succ d ih =>
      intro hd
      have hs := hstep (k+d) (by omega) (by omega)
      rw [show k+(d+1) = (k+d)+1 by omega, hs, ih (by omega)]
  have he := h (L+1-k) (by omega)
  rw [show k+(L+1-k) = L+1 by omega, htop] at he
  exact he.symm

/-- Detecting matrix abstraction. Rows are indexed by 1,...,r.  `rootSum`
    is the coefficient of the weighted sum of root polynomials at degree L.
    `rowDot p` is the weighted sum of the p-th row bits. -/
theorem detecting_rows_zero (f rowDot : Nat -> Int) (rootSum : Int) (L r : Nat)
    (hr : r+2 <= L) (htop : f (L+1) = 0)
    (hstep : forall k, 1 <= k -> k <= L -> f (k+1) = f k)
    (hL : f L = rootSum)
    (hrow : forall p, 1 <= p -> p <= r -> f (p+1) = rootSum + rowDot p) :
    rootSum = 0 /\ forall p, 1 <= p -> p <= r -> rowDot p = 0 := by
  have hzero := backward_zero f L htop hstep
  have hz : rootSum = 0 := by rw [<- hL]; exact hzero L (by omega) (by omega)
  refine ⟨hz, ?_⟩
  intro p hp hpr
  have h := hrow p hp hpr
  rw [hzero (p+1) (by omega) (by omega), hz] at h
  omega

#print axioms pos_le
#print axioms term_earlier_zero
#print axioms term_at
#print axioms coeff_at_last
#print axioms last_bit_detected
#print axioms backward_zero
#print axioms detecting_rows_zero

/-- Ordinary sum over zero-based indices. -/
def sum0 (n : Nat) (f : Nat -> Int) : Int :=
  match n with
  | 0 => 0
  | n+1 => sum0 n f + f n

theorem sum0_congr (n : Nat) (f g : Nat -> Int)
    (h : forall i, i<n -> f i = g i) : sum0 n f = sum0 n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [sum0, sum0, ih (fun i hi => h i (by omega)), h n (by omega)]

theorem sum0_zero (n : Nat) (f : Nat -> Int)
    (h : forall i, i<n -> f i = 0) : sum0 n f = 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [sum0, ih (fun i hi => h i (by omega)), h n (by omega)]
    rfl

theorem sum0_sub (n : Nat) (f g : Nat -> Int) :
    sum0 n (fun i => f i - g i) = sum0 n f - sum0 n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [sum0, sum0, sum0, ih]
    omega

theorem sum0_at (n j : Nat) (f : Nat -> Int) (hj : j<n)
    (hz : forall i, i<n -> Not (i=j) -> f i=0) : sum0 n f = f j := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [sum0]
    by_cases h : j=n
    · subst j
      rw [sum0_zero n f (fun i hi => hz i (by omega) (by omega))]
      simp
    · rw [ih (by omega) (fun i hi hne => hz i (by omega) hne), hz n (by omega) (by omega)]
      simp

/-- The signed sum of the first n powers of two has absolute value at most
    2^n-1 when all digits lie in {-1,0,1}. -/
theorem signed_pow_bound (n : Nat) (z : Nat -> Int)
    (hz : forall i, i<n -> -1 <= z i /\ z i <= 1) :
    -((2:Int)^n-1) <= sum0 n (fun i => z i * (2:Int)^i) /\
    sum0 n (fun i => z i * (2:Int)^i) <= (2:Int)^n-1 := by
  induction n with
  | zero => simp [sum0]
  | succ n ih =>
    have hp := ih (fun i hi => hz i (by omega))
    have hzn := hz n (by omega)
    have hcase : z n = -1 \/ z n = 0 \/ z n = 1 := by omega
    have hpos : 0 < (2:Int)^n := Int.pow_pos (by decide)
    rw [sum0, Int.pow_succ]
    rcases hcase with h | h | h <;> rw [h] <;> simp <;> omega

/-- Powers-of-two weights decode a whole block of bits, without any
    external detecting-matrix theorem. -/
theorem signed_pow_zero (n : Nat) (z : Nat -> Int)
    (hz : forall i, i<n -> -1 <= z i /\ z i <= 1)
    (he : sum0 n (fun i => z i * (2:Int)^i) = 0) :
    forall i, i<n -> z i = 0 := by
  induction n with
  | zero => intro i hi; omega
  | succ n ih =>
    have hp := signed_pow_bound n z (fun i hi => hz i (by omega))
    have hzn := hz n (by omega)
    have hcase : z n = -1 \/ z n = 0 \/ z n = 1 := by omega
    have hpos : 0 < (2:Int)^n := Int.pow_pos (by decide)
    rw [sum0] at he
    have hzero : z n=0 := by
      rcases hcase with h | h | h
      · rw [h] at he
        simp at he
        omega
      · exact h
      · rw [h] at he
        simp at he
        omega
    rw [hzero] at he
    simp at he
    intro i hi
    by_cases h : i=n
    · simpa [h] using hzero
    · exact ih (fun k hk => hz k (by omega)) he i (by omega)

/-- Sum of the layer-profile difference over all bit-marker trees. -/
def layerSum (q : Nat) (b : Nat -> Nat) (z : Nat -> Nat -> Int)
    (G : Nat -> Nat -> Nat -> Int) (k : Nat) : Int :=
  sum0 q (fun g => sum0 (b g) (fun i => z g i * G g i k))

/-- Exact triangular block decoding. Group g has its branch layer g+2.
    Earlier groups have arbitrary profile counts after branching; their bits
    have already been decoded. Later groups still have one stem vertex at
    this layer. All groups have one stem vertex at depth one. -/
theorem weighted_blocks_decode (q : Nat) (b : Nat -> Nat)
    (z : Nat -> Nat -> Int) (G : Nat -> Nat -> Nat -> Int)
    (hz : forall g i, g<q -> i<b g -> -1 <= z g i /\ z g i <= 1)
    (hfirst : forall g i, g<q -> i<b g -> G g i 1=1)
    (hbranch : forall g i, g<q -> i<b g -> G g i (g+2)=(2:Int)^i+1)
    (hlater : forall g h i, g<h -> h<q -> i<b h -> G h i (g+2)=1)
    (hzero1 : layerSum q b z G 1=0)
    (hzerog : forall g, g<q -> layerSum q b z G (g+2)=0) :
    forall g i, g<q -> i<b g -> z g i=0 := by
  intro g
  induction g using Nat.strongRecOn with
  | ind g ih =>
    intro i hg hi
    have hd : sum0 q (fun h => sum0 (b h) (fun j => z h j * G h j (g+2) - z h j * G h j 1)) = 0 := by
      have he : sum0 q (fun h => sum0 (b h) (fun j => z h j * G h j (g+2) - z h j * G h j 1)) =
          layerSum q b z G (g+2) - layerSum q b z G 1 := by
        unfold layerSum
        rw [<- sum0_sub]
        apply sum0_congr
        intro h hh
        exact sum0_sub (b h) _ _
      rw [he, hzerog g hg, hzero1]
      rfl
    let f : Nat -> Int := fun h => sum0 (b h) (fun j => z h j * G h j (g+2) - z h j * G h j 1)
    have hf : forall h, h<q -> Not (h=g) -> f h=0 := by
      intro h hh hne
      apply sum0_zero
      intro j hj
      by_cases hlt : h<g
      · rw [ih h hlt j hh hj]
        simp
      · rw [hlater g h j (by omega) hh hj, hfirst h j hh hj]
        simp
    have hd' : f g=0 := by
      have he := sum0_at q g f hg hf
      change sum0 q f=0 at hd
      omega
    have hw : f g = sum0 (b g) (fun j => z g j * (2:Int)^j) := by
      apply sum0_congr
      intro j hj
      rw [hbranch g j hg hj, hfirst g j hg hj, Int.mul_add, Int.mul_one]
      omega
    rw [hw] at hd'
    exact signed_pow_zero (b g) (z g) (fun j hj => hz g j hg hj) hd' i hi

/-- If every early sphere has fewer than T vertices, and the next sphere
    has at least T, the distance profile uniquely determines depth. -/
theorem depth_unique (c d : Nat -> Nat) (a b T : Nat)
    (hc : forall k, 1<=k -> k<=a -> c k<T) (hcnext : T<=c (a+1))
    (hd : forall k, 1<=k -> k<=b -> d k<T) (hdnext : T<=d (b+1))
    (he : forall k, c k=d k) : a=b := by
  by_cases h : a=b
  · exact h
  · by_cases hab : a<b
    · have hh := hd (a+1) (by omega) (by omega)
      have ee := he (a+1)
      omega
    · have hh := hc (b+1) (by omega) (by omega)
      have ee := he (b+1)
      omega

/-- Coefficient after the common shifted sum of all rooted gadgets is
    canceled. Q is the original-host contribution, I the internal profile,
    and G the root's layer profile. -/
def delta (Q I G : Nat -> Int) (a k : Nat) : Int :=
  Q k + I k - (if a+1<=k then G (k-(a+1)) else 0)

theorem top_delta (Q I G : Nat -> Int) (a L : Nat) (hL : 2<=L)
    (hQ : forall k, a+2<k -> Q k=0)
    (hI : forall k, a+L<k -> I k=0) :
    delta Q I G a (a+1+L) = -G L := by
  unfold delta
  rw [hQ _ (by omega), hI _ (by omega)]
  simp [show a+1<=a+1+L by omega, show a+1+L-(a+1)=L by omega]

theorem higher_zero (Q I G : Nat -> Int) (a L k : Nat) (hL : 2<=L)
    (hk : a+1+L<k)
    (hQ : forall u, a+2<u -> Q u=0)
    (hI : forall u, a+L<u -> I u=0)
    (hG : forall u, L<u -> G u=0) : delta Q I G a k=0 := by
  unfold delta
  rw [hQ _ (by omega), hI _ (by omega)]
  simp [show a+1<=k by omega, hG (k-(a+1)) (by omega)]

/-- Different heights give different profiles at equal depth, regardless of
    the shape of either rooted tree. -/
theorem height_distinguishes (Q I G Q' I' G' : Nat -> Int) (a L L' : Nat)
    (hL : 2<=L) (hL' : 2<=L') (hlt : L'<L) (hGtop : Not (G L=0))
    (hQ : forall k, a+2<k -> Q k=0) (hQ' : forall k, a+2<k -> Q' k=0)
    (hI : forall k, a+L<k -> I k=0) (hI' : forall k, a+L'<k -> I' k=0)
    (hG' : forall k, L'<k -> G' k=0) :
    Not (delta Q I G a (a+1+L) = delta Q' I' G' a (a+1+L)) := by
  rw [top_delta Q I G a L hL hQ hI, higher_zero Q' I' G' a L' (a+1+L) hL' (by omega) hQ' hI' hG']
  omega

/-- At the same height, unequal numbers of deepest vertices give unequal
    equal-depth profiles. -/
theorem multiplicity_distinguishes (Q I G Q' I' G' : Nat -> Int) (a L : Nat)
    (hL : 2<=L) (hne : Not (G L=G' L))
    (hQ : forall k, a+2<k -> Q k=0) (hQ' : forall k, a+2<k -> Q' k=0)
    (hI : forall k, a+L<k -> I k=0) (hI' : forall k, a+L<k -> I' k=0) :
    Not (delta Q I G a (a+1+L) = delta Q' I' G' a (a+1+L)) := by
  rw [top_delta Q I G a L hL hQ hI, top_delta Q' I' G' a L hL hQ' hI']
  omega

#print axioms signed_pow_bound
#print axioms signed_pow_zero
#print axioms weighted_blocks_decode
#print axioms depth_unique
#print axioms top_delta
#print axioms height_distinguishes
#print axioms multiplicity_distinguishes

end WeightedBranches24
