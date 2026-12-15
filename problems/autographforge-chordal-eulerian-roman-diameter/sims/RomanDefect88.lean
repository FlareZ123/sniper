import Std

/- Arithmetic certificates for the near-minimum-order chain compression.
The graph-theoretic reduction supplies the stated integer hypotheses. -/
namespace RomanDefect88

theorem defectBound (E g X k B : Nat)
    (hg : 2*g ≤ E)
    (he : X+k+3*E = B+g) :
    E ≤ B ∧ g+X+E+(if k=0 then 0 else 1) ≤ B ∧
    5*E+2*X+2*k ≤ 2*B := by
  split <;> omega

/- Exceptional full segment counts: a abnormal gap-3, b longer gaps;
   g short gap-2; X sum of long-gap excess; E total surplus;
   k terminal tail height count. K counts new vertices in exceptions,
   including each full segment's right endpoint. -/
theorem exceptionalBudget (E g X k B a b K : Nat)
    (hg : 2*g ≤ E) (he : X+k+3*E = B+g)
    (ha : a ≤ E) (hl : b ≤ X)
    (hK : K ≤ 3*g+5*b+2*X+5*a+E+2*k) :
    K ≤ 7*B ∧ g+a+b+(if k=0 then 0 else 1) ≤ B := by
  split <;> omega

/- Retaining at least min(Q, original) units in each of disjoint
   prefix and suffix portions preserves each lower bound at most 3Q. -/
theorem retainComplement (a b a' b' Q c : Nat)
    (ha : min Q a ≤ a') (hb : min Q b ≤ b')
    (hc : c ≤ 3*Q) (h : c ≤ 3*(a+b)) : c ≤ 3*(a'+b') := by
  simp only [Nat.min_def] at ha hb
  split at ha <;> split at hb <;> omega

/- Exact near-minimum excess is preserved by adding/removing a D block,
   provided the endpoint path remains diametral. -/
theorem defectInvariant (n L q : Nat) :
    n + 5*q - 5*(L+3*q)/3 = n - 5*L/3 := by
  omega

/- With B≤3s+2, K≤7B, at most B+1 chain slots, and retained
   lengths summing to at most slots+2*ceil(K/3), seed order is linear. -/
theorem linearSeedBound (s B K slots Q units n : Nat)
    (hB : B ≤ 3*s+2) (hK : K ≤ 7*B) (hs : slots ≤ B+1)
    (hQ : Q = (K+2)/3) (hu : units ≤ slots+2*Q)
    (hn : n = 1+K+5*units) : n ≤ 106*s+80 := by
  omega

#print axioms defectBound
#print axioms exceptionalBudget
#print axioms retainComplement
#print axioms defectInvariant
#print axioms linearSeedBound
end RomanDefect88
