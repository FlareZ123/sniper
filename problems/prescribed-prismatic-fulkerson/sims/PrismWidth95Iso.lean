import Std

namespace PrismWidth95

/- A doubled rim edge carries a two-element subset of five colours.
   The spoke colour c is absent from the incoming mask m; the outgoing
   mask is the complement of m union {c}. The two rims are read together. -/
structure State where
  a0 : Nat
  b0 : Nat
  a : Nat
  b : Nat
  r : Nat -- pending red spoke colour + 1, or zero
  s : Nat -- pending blue spoke colour + 1, or zero
  deriving DecidableEq, BEq, ReflBEq, LawfulBEq, Repr, Inhabited

def key (x : State) : Nat :=
  x.a0 + 32*x.b0 + 1024*x.a + 32768*x.b + 1048576*x.r + 8388608*x.s

def start : List State := [⟨3,3,3,3,0,0⟩, ⟨3,5,3,5,0,0⟩, ⟨3,12,3,12,0,0⟩]

def closed (x : State) : Bool := x.a == x.a0 && x.b == x.b0 && x.r == 0 && x.s == 0

-- Letters 0=common new label, 1=open two distinct labels,
-- 2=replace pending red label, 3=replace pending blue label,
-- 4=consume both pending labels. Width is 0 or 1.
def allowed (w j : Nat) : Bool :=
  (w == 0 && (j == 0 || j == 1)) ||
  (w == 1 && (j == 0 || j == 2 || j == 3 || j == 4))

def nextW (w j : Nat) : Nat := if j == 1 then 1 else if j == 4 then 0 else w

def maskNext (m c : Nat) : Nat := (31 ^^^ m) ^^^ (2^c)

def canUse (j : Nat) (x : State) (cr cb : Nat) : Bool :=
  !x.a.testBit cr && !x.b.testBit cb &&
  (j != 0 || cr == cb) &&
  ((j != 2 && j != 4) || cb+1 == x.r) &&
  ((j != 3 && j != 4) || cr+1 == x.s)

def update (j : Nat) (x : State) (cr cb : Nat) : State :=
  ⟨x.a0, x.b0, maskNext x.a cr, maskNext x.b cb,
   if j == 4 then 0 else if j == 1 || j == 2 then cr+1 else x.r,
   if j == 4 then 0 else if j == 1 || j == 3 then cb+1 else x.s⟩

def step (w j : Nat) (x : State) : List State :=
  if allowed w j then
    (List.range 5).flatMap fun cr => (List.range 5).flatMap fun cb =>
      if canUse j x cr cb then [update j x cr cb] else []
  else []

theorem step_literal {w j : Nat} {x y : State} (h : y ∈ step w j x) :
    allowed w j = true ∧ ∃ cr cb, cr < 5 ∧ cb < 5 ∧
      canUse j x cr cb = true ∧ y = update j x cr cb := by
  unfold step at h
  split at h
  next ha =>
    obtain ⟨cr, hcr, hh⟩ := List.mem_flatMap.mp h
    obtain ⟨cb, hcb, hh⟩ := List.mem_flatMap.mp hh
    split at hh
    next hc =>
      exact ⟨ha, cr, cb, List.mem_range.mp hcr, List.mem_range.mp hcb,
        hc, by simpa using hh⟩
    next => simp at hh
  next => simp at h

-- Normalization only changes order and multiplicity. The checked subset
-- predicate is sound even on unsorted lists; sorting is only an optimization.
def norm (xs : List State) : List State :=
  (xs.mergeSort (fun a b => key a <= key b)).eraseDups

def nextSet (w j : Nat) (xs : List State) : List State :=
  norm (xs.flatMap (step w j))

theorem mem_nextSet {w j : Nat} {xs : List State} {y : State} :
    y ∈ nextSet w j xs ↔ ∃ x ∈ xs, y ∈ step w j x := by
  rw [nextSet, norm, List.mem_eraseDups, List.mem_mergeSort, List.mem_flatMap]

def subsetSorted : List State → List State → Bool
  | [], _ => true
  | _::_, [] => false
  | x::xs, y::ys =>
    if x == y then subsetSorted xs ys
    else if key x < key y then false
    else subsetSorted (x::xs) ys
termination_by xs ys => xs.length + ys.length

theorem subsetSorted_sound (xs ys : List State)
    (h : subsetSorted xs ys = true) : ∀ x ∈ xs, x ∈ ys := by
  induction xs, ys using subsetSorted.induct with
  | case1 => simp
  | case2 x xs => simp [subsetSorted] at h
  | case3 x xs y ys heq ih =>
    have ex : x = y := beq_iff_eq.mp heq
    subst y
    have hh : subsetSorted xs ys = true := by simpa [subsetSorted] using h
    intro z hz
    rcases List.mem_cons.mp hz with rfl | hz
    · simp
    · exact List.mem_cons_of_mem _ (ih hh z hz)
  | case4 x xs y ys hne hlt =>
    simp [subsetSorted, hne, hlt] at h
  | case5 x xs y ys hne hlt ih =>
    have hh : subsetSorted (x::xs) ys = true := by
      simpa [subsetSorted, hne, hlt] using h
    intro z hz
    exact List.mem_cons_of_mem _ (ih hh z hz)

-- The clipped age remembers the first five steps, then only parity.
def age (t : Nat) : Nat := if t < 5 then t+1 else 11-t

def clipped (n : Nat) : Nat := if n < 5 then n else if n%2 == 1 then 5 else 6

theorem age_clipped (n : Nat) : age (clipped n) = clipped (n+1) := by
  by_cases hn : n < 5
  · by_cases hm : n+1 < 5
    · simp [clipped,age,hn,hm]
    · have h : n = 4 := by omega
      subst n
      decide
  · have hm : ¬ n+1 < 5 := by omega
    rcases Nat.mod_two_eq_zero_or_one n with h | h
    · have h1 : (n+1)%2 = 1 := by omega
      simp [clipped,age,hn,hm,h,h1]
    · have h0 : (n+1)%2 = 0 := by omega
      simp [clipped,age,hn,hm,h,h0]

def advance (t : Nat) : Nat → Nat
  | 0 => t
  | n+1 => advance (age t) n

theorem advance_clipped (m n : Nat) : advance (clipped m) n = clipped (m+n) := by
  induction n generalizing m with
  | zero => simp [advance]
  | succ n ih =>
    rw [advance, age_clipped, ih]
    congr 1 <;> omega

def Legal (w : Nat) : List Nat → Prop
  | [] => w = 0
  | j::js => allowed w j = true ∧ Legal (nextW w j) js

def Run (w : Nat) (x : State) : List Nat → State → Prop
  | [], y => x = y
  | j::js, y => ∃ z, z ∈ step w j x ∧ Run (nextW w j) z js y

structure Spec where
  w : Nat
  t : Nat
  word : Nat
  targets : Array Nat
  deriving Inhabited

structure Row where
  w : Nat
  t : Nat
  states : List State
  targets : Array Nat
  deriving Inhabited

-- The short words are only a compressed representation of certificate
-- state sets. The proof uses the checked local closure, not word reachability.
def digitsRev : Nat → Nat → List Nat
  | 0, _ => []
  | k+1, n => if n == 0 then [] else (n%10-1)::digitsRev k (n/10)

def wordOf (n : Nat) : List Nat := (digitsRev 12 n).reverse

def runSet (w : Nat) (xs : List State) : List Nat → List State
  | [] => xs
  | j::js => runSet (nextW w j) (nextSet w j xs) js

def mkRow (s : Spec) : Row := ⟨s.w,s.t,runSet 0 (norm start) (wordOf s.word),s.targets⟩

def edgeOK (rows : Array Row) (r : Row) (j : Nat) : Bool :=
  match rows[(r.targets[j]?.getD 0)]? with
  | none => false
  | some z => z.w == nextW r.w j && z.t == age r.t &&
      subsetSorted z.states (nextSet r.w j r.states)

def rowOK (rows : Array Row) (r : Row) : Bool :=
  (!(r.w == 0 && r.t == 5) || r.states.any closed) &&
  (List.range 5).all (fun j => !allowed r.w j || edgeOK rows r j)

def initialOK (rows : Array Row) : Bool :=
  match rows[0]? with
  | none => false
  | some r => r.w == 0 && r.t == 0 && subsetSorted r.states (norm start)

def certOK (rows : Array Row) : Bool := initialOK rows && rows.all (rowOK rows)

theorem allowed_lt {w j : Nat} (h : allowed w j = true) : j < 5 := by
  unfold allowed at h
  simp only [Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq] at h
  rcases h with ⟨_, h⟩ | ⟨_, h⟩
  · rcases h with rfl | rfl <;> decide
  · rcases h with ((rfl | rfl) | rfl) | rfl <;> decide

theorem row_edge {rows : Array Row} {r : Row} (h : rowOK rows r = true)
    {j : Nat} (hj : allowed r.w j = true) :
    ∃ (k : Nat) (hk : k < rows.size), rows[k].w = nextW r.w j ∧
      rows[k].t = age r.t ∧ ∀ x ∈ rows[k].states, x ∈ nextSet r.w j r.states := by
  have hh := (Bool.and_eq_true_iff.mp h).2
  have hEdge := List.all_eq_true.mp hh j (List.mem_range.mpr (allowed_lt hj))
  have he : edgeOK rows r j = true := by simpa [hj] using hEdge
  unfold edgeOK at he
  cases hz : rows[(r.targets[j]?.getD 0)]? with
  | none => simp [hz] at he
  | some z =>
    obtain ⟨hk, hval⟩ := Array.getElem?_eq_some_iff.mp hz
    have hh : z.w = nextW r.w j ∧ z.t = age r.t ∧
        subsetSorted z.states (nextSet r.w j r.states) = true := by
      simpa [hz, Bool.and_eq_true, beq_iff_eq, and_assoc] using he
    exact ⟨(r.targets[j]?.getD 0), hk, hval ▸ hh.1, hval ▸ hh.2.1,
      hval ▸ subsetSorted_sound _ _ hh.2.2⟩

theorem row_terminal {rows : Array Row} {r : Row} (h : rowOK rows r = true)
    (hw : r.w = 0) (ht : r.t = 5) : ∃ x ∈ r.states, closed x = true := by
  have hh := (Bool.and_eq_true_iff.mp h).1
  have hx : r.states.any closed = true := by simpa [hw,ht] using hh
  exact List.any_eq_true.mp hx

-- This induction covers arbitrary lengths; the certificate is finite only
-- because it closes on all legal successors, not because a length bound is used.
theorem row_run (rows : Array Row) (hrows : rows.all (rowOK rows) = true)
    (word : List Nat) (i : Nat) (hi : i < rows.size)
    (hlegal : Legal rows[i].w word)
    (hage : advance rows[i].t word.length = 5) :
    ∃ x ∈ rows[i].states, ∃ y, Run rows[i].w x word y ∧ closed y = true := by
  induction word generalizing i with
  | nil =>
    have hw : rows[i].w = 0 := hlegal
    have ht : rows[i].t = 5 := hage
    obtain ⟨x,hx,hc⟩ := row_terminal (Array.all_eq_true.mp hrows i hi) hw ht
    exact ⟨x,hx,x,rfl,hc⟩
  | cons j js ih =>
    obtain ⟨hj,hjs⟩ := hlegal
    obtain ⟨k,hk,hw,ht,hs⟩ := row_edge (Array.all_eq_true.mp hrows i hi) hj
    have hl : Legal rows[k].w js := by simpa [hw] using hjs
    have ha : advance rows[k].t js.length = 5 := by
      simpa [ht,advance] using hage
    obtain ⟨z,hz,y,hr,hc⟩ := ih k hk hl ha
    obtain ⟨x,hx,hxz⟩ := mem_nextSet.mp (hs z hz)
    exact ⟨x,hx,y,⟨z,hxz,by simpa [hw] using hr⟩,hc⟩

theorem cert_sound (rows : Array Row) (h : certOK rows = true)
    (word : List Nat) (hl : Legal 0 word)
    (hn : word.length ≥ 5) (ho : word.length % 2 = 1) :
    ∃ x ∈ start, ∃ y, Run 0 x word y ∧ closed y = true := by
  obtain ⟨hi,hr⟩ := Bool.and_eq_true_iff.mp h
  unfold initialOK at hi
  cases hz : rows[0]? with
  | none => simp [hz] at hi
  | some z =>
    obtain ⟨h0,hval⟩ := Array.getElem?_eq_some_iff.mp hz
    have hz0 : z.w = 0 ∧ z.t = 0 ∧ subsetSorted z.states (norm start) = true := by
      simpa [hz,Bool.and_eq_true,beq_iff_eq,and_assoc] using hi
    have hw : rows[0].w = 0 := hval ▸ hz0.1
    have ht : rows[0].t = 0 := hval ▸ hz0.2.1
    have hlegal : Legal rows[0].w word := by simpa [hw] using hl
    have hage : advance rows[0].t word.length = 5 := by
      rw [ht, show (0:Nat) = clipped 0 by decide, advance_clipped]
      simp [clipped, show ¬word.length < 5 by omega, ho]
    obtain ⟨x,hx,y,hRun,hc⟩ := row_run rows hr word 0 h0 hlegal hage
    have hxz : x ∈ z.states := hval ▸ hx
    have hx' := subsetSorted_sound _ _ hz0.2.2 x hxz
    exact ⟨x, by simpa [norm] using hx', y, by simpa [hw] using hRun, hc⟩

end PrismWidth95



namespace PrismWidth95Iso

open PrismWidth95

/-- A width-two state retains the two pending spoke colours on each rim. -/
structure WideState where
  a0 : Nat
  b0 : Nat
  a : Nat
  b : Nat
  r1 : Nat
  r2 : Nat
  s1 : Nat
  s2 : Nat
  deriving DecidableEq, BEq, Repr, Inhabited

/-- Open a width-two excursion by choosing two distinct fresh labels. -/
def openWide (x : State) : List WideState :=
  if x.r == 0 || x.s == 0 then []
  else
    (List.range 5).flatMap fun cr =>
      (List.range 5).flatMap fun cb =>
        if !x.a.testBit cr && !x.b.testBit cb then
          [WideState.mk x.a0 x.b0 (maskNext x.a cr) (maskNext x.b cb)
            x.r (cr + 1) x.s (cb + 1)]
        else []

/-- A width-preserving step while the two pending labels on each rim are present:
    common fresh, red-fresh/blue-consumes-red-pending, or the reverse. -/
def preserveWide (x : WideState) : List WideState :=
  let common :=
    (List.range 5).flatMap fun c =>
      if !x.a.testBit c && !x.b.testBit c then
        [WideState.mk x.a0 x.b0 (maskNext x.a c) (maskNext x.b c)
          x.r1 x.r2 x.s1 x.s2]
      else []
  let replaceRed :=
    (List.range 2).flatMap fun i =>
      (List.range 5).flatMap fun cr =>
        let blueColor := if i == 0 then x.r1 - 1 else x.r2 - 1
        if !x.a.testBit cr && !x.b.testBit blueColor then
          [WideState.mk x.a0 x.b0 (maskNext x.a cr) (maskNext x.b blueColor)
            (if i == 0 then x.r2 else x.r1) (cr + 1) x.s1 x.s2]
        else []
  let replaceBlue :=
    (List.range 2).flatMap fun j =>
      (List.range 5).flatMap fun cb =>
        let redColor := if j == 0 then x.s1 - 1 else x.s2 - 1
        if !x.a.testBit redColor && !x.b.testBit cb then
          [WideState.mk x.a0 x.b0 (maskNext x.a redColor) (maskNext x.b cb)
            x.r1 x.r2 (if j == 0 then x.s2 else x.s1) (cb + 1)]
        else []
  common ++ replaceRed ++ replaceBlue

/-- Close a width-two state by consuming one pending label on each rim. -/
def closeWide (x : WideState) : List State :=
  (List.range 2).flatMap fun i =>
    (List.range 2).flatMap fun j =>
      let redColor := if j == 0 then x.s1 - 1 else x.s2 - 1
      let blueColor := if i == 0 then x.r1 - 1 else x.r2 - 1
      if !x.a.testBit redColor && !x.b.testBit blueColor then
        [State.mk x.a0 x.b0 (maskNext x.a redColor) (maskNext x.b blueColor)
          (if i == 0 then x.r2 else x.r1)
          (if j == 0 then x.s2 else x.s1)]
      else []

/-- One width-two prefix, compressed to a two-step macro. -/
def macro2 (x : State) : List State :=
  (openWide x).flatMap closeWide

/-- Two consecutive width-two prefixes, compressed to a three-step macro. -/
def macro3 (x : State) : List State :=
  ((openWide x).flatMap preserveWide).flatMap closeWide

/-- The compressed alphabet adds macro tokens 5 and 6 at width one. -/
def allowedIso (w j : Nat) : Bool :=
  allowed w j || (w == 1 && (j == 5 || j == 6))

def stepIso (w j : Nat) (x : State) : List State :=
  if w == 1 && j == 5 then macro2 x
  else if w == 1 && j == 6 then macro3 x
  else step w j x

def tokenLen (j : Nat) : Nat :=
  if j == 5 then 2 else if j == 6 then 3 else 1

def actualLength : List Nat -> Nat
  | [] => 0
  | j :: js => tokenLen j + actualLength js

def advanceTokens (t : Nat) : List Nat -> Nat
  | [] => t
  | j :: js => advanceTokens (advance t (tokenLen j)) js

theorem advanceTokens_clipped (m : Nat) (word : List Nat) :
    advanceTokens (clipped m) word = clipped (m + actualLength word) := by
  induction word generalizing m with
  | nil => simp [advanceTokens, actualLength]
  | cons j js ih =>
      simp only [advanceTokens, actualLength]
      rw [advance_clipped, ih]
      omega

def LegalIso (w : Nat) : List Nat -> Prop
  | [] => w = 0
  | j :: js => allowedIso w j = true ∧ LegalIso (nextW w j) js

def RunIso (w : Nat) (x : State) : List Nat -> State -> Prop
  | [], y => x = y
  | j :: js, y =>
      ∃ z, z ∈ stepIso w j x ∧ RunIso (nextW w j) z js y

def nextSetIso (w j : Nat) (xs : List State) : List State :=
  norm (xs.flatMap (stepIso w j))

theorem mem_nextSetIso {w j : Nat} {xs : List State} {y : State} :
    y ∈ nextSetIso w j xs ↔ ∃ x ∈ xs, y ∈ stepIso w j x := by
  rw [nextSetIso, norm, List.mem_eraseDups, List.mem_mergeSort, List.mem_flatMap]

structure SpecIso where
  w : Nat
  t : Nat
  word : Nat
  targets : Array Nat
  deriving Inhabited

structure RowIso where
  w : Nat
  t : Nat
  states : List State
  targets : Array Nat
  deriving Inhabited

def runSetIso (w : Nat) (xs : List State) : List Nat -> List State
  | [] => xs
  | j :: js => runSetIso (nextW w j) (nextSetIso w j xs) js

def mkRowIso (s : SpecIso) : RowIso :=
  ⟨s.w, s.t, runSetIso 0 (norm start) (wordOf s.word), s.targets⟩

def edgeOKIso (rows : Array RowIso) (r : RowIso) (j : Nat) : Bool :=
  match rows[(r.targets[j]?.getD 0)]? with
  | none => false
  | some z =>
      z.w == nextW r.w j &&
      z.t == advance r.t (tokenLen j) &&
      subsetSorted z.states (nextSetIso r.w j r.states)

def rowOKIso (rows : Array RowIso) (r : RowIso) : Bool :=
  (!(r.w == 0 && r.t == 5) || r.states.any closed) &&
  (List.range 7).all (fun j => !allowedIso r.w j || edgeOKIso rows r j)

def initialOKIso (rows : Array RowIso) : Bool :=
  match rows[0]? with
  | none => false
  | some r => r.w == 0 && r.t == 0 && subsetSorted r.states (norm start)

def certOKIso (rows : Array RowIso) : Bool :=
  initialOKIso rows && rows.all (rowOKIso rows)

theorem allowedIso_lt {w j : Nat} (h : allowedIso w j = true) : j < 7 := by
  unfold allowedIso at h
  simp only [Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq] at h
  rcases h with h | ⟨_, h⟩
  · exact Nat.lt_trans (allowed_lt h) (by decide)
  · rcases h with rfl | rfl <;> omega

theorem row_edgeIso (rows : Array RowIso) (r : RowIso)
    (h : rowOKIso rows r = true) {j : Nat} (hj : allowedIso r.w j = true) :
    ∃ k, k < rows.size ∧
      rows[k].w = nextW r.w j ∧
      rows[k].t = advance r.t (tokenLen j) ∧
      ∀ x, x ∈ rows[k].states -> x ∈ nextSetIso r.w j r.states := by
  have hh := (Bool.and_eq_true_iff.mp h).2
  have hEdge := List.all_eq_true.mp hh j (List.mem_range.mpr (allowedIso_lt hj))
  have he : edgeOKIso rows r j = true := by simpa [hj] using hEdge
  unfold edgeOKIso at he
  cases hz : rows[(r.targets[j]?.getD 0)]? with
  | none => simp [hz] at he
  | some z =>
      obtain ⟨hk, hval⟩ := Array.getElem?_eq_some_iff.mp hz
      have hh :
          z.w = nextW r.w j ∧
          z.t = advance r.t (tokenLen j) ∧
          subsetSorted z.states (nextSetIso r.w j r.states) = true := by
        simpa [hz, Bool.and_eq_true, beq_iff_eq, and_assoc] using he
      exact ⟨(r.targets[j]?.getD 0), hk, hval ▸ hh.1, hval ▸ hh.2.1, by
        intro x hx
        exact subsetSorted_sound _ _ hh.2.2 x hx⟩

theorem row_terminalIso (rows : Array RowIso) (r : RowIso)
    (h : rowOKIso rows r = true) (hw : r.w = 0) (ht : r.t = 5) :
    ∃ x, x ∈ r.states ∧ closed x = true := by
  have hh := (Bool.and_eq_true_iff.mp h).1
  have hTerm : r.states.any closed = true := by
    by_contra hn
    simp [hn, hw, ht] at hh
  exact List.any_eq_true.mp hTerm

theorem row_runIso (rows : Array RowIso)
    (hrows : rows.all (rowOKIso rows) = true)
    (word : List Nat) (i : Nat) (hi : i < rows.size)
    (hlegal : LegalIso rows[i].w word)
    (hage : advanceTokens rows[i].t word = 5) :
    ∃ x, x ∈ rows[i].states ∧
      ∃ y, RunIso rows[i].w x word y ∧ closed y = true := by
  induction word generalizing i with
  | nil =>
      have hw : rows[i].w = 0 := hlegal
      have ht : rows[i].t = 5 := by simpa [advanceTokens] using hage
      have hr : rowOKIso rows rows[i] = true := List.all_eq_true.mp hrows i hi
      obtain ⟨x, hx, hc⟩ := row_terminalIso rows rows[i] hr hw ht
      exact ⟨x, hx, x, rfl, hc⟩
  | cons j js ih =>
      obtain ⟨hj, hjs⟩ := hlegal
      have hr : rowOKIso rows rows[i] = true := List.all_eq_true.mp hrows i hi
      obtain ⟨k, hk, hw, ht, hs⟩ := row_edgeIso rows rows[i] hr hj
      have hl : LegalIso rows[k].w js := by simpa [hw] using hjs
      have ha : advanceTokens rows[k].t js = 5 := by
        rw [ht]
        simpa [advanceTokens] using hage
      obtain ⟨z, hz, y, hrun, hc⟩ := ih k hk hl ha
      obtain ⟨x, hx, hxz⟩ := mem_nextSetIso.mp (hs z hz)
      exact ⟨x, hx, y, ⟨z, hxz, by simpa [hw] using hrun⟩, hc⟩

theorem cert_soundIso (rows : Array RowIso) (h : certOKIso rows = true)
    (word : List Nat) (hl : LegalIso 0 word)
    (hn : actualLength word >= 5) (ho : actualLength word % 2 = 1) :
    ∃ x, x ∈ start ∧
      ∃ y, RunIso 0 x word y ∧ closed y = true := by
  obtain ⟨hi, hrows⟩ := Bool.and_eq_true_iff.mp h
  have hz : rows[0]? = some rows[0] := by
    exact Array.getElem?_eq_some_iff.mpr ⟨by
      have := initialOKIso rows
      simp [initialOKIso] at hi
      exact hi.1, rfl⟩
  obtain ⟨h0, ht⟩ := Array.getElem?_eq_some_iff.mp hz
  have hstart : subsetSorted rows[0].states (norm start) = true := by
    have := initialOKIso rows
    simp [initialOKIso, hz] at hi
    exact hi.2.2
  have hage : advanceTokens rows[0].t word = 5 := by
    rw [ht, show (0 : Nat) = clipped 0 by decide, advanceTokens_clipped]
    simp [clipped, show ¬ actualLength word < 5 by omega, ho]
  obtain ⟨x, hx, y, hr, hc⟩ :=
    row_runIso rows hrows word 0 h0 hl hage
  obtain ⟨x0, hx0, hxx0⟩ := subsetSorted_sound _ _ hstart x hx
  exact ⟨x, by simpa [norm] using hx0, y, hr, hc⟩

def specsIso : Array SpecIso := #[
  ⟨0, 0, 0, #[1, 15, 0, 0, 0, 0, 0]⟩,
  ⟨0, 1, 1, #[3, 19, 0, 0, 0, 0, 0]⟩,
  ⟨0, 2, 25, #[4, 24, 0, 0, 0, 0, 0]⟩,
  ⟨0, 2, 11, #[5, 33, 0, 0, 0, 0, 0]⟩,
  ⟨0, 3, 125, #[7, 46, 0, 0, 0, 0, 0]⟩,
  ⟨0, 3, 111, #[8, 51, 0, 0, 0, 0, 0]⟩,
  ⟨0, 4, 2335, #[9, 72, 0, 0, 0, 0, 0]⟩,
  ⟨0, 4, 2345, #[11, 76, 0, 0, 0, 0, 0]⟩,
  ⟨0, 4, 1111, #[10, 89, 0, 0, 0, 0, 0]⟩,
  ⟨0, 5, 12335, #[12, 166, 0, 0, 0, 0, 0]⟩,
  ⟨0, 5, 11111, #[14, 170, 0, 0, 0, 0, 0]⟩,
  ⟨0, 5, 12345, #[13, 171, 0, 0, 0, 0, 0]⟩,
  ⟨0, 6, 233335, #[9, 72, 0, 0, 0, 0, 0]⟩,
  ⟨0, 6, 233345, #[11, 76, 0, 0, 0, 0, 0]⟩,
  ⟨0, 6, 111111, #[10, 89, 0, 0, 0, 0, 0]⟩,
  ⟨1, 1, 2, #[18, 0, 16, 17, 2, 34, 35]⟩,
  ⟨1, 2, 23, #[25, 0, 20, 21, 4, 35, 70]⟩,
  ⟨1, 2, 24, #[26, 0, 22, 23, 4, 36, 70]⟩,
  ⟨1, 2, 21, #[29, 0, 30, 31, 5, 67, 73]⟩,
  ⟨1, 2, 12, #[32, 0, 27, 28, 4, 68, 76]⟩,
  ⟨1, 3, 233, #[47, 0, 35, 36, 6, 70, 160]⟩,
  ⟨1, 3, 234, #[49, 0, 38, 40, 7, 150, 160]⟩,
  ⟨1, 3, 243, #[50, 0, 41, 39, 7, 151, 160]⟩,
  ⟨1, 3, 244, #[48, 0, 35, 36, 6, 71, 160]⟩,
  ⟨1, 3, 252, #[60, 0, 35, 36, 6, 70, 160]⟩,
  ⟨1, 3, 231, #[56, 0, 52, 58, 7, 83, 160]⟩,
  ⟨1, 3, 241, #[57, 0, 59, 53, 7, 84, 160]⟩,
  ⟨1, 3, 123, #[63, 0, 42, 43, 7, 81, 160]⟩,
  ⟨1, 3, 124, #[64, 0, 44, 45, 7, 82, 160]⟩,
  ⟨1, 3, 211, #[37, 0, 52, 53, 7, 157, 162]⟩,
  ⟨1, 3, 213, #[37, 0, 52, 54, 7, 155, 162]⟩,
  ⟨1, 3, 214, #[37, 0, 55, 53, 7, 156, 162]⟩,
  ⟨1, 3, 121, #[65, 0, 51, 51, 8, 149, 170]⟩,
  ⟨1, 3, 112, #[66, 0, 61, 62, 7, 153, 162]⟩,
  ⟨1, 3, 26, #[69, 0, 35, 36, 6, 154, 160]⟩,
  ⟨1, 4, 2333, #[83, 0, 70, 77, 9, 160, 70]⟩,
  ⟨1, 4, 2444, #[84, 0, 80, 71, 9, 161, 70]⟩,
  ⟨1, 4, 2111, #[73, 0, 74, 75, 10, 285, 73]⟩,
  ⟨1, 4, 2343, #[94, 0, 101, 78, 11, 280, 70]⟩,
  ⟨1, 4, 2434, #[95, 0, 79, 102, 11, 281, 70]⟩,
  ⟨1, 4, 2344, #[117, 0, 85, 77, 9, 179, 70]⟩,
  ⟨1, 4, 2433, #[118, 0, 80, 86, 9, 182, 70]⟩,
  ⟨1, 4, 1233, #[123, 0, 81, 82, 9, 160, 70]⟩,
  ⟨1, 4, 1234, #[121, 0, 79, 103, 11, 289, 70]⟩,
  ⟨1, 4, 1243, #[122, 0, 104, 78, 11, 290, 70]⟩,
  ⟨1, 4, 1244, #[124, 0, 81, 82, 9, 161, 70]⟩,
  ⟨1, 4, 1252, #[131, 0, 81, 82, 9, 160, 70]⟩,
  ⟨1, 4, 2331, #[109, 0, 105, 127, 11, 160, 70]⟩,
  ⟨1, 4, 2441, #[110, 0, 128, 106, 11, 160, 70]⟩,
  ⟨1, 4, 2341, #[96, 0, 128, 90, 11, 282, 70]⟩,
  ⟨1, 4, 2431, #[97, 0, 91, 127, 11, 283, 70]⟩,
  ⟨1, 4, 1112, #[115, 0, 98, 99, 11, 284, 74]⟩,
  ⟨1, 4, 2113, #[87, 0, 105, 92, 11, 203, 70]⟩,
  ⟨1, 4, 2114, #[88, 0, 93, 106, 11, 204, 70]⟩,
  ⟨1, 4, 2134, #[125, 0, 93, 113, 11, 292, 70]⟩,
  ⟨1, 4, 2143, #[126, 0, 114, 92, 11, 293, 70]⟩,
  ⟨1, 4, 2311, #[87, 0, 105, 90, 11, 206, 70]⟩,
  ⟨1, 4, 2411, #[88, 0, 91, 106, 11, 207, 70]⟩,
  ⟨1, 4, 2314, #[137, 0, 85, 107, 9, 179, 70]⟩,
  ⟨1, 4, 2413, #[138, 0, 108, 86, 9, 182, 70]⟩,
  ⟨1, 4, 2521, #[134, 0, 128, 127, 11, 160, 70]⟩,
  ⟨1, 4, 1123, #[139, 0, 119, 111, 11, 218, 70]⟩,
  ⟨1, 4, 1124, #[140, 0, 112, 120, 11, 219, 70]⟩,
  ⟨1, 4, 1231, #[129, 0, 98, 135, 11, 222, 70]⟩,
  ⟨1, 4, 1241, #[130, 0, 136, 99, 11, 223, 70]⟩,
  ⟨1, 4, 1211, #[100, 0, 98, 99, 11, 288, 74]⟩,
  ⟨1, 4, 1121, #[116, 0, 74, 75, 10, 286, 73]⟩,
  ⟨1, 4, 216, #[152, 0, 105, 106, 11, 160, 70]⟩,
  ⟨1, 4, 126, #[158, 0, 74, 75, 9, 178, 70]⟩,
  ⟨1, 4, 261, #[159, 0, 98, 99, 11, 160, 70]⟩,
  ⟨1, 5, 23333, #[168, 0, 160, 161, 12, 70, 160]⟩,
  ⟨1, 5, 24444, #[169, 0, 160, 161, 12, 71, 160]⟩,
  ⟨1, 5, 23352, #[178, 0, 160, 161, 12, 70, 160]⟩,
  ⟨1, 5, 21111, #[162, 0, 172, 173, 13, 73, 162]⟩,
  ⟨1, 5, 21113, #[162, 0, 172, 174, 13, 74, 162]⟩,
  ⟨1, 5, 21114, #[162, 0, 175, 173, 13, 75, 162]⟩,
  ⟨1, 5, 23452, #[201, 0, 180, 181, 12, 70, 160]⟩,
  ⟨1, 5, 23334, #[214, 0, 190, 179, 13, 70, 160]⟩,
  ⟨1, 5, 23434, #[194, 0, 163, 209, 13, 78, 160]⟩,
  ⟨1, 5, 24343, #[195, 0, 210, 164, 13, 79, 160]⟩,
  ⟨1, 5, 24443, #[217, 0, 182, 191, 13, 71, 160]⟩,
  ⟨1, 5, 12333, #[222, 0, 165, 198, 12, 81, 160]⟩,
  ⟨1, 5, 12444, #[223, 0, 199, 167, 12, 81, 160]⟩,
  ⟨1, 5, 23331, #[206, 0, 203, 186, 12, 70, 160]⟩,
  ⟨1, 5, 24441, #[207, 0, 189, 204, 12, 71, 160]⟩,
  ⟨1, 5, 23443, #[234, 0, 183, 200, 12, 85, 160]⟩,
  ⟨1, 5, 24334, #[235, 0, 202, 184, 12, 86, 160]⟩,
  ⟨1, 5, 23111, #[176, 0, 172, 243, 13, 78, 160]⟩,
  ⟨1, 5, 24111, #[177, 0, 244, 173, 13, 79, 160]⟩,
  ⟨1, 5, 11112, #[205, 0, 196, 197, 13, 89, 162]⟩,
  ⟨1, 5, 23114, #[192, 0, 163, 188, 13, 78, 160]⟩,
  ⟨1, 5, 24113, #[193, 0, 187, 164, 13, 79, 160]⟩,
  ⟨1, 5, 21134, #[239, 0, 163, 237, 13, 78, 160]⟩,
  ⟨1, 5, 21143, #[240, 0, 238, 164, 13, 79, 160]⟩,
  ⟨1, 5, 23431, #[215, 0, 187, 171, 13, 78, 160]⟩,
  ⟨1, 5, 24341, #[216, 0, 171, 188, 13, 79, 160]⟩,
  ⟨1, 5, 23411, #[192, 0, 187, 188, 13, 78, 160]⟩,
  ⟨1, 5, 24311, #[193, 0, 187, 188, 13, 79, 160]⟩,
  ⟨1, 5, 11123, #[245, 0, 228, 224, 13, 81, 160]⟩,
  ⟨1, 5, 11124, #[246, 0, 225, 229, 13, 82, 160]⟩,
  ⟨1, 5, 12111, #[185, 0, 170, 170, 14, 98, 162]⟩,
  ⟨1, 5, 23433, #[249, 0, 190, 220, 12, 70, 160]⟩,
  ⟨1, 5, 24344, #[250, 0, 221, 191, 12, 70, 160]⟩,
  ⟨1, 5, 12344, #[261, 0, 212, 198, 12, 76, 160]⟩,
  ⟨1, 5, 12433, #[262, 0, 199, 213, 12, 76, 160]⟩,
  ⟨1, 5, 21133, #[208, 0, 203, 241, 12, 70, 160]⟩,
  ⟨1, 5, 21144, #[211, 0, 242, 204, 12, 71, 160]⟩,
  ⟨1, 5, 23144, #[271, 0, 202, 186, 12, 77, 160]⟩,
  ⟨1, 5, 24133, #[272, 0, 189, 200, 12, 80, 160]⟩,
  ⟨1, 5, 23311, #[208, 0, 203, 204, 12, 70, 160]⟩,
  ⟨1, 5, 24411, #[211, 0, 203, 204, 12, 71, 160]⟩,
  ⟨1, 5, 11234, #[259, 0, 163, 247, 13, 78, 160]⟩,
  ⟨1, 5, 11243, #[260, 0, 248, 164, 13, 79, 160]⟩,
  ⟨1, 5, 21344, #[263, 0, 180, 226, 12, 71, 160]⟩,
  ⟨1, 5, 21433, #[264, 0, 227, 181, 12, 70, 160]⟩,
  ⟨1, 5, 11121, #[170, 0, 170, 170, 14, 98, 162]⟩,
  ⟨1, 5, 11211, #[162, 0, 172, 173, 13, 74, 162]⟩,
  ⟨1, 5, 23441, #[253, 0, 171, 188, 13, 77, 160]⟩,
  ⟨1, 5, 24331, #[254, 0, 187, 171, 13, 80, 160]⟩,
  ⟨1, 5, 11233, #[269, 0, 218, 181, 12, 70, 160]⟩,
  ⟨1, 5, 11244, #[270, 0, 180, 219, 12, 71, 160]⟩,
  ⟨1, 5, 12341, #[255, 0, 171, 232, 13, 79, 160]⟩,
  ⟨1, 5, 12431, #[256, 0, 233, 171, 13, 78, 160]⟩,
  ⟨1, 5, 12331, #[265, 0, 228, 171, 13, 81, 160]⟩,
  ⟨1, 5, 12441, #[266, 0, 171, 229, 13, 81, 160]⟩,
  ⟨1, 5, 21341, #[174, 0, 244, 164, 13, 79, 160]⟩,
  ⟨1, 5, 21431, #[175, 0, 163, 243, 13, 78, 160]⟩,
  ⟨1, 5, 23314, #[267, 0, 251, 204, 12, 70, 160]⟩,
  ⟨1, 5, 24413, #[268, 0, 203, 252, 12, 70, 160]⟩,
  ⟨1, 5, 12311, #[230, 0, 228, 232, 13, 79, 160]⟩,
  ⟨1, 5, 12411, #[231, 0, 233, 229, 13, 78, 160]⟩,
  ⟨1, 5, 12521, #[277, 0, 171, 171, 13, 81, 160]⟩,
  ⟨1, 5, 2345234, #[275, 0, 163, 179, 12, 70, 160]⟩,
  ⟨1, 5, 2345243, #[276, 0, 182, 164, 12, 70, 160]⟩,
  ⟨1, 5, 25211, #[236, 0, 190, 191, 12, 70, 160]⟩,
  ⟨1, 5, 12314, #[278, 0, 212, 257, 12, 76, 160]⟩,
  ⟨1, 5, 12413, #[279, 0, 258, 213, 12, 76, 160]⟩,
  ⟨1, 5, 23141, #[273, 0, 171, 243, 13, 83, 160]⟩,
  ⟨1, 5, 24131, #[274, 0, 244, 171, 13, 83, 160]⟩,
  ⟨1, 5, 11231, #[176, 0, 172, 243, 13, 83, 160]⟩,
  ⟨1, 5, 11241, #[177, 0, 244, 173, 13, 84, 160]⟩,
  ⟨1, 5, 2345231, #[180, 0, 163, 171, 12, 70, 160]⟩,
  ⟨1, 5, 2345241, #[181, 0, 171, 164, 12, 70, 160]⟩,
  ⟨1, 5, 2344331, #[183, 0, 163, 166, 12, 70, 160]⟩,
  ⟨1, 5, 2433441, #[184, 0, 166, 164, 12, 71, 160]⟩,
  ⟨1, 5, 2343441, #[209, 0, 171, 188, 13, 70, 160]⟩,
  ⟨1, 5, 2434331, #[210, 0, 187, 171, 13, 70, 160]⟩,
  ⟨1, 5, 1234431, #[212, 0, 163, 171, 12, 76, 160]⟩,
  ⟨1, 5, 1243341, #[213, 0, 171, 164, 12, 76, 160]⟩,
  ⟨1, 5, 1216, #[287, 0, 228, 229, 13, 81, 160]⟩,
  ⟨1, 5, 2346, #[294, 0, 180, 164, 12, 70, 160]⟩,
  ⟨1, 5, 2436, #[295, 0, 163, 179, 12, 71, 160]⟩,
  ⟨1, 5, 2161, #[208, 0, 182, 179, 12, 70, 160]⟩,
  ⟨1, 5, 1126, #[205, 0, 163, 164, 12, 81, 160]⟩,
  ⟨1, 5, 266, #[163, 0, 160, 161, 12, 154, 160]⟩,
  ⟨1, 5, 2136, #[170, 0, 163, 164, 12, 154, 160]⟩,
  ⟨1, 5, 2146, #[170, 0, 163, 164, 12, 154, 160]⟩,
  ⟨1, 5, 2116, #[170, 0, 163, 164, 12, 154, 160]⟩,
  ⟨1, 5, 1261, #[170, 0, 163, 164, 13, 70, 160]⟩,
  ⟨1, 5, 2611, #[291, 0, 163, 164, 12, 76, 160]⟩,
  ⟨1, 6, 233333, #[83, 0, 70, 77, 9, 160, 70]⟩,
  ⟨1, 6, 244444, #[84, 0, 80, 71, 9, 161, 70]⟩,
  ⟨1, 6, 211111, #[73, 0, 74, 75, 10, 162, 73]⟩,
  ⟨1, 6, 234343, #[94, 0, 76, 78, 11, 163, 70]⟩,
  ⟨1, 6, 243434, #[95, 0, 79, 76, 11, 164, 70]⟩,
  ⟨1, 6, 123333, #[123, 0, 81, 82, 9, 160, 70]⟩,
  ⟨1, 6, 123352, #[131, 0, 81, 82, 9, 160, 70]⟩,
  ⟨1, 6, 124444, #[124, 0, 81, 82, 9, 161, 70]⟩,
  ⟨1, 6, 233331, #[70, 0, 70, 127, 9, 160, 70]⟩,
  ⟨1, 6, 244441, #[71, 0, 128, 71, 9, 160, 70]⟩,
  ⟨1, 6, 111112, #[115, 0, 98, 99, 10, 170, 74]⟩,
  ⟨1, 6, 123452, #[131, 0, 81, 82, 9, 160, 70]⟩,
  ⟨1, 6, 211113, #[87, 0, 74, 92, 10, 162, 70]⟩,
  ⟨1, 6, 211114, #[88, 0, 93, 75, 10, 162, 70]⟩,
  ⟨1, 6, 211134, #[125, 0, 93, 113, 10, 162, 70]⟩,
  ⟨1, 6, 211143, #[126, 0, 114, 92, 10, 162, 70]⟩,
  ⟨1, 6, 231111, #[87, 0, 74, 75, 10, 162, 70]⟩,
  ⟨1, 6, 241111, #[88, 0, 74, 75, 10, 162, 70]⟩,
  ⟨1, 6, 233521, #[72, 0, 72, 72, 9, 160, 70]⟩,
  ⟨1, 6, 233344, #[117, 0, 85, 77, 9, 161, 70]⟩,
  ⟨1, 6, 234523, #[141, 0, 70, 132, 9, 160, 70]⟩,
  ⟨1, 6, 234524, #[142, 0, 133, 71, 9, 161, 70]⟩,
  ⟨1, 6, 244433, #[118, 0, 80, 86, 9, 160, 70]⟩,
  ⟨1, 6, 234433, #[143, 0, 70, 77, 9, 160, 70]⟩,
  ⟨1, 6, 243344, #[144, 0, 80, 71, 9, 161, 70]⟩,
  ⟨1, 6, 121111, #[100, 0, 98, 99, 10, 162, 74]⟩,
  ⟨1, 6, 233314, #[137, 0, 80, 77, 9, 160, 70]⟩,
  ⟨1, 6, 234113, #[87, 0, 101, 78, 11, 163, 70]⟩,
  ⟨1, 6, 243114, #[88, 0, 79, 102, 11, 164, 70]⟩,
  ⟨1, 6, 244413, #[138, 0, 80, 77, 9, 160, 70]⟩,
  ⟨1, 6, 233343, #[94, 0, 101, 78, 9, 160, 70]⟩,
  ⟨1, 6, 244434, #[95, 0, 79, 102, 9, 161, 70]⟩,
  ⟨1, 6, 234111, #[96, 0, 74, 75, 10, 163, 70]⟩,
  ⟨1, 6, 243111, #[97, 0, 74, 75, 10, 164, 70]⟩,
  ⟨1, 6, 234341, #[78, 0, 76, 78, 11, 163, 70]⟩,
  ⟨1, 6, 243431, #[79, 0, 79, 76, 11, 164, 70]⟩,
  ⟨1, 6, 111123, #[139, 0, 89, 111, 10, 196, 70]⟩,
  ⟨1, 6, 111124, #[140, 0, 112, 89, 10, 196, 70]⟩,
  ⟨1, 6, 123334, #[121, 0, 79, 76, 11, 160, 70]⟩,
  ⟨1, 6, 124443, #[122, 0, 76, 78, 11, 160, 70]⟩,
  ⟨1, 6, 234434, #[95, 0, 79, 72, 9, 179, 70]⟩,
  ⟨1, 6, 234521, #[76, 0, 76, 76, 11, 160, 70]⟩,
  ⟨1, 6, 243343, #[94, 0, 72, 78, 9, 182, 70]⟩,
  ⟨1, 6, 211333, #[83, 0, 70, 77, 9, 160, 70]⟩,
  ⟨1, 6, 211444, #[84, 0, 80, 71, 9, 161, 70]⟩,
  ⟨1, 6, 111121, #[89, 0, 74, 75, 10, 196, 73]⟩,
  ⟨1, 6, 233311, #[83, 0, 70, 77, 9, 160, 70]⟩,
  ⟨1, 6, 244411, #[84, 0, 80, 71, 9, 161, 70]⟩,
  ⟨1, 6, 233111, #[73, 0, 74, 75, 10, 160, 70]⟩,
  ⟨1, 6, 234344, #[145, 0, 101, 76, 9, 161, 70]⟩,
  ⟨1, 6, 243433, #[146, 0, 76, 102, 9, 160, 70]⟩,
  ⟨1, 6, 244111, #[73, 0, 74, 75, 10, 160, 70]⟩,
  ⟨1, 6, 123443, #[147, 0, 72, 78, 9, 180, 70]⟩,
  ⟨1, 6, 124334, #[148, 0, 79, 72, 9, 180, 70]⟩,
  ⟨1, 6, 233341, #[77, 0, 72, 77, 9, 160, 70]⟩,
  ⟨1, 6, 234311, #[87, 0, 101, 78, 11, 163, 70]⟩,
  ⟨1, 6, 243411, #[88, 0, 79, 102, 11, 164, 70]⟩,
  ⟨1, 6, 244431, #[80, 0, 80, 72, 9, 161, 70]⟩,
  ⟨1, 6, 112333, #[83, 0, 70, 77, 9, 160, 70]⟩,
  ⟨1, 6, 112444, #[84, 0, 80, 71, 9, 160, 70]⟩,
  ⟨1, 6, 234334, #[84, 0, 79, 71, 9, 161, 70]⟩,
  ⟨1, 6, 243443, #[83, 0, 70, 77, 9, 160, 70]⟩,
  ⟨1, 6, 123331, #[81, 0, 81, 135, 9, 160, 70]⟩,
  ⟨1, 6, 124441, #[82, 0, 136, 82, 9, 161, 70]⟩,
  ⟨1, 6, 111234, #[121, 0, 79, 103, 11, 164, 70]⟩,
  ⟨1, 6, 111243, #[122, 0, 104, 78, 11, 163, 70]⟩,
  ⟨1, 6, 213444, #[84, 0, 80, 71, 9, 160, 70]⟩,
  ⟨1, 6, 214333, #[83, 0, 70, 77, 9, 160, 70]⟩,
  ⟨1, 6, 111233, #[115, 0, 81, 82, 9, 160, 70]⟩,
  ⟨1, 6, 111244, #[115, 0, 81, 82, 9, 161, 70]⟩,
  ⟨1, 6, 123111, #[129, 0, 98, 135, 10, 164, 70]⟩,
  ⟨1, 6, 124111, #[130, 0, 136, 99, 10, 163, 70]⟩,
  ⟨1, 6, 123114, #[100, 0, 79, 78, 11, 164, 70]⟩,
  ⟨1, 6, 124113, #[100, 0, 79, 78, 11, 163, 70]⟩,
  ⟨1, 6, 234431, #[85, 0, 79, 76, 9, 179, 70]⟩,
  ⟨1, 6, 243341, #[86, 0, 76, 78, 9, 182, 70]⟩,
  ⟨1, 6, 252111, #[73, 0, 74, 75, 10, 160, 70]⟩,
  ⟨1, 6, 211344, #[117, 0, 85, 77, 9, 160, 70]⟩,
  ⟨1, 6, 211433, #[118, 0, 80, 86, 9, 160, 70]⟩,
  ⟨1, 6, 211341, #[92, 0, 74, 75, 10, 163, 70]⟩,
  ⟨1, 6, 211431, #[93, 0, 74, 75, 10, 164, 70]⟩,
  ⟨1, 6, 211334, #[84, 0, 79, 71, 9, 161, 70]⟩,
  ⟨1, 6, 211443, #[83, 0, 70, 77, 9, 160, 70]⟩,
  ⟨1, 6, 231114, #[137, 0, 85, 107, 9, 164, 70]⟩,
  ⟨1, 6, 241113, #[138, 0, 108, 86, 9, 163, 70]⟩,
  ⟨1, 6, 111231, #[98, 0, 98, 135, 10, 222, 70]⟩,
  ⟨1, 6, 111241, #[99, 0, 136, 99, 10, 223, 70]⟩,
  ⟨1, 6, 112344, #[117, 0, 85, 77, 9, 163, 70]⟩,
  ⟨1, 6, 112433, #[118, 0, 80, 86, 9, 163, 70]⟩,
  ⟨1, 6, 234331, #[101, 0, 101, 76, 11, 160, 70]⟩,
  ⟨1, 6, 243441, #[102, 0, 76, 102, 11, 160, 70]⟩,
  ⟨1, 6, 233143, #[83, 0, 70, 77, 9, 160, 70]⟩,
  ⟨1, 6, 244134, #[84, 0, 80, 71, 9, 161, 70]⟩,
  ⟨1, 6, 234411, #[117, 0, 79, 76, 9, 163, 70]⟩,
  ⟨1, 6, 243311, #[118, 0, 76, 78, 9, 163, 70]⟩,
  ⟨1, 6, 123411, #[121, 0, 79, 78, 11, 164, 70]⟩,
  ⟨1, 6, 124311, #[122, 0, 79, 78, 11, 163, 70]⟩,
  ⟨1, 6, 123144, #[88, 0, 79, 76, 9, 179, 70]⟩,
  ⟨1, 6, 124133, #[87, 0, 76, 78, 9, 180, 70]⟩,
  ⟨1, 6, 112341, #[96, 0, 74, 75, 10, 163, 70]⟩,
  ⟨1, 6, 112431, #[97, 0, 74, 75, 10, 164, 70]⟩,
  ⟨1, 6, 123441, #[103, 0, 76, 78, 11, 180, 70]⟩,
  ⟨1, 6, 124331, #[104, 0, 79, 76, 11, 180, 70]⟩,
  ⟨1, 6, 213441, #[110, 0, 74, 75, 10, 160, 70]⟩,
  ⟨1, 6, 214331, #[109, 0, 74, 75, 10, 160, 70]⟩,
  ⟨1, 6, 123311, #[100, 0, 81, 77, 9, 160, 70]⟩,
  ⟨1, 6, 124411, #[100, 0, 80, 82, 9, 161, 70]⟩,
  ⟨1, 6, 233141, #[73, 0, 74, 75, 10, 160, 70]⟩,
  ⟨1, 6, 244131, #[73, 0, 74, 75, 10, 160, 70]⟩,
  ⟨1, 6, 112331, #[109, 0, 74, 75, 10, 160, 70]⟩,
  ⟨1, 6, 112441, #[110, 0, 74, 75, 10, 160, 70]⟩,
  ⟨1, 6, 231441, #[96, 0, 72, 78, 9, 179, 70]⟩,
  ⟨1, 6, 241331, #[97, 0, 79, 72, 9, 179, 70]⟩,
  ⟨1, 6, 231411, #[137, 0, 79, 78, 9, 163, 70]⟩,
  ⟨1, 6, 241311, #[138, 0, 79, 78, 9, 163, 70]⟩,
  ⟨1, 6, 23452341, #[76, 0, 72, 76, 9, 160, 70]⟩,
  ⟨1, 6, 23452431, #[76, 0, 76, 72, 9, 160, 70]⟩,
  ⟨1, 6, 125211, #[100, 0, 76, 76, 9, 160, 70]⟩,
  ⟨1, 6, 123141, #[135, 0, 74, 75, 10, 179, 70]⟩,
  ⟨1, 6, 124131, #[136, 0, 74, 75, 10, 179, 70]⟩,
  ⟨1, 6, 23436, #[76, 0, 70, 76, 9, 160, 70]⟩,
  ⟨1, 6, 24346, #[76, 0, 76, 71, 9, 160, 70]⟩,
  ⟨1, 6, 23416, #[78, 0, 70, 76, 9, 160, 70]⟩,
  ⟨1, 6, 24316, #[79, 0, 76, 71, 9, 160, 70]⟩,
  ⟨1, 6, 11126, #[115, 0, 74, 75, 9, 178, 70]⟩,
  ⟨1, 6, 21116, #[73, 0, 74, 75, 10, 160, 70]⟩,
  ⟨1, 6, 11216, #[74, 0, 74, 75, 10, 160, 70]⟩,
  ⟨1, 6, 12161, #[98, 0, 76, 76, 9, 160, 70]⟩,
  ⟨1, 6, 12116, #[73, 0, 74, 75, 9, 178, 70]⟩,
  ⟨1, 6, 12346, #[74, 0, 74, 71, 9, 160, 70]⟩,
  ⟨1, 6, 12436, #[74, 0, 70, 75, 9, 160, 70]⟩,
  ⟨1, 6, 26111, #[73, 0, 74, 75, 10, 160, 70]⟩,
  ⟨1, 6, 21346, #[73, 0, 74, 71, 9, 160, 70]⟩,
  ⟨1, 6, 21436, #[73, 0, 70, 75, 9, 160, 70]⟩,
  ⟨1, 6, 23461, #[77, 0, 70, 76, 9, 160, 70]⟩,
  ⟨1, 6, 24361, #[79, 0, 76, 71, 9, 160, 70]⟩
]

def rowsIso : Array RowIso := specsIso.map mkRowIso

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certificate_checked_iso : certOKIso rowsIso = true := by
  native_decide

theorem isolated_width_two_excursion_cover (word : List Nat)
    (hlegal : LegalIso 0 word)
    (hlen : actualLength word >= 5)
    (hodd : actualLength word % 2 = 1) :
    ∃ x, x ∈ start ∧
      ∃ y, RunIso 0 x word y ∧ closed y = true :=
  cert_soundIso rowsIso certificate_checked_iso word hlegal hlen hodd

theorem sample_width_two_word_has_cover :
    ∃ x, x ∈ start ∧
      ∃ y, RunIso 0 x [0, 1, 6, 4, 0] y ∧ closed y = true := by
  exact isolated_width_two_excursion_cover [0, 1, 6, 4, 0] (by decide) (by decide) (by decide)

end PrismWidth95Iso
