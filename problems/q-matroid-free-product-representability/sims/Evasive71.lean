import Std

namespace Evasive71

/-- The prior free-product rank formula with the actual factor ranks. -/
def productRank (k a p b : Nat) : Nat := min (k + b) (a + p)

/-- A deficient full basis exists in a hyperplane preimage exactly when the
    two rank-formula bounds both reach full rank. -/
theorem fullRankIff {k1 k2 a p b : Nat} (hb : b <= k2) :
    productRank k1 a p b = k1 + k2 ↔ b = k2 ∧ k1 + k2 <= a + p := by
  unfold productRank
  omega

/-- For uniform factors every top intersection of a nonexceptional
    hyperplane has dimension < k1; the source rank formula then says that
    full rank is equivalent to excessive rational weight. -/
theorem nonexceptionalIff {k1 k2 d p : Nat} (hd : d < k1) :
    productRank k1 d p (min k2 p) = k1 + k2 ↔ k1 + k2 <= d + p := by
  unfold productRank
  omega

/-- Even for an arbitrary (possibly nonuniform) bottom factor, a large
    rational slice avoiding T contradicts representability: it has
    maximal top contribution k1, whereas a hyperplane avoiding T has
    top contribution at most k1-1.  Here b is the actual bottom rank. -/
theorem excessiveSliceRank {k1 k2 d p b : Nat}
    (hd : d + p >= k1 + k2) (hb : b <= k2) :
    productRank k1 d p b = k1 + b := by
  unfold productRank
  omega

/-- Conversely, if a hyperplane's row is nonzero on the top factor, then
    an excessive free rank cannot hide in a slice of weight below k. -/
theorem lowWeightNoFullRank {k1 k2 d p a b : Nat}
    (ha : a <= d) (hw : d+p < k1+k2) :
    productRank k1 a p b < k1+k2 := by
  unfold productRank
  omega

/-- An exceptional hyperplane has deficient bottom rank and cannot
    contain a full free-product basis, even for a nonuniform bottom. -/
theorem exceptionalNoFullRank {k1 k2 a p b : Nat} (hb : b < k2) :
    productRank k1 a p b < k1+k2 := by
  unfold productRank
  omega

/-- The canonical full-basis test with prescribed uniform top.  This is
    the exact source predicate, not an unrestricted Grassmannian test. -/
theorem fullBasisActualQuotient {k1 k2 j p b : Nat}
    (_hj : j <= k1) (hs : j+p = k1+k2) (hb : b <= k2) :
    productRank k1 j p b = k1+k2 ↔ b = k2 := by
  rw [fullRankIff hb]
  omega

/-- If the quotient is uniform then every source full basis has full rank. -/
theorem fullBasisUniformQuotient {k1 k2 j p : Nat}
    (hj : j <= k1) (hs : j+p = k1+k2) :
    productRank k1 j p (min k2 p) = k1+k2 := by
  unfold productRank
  omega

/-- An exceptional hyperplane avoiding every abstract full basis, a
    nonexceptional slice's exact free rank, and the source weight rule.
    This abstract certificate separates the analytic linear-algebra
    bridge from the independently kernel-checked scalar equivalence. -/
theorem allHyperplaneCriterion {H : Type} (exceptional : H → Prop)
    (k1 k2 : Nat) (d p b : H → Nat)
    (hupper : ∀ h, ¬ exceptional h → d h < k1)
    (hlower : ∀ h, exceptional h → b h < k2)
    (hu : ∀ h, b h = min k2 (p h)) :
    (∀ h, ¬ exceptional h → d h + p h < k1+k2) ↔
    (∀ h, productRank k1 (d h) (p h) (b h) < k1+k2) := by
  constructor
  · intro he h
    by_cases ht : exceptional h
    · exact exceptionalNoFullRank (hlower h ht)
    · exact lowWeightNoFullRank (Nat.le_refl _) (he h ht)
  · intro hr h ht
    have hb := hr h
    rw [hu h] at hb
    have hd := hupper h ht
    unfold productRank at hb
    omega

/-! Independent finite field implementation. Each natural integer encodes the
    coefficients of a polynomial in alpha, least significant bit first.
    Reduce by alpha^4+alpha+1 (binary 10011). -/
abbrev F := Fin 16

def add (a b : F) : F := ⟨(a.val ^^^ b.val) % 16, Nat.mod_lt _ (by decide)⟩

def polyStep (x : Nat) : Nat :=
  if x < 8 then 2*x else (2*x) ^^^ 19

def mulNat (a b : Nat) : Nat :=
  (if b % 2 = 1 then a else 0) ^^^
  (if (b / 2) % 2 = 1 then polyStep a else 0) ^^^
  (if (b / 4) % 2 = 1 then polyStep (polyStep a) else 0) ^^^
  (if (b / 8) % 2 = 1 then polyStep (polyStep (polyStep a)) else 0)

def mul (a b : F) : F := ⟨mulNat a.val b.val % 16, Nat.mod_lt _ (by decide)⟩

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem fieldLaws :
    (∀ a b : F, add a b = add b a) ∧
    (∀ a b c : F, add (add a b) c = add a (add b c)) ∧
    (∀ a : F, add a 0 = a ∧ add a a = 0) ∧
    (∀ a b : F, mul a b = mul b a) ∧
    (∀ a b c : F, mul (mul a b) c = mul a (mul b c)) ∧
    (∀ a b c : F, mul a (add b c) = add (mul a b) (mul a c)) ∧
    (∀ a : F, mul a 1 = a ∧ mul a 0 = 0) ∧
    (∀ a : F, a ≠ 0 → ∃ b : F, mul a b = 1) := by decide

abbrev V := F × F × F
abbrev Mask := Fin 32

def bit (v : Mask) (i : Nat) : Bool := v.val.testBit i

def img (v : Mask) : V :=
  (add (if bit v 0 then 1 else 0)
    (add (if bit v 1 then 2 else 0) (if bit v 3 then 8 else 0)),
   add (if bit v 2 then 1 else 0) (if bit v 3 then 2 else 0),
   if bit v 4 then 1 else 0)

def dot (b c : F) (v : V) : F := add v.1 (add (mul b v.2.1) (mul c v.2.2))

def weight (b c : F) : Nat :=
  ((List.finRange 32).filter (fun v => dot b c (img v) = 0)).length

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem literalInjective : ∀ a b : Mask, img a = img b → a = b := by decide

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem literalEvasive : ∀ b c : F, weight b c <= 4 := by decide

theorem topExact : ∀ a : Mask, ((img a).2.1 = 0 ∧ (img a).2.2 = 0) ↔ a.val < 4 := by decide

/-- The three rational generators e1,e3,e4 satisfy the source top bound,
    have seven nonzero binary sums, and all their images lie in z=0. -/
def maskXor (a b : Mask) : Mask := ⟨(a.val ^^^ b.val) % 32, Nat.mod_lt _ (by decide)⟩

def span3 (a b c : Mask) : List Mask :=
  [0,a,b,c,maskXor a b,maskXor a c,maskXor b c,maskXor (maskXor a b) c]

def topCount (a b c : Mask) : Nat := ((span3 a b c).filter (fun v => v.val < 4)).length

def distinct3 (a b c : Mask) : Bool := (span3 a b c).eraseDups.length == 8

def det (u v w : V) : F :=
  add (mul u.1 (add (mul v.2.1 w.2.2) (mul v.2.2 w.2.1)))
    (add (mul u.2.1 (add (mul v.1 w.2.2) (mul v.2.2 w.1)))
         (mul u.2.2 (add (mul v.1 w.2.1) (mul v.2.1 w.1))))

theorem literalMissingBasis :
    distinct3 1 4 8 = true ∧ topCount 1 4 8 = 2 ∧
    det (img 1) (img 4) (img 8) = 0 := by decide

/-- RREF matrices for three-dimensional subspaces of F_2^5. A row is
    zero before its pivot, has 1 at its pivot, and zero at other pivots. -/
def rows (i j k pivot : Nat) : List Mask :=
  (List.finRange 32).filter (fun v =>
    v.val % (2^pivot) = 0 ∧ bit v pivot = true ∧
    (i = pivot ∨ bit v i = false) ∧
    (j = pivot ∨ bit v j = false) ∧
    (k = pivot ∨ bit v k = false))

def triples : List (Mask × Mask × Mask) :=
  (List.range 5).flatMap (fun i => (List.range 5).flatMap (fun j =>
    (List.range 5).flatMap (fun k =>
      if i < j ∧ j < k then
        (rows i j k i).flatMap (fun a => (rows i j k j).flatMap (fun b =>
          (rows i j k k).map (fun c => (a,b,c))))
      else [])))

def abstractBasis (t : Mask × Mask × Mask) : Bool := topCount t.1 t.2.1 t.2.2 <= 2

def actualBasis (t : Mask × Mask × Mask) : Bool := det (img t.1) (img t.2.1) (img t.2.2) ≠ 0

def subspaceKey (t : Mask × Mask × Mask) : Nat :=
  (span3 t.1 t.2.1 t.2.2).foldl (fun s v => s ||| (2^v.val)) 0

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
theorem exactBasisCounts :
    triples.length = 155 ∧
    (triples.map subspaceKey).eraseDups.length = 155 ∧
    (triples.filter abstractBasis).length = 148 ∧
    (triples.filter actualBasis).length = 136 ∧
    (triples.filter (fun t => abstractBasis t && !actualBasis t)).length = 12 ∧
    (triples.filter (fun t => actualBasis t && !abstractBasis t)).length = 0 := by decide

#print axioms fullRankIff
#print axioms nonexceptionalIff
#print axioms excessiveSliceRank
#print axioms allHyperplaneCriterion
#print axioms fullBasisActualQuotient
#print axioms fieldLaws
#print axioms literalInjective
#print axioms literalEvasive
#print axioms topExact
#print axioms literalMissingBasis
#print axioms exactBasisCounts

end Evasive71
