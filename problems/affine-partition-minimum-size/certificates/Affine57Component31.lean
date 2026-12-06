import Std

/- Abstract finite incidence model: ls lists the distinct weighted lines,
   ps lists the covered points, and I p l is point-line incidence. -/
namespace Affine57Component31

abbrev sumOn (xs : List A) (f : A → Nat) : Nat := (xs.map f).sum

 theorem sumOn_mono {xs : List A} {f g : A → Nat}
    (h : ∀ x ∈ xs, f x ≤ g x) : sumOn xs f ≤ sumOn xs g := by
  induction xs with
  | nil => simp [sumOn]
  | cons a xs ih =>
    simp only [sumOn, List.map_cons, List.sum_cons]
    have h1 := h a (by simp)
    have h2 := ih (fun x hx => h x (by simp [hx]))
    exact Nat.add_le_add h1 h2

 theorem sumOn_congr {xs : List A} {f g : A → Nat}
    (h : ∀ x ∈ xs, f x = g x) : sumOn xs f = sumOn xs g := by
  exact Nat.le_antisymm (sumOn_mono (fun x hx => (by rw [h x hx]; exact Nat.le_refl _)))
    (sumOn_mono (fun x hx => (by rw [h x hx]; exact Nat.le_refl _)))

 theorem sumOn_add (xs : List A) (f g : A → Nat) :
    sumOn xs (fun x => f x + g x) = sumOn xs f + sumOn xs g := by
  induction xs with
  | nil => simp [sumOn]
  | cons a xs ih =>
    simp only [sumOn, List.map_cons, List.sum_cons] at *
    omega

 theorem sumOn_mul (xs : List A) (f : A → Nat) (k : Nat) :
    sumOn xs (fun x => k * f x) = k * sumOn xs f := by
  induction xs with
  | nil => simp [sumOn]
  | cons a xs ih => simp [sumOn, Nat.mul_add, ih]

 theorem sumOn_const (xs : List A) (k : Nat) :
    sumOn xs (fun _ => k) = k * xs.length := by
  induction xs with
  | nil => simp [sumOn]
  | cons a xs ih => simp [sumOn, Nat.mul_add, ih, Nat.add_comm]

 theorem sumOn_swap (xs : List A) (ys : List B) (f : A → B → Nat) :
    sumOn xs (fun x => sumOn ys (f x)) =
      sumOn ys (fun y => sumOn xs (fun x => f x y)) := by
  induction xs with
  | nil =>
    change 0 = sumOn ys (fun _ => 0)
    rw [sumOn_const]
    simp
  | cons a xs ih =>
    simp only [sumOn, List.map_cons, List.sum_cons]
    change sumOn ys (f a) + sumOn xs (fun x => sumOn ys (f x)) =
      sumOn ys (fun y => f a y + sumOn xs (fun x => f x y))
    rw [ih, sumOn_add]

 theorem sumOn_single [DecidableEq A] (xs : List A) (h : xs.Nodup)
    (a : A) (ha : a ∈ xs) (k : Nat) :
    sumOn xs (fun x => if x = a then k else 0) = k := by
  induction xs with
  | nil => simp at ha
  | cons b xs ih =>
    simp only [List.nodup_cons] at h
    by_cases hba : b = a
    · subst b
      have z : sumOn xs (fun x => if x = a then k else 0) = 0 := by
        calc
          _ = sumOn xs (fun _ => 0) := sumOn_congr (fun x hx => by
            have hn : x ≠ a := fun e => h.1 (e ▸ hx)
            simp [hn])
          _ = 0 := by rw [sumOn_const]; simp
      simp [sumOn, z]
    · have hax : a ∈ xs := by simpa [List.mem_cons, Ne.symm hba] using ha
      have hh := ih h.2 hax
      simp [sumOn, hba, hh]

 theorem sumOn_parity (xs : List A) (f : A → Nat) :
    sumOn xs f % 2 = sumOn xs (fun x => f x % 2) % 2 := by
  induction xs with
  | nil => simp [sumOn]
  | cons a xs ih =>
    simp only [sumOn, List.map_cons, List.sum_cons] at *
    omega

 def incWeight (I : P → L → Bool) (w : L → Nat) (p : P) (l : L) : Nat :=
   if I p l then w l else 0
 def oddLine (w : L → Nat) (l : L) : Nat := w l % 2
 def oddAt (I : P → L → Bool) (w : L → Nat) (p : P) (l : L) : Nat :=
   if I p l then oddLine w l else 0
 def inc (I : P → L → Bool) (p : P) (l : L) : Nat := if I p l then 1 else 0

 theorem odd_count_at_point (ls : List L) (I : P → L → Bool) (w : L → Nat)
    (p : P) (hw : ∀ l ∈ ls, 2 ≤ w l) (hreg : sumOn ls (incWeight I w p) = 7) :
    sumOn ls (oddAt I w p) = 1 := by
  have h3 : 3 * sumOn ls (oddAt I w p) ≤ 7 := by
    rw [← hreg, ← sumOn_mul]
    apply sumOn_mono
    intro l hl
    have hh := hw l hl
    unfold incWeight oddAt oddLine
    split <;> omega
  have hp := sumOn_parity ls (incWeight I w p)
  have he : sumOn ls (fun l => incWeight I w p l % 2) = sumOn ls (oddAt I w p) := by
    apply sumOn_congr
    intro l hl
    unfold incWeight oddAt oddLine
    split <;> simp
  rw [hreg, he] at hp
  omega

 theorem sum_inc_weight (ls : List L) (ps : List P) (I : P → L → Bool) (w : L → Nat)
    (hlen : ∀ l ∈ ls, sumOn ps (fun p => inc I p l) = 7)
    (hreg : ∀ p ∈ ps, sumOn ls (incWeight I w p) = 7) :
    sumOn ls w = ps.length := by
  have h1 : sumOn ps (fun p => sumOn ls (incWeight I w p)) = 7 * ps.length := by
    rw [← sumOn_const ps 7]
    exact sumOn_congr hreg
  have h2 : sumOn ls (fun l => sumOn ps (fun p => incWeight I w p l)) = 7 * sumOn ls w := by
    rw [← sumOn_mul]
    apply sumOn_congr
    intro l hl
    have e : sumOn ps (fun p => incWeight I w p l) = w l * sumOn ps (fun p => inc I p l) := by
      rw [← sumOn_mul]
      apply sumOn_congr
      intro p hp
      unfold incWeight inc
      split <;> simp
    rw [e, hlen l hl, Nat.mul_comm]
  rw [sumOn_swap] at h1
  omega

 theorem odd_cover_mass (ls : List L) (ps : List P) (I : P → L → Bool) (w : L → Nat)
    (hw : ∀ l ∈ ls, 2 ≤ w l)
    (hlen : ∀ l ∈ ls, sumOn ps (fun p => inc I p l) = 7)
    (hreg : ∀ p ∈ ps, sumOn ls (incWeight I w p) = 7) :
    sumOn ls w = 7 * sumOn ls (oddLine w) := by
  have h1 : sumOn ps (fun p => sumOn ls (oddAt I w p)) = ps.length := by
    rw [← Nat.one_mul ps.length, ← sumOn_const ps 1]
    exact sumOn_congr (fun p hp => odd_count_at_point ls I w p hw (hreg p hp))
  have h2 : sumOn ls (fun l => sumOn ps (fun p => oddAt I w p l)) = 7 * sumOn ls (oddLine w) := by
    rw [← sumOn_mul]
    apply sumOn_congr
    intro l hl
    have e : sumOn ps (fun p => oddAt I w p l) = oddLine w l * sumOn ps (fun p => inc I p l) := by
      rw [← sumOn_mul]
      apply sumOn_congr
      intro p hp
      unfold oddAt inc
      split <;> simp
    rw [e, hlen l hl, Nat.mul_comm]
  rw [sumOn_swap] at h1
  have h3 := sum_inc_weight ls ps I w hlen hreg
  omega

def both (I : P → L → Bool) (a l : L) (p : P) : Nat :=
  if I p a && I p l then 1 else 0

theorem self_overlap (I : P → L → Bool) (a : L) (p : P) :
    both I a a p = inc I p a := by
  unfold both inc
  cases I p a <;> rfl

-- Counting the weighted incidence sum along one fixed line.
theorem line_weight_bound [DecidableEq L] (ls : List L) (ps : List P)
    (I : P → L → Bool) (w : L → Nat) (a : L)
    (hnd : ls.Nodup) (ha : a ∈ ls)
    (hlen : ∀ l ∈ ls, sumOn ps (fun p => inc I p l) = 7)
    (hmeet : ∀ a ∈ ls, ∀ b ∈ ls, a ≠ b → sumOn ps (both I a b) ≤ 1)
    (hreg : ∀ p ∈ ps, sumOn ls (incWeight I w p) = 7) :
    49 ≤ sumOn ls w + 6 * w a := by
  let F : P → L → Nat := fun p l => if I p a then incWeight I w p l else 0
  have h1 : sumOn ps (fun p => sumOn ls (F p)) = 49 := by
    calc
      _ = sumOn ps (fun p => 7 * inc I p a) := by
        apply sumOn_congr
        intro p hp
        dsimp [F, inc]
        split
        · simpa using hreg p hp
        · rw [sumOn_const]; simp
      _ = 49 := by rw [sumOn_mul, hlen a ha]
  have h2 : ∀ l ∈ ls, sumOn ps (fun p => F p l) ≤ w l + (if l = a then 6 * w a else 0) := by
    intro l hl
    have he : sumOn ps (fun p => F p l) = w l * sumOn ps (both I a l) := by
      rw [← sumOn_mul]
      apply sumOn_congr
      intro p hp
      dsimp [F, incWeight, both]
      cases I p a <;> cases I p l <;> simp
    rw [he]
    by_cases h : l = a
    · subst l
      simp only [ite_true]
      have hs : sumOn ps (both I a a) = 7 := by
        rw [sumOn_congr (fun p _ => self_overlap I a p), hlen a ha]
      rw [hs]; omega
    · simp [h]
      have hh := Nat.mul_le_mul_left (w l) (hmeet a ha l hl (Ne.symm h))
      simpa using hh
  have h3 := sumOn_mono h2
  rw [sumOn_add, sumOn_single ls hnd a ha (6 * w a)] at h3
  rw [sumOn_swap] at h1
  omega

-- An even-weight line needs seven distinct odd-weight lines.
theorem even_line_odd_count [DecidableEq L] (ls : List L) (ps : List P)
    (I : P → L → Bool) (w : L → Nat) (a : L)
    (ha : a ∈ ls) (heven : w a % 2 = 0)
    (hw : ∀ l ∈ ls, 2 ≤ w l)
    (hlen : ∀ l ∈ ls, sumOn ps (fun p => inc I p l) = 7)
    (hmeet : ∀ a ∈ ls, ∀ b ∈ ls, a ≠ b → sumOn ps (both I a b) ≤ 1)
    (hreg : ∀ p ∈ ps, sumOn ls (incWeight I w p) = 7) :
    7 ≤ sumOn ls (oddLine w) := by
  let F : P → L → Nat := fun p l => if I p a then oddAt I w p l else 0
  have h1 : sumOn ps (fun p => sumOn ls (F p)) = 7 := by
    calc
      _ = sumOn ps (fun p => inc I p a) := by
        apply sumOn_congr
        intro p hp
        dsimp [F, inc]
        split
        · simpa using odd_count_at_point ls I w p hw (hreg p hp)
        · rw [sumOn_const]; simp
      _ = 7 := hlen a ha
  have h2 : ∀ l ∈ ls, sumOn ps (fun p => F p l) ≤ oddLine w l := by
    intro l hl
    have he : sumOn ps (fun p => F p l) = oddLine w l * sumOn ps (both I a l) := by
      rw [← sumOn_mul]
      apply sumOn_congr
      intro p hp
      dsimp [F, oddAt, both]
      cases I p a <;> cases I p l <;> simp
    rw [he]
    by_cases h : l = a
    · subst l
      simp [oddLine, heven]
    · have hh := Nat.mul_le_mul_left (oddLine w l) (hmeet a ha l hl (Ne.symm h))
      simpa using hh
  have h3 := sumOn_mono h2
  rw [sumOn_swap] at h1
  omega

-- Full abstract incidence theorem, not a finite numerical check.
theorem min_component_mass [DecidableEq L] (ls : List L) (ps : List P)
    (I : P → L → Bool) (w : L → Nat)
    (hnd : ls.Nodup) (hnon : ls ≠ [])
    (hw : ∀ l ∈ ls, 1 ≤ w l ∧ w l ≤ 6)
    (hlen : ∀ l ∈ ls, sumOn ps (fun p => inc I p l) = 7)
    (hmeet : ∀ a ∈ ls, ∀ b ∈ ls, a ≠ b → sumOn ps (both I a b) ≤ 1)
    (hreg : ∀ p ∈ ps, sumOn ls (incWeight I w p) = 7) :
    43 ≤ sumOn ls w := by
  classical
  by_cases h1 : ∃ a ∈ ls, w a = 1
  · obtain ⟨a, ha, hwa⟩ := h1
    have h := line_weight_bound ls ps I w a hnd ha hlen hmeet hreg
    omega
  · have hw2 : ∀ l ∈ ls, 2 ≤ w l := by
      intro l hl
      have hh := hw l hl
      have hn : w l ≠ 1 := fun ht => h1 ⟨l, hl, ht⟩
      omega
    have hm := odd_cover_mass ls ps I w hw2 hlen hreg
    by_cases he : ∃ a ∈ ls, w a % 2 = 0
    · obtain ⟨a, ha, hea⟩ := he
      have h := even_line_odd_count ls ps I w a ha hea hw2 hlen hmeet hreg
      omega
    · have hodd : ∀ l ∈ ls, w l % 2 = 1 := by
        intro l hl
        have hh : w l % 2 ≠ 0 := fun h => he ⟨l, hl, h⟩
        omega
      have hps : ps ≠ [] := by
        intro h
        cases ls with
        | nil => exact hnon rfl
        | cons a xs =>
          have hh := hlen a (by simp)
          simp [h, sumOn] at hh
      cases ps with
      | nil => exact False.elim (hps rfl)
      | cons p xs =>
        have hpp : p ∈ p :: xs := by simp
        have hr := hreg p hpp
        have ho := odd_count_at_point ls I w p hw2 hr
        have h : sumOn ls (incWeight I w p) ≤ 6 * sumOn ls (oddAt I w p) := by
          rw [← sumOn_mul]
          apply sumOn_mono
          intro l hl
          have hh := (hw l hl).2
          unfold incWeight oddAt oddLine
          rw [hodd l hl]
          split <;> omega
        omega

-- Volume conversion after two disjoint components of size >= 43.
theorem pure_count (ell R : Nat) (hh : 86 ≤ 7 * ell)
    (hR : R = 49 + 6 * ell) : 127 ≤ R := by omega

#print axioms min_component_mass
#print axioms pure_count

end Affine57Component31
