import Std

set_option warningAsError true
set_option maxHeartbeats 1500000
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
open Lean.Grind Std
namespace Sheffer77

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
attribute [local instance] Semiring.natCast
abbrev Poly (R : Type) := Nat → R

def tail (p : Poly R) : Poly R := fun k => p (k+1)
def plus (p q : Poly R) : Poly R := fun k => p k+q k
def scale (a : R) (p : Poly R) : Poly R := fun k => a*p k
def constant (a : R) : Poly R
  | 0 => a
  | _+1 => 0

-- Evaluation of the inverse Bell transform in the falling-factorial basis.
-- This is well-defined for any coefficient sequence because the evaluation
-- at k uses only coefficients of degree at most k.
def nev : Nat → Poly R → R
  | 0,p => p 0
  | k+1,p => p 0+((k:R)+1)*nev k (tail p)

theorem nev_plus (k : Nat) (p q : Poly R) :
    nev k (plus p q) = nev k p+nev k q := by
  induction k generalizing p q with
  | zero => rfl
  | succ k ih =>
    simp only [nev,plus,show tail (plus p q) = plus (tail p) (tail q) by rfl,ih]
    grind

theorem nev_scale (k : Nat) (a : R) (p : Poly R) :
    nev k (scale a p) = a*nev k p := by
  induction k generalizing p with
  | zero => rfl
  | succ k ih =>
    simp only [nev,scale,show tail (scale a p)=scale a (tail p) by rfl,ih]
    grind

theorem nev_const (k : Nat) (a : R) : nev k (constant a) = a := by
  induction k generalizing a with
  | zero => rfl
  | succ k ih =>
    simp only [nev,constant,show tail (constant a)=constant (0:R) by funext j; cases j <;> rfl,ih]
    grind

theorem nev_inj (p q : Poly R) (h : ∀ k, nev k p = nev k q) : p=q := by
  funext j
  induction j generalizing p q with
  | zero => exact h 0
  | succ j ih =>
    have h0 := h 0
    change p 0=q 0 at h0
    have ht : ∀ k, nev k (tail p)=nev k (tail q) := by
      intro k
      have hh := h (k+1)
      simp only [nev] at hh
      have hk : 0 < (k:R)+1 := by grind
      grind
    exact ih (tail p) (tail q) ht

def yMul (p : Poly R) : Poly R
  | 0 => 0
  | k+1 => p k

def plusD (p : Poly R) : Poly R := fun k => p k+((k:R)+1)*p (k+1)

theorem nev_plusD (k : Nat) (p : Poly R) : nev k (plusD p)=nev (k+1) p := by
  induction k generalizing p with
  | zero => simp [nev,plusD,tail,Semiring.natCast_zero]
  | succ k ih =>
    have heq : tail (plusD p) = plus (plusD (tail p)) (tail (tail p)) := by
      funext j
      simp [plusD,plus,tail,Semiring.natCast_succ]
      grind
    simp only [nev,heq,nev_plus,ih]
    simp [plusD,tail,Semiring.natCast_succ,Semiring.natCast_zero]
    grind

def iterPlusD : Nat → Poly R → Poly R
  | 0,p => p
  | r+1,p => plusD (iterPlusD r p)

theorem nev_iterPlusD (r k : Nat) (p : Poly R) :
    nev k (iterPlusD r p) = nev (k+r) p := by
  induction r generalizing k with
  | zero => rfl
  | succ r ih =>
    rw [iterPlusD,nev_plusD,ih]
    congr 1 <;> omega

-- Literal reflected raising operator y(1+D)^(r+1)+c(1+D)^r.
def sheffer (r : Nat) (c : R) (p : Poly R) : Poly R :=
    plus (yMul (iterPlusD (r+1) p)) (scale c (iterPlusD r p))

theorem nev_sheffer (r k : Nat) (c : R) (p : Poly R) :
    nev k (sheffer r c p) = ((k:R)+c)*nev (k+r) p := by
  rw [sheffer,nev_plus,nev_scale,nev_iterPlusD]
  cases k with
  | zero => simp [nev,yMul,Semiring.natCast_zero]; grind
  | succ k =>
    simp only [nev,yMul,tail,Semiring.natCast_succ]
    have heq : tail (yMul (iterPlusD (r+1) p)) = iterPlusD (r+1) p := rfl
    rw [heq,nev_iterPlusD]
    have hh : k+(r+1) = k+1+r := by omega
    rw [hh]
    grind

-- Another, nonautonomous expression for the same basic polynomial sequence.
def bellStep (a : R) (p : Poly R) : Poly R
  | 0 => a*p 0
  | k+1 => p k+(a+((k:R)+1))*p (k+1)

theorem nev_bellStep (a : R) (p : Poly R) (k : Nat) :
    nev k (bellStep a p) = ((k:R)+a)*nev k p := by
  induction k generalizing a p with
  | zero => simp [nev,bellStep,Semiring.natCast_zero]; grind
  | succ k ih =>
    have ht : tail (bellStep a p)=plus (constant (p 0)) (bellStep (a+1) (tail p)) := by
      funext j
      cases j <;> simp [tail,bellStep,plus,constant,Semiring.natCast_zero,Semiring.natCast_succ] <;> grind
    simp only [nev,ht,nev_plus,nev_const,ih,bellStep,Semiring.natCast_succ]
    grind

def rising (r c x : R) : Nat → R
  | 0 => 1
  | n+1 => (x+c+(n:R)*r)*rising r c x n

theorem rising_shift (r c x : R) (n : Nat) :
    (x+c)*rising r c (x+r) n = rising r c x (n+1) := by
  induction n with
  | zero => simp [rising,Semiring.natCast_zero]; grind
  | succ n ih =>
    simp only [rising,Semiring.natCast_succ] at ih ⊢
    grind

def basic (r : Nat) (c : R) : Nat → Poly R
  | 0 => constant 1
  | n+1 => sheffer r c (basic r c n)

theorem basic_nev (r n k : Nat) (c : R) :
    nev k (basic r c n)=rising (r:R) c (k:R) n := by
  induction n generalizing k with
  | zero => simp [basic,nev_const,rising]
  | succ n ih =>
    rw [basic,nev_sheffer,ih,Semiring.natCast_add,rising_shift]

theorem basic_bell_step (r n : Nat) (c : R) :
    basic r c (n+1)=bellStep (c+(n:R)*(r:R)) (basic r c n) := by
  apply nev_inj
  intro k
  rw [basic_nev,nev_bellStep,basic_nev,rising]
  grind

-- Exact fixed finite combinations of successive inverse Bell transforms
-- factor at the earliest index into a fixed polynomial of k+c+rN.
def factorSum (r c x : R) (n : Nat) : List R → R
  | [] => 0
  | a::as => a*rising r c x n+factorSum r c x (n+1) as

theorem rising_append (r c x : R) (n m : Nat) :
    rising r c x (n+m)=rising r c x n*rising r (c+(n:R)*r) x m := by
  induction m with
  | zero => simp [rising]; grind
  | succ m ih =>
    simp only [Nat.add_succ,rising,ih,Semiring.natCast_add,Semiring.natCast_succ]
    grind

theorem factor_sum (r c x : R) (n : Nat) (as : List R) :
    factorSum r c x n as = rising r c x n*factorSum r (c+(n:R)*r) x 0 as := by
  have h : ∀ m : Nat, factorSum r c x (n+m) as = rising r c x n*factorSum r (c+(n:R)*r) x m as := by
    induction as with
    | nil => intro m; simp [factorSum]; grind
    | cons a as ih =>
      intro m
      simp only [factorSum,← Nat.add_succ n m,ih (m+1),rising_append]
      grind
  simpa using h 0

-- The quadratic Euler factor has a real-negative-root Jensen test whenever
-- the real offset A is large enough relative to the fixed imaginary part B.
theorem quadratic_factor (A B : R) (hA : 0<A) (hB : B^2 < A+1/4) :
    0 < A^2+B^2 ∧ 0 < 2*A+1 ∧
      0 < (2*A+1)^2-4*(A^2+B^2) := by
  have h1 := OrderedRing.mul_pos hA hA
  have h2 : 0≤B^2 := OrderedRing.sq_nonneg
  grind

-- Efficient finite coefficient-list evaluation, with exact coefficient bridge.
def listPoly (p : List R) : Poly R := fun k => p[k]?.getD 0

def addHead (a : R) : List R → List R
  | [] => [a]
  | b::bs => (a+b)::bs

theorem listPoly_addHead (a : R) (p : List R) :
    listPoly (addHead a p) = plus (constant a) (listPoly p) := by
  funext k
  cases p <;> cases k <;> simp [listPoly,addHead,plus,constant] <;> grind

def bellList (a : R) : List R → List R
  | [] => []
  | b::bs => (a*b)::addHead b (bellList (a+1) bs)

theorem listPoly_bellList (a : R) (p : List R) :
    listPoly (bellList a p)=bellStep a (listPoly p) := by
  induction p generalizing a with
  | nil => funext k; cases k <;> simp [listPoly,bellList,bellStep] <;> grind
  | cons b bs ih =>
    funext k
    cases k with
    | zero => rfl
    | succ k =>
      change listPoly (addHead b (bellList (a+1) bs)) k = bellStep a (listPoly (b::bs)) (k+1)
      rw [listPoly_addHead,ih]
      cases k <;> simp [plus,constant,bellStep,listPoly,Semiring.natCast_zero,Semiring.natCast_succ] <;> grind

def bellListSeq (r c : R) : Nat → List R
  | 0 => [1]
  | n+1 => bellList (c+(n:R)*r) (bellListSeq r c n)

theorem bellListSeq_basic (r n : Nat) (c : R) :
    listPoly (bellListSeq (r:R) c n)=basic r c n := by
  induction n with
  | zero => funext k; cases k <;> rfl
  | succ n ih => rw [bellListSeq,listPoly_bellList,ih,basic_bell_step]

def horner (x : R) : List R → R
  | [] => 0
  | a::as => a+x*horner x as

-- Exact healing example: the first two iterates are not sufficient but the
-- degree-11 polynomial has alternating values at 12 explicitly ordered nodes.
def healingNodes : List Rat := [-40,-34,-26,-20,-15,-10,-7,-4,-2,0,8/25,1/2]

def signs (xs : List Rat) : List Bool := xs.map (fun x => decide (0 < x))

theorem healing_values :
    signs (healingNodes.map (fun x => horner x (bellListSeq (2:Rat) (-12/5) 11))) =
      [false,true,false,true,false,true,false,true,false,true,false,true] := by decide +kernel

theorem healing_nonzero :
    (healingNodes.map (fun x => decide (horner x (bellListSeq (2:Rat) (-12/5) 11) ≠ 0))) =
      List.replicate 12 true := by decide +kernel

theorem healing_ordered : healingNodes.Pairwise (· < ·) := by decide +kernel

#print axioms nev_inj
#print axioms nev_plusD
#print axioms nev_sheffer
#print axioms basic_nev
#print axioms basic_bell_step
#print axioms rising_append
#print axioms factor_sum
#print axioms quadratic_factor
#print axioms bellListSeq_basic
#print axioms healing_values
#print axioms healing_nonzero
#print axioms healing_ordered
end Sheffer77
