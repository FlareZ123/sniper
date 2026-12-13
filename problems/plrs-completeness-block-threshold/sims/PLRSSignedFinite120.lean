import Std

namespace SignedEndpoint120

abbrev Pair := Nat × Nat
structure State where
  pairs : List Pair
  charge : Nat
  deriving Repr, DecidableEq

def start : State := ⟨[(1,0)],0⟩
def total (p : List Pair) : Nat := (p.map Prod.fst).sum
def conv (p : List Pair) : Nat := (List.zipWith (fun a b : Pair => a.1*b.2) p p.reverse).sum
def pairAt (p : List Pair) (i : Nat) : Pair := if i=0 then (0,0) else p[i-1]?.getD (0,0)
def extra (m : Nat) (p : List Pair) (c b : Nat) : Nat :=
  let j := p.length+1
  if 2*j < m then 0 else if 2*j = m then c*b else
    c*(pairAt p (m-j)).2 + (pairAt p (m-j)).1*b

def nextState (m : Nat) (s : State) (c b : Nat) : State :=
  ⟨s.pairs ++ [(c,b)],s.charge + extra m s.pairs c b⟩

-- The exact necessary conditions for adding the pair (c_j,b_j).
def StepOK (m ell : Nat) (s : State) (c b : Nat) : Prop :=
  let p := s.pairs
  let j := p.length+1
  j ≤ m ∧ total p + c ≤ m+1 ∧ b ≤ min ell (m-j) ∧
  (j<ell → c=0) ∧ (j=ell → 0<c) ∧
  total p+c+b = j+conv p ∧ s.charge + extra m p c b ≤ 1

-- Enumerate every allowed c, derive b by the exact pairs recurrence.
def children (m ell : Nat) (s : State) : List State :=
  let p := s.pairs
  let j := p.length+1
  let a := j+conv p
  let q := total p
  if j > m || q > a || q > m+1 then [] else
  let d := a-q
  let lo := d-min ell (m-j)
  let hi := min (m+1-q) d
  ((List.range (hi+1-lo)).map (fun i => lo+i)).filterMap fun c =>
    let b := d-c
    if (j<ell && c != 0) || (j=ell && c=0) then none else
    if s.charge + extra m p c b ≤ 1 then some (nextState m s c b) else none

-- At the next post-pairs index the reversed gap list begins with the
-- immediately previous gap. Coefficients and gaps are exact integers.
def initGaps (p : List Pair) : List Int := (p.reverse.map (fun x => (x.2 : Int))) ++ [0]
def nextGap (p : List Pair) (N : Nat) (g : List Int) : Int :=
  (List.zipWith (fun c b => (c.1 : Int)*b) p g).sum +
  (N : Int)*(g[p.length]?.getD 0) + (p.length : Int) - (total p : Int) + 2 - (N : Int)

def safeTail (p : List Pair) (N : Nat) : Nat → List Int → Bool
  | 0, _ => true
  | 1, g => decide (0 ≤ nextGap p N g)
  | n+2, g =>
    let x := nextGap p N g
    if x < 0 then true else safeTail p N (n+1) (x::g)

def BadTail (p : List Pair) (N : Nat) : Nat → List Int → Prop
  | 0, _ => False
  | 1, g => nextGap p N g < 0
  | n+2, g => 0 ≤ nextGap p N g ∧ BadTail p N (n+1) (nextGap p N g::g)

def limit (p : List Pair) : Nat := (nextGap p 0 (initGaps p)).toNat

def leafSafe (s : State) : Bool :=
  let p := s.pairs
  (List.range (limit p)).all (fun n => safeTail p (n+1) (p.length+1) (initGaps p))

def search (m ell : Nat) : Nat → State → Bool
  | 0, s => leafSafe s
  | n+1, s => (children m ell s).all (search m ell n)

-- Exact path of admissible prefixes. No numerical heuristics in this relation.
inductive Path (m ell : Nat) : Nat → State → State → Prop where
  | nil (s : State) : Path m ell 0 s s
  | cons {n : Nat} {s t : State} {c b : Nat} :
      StepOK m ell s c b → Path m ell n (nextState m s c b) t → Path m ell (n+1) s t

theorem children_complete {m ell : Nat} {s : State} {c b : Nat}
    (h : StepOK m ell s c b) : nextState m s c b ∈ children m ell s := by
  rcases h with ⟨hj,hq,hb,hbefore,hat,hr,he⟩
  unfold children
  have ha : total s.pairs ≤ s.pairs.length+1+conv s.pairs := by omega
  have hq' : total s.pairs ≤ m+1 := by omega
  simp [show ¬s.pairs.length+1 > m by omega, show ¬total s.pairs > s.pairs.length+1+conv s.pairs by omega,
    show ¬total s.pairs > m+1 by omega]
  let d := s.pairs.length+1+conv s.pairs-total s.pairs
  let lo := d-min ell (m-(s.pairs.length+1))
  let hi := min (m+1-total s.pairs) d
  have hd : d=c+b := by dsimp [d]; omega
  have hlo : lo≤c := by dsimp [lo]; omega
  have hhi : c≤hi := by dsimp [hi]; omega
  refine ⟨c-lo, by omega, ?_⟩
  have hec : lo+(c-lo)=c := by omega
  have heb : d-c=b := by omega
  change ((s.pairs.length+1<ell → lo=0 ∧ c-lo=0) ∧
      (s.pairs.length+1=ell → lo=0 → ¬ c-lo=0)) ∧
    s.charge+extra m s.pairs (lo+(c-lo)) (d-(lo+(c-lo)))≤1 ∧
    nextState m s (lo+(c-lo)) (d-(lo+(c-lo))) = nextState m s c b
  refine ⟨⟨?_,?_⟩,?_⟩
  · intro hlt
    have hc := hbefore hlt
    omega
  · intro heq hlo0
    have hc := hat heq
    omega
  · rw [hec,heb]
    exact ⟨he,rfl⟩

theorem safeTail_sound (p : List Pair) (N n : Nat) (g : List Int)
    (h : safeTail p N n g = true) : ¬ BadTail p N n g := by
  induction n generalizing g with
  | zero => simp [BadTail]
  | succ n ih =>
    cases n with
    | zero =>
      simp only [safeTail, decide_eq_true_eq] at h
      simp only [BadTail]
      omega
    | succ n =>
      simp only [safeTail] at h
      simp only [BadTail]
      split at h
      · omega
      · intro hb
        exact ih _ h hb.2

theorem init_terminal_zero (p : List Pair) : (initGaps p)[p.length]?.getD 0 = 0 := by
  unfold initGaps
  rw [List.getElem?_append_right]
  · simp
  · simp

theorem first_limit (p : List Pair) (N : Nat) (h : 0 ≤ nextGap p N (initGaps p)) : N ≤ limit p := by
  unfold nextGap at h
  rw [init_terminal_zero] at h
  simp only [Int.mul_zero, Int.add_zero] at h
  unfold limit nextGap
  simp only [Int.ofNat_zero, Int.zero_mul, Int.add_zero, Int.sub_zero]
  omega

theorem leafSafe_sound (s : State) (N : Nat) (hn : 0 < N) (hlen : 0 < s.pairs.length)
    (h : leafSafe s = true) : ¬ BadTail s.pairs N (s.pairs.length+1) (initGaps s.pairs) := by
  intro hb
  obtain ⟨n, he⟩ : ∃ n : Nat, s.pairs.length = n+1 := ⟨s.pairs.length-1, by omega⟩
  have he' : s.pairs.length+1=n+2 := by omega
  have hfirst : 0 ≤ nextGap s.pairs N (initGaps s.pairs) := by
    rw [he'] at hb
    exact hb.1
  have hbound := first_limit _ _ hfirst
  unfold leafSafe at h
  have hs := List.all_eq_true.mp h (N-1) (List.mem_range.mpr (by omega))
  have heN : N-1+1=N := by omega
  rw [heN] at hs
  exact safeTail_sound _ _ _ _ hs hb

theorem search_sound {m ell n : Nat} {s t : State} (hp : Path m ell n s t)
    (h : search m ell n s = true) : leafSafe t = true := by
  induction hp with
  | nil s => exact h
  | cons hstep hpath ih =>
    apply ih
    exact List.all_eq_true.mp h _ (children_complete hstep)

theorem path_length {m ell n : Nat} {s t : State} (hp : Path m ell n s t) : t.pairs.length=s.pairs.length+n := by
  induction hp with
  | nil => simp
  | cons hstep hpath ih =>
    rw [ih]
    simp [nextState]
    omega

def searchAll (m : Nat) : Bool :=
  (List.range (m-1)).all (fun i => search m (i+2) (m-1) start)

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem cert2 : searchAll 2 = true := by decide
theorem cert3 : searchAll 3 = true := by decide
theorem cert4 : searchAll 4 = true := by decide
theorem cert5 : searchAll 5 = true := by decide
theorem cert6 : searchAll 6 = true := by decide
theorem cert7 : searchAll 7 = true := by decide
theorem cert8 : searchAll 8 = true := by decide
theorem cert9 : searchAll 9 = true := by decide
theorem cert10 : searchAll 10 = true := by decide
theorem cert11 : searchAll 11 = true := by decide
theorem cert12 : searchAll 12 = true := by decide
theorem cert13 : searchAll 13 = true := by decide
theorem cert14 : searchAll 14 = true := by decide

theorem finite_certificate (m : Nat) (hm : 2≤m) (hm' : m≤14) : searchAll m = true := by
  have hmCases : m=2 ∨ m=3 ∨ m=4 ∨ m=5 ∨ m=6 ∨ m=7 ∨ m=8 ∨ m=9 ∨ m=10 ∨ m=11 ∨ m=12 ∨ m=13 ∨ m=14 := by omega
  rcases hmCases with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  all_goals first | exact cert2 | exact cert3 | exact cert4 | exact cert5 | exact cert6 | exact cert7 | exact cert8 | exact cert9 | exact cert10 | exact cert11 | exact cert12 | exact cert13 | exact cert14

theorem no_small_counterexample {m ell : Nat} {t : State} (hm : 2≤m) (hm' : m≤14)
    (hell : 2≤ell) (hell' : ell≤m) (hp : Path m ell (m-1) start t) (N : Nat) (hN : 0<N) :
    ¬ BadTail t.pairs N (t.pairs.length+1) (initGaps t.pairs) := by
  have hc := finite_certificate m hm hm'
  unfold searchAll at hc
  have hs := List.all_eq_true.mp hc (ell-2) (List.mem_range.mpr (by omega))
  have he : ell-2+2=ell := by omega
  rw [he] at hs
  have hl := path_length hp
  have hl' : 0<t.pairs.length := by simp [start] at hl; omega
  exact leafSafe_sound _ N hN hl' (search_sound hp hs)

#print axioms children_complete
#print axioms safeTail_sound
#print axioms leafSafe_sound
#print axioms search_sound
#print axioms finite_certificate
#print axioms no_small_counterexample

end SignedEndpoint120
