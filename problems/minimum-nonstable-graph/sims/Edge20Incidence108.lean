import Std

set_option warningAsError true

namespace Edge20Incidence108

-- Use exactly the natural bit-mask operation employed by the census.
def covered (s u : Nat) : Bool := decide (s &&& u = s)

theorem covered_iff (s u : Nat) : covered s u = true ↔
    ∀ i, s.testBit i = true → u.testBit i = true := by
  simp only [covered, decide_eq_true_eq]
  constructor
  · intro h i hi
    have hb := congrArg (fun x : Nat => x.testBit i) h
    rw [Nat.testBit_and, hi] at hb
    simpa using hb
  · intro h
    apply Nat.eq_of_testBit_eq
    intro i
    rw [Nat.testBit_and]
    cases hs : s.testBit i with
    | false => rfl
    | true => rw [h i hs]; rfl

theorem covered_union (s e u : Nat) : covered (s ||| e) u = (covered s u && covered e u) := by
  apply Bool.eq_iff_iff.mpr
  rw [Bool.and_eq_true, covered_iff, covered_iff, covered_iff]
  constructor
  · intro h
    exact ⟨fun i hi => h i (by simp [Nat.testBit_or, hi]),
      fun i hi => h i (by simp [Nat.testBit_or, hi])⟩
  · intro ⟨hs, he⟩ i hi
    rw [Nat.testBit_or, Bool.or_eq_true] at hi
    exact hi.elim (hs i) (he i)

theorem covered_zero (u : Nat) : covered 0 u = true := by simp [covered]

-- All binary choices of a forbidden-edge subset, without deduplication.
-- The implementation combines equal union masks; this operation is linear.
def ie (edges : List Nat) (s u : Nat) : Int :=
  match edges with
  | [] => if covered s u then 1 else 0
  | e :: es => ie es s u - ie es (s ||| e) u

def allowed (edges : List Nat) (u : Nat) : Bool := !(edges.any (fun e => covered e u))

theorem ie_indicator (edges : List Nat) (s u : Nat) :
    ie edges s u = if covered s u && allowed edges u then 1 else 0 := by
  induction edges generalizing s with
  | nil => simp [ie, allowed]
  | cons e es ih =>
    simp only [ie, ih, covered_union, allowed, List.any_cons]
    have hbool (a b c : Bool) :
        (if a && !c then (1 : Int) else 0) - (if a && b && !c then 1 else 0) =
          (if a && !(b || c) then 1 else 0) := by
      cases a <;> cases b <;> cases c <;> decide
    exact hbool (covered s u) (covered e u) (es.any (fun e => covered e u))

-- A finite list of all U and the contribution to ONE coefficient of I_G.
def weighted (us : List (Nat × Int)) (f : Nat → Int) : Int :=
  match us with
  | [] => 0
  | (u,w) :: rest => w*f u + weighted rest f

theorem weighted_sub (us : List (Nat × Int)) (f g : Nat → Int) :
    weighted us (fun u => f u - g u) = weighted us f - weighted us g := by
  induction us with
  | nil => rfl
  | cons z zs ih =>
    rcases z with ⟨u,w⟩
    simp only [weighted, Int.mul_sub, ih]
    omega

theorem weighted_congr (us : List (Nat × Int)) (f g : Nat → Int)
    (h : ∀ u, f u = g u) : weighted us f = weighted us g := by
  induction us with
  | nil => rfl
  | cons z zs ih =>
    rcases z with ⟨u,w⟩
    simp only [weighted, h, ih]

-- Q[S] is the superset sum of all initial coefficient weights.
def Q (us : List (Nat × Int)) (s : Nat) : Int :=
  weighted us (fun u => if covered s u then 1 else 0)

-- Evaluate the signed inclusion-exclusion recurrence with a supplied Q.
def eliminate (edges : List Nat) (s : Nat) (q : Nat → Int) : Int :=
  match edges with
  | [] => q s
  | e :: es => eliminate es s q - eliminate es (s ||| e) q

theorem eliminate_linear (edges : List Nat) (us : List (Nat × Int)) (s : Nat) :
    eliminate edges s (Q us) = weighted us (fun u => ie edges s u) := by
  induction edges generalizing s with
  | nil => rfl
  | cons e es ih =>
    simp only [eliminate, ih, ie, weighted_sub]

-- For any coefficient weight on U, the forbidden-edge elimination is exact.
-- At s=0 this is precisely the matrix census's final coefficient calculation.
theorem incidence_exclusion (edges : List Nat) (us : List (Nat × Int)) :
    eliminate edges 0 (Q us) = weighted us (fun u => if allowed edges u then 1 else 0) := by
  rw [eliminate_linear]
  apply weighted_congr
  intro u
  rw [ie_indicator, covered_zero]
  rfl

-- List of (union mask, integer signed multiplicity); a literal uncompressed
-- version of w'[s|edge] -= old[s].  The sum may be grouped by equal masks.
def updateTerms (e : Nat) (terms : List (Nat × Int)) : List (Nat × Int) :=
  terms ++ terms.map (fun p => (p.1 ||| e, -p.2))

def evalTerms (terms : List (Nat × Int)) (q : Nat → Int) : Int := weighted terms q

theorem weighted_append (xs ys : List (Nat × Int)) (f : Nat → Int) :
    weighted (xs ++ ys) f = weighted xs f + weighted ys f := by
  induction xs with
  | nil => simp [weighted]
  | cons z zs ih =>
    rcases z with ⟨u,w⟩
    simp only [List.cons_append, weighted, ih]
    omega

theorem update_evaluation (e : Nat) (terms : List (Nat × Int)) (q : Nat → Int) :
    evalTerms (updateTerms e terms) q = evalTerms terms q - evalTerms terms (fun s => q (s ||| e)) := by
  simp only [updateTerms, evalTerms, weighted_append]
  induction terms with
  | nil => rfl
  | cons z zs ih =>
    rcases z with ⟨u,w⟩
    simp only [List.map_cons, weighted, Int.neg_mul] at *
    omega

-- A direct list fold accumulating signed forbidden-edge subsets.
def termsFrom (edges : List Nat) (s : Nat) : List (Nat × Int) :=
  match edges with
  | [] => [(s,1)]
  | e :: es => termsFrom es s ++ (termsFrom es (s ||| e)).map (fun p => (p.1, -p.2))

theorem weighted_negate (terms : List (Nat × Int)) (q : Nat → Int) :
    weighted (terms.map (fun p => (p.1, -p.2))) q = -weighted terms q := by
  induction terms with
  | nil => rfl
  | cons z zs ih =>
    rcases z with ⟨u,w⟩
    simp only [List.map_cons, weighted, Int.neg_mul, ih]
    omega

theorem terms_evaluation (edges : List Nat) (s : Nat) (q : Nat → Int) :
    evalTerms (termsFrom edges s) q = eliminate edges s q := by
  induction edges generalizing s with
  | nil => simp [termsFrom, eliminate, evalTerms, weighted]
  | cons e es ih =>
    simp only [termsFrom, evalTerms, weighted_append, weighted_negate, eliminate]
    change evalTerms (termsFrom es s) q + -evalTerms (termsFrom es (s ||| e)) q = _
    rw [ih, ih]
    omega

#print axioms covered_iff
#print axioms covered_union
#print axioms ie_indicator
#print axioms incidence_exclusion
#print axioms update_evaluation
#print axioms terms_evaluation

end Edge20Incidence108
