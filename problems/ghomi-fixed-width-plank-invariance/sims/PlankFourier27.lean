import Std

namespace PlankFourier27

/-- Discrete-index algebraic core of a local affine increment. The manuscript
    separately proves the continuous real-coordinate and Fourier arguments. -/
def AffPeriod (F : Nat → Int) (L p : Nat) (C : Int) : Prop :=
  ∀ x : Nat, x + p ≤ L → F (x + p) = F x + C

theorem iterate_aff (F : Nat → Int) (L p : Nat) (C : Int)
    (hp : AffPeriod F L p C) : ∀ (n x : Nat), x + n*p ≤ L →
    F (x + n*p) = F x + (n : Int)*C := by
  intro n
  induction n with
  | zero => intro x hx; simp
  | succ n ih =>
    intro x hx
    have he : x + (n+1)*p = (x+n*p)+p := by simp [Nat.add_mul, Nat.add_assoc]
    have hb : (x+n*p)+p ≤ L := by omega
    have hsmall : x+n*p ≤ L := by omega
    have h := hp (x+n*p) hb
    rw [he, h, ih x hsmall]
    simp [Int.add_mul, Int.add_assoc]

theorem long_residual (F : Nat → Int) (L p n e : Nat) (C A : Int)
    (hp : AffPeriod F L p C) (hq : AffPeriod F L (n*p+e) A)
    (hn : n*p ≤ L) : AffPeriod F (L-n*p) e (A-(n:Int)*C) := by
  intro x hx
  have h1 : x+(n*p+e) ≤ L := by omega
  have h2 : (x+e)+n*p ≤ L := by omega
  have h3 := iterate_aff F L p C hp n (x+e) h2
  have h4 := hq x h1
  have h5 : (x+e)+n*p = x+(n*p+e) := by omega
  rw [h5, h4] at h3
  omega

theorem total_prefix_mass (F : Nat → Int) (L p n : Nat) (C : Int)
    (hp : AffPeriod F L p C) (h : n*p ≤ L) :
    F L = F (L-n*p) + (n:Int)*C := by
  have he : L-n*p+n*p = L := by omega
  have hh := iterate_aff F L p C hp n (L-n*p) (by omega)
  simpa only [he] using hh

theorem reflect_gap (p a n j x : Nat) (hj : j<n)
    (hl : j*p+a ≤ x) (hr : x ≤ (j+1)*p) (ha : a≤p) :
    (n-1-j)*p+a ≤ n*p+a-x ∧ n*p+a-x ≤ (n-j)*p := by
  have hj' : n-1-j+1+j = n := by omega
  have hn' : n-j+j = n := by omega
  have h1 : (n-1-j)*p+p+j*p = n*p := by
    calc
      (n-1-j)*p+p+j*p = (n-1-j+1+j)*p := by simp [Nat.add_mul, Nat.add_assoc]
      _ = n*p := by rw [hj']
  have h2 : (n-j)*p+j*p = n*p := by rw [← Nat.add_mul, hn']
  have h3 : (j+1)*p = j*p+p := by simp [Nat.add_mul]
  omega

theorem reflection_fixed_index (n j : Nat) (hj : j<n)
    (hfix : j=n-1-j) : n=2*j+1 := by omega

/-- One complete block of weights disappears if the successive differences
    sum to zero and the multiplier is nontrivial. This is the integer
    algebraic analogue of the geometric sum in the complex proof. -/
def sumN (f : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => sumN f n + f n

theorem sum_diff (f : Nat → Int) (n : Nat) :
    sumN (fun j => f (j+1)-f j) n = f n-f 0 := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp only [sumN, ih]; omega

theorem sum_scale (f : Nat → Int) (z : Int) (n : Nat) :
    sumN (fun j => z*f j) n = z*sumN f n := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp only [sumN, ih, Int.mul_add]

theorem weighted_telescoping (f : Nat → Int) (z : Int) (n : Nat)
    (h : ∀ j, f (j+1)-f j = z*f j) :
    z*sumN f n = f n-f 0 := by
  rw [← sum_scale, ← sum_diff f n]
  congr 1
  funext j
  exact (h j).symm

theorem extra_term (f : Nat → Int) (n : Nat)
    (hs : sumN f n = 0) (hn : f n = f 0) :
    sumN f (n+1) = f 0 := by simp [sumN, hs, hn]

/-- Period reduction on integer positions; the proof uses only the order
    and additive identities also valid on real intervals. -/
def Period {α : Type} (F : Nat → α) (L p : Nat) : Prop :=
  ∀ x : Nat, x+p ≤ L → F (x+p) = F x

theorem reduce_period {α : Type} (F : Nat → α) (L p q : Nat)
    (hp : Period F L p) (hq : Period F L q) (h : p≤q) (hpL : p≤L) :
    Period F (L-p) (q-p) := by
  intro x hx
  have hq' : x+q ≤ L := by omega
  have h1 : x+(q-p)+p = x+q := by omega
  have hp' := hp (x+(q-p)) (by omega)
  rw [h1, hq x hq'] at hp'
  exact hp'.symm

theorem lift_period {α : Type} (F : Nat → α) (L p q : Nat)
    (hp : Period F L p) (hred : Period F (L-p) (q-p)) (h : p≤q) :
    Period F L q := by
  intro x hx
  have h1 : x+(q-p)+p = x+q := by omega
  have hp' := hp (x+(q-p)) (by omega)
  rw [h1] at hp'
  exact hp'.trans (hred x (by omega))

theorem untouched_gap (L p h x : Nat) (hp : p≤h)
    (hx1 : L-p<x) (hx2 : x<p) :
    ¬ x+h≤L ∧ ¬ h≤x := by omega

#print axioms iterate_aff
#print axioms long_residual
#print axioms total_prefix_mass
#print axioms reflect_gap
#print axioms reflection_fixed_index
#print axioms sum_diff
#print axioms sum_scale
#print axioms weighted_telescoping
#print axioms extra_term
#print axioms reduce_period
#print axioms lift_period
#print axioms untouched_gap

end PlankFourier27
