import Std
open Lean.Grind
namespace RelativeExchange48

/-- Coefficientwise elimination of a square-zero external coordinate. -/
theorem external_elim {R : Type u} [CommRing R] (a c f0 f1 F : R)
    (h0 : F = a*f0) (h1 : c*f0+a*f1=0) :
    c*F = -(a*a)*f1 := by grind

/-- In characteristic three a cubically nilpotent divisor with a nonzero
    outside coefficient forces its inside part to annihilate the product. -/
theorem external_inside_ann {K : Type u} [Field K] (a c f0 f1 F : K)
    (hc : c ≠ 0) (h0 : F = a*f0) (h1 : c*f0+a*f1=0)
    (cube : a*a*a=0) : a*F=0 := by
  have h := external_elim a c f0 f1 F h0 h1
  have hh : c*(a*F)=0 := by grind
  rcases Field.of_mul_eq_zero hh with h' | h'
  · exact False.elim (hc h')
  · exact h'

/-- Abstract ring version, keeping the scalar inverse in the coefficient ring. -/
theorem inside_ann_of_square {R : Type u} [CommRing R] (a F q : R)
    (h : F=a*a*q) (cube : a*a*a=0) : a*F=0 := by grind

theorem outside_square_kills {R : Type u} [CommRing R] (a b F q : R)
    (h : F=(a+b)*q) (cube : (a+b)*(a+b)*(a+b)=0)
    (ha : a*F=0) : b*b*F=0 := by grind

theorem squarefree_singleton {K : Type u} [Field K] {I : Type v}
    (a : I → K) (h2 : (2:K) ≠ 0)
    (hs : ∀ i j, i ≠ j → 2*a i*a j=0) :
    ∀ i j, a i ≠ 0 → a j ≠ 0 → i=j := by
  intro i j hi hj
  by_cases e : i=j
  · exact e
  · have h := hs i j e
    rcases Field.of_mul_eq_zero h with h | h
    · rcases Field.of_mul_eq_zero h with h | h
      · exact False.elim (h2 h)
      · exact False.elim (hi h)
    · exact False.elim (hj h)

inductive V (R : Type u) : Nat → Type u where
  | nil : V R 0
  | cons {n : Nat} : R → V R n → V R (n+1)

abbrev Mask (n : Nat) := V Bool n

def top : (n : Nat) → Mask n
  | 0 => .nil
  | n+1 => .cons true (top n)

def empty : {n : Nat} → Mask n → Bool
  | _, .nil => true
  | _, .cons b m => (!b) && empty m

/-- Multiplication by the indexed private factors (a_i + c_i*z_i),
    with z_i square-zero, and coefficients in an arbitrary commutative ring. -/
def privateMul {R : Type u} [CommRing R] : {n : Nat} →
    V R n → V R n → (Mask n → R) → Mask n → R
  | _, .nil, .nil, f, .nil => f .nil
  | _, .cons a as, .cons _c cs, f, .cons false m =>
      a*privateMul as cs (fun t => f (.cons false t)) m
  | _, .cons a as, .cons c cs, f, .cons true m =>
      a*privateMul as cs (fun t => f (.cons true t)) m +
      c*privateMul as cs (fun t => f (.cons false t)) m

def prodC {R : Type u} [CommRing R] : {n : Nat} → V R n → R
  | _, .nil => 1
  | _, .cons c cs => c*prodC cs

def prodNegSq {R : Type u} [CommRing R] : {n : Nat} → V R n → R
  | _, .nil => 1
  | _, .cons a as => (-(a*a))*prodNegSq as

theorem privateMul_scale {R : Type u} [CommRing R] (as cs : V R n)
    (f : Mask n → R) (q : R) (m : Mask n) :
    privateMul as cs (fun t => q*f t) m = q*privateMul as cs f m := by
  induction as with
  | nil => cases cs; cases m; rfl
  | cons a as ih =>
    cases cs with
    | cons c cs =>
      cases m with
      | cons b m =>
        cases b with
        | false =>
          simp only [privateMul, ih]
          exact CommSemiring.mul_left_comm _ _ _
        | true =>
          simp only [privateMul, ih]
          rw [CommSemiring.mul_left_comm a q, CommSemiring.mul_left_comm c q, ← Semiring.left_distrib]

/-- If the entire private product loses all its external coordinates, the
    exact top coefficient forces the product of the inside squares. No
    divisions, no characteristic assumption. -/
theorem private_elimination {R : Type u} [CommRing R] (as cs : V R n)
    (f : Mask n → R) (F : R)
    (h : ∀ m, privateMul as cs f m = if empty m then F else 0) :
    prodC cs * F = prodNegSq as * f (top n) := by
  induction as generalizing F with
  | nil =>
    cases cs
    have hh := h .nil
    simp only [privateMul, empty, top, prodC, prodNegSq, Semiring.one_mul] at *
    exact hh.symm
  | @cons n a as ih =>
    cases cs with
    | cons c cs =>
      let f' : Mask n → R := fun m => (-(a*a))*f (.cons true m)
      have hh : ∀ m, privateMul as cs f' m = if empty m then c*F else 0 := by
        intro m
        have h0 := h (.cons false m)
        have h1 := h (.cons true m)
        simp only [privateMul, empty, Bool.not_false, Bool.true_and, Bool.not_true, Bool.false_and, Bool.false_eq_true, ite_false] at h0 h1
        dsimp [f']
        rw [privateMul_scale]
        cases e : empty m <;> simp [e] at h0 h1 ⊢ <;> grind
      have he := ih cs f' (c*F) hh
      simp only [prodC,prodNegSq,top]
      grind

/-- Four coefficients of a pair algebra, with x^2=y^2=0. -/
structure PairCoeff (R : Type u) where
  c0 : R
  cx : R
  cy : R
  cxy : R

def proj {R : Type u} [CommRing R] (f : PairCoeff R) : R := f.cx+f.cy

def mulMinus {R : Type u} [CommRing R] (f : PairCoeff R) : PairCoeff R :=
  ⟨0, f.c0, -f.c0, f.cy-f.cx⟩

def pairPlus {R : Type u} [CommRing R] (g : R) : PairCoeff R := ⟨0,g,g,0⟩

def scale {R : Type u} [CommRing R] (a : R) (f : PairCoeff R) : PairCoeff R :=
  ⟨a*f.c0,a*f.cx,a*f.cy,a*f.cxy⟩

theorem pair_projection_kills_minus {R : Type u} [CommRing R] (f : PairCoeff R) :
    proj (mulMinus f)=0 := by simp [proj,mulMinus]; grind

theorem pair_projection_scale {R : Type u} [CommRing R] (a : R) (f : PairCoeff R) :
    proj (scale a f)=a*proj f := by simp [proj,scale]; grind

theorem pair_projection_plus {R : Type u} [CommRing R] (g : R) :
    proj (pairPlus g)=2*g := by simp [proj,pairPlus]; grind

/-- A dual witness pairing two exceptional cyclic three-strings. -/
theorem pair_cyclic_ann {R : Type u} [CommRing R] (a b : R)
    (ha : a*a*a=0) (hb : b*b*b=0) :
    (a+b)*(a*a-a*b+b*b)=0 := by grind

theorem pair_cyclic_top {R : Type u} [CommRing R] (a b : R)
    (ha : a*a*a=0) (hb : b*b*b=0) :
    a*b*(a*a-a*b+b*b)= -(a*a*b*b) := by grind

def degreeNonpair : List Nat → Nat
  | [] => 0
  | b::bs => (b-1)+degreeNonpair bs

def slackNonpair : List Nat → Nat
  | [] => 0
  | b::bs => (b-2)+slackNonpair bs

theorem slack_bound (bs : List Nat) (h : ∀ b, b ∈ bs → 3 ≤ b) (axes : Nat) :
    axes+degreeNonpair bs ≤ 2*(axes+slackNonpair bs) := by
  induction bs with
  | nil => simp [degreeNonpair,slackNonpair]; omega
  | cons b bs ih =>
    have hb := h b (by simp)
    have ht : ∀ z, z ∈ bs → 3 ≤ z := by intro z hz; exact h z (by simp [hz])
    have hs := ih ht
    simp only [degreeNonpair,slackNonpair]
    omega

theorem outside_budget (s0 slack d : Nat) (h : s0 ≤ 2*slack) (hd : 2*d ≤ s0) : d ≤ slack := by omega

theorem char3_two_common_rank (k r : Nat) (h : r ≤ k+2) (m : 2*k+3 ≤ 2*r) : r=k+2 := by omega

theorem sufficient_outside_count (s i d : Nat) (h : 2*s+i ≤ 2*s+d) : i ≤ d := by omega

#print axioms external_elim
#print axioms inside_ann_of_square
#print axioms outside_square_kills
#print axioms squarefree_singleton
#print axioms private_elimination
#print axioms pair_projection_kills_minus
#print axioms pair_projection_scale
#print axioms pair_projection_plus
#print axioms pair_cyclic_ann
#print axioms pair_cyclic_top
#print axioms slack_bound
#print axioms outside_budget
#print axioms char3_two_common_rank
#print axioms sufficient_outside_count
end RelativeExchange48
