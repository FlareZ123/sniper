import Std

/- Arithmetic checks for the Gaussian complementary-jet unfolding.
   These do not formalize the analytic moment map or the implicit function theorem. -/
namespace DPVGaussianUnfold2

def mono (n k : Nat) : Int := if n = k then 1 else 0

def oddDF : Nat → Int
  | 0 => 1
  | n+1 => (2 * (n : Int) + 3) * oddDF n

-- All three odd-moment derivative polynomials are multiplied by 3.
def h0 (v k : Nat) : Int := 3 * mono v k

def h1 (v k : Nat) : Int :=
  3 * (mono (v+1) k - mono v k - oddDF v * (mono 1 k - mono 0 k))

def h2 (v k : Nat) : Int :=
  3 * (mono (v+2) k - 6 * mono (v+1) k + 3 * mono v k) -
  oddDF v * ((v : Int) * mono 3 k + (3 - 9 * (v : Int)) * mono 2 k +
    (21 * (v : Int) - 18) * mono 1 k + (9 - 9 * (v : Int)) * mono 0 k)

def rows (m : Nat) : List (Nat → Int) :=
  [h0 m, h1 m, h2 m,
   fun k => h1 (m-1) k - 2 * (m : Int) * h0 (m-1) k,
   fun k => h2 (m-1) k - 4 * (m : Int) * ((m : Int)-1) * h0 (m-1) k,
   fun k => h2 (m-2) k - 4 * ((m : Int)-1) * h1 (m-2) k +
     4 * (m : Int) * ((m : Int)-1) * h0 (m-2) k]

-- Laplace expansion, exact integer arithmetic.
def det : Nat → List (List Int) → Int
  | 0, _ => 1
  | _n+1, [] => 0
  | n+1, r :: rs =>
    ((List.range (n+1)).map fun j =>
      (if j % 2 = 0 then 1 else -1) * (r[j]?.getD 0) *
        det n (rs.map fun s => s.take j ++ s.drop (j+1))).foldl (· + ·) 0

def minor6 (m : Nat) : Int :=
  det 6 ((rows m).map fun f => (List.range 6).map f)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem finiteRank3 : minor6 3 = -6648480 := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem finiteRank4 : minor6 4 = 10671441568200 := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem finiteRank5 : minor6 5 = -405327628989793125 := by decide

-- Supports in the separated-block case (largest reachable stay site).
theorem separatedSupports (m d e : Nat) (hd : 2 ≤ d) (he : d+3 ≤ e)
    (hm : e+2 ≤ m) :
    m < m+d-1 ∧ m+d-1 < m+d ∧ m+d < m+e-2 ∧
      m+e-2 < m+e-1 ∧ m+e-1 < m+e := by omega

theorem singletonLastSupports (m d : Nat) (hd : 3 ≤ d) (hm : d+2 ≤ m) :
    m-1 < m ∧ m < m+d-2 ∧ m+d-2 < m+d-1 ∧
      m+d-1 < m+d ∧ m+d < m+m := by omega

theorem singletonFirstSupports (m e : Nat) (he : 4 ≤ e) (hm : e+2 ≤ m) :
    m-1 < m ∧ m < m+1 ∧ m+1 < m+e-2 ∧
      m+e-2 < m+e-1 ∧ m+e-1 < m+e := by omega

-- Elementary coefficient identities for the fold parameters and the
-- high-degree part of the last-row elimination.
theorem foldJacobian (a c z : Int) :
    (-2*(z*z*z+c))*6 - (6*z+2*a)*(-6*z*z) =
      12*(2*z*z*z+a*z*z-c) := by grind

theorem highCoefficient (m : Int) :
    3+4*(m-1)+4*m*(m-1)=4*m*m-1 := by grind

theorem cancelHigh (m : Int) :
    (2*m+1)*(3-4*m*(m-1))+(3-4*m*(m-1))*(-(2*m+1))=0 := by grind

-- Coefficient arrays after the explicit Gaussian elimination.
def aa0 (m k : Nat) := h0 m k
def aa1 (m k : Nat) := h1 m k
def aa2 (m k : Nat) := h2 m k
def dd (m k : Nat) := h1 (m-1) k - 2 * (m : Int) * h0 (m-1) k - aa0 m k
def jj (m k : Nat) := h2 (m-2) k - 4 * ((m : Int)-1) * h1 (m-2) k +
  4 * (m : Int) * ((m : Int)-1) * h0 (m-2) k - aa0 m k - 2 * dd m k
def qq (m k : Nat) := h2 (m-1) k - 4 * (m : Int) * ((m : Int)-1) * h0 (m-1) k -
  aa1 m k + 5 * aa0 m k
def ll (m k : Nat) := (2 * (m : Int)+1) * qq m k +
  (3-4*(m : Int)*((m : Int)-1)) * dd m k

-- The high coefficient identities are checked on actual arrays, not on
-- arbitrary parameters asserted to have the desired degrees.
theorem ddHigh (m k : Nat) (hm : 6 ≤ m) (hk : 4 ≤ k) :
    dd m k = -3*(2*(m : Int)+1)*mono (m-1) k := by
  have h : m-1+1 = m := by omega
  simp only [dd, aa0, h0, h1, mono, h, show 1 ≠ k by omega, show 0 ≠ k by omega, ite_false]
  by_cases h1 : m = k <;> by_cases h2 : m-1 = k <;> simp [h1,h2] <;> grind

theorem jjHigh (m k : Nat) (hm : 6 ≤ m) (hk : 4 ≤ k) :
    jj m k = 3*(4*(m : Int)*(m : Int)-1)*mono (m-2) k := by
  have h : m-2+2 = m := by omega
  have h' : m-2+1 = m-1 := by omega
  have h'' : ((m-2 : Nat) : Int) = (m : Int)-2 := by omega
  rw [jj, ddHigh m k hm hk]
  simp only [h2, h1, h0, aa0, mono, h, h', h'', show 3 ≠ k by omega,
    show 2 ≠ k by omega, show 1 ≠ k by omega, show 0 ≠ k by omega, ite_false]
  by_cases h0 : m = k <;> by_cases h1 : m-1 = k <;> by_cases h2 : m-2 = k <;>
    simp [h0,h1,h2] <;> grind

theorem qqHigh (m k : Nat) (hm : 6 ≤ m) (hk : 4 ≤ k) :
    qq m k = 3*(3-4*(m : Int)*((m : Int)-1))*mono (m-1) k := by
  have h : m-1+1 = m := by omega
  have h' : m-1+2 = m+1 := by omega
  simp only [qq, h2, h0, aa0, aa1, h1, mono, h, h', show 3 ≠ k by omega,
    show 2 ≠ k by omega, show 1 ≠ k by omega, show 0 ≠ k by omega, ite_false]
  by_cases h0 : m+1 = k <;> by_cases h1 : m = k <;> by_cases h2 : m-1 = k <;>
    simp [h0,h1,h2] <;> grind

theorem llHigh (m k : Nat) (hm : 6 ≤ m) (hk : 4 ≤ k) : ll m k = 0 := by
  rw [ll, qqHigh m k hm hk, ddHigh m k hm hk]
  grind

theorem llAt3 (m : Nat) (hm : 6 ≤ m) :
    ll m 3 = -(2*(m : Int)+1)*oddDF (m-1)*((m : Int)-1) := by
  have h : ((m-1 : Nat) : Int) = (m : Int)-1 := by omega
  simp only [ll, qq, dd, aa0, aa1, h2, h1, h0, mono, h]
  simp [show m-1+2 ≠ 3 by omega, show m-1+1 ≠ 3 by omega,
    show m-1 ≠ 3 by omega, show m+1 ≠ 3 by omega, show m ≠ 3 by omega]
  grind


def Top (f : Nat → Int) (d : Nat) : Prop := f d ≠ 0 ∧ ∀ k, d < k → f k = 0

theorem oddDFpos (n : Nat) : 0 < oddDF n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [oddDF]
    exact Int.mul_pos (by omega) ih

theorem leadingDegrees (m : Nat) (hm : 6 ≤ m) :
    Top (aa2 m) (m+2) ∧ Top (aa1 m) (m+1) ∧ Top (aa0 m) m ∧
      Top (dd m) (m-1) ∧ Top (jj m) (m-2) ∧ Top (ll m) 3 := by
  have hdf := oddDFpos (m-1)
  have h₀ : 0 < (m : Int) := by omega
  have h₁ : 0 < (m : Int)-1 := by omega
  have h₂ : 0 < 2*(m : Int)+1 := by omega
  have h₃ : 0 < 4*(m : Int)*(m : Int)-1 := by
    have h : 0 ≤ ((m : Int)-1)*((m : Int)-1) := Int.mul_nonneg (by omega) (by omega)
    grind
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · constructor
    · simp [aa2,h2,mono,show m ≠ 0 by omega,show 3 ≠ m+2 by omega]
    · intro k hk
      simp [aa2,h2,mono,show m+2 ≠ k by omega,show m+1 ≠ k by omega,show m ≠ k by omega,
        show 3 ≠ k by omega,show 2 ≠ k by omega,show 1 ≠ k by omega,show 0 ≠ k by omega]
  · constructor
    · simp [aa1,h1,mono,show m ≠ 0 by omega]
    · intro k hk
      simp [aa1,h1,mono,show m+1 ≠ k by omega,show m ≠ k by omega,show 1 ≠ k by omega,show 0 ≠ k by omega]
  · constructor
    · simp [aa0,h0,mono]
    · intro k hk
      simp [aa0,h0,mono,show m ≠ k by omega]
  · constructor
    · rw [ddHigh m (m-1) hm (by omega)]
      simp [mono]
      omega
    · intro k hk
      rw [ddHigh m k hm (by omega)]
      simp [mono,show m-1 ≠ k by omega]
  · constructor
    · rw [jjHigh m (m-2) hm (by omega)]
      simp [mono]
      omega
    · intro k hk
      rw [jjHigh m k hm (by omega)]
      simp [mono,show m-2 ≠ k by omega]
  · constructor
    · rw [llAt3 m hm]
      have hp := Int.mul_pos (Int.mul_pos h₂ hdf) h₁
      grind
    · intro k hk
      exact llHigh m k hm (by omega)

-- Dominant mountain-walk one-stay forms.  The definition specifies each
-- diagonal coefficient, rather than only asserting independence.
def stay (g r k : Nat) : Int :=
  if k < g then 1 else if k < g+r then 2 else if k = g+r then 1 else 0

theorem stayTop (g r : Nat) : Top (stay g r) (g+r) := by
  constructor
  · simp [stay, show ¬ g+r < g by omega]
  · intro k hk
    simp [stay, show ¬ k < g by omega, show ¬ k < g+r by omega, show k ≠ g+r by omega]

theorem hierarchySeparated (t m d e : Nat) (hd : 2 ≤ d) (he : d < e) (hm : e ≤ m) :
    t+(m-2) < t+(m-1) ∧ t+(m-1) < t+m ∧
      t+m < t+2*d+(m-d-1) ∧ t+2*d+(m-d-1) < t+2*d+(m-d) ∧
      t+2*d+(m-d) < t+2*e+(m-e) := by omega

theorem stayDifference (t m k : Nat) (hm : 2 ≤ m) :
    stay t m k - stay (t+2) (m-2) k =
      (if k=t then 1 else if k=t+1 then 1 else 0) := by
  have h : t+2+(m-2)=t+m := by omega
  simp only [stay,h]
  repeat' first | omega | split

theorem hierarchyAdjacent (t m e : Nat) (hm : 4 ≤ m) (he : 2 ≤ e) (hm' : e ≤ m) :
    t+1 < t+(m-2) ∧ t+(m-2) < t+(m-1) ∧ t+(m-1) < t+m ∧
      t+m < t+2+(m-1) ∧ t+2+(m-1) < t+2*e+(m-e) := by omega

-- At the small boundary m=3, the colliding two low rows have
-- determinant 1 on the two indicated diagonal coordinates.
theorem hierarchyBoundary (t : Nat) :
    stay t 1 t * (stay t 3 (t+1) - stay (t+2) 1 (t+1)) -
      stay t 1 (t+1) * (stay t 3 t - stay (t+2) 1 t) = 1 := by
  simp [stay, show ¬ t+1 < t by omega]

#print axioms finiteRank3
#print axioms finiteRank4
#print axioms finiteRank5
#print axioms separatedSupports
#print axioms singletonLastSupports
#print axioms singletonFirstSupports
#print axioms foldJacobian
#print axioms highCoefficient
#print axioms cancelHigh
#print axioms ddHigh
#print axioms jjHigh
#print axioms qqHigh
#print axioms llHigh
#print axioms llAt3
#print axioms oddDFpos
#print axioms leadingDegrees
#print axioms stayTop
#print axioms hierarchySeparated
#print axioms stayDifference
#print axioms hierarchyAdjacent
#print axioms hierarchyBoundary
end DPVGaussianUnfold2
