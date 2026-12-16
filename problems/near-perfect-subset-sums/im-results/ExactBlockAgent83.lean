import Std

/-! Core field-algebra verification of the mixed-colour cycle step.
This is not a formalization of the entire perfect-basis theorem. -/
namespace ExactBlockAgent83
set_option exponentiation.threshold 1024
open Lean.Grind

variable {F : Type} [Field F]

theorem affine_cycle (f : Nat → F) (a c : F) (L : Nat)
    (step : ∀ n : Nat, f (n+1) = a * f n + c)
    (period : f L = f 0)
    (nonres : a^L ≠ 1 ∨ (a = 1 ∧ (OfNat.ofNat (α := F) L) ≠ 0)) : f 1 = f 0 := by
  rcases nonres with h | ⟨ha,hL⟩
  · have dif : ∀ n : Nat, f (n+1) - f n = a^n * (f 1 - f 0) := by
      intro n
      induction n with
      | zero => rw [Semiring.pow_zero, Semiring.one_mul]
      | succ n ih =>
        have h1 := step (n+1)
        have h2 := step n
        rw [show n.succ + 1 = (n+1)+1 from rfl, h1, h2, Semiring.pow_succ]
        grind
    have hp : f (L+1) = f 1 := by rw [step L, period, step 0]
    have he := dif L
    rw [period,hp] at he
    have hz : (a^L - 1) * (f 1 - f 0) = 0 := by grind
    rcases Field.of_mul_eq_zero hz with h' | h'
    · exfalso; apply h; grind
    · grind
  · subst a
    have hf : ∀ n : Nat, f n = f 0 + (OfNat.ofNat (α := F) n) * c := by
      intro n
      induction n with
      | zero => grind
      | succ n ih =>
        have hs := step n
        rw [hs, ih, Semiring.ofNat_succ (α := F) n]
        grind
    have he := hf L
    rw [period] at he
    have hz : (OfNat.ofNat (α := F) L) * c = 0 := by grind
    rcases Field.of_mul_eq_zero hz with h' | h'
    · exact False.elim (hL h')
    · rw [step 0, h']; grind

/-- The linear system along a multiplicative cycle with invariant RHS. The
condition is exactly the allowed nonresonance, including the constant-mode
singularity. Coefficients and values may lie in an arbitrary field. -/
theorem mixed_cycle (f : Nat → F) (A B C : F) (L : Nat)
    (hstep : ∀ n : Nat, A * f (n+1) + B * f n = C)
    (hp : f L = f 0) (hL : (OfNat.ofNat (α := F) L) ≠ 0)
    (hnz : A ≠ 0 ∨ B ≠ 0)
    (hnr : A^L ≠ (-B)^L ∨ A+B=0) : f 1 = f 0 := by
  by_cases ha : A=0
  · have hb : B ≠ 0 := by grind
    have e0 := hstep 0
    have e1 := hstep 1
    have hz : B * (f 1 - f 0) = 0 := by grind
    rcases Field.of_mul_eq_zero hz with h' | h'
    · exact False.elim (hb h')
    · grind
  · let a := (-B) * A⁻¹
    let c := C * A⁻¹
    have hAi : A * A⁻¹ = 1 := Field.mul_inv_cancel ha
    have hstep' : ∀ n, f (n+1) = a*f n+c := by
      intro n
      have he := congrArg (fun x : F => x*A⁻¹) (hstep n)
      dsimp [a,c]
      grind
    have hpow : a^L * A^L = (-B)^L := by
      have he : a*A = -B := by dsimp [a]; grind
      have h : ∀ n : Nat, a^n * A^n = (-B)^n := by
        intro n; induction n with
        | zero => simp [Semiring.pow_zero, Semiring.one_mul]
        | succ n ih =>
          simp only [Semiring.pow_succ]
          grind
      exact h L
    apply affine_cycle f a c L hstep' hp
    rcases hnr with h | h
    · left; intro ha'; rw [ha', Semiring.one_mul] at hpow; exact h hpow
    · right; constructor
      · dsimp [a]; grind
      · exact hL

#print axioms affine_cycle
#print axioms mixed_cycle

/-! Concrete arithmetic for the six final mixed witnesses. The binomial
function uses the integral multiplicative recurrence. All tests are over
Nat and reduce with `decide`; no native oracle is required. -/

def binom (n k : Nat) : Nat :=
  if k > n then 0 else (List.range k).foldl (fun c i => c * (n-i) / (i+1)) 1

def powMod (a k p : Nat) : Nat :=
  a^k % p

def signed (a n p : Nat) : Nat := if a%2=0 then n%p else (p-n%p)%p

def ordinary (r j p k : Nat) : Nat :=
  (List.range (j+1)).foldl (fun c l =>
    (c + signed l (binom j l * powMod (r-l) (k-1) p) p)%p) 0

def mixedCoeff (r b q p k shift : Nat) : Nat :=
  (List.range ((r-shift)/q+1)).foldl (fun c l =>
    let x := r-shift-q*l
    (c + signed (x-1) (binom b l * powMod x (k-1) p) p)%p) 0

def primeCheck (p : Nat) : Bool :=
  p>=2 && p<72*72 && (List.range 72).all (fun i => i<2 || i*i>p || p%i != 0)

def orderCheck (r q L : Nat) : Bool :=
  let s := r%q
  let g := s * powMod (s-1) (q-2) q % q
  powMod g L q == 1 && (List.range (L-1)).all (fun i => powMod g (i+1) q != 1)

def fullTest (r m q p L : Nat) : Bool :=
  let b := m/q
  let j := m%p
  let K := b+j
  L==q-1 && b+1<p && K<p-1 &&
  (List.range (K-j)).all (fun i => ordinary r j p (j+i+1) != 0) &&
  (List.range (b+1)).all (fun i =>
    let A := mixedCoeff r b q p (i+1) 0
    let B := mixedCoeff r b q p (i+1) 1
    if i==0 then (A+B)%p==0 && A != 0
    else powMod A L p != powMod ((p-B)%p) L p)

def cycleTest (r m q p L : Nat) : Bool :=
  let b := m/q
  let j := m%p
  let K := ((q-1)/L+1)*b+j
  b<p && K<p-1 && L>0 && (q-1)%L==0 &&
  (List.range (K-j)).all (fun i => ordinary r j p (j+i+1) != 0) &&
  (List.range b).all (fun i =>
    let A := mixedCoeff r b q p (i+1) 0
    let B := mixedCoeff r b q p (i+1) 1
    (A != 0 || B != 0) && (powMod A L p != powMod ((p-B)%p) L p || (A+B)%p==0))

def witness (r m q p L : Nat) (full : Bool) : Bool :=
  primeCheck p && primeCheck q && p>r && p>q && m>=2*r && m%q==1 && r%q>=2 &&
  m%p>0 && m%p<r && binom m r % (p*q)==0 && binom m r % (p*p) != 0 &&
  orderCheck r q L && (if full then fullTest r m q p L else cycleTest r m q p L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem final_58 : witness 58 638 7 617 3 false = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem final_66 : witness 66 715 17 701 16 true = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem final_72 : witness 72 3150 67 3137 66 true = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem final_81 : witness 81 5075 59 5059 29 false = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem final_82 : witness 82 5075 43 5059 42 true = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem final_83 : witness 83 5075 43 5059 42 true = true := by decide

#print axioms final_58
#print axioms final_66
#print axioms final_72
#print axioms final_81
#print axioms final_82
#print axioms final_83
end ExactBlockAgent83
