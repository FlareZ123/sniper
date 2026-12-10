import Std

namespace CyclicClamp60

abbrev Step := Bool × Nat

def update (s : Step) (x : Nat) : Nat :=
  if s.1 then max x s.2 else min x s.2

def scan : List Step → Nat → Nat
  | [], x => x
  | s :: w, x => scan w (update s x)

theorem update_mono (s : Step) {a b : Nat} (h : a ≤ b) : update s a ≤ update s b := by
  rcases s with ⟨sg, v⟩
  cases sg <;> simp [update] <;> omega

theorem scan_mono (w : List Step) {a b : Nat} (h : a ≤ b) : scan w a ≤ scan w b := by
  induction w generalizing a b with
  | nil => exact h
  | cons s w ih => exact ih (update_mono s h)

theorem update_bounds_of_separation (s : Step) {a b : Nat}
    (h : update s a < update s b) : a ≤ update s a ∧ update s b ≤ b := by
  rcases s with ⟨sg, v⟩
  cases sg <;> simp [update] at * <;> omega

theorem scan_bounds_of_separation (w : List Step) {a b : Nat}
    (h : scan w a < scan w b) : a ≤ scan w a ∧ scan w b ≤ b := by
  induction w generalizing a b with
  | nil => simp [scan]
  | cons s w ih =>
    change scan w (update s a) < scan w (update s b) at h
    have hs : update s a < update s b := by
      by_cases hlt : update s a < update s b
      · exact hlt
      · have hm := scan_mono w (Nat.le_of_not_gt hlt)
        omega
    obtain ⟨h1, h2⟩ := update_bounds_of_separation s hs
    obtain ⟨h3, h4⟩ := ih h
    simp only [scan]
    omega

theorem fixed_pair_compatible (w : List Step) {a b : Nat}
    (hab : a < b) (ha : scan w a = a) (hb : scan w b = b) :
    ∀ s ∈ w, if s.1 then s.2 ≤ a else b ≤ s.2 := by
  induction w generalizing a b with
  | nil => simp
  | cons s w ih =>
    change scan w (update s a) = a at ha
    change scan w (update s b) = b at hb
    have hsep : scan w (update s a) < scan w (update s b) := by omega
    have hs : update s a < update s b := by
      by_cases hlt : update s a < update s b
      · exact hlt
      · have hm := scan_mono w (Nat.le_of_not_gt hlt)
        omega
    obtain ⟨h1,h2⟩ := update_bounds_of_separation s hs
    obtain ⟨h3,h4⟩ := scan_bounds_of_separation w hsep
    have ea : update s a = a := by omega
    have eb : update s b = b := by omega
    have hwa : scan w a = a := by simpa [ea] using ha
    have hwb : scan w b = b := by simpa [eb] using hb
    intro t ht
    simp only [List.mem_cons] at ht
    rcases ht with rfl | ht
    · rcases t with ⟨sg,v⟩
      cases sg <;> simp [update] at * <;> omega
    · exact ih hab hwa hwb t ht

theorem unique_fixed_if_crossing (w : List Step) {p q a b : Nat}
    (hp : (true,p) ∈ w) (hq : (false,q) ∈ w) (hcross : q < p)
    (ha : scan w a = a) (hb : scan w b = b) : a = b := by
  rcases Nat.lt_trichotomy a b with hab | hab | hba
  · have h1 := fixed_pair_compatible w hab ha hb (true,p) hp
    have h2 := fixed_pair_compatible w hab ha hb (false,q) hq
    simp at h1 h2
    omega
  · exact hab
  · have h1 := fixed_pair_compatible w hba hb ha (true,p) hp
    have h2 := fixed_pair_compatible w hba hb ha (false,q) hq
    simp at h1 h2
    omega

theorem scan_le_bound (w : List Step) {a A : Nat} (ha : a ≤ A)
    (hplus : ∀ s ∈ w, s.1 = true → s.2 ≤ A) : scan w a ≤ A := by
  induction w generalizing a with
  | nil => exact ha
  | cons s w ih =>
    apply ih
    · rcases s with ⟨sg,v⟩
      cases sg
      · simp [update]; omega
      · have hv := hplus (true,v) (by simp) rfl
        simp [update]; omega
    · intro t ht hsg
      exact hplus t (by simp [ht]) hsg

theorem scan_fixed_of_compatible (w : List Step) {a : Nat}
    (h : ∀ s ∈ w, if s.1 then s.2 ≤ a else a ≤ s.2) : scan w a = a := by
  induction w with
  | nil => rfl
  | cons s w ih =>
    have hs := h s (by simp)
    have e : update s a = a := by
      rcases s with ⟨sg,v⟩
      cases sg <;> simp [update] at * <;> omega
    simp only [scan, e]
    exact ih (fun t ht => h t (by simp [ht]))

theorem canonical_root_closes (w : List Step) {A : Nat}
    (hplus : ∀ s ∈ w, s.1 = true → s.2 ≤ A) :
    update (true,A) (scan w A) = A := by
  have h := scan_le_bound w (Nat.le_refl A) hplus
  simp [update]
  omega

end CyclicClamp60

#print axioms CyclicClamp60.fixed_pair_compatible
#print axioms CyclicClamp60.unique_fixed_if_crossing
#print axioms CyclicClamp60.canonical_root_closes
#print axioms CyclicClamp60.scan_fixed_of_compatible
