import Std

namespace FastRankTransfer121

theorem gap_iff (b : Nat → Nat) (mono : ∀ i j, i ≤ j → b i ≤ b j)
    (x g : Nat) :
    (b g ≤ x ∧ x < b (g+1)) ↔
    ((∀ j, j ≤ g → b j ≤ x) ∧ (∀ j, g < j → x < b j)) := by
  constructor
  · intro h
    constructor
    · intro j hj
      exact Nat.le_trans (mono j g hj) h.1
    · intro j hj
      exact Nat.lt_of_lt_of_le h.2 (mono (g+1) j (by omega))
  · intro h
    exact ⟨h.1 g (Nat.le_refl _), h.2 (g+1) (by omega)⟩

theorem cut_step (s : Nat → Nat) (strict : ∀ j, s j < s (j+1))
    (j : Nat) : s j - j ≤ s (j+1) - (j+1) := by
  have h := strict j
  omega

theorem cut_mono (s : Nat → Nat) (strict : ∀ j, s j < s (j+1))
    (i j : Nat) (h : i ≤ j) : s i - i ≤ s j - j := by
  induction j with
  | zero =>
    have hi : i = 0 := by omega
    subst i
    exact Nat.le_refl _
  | succ j ih =>
    by_cases hij : i ≤ j
    · exact Nat.le_trans (ih hij) (cut_step s strict j)
    · have heq : i = j+1 := by omega
      subst i
      exact Nat.le_refl _

def pref (f : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => pref f n + f n

def seg (f : Nat → Int) (lo : Nat) : Nat → Int
  | 0 => 0
  | n+1 => seg f lo n + f (lo+n)

theorem pref_shift (f : Nat → Int) (lo len : Nat) :
    pref f (lo+len) = pref f lo + seg f lo len := by
  induction len with
  | zero => simp [seg]
  | succ len ih =>
    change pref f (lo+len) + f (lo+len) = pref f lo + (seg f lo len + f (lo+len))
    rw [ih]
    omega

theorem prefix_interval (f : Nat → Int) (lo hi : Nat) (h : lo ≤ hi) :
    pref f hi - pref f lo = seg f lo (hi-lo) := by
  have he : lo+(hi-lo)=hi := by omega
  have hh := pref_shift f lo (hi-lo)
  rw [he] at hh
  omega

theorem pref_sub (f g : Nat → Int) (n : Nat) :
    pref (fun i => f i - g i) n = pref f n - pref g n := by
  induction n with
  | zero => simp [pref]
  | succ n ih => simp only [pref, ih]; omega

def multiPref : List Nat → (List Nat → Int) → Int
  | [], f => f []
  | n::ns, f => pref (fun i => multiPref ns (fun xs => f (i::xs))) n

def boxSum : List (Nat × Nat) → (List Nat → Int) → Int
  | [], f => f []
  | (lo,hi)::rs, f => seg (fun i => boxSum rs (fun xs => f (i::xs))) lo (hi-lo)

def cornerQuery : List (Nat × Nat) → (List Nat → Int) → Int
  | [], f => f []
  | (lo,hi)::rs, f =>
      pref (fun i => cornerQuery rs (fun xs => f (i::xs))) hi -
      pref (fun i => cornerQuery rs (fun xs => f (i::xs))) lo

theorem corner_eq_box (rs : List (Nat × Nat)) (f : List Nat → Int)
    (h : ∀ p ∈ rs, p.1 ≤ p.2) : cornerQuery rs f = boxSum rs f := by
  induction rs generalizing f with
  | nil => rfl
  | cons p rs ih =>
    have hp : p.1 ≤ p.2 := h p (by simp)
    have hr : ∀ q ∈ rs, q.1 ≤ q.2 := by
      intro q hq
      exact h q (by simp [hq])
    rcases p with ⟨lo,hi⟩
    simp only [cornerQuery, boxSum]
    rw [prefix_interval _ _ _ hp]
    have hh : (fun i => cornerQuery rs (fun xs => f (i::xs))) =
        (fun i => boxSum rs (fun xs => f (i::xs))) := by
      funext i
      exact ih _ hr
    rw [hh]

theorem cornerQuery_eq_corners2 (a b c d : Nat) (f : List Nat → Int) :
    cornerQuery [(a,b),(c,d)] f =
    multiPref [b,d] f - multiPref [a,d] f -
      multiPref [b,c] f + multiPref [a,c] f := by
  simp only [cornerQuery, multiPref]
  rw [pref_sub, pref_sub]
  omega

#print axioms gap_iff
#print axioms cut_step
#print axioms cut_mono
#print axioms pref_shift
#print axioms prefix_interval
#print axioms pref_sub
#print axioms corner_eq_box
#print axioms cornerQuery_eq_corners2
end FastRankTransfer121
