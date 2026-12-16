import Std

/- Order-seven modular incidence: no nonzero residual line weighting
   of mass at most 42. Arbitrary finite incidence structure, not merely
   an enumeration of lines in AG(3,7). -/
namespace Affine57Modular21

abbrev sumOn (xs : List A) (f : A → Nat) : Nat := (xs.map f).sum

theorem sumOn_mono {xs : List A} {f g : A → Nat}
    (h : ∀ x ∈ xs, f x ≤ g x) : sumOn xs f ≤ sumOn xs g := by
  induction xs with
  | nil => simp [sumOn]
  | cons a xs ih =>
    simp only [sumOn, List.map_cons, List.sum_cons]
    exact Nat.add_le_add (h a (by simp)) (ih (fun x hx => h x (by simp [hx])))

theorem sumOn_congr {xs : List A} {f g : A → Nat}
    (h : ∀ x ∈ xs, f x = g x) : sumOn xs f = sumOn xs g := by
  exact Nat.le_antisymm (sumOn_mono (fun x hx => by rw [h x hx]; exact Nat.le_refl _))
    (sumOn_mono (fun x hx => by rw [h x hx]; exact Nat.le_refl _))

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
    rw [sumOn_const]; simp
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

theorem term_le_sumOn (xs : List A) (f : A → Nat) (a : A) (ha : a ∈ xs) :
    f a ≤ sumOn xs f := by
  induction xs with
  | nil => simp at ha
  | cons b xs ih =>
    simp only [List.mem_cons] at ha
    simp only [sumOn, List.map_cons, List.sum_cons]
    rcases ha with h | h
    · subst b; omega
    · have hh := ih h; simp only [sumOn] at hh; omega

def inc (I : P → L → Bool) (p : P) (l : L) : Nat := if I p l then 1 else 0

def both (I : P → L → Bool) (a l : L) (p : P) : Nat :=
  if I p a && I p l then 1 else 0

def onPoint (ls : List L) (I : P → L → Bool) (f : L → Nat) (p : P) : Nat :=
  sumOn ls (fun l => if I p l then f l else 0)

def onLine (ps : List P) (I : P → L → Bool) (a : L) (f : P → Nat) : Nat :=
  sumOn ps (fun p => if I p a then f p else 0)

def flag (w : L → Nat) (k : Nat) (l : L) : Nat := if w l = k then 1 else 0

def count (ls : List L) (w : L → Nat) (k : Nat) : Nat := sumOn ls (flag w k)

def pointCount (ls : List L) (I : P → L → Bool) (w : L → Nat) (k : Nat) (p : P) : Nat :=
  onPoint ls I (flag w k) p

theorem onLine_mono {ps : List P} {I : P → L → Bool} {a : L} {f g : P → Nat}
    (h : ∀ p ∈ ps, I p a = true → f p ≤ g p) :
    onLine ps I a f ≤ onLine ps I a g := by
  apply sumOn_mono
  intro p hp
  cases e : I p a with
  | false => simp [e]
  | true => simpa [e] using h p hp e

theorem onLine_add (ps : List P) (I : P → L → Bool) (a : L) (f g : P → Nat) :
    onLine ps I a (fun p => f p + g p) = onLine ps I a f + onLine ps I a g := by
  unfold onLine
  rw [← sumOn_add]
  apply sumOn_congr
  intro p _
  cases I p a <;> simp

theorem onLine_mul (ps : List P) (I : P → L → Bool) (a : L) (f : P → Nat) (k : Nat) :
    onLine ps I a (fun p => k * f p) = k * onLine ps I a f := by
  unfold onLine
  rw [← sumOn_mul]
  apply sumOn_congr
  intro p _
  cases I p a <;> simp

theorem onLine_const (ps : List P) (I : P → L → Bool) (a : L) (k : Nat) :
    onLine ps I a (fun _ => k) = k * sumOn ps (fun p => inc I p a) := by
  unfold onLine
  rw [← sumOn_mul]
  apply sumOn_congr
  intro p _
  unfold inc
  cases I p a <;> simp

theorem line_budget [DecidableEq L] (ls : List L) (ps : List P)
    (I : P → L → Bool) (a : L) (f : L → Nat)
    (hnd : ls.Nodup) (ha : a ∈ ls)
    (hlen : ∀ l ∈ ls, sumOn ps (fun p => inc I p l) = 7)
    (hmeet : ∀ a ∈ ls, ∀ b ∈ ls, a ≠ b → sumOn ps (both I a b) ≤ 1) :
    onLine ps I a (onPoint ls I f) ≤ sumOn ls f + 6 * f a := by
  let F : P → L → Nat := fun p l => if I p a then (if I p l then f l else 0) else 0
  have h1 : onLine ps I a (onPoint ls I f) = sumOn ps (fun p => sumOn ls (F p)) := by
    unfold onLine onPoint
    apply sumOn_congr
    intro p _
    dsimp [F]
    cases I p a <;> simp [sumOn_const]
  have h2 : ∀ l ∈ ls, sumOn ps (fun p => F p l) ≤ f l + (if l = a then 6 * f a else 0) := by
    intro l hl
    have he : sumOn ps (fun p => F p l) = f l * sumOn ps (both I a l) := by
      rw [← sumOn_mul]
      apply sumOn_congr
      intro p _
      dsimp [F, both]
      cases I p a <;> cases I p l <;> simp
    rw [he]
    by_cases h : l = a
    · subst l
      simp only [ite_true]
      have hs : sumOn ps (both I a a) = 7 := by
        have hh : sumOn ps (both I a a) = sumOn ps (fun p => inc I p a) := by
          apply sumOn_congr
          intro p _
          unfold both inc
          cases I p a <;> rfl
        rw [hh, hlen a ha]
      rw [hs]; omega
    · simp [h]
      have hh := Nat.mul_le_mul_left (f l) (hmeet a ha l hl (Ne.symm h))
      simpa using hh
  have h3 := sumOn_mono h2
  rw [sumOn_add, sumOn_single ls hnd a ha (6 * f a)] at h3
  rw [h1, sumOn_swap]
  exact h3

theorem local_pos (ls : List L) (I : P → L → Bool) (w : L → Nat)
    (a : L) (p : P) (k : Nat) (ha : a ∈ ls) (hi : I p a = true) (hw : w a = k) :
    1 ≤ pointCount ls I w k p := by
  have h := term_le_sumOn ls (fun l => if I p l then flag w k l else 0) a ha
  simpa [pointCount, onPoint, hi, flag, hw] using h

theorem point_pos (ls : List L) (I : P → L → Bool) (w : L → Nat)
    (a : L) (p : P) (ha : a ∈ ls) (hi : I p a = true) :
    w a ≤ onPoint ls I w p := by
  have h := term_le_sumOn ls (fun l => if I p l then w l else 0) a ha
  simpa [onPoint, hi] using h

theorem weight_sum6 (ls : List L) (w : L → Nat)
    (hw : ∀ l ∈ ls, 2 ≤ w l ∧ w l ≤ 6) :
    sumOn ls w = 2 * count ls w 2 + 3 * count ls w 3 +
      4 * count ls w 4 + 5 * count ls w 5 + 6 * count ls w 6 := by
  have h : sumOn ls w = sumOn ls (fun l =>
      2 * flag w 2 l + 3 * flag w 3 l + 4 * flag w 4 l + 5 * flag w 5 l + 6 * flag w 6 l) := by
    apply sumOn_congr
    intro l hl
    have hh := hw l hl
    have hc : w l = 2 ∨ w l = 3 ∨ w l = 4 ∨ w l = 5 ∨ w l = 6 := by omega
    rcases hc with h2 | h3 | h4 | h5 | h6 <;> simp [flag, *]
  rw [h]
  simp only [count, sumOn_add, sumOn_mul]

theorem point_sum6 (ls : List L) (I : P → L → Bool) (w : L → Nat) (p : P)
    (hw : ∀ l ∈ ls, 2 ≤ w l ∧ w l ≤ 6) :
    onPoint ls I w p = 2 * pointCount ls I w 2 p + 3 * pointCount ls I w 3 p +
      4 * pointCount ls I w 4 p + 5 * pointCount ls I w 5 p + 6 * pointCount ls I w 6 p := by
  let v : L → Nat := fun l => if I p l then w l else 0
  have h : sumOn ls v = sumOn ls (fun l =>
      2 * (if I p l then flag w 2 l else 0) + 3 * (if I p l then flag w 3 l else 0) +
      4 * (if I p l then flag w 4 l else 0) + 5 * (if I p l then flag w 5 l else 0) +
      6 * (if I p l then flag w 6 l else 0)) := by
    apply sumOn_congr
    intro l hl
    have hh := hw l hl
    have hc : w l = 2 ∨ w l = 3 ∨ w l = 4 ∨ w l = 5 ∨ w l = 6 := by omega
    rcases hc with h2 | h3 | h4 | h5 | h6 <;> cases hi : I p l <;> simp [v, flag, hi, *]
  change sumOn ls v = _
  rw [h]
  simp only [pointCount, onPoint, sumOn_add, sumOn_mul]

theorem no_weight6_count (ls : List L) (w : L → Nat)
    (hw : ∀ l ∈ ls, w l ≤ 5) : count ls w 6 = 0 := by
  calc
    _ = sumOn ls (fun _ => 0) := by
      apply sumOn_congr
      intro l hl
      have h : w l ≠ 6 := by have h := hw l hl; omega
      simp [flag, h]
    _ = 0 := by rw [sumOn_const]; simp

theorem no_weight6_local (ls : List L) (I : P → L → Bool) (w : L → Nat) (p : P)
    (hw : ∀ l ∈ ls, w l ≤ 5) : pointCount ls I w 6 p = 0 := by
  unfold pointCount onPoint
  calc
    _ = sumOn ls (fun _ => 0) := by
      apply sumOn_congr
      intro l hl
      have h : w l ≠ 6 := by have h := hw l hl; omega
      cases I p l <;> simp [flag, h]
    _ = 0 := by rw [sumOn_const]; simp

theorem positive_count_has_line (ls : List L) (w : L → Nat) (k : Nat)
    (h : 0 < count ls w k) : ∃ a ∈ ls, w a = k := by
  classical
  by_cases he : ∃ a ∈ ls, w a = k
  · exact he
  · have hn : ∀ l ∈ ls, w l ≠ k := fun l hl h => he ⟨l, hl, h⟩
    have hz : count ls w k = 0 := by
      calc
        _ = sumOn ls (fun _ => 0) := by
          apply sumOn_congr
          intro l hl
          simp [flag, hn l hl]
        _ = 0 := by rw [sumOn_const]; simp
    omega

-- A compact exact linear integer elimination; no native evaluation.
theorem profile_elimination (a b c d M : Nat)
    (hM : M = 2*a + 3*b + 4*c + 5*d) (hpos : 0 < M) (hcap : M ≤ 42)
    (ha : a > 0 → 37 ≤ M ∧ 7 ≤ b+d ∧ 8 ≤ a+d)
    (hb : b > 0 → 31 ≤ M ∧ 160 ≤ 7*a+14*c+2*M)
    (hc : c > 0 → 25 ≤ M ∧ 74 ≤ 7*b+M)
    (hd : d > 0 → 19 ≤ M ∧ 68 ≤ 7*a+M) :
    a = 0 ∧ d = 0 ∧ c = 6 ∧ (b = 5 ∨ b = 6) := by
  by_cases ha0 : a = 0
  · by_cases hb0 : b = 0
    · by_cases hc0 : c = 0
      · have hd1 := hd (by omega); omega
      · have hc1 := hc (by omega); omega
    · have hb1 := hb (by omega)
      by_cases hc0 : c = 0
      · omega
      · have hc1 := hc (by omega)
        by_cases hd0 : d = 0
        · have hb5 : b ≥ 5 := by omega
          have hc6 : c ≥ 6 := by omega
          have hc6u : c ≤ 6 := by omega
          omega
        · have hd1 := hd (by omega); omega
  · have ha1 := ha (by omega)
    by_cases hb0 : b = 0
    · by_cases hc0 : c = 0
      · omega
      · have hc1 := hc (by omega); omega
    · have hb1 := hb (by omega)
      by_cases hc0 : c = 0
      · by_cases hd0 : d = 0
        · omega
        · have hd1 := hd (by omega); omega
      · have hc1 := hc (by omega)
        by_cases hd0 : d = 0
        · omega
        · have hd1 := hd (by omega); omega


theorem onPoint_add (ls : List L) (I : P → L → Bool) (f g : L → Nat) (p : P) :
    onPoint ls I (fun l => f l + g l) p = onPoint ls I f p + onPoint ls I g p := by
  unfold onPoint
  rw [← sumOn_add]
  apply sumOn_congr
  intro l _
  cases I p l <;> simp

theorem onPoint_mul (ls : List L) (I : P → L → Bool) (f : L → Nat) (k : Nat) (p : P) :
    onPoint ls I (fun l => k * f l) p = k * onPoint ls I f p := by
  unfold onPoint
  rw [← sumOn_mul]
  apply sumOn_congr
  intro l _
  cases I p l <;> simp

theorem pointCount_le_count (ls : List L) (I : P → L → Bool) (w : L → Nat) (k : Nat) (p : P) :
    pointCount ls I w k p ≤ count ls w k := by
  apply sumOn_mono
  intro l _
  cases I p l <;> simp

-- All modular point sums, not just regular weight-seven sums, are allowed.
theorem modular_mass [DecidableEq L] (ls : List L) (ps : List P)
    (I : P → L → Bool) (w : L → Nat)
    (hnd : ls.Nodup) (hnon : ls ≠ [])
    (hw : ∀ l ∈ ls, 1 ≤ w l ∧ w l ≤ 6)
    (hlen : ∀ l ∈ ls, sumOn ps (fun p => inc I p l) = 7)
    (hmeet : ∀ a ∈ ls, ∀ b ∈ ls, a ≠ b → sumOn ps (both I a b) ≤ 1)
    (hmod : ∀ p ∈ ps, onPoint ls I w p % 7 = 0) :
    43 ≤ sumOn ls w := by
  classical
  by_cases cap : 43 ≤ sumOn ls w
  · exact cap
  · exfalso
    let M := sumOn ls w
    let W := onPoint ls I w
    have hcap : M ≤ 42 := by dsimp [M]; omega
    have hpos : 0 < M := by
      cases e : ls with
      | nil => exact False.elim (hnon e)
      | cons a xs =>
        have ha : a ∈ ls := by rw [e]; simp
        have h1 := (hw a ha).1
        have h2 := term_le_sumOn ls w a ha
        dsimp [M]; omega
    have hW7 : ∀ a ∈ ls, ∀ p ∈ ps, I p a = true → 7 ≤ W p := by
      intro a ha p hp hi
      have h := point_pos ls I w a p ha hi
      have hh := (hw a ha).1
      have hm := hmod p hp
      dsimp [W]; omega
    have lineLower : ∀ a ∈ ls, 49 ≤ onLine ps I a W := by
      intro a ha
      have hh : onLine ps I a (fun _ => 7) ≤ onLine ps I a W :=
        onLine_mono (hW7 a ha)
      rw [onLine_const, hlen a ha] at hh
      omega
    have lineUpper : ∀ a ∈ ls, onLine ps I a W ≤ M + 6*w a := by
      intro a ha
      exact line_budget ls ps I a w hnd ha hlen hmeet
    have hw2 : ∀ a ∈ ls, 2 ≤ w a ∧ w a ≤ 6 := by
      intro a ha
      have hh := hw a ha
      have h1 := lineLower a ha
      have h2 := lineUpper a ha
      omega
    have hw5 : ∀ a ∈ ls, w a ≤ 5 := by
      intro a ha
      by_cases h6 : w a = 6
      · have h14 : ∀ p ∈ ps, I p a = true → 14 ≤ W p := by
          intro p hp hi
          have hs := point_sum6 ls I w p hw2
          have hn := local_pos ls I w a p 6 ha hi h6
          have hm := hmod p hp
          dsimp [W]; omega
        have hl : onLine ps I a (fun _ => 14) ≤ onLine ps I a W := onLine_mono h14
        rw [onLine_const, hlen a ha] at hl
        have hu := lineUpper a ha
        omega
      · have h := hw a ha; omega
    let A := count ls w 2
    let B := count ls w 3
    let C := count ls w 4
    let D := count ls w 5
    have hmass : M = 2*A+3*B+4*C+5*D := by
      have h := weight_sum6 ls w hw2
      rw [no_weight6_count ls w hw5] at h
      dsimp [M, A, B, C, D]; omega
    have pointMass : ∀ p, W p = 2*pointCount ls I w 2 p + 3*pointCount ls I w 3 p +
        4*pointCount ls I w 4 p + 5*pointCount ls I w 5 p := by
      intro p
      have h := point_sum6 ls I w p hw2
      rw [no_weight6_local ls I w p hw5] at h
      dsimp [W]; omega
    let high : P → Nat := fun p => if 14 ≤ W p then 1 else 0
    let reg : P → Nat := fun p => if W p = 7 then 1 else 0
    let H : L → Nat := fun a => onLine ps I a high
    let R : L → Nat := fun a => onLine ps I a reg
    have hhigh : ∀ a ∈ ls, 49+7*H a ≤ M+6*w a := by
      intro a ha
      have h1 : onLine ps I a (fun p => 7+7*high p) ≤ onLine ps I a W := by
        apply onLine_mono
        intro p hp hi
        have h := hW7 a ha p hp hi
        dsimp [high]
        split <;> omega
      rw [onLine_add, onLine_const, hlen a ha, onLine_mul] at h1
      have h2 := lineUpper a ha
      dsimp [H]; omega
    have hreg : ∀ a ∈ ls, R a + H a = 7 := by
      intro a ha
      have h1 : onLine ps I a (fun p => reg p + high p) = onLine ps I a (fun _ => 1) := by
        exact Nat.le_antisymm
          (onLine_mono (fun p hp hi => by
            have h := hW7 a ha p hp hi
            have hm : W p % 7 = 0 := hmod p hp
            dsimp [reg, high]
            split <;> split <;> omega))
          (onLine_mono (fun p hp hi => by
            have h := hW7 a ha p hp hi
            have hm : W p % 7 = 0 := hmod p hp
            dsimp [reg, high]
            split <;> split <;> omega))
      rw [onLine_add, onLine_const, hlen a ha] at h1
      dsimp [R, H]; omega
    have countBudget : ∀ a ∈ ls, ∀ k,
        onLine ps I a (pointCount ls I w k) ≤ count ls w k + 6 * flag w k a := by
      intro a ha k
      exact line_budget ls ps I a (flag w k) hnd ha hlen hmeet
    have aRule : A > 0 → 37 ≤ M ∧ 7 ≤ B+D ∧ 8 ≤ A+D := by
      intro hA
      obtain ⟨a, ha, hwa⟩ := positive_count_has_line ls w 2 hA
      have hh := hhigh a ha
      have hH : H a = 0 := by omega
      have hregular : ∀ p ∈ ps, I p a = true → W p = 7 := by
        intro p hp hi
        have h1 := term_le_sumOn ps (fun p => if I p a then high p else 0) p hp
        have h2 : high p ≤ H a := by simpa [H, onLine, hi] using h1
        have hm : W p % 7 = 0 := hmod p hp
        have h3 := hW7 a ha p hp hi
        dsimp [high] at h2
        split at h2 <;> omega
      have hbd : onLine ps I a (fun _ => 1) ≤ onLine ps I a
          (fun p => pointCount ls I w 3 p + pointCount ls I w 5 p) := by
        apply onLine_mono
        intro p hp hi
        have h1 := hregular p hp hi
        have h2 := pointMass p
        have h3 := local_pos ls I w a p 2 ha hi hwa
        omega
      have had : onLine ps I a (fun _ => 2) ≤ onLine ps I a
          (fun p => pointCount ls I w 2 p + pointCount ls I w 5 p) := by
        apply onLine_mono
        intro p hp hi
        have h1 := hregular p hp hi
        have h2 := pointMass p
        have h3 := local_pos ls I w a p 2 ha hi hwa
        omega
      rw [onLine_const, hlen a ha, onLine_add] at hbd had
      have hb := countBudget a ha 3
      have hd := countBudget a ha 5
      have ha2 := countBudget a ha 2
      simp [flag, hwa] at hb hd ha2
      dsimp [A, B, C, D] at *
      omega
    have bRule : B > 0 → 31 ≤ M ∧ 160 ≤ 7*A+14*C+2*M := by
      intro hB
      obtain ⟨a, ha, hwa⟩ := positive_count_has_line ls w 3 hB
      have hh := hhigh a ha
      have hr := hreg a ha
      have hbc : onLine ps I a (fun p => 2*reg p) ≤ onLine ps I a
          (fun p => pointCount ls I w 2 p + 2*pointCount ls I w 4 p) := by
        apply onLine_mono
        intro p hp hi
        have h1 := pointMass p
        have h2 := local_pos ls I w a p 3 ha hi hwa
        dsimp [reg]
        split <;> omega
      rw [onLine_mul, onLine_add, onLine_mul] at hbc
      have ha2 := countBudget a ha 2
      have hc := countBudget a ha 4
      simp [flag, hwa] at ha2 hc
      dsimp [A, C, R] at *
      omega
    have cRule : C > 0 → 25 ≤ M ∧ 74 ≤ 7*B+M := by
      intro hC
      obtain ⟨a, ha, hwa⟩ := positive_count_has_line ls w 4 hC
      have hh := hhigh a ha
      have hr := hreg a ha
      have hcb : onLine ps I a reg ≤ onLine ps I a (pointCount ls I w 3) := by
        apply onLine_mono
        intro p hp hi
        have h1 := pointMass p
        have h2 := local_pos ls I w a p 4 ha hi hwa
        dsimp [reg]
        split <;> omega
      have hb := countBudget a ha 3
      simp [flag, hwa] at hb
      dsimp [B, R] at *
      omega
    have dRule : D > 0 → 19 ≤ M ∧ 68 ≤ 7*A+M := by
      intro hD
      obtain ⟨a, ha, hwa⟩ := positive_count_has_line ls w 5 hD
      have hh := hhigh a ha
      have hr := hreg a ha
      have hda : onLine ps I a reg ≤ onLine ps I a (pointCount ls I w 2) := by
        apply onLine_mono
        intro p hp hi
        have h1 := pointMass p
        have h2 := local_pos ls I w a p 5 ha hi hwa
        dsimp [reg]
        split <;> omega
      have ha2 := countBudget a ha 2
      simp [flag, hwa] at ha2
      dsimp [A, R] at *
      omega
    obtain ⟨hA, hD, hC, hB⟩ := profile_elimination A B C D M hmass hpos hcap aRule bRule cRule dRule
    obtain ⟨a, ha, hwa⟩ := positive_count_has_line ls w 4 (show C > 0 by omega)
    have hb : onLine ps I a (fun _ => 1) ≤ onLine ps I a (pointCount ls I w 3) := by
      apply onLine_mono
      intro p hp hi
      have h1 := pointMass p
      have h2 := local_pos ls I w a p 4 ha hi hwa
      have hA2 := pointCount_le_count ls I w 2 p
      have hC2 := pointCount_le_count ls I w 4 p
      have hD2 := pointCount_le_count ls I w 5 p
      have hm : W p % 7 = 0 := hmod p hp
      dsimp [A, C, D] at *
      omega
    rw [onLine_const, hlen a ha] at hb
    have hbc := countBudget a ha 3
    simp [flag, hwa] at hbc
    dsimp [B] at *
    omega

#print axioms profile_elimination
#print axioms modular_mass

end Affine57Modular21
