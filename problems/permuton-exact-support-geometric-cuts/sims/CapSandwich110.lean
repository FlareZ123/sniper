import Std

namespace CapSandwich110

variable {X : Type}
abbrev Profile (X : Type) := X → Nat

def below (f g : Profile X) : Prop := ∀ x, f x ≤ g x

def mono (P : Profile X → Profile X) : Prop :=
  ∀ f g, below f g → below (P f) (P g)

def step (P : Profile X → Profile X) (G f : Profile X) : Profile X :=
  fun x => min (G x) (P f x)

def traj (P : Profile X → Profile X) (G : Profile X) : Nat → Profile X
  | 0 => G
  | n+1 => step P G (traj P G n)

def trunc (G : Profile X) (a : Nat) : Profile X := fun x => min (G x) a

theorem stepMono (P : Profile X → Profile X) (hP : mono P)
    {G H f g : Profile X} (hGH : below G H) (hfg : below f g) :
    below (step P G f) (step P H g) := by
  intro x
  have h1 := hGH x
  have h2 := hP f g hfg x
  simp only [step]
  omega

theorem trajMono (P : Profile X → Profile X) (hP : mono P)
    {G H : Profile X} (h : below G H) (n : Nat) :
    below (traj P G n) (traj P H n) := by
  induction n with
  | zero => exact h
  | succ n ih => exact stepMono P hP h ih

theorem trajCap (P : Profile X → Profile X) (G : Profile X) (n : Nat) :
    below (traj P G n) G := by
  intro x
  cases n with
  | zero => exact Nat.le_refl _
  | succ n => exact Nat.min_le_left _ _

theorem trajDecr (P : Profile X → Profile X) (hP : mono P)
    (G : Profile X) (n : Nat) : below (traj P G (n+1)) (traj P G n) := by
  induction n with
  | zero => exact trajCap P G 1
  | succ n ih => exact stepMono P hP (fun _ => Nat.le_refl _) ih

theorem trajDecrBy (P : Profile X → Profile X) (hP : mono P)
    (G : Profile X) (t n : Nat) : below (traj P G (t+n)) (traj P G t) := by
  induction n with
  | zero => exact fun _ => Nat.le_refl _
  | succ n ih =>
    intro x
    exact Nat.le_trans (trajDecr P hP G (t+n) x) (ih x)

theorem truncBelow (P : Profile X → Profile X) (hP : mono P)
    (G : Profile X) (a n : Nat) : below (traj P (trunc G a) n) (traj P G n) :=
  trajMono P hP (fun x => Nat.min_le_left (G x) a) n

-- Key truncation/time-shift inequality: if the original trajectory is
-- already below the truncation level at time t, its entire future is
-- dominated by the truncated trajectory starting at time zero.
theorem truncShift (P : Profile X → Profile X) (hP : mono P)
    (G : Profile X) (a t : Nat) (ht : ∀ x, traj P G t x ≤ a) (n : Nat) :
    below (traj P G (t+n)) (traj P (trunc G a) n) := by
  induction n with
  | zero =>
    intro x
    have hc := trajCap P G t x
    have hb := ht x
    change traj P G t x ≤ min (G x) a
    omega
  | succ n ih =>
    intro x
    have hc := trajCap P G (t+(n+1)) x
    have hb := Nat.le_trans (trajDecrBy P hP G t (n+1) x) (ht x)
    have hp := hP _ _ ih x
    have hcont : traj P G (t+(n+1)) x ≤ P (traj P G (t+n)) x := by
      exact Nat.min_le_right _ _
    change traj P G (t+(n+1)) x ≤ min (min (G x) a) (P (traj P (trunc G a) n) x)
    omega

-- The loss decreases pointwise as the trajectory decreases. No
-- continuity or variation hypothesis enters this fact.
def loss (P : Profile X → Profile X) (G : Profile X) (n : Nat) : Profile X :=
  fun x => P (traj P G n) x - G x

theorem lossDecr (P : Profile X → Profile X) (hP : mono P)
    (G : Profile X) (n : Nat) : below (loss P G (n+1)) (loss P G n) := by
  intro x
  have h := hP _ _ (trajDecr P hP G n) x
  exact Nat.sub_le_sub_right h _

-- If the transfer is positively homogeneous, scaling the cap scales
-- every trajectory. This checks the algebra in finite natural units.
def scale (c : Nat) (f : Profile X) : Profile X := fun x => c * f x

theorem scaleMin (c a b : Nat) : c * min a b = min (c*a) (c*b) := by
  rcases Nat.le_total a b with h | h
  · rw [Nat.min_eq_left h, Nat.min_eq_left (Nat.mul_le_mul_left _ h)]
  · rw [Nat.min_eq_right h, Nat.min_eq_right (Nat.mul_le_mul_left _ h)]

theorem trajScale (P : Profile X → Profile X) (c : Nat)
    (hP : ∀ f, P (scale c f) = scale c (P f)) (G : Profile X) (n : Nat) :
    traj P (scale c G) n = scale c (traj P G n) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    funext x
    simp only [traj, step, ih, hP, scale]
    exact (scaleMin _ _ _).symm

#print axioms stepMono
#print axioms trajMono
#print axioms trajDecr
#print axioms trajDecrBy
#print axioms truncBelow
#print axioms truncShift
#print axioms lossDecr
#print axioms trajScale
end CapSandwich110
