import Std

namespace CommutativeRenew35

/-- Signed diagonal stock: periodic 1,1,0,-1,-1,0. -/
def f (n : Nat) : Int :=
  match n % 6 with
  | 0 => 1
  | 1 => 1
  | 2 => 0
  | 3 => -1
  | 4 => -1
  | _ => 0

def g (n : Nat) : Int := 1 + f n - f (n+1)

def G : Nat → Int
  | 0 => 0
  | n+1 => G n + g n

theorem residue_cases (n : Nat) : n % 6 = 0 ∨ n % 6 = 1 ∨ n % 6 = 2 ∨ n % 6 = 3 ∨ n % 6 = 4 ∨ n % 6 = 5 := by omega

theorem f_bounds (n : Nat) : -1 ≤ f n ∧ f n ≤ 1 := by
  rcases residue_cases n with h|h|h|h|h|h <;> simp [f,h] <;> omega

theorem f_rec (n : Nat) : f n + f (n+2) = f (n+1) := by
  rcases residue_cases n with h|h|h|h|h|h <;>
    simp [f,Nat.add_mod,h]

theorem g_bounds (n : Nat) : 0 ≤ g n ∧ g n ≤ 2 := by
  rcases residue_cases n with h|h|h|h|h|h <;>
    simp [g,f,Nat.add_mod,h] <;> omega

theorem G_monotone (n k : Nat) (h : n ≤ k) : G n ≤ G k := by
  induction k with
  | zero =>
    have he : n=0 := by omega
    subst n
    exact Int.le_refl _
  | succ k ih =>
    by_cases hnk : n ≤ k
    · have hp := ih hnk
      have hg := (g_bounds k).1
      simp [G]; omega
    · have : n=k+1 := by omega
      subst n; exact Int.le_refl _

/-- The nontrivial axis-adjacent coefficient of the factor-two certificate. -/
theorem boundary_certificate (n : Nat) : 0 ≤ f (n+1) + 1 + G (n+1) - 2*g n := by
  by_cases hn : n < 4
  · have hc : n=0 ∨ n=1 ∨ n=2 ∨ n=3 := by omega
    rcases hc with h|h|h|h <;> subst n <;> decide
  · have hg := G_monotone 4 (n+1) (by omega)
    have h4 : G 4 = 6 := by decide
    have hb := f_bounds (n+1)
    have hc := g_bounds n
    omega

/-- All unequal interior positions receive at least one diagonal correction;
    their signed stock is bounded below by -1. -/
theorem interior_certificate (d x y : Nat) (h : 1 ≤ x+y) :
    0 ≤ f d + (x:Int) + (y:Int) := by
  have hf := (f_bounds d).1
  omega

theorem diagonal_certificate (x y : Nat) (hx : 1 ≤ x) (hy : 1 ≤ y) :
    0 ≤ f 0 + (x:Int) + (y:Int) - 3 := by
  have hf : f 0 = 1 := by decide
  omega

/-- Weighted finite coefficient comparison, sufficient for the induction
    U-1=C+C(U-1) against 2C+CM<=M. -/
def wc : List (Nat × Nat × Nat) → Nat
  | [] => 0
  | (c,u,_) :: t => c*u + wc t

def wm : List (Nat × Nat × Nat) → Nat
  | [] => 0
  | (c,_,m) :: t => c*m + wm t

theorem weighted_comparison (t : List (Nat × Nat × Nat))
    (h : ∀ z ∈ t, 2*z.2.1 ≤ z.2.2) : 2*wc t ≤ wm t := by
  induction t with
  | nil => simp [wc,wm]
  | cons z t ih =>
    obtain ⟨c,u,m⟩ := z
    have h0 : 2*u ≤ m := h (c,u,m) (by simp)
    have h1 := ih (fun z hz => h z (by simp [hz]))
    have h2 := Nat.mul_le_mul_left c h0
    simp only [wc,wm,Nat.mul_add]
    have he : 2*(c*u)=c*(2*u) := by ac_rfl
    rw [he]
    omega

theorem renewal_induction_step (t : List (Nat × Nat × Nat)) (c M : Nat)
    (h : ∀ z ∈ t, 2*z.2.1 ≤ z.2.2)
    (hc : 2*c+wm t ≤ M) : 2*(c+wc t) ≤ M := by
  have ht := weighted_comparison t h
  omega

/-- Exact geometric digits used in the phase-six residual formula. -/
def geom8 : Nat → Nat
  | 0 => 0
  | n+1 => 8*geom8 n + 1

theorem geom8_identity (n : Nat) : 7*geom8 n+1=8^n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [geom8,Nat.pow_succ,← ih,Nat.mul_add,Nat.add_mul]
    have h : 7*(8*geom8 n)=7*geom8 n*8 := by ac_rfl
    rw [h]

theorem phase_residual (n : Nat) :
    7*(4*8^n*geom8 n+6*geom8 n+1)=4*(8^n)*(8^n)+2*8^n+1 := by
  have h := geom8_identity n
  have hmul := congrArg (fun z : Nat => 4*8^n*z) h
  simp only [Nat.mul_add,Nat.mul_one] at hmul
  simp only [Nat.mul_add]
  have he1 : 7*(4*8^n*geom8 n)=4*8^n*(7*geom8 n) := by ac_rfl
  have he2 : 7*(6*geom8 n)=6*(7*geom8 n) := by ac_rfl
  rw [he1,he2]
  omega

/-- Number of marker interstices does not exceed number of a-run gaps. -/
theorem marker_slots (m b : Nat) (h : m ≤ b) : m+1 ≤ b+1 := by omega

#print axioms f_bounds
#print axioms f_rec
#print axioms g_bounds
#print axioms boundary_certificate
#print axioms interior_certificate
#print axioms diagonal_certificate
#print axioms renewal_induction_step
#print axioms geom8_identity
#print axioms phase_residual
#print axioms marker_slots

end CommutativeRenew35
