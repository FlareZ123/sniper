import Std
set_option maxHeartbeats 1500000

-- The paired conic, before division by the rational normalization.
theorem pairedConic (D c t X y : Int) :
    t*(D*X-c*y)^2-c*(X-D*t*y)^2 = (D^2*t-c)*(X^2-t*c*y^2) := by grind

-- The affine constant congruence at the two coprime factors of F(D).
theorem affineAtOne (D c M Y W s : Int) :
    D*M+c*Y-s*(3*D-4)*W-(M+s*W) = (D-1)*(M-3*s*W)+c*Y := by grind

theorem affineAtTwo (D c M Y W s : Int) :
    D*M+c*Y-s*(3*D-4)*W-2*(M-s*W) = (D-2)*(M-3*s*W)+c*Y := by grind

-- Constant coefficients multiply modulo c in the quadratic algebra.
def qm (c t : Int) (a b : Int × Int) : Int × Int :=
    (a.1*b.1+c*t*a.2*b.2, a.1*b.2+a.2*b.1)
def qp (c t : Int) (a : Int × Int) : Nat → Int × Int
  | 0 => (1,0)
  | n+1 => qm c t (qp c t a n) a

theorem constPow (c t : Int) (a : Int × Int) (n : Nat) :
    c ∣ (qp c t a n).1-a.1^n := by
  induction n with
  | zero => simp [qp]
  | succ n ih =>
    rcases ih with ⟨w,hw⟩
    refine ⟨w*a.1+t*(qp c t a n).2*a.2, ?_⟩
    simp only [qp,qm,Int.pow_succ]
    grind

-- Powering a residue preserves the congruence, including signed residues.
theorem powerResidue (c a b : Int) (h : c ∣ a-b) (n : Nat) :
    c ∣ a^n-b^n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rcases h with ⟨u,hu⟩
    rcases ih with ⟨w,hw⟩
    refine ⟨w*a+b^n*u, ?_⟩
    simp only [Int.pow_succ]
    grind

-- Bezout certificate combines the even-power residues at c1 and c2.
theorem evenSplit (c1 c2 eta a b : Int)
    (hbez : c1*a+c2*b=1) (h1 : c1 ∣ eta) (h2 : c2 ∣ eta) :
    c1*c2 ∣ eta := by
  rcases h1 with ⟨u,hu⟩
  rcases h2 with ⟨v,hv⟩
  refine ⟨a*v+b*u, ?_⟩
  calc
    eta = (c1*a+c2*b)*eta := by rw [hbez]; simp
    _ = c1*a*(c2*v)+c2*b*(c1*u) := by grind
    _ = _ := by grind

-- For odd n the two parity possibilities give just one extra linear factor.
theorem oddSplitEvenRank (c1 c2 eta Q : Int)
    (h1 : c1 ∣ eta+2*Q) (h2 : c2 ∣ eta) : c1*c2 ∣ eta*(eta+2*Q) := by
  have h := Int.mul_dvd_mul h1 h2
  rwa [Int.mul_comm (eta+2*Q) eta] at h

theorem oddSplitOddRank (c1 c2 eta Q : Int)
    (h1 : c1 ∣ eta) (h2 : c2 ∣ eta+4*Q) : c1*c2 ∣ eta*(eta+4*Q) :=
  Int.mul_dvd_mul h1 h2

-- Remove the primitive c factor, rather than taking an unreduced resultant.
theorem evenCancellation (c t eta d T : Int)
    (hc0 : c ≠ 0) (h : t*eta*d=c*T) (hc : c ∣ eta) : t*d ∣ T := by
  rcases hc with ⟨u,hu⟩
  refine ⟨u, ?_⟩
  have he : c*T=c*(t*d*u) := by grind
  exact Int.eq_of_mul_eq_mul_left hc0 he

theorem oddCancellation (c eta d T0 a Q : Int)
    (hc0 : c ≠ 0) (h : eta*d=c*T0) (hc : c ∣ eta*(eta+a*Q)) :
    d ∣ T0*(eta+a*Q) := by
  rcases hc with ⟨u,hu⟩
  refine ⟨u, ?_⟩
  have he : c*(T0*(eta+a*Q))=c*(d*u) := by
    calc
      c*(T0*(eta+a*Q)) = (eta*d)*(eta+a*Q) := by grind
      _ = d*(eta*(eta+a*Q)) := by grind
      _ = c*(d*u) := by grind
  exact Int.eq_of_mul_eq_mul_left hc0 he

-- Affine n=1 parity resultants, checked without dividing by 2 modulo c.
theorem linearEvenRank (D Q eta : Int) :
    4*Q*Q*(D-1)*(D-2)-eta*(eta+2*Q) =
    (2*D*Q-eta-4*Q)*(2*D*Q+eta-2*Q) := by grind

theorem linearOddRank (D Q eta : Int) :
    16*Q*Q*(D-1)*(D-2)-eta*(eta+4*Q) =
    (4*D*Q+eta-4*Q)*(4*D*Q-eta-8*Q) := by grind

-- Constants used in the two parity-sensitive growth estimates.
theorem constants : (832 : Nat)<10^3 ∧ (1344 : Nat)<37^2 ∧ (272 : Nat)<17^2 := by decide

#print axioms pairedConic
#print axioms affineAtOne
#print axioms affineAtTwo
#print axioms constPow
#print axioms powerResidue
#print axioms evenSplit
#print axioms oddSplitEvenRank
#print axioms oddSplitOddRank
#print axioms evenCancellation
#print axioms oddCancellation
#print axioms linearEvenRank
#print axioms linearOddRank
#print axioms constants
