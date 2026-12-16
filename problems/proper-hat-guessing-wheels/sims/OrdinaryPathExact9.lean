import P3Exact9

/-! Arbitrary-length path games. Exact finite recurrence for ordinary coloring,
and a stronger (+1 rather than +degree) comparison for proper coloring.
No external graph or probability axioms. -/
namespace OrdinaryPathExact9
open P3Exact9

abbrev Rel (q : Nat) := Fin q → Fin q → Prop

def Allowed {q : Nat} (p : Bool) (x y : Fin q) : Prop := p = false ∨ x ≠ y

def base (q : Nat) (p : Bool) : Nat := if p then q-1 else q

def initial {q : Nat} (p : Bool) (L : End q) : Rel q :=
  fun x y => Allowed p x y ∧ x ∉ L y

def advance {q : Nat} (p : Bool) (R : Rel q) (M : Mid q) : Rel q :=
  fun y z => Allowed p y z ∧ ∃ x, R x y ∧ y ∉ M x z

-- The arbitrary list-valued local rules are selected once, before coloring.
-- The relation contains precisely pairs attainable by a losing prefix.
def CanWin {q : Nat} (p : Bool) (R : Rel q) : List Nat → Nat → Prop
  | [], b => ∃ T : End q, (∀ x, (T x).length ≤ b) ∧ ∀ x y, R x y → y ∈ T x
  | a::as, b => ∃ M : Mid q, (∀ x z, (M x z).length ≤ a) ∧ CanWin p (advance p R M) as b

def WinsPath (q : Nat) (p : Bool) (a : Nat) (as : List Nat) (b : Nat) : Prop :=
  ∃ L : End q, (∀ y, (L y).length ≤ a) ∧ CanWin p (initial p L) as b

-- A zero row bound remains zero; it cannot force a failing prefix.
def step (q : Nat) (p : Bool) (r a : Nat) : Nat :=
  if r = 0 then 0 else base q p - q*a/r

def density (q : Nat) (p : Bool) (a : Nat) (as : List Nat) : Nat :=
  as.foldl (step q p) (base q p-a)

noncomputable def row {q : Nat} (R : Rel q) (y : Fin q) : List (Fin q) := by
  classical
  exact (List.finRange q).filter (fun x => decide (R x y))

theorem row_mem {q : Nat} (R : Rel q) (x y : Fin q) : x ∈ row R y ↔ R x y := by
  classical
  simp [row,List.mem_finRange]

theorem row_nd {q : Nat} (R : Rel q) (y : Fin q) : (row R y).Nodup := by
  classical
  exact List.filter_sublist.nodup (List.nodup_finRange _)

theorem allowed_size {q : Nat} (p : Bool) (y : Fin q) :
    (row (Allowed p) y).length = base q p := by
  classical
  cases p
  · simp [row,Allowed,base]
    rw [List.filter_eq_self.mpr (by simp)]
    simp
  · have h1 : row (Allowed true) y ⊆ (List.finRange q).erase y := by
      intro x hx
      have hn : x ≠ y := by simpa [Allowed] using (row_mem _ _ _).mp hx
      exact (List.mem_erase_of_ne hn).mpr (List.mem_finRange _)
    have h2 : (List.finRange q).erase y ⊆ row (Allowed true) y := by
      intro x hx
      have hn := ((List.nodup_finRange _).mem_erase_iff.mp hx).1
      exact (row_mem _ _ _).mpr (Or.inr hn)
    have ha := (row_nd (Allowed true) y).length_le_of_subset h1
    have hb := ((List.nodup_finRange _).erase y).length_le_of_subset h2
    rw [List.length_erase_of_mem (List.mem_finRange y),List.length_finRange] at ha hb
    simp [base]
    omega

theorem initial_lower {q a : Nat} (p : Bool) (L : End q)
    (cap : ∀ y, (L y).length ≤ a) (y : Fin q) :
    base q p-a ≤ (row (initial p L) y).length := by
  have hs : row (Allowed p) y ⊆ L y ++ row (initial p L) y := by
    intro x hx
    by_cases h : x ∈ L y
    · exact List.mem_append.mpr (Or.inl h)
    · exact List.mem_append.mpr (Or.inr ((row_mem _ _ _).mpr ⟨(row_mem _ _ _).mp hx,h⟩))
  have hh := (row_nd (Allowed p) y).length_le_of_subset hs
  rw [allowed_size,List.length_append] at hh
  have h := cap y
  omega

def Blocked {q : Nat} (p : Bool) (R : Rel q) (M : Mid q) : Rel q :=
  fun y z => Allowed p y z ∧ ∀ x, R x y → y ∈ M x z

theorem blocked_count {q r a : Nat} (p : Bool) (R : Rel q) (M : Mid q)
    (hr : ∀ y, r ≤ (row R y).length)
    (hm : ∀ x z, (M x z).length ≤ a) (z : Fin q) :
    r*(row (Blocked p R M) z).length ≤ q*a := by
  let A := tagged (row (Blocked p R M) z) (row R)
  let C := (List.finRange q).flatMap (fun x => (M x z).map (fun y => (y,x)))
  have hn : A.Nodup := tagged_nodup _ _ (row_nd _ _) (row_nd _)
  have hl : r*(row (Blocked p R M) z).length ≤ A.length := by
    exact flat_lower _ _ _ (fun y _ => by simpa using hr y)
  have hu : C.length ≤ a*q := by
    have h := flat_upper (List.finRange q) (fun x => (M x z).map (fun y => (y,x))) a (by
      intro x hx; simpa using hm x z)
    simpa [C] using h
  have hs : A ⊆ C := by
    intro v hv
    obtain ⟨y,hy,hv⟩ := List.mem_flatMap.mp hv
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hv
    have hit := ((row_mem _ _ _).mp hy).2 x ((row_mem _ _ _).mp hx)
    exact List.mem_flatMap.mpr ⟨x,List.mem_finRange _,List.mem_map.mpr ⟨y,hit,rfl⟩⟩
  exact Nat.le_trans hl (Nat.le_trans (hn.length_le_of_subset hs) (by simpa [Nat.mul_comm] using hu))

theorem advance_lower {q r a : Nat} (p : Bool) (R : Rel q) (M : Mid q)
    (hr : ∀ y, r ≤ (row R y).length) (hm : ∀ x z, (M x z).length ≤ a)
    (z : Fin q) : step q p r a ≤ (row (advance p R M) z).length := by
  classical
  unfold step
  split
  · omega
  · rename_i hn
    have hp : 0<r := by omega
    have hc := (Nat.le_div_iff_mul_le hp).mpr (by simpa [Nat.mul_comm] using blocked_count p R M hr hm z)
    have hs : row (Allowed p) z ⊆ row (Blocked p R M) z ++ row (advance p R M) z := by
      intro y hy
      have ha := (row_mem _ _ _).mp hy
      by_cases h : ∀ x, R x y → y ∈ M x z
      · exact List.mem_append.mpr (Or.inl ((row_mem _ _ _).mpr ⟨ha,h⟩))
      · have hex : ∃ x, R x y ∧ y ∉ M x z := by
          apply Classical.byContradiction
          intro hn
          apply h
          intro x hx
          apply Classical.byContradiction
          intro hm
          exact hn ⟨x,hx,hm⟩
        exact List.mem_append.mpr (Or.inr ((row_mem _ _ _).mpr ⟨ha,hex⟩))
    have h := (row_nd (Allowed p) z).length_le_of_subset hs
    rw [allowed_size,List.length_append] at h
    omega

theorem terminal_lower {q r b : Nat} (hq : 0<q) (R : Rel q) (T : End q)
    (hr : ∀ y, r ≤ (row R y).length) (ht : ∀ x, (T x).length ≤ b)
    (hwin : ∀ x y, R x y → y ∈ T x) : r ≤ b := by
  let A := tagged (List.finRange q) (row R)
  let C := (List.finRange q).flatMap (fun x => (T x).map (fun y => (y,x)))
  have hn : A.Nodup := tagged_nodup _ _ (List.nodup_finRange _) (row_nd _)
  have hl : r*q ≤ A.length := by
    have hh := flat_lower (List.finRange q) (fun y => (row R y).map (fun x => (y,x))) r (by
      intro y hy; simpa using hr y)
    simpa [A,tagged] using hh
  have hu : C.length ≤ b*q := by
    have hh := flat_upper (List.finRange q) (fun x => (T x).map (fun y => (y,x))) b (by
      intro x hx; simpa using ht x)
    simpa [C] using hh
  have hs : A ⊆ C := by
    intro v hv
    obtain ⟨y,hy,hv⟩ := List.mem_flatMap.mp hv
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hv
    exact List.mem_flatMap.mpr ⟨x,List.mem_finRange _,List.mem_map.mpr ⟨y,hwin x y ((row_mem _ _ _).mp hx),rfl⟩⟩
  exact Nat.le_of_mul_le_mul_right (Nat.le_trans hl (Nat.le_trans (hn.length_le_of_subset hs) hu)) hq

theorem canWin_lower {q r b : Nat} (hq : 0<q) (p : Bool) (as : List Nat) (R : Rel q)
    (hr : ∀ y, r ≤ (row R y).length) (hw : CanWin p R as b) :
    as.foldl (step q p) r ≤ b := by
  induction as generalizing R r with
  | nil =>
    obtain ⟨T,ht,hwin⟩ := hw
    exact terminal_lower hq R T hr ht hwin
  | cons a as ih =>
    obtain ⟨M,hm,hwin⟩ := hw
    exact ih (advance p R M) (advance_lower p R M hr hm) hwin

theorem necessary {q a b : Nat} (hq : 0<q) (p : Bool) (as : List Nat)
    (hw : WinsPath q p a as b) : density q p a as ≤ b := by
  obtain ⟨L,hL,hwin⟩ := hw
  exact canWin_lower hq p as _ (initial_lower p L hL) hwin

-- Ordinary coloring: alternating interval and reversed balanced-complement states.
-- Reflection of the orientation avoids any need for negative-index arithmetic.
inductive Pattern where
  | interval : Nat → Pattern
  | balancedComp : Nat → Pattern

def valid (q : Nat) : Pattern → Prop
  | .interval r => r ≤ q
  | .balancedComp d => d ≤ q

def width (q : Nat) : Pattern → Nat
  | .interval r => r
  | .balancedComp d => q-d

def patRel {q : Nat} (P : Pattern) : Rel q :=
  match P with
  | .interval r => fun x y => gap x y < r
  | .balancedComp d => fun x y => bit q d (gap y x) ≠ 1

def cut (q r a : Nat) : Nat := if r=0 then q else min q (q*a/r)

theorem cut_le (q r a : Nat) : cut q r a ≤ q := by
  unfold cut
  split
  · exact Nat.le_refl _
  · exact Nat.min_le_left _ _

theorem cut_budget (q r a : Nat) : r*cut q r a ≤ q*a := by
  unfold cut
  split
  · rename_i h; simp [h]
  · have hh := Nat.mul_le_mul_left r (Nat.min_le_right q (q*a/r))
    exact Nat.le_trans hh (by rw [Nat.mul_comm]; exact Nat.div_mul_le_self _ _)

theorem cut_step (q r a : Nat) : q-cut q r a = step q false r a := by
  unfold cut step base
  split
  · simp_all
  · simp_all
    omega

def next (q : Nat) (P : Pattern) (a : Nat) : Pattern :=
  match P with
  | .interval r => .balancedComp (cut q r a)
  | .balancedComp d => .interval (q-cut q (q-d) a)

theorem next_valid (q : Nat) (P : Pattern) (a : Nat) : valid q (next q P a) := by
  cases P <;> simp [next,valid,cut_le]

theorem next_width (q : Nat) (P : Pattern) (a : Nat) :
    width q (next q P a) = step q false (width q P) a := by
  cases P <;> simp [next,width,cut_step]

-- Complement-window bound: a window of l positions has at most c zeros
-- when l*(q-t) <= q*c. This is the lower floor-difference inequality.
theorem zero_window {q t j d l c : Nat} (hq : 0<q) (ht : t≤q)
    (h : l*(q-t)≤q*c) :
    ((List.range' j l).filter (fun i => !(bit q t (d+i) == 1))).length ≤ c := by
  have hpart := filter_partition (List.range' j l) (fun i => bit q t (d+i) == 1)
  rw [shifted_count q t j d l hq ht,List.length_range'] at hpart
  have hlt : l*t/q ≤ (d+j+l)*t/q-(d+j)*t/q := by
    have hdiv := Nat.div_add_div_le_add_div (x:=(d+j)*t) (y:=l*t) (z:=q)
    rw [← Nat.add_mul] at hdiv
    omega
  have hmul : l*q ≤ l*t+q*c := by
    have he : l*q=l*t+l*(q-t) := by rw [←Nat.mul_add]; congr 1; omega
    omega
  have hdiv := Nat.div_le_div_right (c:=q) hmul
  rw [Nat.mul_div_cancel _ hq,Nat.add_mul_div_left _ _ hq] at hdiv
  omega

-- Actual local guess lists for the two alternating transitions.
def rule {q : Nat} (hq : 0<q) (P : Pattern) (a : Nat) (x z : Fin q) : List (Fin q) :=
  match P with
  | .interval r =>
    ((List.range' 0 r).filter (fun i => bit q (cut q r a) (gap z x+i)==1)).map (back hq x)
  | .balancedComp t =>
    let e := cut q (q-t) a
    ((List.range' (q-e) e).filter (fun i => !(bit q t (gap z x+i)==1))).map (shift hq z)

theorem rule_cap {q : Nat} (hq : 0<q) (P : Pattern) (hp : valid q P) (a : Nat) (x z : Fin q) :
    (rule hq P a x z).length ≤ a := by
  cases P with
  | interval r =>
    simp only [rule,List.length_map]
    rw [shifted_count q (cut q r a) 0 (gap z x) r hq (cut_le _ _ _)]
    have hh := window_upper q (cut q r a) (gap z x) r a hq (cut_budget _ _ _)
    simp only [Nat.add_zero] at *
    omega
  | balancedComp t =>
    simp only [rule,List.length_map]
    exact zero_window hq hp (by simpa [Nat.mul_comm] using cut_budget q (q-t) a)

theorem rule_hits {q : Nat} (hq : 0<q) (P : Pattern) (a : Nat) (x y z : Fin q)
    (hxy : patRel P x y) (hn : ¬ patRel (next q P a) y z) :
    y ∈ rule hq P a x z := by
  cases P with
  | interval r =>
    change gap x y < r at hxy
    change ¬ bit q (cut q r a) (gap z y) ≠ 1 at hn
    have hb : bit q (cut q r a) (gap z y)=1 := by omega
    apply List.mem_map.mpr
    refine ⟨gap x y,?_,back_gap hq x y⟩
    apply List.mem_filter.mpr
    refine ⟨List.mem_range'.mpr ⟨gap x y,hxy,by simp⟩,?_⟩
    rw [bit_gap_cycle hq (cut q r a) x y z,hb]
    decide
  | balancedComp t =>
    change bit q t (gap y x) ≠ 1 at hxy
    change ¬ gap y z < q-cut q (q-t) a at hn
    apply List.mem_map.mpr
    refine ⟨gap y z,?_,shift_gap hq y z⟩
    apply List.mem_filter.mpr
    constructor
    · apply List.mem_range'.mpr
      have hh := gap_lt y z
      have he := cut_le q (q-t) a
      exact ⟨gap y z-(q-cut q (q-t) a),by omega,by omega⟩
    · rw [Nat.add_comm (gap z x) (gap y z),bit_gap_cycle hq t z x y]
      simp [hxy]

-- The initial endpoint excludes exactly the high complement of I_r.
def first {q : Nat} (hq : 0<q) (a : Nat) (y : Fin q) : List (Fin q) :=
  (List.range' (q-a) (q-(q-a))).map (shift hq y)

theorem first_cap {q : Nat} (hq : 0<q) (a : Nat) (y : Fin q) :
    (first hq a y).length ≤ a := by
  simp [first]
  omega

theorem first_invariant {q : Nat} (hq : 0<q) (a : Nat) (x y : Fin q)
    (h : initial false (first hq a) x y) : patRel (.interval (q-a)) x y := by
  change gap x y < q-a
  apply Classical.byContradiction
  intro hn
  apply h.2
  apply List.mem_map.mpr
  refine ⟨gap x y,?_,shift_gap hq x y⟩
  have hh := gap_lt x y
  apply List.mem_range'.mpr
  exact ⟨gap x y-(q-a),by omega,by omega⟩

-- The final endpoint guesses exactly the width of the residual pattern.
def finish {q : Nat} (hq : 0<q) (P : Pattern) (x : Fin q) : List (Fin q) :=
  match P with
  | .interval r => (List.range' 0 r).map (back hq x)
  | .balancedComp d =>
    ((List.range' 0 q).filter (fun i => !(bit q d i == 1))).map (shift hq x)

theorem finish_cap {q : Nat} (hq : 0<q) (P : Pattern) (hp : valid q P) (x : Fin q) :
    (finish hq P x).length ≤ width q P := by
  cases P with
  | interval r => simp [finish,width]
  | balancedComp d =>
    simp only [finish,List.length_map,width]
    have he : q*(q-d)≤q*(q-d) := Nat.le_refl _
    have h := zero_window (j:=0) (d:=0) hq hp he
    simpa using h

theorem finish_hits {q : Nat} (hq : 0<q) (P : Pattern) (x y : Fin q)
    (h : patRel P x y) : y ∈ finish hq P x := by
  cases P with
  | interval r =>
    change gap x y < r at h
    apply List.mem_map.mpr
    exact ⟨gap x y,List.mem_range'.mpr ⟨gap x y,h,by simp⟩,back_gap hq x y⟩
  | balancedComp d =>
    change bit q d (gap y x) ≠ 1 at h
    apply List.mem_map.mpr
    refine ⟨gap y x,?_,shift_gap hq y x⟩
    apply List.mem_filter.mpr
    exact ⟨List.mem_range'.mpr ⟨gap y x,gap_lt y x,by simp⟩,by simp [h]⟩

theorem pattern_sufficient {q b : Nat} (hq : 0<q) (as : List Nat) (P : Pattern)
    (hp : valid q P) (R : Rel q) (hR : ∀ x y, R x y → patRel P x y)
    (hb : as.foldl (step q false) (width q P) ≤ b) : CanWin false R as b := by
  induction as generalizing P R with
  | nil =>
    exact ⟨finish hq P,fun x => Nat.le_trans (finish_cap hq P hp x) hb,
      fun x y h => finish_hits hq P x y (hR x y h)⟩
  | cons a as ih =>
    refine ⟨rule hq P a,rule_cap hq P hp a,?_⟩
    apply ih (next q P a) (next_valid q P a) (advance false R (rule hq P a))
    · intro y z h
      obtain ⟨_,x,hxy,hm⟩ := h
      apply Classical.byContradiction
      intro hn
      exact hm (rule_hits hq P a x y z (hR x y hxy) hn)
    · rw [next_width]
      exact hb

theorem sufficient {q a b : Nat} (hq : 0<q) (as : List Nat)
    (h : density q false a as ≤ b) : WinsPath q false a as b := by
  refine ⟨first hq a,first_cap hq a,?_⟩
  apply pattern_sufficient hq as (.interval (q-a)) (by simp [valid]) _ (first_invariant hq a)
  exact h

/-- The complete finite ordinary (unrestricted-coloring) path criterion,
    for any number of vertices >=2 and arbitrary integer budgets. -/
theorem ordinary_exact {q a b : Nat} (hq : 0<q) (as : List Nat) :
    WinsPath q false a as b ↔ density q false a as ≤ b :=
  ⟨necessary hq false as,sufficient hq as⟩

-- A proper game cannot be harder than an ordinary one. The converse is
-- not true, and the next lemma provides a budget-one relaxation instead.
theorem canWin_restrict {q b : Nat} (as : List Nat) (R S : Rel q)
    (hRS : ∀ x y, R x y → S x y) (h : CanWin false S as b) : CanWin true R as b := by
  induction as generalizing R S with
  | nil =>
    obtain ⟨T,ht,hh⟩ := h
    exact ⟨T,ht,fun x y h => hh x y (hRS x y h)⟩
  | cons a as ih =>
    obtain ⟨M,hm,hM⟩ := h
    refine ⟨M,hm,ih (advance true R M) (advance false S M) ?_ hM⟩
    intro y z h
    obtain ⟨_,x,hx,hy⟩ := h
    exact ⟨Or.inl rfl,x,hRS x y hx,hy⟩

theorem ordinary_to_proper {q a b : Nat} (as : List Nat)
    (h : WinsPath q false a as b) : WinsPath q true a as b := by
  obtain ⟨L,hl,hwin⟩ := h
  exact ⟨L,hl,canWin_restrict as _ _ (fun x y h => ⟨Or.inl rfl,h.2⟩) hwin⟩

-- Compare the proper lower density with the ordinary recurrence using
-- one extra guess per vertex, not the naive degree-two overhead.
theorem step_compare {q r s a : Nat} (hrs : r≤s) (hs : s≤q) :
    step q false r (a+1) ≤ step q true s a := by
  unfold step
  by_cases hr : r=0
  · simp [hr]
  · have hs0 : s≠0 := by omega
    simp [hr,hs0,base]
    have h1 : q*a/s ≤ q*a/r := Nat.div_le_div_left hrs (by omega)
    have h2 : q*a/s+1 ≤ q*(a+1)/s := by
      have hm : q*a+s ≤ q*(a+1) := by rw [Nat.mul_add,Nat.mul_one]; omega
      have hh := Nat.div_le_div_right (c:=s) hm
      rw [Nat.add_div_right _ (by omega)] at hh
      exact hh
    have h3 : q*(a+1)/s ≤ q*(a+1)/r := Nat.div_le_div_left hrs (by omega)
    omega

theorem step_le (q : Nat) (p : Bool) (r a : Nat) : step q p r a ≤ q := by
  unfold step
  split
  · exact Nat.zero_le _
  · exact Nat.le_trans (Nat.sub_le _ _) (by cases p <;> simp [base])

theorem fold_compare (q : Nat) (as : List Nat) (r s : Nat) (hrs : r≤s) (hs : s≤q) :
    (as.map (·+1)).foldl (step q false) r ≤ as.foldl (step q true) s := by
  induction as generalizing r s with
  | nil => exact hrs
  | cons a as ih => exact ih _ _ (step_compare hrs hs) (step_le q true s a)

theorem proper_to_ordinary_plus_one {q a b : Nat} (hq : 0<q) (as : List Nat)
    (h : WinsPath q true a as b) : WinsPath q false (a+1) (as.map (·+1)) b := by
  apply sufficient hq
  apply Nat.le_trans _ (necessary hq true as h)
  apply fold_compare
  · simp [base]; omega
  · simp [base]; omega

-- Independent, literal coloring-word formulation. The length of the list of
-- middle rules fixes the number of internal vertices; a tail of another
-- length is not a coloring of this path and cannot be a losing word.
def Caps {q : Nat} : List Nat → List (Mid q) → Prop
  | [], [] => True
  | a::as, M::ms => (∀ x z, (M x z).length ≤ a) ∧ Caps as ms
  | _, _ => False

def LoseTail {q : Nat} (p : Bool) (T : End q) :
    List (Mid q) → Fin q → Fin q → List (Fin q) → Prop
  | [], x, y, [] => y ∉ T x
  | M::ms, x, y, z::zs => Allowed p y z ∧ y ∉ M x z ∧ LoseTail p T ms y z zs
  | _, _, _, _ => False

def LiteralWins (q : Nat) (p : Bool) (a : Nat) (as : List Nat) (b : Nat) : Prop :=
  ∃ (L T : End q) (ms : List (Mid q)),
    (∀ y, (L y).length ≤ a) ∧ (∀ x, (T x).length ≤ b) ∧ Caps as ms ∧
    ∀ x y zs, Allowed p x y → x ∉ L y → ¬ LoseTail p T ms x y zs

theorem canWin_literal {q b : Nat} (p : Bool) (as : List Nat) (R : Rel q) :
    CanWin p R as b ↔ ∃ (T : End q) (ms : List (Mid q)),
      (∀ x, (T x).length ≤ b) ∧ Caps as ms ∧
      ∀ x y zs, R x y → ¬ LoseTail p T ms x y zs := by
  induction as generalizing R with
  | nil =>
    constructor
    · intro h
      obtain ⟨T,ht,hh⟩ := h
      refine ⟨T,[],ht,True.intro,?_⟩
      intro x y zs hr
      cases zs with
      | nil => exact fun hm => hm (hh x y hr)
      | cons z zs => simp [LoseTail]
    · intro h
      obtain ⟨T,ms,ht,hcaps,hh⟩ := h
      cases ms with
      | nil =>
        refine ⟨T,ht,?_⟩
        intro x y hr
        apply Classical.byContradiction
        intro hn
        exact hh x y [] hr hn
      | cons M ms => simp [Caps] at hcaps
  | cons a as ih =>
    constructor
    · intro h
      obtain ⟨M,hm,hM⟩ := h
      obtain ⟨T,ms,ht,hcaps,hh⟩ := (ih (advance p R M)).mp hM
      refine ⟨T,M::ms,ht,⟨hm,hcaps⟩,?_⟩
      intro x y zs hr hn
      cases zs with
      | nil => exact hn
      | cons z zs =>
        obtain ⟨ha,hmiss,htail⟩ := hn
        exact hh y z zs ⟨ha,x,hr,hmiss⟩ htail
    · intro h
      obtain ⟨T,ms,ht,hcaps,hh⟩ := h
      cases ms with
      | nil => simp [Caps] at hcaps
      | cons M ms =>
        obtain ⟨hm,hcaps⟩ := hcaps
        refine ⟨M,hm,(ih (advance p R M)).mpr ⟨T,ms,ht,hcaps,?_⟩⟩
        intro y z zs hR hn
        obtain ⟨ha,x,hr,hmiss⟩ := hR
        exact hh x y (z::zs) hr ⟨ha,hmiss,hn⟩

theorem wins_literal {q a b : Nat} (p : Bool) (as : List Nat) :
    WinsPath q p a as b ↔ LiteralWins q p a as b := by
  constructor
  · intro h
    obtain ⟨L,hl,hwin⟩ := h
    obtain ⟨T,ms,ht,hcaps,hh⟩ := (canWin_literal p as _).mp hwin
    exact ⟨L,T,ms,hl,ht,hcaps,fun x y zs ha hm => hh x y zs ⟨ha,hm⟩⟩
  · intro h
    obtain ⟨L,T,ms,hl,ht,hcaps,hh⟩ := h
    exact ⟨L,hl,(canWin_literal p as _).mpr ⟨T,ms,ht,hcaps,fun x y zs hR => hh x y zs hR.1 hR.2⟩⟩

theorem literal_ordinary_exact {q a b : Nat} (hq : 0<q) (as : List Nat) :
    LiteralWins q false a as b ↔ density q false a as ≤ b :=
  (wins_literal false as).symm.trans (ordinary_exact hq as)

theorem literal_proper_necessary {q a b : Nat} (hq : 0<q) (as : List Nat)
    (h : LiteralWins q true a as b) : density q true a as ≤ b :=
  necessary hq true as ((wins_literal true as).mpr h)

theorem literal_plus_one {q a b : Nat} (hq : 0<q) (as : List Nat)
    (h : LiteralWins q true a as b) : LiteralWins q false (a+1) (as.map (·+1)) b :=
  (wins_literal false _).mp (proper_to_ordinary_plus_one hq as ((wins_literal true as).mpr h))

#print axioms necessary
#print axioms ordinary_exact
#print axioms ordinary_to_proper
#print axioms proper_to_ordinary_plus_one
#print axioms canWin_literal
#print axioms literal_ordinary_exact
#print axioms literal_proper_necessary
#print axioms literal_plus_one
end OrdinaryPathExact9
