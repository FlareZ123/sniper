import Std

namespace NaplesCore6

abbrev Pair := Int × Int

def addP (a b : Pair) : Pair := (a.1+b.1, a.2+b.2)
def negP (a : Pair) : Pair := (-a.1, -a.2)
def mulP (x : Int) (a : Pair) : Pair := (x*a.1, x*a.2+a.1)

def sumP : List Pair → Pair
  | [] => (0,0)
  | a::as => addP a (sumP as)

def diagP : List Int → Pair
  | [] => (1,0)
  | x::xs => mulP x (diagP xs)

def omitProducts : List Int → List Int
  | [] => []
  | x::xs => xs.prod :: (omitProducts xs).map (fun y => x*y)

private theorem sum_mul_map (x : Int) (xs : List Int) :
    ((xs.map (fun y => x*y)).sum) = x*xs.sum := by
  induction xs with
  | nil => simp
  | cons y ys ih => simp [ih, Int.mul_add]

theorem diagP_product (xs : List Int) : (diagP xs).1 = xs.prod := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [diagP, mulP, ih]

theorem diagP_omissions (xs : List Int) : (diagP xs).2 = (omitProducts xs).sum := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp [diagP, mulP, omitProducts, ih, diagP_product, sum_mul_map, Int.add_comm]

theorem diagP_forest_formula (xs : List Int) :
    (diagP xs).1 - (diagP xs).2 = xs.prod - (omitProducts xs).sum := by
  rw [diagP_product, diagP_omissions]

private theorem sumP_append (as bs : List Pair) :
    sumP (as++bs) = addP (sumP as) (sumP bs) := by
  induction as with
  | nil => simp [sumP, addP]
  | cons a as ih =>
    simp [sumP, addP, ih, Int.add_assoc]

private theorem sumP_neg (as : List Pair) :
    sumP (as.map negP) = negP (sumP as) := by
  induction as with
  | nil => rfl
  | cons a as ih => simp [sumP, addP, negP, ih, Int.neg_add]

private theorem sumP_mul (x : Int) (as : List Pair) :
    sumP (as.map (mulP x)) = mulP x (sumP as) := by
  induction as with
  | nil => simp [sumP, mulP]
  | cons a as ih =>
    simp [sumP, addP, mulP, ih, Int.mul_add]
    omega

private theorem mulP_neg (x : Int) (a : Pair) :
    mulP x (negP a) = negP (mulP x a) := by
  simp [mulP, negP, Int.mul_neg, Int.neg_add]

-- A true event is a marked root; false is an ordinary vertex.  Events are
-- scanned in decreasing label order.  Explicit terms are signed choices
-- of marked roots prohibited from accepting any lower adjacent child.
def terms (N : Int) (h : Nat) : List Bool → List Pair
  | [] => [(1,0)]
  | true::es => terms N h es ++ (terms N (h+1) es).map negP
  | false::es => (terms N h es).map (mulP (N-Int.ofNat h))

-- Dynamic evaluation without materializing the inclusion-exclusion cube.
def eval (N : Int) (h : Nat) : List Bool → Pair
  | [] => (1,0)
  | true::es => addP (eval N h es) (negP (eval N (h+1) es))
  | false::es => mulP (N-Int.ofNat h) (eval N h es)

theorem binary_IE_eval (N : Int) (es : List Bool) (h : Nat) :
    sumP (terms N h es) = eval N h es := by
  induction es generalizing h with
  | nil => rfl
  | cons e es ih =>
    cases e with
    | false => simp [terms, eval, sumP_mul, ih]
    | true => simp [terms, eval, sumP_append, sumP_neg, ih]

-- Explicit signed diagonal lists, for comparison with the determinant
-- formula and the signed-set expansion rather than only the pair recursion.
def signedDiags (N : Int) (h : Nat) : List Bool → List (Bool × List Int)
  | [] => [(false,[])]
  | true::es => signedDiags N h es ++ (signedDiags N (h+1) es).map (fun a => (!a.1,a.2))
  | false::es => (signedDiags N h es).map (fun a => (a.1,(N-Int.ofNat h)::a.2))

def termPair (a : Bool × List Int) : Pair := if a.1 then negP (diagP a.2) else diagP a.2

private theorem termPair_flip (a : Bool × List Int) :
    termPair (!a.1,a.2) = negP (termPair a) := by
  rcases a with ⟨b,xs⟩
  cases b <;> simp [termPair, negP]

private theorem termPair_cons (x : Int) (a : Bool × List Int) :
    termPair (a.1,x::a.2) = mulP x (termPair a) := by
  rcases a with ⟨b,xs⟩
  cases b <;> simp [termPair, diagP, mulP_neg]

theorem binary_IE_explicit (N : Int) (es : List Bool) (h : Nat) :
    (signedDiags N h es).map termPair = terms N h es := by
  induction es generalizing h with
  | nil => rfl
  | cons e es ih =>
    cases e with
    | false =>
      simp only [signedDiags, terms, List.map_map, ← ih]
      apply List.map_congr_left
      intro a _
      exact termPair_cons _ a
    | true =>
      simp only [signedDiags, terms, List.map_append, List.map_map, ← ih]
      congr 1
      apply List.map_congr_left
      intro a _
      exact termPair_flip a

theorem binary_IE_determinant (N : Int) (es : List Bool) (h : Nat) :
    sumP ((signedDiags N h es).map termPair) = eval N h es := by
  rw [binary_IE_explicit, binary_IE_eval]

-- A binary strategy may permit, but not force, an additional marked root.
inductive Event where
  | ordinary | forced | optional
  deriving DecidableEq, Repr

def triTerms (N : Int) (h : Nat) : List Event → List Pair
  | [] => [(1,0)]
  | .ordinary::es => (triTerms N h es).map (mulP (N-Int.ofNat h))
  | .forced::es => triTerms N h es ++ (triTerms N (h+1) es).map negP
  | .optional::es => (triTerms N h es).map (mulP (N-Int.ofNat h)) ++
      (triTerms N h es ++ (triTerms N (h+1) es).map negP)

def triEval (N : Int) (h : Nat) : List Event → Pair
  | [] => (1,0)
  | .ordinary::es => mulP (N-Int.ofNat h) (triEval N h es)
  | .forced::es => addP (triEval N h es) (negP (triEval N (h+1) es))
  | .optional::es => addP (mulP (N-Int.ofNat h) (triEval N h es))
      (addP (triEval N h es) (negP (triEval N (h+1) es)))

theorem binary_optional_IE (N : Int) (es : List Event) (h : Nat) :
    sumP (triTerms N h es) = triEval N h es := by
  induction es generalizing h with
  | nil => rfl
  | cons e es ih =>
    cases e <;> simp [triTerms, triEval, sumP_mul, sumP_append, sumP_neg, ih]

#print axioms diagP_product
#print axioms diagP_omissions
#print axioms diagP_forest_formula
#print axioms binary_IE_eval
#print axioms binary_IE_explicit
#print axioms binary_IE_determinant
#print axioms binary_optional_IE

end NaplesCore6
