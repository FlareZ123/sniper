import Std.Tactic

/-! Arithmetic and formal mod-2 series identities for the rank-two short-fork
path theorem.  The generating-function and p-adic bridges are analytic. -/
namespace ForestShortFork74

-- Multiplication of an F_2 formal series by 1+X^k, coefficientwise.
def mulBin (k : Nat) (F : Nat → Bool) : Nat → Bool :=
  fun n => F n ^^ (if k ≤ n then F (n-k) else false)

theorem frobeniusBin (k : Nat) (F : Nat → Bool) :
    mulBin k (mulBin k F) = mulBin (2*k) F := by
  funext n
  unfold mulBin
  by_cases hk : k ≤ n
  · by_cases h2 : 2*k ≤ n
    · have hkn : k ≤ n-k := by omega
      have he : n-k-k = n-2*k := by omega
      simp [hk, hkn, h2, he]
    · have hkn : ¬ k ≤ n-k := by omega
      simp [hk, hkn, h2]
  · have h2 : ¬ 2*k ≤ n := by omega
    simp [hk, h2]

-- Exact all-length binary carry for distinct successive doubled exponents.
def doubles : Nat → Nat → List Nat
  | 0, _ => []
  | n+1, k => k :: doubles n (2*k)

theorem carryChain (n k : Nat) (F : Nat → Bool) :
    (doubles n k).foldl (fun G e => mulBin e G) (mulBin k F) =
      mulBin (2^n*k) F := by
  induction n generalizing k with
  | zero => simp [doubles]
  | succ n ih =>
    simp only [doubles, List.foldl_cons, frobeniusBin]
    rw [ih]
    have he : 2^n * (2*k) = 2^(n+1)*k := by
      rw [Nat.pow_succ]
      exact (Nat.mul_assoc _ _ _).symm
    rw [he]

theorem belowBin (k n : Nat) (F : Nat → Bool) (h : n < k) :
    mulBin k F n = F n := by
  simp [mulBin, show ¬ k ≤ n by omega]

theorem atBin (k : Nat) (F : Nat → Bool) (h : F 0 = true) :
    mulBin k F k = !F k := by
  simp [mulBin, h]

theorem higherFactors (es : List Nat) (F : Nat → Bool) (n : Nat)
    (h : ∀ k ∈ es, n < k) :
    (es.foldl (fun G k => mulBin k G) F) n = F n := by
  induction es generalizing F with
  | nil => rfl
  | cons k ks ih =>
    simp only [List.foldl_cons]
    rw [ih]
    · exact belowBin k n F (h k (by simp))
    · intro j hj; exact h j (by simp [hj])

-- In the complete-doubling tie with M-b=D, the carry is strictly before all
-- remaining denominator factors. D+delta=2*Pmax, c=D-a-delta>Pmax.
theorem finalCarry (a delta D M r c Pmax : Nat)
    (ha : 0 < a) (had : a < delta)
    (hD : D+delta = 2*Pmax) (hM : M+a=2*D)
    (hr : r=a+delta) (hc : c+a+delta=D) (hp : Pmax<c) :
    D+delta < M ∧ D+delta < M-a ∧ D+delta < M+r ∧
    D+delta < 2*D-Pmax ∧ D+delta < 2*M := by omega

-- At the tied r=a, L>=3 valuation, the next left-cut gap is below every
-- non-gap denominator exponent, and the next pole's base degree is 2*g later.
theorem equalSourceGap (a v g D S P1 Pmax c M b : Nat)
    (ha : 0<a) (hv : 0<v) (hg : 0<g)
    (hD : D=a+b) (hS : S=D+v) (hP : a+v+g<P1)
    (hPmax : P1≤Pmax) (hS1 : P1≤S) (hc : Pmax<c)
    (hM : M=c+D) :
    g<D ∧ g<P1 ∧ g<M-a-v ∧ g<M-b ∧ g<M-a ∧
    g<M+a+v-Pmax ∧ g<a+v+b ∧ g<M := by omega

theorem twoPoleGap (A1 A2 A3 : Nat) (h12 : A1<A2) (h23 : A2<A3) :
    (A3-A1)+(A3-A2)=(A2-A1)+2*(A3-A2) := by omega

-- If at least two middle cuts occur, P1 is strictly below the tied total
-- minus the left-cut gap, and below the other denominator exponents.
theorem twoMiddle (a A2 P1 P2 Pmax S D c M b : Nat)
    (ha : 0<a) (hA : a<A2) (hP : A2<P1) (hP2 : P1<P2)
    (hPmax : P2≤Pmax) (hS : P1+P2≤S)
    (hT : S=D+(A2-a)) (hD : D=a+b) (hc : Pmax<c)
    (hM : M=c+D) :
    P1<D ∧ P1<M-A2 ∧ P1<M-b ∧ P1<M+A2-Pmax ∧ P1<S := by omega

-- Positivity of the universal cut-coordinate denominators in the two-source
-- short-fork transfer, and the valuation bound on the leading correction.
theorem cutUnits (A P c r b M : Nat)
    (hA : 0<A) (hAP : A<P) (hP : P<c) (hr : 0<r) (hb : 0<b)
    (hM : M=c+r+b) :
    0<M-A ∧ 0<A+b ∧ 0<M+A-P ∧ 0<M-r ∧ 0<M-b ∧
    r+b<M-A ∧ P<M-b ∧ P<M-r ∧ P<M := by omega

theorem sourceOrder (a r b S u : Nat) (ha : 0<a) (hr : 0<r)
    (hu : 0<u) (hS : a+u<S) :
    (r<a → a-r<a ∧ a-r<S) ∧
    (a<r → a+b<r+b ∧ u<S) := by omega

#print axioms frobeniusBin
#print axioms carryChain
#print axioms higherFactors
#print axioms finalCarry
#print axioms equalSourceGap
#print axioms twoPoleGap
#print axioms twoMiddle
#print axioms cutUnits
#print axioms sourceOrder
end ForestShortFork74
