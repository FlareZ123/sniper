import Std
import Std.Tactic

namespace UniversalSections12

-- Rational row sums model a real series via its exact rational prefixes.
-- Any positive rational weight stream decreasing by a factor at least eight
-- separates bounded integer rows, including superexponential weights.
def rowSum (w : Nat → Rat) (d : Nat → Int) : Nat → Rat
  | 0 => 0
  | n+1 => rowSum w d n + (d n : Rat) * w n

def tail (w : Nat → Rat) (d : Nat → Int) (i : Nat) : Nat → Rat
  | 0 => 0
  | k+1 => tail w d i k + (d (i+k+1) : Rat) * w (i+k+1)

def Vanishes (w : Nat → Rat) (d : Nat → Int) : Prop :=
  ∀ ε : Rat, 0 < ε → ∃ N : Nat, ∀ n ≥ N, -ε < rowSum w d n ∧ rowSum w d n < ε

theorem digit_bound (w : Nat → Rat) (hw : ∀ n, 0 < w n)
    (d : Nat → Int) (hd : ∀ n, -3 ≤ d n ∧ d n ≤ 3) (n : Nat) :
    -(3 * w n) ≤ (d n : Rat) * w n ∧ (d n : Rat) * w n ≤ 3 * w n := by
  have hp := Rat.le_of_lt (hw n)
  have hl : (-3 : Rat) ≤ (d n : Rat) := Rat.intCast_le_intCast.mpr (hd n).1
  have hu : (d n : Rat) ≤ 3 := Rat.intCast_le_intCast.mpr (hd n).2
  have h1 := Rat.mul_le_mul_of_nonneg_right hl hp
  have h2 := Rat.mul_le_mul_of_nonneg_right hu hp
  constructor <;> grind

theorem tail_bound (w : Nat → Rat) (hw : ∀ n, 0 < w n)
    (hdec : ∀ n, w (n+1) ≤ w n/8)
    (d : Nat → Int) (hd : ∀ n, -3 ≤ d n ∧ d n ≤ 3) (i : Nat) :
    ∀ k, -(w i - w (i+k))/2 ≤ tail w d i k ∧
      tail w d i k ≤ (w i - w (i+k))/2 := by
  intro k
  induction k with
  | zero => simp [tail]; grind
  | succ k ih =>
    have hp := hw (i+k)
    have h := digit_bound w hw d hd (i+k+1)
    have hh := hdec (i+k)
    simp only [tail, Nat.add_succ] at h hh ⊢
    constructor <;> grind

theorem prefix_tail (w : Nat → Rat) (d : Nat → Int) (i : Nat) : ∀ k,
    rowSum w d (i+1+k) = rowSum w d (i+1) + tail w d i k := by
  intro k
  induction k with
  | zero => change rowSum w d (i+1) = rowSum w d (i+1) + 0; grind
  | succ k ih =>
    change rowSum w d (i+1+k) + (d (i+1+k) : Rat) * w (i+1+k) =
      rowSum w d (i+1) + (tail w d i k + (d (i+k+1) : Rat) * w (i+k+1))
    have hh : i+1+k = i+k+1 := by omega
    rw [ih, hh]
    grind

theorem zero_at (w : Nat → Rat) (hw : ∀ n, 0 < w n) (hdec : ∀ n, w (n+1) ≤ w n/8)
    (d : Nat → Int) (hd : ∀ n, -3 ≤ d n ∧ d n ≤ 3)
    (hv : Vanishes w d) (i : Nat) (hp : rowSum w d i = 0) : d i = 0 := by
  have hwi := hw i
  have he : 0 < w i / 4 := by grind
  obtain ⟨N, hN⟩ := hv (w i / 4) he
  have hsmall := hN (i+1+N) (by omega)
  rw [prefix_tail w d i N, rowSum, hp] at hsmall
  have ht := tail_bound w hw hdec d hd i N
  have hw2 := hw (i+N)
  by_cases hz : d i = 0
  · exact hz
  have h : d i ≤ -1 ∨ 1 ≤ d i := by omega
  rcases h with hn | hp'
  · have hc : (d i : Rat) ≤ -1 := Rat.intCast_le_intCast.mpr hn
    have hm := Rat.mul_le_mul_of_nonneg_right hc (Rat.le_of_lt hwi)
    grind
  · have hc : (1 : Rat) ≤ (d i : Rat) := Rat.intCast_le_intCast.mpr hp'
    have hm := Rat.mul_le_mul_of_nonneg_right hc (Rat.le_of_lt hwi)
    grind

theorem no_cancellation (w : Nat → Rat) (hw : ∀ n, 0 < w n) (hdec : ∀ n, w (n+1) ≤ w n/8)
    (d : Nat → Int) (hd : ∀ n, -3 ≤ d n ∧ d n ≤ 3) (hv : Vanishes w d) : ∀ i, d i = 0 := by
  have hp : ∀ i, rowSum w d i = 0 := by
    intro i
    induction i with
    | zero => rfl
    | succ i ih => have hz := zero_at w hw hdec d hd hv i ih; simp [rowSum, ih, hz]; grind
  intro i
  exact zero_at w hw hdec d hd hv i (hp i)

-- A finite row is either the zero flow or has exactly one selected child.
theorem binary_split {p l r : Nat} (hp : p ≤ 1) (h : p = l+r) :
    (p=0 ∧ l=0 ∧ r=0) ∨ (p=1 ∧ l=1 ∧ r=0) ∨
    (p=1 ∧ l=0 ∧ r=1) := by omega

-- A full binary tree indexed by natural level and position. Missing nodes
-- are represented by zero. No finite-depth approximation is assumed.
def Flow (f : Nat → Nat → Nat) : Prop :=
  ∀ n i, f n i = f (n+1) (2*i) + f (n+1) (2*i+1)

-- Existence of a coherent selected path under the local conservation law.
noncomputable def branch (f : Nat → Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => if f (n+1) (2*branch f n) = 1 then 2*branch f n
           else 2*branch f n+1

theorem branch_selected (f : Nat → Nat → Nat) (hf : Flow f)
    (hroot : f 0 0 = 1) : ∀ n, f n (branch f n) = 1 := by
  intro n
  induction n with
  | zero => exact hroot
  | succ n ih =>
    have h := hf n (branch f n)
    rw [ih] at h
    simp only [branch]
    split <;> omega

theorem branch_step (f : Nat → Nat → Nat) (n : Nat) :
    branch f (n+1) = 2*branch f n ∨ branch f (n+1) = 2*branch f n+1 := by
  simp only [branch]
  split <;> simp_all

theorem branch_in_range (f : Nat → Nat → Nat) : ∀ n, branch f n < 2^n := by
  intro n
  induction n with
  | zero => simp [branch]
  | succ n ih =>
    have hs := branch_step f n
    rw [Nat.pow_succ]
    omega

-- Every level entry other than the selected path is zero, not just at
-- finitely many checked levels.
theorem no_other_selected (f : Nat → Nat → Nat) (hf : Flow f)
    (hroot : f 0 0 = 1) : ∀ n i, i < 2^n → i ≠ branch f n → f n i = 0 := by
  intro n
  induction n with
  | zero => intro i hi hne; simp [branch] at hne; omega
  | succ n ih =>
    intro i hi hne
    have hp : i/2 < 2^n := by rw [Nat.pow_succ] at hi; omega
    have hs := hf n (i/2)
    have hi2 : i = 2*(i/2) ∨ i = 2*(i/2)+1 := by omega
    by_cases hpar : i/2 = branch f n
    · rw [hpar, branch_selected f hf hroot n] at hs
      have hb := branch_selected f hf hroot (n+1)
      have ht := branch_step f n
      rcases ht with ht | ht <;> rw [ht] at hb hne <;> rcases hi2 with hh | hh <;> rw [hh, hpar] <;> omega
    · rw [ih (i/2) hp hpar] at hs
      rcases hi2 with hh | hh <;> rw [hh] <;> omega

-- Inactive root forces the entire tree to vanish, including all levels.
theorem inactive (f : Nat → Nat → Nat) (hf : Flow f) (hroot : f 0 0 = 0) :
    ∀ n i, i < 2^n → f n i = 0 := by
  intro n
  induction n with
  | zero =>
    intro i hi
    have h : i=0 := by omega
    simpa [h] using hroot
  | succ n ih =>
    intro i hi
    have hp : i/2 < 2^n := by rw [Nat.pow_succ] at hi; omega
    have hs := hf n (i/2)
    rw [ih (i/2) hp] at hs
    have hi2 : i = 2*(i/2) ∨ i = 2*(i/2)+1 := by omega
    rcases hi2 with hh | hh <;> rw [hh] <;> omega

-- Bounded arity gate equations. In the actual construction all variables
-- are binary; the forward implications below even hold for Nat variables.
def DigitRow (p g s t : Nat) (bit : Nat) : Prop :=
  if bit = 0 then p+g+t=s else p+t=g

theorem selected_digit (g s t bit : Nat) (hs : s=1) (hg : g≤s)
    (hb : bit≤1) (hr : DigitRow 1 g s t bit) : g=bit := by
  unfold DigitRow at hr
  split at hr <;> omega

theorem digit_slack (p g bit : Nat) (hp : p≤1) (hg : g≤1) (hb : bit≤1)
    (hmatch : p=1 → g=bit) : ∃ t : Nat, t≤1 ∧ DigitRow p g 1 t bit := by
  unfold DigitRow
  split <;> first | exact ⟨1-p-g, by omega, by omega⟩ | exact ⟨g-p, by omega, by omega⟩

theorem inactive_digit (g u s : Nat) (hs : s=0) (h : g+u=s) : g=0 ∧ u=0 := by omega

theorem digit_row_bound (p g s t : Int) (hp : 0≤p ∧ p≤1)
    (hg : 0≤g ∧ g≤1) (hs : 0≤s ∧ s≤1) (ht : 0≤t ∧ t≤1) :
    (-3≤p+g+t-s ∧ p+g+t-s≤3) ∧ (-3≤p+t-g ∧ p+t-g≤3) := by omega

theorem constant_activation (s : Nat → Nat) (h : ∀ n, s (n+1)=s n) :
    ∀ n, s n=s 0 := by
  intro n
  induction n with
  | zero => rfl
  | succ n ih => rw [h, ih]

-- All-level statement connecting the encoded digit variables with the
-- branch of the allowed dyadic tree. This is not a finite-prefix check.
theorem encoded_path (allowed : Nat → Nat → Prop) (s g u : Nat → Nat)
    (f t : Nat → Nat → Nat) (hroot : f 0 0 = s 0) (hactive : s 0=1)
    (hconstant : ∀ n, s (n+1)=s n) (hf : Flow f)
    (hallowed : ∀ n i, ¬allowed n i → f n i=0)
    (hgate : ∀ n, g (n+1)+u (n+1)=s (n+1))
    (hrows : ∀ n i, DigitRow (f (n+1) i) (g (n+1)) (s (n+1)) (t (n+1) i) (i%2)) :
    ∃ b : Nat → Nat, b 0=0 ∧ (∀ n, b n < 2^n ∧ allowed n (b n)) ∧
      (∀ n, g (n+1)≤1 ∧ b (n+1)=2*b n+g (n+1)) := by
  have hr : f 0 0=1 := hroot.trans hactive
  refine ⟨branch f, rfl, ?_, ?_⟩
  · intro n
    refine ⟨branch_in_range f n, ?_⟩
    by_cases h : allowed n (branch f n)
    · exact h
    · have h0 := hallowed n (branch f n) h
      have h1 := branch_selected f hf hr n
      omega
  · intro n
    have hs := constant_activation s hconstant (n+1)
    rw [hactive] at hs
    have hg := hgate n
    have hrow := hrows n (branch f (n+1))
    rw [branch_selected f hf hr (n+1)] at hrow
    have hb := selected_digit (g (n+1)) (s (n+1)) (t (n+1) (branch f (n+1)))
      (branch f (n+1)%2) hs (by omega) (by omega) hrow
    have hstep := branch_step f n
    omega

-- Conversely the selected-branch indicator satisfies all flow equations.
theorem indicator_flow (b : Nat → Nat)
    (hstep : ∀ n, b (n+1)=2*b n ∨ b (n+1)=2*b n+1) :
    Flow (fun n i => if i=b n then 1 else 0) := by
  intro n i
  have h := hstep n
  dsimp only
  split <;> split <;> split <;> omega

theorem indicator_allowed (allowed : Nat → Nat → Prop) (b : Nat → Nat)
    (ha : ∀ n, allowed n (b n)) :
    ∀ n i, ¬allowed n i → (if i=b n then 1 else 0) = 0 := by
  intro n i hn
  split
  · rename_i h; subst i; exact False.elim (hn (ha n))
  · rfl

theorem indicator_digit_rows (b g : Nat → Nat)
    (h : ∀ n, g (n+1)≤1 ∧ b (n+1)=2*b n+g (n+1)) :
    ∀ n i, ∃ t : Nat, t≤1 ∧ DigitRow (if i=b (n+1) then 1 else 0)
      (g (n+1)) 1 t (i%2) := by
  intro n i
  apply digit_slack
  · split <;> omega
  · exact (h n).1
  · omega
  · intro hm
    split at hm
    · rename_i hi; have he := (h n).2; have hg := (h n).1; omega
    · omega

#print axioms digit_bound
#print axioms tail_bound
#print axioms prefix_tail
#print axioms zero_at
#print axioms no_cancellation
#print axioms binary_split
#print axioms branch_selected
#print axioms branch_step
#print axioms branch_in_range
#print axioms no_other_selected
#print axioms inactive
#print axioms selected_digit
#print axioms digit_slack
#print axioms inactive_digit
#print axioms digit_row_bound
#print axioms constant_activation
#print axioms encoded_path
#print axioms indicator_flow
#print axioms indicator_allowed
#print axioms indicator_digit_rows
end UniversalSections12
