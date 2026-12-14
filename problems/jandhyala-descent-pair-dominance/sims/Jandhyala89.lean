import Std

set_option warningAsError true
set_option linter.unusedVariables false

namespace Jandhyala89

/-- Prefix-sum model of a partition: increasing, with decreasing increments. -/
def MonoUpTo (f : Nat → Nat) (h : Nat) : Prop :=
  ∀ i, i < h → f i ≤ f (i+1)

def ConcaveUpTo (f : Nat → Nat) (h : Nat) : Prop :=
  ∀ i, i+2 ≤ h → f i + f (i+2) ≤ 2*f (i+1)

theorem min_mono {f g : Nat → Nat} {h : Nat}
    (hf : MonoUpTo f h) (hg : MonoUpTo g h) :
    MonoUpTo (fun i => min (f i) (g i)) h := by
  intro i hi
  have hf' := hf i hi
  have hg' := hg i hi
  change min (f i) (g i) ≤ min (f (i+1)) (g (i+1))
  omega

theorem min_concave {f g : Nat → Nat} {h : Nat}
    (hf : ConcaveUpTo f h) (hg : ConcaveUpTo g h) :
    ConcaveUpTo (fun i => min (f i) (g i)) h := by
  intro i hi
  have hf' := hf i hi
  have hg' := hg i hi
  change min (f i) (g i) + min (f (i+2)) (g (i+2)) ≤ 2*min (f (i+1)) (g (i+1))
  omega

theorem flat_propagates {f : Nat → Nat} {h i k : Nat}
    (hm : MonoUpTo f h) (hc : ConcaveUpTo f h)
    (he : f i = f (i+1)) (hk : i+k+1 ≤ h) : f (i+k) = f (i+k+1) := by
  induction k with
  | zero => simpa using he
  | succ k ih =>
    have hp := ih (by omega)
    have h1 := hc (i+k) (by omega)
    have h2 := hm (i+k+1) (by omega)
    have eq1 : i+(k+1) = i+k+1 := by omega
    have eq2 : i+(k+1)+1 = i+k+2 := by omega
    have eq3 : i+k+1+1 = i+k+2 := by omega
    rw [eq3] at h2
    rw [eq1, eq3]
    omega

theorem positive_steps {f : Nat → Nat} {h : Nat} (hh : 0 < h)
    (hm : MonoUpTo f h) (hc : ConcaveUpTo f h)
    (hl : f (h-1) < f h) : ∀ i, i < h → f i < f (i+1) := by
  intro i hi
  have hmi := hm i hi
  by_cases hn : f i < f (i+1)
  · exact hn
  · have he : f i = f (i+1) := by omega
    have hf := flat_propagates (i:=i) (k:=h-1-i) hm hc he (by omega)
    have he1 : i+(h-1-i) = h-1 := by omega
    have he2 : h-1+1 = h := by omega
    rw [he1, he2] at hf
    omega

/-- The maximal prefix cap M_r=min(r*w,n-h+r) used in the proof. -/
def cap (n h w i : Nat) : Nat := min (i*w) (n-h+i)

theorem cap_mono (n h w : Nat) : MonoUpTo (cap n h w) h := by
  apply min_mono
  · intro i _
    change i*w ≤ (i+1)*w
    rw [Nat.add_mul]
    omega
  · intro i _
    omega

theorem cap_concave (n h w : Nat) : ConcaveUpTo (cap n h w) h := by
  apply min_concave
  · intro i _
    change i*w + (i+2)*w ≤ 2*((i+1)*w)
    simp only [Nat.add_mul, Nat.one_mul, Nat.two_mul]
    omega
  · intro i _
    omega

/-- A common prefix partition of exact height h and width w exists between
    A and C, given their source prefix inequalities. No assertion about
    unrestricted ribbon support is made. -/
theorem common_prefix_shape {n h w : Nat} (A C : Nat → Nat)
    (hh : 0 < h) (hhn : h ≤ n) (hw : 0 < w)
    (hcorner : h+w ≤ n+1) (harea : n ≤ h*w)
    (hC0 : C 0 = 0) (hCh : C h = n) (hC1 : C 1 = w)
    (hCm : MonoUpTo C h) (hCc : ConcaveUpTo C h)
    (hAC : ∀ i, i ≤ h → A i ≤ C i)
    (hAw : ∀ i, i ≤ h → A i ≤ i*w)
    (hAh : ∀ i, i ≤ h → A i ≤ n-h+i) :
    ∃ L : Nat → Nat, L 0 = 0 ∧ L h = n ∧ L 1 = w ∧
      (∀ i, i < h → L i < L (i+1)) ∧ ConcaveUpTo L h ∧
      (∀ i, i ≤ h → A i ≤ L i ∧ L i ≤ C i) := by
  let L : Nat → Nat := fun i => min (cap n h w i) (C i)
  have hL0 : L 0 = 0 := by simp [L, cap]
  have hLh : L h = n := by
    simp only [L, cap, hCh]
    omega
  have hL1 : L 1 = w := by
    simp only [L, cap, Nat.one_mul, hC1]
    omega
  have hLm : MonoUpTo L h := min_mono (cap_mono n h w) hCm
  have hLc : ConcaveUpTo L h := min_concave (cap_concave n h w) hCc
  have hLast : L (h-1) < L h := by
    rw [hLh]
    simp only [L, cap]
    omega
  refine ⟨L,hL0,hLh,hL1,positive_steps hh hLm hLc hLast,hLc,?_⟩
  intro i hi
  have h1 := hAC i hi
  have h2 := hAw i hi
  have h3 := hAh i hi
  simp only [L, cap]
  omega

/-- Exact descent boundary in the minimum-height standardization: a label i
    occupies only rows <=i and the lowest row for label i+1 is i+1. -/
theorem block_boundary {i lastRow nextFirst : Nat}
    (hl : lastRow ≤ i) (hn : nextFirst = i+1) : lastRow < nextFirst := by omega

/-- Conjugate-prefix dual inequality, the key rank exchange in deficit §3.
    `tailA` is the sum of all A parts beyond its first r parts. -/
theorem rank_exchange {n r t topA topB tailA dualPrefix : Nat}
    (hs : topA + tailA = n)
    (hd : dualPrefix ≤ r*t+tailA)
    (hv : n+r*t < topA+topB) : dualPrefix < topB := by omega

/-- In a rank-two obstruction outside the single-run obstruction, both
    chosen runs are long. There are q+1-j possible ordered lengths for
    fixed sum L+j; this proves the exact endpoints, not their count. -/
theorem rank_two_lengths {w q L j a b : Nat}
    (hq : q ≤ w) (hL : L+q = 2*w) (hj : 0 < j)
    (ha : a ≤ w) (hb : b ≤ w) (hs : a+b = L+j) :
    j ≤ q ∧ w-q+j ≤ a ∧ w-q+j ≤ b := by omega

theorem rank_two_length_bijection {w q L j : Nat}
    (hq : q ≤ w) (hL : L+q = 2*w) (hj : 0 < j) (hjq : j ≤ q) :
    ∀ a : Nat, (w-q+j ≤ a ∧ a ≤ w) ↔
      (a ≤ w ∧ ∃ b : Nat, b ≤ w ∧ a+b = L+j) := by
  intro a
  constructor
  · rintro ⟨hlo,hhi⟩
    refine ⟨hhi,L+j-a,?_⟩
    omega
  · rintro ⟨hhi,b,hb,hs⟩
    omega

end Jandhyala89

#print axioms Jandhyala89.min_mono
#print axioms Jandhyala89.min_concave
#print axioms Jandhyala89.flat_propagates
#print axioms Jandhyala89.positive_steps
#print axioms Jandhyala89.cap_mono
#print axioms Jandhyala89.cap_concave
#print axioms Jandhyala89.common_prefix_shape
#print axioms Jandhyala89.block_boundary
#print axioms Jandhyala89.rank_exchange
#print axioms Jandhyala89.rank_two_lengths
#print axioms Jandhyala89.rank_two_length_bijection
