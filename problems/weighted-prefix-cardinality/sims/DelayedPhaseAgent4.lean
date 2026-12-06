import Std

namespace DelayedPhaseAgent4

/-- Coefficients of 1/(1-3z), and the convention for multiplying by z^k. -/
def geom (n : Nat) : Int := (3 : Int)^n
def sh (f : Nat → Int) (k n : Nat) : Int := if k ≤ n then f (n-k) else 0

def kA (n : Nat) : Int := geom n - sh geom 1 n
def kAA (n : Nat) : Int := geom n - 2*sh geom 1 n + sh geom 2 n
def kTwo (t n : Nat) : Int := kAA n - sh kA t n

def kOneMax (t n : Nat) : Int := (if n=0 then 1 else 0) + sh geom 2 n - sh geom t n + 2*sh geom (t+1) n

theorem geom_pos (n : Nat) : 0 < geom n := by
  unfold geom
  exact Int.pow_pos (by decide : (0 : Int) < 3)

theorem geom_mono {m n : Nat} (h : m ≤ n) : geom m ≤ geom n := by
  induction n with
  | zero =>
    have hm : m = 0 := by omega
    subst m
    exact Int.le_refl _
  | succ n ih =>
    by_cases hm : m ≤ n
    · have hp := geom_pos n
      have hh := ih hm
      have he : geom (n+1) = geom n * 3 := by simp [geom, Int.pow_succ]
      omega
    · have hm : m = n+1 := by omega
      subst m
      exact Int.le_refl _

theorem kA_zero : kA 0 = 1 := by decide

theorem kA_succ (n : Nat) : kA (n+1) = 2*geom n := by
  simp [kA, sh, geom, Int.pow_succ]
  omega

theorem kAA_zero : kAA 0 = 1 := by decide

theorem kAA_one : kAA 1 = 1 := by decide

theorem kAA_add_two (n : Nat) : kAA (n+2) = 4*geom n := by
  have h1 : n+2-1 = n+1 := by omega
  have h2 : n+2-2 = n := by omega
  simp [kAA, sh, h1, h2, geom, Int.pow_succ]
  omega

theorem kA_nonneg (n : Nat) : 0 ≤ kA n := by
  cases n with
  | zero => decide
  | succ n => rw [kA_succ]; have := geom_pos n; omega

theorem kAA_nonneg (n : Nat) : 0 ≤ kAA n := by
  rcases n with _ | _ | n
  · decide
  · decide
  · rw [kAA_add_two]; have := geom_pos n; omega

theorem kAA_mono {m n : Nat} (h : m ≤ n) : kAA m ≤ kAA n := by
  rcases m with _ | _ | m <;> rcases n with _ | _ | n
  all_goals try omega
  all_goals try decide
  · rw [kAA_zero, kAA_add_two]; have := geom_pos n; omega
  · rw [kAA_one, kAA_add_two]; have := geom_pos n; omega
  · rw [kAA_add_two, kAA_add_two]; have := geom_mono (m := m) (n := n) (by omega); omega

theorem kA_le_next_kAA (n : Nat) : kA n ≤ kAA (n+1) := by
  cases n with
  | zero => decide
  | succ n => rw [kA_succ, kAA_add_two]; have := geom_pos n; omega

theorem kTwo_nonneg (t n : Nat) (ht : 1 ≤ t) : 0 ≤ kTwo t n := by
  unfold kTwo sh
  split
  next h =>
    have h1 := kA_le_next_kAA (n-t)
    have h2 := kAA_mono (m := n-t+1) (n := n) (by omega)
    omega
  next => have := kAA_nonneg n; omega

theorem sh_geom_antitone {i j : Nat} (h : i ≤ j) (n : Nat) : sh geom j n ≤ sh geom i n := by
  unfold sh
  split <;> split
  · exact geom_mono (by omega)
  · omega
  · have := geom_pos (n-i); omega
  · omega

theorem sh_geom_nonneg (i n : Nat) : 0 ≤ sh geom i n := by
  unfold sh; split
  · have := geom_pos (n-i); omega
  · omega

theorem kOneMax_nonneg (t n : Nat) (ht : 2 ≤ t) : 0 ≤ kOneMax t n := by
  unfold kOneMax
  have h := sh_geom_antitone (i := 2) (j := t) ht n
  have h' := sh_geom_nonneg (t+1) n
  split <;> omega

/-- Finite coefficient convolution with an inductively transparent definition. -/
def conv : (Nat → Int) → (Nat → Int) → Nat → Int
  | f, g, 0 => f 0 * g 0
  | f, g, n+1 => f 0 * g (n+1) + conv (fun i => f (i+1)) g n

theorem conv_nonneg (f g : Nat → Int) (hf : ∀ i, 0 ≤ f i) (hg : ∀ i, 0 ≤ g i) (n : Nat) : 0 ≤ conv f g n := by
  induction n generalizing f with
  | zero => exact Int.mul_nonneg (hf 0) (hg 0)
  | succ n ih =>
    simp only [conv]
    exact Int.add_nonneg (Int.mul_nonneg (hf 0) (hg (n+1))) (ih (fun i => f (i+1)) (fun i => hf (i+1)))

/-- The nonnegative correction for an arbitrary cumulative deficit D. -/
def kOne (t : Nat) (D : Nat → Int) (n : Nat) : Int := kOneMax t n + conv kAA D n

theorem kOne_nonneg (t : Nat) (D : Nat → Int) (ht : 2 ≤ t) (hD : ∀ n, 0 ≤ D n) (n : Nat) : 0 ≤ kOne t D n := by
  exact Int.add_nonneg (kOneMax_nonneg t n ht) (conv_nonneg kAA D kAA_nonneg hD n)

/-- Formal coefficient conclusion for the exact phase-factorization identity.
    D is the cumulative short-row capacity minus the cumulative number of
    two-a words, M1/M2/M3 count missing phase rows of minimal a-count 1/2/3,
    and L1R2 is the nonnegative separator product. -/
def capacity (t : Nat) (D M1 M2 M3 L1 R2 : Nat → Int) (n : Nat) : Int :=
  conv (kOne t D) M1 n + conv (kTwo t) M2 n + conv kAA M3 n + conv kA (conv L1 R2) n

theorem capacity_nonneg (t : Nat) (D M1 M2 M3 L1 R2 : Nat → Int)
    (ht : 2 ≤ t) (hD : ∀ n, 0 ≤ D n)
    (h1 : ∀ n, 0 ≤ M1 n) (h2 : ∀ n, 0 ≤ M2 n) (h3 : ∀ n, 0 ≤ M3 n)
    (hL : ∀ n, 0 ≤ L1 n) (hR : ∀ n, 0 ≤ R2 n) (n : Nat) : 0 ≤ capacity t D M1 M2 M3 L1 R2 n := by
  unfold capacity
  have a := conv_nonneg (kOne t D) M1 (kOne_nonneg t D ht hD) h1 n
  have b := conv_nonneg (kTwo t) M2 (fun n => kTwo_nonneg t n (by omega)) h2 n
  have c := conv_nonneg kAA M3 kAA_nonneg h3 n
  have d := conv_nonneg kA (conv L1 R2) kA_nonneg (fun n => conv_nonneg L1 R2 hL hR n) n
  omega

/-- The maximal two-a cumulative inventory when the word aba is absent.
    For t >= 3 it has V = 1 + 2*z^2 + z^3 + ... + z^(t-1).
    For t = 2 its V is 1 + z^2. -/
def kOneNoAbaMax (t n : Nat) : Int :=
  if t = 2 then kOneMax t n
  else (if n = 0 then 1 else 0) + sh geom 3 n + sh geom (t+1) n

theorem kOneNoAbaMax_nonneg (t n : Nat) (ht : 2 ≤ t) : 0 ≤ kOneNoAbaMax t n := by
  unfold kOneNoAbaMax
  split
  · exact kOneMax_nonneg t n ht
  · have a := sh_geom_nonneg 3 n
    have b := sh_geom_nonneg (t+1) n
    split <;> omega

def kOneNoAba (t : Nat) (D : Nat → Int) (n : Nat) : Int := kOneNoAbaMax t n + conv kAA D n

theorem kOneNoAba_nonneg (t : Nat) (D : Nat → Int) (ht : 2 ≤ t) (hD : ∀ n, 0 ≤ D n) (n : Nat) : 0 ≤ kOneNoAba t D n := by
  exact Int.add_nonneg (kOneNoAbaMax_nonneg t n ht) (conv_nonneg kAA D kAA_nonneg hD n)

def capacityNoAba (t : Nat) (D M1 M2 M3 L1 R2 : Nat → Int) (n : Nat) : Int :=
  conv (kOneNoAba t D) M1 n + conv (kTwo t) M2 n + conv kAA M3 n + conv kA (conv L1 R2) n

theorem capacity_no_aba_nonneg (t : Nat) (D M1 M2 M3 L1 R2 : Nat → Int)
    (ht : 2 ≤ t) (hD : ∀ n, 0 ≤ D n)
    (h1 : ∀ n, 0 ≤ M1 n) (h2 : ∀ n, 0 ≤ M2 n) (h3 : ∀ n, 0 ≤ M3 n)
    (hL : ∀ n, 0 ≤ L1 n) (hR : ∀ n, 0 ≤ R2 n) (n : Nat) : 0 ≤ capacityNoAba t D M1 M2 M3 L1 R2 n := by
  unfold capacityNoAba
  have a := conv_nonneg (kOneNoAba t D) M1 (kOneNoAba_nonneg t D ht hD) h1 n
  have b := conv_nonneg (kTwo t) M2 (fun n => kTwo_nonneg t n (by omega)) h2 n
  have c := conv_nonneg kAA M3 kAA_nonneg h3 n
  have d := conv_nonneg kA (conv L1 R2) kA_nonneg (fun n => conv_nonneg L1 R2 hL hR n) n
  omega

/-- Compensation of a unit shifted missing-one-a row by a missing-two-a row,
    even with the maximally saturated two-a inventory. -/
def kOneFull (t n : Nat) : Int :=
  (if n=0 then 1 else 0) - (if n=1 then 1 else 0) - sh geom 2 n + sh geom (t+1) n

theorem kOneFull_plus (t n : Nat) (ht : 1 ≤ t) :
    kOneFull t n + sh (kTwo t) 1 n = (if n=0 then 1 else 0) + sh geom 3 n + sh geom (t+2) n := by
  unfold kOneFull
  rcases n with _ | _ | _ | n
  · simp [sh]
  · simp [sh, kTwo, kAA, geom]; omega
  · simp [sh, kTwo, kAA, kA, geom, Int.pow_succ]; split <;> split <;> omega
  · have h : n+3-1 = n+2 := by omega
    have h' : n+3-2 = n+1 := by omega
    have h'' : n+3-3 = n := by omega
    simp only [sh, h, h', h'', show 1 ≤ n+3 by omega, show 2 ≤ n+3 by omega,
      show 3 ≤ n+3 by omega, ite_true, show n+3 ≠ 0 by omega, show n+3 ≠ 1 by omega, ite_false]
    rw [kTwo, kAA_add_two]
    unfold sh
    by_cases h0 : t ≤ n+2
    · have h1 : t+1 ≤ n+3 := by omega
      simp [h0, h1]
      by_cases h2 : t+2 ≤ n+3
      · have h3 : n+3-(t+1) = n+2-t := by omega
        have h4 : n+2-t = (n+3-(t+2))+1 := by omega
        simp [h4, kA_succ, geom, Int.pow_succ]
        omega
      · have h3 : n+3-(t+1) = 0 := by omega
        have h4 : n+2-t = 0 := by omega
        simp [h4, kA_zero, geom, Int.pow_succ]
        omega
    · have h1 : ¬t+1 ≤ n+3 := by omega
      have h2 : ¬t+2 ≤ n+3 := by omega
      simp [h0, h1, h2, geom, Int.pow_succ]
      omega

theorem kOneFull_plus_nonneg (t n : Nat) (ht : 1 ≤ t) : 0 ≤ kOneFull t n + sh (kTwo t) 1 n := by
  rw [kOneFull_plus t n ht]
  have a := sh_geom_nonneg 3 n
  have b := sh_geom_nonneg (t+2) n
  split <;> omega

#print axioms geom_mono
#print axioms kAA_mono
#print axioms kTwo_nonneg
#print axioms kOneMax_nonneg
#print axioms capacity_nonneg
#print axioms capacity_no_aba_nonneg
#print axioms kOneFull_plus_nonneg

end DelayedPhaseAgent4
