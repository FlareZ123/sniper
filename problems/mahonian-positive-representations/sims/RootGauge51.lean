import Std

namespace RootGauge51

/-- The nonnegative two-window MAK table. -/
def bit (p : Prop) [Decidable p] : Int := if p then 1 else 0
def K (a b u v : Int) : Int := bit (a > b ∧ a > v) + bit (u > v ∧ a < v)
def G (s x u v : Int) : Int := if x = s then 0 else K s x u v
def KL (s a b u v : Int) : Int := K a b u v + G s a u v - G s b u v

theorem K_bounds (a b u v : Int) : 0 ≤ K a b u v ∧ K a b u v ≤ 1 := by
  unfold K bit
  split <;> split <;> omega

theorem G_nonneg (s x u v : Int) : 0 ≤ G s x u v := by
  unfold G
  split
  · omega
  · exact (K_bounds s x u v).1

theorem left_nonneg (s a b u v : Int) (_hsv : s ≠ v) : 0 ≤ KL s a b u v := by
  unfold KL G K bit
  split <;> split <;> repeat' first | split | omega

theorem left_zero (s b u v : Int) (hsb : s ≠ b) : KL s s b u v = 0 := by
  simp [KL, G, Ne.symm hsb]

/-- Explicit shortest distance candidates, after the left-root gauge. -/
def DD (a t x : Int) : Int := if x = t then 0 else bit (t < a) + bit (a < t ∧ t < x)
def DU (a s t x : Int) : Int := if x = t then 0 else bit (t < s) + bit (t < x ∧ a < t)
def DC (a s t x : Int) : Int := if x = t then 0 else bit (s < t ∧ t < a)

def KD (a u v : Int) : Int := if v < a then 1 else bit (u > v)
def KU (a s u v : Int) : Int := bit (v < s) + bit (u > v ∧ a < v)
def KC (a s u v : Int) : Int := if v < s then 0 else if v < a then 1 else bit (u > v)

theorem descent_distance (a t u v : Int) (_hat : a ≠ t) (_hav : a ≠ v) :
    DD a t u ≤ KD a u v + DD a t v := by
  unfold DD KD bit
  repeat' first | split | omega

theorem upcross_distance (a s t u v : Int) (has : a < s) (_hat : a ≠ t) (_hst : s ≠ t)
    (_hav : a ≠ v) (_hsv : s ≠ v) : DU a s t u ≤ KU a s u v + DU a s t v := by
  unfold DU KU bit
  repeat' first | split | omega

theorem downcross_distance (a s t u v : Int) (_hsa : s < a) (_hat : a ≠ t) (_hst : s ≠ t)
    (_hav : a ≠ v) (_hsv : s ≠ v) : DC a s t u ≤ KC a s u v + DC a s t v := by
  unfold DC KC bit
  repeat' first | split | omega

/-- All four chambers, using the same potential as the executable formula. -/
def D (s a b t x : Int) : Int :=
  if a = s ∨ x = t then 0
  else if a < s ∧ s < b then DU a s t x
  else if b < s ∧ s < a then DC a s t x
  else if b < a then DD a t x else 0

def KR (s t a b u v : Int) : Int := KL s a b u v + D s a b t v - D s a b t u

theorem KL_descent (s a b u v : Int) (_ha : a ≠ s) (_hb : b ≠ s)
    (_hu : u ≠ s) (_hv : v ≠ s) (_hav : a ≠ v)
    (_hab : b < a) (_hn : ¬ (b < s ∧ s < a)) : KL s a b u v = KD a u v := by
  unfold KL G K KD bit
  repeat' first | split | omega

theorem KL_upcross (s a b u v : Int) (_h : a < s ∧ s < b)
    (_hv : v ≠ s) : KL s a b u v = KU a s u v := by
  unfold KL G K KU bit
  repeat' first | split | omega

theorem KL_downcross (s a b u v : Int) (_h : b < s ∧ s < a)
    (_hv : v ≠ s) (_hav : a ≠ v) : KL s a b u v = KC a s u v := by
  unfold KL G K KC bit
  repeat' first | split | omega

theorem right_nonneg (s t a b u v : Int) (_hbs : b ≠ s) (_hvs : v ≠ s) (_hus : u ≠ s)
    (_hva : v ≠ a) (_hta : t ≠ a) (_hts : t ≠ s) : 0 ≤ KR s t a b u v := by
  unfold KR
  by_cases ha : a = s
  · subst a
    rw [left_zero s b u v (Ne.symm _hbs)]
    simp [D]
  · by_cases hup : a < s ∧ s < b
    · rw [KL_upcross s a b u v hup _hvs]
      have e : ∀ x, D s a b t x = DU a s t x := by
        intro x
        by_cases hx : x = t <;> simp [D, DU, ha, hx, hup]
      rw [e u, e v]
      have h := upcross_distance a s t u v hup.1 (Ne.symm _hta) (Ne.symm _hts) (Ne.symm _hva) (Ne.symm _hvs)
      omega
    · by_cases hdn : b < s ∧ s < a
      · rw [KL_downcross s a b u v hdn _hvs (Ne.symm _hva)]
        have e : ∀ x, D s a b t x = DC a s t x := by
          intro x
          by_cases hx : x = t <;> simp [D, DC, ha, hx, hup, hdn]
        rw [e u, e v]
        have h := downcross_distance a s t u v hdn.2 (Ne.symm _hta) (Ne.symm _hts) (Ne.symm _hva) (Ne.symm _hvs)
        omega
      · by_cases hdes : b < a
        · rw [KL_descent s a b u v ha _hbs _hus _hvs (Ne.symm _hva) hdes hdn]
          have e : ∀ x, D s a b t x = DD a t x := by
            intro x
            by_cases hx : x = t <;> simp [D, DD, ha, hx, hup, hdn, hdes]
          rw [e u, e v]
          have h := descent_distance a t u v (Ne.symm _hta) (Ne.symm _hva)
          omega
        · have e : ∀ x, D s a b t x = 0 := by intro x; simp [D, hup, hdn, hdes]
          rw [e u, e v]
          have h := left_nonneg s a b u v (Ne.symm _hvs)
          omega

/-- Exact telescope of any finite weighted path. -/
def pathCost {α : Type} (C : α → α → Int) (s : α) : List α → Int
  | [] => 0
  | x :: xs => C s x + pathCost C x xs

def endpoint {α : Type} (s : α) : List α → α
  | [] => s
  | x :: xs => endpoint x xs

theorem path_reweight {α : Type} (C : α → α → Int) (p : α → Int) (s : α) (xs : List α) :
    pathCost (fun x y => C x y + p y - p x) s xs = pathCost C s xs + p (endpoint s xs) - p s := by
  induction xs generalizing s with
  | nil => simp [pathCost, endpoint]
  | cons x xs ih => simp only [pathCost, endpoint, ih]; omega

theorem path_nonneg {α : Type} (C : α → α → Int) (hC : ∀ a b, 0 ≤ C a b) (s : α) (xs : List α) :
    0 ≤ pathCost C s xs := by
  induction xs generalizing s with
  | nil => simp [pathCost]
  | cons x xs ih => simp only [pathCost]; have h := hC s x; have h' := ih x; omega

theorem potential_path_bound {α : Type} (C : α → α → Int) (p : α → Int)
    (h : ∀ a b, p a ≤ C a b + p b) (s : α) (xs : List α) :
    p s ≤ pathCost C s xs + p (endpoint s xs) := by
  have hn := path_nonneg (fun a b => C a b + p b - p a) (by intro a b; have h' := h a b; omega) s xs
  rw [path_reweight] at hn
  omega

end RootGauge51
