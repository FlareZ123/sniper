import Std

/-! Finite rational analogue of the TV-distance theorem for bounded
martingale expansions. Unlike an abstract scalar check, this formalizes
actual nonnegative transportation matrices, their row barycentres, an
arbitrary reflexive allowed-displacement relation, and both endpoint edits.
The analytic sigma-finite extension is separate. -/
namespace FiniteBalanced30

abbrev Q := Rat
abbrev Profile (n : Nat) := Fin n → Q
abbrev Matrix (n : Nat) := Fin n → Fin n → Q

def sumOn (l : List α) (f : α → Q) : Q := (l.map f).sum

def s (f : Fin n → Q) : Q := sumOn (List.finRange n) f

theorem sumOn_zero (l : List α) : sumOn l (fun _ => 0) = 0 := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    change 0 + sumOn l (fun _ => 0) = 0
    rw [ih]; grind

theorem sumOn_add (l : List α) (f g : α → Q) :
    sumOn l (fun x => f x + g x) = sumOn l f + sumOn l g := by
  induction l with
  | nil => simp [sumOn] <;> grind
  | cons a l ih =>
    simp only [sumOn, List.map_cons, List.sum_cons] at ih ⊢
    grind

theorem sumOn_sub (l : List α) (f g : α → Q) :
    sumOn l (fun x => f x - g x) = sumOn l f - sumOn l g := by
  induction l with
  | nil => simp [sumOn] <;> grind
  | cons a l ih =>
    simp only [sumOn, List.map_cons, List.sum_cons] at ih ⊢
    grind

theorem sumOn_scale (l : List α) (c : Q) (f : α → Q) :
    sumOn l (fun x => c * f x) = c * sumOn l f := by
  induction l with
  | nil => simp [sumOn]
  | cons a l ih =>
    simp only [sumOn, List.map_cons, List.sum_cons] at ih ⊢
    grind

theorem sumOn_le (l : List α) (f g : α → Q) (h : ∀ x ∈ l, f x ≤ g x) :
    sumOn l f ≤ sumOn l g := by
  induction l with
  | nil => simp [sumOn]
  | cons a l ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [sumOn, List.map_cons, List.sum_cons] at ht ⊢
    grind

theorem sumOn_congr (l : List α) (f g : α → Q) (h : ∀ x ∈ l, f x = g x) :
    sumOn l f = sumOn l g := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [sumOn, List.map_cons, List.sum_cons] at ht ⊢
    rw [ha, ht]

theorem sumOn_swap (l : List α) (m : List β) (f : α → β → Q) :
    sumOn l (fun x => sumOn m (f x)) = sumOn m (fun y => sumOn l (fun x => f x y)) := by
  induction l with
  | nil =>
    change 0 = sumOn m (fun _ => 0)
    rw [sumOn_zero]
  | cons a l ih =>
    have e : (fun y => sumOn (a::l) (fun x => f x y)) =
        (fun y => f a y + sumOn l (fun x => f x y)) := by
      funext y; rfl
    rw [e, sumOn_add, ← ih]
    rfl

theorem sumOn_single [DecidableEq α] (l : List α) (a : α) (c : Q)
    (hn : l.Nodup) : sumOn l (fun x => if x = a then c else 0) = if a ∈ l then c else 0 := by
  induction l with
  | nil => simp [sumOn]
  | cons b l ih =>
    have h := List.nodup_cons.mp hn
    have ht := ih h.2
    simp only [sumOn, List.map_cons, List.sum_cons] at ht ⊢
    rw [ht]
    by_cases hba : b = a
    · subst b; simp [h.1, Rat.add_zero]
    · have hab : a ≠ b := Ne.symm hba
      simp [hba, hab, Rat.zero_add]

theorem s_add (f g : Fin n → Q) : s (fun x => f x + g x) = s f + s g := sumOn_add _ _ _
theorem s_sub (f g : Fin n → Q) : s (fun x => f x - g x) = s f - s g := sumOn_sub _ _ _
theorem s_scale (c : Q) (f : Fin n → Q) : s (fun x => c * f x) = c * s f := sumOn_scale _ _ _
theorem s_zero : s (n:=n) (fun _ => 0) = 0 := sumOn_zero _
theorem s_le (f g : Fin n → Q) (h : ∀ x, f x ≤ g x) : s f ≤ s g := sumOn_le _ _ _ (fun x _ => h x)
theorem s_congr (f g : Fin n → Q) (h : ∀ x, f x = g x) : s f = s g := sumOn_congr _ _ _ (fun x _ => h x)
theorem s_single (a : Fin n) (c : Q) : s (fun x => if x = a then c else 0) = c := by
  unfold s
  rw [sumOn_single _ _ _ (List.nodup_finRange n)]
  simp [List.mem_finRange]

theorem s_swap (f : Fin n → Fin m → Q) :
    s (fun x => s (f x)) = s (fun y => s (fun x => f x y)) := sumOn_swap _ _ _

def mass (a : Profile n) : Q := s a
def tv (a b : Profile n) : Q := s (fun x => (a x - b x).abs)
def nonneg (a : Profile n) : Prop := ∀ x, 0 ≤ a x

def meet (a b : Profile n) : Profile n := fun x => if a x ≤ b x then a x else b x
def join (a b : Profile n) : Profile n := fun x => if a x ≤ b x then b x else a x

def diag (a : Profile n) : Matrix n := fun x y => if y = x then a x else 0
def col (P : Matrix n) : Profile n := fun y => s (fun x => P x y)

def row (P : Matrix n) (x : Fin n) : Q := s (P x)

theorem row_diag (a : Profile n) (x : Fin n) : row (diag a) x = a x := s_single _ _

theorem col_diag (a : Profile n) (y : Fin n) : col (diag a) y = a y := by
  unfold col
  rw [s_congr _ (fun x => if x = y then a y else 0), s_single]
  intro x; by_cases h : x = y
  · subst x; simp [diag]
  · simp [diag, h, Ne.symm h]

theorem abs_tri (a b : Q) : (a+b).abs ≤ a.abs + b.abs := by
  by_cases ha : 0 ≤ a <;> by_cases hb : 0 ≤ b <;> by_cases hc : 0 ≤ a+b
  all_goals
    have ha' : 0 ≤ a ∨ a ≤ 0 := by grind
    have hb' : 0 ≤ b ∨ b ≤ 0 := by grind
    have hc' : 0 ≤ a+b ∨ a+b ≤ 0 := by grind
    first
    | rw [Rat.abs_of_nonneg ha, Rat.abs_of_nonneg hb, Rat.abs_of_nonneg hc]; grind
    | rw [Rat.abs_of_nonneg ha, Rat.abs_of_nonneg hb, Rat.abs_of_nonpos (by grind : a+b ≤ 0)]; grind
    | rw [Rat.abs_of_nonneg ha, Rat.abs_of_nonpos (by grind : b ≤ 0), Rat.abs_of_nonneg hc]; grind
    | rw [Rat.abs_of_nonneg ha, Rat.abs_of_nonpos (by grind : b ≤ 0), Rat.abs_of_nonpos (by grind : a+b ≤ 0)]; grind
    | rw [Rat.abs_of_nonpos (by grind : a ≤ 0), Rat.abs_of_nonneg hb, Rat.abs_of_nonneg hc]; grind
    | rw [Rat.abs_of_nonpos (by grind : a ≤ 0), Rat.abs_of_nonneg hb, Rat.abs_of_nonpos (by grind : a+b ≤ 0)]; grind
    | rw [Rat.abs_of_nonpos (by grind : a ≤ 0), Rat.abs_of_nonpos (by grind : b ≤ 0), Rat.abs_of_nonneg hc]; grind
    | rw [Rat.abs_of_nonpos (by grind : a ≤ 0), Rat.abs_of_nonpos (by grind : b ≤ 0), Rat.abs_of_nonpos (by grind : a+b ≤ 0)]; grind

theorem abs_sub_bound (a b : Q) (ha : 0 ≤ a) (hb : 0 ≤ b) : (a-b).abs ≤ a+b := by
  by_cases h : 0 ≤ a-b
  · rw [Rat.abs_of_nonneg h]; grind
  · rw [Rat.abs_of_nonpos (by grind : a-b ≤ 0)]; grind

theorem tv_triangle (a b c : Profile n) : tv a c ≤ tv a b + tv b c := by
  unfold tv; rw [← s_add]
  apply s_le; intro x
  have h := abs_tri (a x-b x) (b x-c x)
  have he : a x-b x + (b x-c x) = a x-c x := by grind
  rwa [he] at h

theorem tv_symm (a b : Profile n) : tv a b = tv b a := by
  unfold tv; apply s_congr; intro x
  by_cases h : a x ≤ b x
  · rw [Rat.abs_of_nonpos (by grind : a x-b x ≤ 0), Rat.abs_of_nonneg (by grind : 0 ≤ b x-a x)]; grind
  · rw [Rat.abs_of_nonneg (by grind : 0 ≤ a x-b x), Rat.abs_of_nonpos (by grind : b x-a x ≤ 0)]; grind

theorem meet_cost (a b : Profile n) :
    s (fun x => a x - meet a b x) + s (fun x => b x - meet a b x) = tv a b := by
  unfold tv; rw [← s_add]; apply s_congr; intro x
  unfold meet
  by_cases h : a x ≤ b x
  · rw [if_pos h, Rat.abs_of_nonpos (by grind : a x-b x ≤ 0)]; grind
  · rw [if_neg h, Rat.abs_of_nonneg (by grind : 0 ≤ a x-b x)]; grind

theorem join_cost (a b : Profile n) :
    s (fun x => join a b x - a x) + s (fun x => join a b x - b x) = tv a b := by
  unfold tv; rw [← s_add]; apply s_congr; intro x
  unfold join
  by_cases h : a x ≤ b x
  · rw [if_pos h, Rat.abs_of_nonpos (by grind : a x-b x ≤ 0)]; grind
  · rw [if_neg h, Rat.abs_of_nonneg (by grind : 0 ≤ a x-b x)]; grind

structure Expansion (pos : Fin n → Fin d → Q) (allowed : Fin n → Fin n → Prop)
    (a b : Profile n) where
  flow : Matrix n
  positive : ∀ x y, 0 ≤ flow x y
  rows : ∀ x, row flow x = a x
  cols : ∀ y, col flow y = b y
  moment : ∀ x k, s (fun y => flow x y * (pos y k - pos x k)) = 0
  support : ∀ x y, ¬ allowed x y → flow x y = 0

-- A martingale expansion can be augmented by any nonnegative identity mass.
def augment (pos : Fin n → Fin d → Q) (allowed : Fin n → Fin n → Prop)
    (refl : ∀ x, allowed x x) {a b : Profile n}
    (E : Expansion pos allowed a b) (u : Profile n) (hu : nonneg u) :
    Expansion pos allowed (fun x => a x + u x) (fun x => b x + u x) where
  flow := fun x y => E.flow x y + diag u x y
  positive := by intro x y; have h := E.positive x y; have h' := hu x; unfold diag; split <;> grind
  rows := by intro x; unfold row; rw [s_add]; change row E.flow x + row (diag u) x = _; rw [E.rows, row_diag]
  cols := by intro y; unfold col; rw [s_add]; change col E.flow y + col (diag u) y = _; rw [E.cols, col_diag]
  moment := by
    intro x k
    rw [s_congr _ (fun y => E.flow x y * (pos y k-pos x k) + diag u x y * (pos y k-pos x k)), s_add, E.moment]
    · rw [s_congr _ (fun _ => 0), s_zero]; grind
      intro y; unfold diag; split
      · rename_i h; subst y; grind
      · grind
    · intro y; grind
  support := by
    intro x y h
    rw [E.support x y h]
    unfold diag
    split
    · rename_i e; subst y; exact False.elim (h (refl x))
    · grind

-- Pointwise row-restriction ratio, including zero input rows.
def ratio (a c : Profile n) (x : Fin n) : Q := if a x = 0 then 0 else meet a c x / a x

theorem ratio_mul (a c : Profile n) (ha : nonneg a) (hc : nonneg c) (x : Fin n) :
    ratio a c x * a x = meet a c x := by
  unfold ratio
  by_cases h : a x = 0
  · have hc' := hc x
    rw [if_pos h, h]; unfold meet; split <;> grind
  · rw [if_neg h, Rat.div_mul_cancel h]

theorem ratio_bounds (a c : Profile n) (ha : nonneg a) (hc : nonneg c) (x : Fin n) :
    0 ≤ ratio a c x ∧ ratio a c x ≤ 1 := by
  have ha' := ha x; have hc' := hc x
  have he := ratio_mul a c ha hc x
  by_cases h : a x = 0
  · simp [ratio, h] <;> grind
  · have hp : 0 < a x := by grind
    have hm : 0 ≤ meet a c x ∧ meet a c x ≤ a x := by unfold meet; split <;> grind
    constructor
    · apply Rat.le_of_mul_le_mul_right (c := a x) _ hp
      rw [he]; simpa using hm.1
    · apply Rat.le_of_mul_le_mul_right (c := a x) _ hp
      rw [he]; simpa using hm.2

-- Change the input from a to c: keep a∧c of every row, and send excess c-a by identity.
def restrictFlow (a c : Profile n) (P : Matrix n) : Matrix n :=
  fun x y => ratio a c x * P x y + diag (fun x => c x - meet a c x) x y

def restrictOut (a c : Profile n) (P : Matrix n) : Profile n := col (restrictFlow a c P)

def restrictExpansion (pos : Fin n → Fin d → Q) (allowed : Fin n → Fin n → Prop)
    (refl : ∀ x, allowed x x) {a b c : Profile n}
    (ha : nonneg a) (hc : nonneg c) (E : Expansion pos allowed a b) :
    Expansion pos allowed c (restrictOut a c E.flow) where
  flow := restrictFlow a c E.flow
  positive := by
    intro x y; have hr := ratio_bounds a c ha hc x; have hp := E.positive x y
    have hm : 0 ≤ c x - meet a c x := by unfold meet; split <;> grind
    have hprod := Rat.mul_nonneg hr.1 hp
    unfold restrictFlow diag; split <;> grind
  rows := by
    intro x; unfold restrictFlow row; rw [s_add, s_scale]
    change ratio a c x * row E.flow x + row (diag (fun x => c x-meet a c x)) x = _
    rw [E.rows, row_diag, ratio_mul a c ha hc x]; grind
  cols := by intro y; rfl
  moment := by
    intro x k
    unfold restrictFlow
    rw [s_congr _ (fun y => ratio a c x * (E.flow x y * (pos y k-pos x k)) + diag (fun x => c x-meet a c x) x y * (pos y k-pos x k)), s_add, s_scale, E.moment]
    · rw [s_congr _ (fun _ => 0), s_zero]; grind
      intro y; unfold diag; split
      · rename_i h; subst y; grind
      · grind
    · intro y; grind
  support := by
    intro x y h; unfold restrictFlow; rw [E.support x y h]; unfold diag; split
    · rename_i e; subst y; exact False.elim (h (refl x))
    · grind

-- The output cost of this operation is no more than the input TV discrepancy.
theorem restrict_tv (pos : Fin n → Fin d → Q) (allowed : Fin n → Fin n → Prop)
    {a b c : Profile n} (ha : nonneg a) (hc : nonneg c) (E : Expansion pos allowed a b) :
    tv (restrictOut a c E.flow) b ≤ tv a c := by
  let removed : Matrix n := fun x y => (1-ratio a c x) * E.flow x y
  let added : Profile n := fun x => c x-meet a c x
  have hr : ∀ x y, 0 ≤ removed x y := by
    intro x y; have h := ratio_bounds a c ha hc x; have hp := E.positive x y
    exact Rat.mul_nonneg (by grind : 0 ≤ 1 - ratio a c x) hp
  have had : ∀ x, 0 ≤ added x := by intro x; unfold added meet; split <;> grind
  have hc' : ∀ y, 0 ≤ col removed y := by
    intro y; unfold col; rw [← s_zero (n:=n)]; exact s_le _ _ (fun x => hr x y)
  have hout : ∀ y, restrictOut a c E.flow y - b y = added y - col removed y := by
    intro y; unfold restrictOut col restrictFlow; rw [s_add]
    change s (fun x => ratio a c x * E.flow x y) + col (diag added) y - b y = _
    rw [col_diag, ← E.cols y]
    have he : col E.flow y = s (fun x => ratio a c x * E.flow x y) + col removed y := by
      unfold col; rw [← s_add]; apply s_congr; intro x; unfold removed; grind
    rw [he]
    change (s (fun x => ratio a c x * E.flow x y)) + added y -
      ((s (fun x => ratio a c x * E.flow x y)) + col removed y) = added y - col removed y
    grind
  have hmass : s (col removed) = s (fun x => a x-meet a c x) := by
    unfold col; rw [s_swap]; apply s_congr; intro x
    change s (fun y => (1-ratio a c x) * E.flow x y) = _
    rw [s_scale]; change (1-ratio a c x) * row E.flow x = _
    rw [E.rows]; have h := ratio_mul a c ha hc x; grind
  calc
    tv (restrictOut a c E.flow) b = s (fun y => (added y-col removed y).abs) := by
      unfold tv; apply s_congr; intro y; rw [hout]
    _ ≤ s (fun y => added y+col removed y) := s_le _ _ (fun y => abs_sub_bound _ _ (had y) (hc' y))
    _ = tv a c := by rw [s_add, hmass]; unfold added; rw [Rat.add_comm, meet_cost]

-- Fixed-radius finite rational distance equivalence, in threshold form.
-- The graph 'allowed' may be any reflexive relation, e.g. distance ≤ R.
theorem distance_threshold (pos : Fin n → Fin d → Q) (allowed : Fin n → Fin n → Prop)
    (refl : ∀ x, allowed x x) (a b : Profile n) (ha : nonneg a) (hb : nonneg b) (eps : Q) :
    (∃ a' b' z : Profile n, nonneg a' ∧ nonneg b' ∧
      Nonempty (Expansion pos allowed a' z) ∧ Nonempty (Expansion pos allowed b' z) ∧
      tv a a' + tv b b' ≤ eps) ↔
    (∃ u v : Profile n, Nonempty (Expansion pos allowed a u) ∧
      Nonempty (Expansion pos allowed b v) ∧ tv u v ≤ eps) := by
  constructor
  · rintro ⟨a', b', z, ha', hb', ⟨EA⟩, ⟨EB⟩, he⟩
    let u := restrictOut a' a EA.flow
    let v := restrictOut b' b EB.flow
    refine ⟨u, v, ⟨restrictExpansion pos allowed refl ha' ha EA⟩, ⟨restrictExpansion pos allowed refl hb' hb EB⟩, ?_⟩
    have h1 := restrict_tv pos allowed ha' ha EA
    have h2 := restrict_tv pos allowed hb' hb EB
    change tv u z ≤ tv a' a at h1
    change tv v z ≤ tv b' b at h2
    rw [tv_symm a' a] at h1
    rw [tv_symm v z, tv_symm b' b] at h2
    have h3 := tv_triangle u z v
    grind
  · rintro ⟨u, v, ⟨EA⟩, ⟨EB⟩, he⟩
    let z := join u v
    let A : Profile n := fun x => z x-u x
    let B : Profile n := fun x => z x-v x
    have hA : nonneg A := by intro x; unfold A z join; split <;> grind
    have hB : nonneg B := by intro x; unfold B z join; split <;> grind
    have hAA : nonneg (fun x => a x+A x) := by intro x; have h1 := ha x; have h2 := hA x; grind
    have hBB : nonneg (fun x => b x+B x) := by intro x; have h1 := hb x; have h2 := hB x; grind
    have hzu : (fun x => u x+A x) = z := by funext x; unfold A; grind
    have hzv : (fun x => v x+B x) = z := by funext x; unfold B; grind
    refine ⟨(fun x => a x+A x), (fun x => b x+B x), z, hAA, hBB, ?_, ?_, ?_⟩
    · rw [← hzu]; exact ⟨augment pos allowed refl EA A hA⟩
    · rw [← hzv]; exact ⟨augment pos allowed refl EB B hB⟩
    · have h1 : tv a (fun x => a x+A x) = s A := by
        unfold tv; apply s_congr; intro x
        rw [Rat.abs_of_nonpos (by have h := hA x; grind : a x-(a x+A x) ≤ 0)]; grind
      have h2 : tv b (fun x => b x+B x) = s B := by
        unfold tv; apply s_congr; intro x
        rw [Rat.abs_of_nonpos (by have h := hB x; grind : b x-(b x+B x) ≤ 0)]; grind
      rw [h1, h2]; change s (fun x => join u v x-u x) + s (fun x => join u v x-v x) ≤ eps
      rwa [join_cost]

#print axioms augment
#print axioms restrictExpansion
#print axioms restrict_tv
#print axioms distance_threshold
end FiniteBalanced30
