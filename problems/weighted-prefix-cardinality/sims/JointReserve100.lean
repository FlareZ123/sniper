import Std

set_option warningAsError true
set_option linter.unusedSimpArgs false

namespace JointReserve100

-- A free stock at one depth is represented by its distinct literal words.
abbrev Word := List Bool

def rank (w : Word) : Nat := (w.filter id).length

def wt (w : Word) : Nat := 2 ^ rank w

def mass (ws : List Word) : Nat := (ws.map wt).sum

def aPath (n : Nat) : Word := List.replicate n true

def bPath (n : Nat) : Word := List.replicate n false

@[simp] theorem rank_aPath (n : Nat) : rank (aPath n) = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [aPath, rank, List.replicate_succ, ih, rank, aPath] at *

@[simp] theorem rank_bPath (n : Nat) : rank (bPath n) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [bPath, rank, List.replicate_succ] at *

@[simp] theorem wt_aPath (n : Nat) : wt (aPath n) = 2^n := by simp [wt]
@[simp] theorem wt_bPath (n : Nat) : wt (bPath n) = 1 := by simp [wt]

theorem wt_positive (w : Word) : 0 < wt w := by
  simp [wt, Nat.pow_pos]

theorem mass_append (xs ys : List Word) : mass (xs ++ ys) = mass xs + mass ys := by
  simp [mass, List.sum_append]

theorem mass_pos_of_mem {xs : List Word} {w : Word} (hw : w ∈ xs) : 0 < mass xs := by
  induction xs with
  | nil => simp at hw
  | cons x xs ih =>
    simp [mass]
    have hp := wt_positive x
    omega

theorem mass_bound (xs : List Word) (M : Nat) (h : ∀ w ∈ xs, wt w ≤ M) :
    mass xs ≤ xs.length * M := by
  induction xs with
  | nil => simp [mass]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun w hw => h w (by simp [hw]))
    simp [mass] at ht ⊢
    rw [Nat.add_mul, Nat.one_mul]
    omega

theorem rank_append (u v : Word) : rank (u ++ v) = rank u + rank v := by
  simp [rank, List.filter_append]

theorem rank_le_length (w : Word) : rank w ≤ w.length := by
  exact List.length_filter_le _ _

theorem low_weight_cap (h j : Nat) (w : Word)
    (hl : w.length = j) (hp : ∃ v, w = bPath h ++ v) : wt w ≤ 2^(j-h) := by
  obtain ⟨v, rfl⟩ := hp
  have hv : h + v.length = j := by simpa [bPath] using hl
  have hr := rank_le_length v
  have hrv : rank v ≤ j-h := by omega
  simp [wt, rank_append]
  exact Nat.pow_le_pow_right (by decide) hrv

-- Distinct positive tokens of total exactly the two spine weights have no extras.
theorem mass_ge_mem {xs : List Word} {u : Word} (hu : u ∈ xs) : wt u ≤ mass xs := by
  induction xs with
  | nil => simp at hu
  | cons x xs ih =>
    rcases List.mem_cons.mp hu with eq | hm
    · subst x; simp [mass]
    · have h := ih hm; simp [mass] at *; omega

theorem mass_ge_pair {xs : List Word} {u v : Word}
    (hne : u ≠ v) (hu : u ∈ xs) (hv : v ∈ xs) : wt u + wt v ≤ mass xs := by
  induction xs with
  | nil => simp at hu
  | cons x xs ih =>
    by_cases hxu : x = u
    · subst x
      have hm := mass_ge_mem ((List.mem_cons.mp hv).resolve_left (Ne.symm hne))
      simp [mass] at *; omega
    · by_cases hxv : x = v
      · subst x
        have hm := mass_ge_mem ((List.mem_cons.mp hu).resolve_left hne)
        simp [mass] at *; omega
      · have hm := ih ((List.mem_cons.mp hu).resolve_left (Ne.symm hxu))
          ((List.mem_cons.mp hv).resolve_left (Ne.symm hxv))
        simp [mass] at *; omega

theorem mass_ge_triple {xs : List Word} {u v w : Word}
    (huv : u ≠ v) (huw : u ≠ w) (hvw : v ≠ w)
    (hu : u ∈ xs) (hv : v ∈ xs) (hw : w ∈ xs) : wt u + wt v + wt w ≤ mass xs := by
  induction xs with
  | nil => simp at hu
  | cons x xs ih =>
    by_cases hxu : x = u
    · subst x
      have hm := mass_ge_pair hvw ((List.mem_cons.mp hv).resolve_left (Ne.symm huv))
        ((List.mem_cons.mp hw).resolve_left (Ne.symm huw))
      simp [mass] at *; omega
    · by_cases hxv : x = v
      · subst x
        have hm := mass_ge_pair huw ((List.mem_cons.mp hu).resolve_left huv)
          ((List.mem_cons.mp hw).resolve_left (Ne.symm hvw))
        simp [mass] at *; omega
      · by_cases hxw : x = w
        · subst x
          have hm := mass_ge_pair huv ((List.mem_cons.mp hu).resolve_left huw)
            ((List.mem_cons.mp hv).resolve_left hvw)
          simp [mass] at *; omega
        · have hm := ih ((List.mem_cons.mp hu).resolve_left (Ne.symm hxu))
            ((List.mem_cons.mp hv).resolve_left (Ne.symm hxv))
            ((List.mem_cons.mp hw).resolve_left (Ne.symm hxw))
          simp [mass] at *; omega

theorem exact_two_tokens (xs : List Word) (u v : Word)
    (hne : u ≠ v) (hu : u ∈ xs) (hv : v ∈ xs)
    (hm : mass xs = wt u + wt v) : ∀ w ∈ xs, w = u ∨ w = v := by
  intro w hw
  by_cases hwu : w = u
  · exact Or.inl hwu
  · by_cases hwv : w = v
    · exact Or.inr hwv
    · have h3 := mass_ge_triple hne (Ne.symm hwu) (Ne.symm hwv) hu hv hw
      have hp := wt_positive w
      omega

@[simp] theorem mass_cons (x : Word) (xs : List Word) :
    mass (x :: xs) = wt x + mass xs := rfl

@[simp] theorem mass_nil : mass [] = 0 := rfl

theorem mass_perm {xs ys : List Word} (p : xs.Perm ys) : mass xs = mass ys := by
  induction p with
  | nil => rfl
  | cons x p ih => simp [ih]
  | swap x y l => simp [Nat.add_comm, Nat.add_left_comm, Nat.add_assoc]
  | trans p q hp hq => exact hp.trans hq

theorem replicate_append_one (b : Bool) (n : Nat) :
    List.replicate n b ++ [b] = List.replicate (n+1) b := by
  induction n with
  | zero => rfl
  | succ n ih => simp [List.replicate_succ, ih]

theorem aPath_succ (n : Nat) : aPath (n+1) = aPath n ++ [true] :=
  (replicate_append_one true n).symm

theorem bPath_succ (n : Nat) : bPath (n+1) = bPath n ++ [false] :=
  (replicate_append_one false n).symm

@[simp] theorem length_aPath (n : Nat) : (aPath n).length = n := by simp [aPath]
@[simp] theorem length_bPath (n : Nat) : (bPath n).length = n := by simp [bPath]

theorem ab_ne (n : Nat) (hn : 0<n) : aPath n ≠ bPath n := by
  intro e
  have t := congrArg rank e
  simp at t
  omega

@[simp] theorem wt_extend_b (w : Word) : wt (w ++ [false]) = wt w := by
  simp [wt, rank_append, rank]

@[simp] theorem wt_extend_a (w : Word) : wt (w ++ [true]) = 2*wt w := by
  simp [wt, rank_append, rank, Nat.pow_succ, Nat.mul_comm]

def expand (F : List Word) : List Word := F.flatMap (fun w => [w ++ [false], w ++ [true]])

theorem mass_expand (F : List Word) : mass (expand F) = 3*mass F := by
  induction F with
  | nil => rfl
  | cons w F ih =>
    change mass ([w ++ [false], w ++ [true]] ++ expand F) = _
    rw [mass_append, ih]
    simp
    omega

def profile (h j : Nat) : Nat :=
  if j ≤ 1 then 0 else if j ≤ h then 2^(j-1)+2
  else if j < 3*h then 2^(j-1) else 3*2^(j-1)

structure Realization (h : Nat) where
  free : Nat → List Word
  selected : Nat → List Word
  root : free 0 = [[]]
  step : ∀ j, j < 3*h → (free (j+1) ++ selected (j+1)).Perm (expand (free j))
  target : ∀ j, 0 < j → j ≤ 3*h → mass (selected j) = profile h j
  freeLength : ∀ j, j ≤ 3*h → ∀ w ∈ free j, w.length = j
  selLength : ∀ j, j ≤ 3*h → ∀ w ∈ selected j, w.length = j
  selNodup : ∀ j, j ≤ 3*h → (selected j).Nodup
  disjoint : ∀ j, j ≤ 3*h → ∀ w ∈ free j, w ∉ selected j

theorem Realization.mass_step {h : Nat} (R : Realization h) (j : Nat) (hj : j < 3*h) :
    mass (R.free (j+1)) + mass (R.selected (j+1)) = 3*mass (R.free j) := by
  have t := mass_perm (R.step j hj)
  rw [mass_append, mass_expand] at t
  exact t

theorem Realization.head_mass {h : Nat} (R : Realization h) (hh : 2 ≤ h) :
    ∀ j, 0 < j → j ≤ h → mass (R.free j) = 2^j + 1 := by
  intro j
  induction j with
  | zero => omega
  | succ j ih =>
    intro jp jh
    have jt : j < 3*h := by omega
    have target := R.target (j+1) (by omega) (by omega)
    have st := R.mass_step j jt
    by_cases jz : j = 0
    · subst j
      simp [profile, R.root, mass, wt, rank] at target st ⊢
      omega
    · have prev := ih (by omega) (by omega)
      have pn : ¬ j+1 ≤ 1 := by omega
      simp [profile, pn, jh] at target
      rw [Nat.pow_succ]
      omega

theorem rank_zero_eq_bPath (w : Word) (hz : rank w = 0) : w = bPath w.length := by
  induction w with
  | nil => rfl
  | cons x w ih =>
    cases x
    · have z : rank w = 0 := by simpa [rank] using hz
      simp only [List.length_cons, bPath, List.replicate_succ]
      exact congrArg (List.cons false) (ih z)
    · simp [rank] at hz

theorem wt_even_unless_bPath (w : Word) (j : Nat) (hl : w.length = j)
    (hne : w ≠ bPath j) : wt w % 2 = 0 := by
  have hp : 0 < rank w := by
    by_cases hz : rank w = 0
    · exact False.elim (hne (hl ▸ rank_zero_eq_bPath w hz))
    · omega
  obtain ⟨k, hk⟩ : ∃ k, rank w = k+1 := ⟨rank w-1, by omega⟩
  simp [wt, hk, Nat.pow_succ]

theorem mass_parity (xs : List Word) (j : Nat) (hl : ∀ w ∈ xs, w.length = j)
    (hn : xs.Nodup) : mass xs % 2 = if bPath j ∈ xs then 1 else 0 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hnod := List.nodup_cons.mp hn
    have ht := ih (fun w hw => hl w (by simp [hw])) hnod.2
    by_cases hx : x = bPath j
    · subst x
      simp [hnod.1] at ht ⊢
      omega
    · have he := wt_even_unless_bPath x j (hl x (by simp)) hx
      simp [Ne.symm hx]
      by_cases hm : bPath j ∈ xs <;> simp [hm] at ht ⊢ <;> omega

theorem profile_even (h j : Nat) : profile h j % 2 = 0 := by
  unfold profile
  split
  · decide
  · rename_i h1
    have hh : j-1 = j-2+1 := by omega
    rw [hh, Nat.pow_succ]
    split
    · omega
    · split
      · omega
      · rw [← Nat.mul_assoc, Nat.mul_comm (3 * 2^(j-2)) 2]; omega

theorem Realization.b_free {h : Nat} (R : Realization h) :
    ∀ j, j ≤ 3*h → bPath j ∈ R.free j := by
  intro j
  induction j with
  | zero => intro _; simp [R.root, bPath]
  | succ j ih =>
    intro hj
    have prev := ih (by omega)
    have inExp : bPath (j+1) ∈ expand (R.free j) := by
      apply List.mem_flatMap.mpr
      exact ⟨bPath j, prev, by simp [bPath_succ]⟩
    have hh := List.mem_append.mp ((R.step j (by omega)).mem_iff.mpr inExp)
    rcases hh with hF | hS
    · exact hF
    · have p := mass_parity (R.selected (j+1)) (j+1) (R.selLength (j+1) hj) (R.selNodup (j+1) hj)
      simp [hS, R.target (j+1) (by omega) hj, profile_even] at p

theorem Realization.a_parent {h : Nat} (R : Realization h) (j : Nat) (hj : j < 3*h)
    (ha : aPath (j+1) ∈ R.free (j+1)) : aPath j ∈ R.free j := by
  have he := (R.step j hj).mem_iff.mp (List.mem_append.mpr (Or.inl ha))
  obtain ⟨w, hw, hc⟩ := List.mem_flatMap.mp he
  have hl := R.freeLength j (by omega) w hw
  rw [aPath_succ] at hc
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hc
  have eq : w = aPath j := by
    rcases hc with e | e
    · exact (List.append_inj e.symm (by simpa using hl)).1
    · exact (List.append_inj e.symm (by simpa using hl)).1
  simpa [eq] using hw

theorem Realization.a_ancestors {h : Nat} (R : Realization h) :
    ∀ k, k ≤ 3*h → aPath k ∈ R.free k → ∀ j, j ≤ k → aPath j ∈ R.free j := by
  intro k
  induction k with
  | zero =>
    intro hk ha j hj
    have e : j = 0 := by omega
    simpa [e] using ha
  | succ k ih =>
    intro hk ha j hj
    by_cases eq : j = k+1
    · simpa [eq] using ha
    · exact ih (by omega) (R.a_parent k (by omega) ha) j (by omega)

def OnlyHigh (h j : Nat) (F : List Word) : Prop :=
  ∀ w ∈ F, w = aPath j ∨ ∃ v, w = bPath h ++ v

def sibling (j : Nat) : Word := aPath j ++ [false]

@[simp] theorem wt_sibling (j : Nat) : wt (sibling j) = 2^j := by simp [sibling]

theorem expanded_cases {h j : Nat} {F : List Word} (hf : OnlyHigh h j F) :
    ∀ w ∈ expand F, w = aPath (j+1) ∨ w = sibling j ∨ ∃ v, w = bPath h ++ v := by
  intro w hw
  obtain ⟨u, hu, hc⟩ := List.mem_flatMap.mp hw
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hc
  rcases hf u hu with e | ⟨v,e⟩
  · subst u
    rcases hc with hw | hw
    · exact Or.inr (Or.inl hw)
    · exact Or.inl (by simpa [aPath_succ] using hw)
  · subst u
    rcases hc with hw | hw
    · exact Or.inr (Or.inr ⟨v ++ [false], by simpa [List.append_assoc] using hw⟩)
    · exact Or.inr (Or.inr ⟨v ++ [true], by simpa [List.append_assoc] using hw⟩)

theorem mass_exception_bound (xs : List Word) (s : Word) (cap : Nat)
    (hn : xs.Nodup) (hcap : ∀ w ∈ xs, w ≠ s → wt w ≤ cap) :
    mass xs ≤ wt s + xs.length * cap := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have nd := List.nodup_cons.mp hn
    have tail := fun w hw he => hcap w (List.mem_cons_of_mem x hw) he
    by_cases hx : x = s
    · subst x
      have ht := mass_bound xs cap (fun w hw => tail w hw (fun e => nd.1 (e ▸ hw)))
      simp [Nat.add_mul]
      omega
    · have ht := ih nd.2 tail
      have hxcap := hcap x (by simp) hx
      simp [Nat.add_mul]
      omega

theorem Realization.onlyHigh_head {h : Nat} (R : Realization h) (hh : 2 ≤ h)
    (ha : aPath (3*h) ∈ R.free (3*h)) : OnlyHigh h h (R.free h) := by
  have af := R.a_ancestors (3*h) (by omega) ha h (by omega)
  have bf := R.b_free h (by omega)
  have hm := R.head_mass hh h (by omega) (by omega)
  have ht := exact_two_tokens (R.free h) (aPath h) (bPath h) (ab_ne h (by omega)) af bf (by simpa using hm)
  intro w hw
  rcases ht w hw with e | e
  · exact Or.inl e
  · exact Or.inr ⟨[], by simpa using e⟩

theorem Realization.onlyHigh_step {h j : Nat} (R : Realization h) (hh : 2 ≤ h)
    (hj : h ≤ j) (hk : j+1 < 3*h) (ha : aPath (3*h) ∈ R.free (3*h))
    (hf : OnlyHigh h j (R.free j)) (hs : (R.selected (j+1)).length < 2^(h-1)) :
    OnlyHigh h (j+1) (R.free (j+1)) := by
  have af := R.a_ancestors (3*h) (by omega) ha (j+1) (by omega)
  have notA : aPath (j+1) ∉ R.selected (j+1) := R.disjoint (j+1) (by omega) _ af
  have classify := expanded_cases hf
  have hc : ∀ w ∈ R.selected (j+1), w = sibling j ∨ ∃ v, w = bPath h ++ v := by
    intro w hw
    have he := classify w ((R.step j (by omega)).mem_iff.mp (List.mem_append.mpr (Or.inr hw)))
    rcases he with eq | he
    · exact False.elim (notA (eq ▸ hw))
    · exact he
  have target := R.target (j+1) (by omega) (by omega)
  simp [profile, show ¬ j+1 ≤ 1 by omega, show ¬ j+1 ≤ h by omega, hk] at target
  have sib : sibling j ∈ R.selected (j+1) := by
    by_cases hsib : sibling j ∈ R.selected (j+1)
    · exact hsib
    · have bound := mass_bound (R.selected (j+1)) (2^(j+1-h)) (fun w hw =>
          low_weight_cap h (j+1) w (R.selLength (j+1) (by omega) w hw)
            ((hc w hw).resolve_left (fun e => hsib (e ▸ hw))))
      have poweq : 2^j = 2^(h-1) * 2^(j+1-h) := by rw [← Nat.pow_add]; congr 1; omega
      rw [target, poweq] at bound
      have bad := Nat.le_of_mul_le_mul_right bound (Nat.pow_pos (by decide))
      omega
  intro w hw
  have he := classify w ((R.step j (by omega)).mem_iff.mp (List.mem_append.mpr (Or.inl hw)))
  rcases he with eq | eq | low
  · exact Or.inl eq
  · exact False.elim (R.disjoint (j+1) (by omega) w hw (eq ▸ sib))
  · exact Or.inr low

theorem Realization.final_lower {h : Nat} (R : Realization h) (hh : 2 ≤ h)
    (ha : aPath (3*h) ∈ R.free (3*h))
    (hf : OnlyHigh h (3*h-1) (R.free (3*h-1))) :
    2^h ≤ (R.selected (3*h)).length := by
  let j := 3*h-1
  have hj : j+1 = 3*h := by dsimp [j]; omega
  have hk : j < 3*h := by omega
  have notA : aPath (j+1) ∉ R.selected (j+1) := by
    rw [hj]; exact R.disjoint (3*h) (by omega) _ ha
  have classify := expanded_cases hf
  have bound := mass_exception_bound (R.selected (j+1)) (sibling j) (2^(j+1-h))
      (R.selNodup (j+1) (by omega)) (fun w hw hn => by
        have he := classify w ((R.step j hk).mem_iff.mp (List.mem_append.mpr (Or.inr hw)))
        rcases he with e | e | low
        · exact False.elim (notA (e ▸ hw))
        · exact False.elim (hn e)
        · exact low_weight_cap h (j+1) w (R.selLength (j+1) (by omega) w hw) low)
  have target := R.target (j+1) (by omega) (by omega)
  simp [profile, show ¬ j+1 ≤ 1 by omega, show ¬ j+1 ≤ h by omega, show ¬ j+1 < 3*h by omega] at target
  rw [target, wt_sibling] at bound
  have poweq : 2^h * 2^(j+1-h) = 2 * 2^j := by
    rw [← Nat.pow_add, show h+(j+1-h) = j+1 by omega, Nat.pow_succ, Nat.mul_comm]
  have bound2 : 2^h * 2^(j+1-h) ≤ (R.selected (j+1)).length * 2^(j+1-h) := by rw [poweq]; omega
  have res := Nat.le_of_mul_le_mul_right bound2 (Nat.pow_pos (by decide))
  simpa [hj] using res

-- Main theorem: every actual stock realization preserving the pure-a leaf
-- has an exponentially costly short level, even though unrestricted and marker
-- optima separately are small. This is a scalar-profile result, not a UD theorem.
theorem exponential_joint_lower {h : Nat} (R : Realization h) (hh : 2 ≤ h)
    (ha : aPath (3*h) ∈ R.free (3*h)) :
    ∃ j, h < j ∧ j ≤ 3*h ∧ 2^(h-1) ≤ (R.selected j).length := by
  by_cases hex : ∃ j, h < j ∧ j ≤ 3*h ∧ 2^(h-1) ≤ (R.selected j).length
  · exact hex
  · have small : ∀ j, h < j → j ≤ 3*h → (R.selected j).length < 2^(h-1) := by
      intro j hj hk
      by_cases hl : 2^(h-1) ≤ (R.selected j).length
      · exact False.elim (hex ⟨j,hj,hk,hl⟩)
      · omega
    have forward : ∀ t, h+t < 3*h → OnlyHigh h (h+t) (R.free (h+t)) := by
      intro t
      induction t with
      | zero => intro _; simpa using R.onlyHigh_head hh ha
      | succ t ih =>
        intro ht
        have hi := ih (by omega)
        exact R.onlyHigh_step (j := h+t) hh (by omega) (by omega) ha hi (small (h+t+1) (by omega) (by omega))
    have f : OnlyHigh h (3*h-1) (R.free (3*h-1)) := by
      have hh' : h+(3*h-1-h) = 3*h-1 := by omega
      have fr := forward (3*h-1-h) (by omega)
      simpa [hh'] using fr
    have lo := R.final_lower hh ha f
    have sh := small (3*h) (by omega) (by omega)
    have pow : 2^(h-1) ≤ 2^h := Nat.pow_le_pow_right (by decide) (by omega)
    omega

#print axioms exponential_joint_lower

end JointReserve100
