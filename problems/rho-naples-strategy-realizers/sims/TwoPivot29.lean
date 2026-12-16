import Std

namespace TwoPivot29

abbrev Coeff := Nat → Nat → Nat → Nat

def zeroState : Coeff := fun a b c => if a = 0 ∧ b = 0 ∧ c = 0 then 1 else 0

def dl (f : Coeff) : Coeff := fun a b c => match a with | 0 => 0 | a+1 => f a b c
def dm (f : Coeff) : Coeff := fun a b c => match b with | 0 => 0 | b+1 => f a b c
def dr (f : Coeff) : Coeff := fun a b c => match c with | 0 => 0 | c+1 => f a b c

def oa (f : Coeff) : Coeff := fun a b c => dl f a b c + dm f a b c
def ob (f : Coeff) : Coeff := fun a b c => dm f a b c + dr f a b c
def oc (f : Coeff) : Coeff := fun a b c => dl f a b c + dr f a b c

def op (p : Bool) : Coeff → Coeff := if p then oa else ob

def pow (o : Coeff → Coeff) : Nat → Coeff → Coeff
  | 0, f => f
  | n+1, f => o (pow o n f)

def common : Nat → Coeff
  | 0 => zeroState
  | n+1 => oc (common n)

-- Literal count on the three ordered vacancy intervals. True is the left pivot.
-- Once the middle is empty the two pivots have the same neighbors.
def step (p : Bool) (f : Coeff) : Coeff := fun a b c =>
  if b = 0 then oc f a b c else op p f a b c

def run : List Bool → Coeff
  | [] => zeroState
  | p :: w => step p (run w)

def choose : Nat → Nat → Nat
  | 0, k => if k = 0 then 1 else 0
  | _n+1, 0 => 1
  | n+1, k+1 => choose n k + choose n (k+1)

theorem choose_zero (n : Nat) : choose n 0 = 1 := by cases n <;> simp [choose]

theorem choose_too_large (n k : Nat) (h : n < k) : choose n k = 0 := by
  induction n generalizing k with
  | zero => simp [choose]; omega
  | succ n ih => cases k with
    | zero => omega
    | succ k => simp [choose, ih k (by omega), ih (k+1) (by omega)]

theorem common_positive_middle (n a b c : Nat) : common n a (b+1) c = 0 := by
  induction n generalizing a c with
  | zero => simp [common, zeroState]
  | succ n ih => cases a <;> cases c <;> simp [common, oc, dl, dr, ih]

theorem common_empty_middle (n a c : Nat) : common n a 0 c = if a+c=n then choose n a else 0 := by
  induction n generalizing a c with
  | zero => cases a <;> cases c <;> simp [common, zeroState, choose]
  | succ n ih =>
    cases a with
    | zero =>
      cases c with
      | zero => simp [common, oc, dl, dr]
      | succ c => simp [common, oc, dl, dr, ih, choose_zero]
    | succ a =>
      cases c with
      | zero =>
        simp only [common, oc, dl, dr, Nat.add_zero, ih, choose]
        by_cases h : a = n
        · subst n; simp [choose_too_large a (a+1) (by omega)]
        · simp [h]
      | succ c =>
        simp only [common, oc, dl, dr, ih, choose]
        by_cases h : a+c+1=n
        · have h1 : a+(c+1)=n := by omega
          have h2 : a+1+c=n := by omega
          have h3 : a+1+(c+1)=n+1 := by omega
          simp [h1,h2,h3]
        · have h1 : a+(c+1)≠n := by omega
          have h2 : a+1+c≠n := by omega
          have h3 : a+1+(c+1)≠n+1 := by omega
          simp [h1,h2,h3]

theorem run_empty_middle (w : List Bool) (a c : Nat) : run w a 0 c = common w.length a 0 c := by
  induction w generalizing a c with
  | nil => rfl
  | cons p w ih => cases a <;> cases c <;> simp [run, step, oc, dl, dr, ih, common]

theorem oa_ob (f : Coeff) : oa (ob f) = ob (oa f) := by
  funext a b c
  cases a <;> cases b <;> cases c <;> simp [oa, ob, dl, dm, dr] <;> omega

theorem oa_pow_ob (n : Nat) (f : Coeff) : oa (pow ob n f) = pow ob n (oa f) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [pow, oa_ob, ih]; rfl

theorem ob_pow_oa (n : Nat) (f : Coeff) : ob (pow oa n f) = pow oa n (ob f) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [pow, ← oa_ob, ih]; rfl

theorem pow_succ_right (o : Coeff → Coeff) (n : Nat) (f : Coeff) : pow o n (o f) = pow o (n+1) f := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [pow, ih]

def terms : List Bool → List Coeff
  | [] => []
  | p::w => common w.length :: (terms w).map (op p)

def val (fs : List Coeff) (a b c : Nat) : Nat := (fs.map (fun f => f a b c)).sum

theorem val_cons (f : Coeff) (fs : List Coeff) (a b c : Nat) :
    val (f::fs) a b c = f a b c + val fs a b c := rfl

theorem val_oa (fs : List Coeff) (a b c : Nat) :
    val (fs.map oa) a b c = oa (val fs) a b c := by
  induction fs with
  | nil => cases a <;> cases b <;> simp [val, oa, dl, dm]
  | cons f fs ih =>
    cases a <;> cases b <;> simp only [List.map_cons, val_cons, ih, oa, dl, dm] <;> omega

theorem val_ob (fs : List Coeff) (a b c : Nat) :
    val (fs.map ob) a b c = ob (val fs) a b c := by
  induction fs with
  | nil => cases b <;> cases c <;> simp [val, ob, dm, dr]
  | cons f fs ih =>
    cases b <;> cases c <;> simp only [List.map_cons, val_cons, ih, ob, dm, dr] <;> omega

-- Exact decomposition by the first time that the middle interval is exhausted.
theorem first_exhaustion (w : List Bool) (a b c : Nat) :
    run w a (b+1) c = val (terms w) a b c := by
  induction w generalizing a b c with
  | nil => simp [run, zeroState, terms, val]
  | cons p w ih =>
    cases p <;> cases b <;> cases a <;> cases c <;>
      simp [run, step, op, oa, ob, dl, dm, dr, terms, val_cons, val_oa, val_ob,
        run_empty_middle, common_positive_middle, ih] <;> omega

-- Prefix order is eliminated by commuting the two middle-active transitions.
def pathTerms (i j : Nat) : List Bool → List Coeff
  | [] => []
  | p::w => pow oa i (pow ob j (common w.length)) ::
      (if p then pathTerms (i+1) j w else pathTerms i (j+1) w)

theorem pathTerms_map (w : List Bool) (i j : Nat) :
    pathTerms i j w = (terms w).map (fun f => pow oa i (pow ob j f)) := by
  induction w generalizing i j with
  | nil => rfl
  | cons p w ih =>
    cases p <;> simp only [pathTerms, terms, List.map_cons, Bool.false_eq_true, ite_false, ite_true, op,
      ih, List.map_map, List.cons.injEq, true_and, Function.comp_def]
    · apply congrArg (fun g : Coeff → Coeff => List.map g (terms w))
      funext f
      rw [pow_succ_right ob]
    · apply congrArg (fun g : Coeff → Coeff => List.map g (terms w))
      funext f
      rw [← oa_pow_ob, pow_succ_right oa]

def weight (a b c i j n : Nat) : Nat := pow oa i (pow ob j (common n)) a b c

def pathVal (a b c i j : Nat) (w : List Bool) : Nat := val (pathTerms i j w) a b c

theorem pathVal_cons (a b c i j : Nat) (p : Bool) (w : List Bool) :
    pathVal a b c i j (p::w) = weight a b c i j w.length +
      (if p then pathVal a b c (i+1) j w else pathVal a b c i (j+1) w) := by
  cases p <;> rfl

theorem count_path (w : List Bool) (a b c : Nat) : run w a (b+1) c = pathVal a b c 0 0 w := by
  rw [first_exhaustion, pathVal, pathTerms_map]; simp [pow]

-- This finite-horizon recurrence has only (n+1)(n+2)/2 reachable states.
def best (a b c : Nat) (i j : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => weight a b c i j n + max (best a b c (i+1) j n) (best a b c i (j+1) n)

theorem path_upper (w : List Bool) (a b c i j : Nat) :
    pathVal a b c i j w ≤ best a b c i j w.length := by
  induction w generalizing i j with
  | nil => exact Nat.le_refl _
  | cons p w ih =>
    rw [pathVal_cons]; simp only [List.length_cons, best]; cases p <;> simp only [Bool.false_eq_true, ite_false, ite_true]
    · exact Nat.add_le_add_left (Nat.le_trans (ih i (j+1)) (Nat.le_max_right ..)) _
    · exact Nat.add_le_add_left (Nat.le_trans (ih (i+1) j) (Nat.le_max_left ..)) _

theorem best_attained (n a b c i j : Nat) :
    ∃ w : List Bool, w.length = n ∧ pathVal a b c i j w = best a b c i j n := by
  induction n generalizing i j with
  | zero => exact ⟨[], rfl, rfl⟩
  | succ n ih =>
    by_cases h : best a b c (i+1) j n ≤ best a b c i (j+1) n
    · obtain ⟨w, hw, hv⟩ := ih i (j+1)
      refine ⟨false::w, by simp [hw], ?_⟩
      simp [pathVal_cons, hw, hv, best, Nat.max_eq_right h]
    · have h' : best a b c i (j+1) n ≤ best a b c (i+1) j n := by omega
      obtain ⟨w, hw, hv⟩ := ih (i+1) j
      refine ⟨true::w, by simp [hw], ?_⟩
      simp [pathVal_cons, hw, hv, best, Nat.max_eq_left h']

theorem exact_optimum (n a b c : Nat) :
    (∀ w : List Bool, w.length = n → run w a (b+1) c ≤ best a b c 0 0 n) ∧
      (∃ w : List Bool, w.length = n ∧ run w a (b+1) c = best a b c 0 0 n) := by
  constructor
  · intro w hw; rw [count_path]; simpa [hw] using path_upper w a b c 0 0
  · obtain ⟨w,hw,hv⟩ := best_attained n a b c 0 0
    exact ⟨w, hw, (count_path w a b c).trans hv⟩

-- Literal spatial bridge: actual nearest vacant positions, no repeated vacancies.
def lp (p : Nat) (x : Nat) : Bool := x < p
def mp (p q : Nat) (x : Nat) : Bool := p < x && x < q
def rp (q : Nat) (x : Nat) : Bool := q < x

def lc (p : Nat) (H : List Nat) : Nat := H.countP (lp p)
def mc (p q : Nat) (H : List Nat) : Nat := H.countP (mp p q)
def rc (q : Nat) (H : List Nat) : Nat := H.countP (rp q)

def takeLeft (p : Nat) (H : List Nat) : Option Nat := (H.filter (lp p)).max?
def takeRight (p : Nat) (H : List Nat) : Option Nat := (H.filter (rp p)).min?

def measured (p q : Nat) (f : Coeff) (H : List Nat) : Nat := f (lc p H) (mc p q H) (rc q H)
def picked (F : List Nat → Nat) (H : List Nat) : Option Nat → Nat
  | none => 0
  | some d => F (H.erase d)

theorem count_erase_exact (pred : Nat → Bool) (H : List Nat) (d : Nat) (hd : d ∈ H) :
    H.countP pred = (H.erase d).countP pred + if pred d then 1 else 0 := by
  induction H with
  | nil => simp at hd
  | cons x H ih =>
    by_cases h : x = d
    · subst x; simp [List.countP_cons]
    · have h' : ¬(x == d) = true := by simpa using h
      have hd' : d ∈ H := by simpa [List.mem_cons, Ne.symm h] using hd
      simp only [List.erase_cons_tail h', List.countP_cons, ih hd']; omega

theorem count_pos (pred : Nat → Bool) (H : List Nat) :
    0 < H.countP pred ↔ ∃ d ∈ H, pred d = true := by
  rw [Nat.pos_iff_ne_zero]
  change ¬H.countP pred = 0 ↔ _
  rw [List.countP_eq_zero]
  simp

theorem takeLeft_some {p H d} (h : takeLeft p H = some d) :
    d ∈ H ∧ d < p ∧ ∀ x ∈ H, x < p → x ≤ d := by
  have h' := List.max?_eq_some_iff.mp h
  have hd := List.mem_filter.mp h'.1
  refine ⟨hd.1, by simpa [lp] using hd.2, ?_⟩
  intro x hx hxp
  exact h'.2 x (List.mem_filter.mpr ⟨hx, by simpa [lp] using hxp⟩)

theorem takeRight_some {p H d} (h : takeRight p H = some d) :
    d ∈ H ∧ p < d ∧ ∀ x ∈ H, p < x → d ≤ x := by
  have h' := List.min?_eq_some_iff.mp h
  have hd := List.mem_filter.mp h'.1
  refine ⟨hd.1, by simpa [rp] using hd.2, ?_⟩
  intro x hx hxp
  exact h'.2 x (List.mem_filter.mpr ⟨hx, by simpa [rp] using hxp⟩)

theorem takeLeft_none {p H} (h : takeLeft p H = none) : ∀ x ∈ H, p ≤ x := by
  have h' := List.filter_eq_nil_iff.mp (List.max?_eq_none_iff.mp h)
  intro x hx
  have hx' := h' x hx
  simp [lp] at hx'; exact hx'

theorem takeRight_none {p H} (h : takeRight p H = none) : ∀ x ∈ H, x ≤ p := by
  have h' := List.filter_eq_nil_iff.mp (List.min?_eq_none_iff.mp h)
  intro x hx
  have hx' := h' x hx
  simp [rp] at hx'; exact hx'

theorem no_lc {p H} (h : ∀ x ∈ H, p ≤ x) : lc p H = 0 := by
  apply List.countP_eq_zero.mpr; intro x hx; simp [lp]; exact h x hx

theorem no_mc {p q H} (h : ∀ x ∈ H, ¬(p < x ∧ x < q)) : mc p q H = 0 := by
  apply List.countP_eq_zero.mpr; intro x hx; simpa [mp] using h x hx

theorem no_rc {q H} (h : ∀ x ∈ H, x ≤ q) : rc q H = 0 := by
  apply List.countP_eq_zero.mpr; intro x hx; simp [rp]; exact h x hx

theorem take_lc {p q H d} (hpq : p < q) (hd : d ∈ H) (h : d < p) (f : Coeff) :
    measured p q f (H.erase d) = dl f (lc p H) (mc p q H) (rc q H) := by
  have hl := count_erase_exact (lp p) H d hd
  have hm := count_erase_exact (mp p q) H d hd
  have hr := count_erase_exact (rp q) H d hd
  have h1 : ¬p < d := by omega
  have h2 : ¬q < d := by omega
  simp [lp,h] at hl; simp [mp,h1] at hm; simp [rp,h2] at hr
  unfold measured lc mc rc
  rw [hl, hm, hr]; rfl

theorem take_mc {p q H d} (hd : d ∈ H) (h1 : p < d) (h2 : d < q) (f : Coeff) :
    measured p q f (H.erase d) = dm f (lc p H) (mc p q H) (rc q H) := by
  have hl := count_erase_exact (lp p) H d hd
  have hm := count_erase_exact (mp p q) H d hd
  have hr := count_erase_exact (rp q) H d hd
  have h3 : ¬d < p := by omega
  have h4 : ¬q < d := by omega
  simp [lp,h3] at hl; simp [mp,h1,h2] at hm; simp [rp,h4] at hr
  unfold measured lc mc rc
  rw [hl, hm, hr]; rfl

theorem take_rc {p q H d} (hpq : p < q) (hd : d ∈ H) (h : q < d) (f : Coeff) :
    measured p q f (H.erase d) = dr f (lc p H) (mc p q H) (rc q H) := by
  have hl := count_erase_exact (lp p) H d hd
  have hm := count_erase_exact (mp p q) H d hd
  have hr := count_erase_exact (rp q) H d hd
  have h1 : ¬d < p := by omega
  have h2 : ¬d < q := by omega
  simp [lp,h1] at hl; simp [mp,h2] at hm; simp [rp,h] at hr
  unfold measured lc mc rc
  rw [hl, hm, hr]; rfl

theorem pick_left_p {p q H} (hpq : p < q) (f : Coeff) :
    picked (measured p q f) H (takeLeft p H) = dl f (lc p H) (mc p q H) (rc q H) := by
  cases h : takeLeft p H with
  | none => simp [picked, no_lc (takeLeft_none h), dl]
  | some d => exact take_lc hpq (takeLeft_some h).1 (takeLeft_some h).2.1 f

theorem pick_right_q {p q H} (hpq : p < q) (f : Coeff) :
    picked (measured p q f) H (takeRight q H) = dr f (lc p H) (mc p q H) (rc q H) := by
  cases h : takeRight q H with
  | none => simp [picked, no_rc (takeRight_none h), dr]
  | some d => exact take_rc hpq (takeRight_some h).1 (takeRight_some h).2.1 f

theorem pick_right_p {p q H} (hpq : p < q) (hq : q ∉ H) (f : Coeff) :
    picked (measured p q f) H (takeRight p H) =
      if mc p q H = 0 then dr f (lc p H) (mc p q H) (rc q H)
      else dm f (lc p H) (mc p q H) (rc q H) := by
  cases h : takeRight p H with
  | none =>
    have he := takeRight_none h
    have hm : mc p q H = 0 := no_mc (fun x hx hh => by have := he x hx; omega)
    have hr : rc q H = 0 := no_rc (fun x hx => by have := he x hx; omega)
    simp [picked, hm, hr, dr]
  | some d =>
    obtain ⟨hd, hpd, hmin⟩ := takeRight_some h
    have hne : d ≠ q := by intro hh; subst d; exact hq hd
    by_cases hdq : d < q
    · have hm : mc p q H ≠ 0 := by
        have hh : 0 < mc p q H := (count_pos (mp p q) H).mpr ⟨d,hd,by simp [mp,hpd,hdq]⟩
        omega
      simp only [picked, ite_eq_right hm]
      exact take_mc hd hpd hdq f
    · have hqd : q < d := by omega
      have hm : mc p q H = 0 := no_mc (fun x hx hx' => by have := hmin x hx hx'.1; omega)
      simp only [picked, ite_eq_left hm]
      exact take_rc hpq hd hqd f

theorem pick_left_q {p q H} (hpq : p < q) (hp : p ∉ H) (f : Coeff) :
    picked (measured p q f) H (takeLeft q H) =
      if mc p q H = 0 then dl f (lc p H) (mc p q H) (rc q H)
      else dm f (lc p H) (mc p q H) (rc q H) := by
  cases h : takeLeft q H with
  | none =>
    have he := takeLeft_none h
    have hm : mc p q H = 0 := no_mc (fun x hx hh => by have := he x hx; omega)
    have hl : lc p H = 0 := no_lc (fun x hx => by have := he x hx; omega)
    simp [picked, hm, hl, dl]
  | some d =>
    obtain ⟨hd, hdq, hmax⟩ := takeLeft_some h
    have hne : d ≠ p := by intro hh; subst d; exact hp hd
    by_cases hpd : p < d
    · have hm : mc p q H ≠ 0 := by
        have hh : 0 < mc p q H := (count_pos (mp p q) H).mpr ⟨d,hd,by simp [mp,hpd,hdq]⟩
        omega
      simp only [picked, ite_eq_right hm]
      exact take_mc hd hpd hdq f
    · have hdp : d < p := by omega
      have hm : mc p q H = 0 := no_mc (fun x hx hx' => by have := hmax x hx hx'.2; omega)
      simp only [picked, ite_eq_left hm]
      exact take_lc hpq hd hdp f

def literal (p q : Nat) : List Bool → List Nat → Nat
  | [], H => if H = [] then 1 else 0
  | b::w, H =>
      let x := if b then p else q
      picked (literal p q w) H (takeLeft x H) + picked (literal p q w) H (takeRight x H)

theorem measured_zero (p q : Nat) (H : List Nat) (hpq : p < q) (hp : p ∉ H) (hq : q ∉ H) :
    (if H = [] then 1 else 0) = measured p q zeroState H := by
  by_cases h : H = []
  · subst H; rfl
  · have h' : ¬(lc p H = 0 ∧ mc p q H = 0 ∧ rc q H = 0) := by
      intro ⟨hl,hm,hr⟩
      cases H with
      | nil => exact h rfl
      | cons x H =>
        have hx : x ∈ x::H := by simp
        have h1 := (List.countP_eq_zero.mp hl) x hx
        have h2 := (List.countP_eq_zero.mp hm) x hx
        have h3 := (List.countP_eq_zero.mp hr) x hx
        have h4 : x ≠ p := by intro hh; exact hp (hh ▸ hx)
        have h5 : x ≠ q := by intro hh; exact hq (hh ▸ hx)
        simp [lp, mp, rp] at h1 h2 h3; omega
    simp [h, measured, zeroState, h']

theorem picked_congr {F G : List Nat → Nat} {H : List Nat} (o : Option Nat)
    (h : ∀ d, o = some d → F (H.erase d) = G (H.erase d)) :
    picked F H o = picked G H o := by
  cases o with
  | none => rfl
  | some d => exact h d rfl

theorem literal_bridge (p q : Nat) (w : List Bool) (H : List Nat) (hpq : p < q)
    (hp : p ∉ H) (hq : q ∉ H) : literal p q w H = measured p q (run w) H := by
  induction w generalizing H with
  | nil => exact measured_zero p q H hpq hp hq
  | cons b w ih =>
    have he : ∀ d, p ∉ H.erase d ∧ q ∉ H.erase d := fun d =>
      ⟨fun h => hp (List.mem_of_mem_erase h), fun h => hq (List.mem_of_mem_erase h)⟩
    simp only [literal, run]
    rw [picked_congr _ (fun d _ => ih _ (he d).1 (he d).2),
        picked_congr _ (fun d _ => ih _ (he d).1 (he d).2)]
    cases b
    · simp only [Bool.false_eq_true, ite_false, pick_left_q hpq hp, pick_right_q hpq,
        measured, step, op, ob, oc]
      split <;> omega
    · simp only [ite_true, pick_left_p hpq, pick_right_p hpq hq, measured, step, op, oa, oc]
      split <;> omega

-- Literal optimality, not only the abstract coefficient recurrence.
theorem literal_optimum (p q n : Nat) (H : List Nat) (hpq : p < q)
    (hp : p ∉ H) (hq : q ∉ H) (b : Nat) (hb : mc p q H = b+1) :
    (∀ w : List Bool, w.length = n → literal p q w H ≤ best (lc p H) b (rc q H) 0 0 n) ∧
      (∃ w : List Bool, w.length = n ∧ literal p q w H = best (lc p H) b (rc q H) 0 0 n) := by
  have e := exact_optimum n (lc p H) b (rc q H)
  constructor
  · intro w hw; rw [literal_bridge p q w H hpq hp hq, measured, hb]; exact e.1 w hw
  · obtain ⟨w, hw, hv⟩ := e.2
    exact ⟨w, hw, by rw [literal_bridge p q w H hpq hp hq, measured, hb]; exact hv⟩

-- Cumulative-count order (more mass to the left means domination).
def dom (A B : List Nat) : Prop := ∀ t, lc t B ≤ lc t A

theorem dom_refl (A : List Nat) : dom A A := fun _ => Nat.le_refl _
theorem dom_trans {A B C : List Nat} (h : dom A B) (g : dom B C) : dom A C :=
  fun t => Nat.le_trans (g t) (h t)

theorem lc_mono (H : List Nat) {s t : Nat} (hst : s ≤ t) : lc s H ≤ lc t H := by
  apply List.countP_mono_left
  intro x hx hh; simp [lp] at hh ⊢; omega

theorem lc_equal (H : List Nat) {s t : Nat} (hst : s ≤ t)
    (h : ∀ x ∈ H, s ≤ x → t ≤ x) : lc s H = lc t H := by
  apply List.countP_congr
  intro x hx; simp [lp]; have := h x hx; omega

theorem lc_strict (H : List Nat) {s t x : Nat} (hx : x ∈ H) (hs : s ≤ x) (ht : x < t) : lc s H < lc t H := by
  have hm := lc_mono (H.erase x) (show s ≤ t by omega)
  have hs' : ¬x < s := by omega
  have e1 := count_erase_exact (lp s) H x hx
  have e2 := count_erase_exact (lp t) H x hx
  simp [lp,hs'] at e1; simp [lp,ht] at e2
  unfold lc at *; omega

theorem lc_remove (H : List Nat) {d : Nat} (hd : d ∈ H) (t : Nat) :
    lc t H = lc t (H.erase d) + if d < t then 1 else 0 := by
  simpa [lc, lp] using count_erase_exact (lp t) H d hd

theorem left_dom {A B : List Nat} {p a b : Nat} (h : dom A B)
    (ha : takeLeft p A = some a) (hb : takeLeft p B = some b) : dom (A.erase a) (B.erase b) := by
  obtain ⟨ha',hap,ham⟩ := takeLeft_some ha
  obtain ⟨hb',hbp,hbm⟩ := takeLeft_some hb
  intro t
  have ea := lc_remove A ha' t; have eb := lc_remove B hb' t; have e := h t
  by_cases hat : a < t <;> by_cases hbt : b < t <;> simp [hat,hbt] at ea eb
  · omega
  · have htp : t ≤ p := by omega
    have eA := lc_equal A htp (fun x hx htx => by
      by_cases hxp : x < p
      · have := ham x hx hxp; omega
      · omega)
    have eB := lc_strict B hb' (show t ≤ b by omega) hbp
    have eP := h p
    omega
  · omega
  · omega

theorem right_dom {A B : List Nat} {p a b : Nat} (h : dom A B)
    (ha : takeRight p A = some a) (hb : takeRight p B = some b) : dom (A.erase a) (B.erase b) := by
  obtain ⟨ha',hpa,ham⟩ := takeRight_some ha
  obtain ⟨hb',hpb,hbm⟩ := takeRight_some hb
  intro t
  have ea := lc_remove A ha' t; have eb := lc_remove B hb' t; have e := h t
  by_cases hat : a < t <;> by_cases hbt : b < t <;> simp [hat,hbt] at ea eb
  · omega
  · have hpt : p+1 ≤ t := by omega
    have eB := lc_equal B hpt (fun x hx hpx => by
      have hpx' : p < x := by omega
      have := hbm x hx hpx'
      omega)
    have eA := lc_strict A ha' (show p+1 ≤ a by omega) hat
    have eP := h (p+1)
    omega
  · omega
  · omega

theorem right_left_dom {H : List Nat} {p l r : Nat} (hl : takeLeft p H = some l)
    (hr : takeRight p H = some r) : dom (H.erase r) (H.erase l) := by
  obtain ⟨hl',hlp,_⟩ := takeLeft_some hl
  obtain ⟨hr',hpr,_⟩ := takeRight_some hr
  intro t
  have el := lc_remove H hl' t; have er := lc_remove H hr' t
  by_cases hlt : l < t <;> by_cases hrt : r < t <;> simp [hlt,hrt] at el er <;> omega

theorem left_exists_of_dom {S L : List Nat} {p l : Nat} (h : dom S L)
    (hl : takeLeft p L = some l) : ∃ d, takeLeft p S = some d := by
  cases hs : takeLeft p S with
  | none =>
    have h0 := no_lc (takeLeft_none hs)
    obtain ⟨hm,hp,_⟩ := takeLeft_some hl
    have hp' : 0 < lc p L := (count_pos (lp p) L).mpr ⟨l,hm,by simp [lp,hp]⟩
    have hh := h p
    omega
  | some d => exact ⟨d,rfl⟩

theorem right_exists_of_dom {R S : List Nat} {p r : Nat} (h : dom R S)
    (hlen : R.length = S.length) (hr : takeRight p R = some r) : ∃ d, takeRight p S = some d := by
  cases hs : takeRight p S with
  | none =>
    have he := takeRight_none hs
    have hS : lc (p+1) S = S.length := by
      apply List.countP_eq_length.mpr
      intro x hx; simp [lp]; have := he x hx; omega
    have hR : lc (p+1) R < R.length := by
      have hle : lc (p+1) R ≤ R.length := List.countP_le_length
      have hne : lc (p+1) R ≠ R.length := by
        intro hh
        have ha := List.countP_eq_length.mp hh
        obtain ⟨hmem,hpr,_⟩ := takeRight_some hr
        have hx := ha r hmem
        simp [lp] at hx; omega
      omega
    have hd := h (p+1); omega
  | some d => exact ⟨d,rfl⟩

def dest (p : Nat) (dir : Bool) (H : List Nat) : Option Nat := if dir then takeLeft p H else takeRight p H

def follow : List Nat → List Bool → List Nat → Option (List Nat)
  | [], [], H => some H
  | p::ps, d::ds, H => (dest p d H).bind (fun x => follow ps ds (H.erase x))
  | _, _, _ => none

-- All intermediate choices remain feasible whenever the two extreme paths do.
theorem extremes_suffice (ps : List Nat) (ds : List Bool) (R S L R' L' : List Nat)
    (hds : ds.length = ps.length) (hRS : dom R S) (hSL : dom S L)
    (hRlen : R.length = S.length) (hLlen : S.length = L.length)
    (hR : follow ps (List.replicate ps.length false) R = some R')
    (hL : follow ps (List.replicate ps.length true) L = some L') :
    ∃ S', follow ps ds S = some S' ∧ dom R' S' ∧ dom S' L' := by
  induction ps generalizing ds R S L R' L' with
  | nil =>
    have he : ds = [] := List.length_eq_zero_iff.mp hds
    subst ds
    simp [follow] at hR hL
    subst R'; subst L'
    exact ⟨S, rfl, hRS, hSL⟩
  | cons p ps ih =>
    cases ds with
    | nil => simp at hds
    | cons d ds =>
      have hds' : ds.length = ps.length := by simpa using hds
      simp only [List.length_cons, List.replicate_succ, follow, dest, Bool.false_eq_true, ite_false, ite_true] at hR hL
      cases hr : takeRight p R with
      | none => simp [hr] at hR
      | some r =>
        cases hl : takeLeft p L with
        | none => simp [hl] at hL
        | some l =>
          simp only [hr,hl,Option.bind_some] at hR hL
          obtain ⟨sR, hsR⟩ := right_exists_of_dom hRS hRlen hr
          obtain ⟨sL, hsL⟩ := left_exists_of_dom hSL hl
          have hRS' := right_dom hRS hr hsR
          have hSL' := left_dom hSL hsL hl
          have hS' := right_left_dom hsL hsR
          have hrlen := List.length_erase_of_mem (takeRight_some hr).1
          have hllen := List.length_erase_of_mem (takeLeft_some hl).1
          cases d
          · have hslen := List.length_erase_of_mem (takeRight_some hsR).1
            obtain ⟨s,hs,hh1,hh2⟩ := ih ds (R.erase r) (S.erase sR) (L.erase l) R' L' hds' hRS'
              (dom_trans hS' hSL') (by omega) (by omega) hR hL
            exact ⟨s,by simpa [follow,dest,hsR] using hs,hh1,hh2⟩
          · have hslen := List.length_erase_of_mem (takeLeft_some hsL).1
            obtain ⟨s,hs,hh1,hh2⟩ := ih ds (R.erase r) (S.erase sL) (L.erase l) R' L' hds'
              (dom_trans hRS' hS') hSL' (by omega) (by omega) hR hL
            exact ⟨s,by simpa [follow,dest,hsL] using hs,hh1,hh2⟩

theorem all_binary_feasible (ps : List Nat) (H R L : List Nat)
    (hR : follow ps (List.replicate ps.length false) H = some R)
    (hL : follow ps (List.replicate ps.length true) H = some L) :
    ∀ ds : List Bool, ds.length = ps.length → ∃ U, follow ps ds H = some U := by
  intro ds hd
  obtain ⟨U,hU,_,_⟩ := extremes_suffice ps ds H H H R L hd (dom_refl H) (dom_refl H) rfl rfl hR hL
  exact ⟨U,hU⟩

#print axioms left_dom
#print axioms right_dom
#print axioms right_left_dom
#print axioms extremes_suffice
#print axioms all_binary_feasible

#print axioms count_erase_exact
#print axioms takeLeft_some
#print axioms takeRight_some
#print axioms pick_left_p
#print axioms pick_right_q
#print axioms pick_left_q
#print axioms pick_right_p
#print axioms literal_bridge
#print axioms literal_optimum

#print axioms common_positive_middle
#print axioms common_empty_middle
#print axioms run_empty_middle
#print axioms oa_ob
#print axioms first_exhaustion
#print axioms pathTerms_map
#print axioms count_path
#print axioms path_upper
#print axioms best_attained
#print axioms exact_optimum
end TwoPivot29
