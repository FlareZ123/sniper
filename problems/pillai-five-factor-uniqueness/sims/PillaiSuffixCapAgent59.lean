import Lean

namespace PillaiSuffix

/-- The exact identity underlying the suffix-product envelope. -/
theorem transferIdentity (m x Q M : Int) :
    m * (2*x-1) * (2*Q-M) - (2*m-1) * (2*x*Q-m*M)
      = 2*(x-m)*(Q-m*M) := by
  grind

theorem transfer (m x Q M : Int) (hx : m ≤ x) (hQ : m*M ≤ Q) :
    (2*m-1) * (2*x*Q-m*M) ≤ m * (2*x-1) * (2*Q-M) := by
  have h1 : 0 ≤ x-m := by omega
  have h2 : 0 ≤ Q-m*M := by omega
  have hp := Int.mul_nonneg (Int.mul_nonneg (show (0:Int) ≤ 2 by decide) h1) h2
  have he := transferIdentity m x Q M
  omega

def minP : List (Int × Int) → Int
  | [] => 1
  | (m,_)::xs => m * minP xs

def actP : List (Int × Int) → Int
  | [] => 1
  | (_,x)::xs => x * actP xs

def minT : List (Int × Int) → Int
  | [] => 1
  | (m,_)::xs => (2*m-1) * minT xs

def actT : List (Int × Int) → Int
  | [] => 1
  | (_,x)::xs => (2*x-1) * actT xs

def Valid (y : Int) (xs : List (Int × Int)) : Prop :=
  ∀ p ∈ xs, 1 ≤ p.1 ∧ p.1 ≤ p.2 ∧ p.1 ≤ y

theorem products (y : Int) (xs : List (Int × Int)) (h : Valid y xs) :
    1 ≤ minP xs ∧ minP xs ≤ actP xs ∧ 1 ≤ minT xs := by
  induction xs with
  | nil => simp [minP, actP, minT]
  | cons p xs ih =>
    obtain ⟨m,x⟩ := p
    have hp := h (m,x) (by simp)
    change 1 ≤ m ∧ m ≤ x ∧ m ≤ y at hp
    have ht : Valid y xs := by
      intro p hp
      exact h p (by simp [hp])
    obtain ⟨hm,hx,hr⟩ := ih ht
    simp only [minP, actP, minT]
    constructor
    · have hmul := Int.mul_le_mul_of_nonneg_right hp.1 (by omega : 0 ≤ minP xs)
      simp only [Int.one_mul] at hmul
      omega
    constructor
    · have hmul := Int.mul_le_mul_of_nonneg_right hp.2.1 (by omega : 0 ≤ minP xs)
      have hmul2 := Int.mul_le_mul_of_nonneg_left hx (by omega : 0 ≤ x)
      omega
    · have hmul := Int.mul_le_mul_of_nonneg_right (show 1 ≤ 2*m-1 by omega) (by omega : 0 ≤ minT xs)
      simp only [Int.one_mul] at hmul
      omega

/-- Products over the first r-1 coordinates with a common last coordinate y.
    No mutual compatibility or ordering of the minima is needed beyond m_i≤y. -/
theorem extremal (y : Int) (xs : List (Int × Int)) (hy : 1 ≤ y) (h : Valid y xs) :
    minT xs * (2*(actP xs*y)-minP xs) ≤ minP xs * (actT xs*(2*y-1)) := by
  induction xs with
  | nil => simp [minP, actP, minT, actT]
  | cons p xs ih =>
    obtain ⟨m,x⟩ := p
    have hp := h (m,x) (by simp)
    change 1 ≤ m ∧ m ≤ x ∧ m ≤ y at hp
    have ht : Valid y xs := by
      intro p hp
      exact h p (by simp [hp])
    have hI := ih ht
    obtain ⟨hm,hx,hr⟩ := products y xs ht
    have hq1 := Int.mul_le_mul_of_nonneg_left hp.2.2 (by omega : 0 ≤ minP xs)
    have hq2 := Int.mul_le_mul_of_nonneg_right hx (by omega : 0 ≤ y)
    have hQ : m * minP xs ≤ actP xs * y := by grind
    have htr := transfer m x (actP xs*y) (minP xs) hp.2.1 hQ
    have htr' := Int.mul_le_mul_of_nonneg_left htr (by omega : 0 ≤ minT xs)
    have hcoef : 0 ≤ m*(2*x-1) := Int.mul_nonneg (by omega) (by omega)
    have hi' := Int.mul_le_mul_of_nonneg_left hI hcoef
    simp only [minP, actP, minT, actT]
    grind

/-- The inherited suffix product cap, without division or rounding. -/
theorem cap (A B M R Q T c H : Int)
    (hA : 0 ≤ A) (hB : 0 ≤ B) (hM : 0 ≤ M) (hQ : 0 ≤ Q)
    (h : R*(2*Q-M) ≤ M*T) (he : B*T+1 = c*A*Q) (hc : c ≤ H) :
    (2*B*R-H*A*M)*Q ≤ M*(B*R-1) := by
  have h1 := Int.mul_le_mul_of_nonneg_left h hB
  have h2 := Int.mul_le_mul_of_nonneg_right hc (Int.mul_nonneg (Int.mul_nonneg hA hM) hQ)
  have e : B*(M*T) = c*(A*M*Q)-M := by
    have he2 := congrArg (fun z : Int => M*z) he
    grind
  have e2 : (2*B*R-H*A*M)*Q - M*(B*R-1) =
      B*(R*(2*Q-M)) + M - H*(A*M*Q) := by grind
  omega

end PillaiSuffix
#print axioms PillaiSuffix.extremal
#print axioms PillaiSuffix.cap
