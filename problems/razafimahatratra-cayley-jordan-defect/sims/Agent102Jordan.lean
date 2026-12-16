import Std

/-! A constructive integer Jordan-chain bridge for the full permutation module.
    No field-specific facts are postulated as axioms: they enter as explicit
    hypotheses in the general operator lemmas, proved analytically in the review.
    `Move` is a pair of point maps (in the application, inverse permutations).
    All coordinates, including the diagonal, are present. -/
namespace Cayley102

abbrev Kernel (P : Type) := P -> P -> Int
structure Move (P : Type) where
  left : P -> P
  right : P -> P

def act {P : Type} (moves : List (Move P)) (f : Kernel P) : Kernel P :=
  fun a b => (moves.map (fun m => f (m.left a) (m.right b))).sum

def delta {P : Type} [DecidableEq P] (a b : P) : Int := if a = b then 1 else 0

def S {P : Type} [DecidableEq P] (N : Int) (c : P) : Kernel P :=
  fun a b => N*N*delta a b*delta a c - N*delta a b - N*delta a c - N*delta b c + 2

def F {P : Type} [DecidableEq P] (N e : Int) (E : P -> P -> P -> Int) (c : P) : Kernel P :=
  fun a b => S N c a b - e*N*E a b c

-- The action really is the sum of the two-coordinate pullback matrices.
theorem act_add {P : Type} (moves : List (Move P)) (f g : Kernel P) (a b : P) :
    act moves (fun u v => f u v + g u v) a b = act moves f a b + act moves g a b := by
  induction moves with
  | nil => simp [act]
  | cons m ms ih => simp only [act, List.map_cons, List.sum_cons] at *; grind

theorem act_sub {P : Type} (moves : List (Move P)) (f g : Kernel P) (a b : P) :
    act moves (fun u v => f u v - g u v) a b = act moves f a b - act moves g a b := by
  induction moves with
  | nil => simp [act]
  | cons m ms ih => simp only [act, List.map_cons, List.sum_cons] at *; grind

theorem act_mul {P : Type} (moves : List (Move P)) (t : Int) (f : Kernel P) (a b : P) :
    act moves (fun u v => t * f u v) a b = t * act moves f a b := by
  induction moves with
  | nil => simp [act]
  | cons m ms ih => simp only [act, List.map_cons, List.sum_cons] at *; grind

theorem act_const {P : Type} (moves : List (Move P)) (t : Int) (a b : P) :
    act moves (fun _ _ => t) a b = (moves.length : Int) * t := by
  induction moves with
  | nil => simp [act]
  | cons m ms ih => simp only [act, List.map_cons, List.sum_cons, List.length_cons, Int.natCast_add] at *; grind

-- The actual S-coordinate action is determined by the four incidence counts.
theorem act_S_from_counts {P : Type} [DecidableEq P] (moves : List (Move P))
    (N k : Int) (c a b : P)
    (hsize : (moves.length : Int) = N*k)
    (heq : act moves (fun u v => delta u v) a b = k)
    (hl : act moves (fun u _ => delta u c) a b = k)
    (hr : act moves (fun _ v => delta v c) a b = k) :
    act moves (S N c) a b =
      N*N*act moves (fun u v => delta u v * delta u c) a b - N*k := by
  have hprod : (fun u v => N*N*delta u v*delta u c) =
      (fun u v => (N*N)*(delta u v*delta u c)) := by
    funext u v
    grind
  unfold S
  rw [act_add, act_sub, act_sub, act_sub, hprod, act_mul, act_mul, act_mul, act_mul, act_const]
  rw [hsize, heq, hl, hr]
  grind

-- Exact local incidence law.  When the three points are distinct, the inverse
-- image pair occurs once precisely for orientation -e.  For repeated points,
-- the only possible triple is (c,c,c), with k choices.  Doubled counts avoid
-- division and are valid for every odd q, with N=q+1=2k+2.
theorem S_formula_from_incidence {P : Type} [DecidableEq P] (moves : List (Move P))
    (N k e : Int) (E : P -> P -> P -> Int) (c a b : P)
    (hN : N = 2*k+2)
    (hsize : (moves.length : Int) = N*k)
    (heq : act moves (fun u v => delta u v) a b = k)
    (hl : act moves (fun u _ => delta u c) a b = k)
    (hr : act moves (fun _ v => delta v c) a b = k)
    (hEab : a = b -> E a b c = 0)
    (hEac : a = c -> E a b c = 0)
    (hEbc : b = c -> E a b c = 0)
    (hall : a = c -> b = c -> act moves (fun u v => delta u v * delta u c) a b = k)
    (hab : a = b -> a ≠ c -> act moves (fun u v => delta u v * delta u c) a b = 0)
    (hac : a = c -> b ≠ c -> act moves (fun u v => delta u v * delta u c) a b = 0)
    (hbc : b = c -> a ≠ c -> act moves (fun u v => delta u v * delta u c) a b = 0)
    (hd : a ≠ b -> a ≠ c -> b ≠ c ->
       2 * act moves (fun u v => delta u v * delta u c) a b = 1 - e*E a b c) :
    2 * act moves (S N c) a b = N * F N e E c a b := by
  rw [act_S_from_counts moves N k c a b hsize heq hl hr]
  generalize hm : act moves (fun u v => delta u v * delta u c) a b = z at *
  unfold F S delta
  by_cases h1 : a = b
  · by_cases h2 : a = c
    · have h3 : b = c := h1.symm.trans h2
      rw [hall h2 h3, hEab h1]
      simp [h1,h3]
      grind
    · have h3 : b ≠ c := by simp [h1.symm,h2]
      rw [hab h1 (by simpa using h2), hEab h1]
      simp [h1,h3]
      grind
  · by_cases h2 : a = c
    · have h3 : b ≠ c := by simp [h2.symm, Ne.symm h1]
      rw [hac h2 h3, hEac h2]
      simp [h2,h3]
      grind
    · by_cases h3 : b = c
      · rw [hbc h3 (by simpa using h2), hEbc h3]
        simp [h2,h3]
        grind
      · have hh := hd (by simpa using h1) (by simpa using h2) (by simpa using h3)
        simp [h1,h2,h3]
        grind

-- A second entry of the doubled multiplicity matrix is forced by its diagonal
-- value, without any division by q(q-1).
theorem doubled_beta {P : Type} [DecidableEq P] (moves : List (Move P))
    (N e beta gamma : Int) (E : P -> P -> P -> Int) (c : P)
    (hN : N >= 4) (hdiag : E c c c = 0)
    (hcoeff : 2*act moves (fun u v => E u v c) c c = beta*S N c c c + gamma*E c c c)
    (hval : 2*act moves (fun u v => E u v c) c c = e*(N-1)*(N-2)) : beta = e := by
  have hS : S N c c c = (N-1)*(N-2) := by simp [S,delta]; grind
  rw [hdiag, hS] at hcoeff
  have hp : (N-1)*(N-2) ≠ 0 := by
    have h1 : N-1 ≠ 0 := by omega
    have h2 : N-2 ≠ 0 := by omega
    exact fun h => (Int.mul_eq_zero.mp h).elim h1 h2
  apply Int.eq_of_mul_eq_mul_left hp
  grind

-- This is the kernel bridge for the original full integer permutation action.
-- The analytic review supplies the S identity (above) and the A identity,
-- using the trace-zero calculation on the two-dimensional multiplicity space.
theorem F_killed {P : Type} [DecidableEq P] (moves : List (Move P))
    (N e D : Int) (E : P -> P -> P -> Int) (c : P)
    (he : e*e=1)
    (hS : forall a b, 2 * act moves (S N c) a b = D*N*F N e E c a b)
    (hA : forall a b, 2 * act moves (fun u v => E u v c) a b = D*e*F N e E c a b) :
    forall a b, act moves (F N e E c) a b = 0 := by
  intro a b
  unfold F at *
  rw [act_sub, act_mul]
  specialize hS a b
  specialize hA a b
  grind

-- Diagonal isolation of the images of the point-difference vectors.  It gives
-- a nonzero scalar times the identity, so independence holds over C as well
-- as Q (the coordinates are integers).
theorem F_diagonal_difference {P : Type} [DecidableEq P]
    (N e : Int) (E : P -> P -> P -> Int) (c base a : P)
    (hdiag : forall x y, E x x y = 0) :
    F N e E c a a - F N e E base a a = N*(N-2)*(delta a c - delta a base) := by
  simp [F, S, delta, hdiag]
  grind

-- Each witness is an actual full-module vector, not a chosen 2x2 surrogate.
def preimage {P : Type} (E : P -> P -> P -> Int) (c base : P) : Kernel P :=
  fun a b => 2 * (E a b c - E a b base)

def image {P : Type} [DecidableEq P] (N e D : Int) (E : P -> P -> P -> Int) (c base : P) : Kernel P :=
  fun a b => D*e*(F N e E c a b - F N e E base a b)

theorem act_preimage {P : Type} [DecidableEq P] (moves : List (Move P))
    (N e D : Int) (E : P -> P -> P -> Int) (c base : P)
    (hA : forall z a b, 2 * act moves (fun u v => E u v z) a b = D*e*F N e E z a b) :
    forall a b, act moves (preimage E c base) a b = image N e D E c base a b := by
  intro a b
  unfold preimage image
  rw [act_mul, act_sub]
  have hc := hA c a b
  have hb := hA base a b
  grind

theorem act_image_zero {P : Type} [DecidableEq P] (moves : List (Move P))
    (N e D : Int) (E : P -> P -> P -> Int) (c base : P)
    (he : e*e=1)
    (hS : forall z a b, 2 * act moves (S N z) a b = D*N*F N e E z a b)
    (hA : forall z a b, 2 * act moves (fun u v => E u v z) a b = D*e*F N e E z a b) :
    forall a b, act moves (image N e D E c base) a b = 0 := by
  intro a b
  unfold image
  rw [act_mul, act_sub, F_killed moves N e D E c he (hS c) (hA c) a b,
      F_killed moves N e D E base he (hS base) (hA base) a b]
  simp

theorem image_diagonal {P : Type} [DecidableEq P]
    (N e D : Int) (E : P -> P -> P -> Int) (c base a : P)
    (hdiag : forall x y, E x x y = 0) (ha : a ≠ base) :
    image N e D E c base a a = D*e*N*(N-2)*delta a c := by
  unfold image
  rw [F_diagonal_difference N e E c base a hdiag]
  simp [delta, show a ≠ base by simpa using ha]
  grind

-- Pointwise Kronecker evaluation makes the q witnesses independent. The proof
-- uses no assumptions about a matrix rank algorithm or a numerical eigenvalue.
theorem diagonal_kronecker {P : Type} [DecidableEq P]
    (N e D : Int) (E : P -> P -> P -> Int) (base a c : P)
    (hdiag : forall x y, E x x y = 0) (ha : a ≠ base) :
    image N e D E c base a a = if a = c then D*e*N*(N-2) else 0 := by
  rw [image_diagonal N e D E c base a hdiag ha]
  by_cases h : a = c <;> simp [delta,h]

-- A literal projective-space-size statement: index the q chains by Fin q,
-- embedded in Fin (q+1) with the last point used as base.  The displayed
-- images have an invertible q by q diagonal-coordinate minor, so the
-- complex rank defect of this integer matrix is at least q.
theorem full_permutation_jordan_witnesses (q : Nat) (hq : q >= 3)
    (moves : List (Move (Fin (q+1)))) (e D : Int)
    (he : e*e=1) (hD : D=1 \/ D=3)
    (E : Fin (q+1) -> Fin (q+1) -> Fin (q+1) -> Int)
    (hdiag : forall x y, E x x y = 0)
    (hS : forall z a b, 2 * act moves (S (q+1 : Nat) z) a b = D*(q+1 : Nat)*F (q+1 : Nat) e E z a b)
    (hA : forall z a b, 2 * act moves (fun u v => E u v z) a b = D*e*F (q+1 : Nat) e E z a b) :
    Exists fun (v : Fin q -> Kernel (Fin (q+1))) =>
      Exists fun (w : Fin q -> Kernel (Fin (q+1))) =>
        (forall i a b, act moves (v i) a b = w i a b) /\
        (forall i a b, act moves (w i) a b = 0) /\
        Exists fun (K : Int) => K ≠ 0 /\
          (forall i j : Fin q, w i (Fin.castSucc j) (Fin.castSucc j) = if j=i then K else 0) := by
  let base : Fin (q+1) := Fin.last q
  let N : Int := (q+1 : Nat)
  refine ⟨fun i => preimage E (Fin.castSucc i) base,
          fun i => image N e D E (Fin.castSucc i) base, ?_, ?_, D*e*N*(N-2), ?_, ?_⟩
  · intro i a b
    exact act_preimage moves N e D E (Fin.castSucc i) base hA a b
  · intro i a b
    exact act_image_zero moves N e D E (Fin.castSucc i) base he hS hA a b
  · have h1 : D ≠ 0 := by rcases hD with h|h <;> simp [h]
    have h2 : e ≠ 0 := by intro hh; simp [hh] at he
    have h3 : N ≠ 0 := by dsimp [N]; omega
    have h4 : N-2 ≠ 0 := by dsimp [N]; omega
    exact fun hz => (Int.mul_eq_zero.mp hz).elim (fun h => (Int.mul_eq_zero.mp h).elim (fun h' => (Int.mul_eq_zero.mp h').elim h1 h2) h3) h4
  · intro i j
    have hj : Fin.castSucc j ≠ base := by
      dsimp [base]
      intro hj
      have := congrArg Fin.val hj
      simp at this
      omega
    change image N e D E (Fin.castSucc i) base (Fin.castSucc j) (Fin.castSucc j) = _
    rw [diagonal_kronecker N e D E base (Fin.castSucc j) (Fin.castSucc i) hdiag hj]
    by_cases h : j = i
    · simp [h]
    · have h' : Fin.castSucc j ≠ Fin.castSucc i := by
        intro hh
        have hv : j.val = i.val := congrArg (fun x : Fin (q+1) => x.val) hh
        exact h (Fin.ext hv)
      simp [h,h']

#print axioms act_add
#print axioms act_sub
#print axioms act_mul
#print axioms act_const
#print axioms act_S_from_counts
#print axioms S_formula_from_incidence
#print axioms doubled_beta
#print axioms F_killed
#print axioms F_diagonal_difference
#print axioms act_preimage
#print axioms act_image_zero
#print axioms image_diagonal
#print axioms diagonal_kronecker
#print axioms full_permutation_jordan_witnesses
end Cayley102
