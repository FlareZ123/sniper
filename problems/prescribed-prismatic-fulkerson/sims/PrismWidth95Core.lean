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
