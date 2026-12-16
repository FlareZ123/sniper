import Std

/-! Independent formalization of TheoremDB P3724, with ordinary kernel-checked
    finite upper certificates and an interval potential lower certificate.
    BitVec 4 is Z/16Z, not a bounded-word approximation to a larger state set. -/
namespace CyclicReset97
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option Elab.async false
abbrev V := BitVec 4
abbrev Mask := BitVec 16
inductive Letter where
  | a | b | c
  deriving DecidableEq, Repr
structure Automaton where
  bs : V
  bt : V
  cs : V
  ct : V
  deriving Repr

def valid (A : Automaton) : Prop :=
  A.bs ≠ A.bt ∧ A.cs ≠ A.ct ∧ (A.bs ≠ A.cs ∨ A.bt ≠ A.ct)

def step (A : Automaton) (l : Letter) (x : V) : V :=
  match l with
  | .a => x + 1
  | .b => if x = A.bs then A.bt else x
  | .c => if x = A.cs then A.ct else x

def run (A : Automaton) : List Letter → V → V
  | [], x => x
  | l :: w, x => run A w (step A l x)

def resets (A : Automaton) (w : List Letter) : Prop :=
  ∃ y : V, ∀ x : V, run A w x = y

def normal (d p e : V) : Automaton := ⟨0,d,p,p+e⟩
def norm (A : Automaton) : Automaton := normal (A.bt-A.bs) (A.cs-A.bs) (A.ct-A.cs)

theorem sub_right_eq (x y t : V) : x-t = y-t ↔ x = y := by
  constructor
  · intro h
    have hh := congrArg (fun z : V => z+t) h
    rw [BitVec.sub_add_cancel, BitVec.sub_add_cancel] at hh
    exact hh
  · rintro rfl
    rfl

theorem sub_zero_iff (x y : V) : x-y = 0 ↔ x=y := by
  rw [BitVec.sub_eq_iff_eq_add]
  simp

theorem diff_add (x y t : V) : (x-t)+(y-x) = y-t := by
  rw [BitVec.sub_add_comm, BitVec.add_comm x (y-x), BitVec.sub_add_cancel]

theorem step_norm (A : Automaton) (l : Letter) (x : V) :
    step (norm A) l (x-A.bs) = step A l x - A.bs := by
  cases l with
  | a => exact BitVec.sub_add_comm
  | b =>
    change (if x-A.bs = 0 then A.bt-A.bs else x-A.bs) = (if x=A.bs then A.bt else x)-A.bs
    simp only [sub_zero_iff]
    split <;> rfl
  | c =>
    change (if x-A.bs = A.cs-A.bs then (A.cs-A.bs)+(A.ct-A.cs) else x-A.bs) =
      (if x=A.cs then A.ct else x)-A.bs
    simp only [sub_right_eq, diff_add]
    split <;> rfl

theorem run_norm (A : Automaton) (w : List Letter) (x : V) :
    run (norm A) w (x-A.bs) = run A w x - A.bs := by
  induction w generalizing x with
  | nil => rfl
  | cons l w ih => simp only [run, step_norm, ih]

theorem resets_norm_iff (A : Automaton) (w : List Letter) :
    resets (norm A) w ↔ resets A w := by
  constructor
  · rintro ⟨y,hy⟩
    refine ⟨y+A.bs, ?_⟩
    intro x
    have h := hy (x-A.bs)
    rw [run_norm] at h
    have hh := congrArg (fun z : V => z+A.bs) h
    rw [BitVec.sub_add_cancel] at hh
    exact hh
  · rintro ⟨y,hy⟩
    refine ⟨y-A.bs, ?_⟩
    intro x
    have eq : x + A.bs - A.bs = x := BitVec.add_sub_cancel x A.bs
    have h := run_norm A w (x+A.bs)
    rw [eq, hy] at h
    exact h

def parity (x : V) : Nat := x.toNat % 2

theorem parity_add (x y : V) : parity (x+y) = (parity x + parity y) % 2 := by
  unfold parity
  rw [BitVec.toNat_add, Nat.mod_mod_of_dvd _ (show 2 ∣ 2^4 from by decide), Nat.add_mod]

theorem parity_unit (s t x : V) (h : parity s = parity t) :
    parity (if x=s then t else x) = parity x := by
  split
  · rename_i h'
    rw [h',h]
  · rfl

theorem parity_step (d p e x y : V) (l : Letter)
    (hd : parity d = 0) (he : parity e = 0) (h : parity x ≠ parity y) :
    parity (step (normal d p e) l x) ≠ parity (step (normal d p e) l y) := by
  cases l with
  | a =>
    change parity (x+1) ≠ parity (y+1)
    rw [parity_add, parity_add]
    have hone : parity 1 = 1 := by decide
    rw [hone]
    have hx : parity x < 2 := Nat.mod_lt _ (by decide)
    have hy : parity y < 2 := Nat.mod_lt _ (by decide)
    omega
  | b =>
    have hb : parity 0 = parity d := by rw [hd]; decide
    change parity (if x=0 then d else x) ≠ parity (if y=0 then d else y)
    rw [parity_unit _ _ _ hb, parity_unit _ _ _ hb]
    exact h
  | c =>
    have hc : parity p = parity (p+e) := by
      rw [parity_add, he, Nat.add_zero]
      unfold parity
      rw [Nat.mod_mod]
    change parity (if x=p then p+e else x) ≠ parity (if y=p then p+e else y)
    rw [parity_unit _ _ _ hc, parity_unit _ _ _ hc]
    exact h

theorem parity_run (d p e x y : V) (w : List Letter)
    (hd : parity d = 0) (he : parity e = 0) (h : parity x ≠ parity y) :
    parity (run (normal d p e) w x) ≠ parity (run (normal d p e) w y) := by
  induction w generalizing x y with
  | nil => exact h
  | cons l w ih => exact ih _ _ (parity_step d p e x y l hd he h)

theorem parity_nonsync (d p e : V) (hd : parity d = 0) (he : parity e = 0) :
    ¬ ∃ w, resets (normal d p e) w := by
  rintro ⟨w,z,hz⟩
  have h := parity_run d p e 0 1 w hd he (by decide)
  rw [hz 0, hz 1] at h
  exact h rfl

/-! Exact inverse images. Masks are extensional sets of the sixteen states. -/
def has (m : Mask) (x : V) : Bool := m.getLsbD x.toNat
def singleton (x : V) : Mask := BitVec.twoPow 16 x.toNat
def full : Mask := BitVec.allOnes 16

def preUnit (s t : V) (m : Mask) : Mask :=
  if has m t then m ||| singleton s else m &&& ~~~singleton s

def pre (A : Automaton) (l : Letter) (m : Mask) : Mask :=
  match l with
  | .a => m.rotateRight 1
  | .b => preUnit A.bs A.bt m
  | .c => preUnit A.cs A.ct m

theorem has_singleton (s x : V) : has (singleton s) x = true ↔ x = s := by
  have hs : s.toNat < 16 := s.isLt
  unfold has singleton
  rw [BitVec.getLsbD_twoPow]
  simp [hs, BitVec.toNat_eq, eq_comm]

theorem has_full (x : V) : has full x = true := by
  unfold has full
  rw [BitVec.getLsbD_allOnes]
  exact decide_eq_true x.isLt

theorem has_or (a b : Mask) (x : V) : has (a ||| b) x = (has a x || has b x) := by
  exact BitVec.getLsbD_or

theorem has_and (a b : Mask) (x : V) : has (a &&& b) x = (has a x && has b x) := by
  exact BitVec.getLsbD_and

theorem has_not (a : Mask) (x : V) : has (~~~a) x = !has a x := by
  have hx : x.toNat < 16 := x.isLt
  unfold has
  rw [BitVec.getLsbD_not]
  simp [hx]

theorem has_preUnit (s t x : V) (m : Mask) :
    has (preUnit s t m) x = has m (if x=s then t else x) := by
  by_cases hx : x=s
  · subst x
    have hb := (has_singleton s s).mpr rfl
    unfold preUnit
    split
    · rename_i ht
      rw [has_or, hb, ite_eq_left (show s=s from rfl)]
      simp [ht]
    · rename_i ht
      rw [has_and, has_not, hb, ite_eq_left (show s=s from rfl)]
      have hf : has m t = false := Bool.eq_false_iff.mpr ht
      simp [hf]
  · have hb : has (singleton s) x = false := Bool.eq_false_iff.mpr (fun h => hx ((has_singleton s x).mp h))
    unfold preUnit
    split
    · rw [has_or, hb]; simp
    · rw [has_and, has_not, hb]; simp

theorem has_rotate (m : Mask) (x : V) : has (m.rotateRight 1) x = has m (x+1) := by
  unfold has
  rw [BitVec.getLsbD_rotateRight, BitVec.toNat_add]
  have hx : x.toNat < 16 := x.isLt
  have h1 : (1 : V).toNat = 1 := rfl
  rw [h1]
  change (if x.toNat < 15 then m.getLsbD (1+x.toNat) else
    decide (x.toNat < 16) && m.getLsbD (x.toNat-15)) = m.getLsbD ((x.toNat+1)%16)
  split
  · rename_i h
    have he : (x.toNat+1)%16 = 1+x.toNat := by omega
    rw [he]
  · rename_i h
    have he : (x.toNat+1)%16 = x.toNat-15 := by omega
    rw [he]
    simp [hx]

theorem has_pre (A : Automaton) (l : Letter) (m : Mask) (x : V) :
    has (pre A l m) x = has m (step A l x) := by
  cases l
  · exact has_rotate m x
  · exact has_preUnit A.bs A.bt x m
  · exact has_preUnit A.cs A.ct x m

def preWord (A : Automaton) : List Letter → Mask → Mask
  | [], m => m
  | l :: w, m => pre A l (preWord A w m)

theorem has_preWord (A : Automaton) (w : List Letter) (m : Mask) (x : V) :
    has (preWord A w m) x = has m (run A w x) := by
  induction w generalizing x with
  | nil => rfl
  | cons l w ih => simp only [preWord, run, has_pre, ih]

theorem full_pre_resets (A : Automaton) (w : List Letter) (s : V)
    (h : preWord A w (singleton s) = full) : resets A w := by
  refine ⟨s, ?_⟩
  intro x
  apply (has_singleton s (run A w x)).mp
  rw [← has_preWord, h]
  exact has_full x

/-! Constructive upper certificate: grow inverse images at each phase, with
    b,c,b sufficient for two unitary maps. No correctness of greedy optimality
    is assumed: every recorded move is a genuine inverse operation. -/
structure Search where
  mask : Mask
  cost : Nat
  deriving Repr

def advance (A : Automaton) (l : Letter) (s : Search) : Search :=
  ⟨pre A l s.mask, s.cost+1⟩

def grow (A : Automaton) (l : Letter) (s t : V) (q : Search) : Search :=
  if !(has q.mask s) && has q.mask t then advance A l q else q

def closure (A : Automaton) (q : Search) : Search :=
  let q := grow A .b A.bs A.bt q
  let q := grow A .c A.cs A.ct q
  grow A .b A.bs A.bt q

def search (A : Automaton) : Nat → Search → Search
  | 0, q => closure A q
  | k+1, q =>
    let t := closure A q
    if t.mask = full then t else search A k (advance A .a t)

def attainable (A : Automaton) (s : V) (q : Search) : Prop :=
  ∃ w : List Letter, w.length = q.cost ∧ preWord A w (singleton s) = q.mask

theorem advance_attainable (A : Automaton) (l : Letter) (s : V) (q : Search)
    (h : attainable A s q) : attainable A s (advance A l q) := by
  obtain ⟨w, hw, hp⟩ := h
  exact ⟨l::w, by simp [advance, hw], by simp [advance, preWord, hp]⟩

theorem grow_attainable (A : Automaton) (l : Letter) (s u v : V) (q : Search)
    (h : attainable A s q) : attainable A s (grow A l u v q) := by
  unfold grow
  split
  · exact advance_attainable A l s q h
  · exact h

theorem closure_attainable (A : Automaton) (s : V) (q : Search)
    (h : attainable A s q) : attainable A s (closure A q) := by
  unfold closure
  exact grow_attainable _ _ _ _ _ _ (grow_attainable _ _ _ _ _ _ (grow_attainable _ _ _ _ _ _ h))

theorem search_attainable (A : Automaton) (s : V) (k : Nat) (q : Search)
    (h : attainable A s q) : attainable A s (search A k q) := by
  induction k generalizing q with
  | zero => exact closure_attainable A s q h
  | succ k ih =>
    simp only [search]
    split
    · exact closure_attainable A s q h
    · exact ih _ (advance_attainable A .a s _ (closure_attainable A s q h))

def tryStart (A : Automaton) (s : V) (B : Nat) : Bool :=
  let q := search A 181 ⟨singleton s, 0⟩
  (q.mask == full) && decide (q.cost ≤ B)

theorem tryStart_sound (A : Automaton) (s : V) (B : Nat) (h : tryStart A s B = true) :
    ∃ w : List Letter, resets A w ∧ w.length ≤ B := by
  let q := search A 181 ⟨singleton s, 0⟩
  change ((q.mask == full) && decide (q.cost ≤ B)) = true at h
  have hm : q.mask = full := by simpa using (Bool.and_eq_true _ _).mp h |>.1
  have hc : q.cost ≤ B := by simpa using (Bool.and_eq_true _ _).mp h |>.2
  have ha : attainable A s q := search_attainable A s 181 _ ⟨[], rfl, rfl⟩
  obtain ⟨w, hw, hp⟩ := ha
  exact ⟨w, full_pre_resets A w s (hp.trans hm), hw ▸ hc⟩

/-! Each finite check is an explicit decision about all parameter values.
    Equal or invalid letters and parity-obstructed cases are excluded. -/
def extremal (d p e : V) : Prop := d = 3 ∧ e = 3 ∧ (p = 1 ∨ p = 15)
def bound (d p e : V) : Nat := if d = 3 ∧ e = 3 ∧ (p = 1 ∨ p = 15) then 196 else 195

def checked (d p e : V) : Bool :=
  if d = 0 ∨ e = 0 ∨ (p = 0 ∧ e = d) ∨ (parity d = 0 ∧ parity e = 0) then true
  else tryStart (normal d p e) d (bound d p e) || tryStart (normal d p e) (p+e) (bound d p e)

theorem checked_sound (d p e : V) (hd : d ≠ 0) (he : e ≠ 0)
    (hne : ¬ (p = 0 ∧ e = d)) (hs : ∃ w, resets (normal d p e) w)
    (h : checked d p e = true) :
    ∃ w, resets (normal d p e) w ∧ w.length ≤ bound d p e := by
  have hpar : ¬ (parity d = 0 ∧ parity e = 0) := by
    rintro ⟨h1,h2⟩
    exact parity_nonsync d p e h1 h2 hs
  have hskip : ¬ (d = 0 ∨ e = 0 ∨ (p = 0 ∧ e = d) ∨ (parity d = 0 ∧ parity e = 0)) := by
    intro hh
    rcases hh with hh | hh | hh | hh
    · exact hd hh
    · exact he hh
    · exact hne hh
    · exact hpar hh
  unfold checked at h
  rw [ite_eq_right hskip] at h
  rcases (Bool.or_eq_true _ _).mp h with h1 | h2
  · exact tryStart_sound _ _ _ h1
  · exact tryStart_sound _ _ _ h2

theorem normal_params (A : Automaton) (h : valid A) :
    A.bt-A.bs ≠ 0 ∧ A.ct-A.cs ≠ 0 ∧
      ¬ (A.cs-A.bs = 0 ∧ A.ct-A.cs = A.bt-A.bs) := by
  obtain ⟨hb,hc,hne⟩ := h
  refine ⟨?_,?_,?_⟩
  · intro hh
    exact hb ((sub_zero_iff _ _).mp hh).symm
  · intro hh
    exact hc ((sub_zero_iff _ _).mp hh).symm
  · rintro ⟨hp,he⟩
    have hcs := (sub_zero_iff _ _).mp hp
    rw [hcs] at he
    have hct := (sub_right_eq _ _ _).mp he
    rcases hne with h | h
    · exact h hcs.symm
    · exact h hct.symm

/-! Lower bound: overapproximate all inverse words by an inflationary interval
    process. The interval contains r + 3*j for 0 <= j <= k, where k:V.
    A nonexpanding inverse unitary step is simply ignored. -/
def witness : Automaton := normal 3 1 3
structure Interval where
  r : V
  k : V
  deriving Repr

def contains (I : Interval) (x : V) : Bool := ((x-I.r)*11).ule I.k

def igrow (l : Letter) (I : Interval) : Interval :=
  match l with
  | .a => ⟨I.r-1,I.k⟩
  | .b => if I.k ≠ 15 ∧ I.r = 3 then ⟨0,I.k+1⟩ else I
  | .c => if I.k ≠ 15 ∧ I.r = 4 then ⟨1,I.k+1⟩ else I

theorem igrow_a_check : ∀ r k x : V,
    contains ⟨r,k⟩ (step witness .a x) = true → contains (igrow .a ⟨r,k⟩) x = true := by decide +kernel

theorem igrow_b_check : ∀ r k x : V,
    contains ⟨r,k⟩ (step witness .b x) = true → contains (igrow .b ⟨r,k⟩) x = true := by decide +kernel

theorem igrow_c_check : ∀ r k x : V,
    contains ⟨r,k⟩ (step witness .c x) = true → contains (igrow .c ⟨r,k⟩) x = true := by decide +kernel

theorem igrow_sound (l : Letter) (I : Interval) (x : V) :
    contains I (step witness l x) = true → contains (igrow l I) x = true := by
  cases I with | mk r k =>
    cases l
    · exact igrow_a_check r k x
    · exact igrow_b_check r k x
    · exact igrow_c_check r k x

def irun : List Letter → Interval → Interval
  | [], I => I
  | l::w, I => igrow l (irun w I)

theorem irun_sound (w : List Letter) (I : Interval) (x : V) :
    contains I (run witness w x) = true → contains (irun w I) x = true := by
  induction w generalizing x with
  | nil => exact id
  | cons l w ih =>
    intro h
    exact igrow_sound l (irun w I) x (ih (step witness l x) h)

def bonus (r : V) : Nat := if r = 0 then 1 else if r = 1 then 0 else 17-r.toNat

def potential (I : Interval) : Nat :=
  if I.k = 0 then 0 else 14*I.k.toNat - 14 + bonus I.r

/-! Exact scalar one-step bound, certified independently for every r,k. -/
theorem pot_a : ∀ r k : V, potential (igrow .a ⟨r,k⟩) ≤ potential ⟨r,k⟩ + 1 := by decide
theorem pot_b : ∀ r k : V, potential (igrow .b ⟨r,k⟩) ≤ potential ⟨r,k⟩ + 1 := by decide
theorem pot_c : ∀ r k : V, potential (igrow .c ⟨r,k⟩) ≤ potential ⟨r,k⟩ + 1 := by decide

theorem potential_step (l : Letter) (I : Interval) :
    potential (igrow l I) ≤ potential I + 1 := by
  cases I with | mk r k =>
    cases l
    · exact pot_a r k
    · exact pot_b r k
    · exact pot_c r k

theorem potential_run (w : List Letter) (I : Interval) :
    potential (irun w I) ≤ potential I + w.length := by
  induction w with
  | nil => simp [irun]
  | cons l w ih =>
    have h := potential_step l (irun w I)
    simp only [irun, List.length_cons]
    omega

theorem full_interval_check : ∀ r k : V, contains ⟨r,k⟩ (r-3) = true → k = 15 := by decide +kernel

theorem full_interval (I : Interval) (h : ∀ x, contains I x = true) : I.k = 15 := by
  cases I with | mk r k => exact full_interval_check r k (h (r-3))

theorem full_potential : ∀ r : V, 196 ≤ potential ⟨r,15⟩ := by decide

theorem full_potential_interval (I : Interval) (hk : I.k = 15) : 196 ≤ potential I := by
  cases I with | mk r k =>
    change k = 15 at hk
    subst k
    exact full_potential r

theorem witness_lower (w : List Letter) (h : resets witness w) : 196 ≤ w.length := by
  obtain ⟨s, hs⟩ := h
  let I : Interval := irun w ⟨s,0⟩
  have hfull : ∀ x, contains I x = true := by
    intro x
    apply irun_sound w ⟨s,0⟩ x
    rw [hs x]
    exact (show ∀ z : V, contains ⟨z,0⟩ z = true from by decide) s
  have hk := full_interval I hfull
  have hpot : 196 ≤ potential I := full_potential_interval I hk
  have hp := potential_run w ⟨s,0⟩
  change potential I ≤ potential ⟨s,0⟩ + w.length at hp
  have hz : potential ⟨s,0⟩ = 0 := by simp [potential]
  rw [hz, Nat.zero_add] at hp
  omega

def witness_word : List Letter :=
  (List.replicate 13 (.c :: List.replicate 13 .a)).flatten ++
  [.c] ++ List.replicate 12 .a ++ [.b]

theorem witness_word_check : witness_word.length = 196 ∧
    preWord witness witness_word (singleton 3) = full := by decide

theorem witness_attains : resets witness witness_word ∧ witness_word.length = 196 :=
  ⟨full_pre_resets witness witness_word 3 witness_word_check.2, witness_word_check.1⟩


/-! Exhaustive kernel evaluation; one row for each of the 16 values of d.
    The rows use ordinary decide +kernel, not native_decide or an external oracle. -/
theorem row0 : ∀ p e : V, checked 0 p e = true := by decide +kernel
theorem row1 : ∀ p e : V, checked 1 p e = true := by decide +kernel
theorem row2 : ∀ p e : V, checked 2 p e = true := by decide +kernel
theorem row3 : ∀ p e : V, checked 3 p e = true := by decide +kernel
theorem row4 : ∀ p e : V, checked 4 p e = true := by decide +kernel
theorem row5 : ∀ p e : V, checked 5 p e = true := by decide +kernel
theorem row6 : ∀ p e : V, checked 6 p e = true := by decide +kernel
theorem row7 : ∀ p e : V, checked 7 p e = true := by decide +kernel
theorem row8 : ∀ p e : V, checked 8 p e = true := by decide +kernel
theorem row9 : ∀ p e : V, checked 9 p e = true := by decide +kernel
theorem row10 : ∀ p e : V, checked 10 p e = true := by decide +kernel
theorem row11 : ∀ p e : V, checked 11 p e = true := by decide +kernel
theorem row12 : ∀ p e : V, checked 12 p e = true := by decide +kernel
theorem row13 : ∀ p e : V, checked 13 p e = true := by decide +kernel
theorem row14 : ∀ p e : V, checked 14 p e = true := by decide +kernel
theorem row15 : ∀ p e : V, checked 15 p e = true := by decide +kernel

theorem checked_all (d p e : V) : checked d p e = true := by
  have hd : d = 0 ∨ d = 1 ∨ d = 2 ∨ d = 3 ∨ d = 4 ∨ d = 5 ∨ d = 6 ∨ d = 7 ∨ d = 8 ∨ d = 9 ∨ d = 10 ∨ d = 11 ∨ d = 12 ∨ d = 13 ∨ d = 14 ∨ d = 15 := (show ∀ d : V, d = 0 ∨ d = 1 ∨ d = 2 ∨ d = 3 ∨ d = 4 ∨ d = 5 ∨ d = 6 ∨ d = 7 ∨ d = 8 ∨ d = 9 ∨ d = 10 ∨ d = 11 ∨ d = 12 ∨ d = 13 ∨ d = 14 ∨ d = 15 from by decide) d
  rcases hd with h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h <;> subst d
  · exact row0 p e
  · exact row1 p e
  · exact row2 p e
  · exact row3 p e
  · exact row4 p e
  · exact row5 p e
  · exact row6 p e
  · exact row7 p e
  · exact row8 p e
  · exact row9 p e
  · exact row10 p e
  · exact row11 p e
  · exact row12 p e
  · exact row13 p e
  · exact row14 p e
  · exact row15 p e

theorem bound_le (d p e : V) : bound d p e ≤ 196 := by
  unfold bound
  split <;> decide

theorem normalized_upper (d p e : V) (hd : d ≠ 0) (he : e ≠ 0)
    (hne : ¬ (p = 0 ∧ e = d)) (hs : ∃ w, resets (normal d p e) w) :
    ∃ w, resets (normal d p e) w ∧ w.length ≤ bound d p e :=
  checked_sound d p e hd he hne hs (checked_all d p e)

theorem upper_all (A : Automaton) (hv : valid A) (hs : ∃ w, resets A w) :
    ∃ w, resets A w ∧ w.length ≤ bound (A.bt-A.bs) (A.cs-A.bs) (A.ct-A.cs) := by
  obtain ⟨hd,he,hne⟩ := normal_params A hv
  have hs' : ∃ w, resets (norm A) w := by
    obtain ⟨w, hw⟩ := hs
    exact ⟨w, (resets_norm_iff A w).mpr hw⟩
  obtain ⟨w,hw,hl⟩ := normalized_upper _ _ _ hd he hne hs'
  exact ⟨w, (resets_norm_iff A w).mp hw, hl⟩

def swap (A : Automaton) : Automaton := ⟨A.cs,A.ct,A.bs,A.bt⟩
def swapLetter : Letter → Letter
  | .a => .a
  | .b => .c
  | .c => .b

theorem swap_step (A : Automaton) (l : Letter) (x : V) :
    step (swap A) (swapLetter l) x = step A l x := by cases l <;> rfl

theorem swap_run (A : Automaton) (w : List Letter) (x : V) :
    run (swap A) (w.map swapLetter) x = run A w x := by
  induction w generalizing x with
  | nil => rfl
  | cons l w ih => simp only [List.map_cons, run, swap_step, ih]

theorem swap_resets (A : Automaton) (w : List Letter) (h : resets A w) :
    resets (swap A) (w.map swapLetter) := by
  obtain ⟨y,hy⟩ := h
  exact ⟨y, fun x => (swap_run A w x).trans (hy x)⟩

theorem witness15_lower (w : List Letter) (h : resets (normal 3 15 3) w) : 196 ≤ w.length := by
  have h1 := swap_resets _ _ h
  have h2 := (resets_norm_iff (swap (normal 3 15 3)) (w.map swapLetter)).mpr h1
  have heq : norm (swap (normal 3 15 3)) = witness := by rfl
  rw [heq] at h2
  have h3 := witness_lower (w.map swapLetter) h2
  simpa only [List.length_map] using h3

theorem normalized_extremal_iff (d p e : V) (hd : d ≠ 0) (he : e ≠ 0)
    (hne : ¬ (p = 0 ∧ e = d)) (hs : ∃ w, resets (normal d p e) w) :
    (∀ w, resets (normal d p e) w → 196 ≤ w.length) ↔ extremal d p e := by
  constructor
  · intro h
    by_cases hn : extremal d p e
    · exact hn
    · exfalso
      obtain ⟨w, hw, hl⟩ := normalized_upper d p e hd he hne hs
      have hb : bound d p e = 195 := by
        change ¬ (d = 3 ∧ e = 3 ∧ (p = 1 ∨ p = 15)) at hn
        unfold bound
        exact ite_eq_right hn
      rw [hb] at hl
      have hh := h w hw
      omega
  · rintro ⟨rfl, rfl, hp⟩ w hw
    rcases hp with rfl | rfl
    · exact witness_lower w hw
    · exact witness15_lower w hw

/-! Full original question, not just a finite arithmetic gate.  All valid
    configurations and all arbitrarily long words are quantified. -/
theorem P3724 :
    (∀ A : Automaton, valid A → (∃ w, resets A w) →
      ∃ w, resets A w ∧ w.length ≤ 196) ∧
    (∃ A : Automaton, valid A ∧ (∃ w, resets A w ∧ w.length = 196) ∧
      (∀ w, resets A w → 196 ≤ w.length)) := by
  constructor
  · intro A hv hs
    obtain ⟨w, hw, hl⟩ := upper_all A hv hs
    exact ⟨w, hw, Nat.le_trans hl (bound_le _ _ _)⟩
  · refine ⟨witness, ?_, ⟨witness_word, witness_attains⟩, witness_lower⟩
    unfold valid witness normal
    decide

/-! Stronger exact equality classification, without a normalization hypothesis. -/
theorem exact_maximizers (A : Automaton) (hv : valid A) (hs : ∃ w, resets A w) :
    (∀ w, resets A w → 196 ≤ w.length) ↔
    extremal (A.bt-A.bs) (A.cs-A.bs) (A.ct-A.cs) := by
  obtain ⟨hd,he,hne⟩ := normal_params A hv
  have hs' : ∃ w, resets (norm A) w := by
    obtain ⟨w, hw⟩ := hs
    exact ⟨w, (resets_norm_iff A w).mpr hw⟩
  have hh := normalized_extremal_iff _ _ _ hd he hne hs'
  constructor
  · intro h
    apply hh.mp
    intro w hw
    exact h w ((resets_norm_iff A w).mp hw)
  · intro h w hw
    exact hh.mpr h w ((resets_norm_iff A w).mpr hw)

#print axioms P3724
#print axioms exact_maximizers
#print axioms witness_lower
#print axioms checked_all
#print axioms has_preWord
#print axioms resets_norm_iff
end CyclicReset97
