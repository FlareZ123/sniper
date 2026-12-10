import Std

/-! Literal counterexamples to stronger AutoGraphForge burning/Roman rows.
    Vertices are exactly 0,...,n-1. No native_decide or assumed graph facts. -/
namespace RomanBurningCounter91
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
abbrev Graph := Nat → Nat → Bool

def vertices (n : Nat) : List Nat := List.range n

def ball1 (A : Graph) (x v : Nat) : Bool := x == v || A x v

def ball2 (n : Nat) (A : Graph) (x v : Nat) : Bool :=
  ball1 A x v || (vertices n).any (fun w => A x w && A w v)

def missed (n : Nat) (A : Graph) (x y : Nat) : List Nat :=
  (vertices n).filter (fun v => !(ball2 n A x v || ball1 A y v))

def checkObstruction (n : Nat) (A : Graph) : Bool :=
  (vertices n).all fun x => (vertices n).all fun y => decide (2 ≤ (missed n A x y).length)

def checkSymm (n : Nat) (A : Graph) : Bool :=
  (vertices n).all fun x => (vertices n).all fun y => A x y == A y x

def checkLoopless (n : Nat) (A : Graph) : Bool :=
  (vertices n).all fun x => !(A x x)

def degree (n : Nat) (A : Graph) (v : Nat) : Nat :=
  (vertices n).countP (A v)

def checkReg (n d : Nat) (A : Graph) : Bool :=
  (vertices n).all fun x => degree n A x == d

def checkEven (n : Nat) (A : Graph) : Bool :=
  (vertices n).all fun x => degree n A x % 2 == 0

def dom (n : Nat) (A : Graph) (hubs : List Nat) : Bool :=
  (vertices n).all fun v => hubs.any fun h => ball1 A h v

-- A standard (at-most-length) walk on the exact finite graph.
inductive Ball (n : Nat) (A : Graph) : Nat → Nat → Nat → Prop where
  | zero {x : Nat} : x < n → Ball n A 0 x x
  | stay {r x v : Nat} : Ball n A r x v → Ball n A (r+1) x v
  | step {r x u v : Nat} : Ball n A r x u → v < n → A u v = true → Ball n A (r+1) x v

theorem ball0_iff (n : Nat) (A : Graph) (x v : Nat) :
    Ball n A 0 x v ↔ x < n ∧ x = v := by
  constructor
  · intro h; cases h with | zero hx => exact ⟨hx,rfl⟩
  · rintro ⟨hx,rfl⟩; exact Ball.zero hx

theorem ball1_iff (n : Nat) (A : Graph) (x v : Nat) (hx : x < n) (hv : v < n) :
    Ball n A 1 x v ↔ ball1 A x v = true := by
  constructor
  · intro h; cases h with
    | stay h => obtain ⟨_,he⟩ := (ball0_iff n A x v).mp h; simp [ball1,he]
    | step h hlt ha =>
      rename_i u
      obtain ⟨_,he⟩ := (ball0_iff n A x u).mp h
      rw [← he] at ha; simp [ball1,ha]
  · intro h
    simp only [ball1, Bool.or_eq_true, beq_iff_eq] at h
    rcases h with h | h
    · subst v; exact Ball.stay (Ball.zero hx)
    · exact Ball.step (Ball.zero hx) hv h

theorem ball_end (n : Nat) (A : Graph) (r x v : Nat) (h : Ball n A r x v) : v < n := by
  induction h with
  | zero hx => exact hx
  | stay _ ih => exact ih
  | step _ hv _ _ => exact hv

theorem ball2_iff (n : Nat) (A : Graph) (x v : Nat) (hx : x < n) (hv : v < n) :
    Ball n A 2 x v ↔ ball2 n A x v = true := by
  constructor
  · intro h; cases h with
    | stay h => simp [ball2, (ball1_iff n A x v hx hv).mp h]
    | step h hlt ha =>
      rename_i w
      have hw := ball_end n A 1 x w h
      have h1 := (ball1_iff n A x w hx hw).mp h
      simp only [ball1, Bool.or_eq_true, beq_iff_eq] at h1
      rcases h1 with he | he
      · rw [← he] at ha; simp [ball2,ball1,ha]
      · simp only [ball2, Bool.or_eq_true]; right
        apply List.any_eq_true.mpr
        exact ⟨w,List.mem_range.mpr hw,by simp [he,ha]⟩
  · intro h
    simp only [ball2, Bool.or_eq_true, List.any_eq_true] at h
    rcases h with h | ⟨w,hw,h⟩
    · exact Ball.stay ((ball1_iff n A x v hx hv).mpr h)
    · have hlt : w < n := List.mem_range.mp hw
      simp only [Bool.and_eq_true] at h
      have he := h
      exact Ball.step (Ball.step (Ball.zero hx) hlt he.1) hv he.2

-- At least two distinct misses defeats the final radius-zero ball.
theorem two_missed_no_three (n : Nat) (A : Graph) (h : checkObstruction n A = true)
    (x y z : Nat) (hx : x < n) (hy : y < n) (hz : z < n) :
    ∃ v, v < n ∧ ¬ Ball n A 2 x v ∧ ¬ Ball n A 1 y v ∧ ¬ Ball n A 0 z v := by
  have hxy := (List.all_eq_true.mp (List.all_eq_true.mp h x (List.mem_range.mpr hx))) y (List.mem_range.mpr hy)
  have hlen : 2 ≤ (missed n A x y).length := of_decide_eq_true hxy
  have hn : (missed n A x y).Nodup := (List.nodup_range (n:=n)).filter _
  have two : ∃ a b, a ∈ missed n A x y ∧ b ∈ missed n A x y ∧ a ≠ b := by
    cases he : missed n A x y with
    | nil => simp [he] at hlen
    | cons a l =>
      cases l with
      | nil => simp [he] at hlen
      | cons b tail =>
        refine ⟨a,b,by simp [he],by simp [he],?_⟩
        rw [he] at hn
        intro e; subst b
        exact (List.nodup_cons.mp hn).1 (by simp)
  obtain ⟨a,b,ha,hb,hab⟩ := two
  have get : ∀ v, v ∈ missed n A x y → v ≠ z →
      v < n ∧ ¬ Ball n A 2 x v ∧ ¬ Ball n A 1 y v ∧ ¬ Ball n A 0 z v := by
    intro v hv hne
    obtain ⟨hv,he⟩ := List.mem_filter.mp hv
    have hv' : v < n := List.mem_range.mp hv
    refine ⟨hv',?_,?_,?_⟩
    · intro h2; have e := (ball2_iff n A x v hx hv').mp h2; simp [e] at he
    · intro h1; have e := (ball1_iff n A y v hy hv').mp h1; simp [e] at he
    · intro h0; exact hne ((ball0_iff n A z v).mp h0).2.symm
  by_cases he : a = z
  · exact ⟨b,get b hb (by intro h'; exact hab (he.trans h'.symm))⟩
  · exact ⟨a,get a ha he⟩

-- Four balls with positive-radius hubs suffice for any dominating triple.
theorem dominating_three_cover_four (n : Nat) (A : Graph) (a b c : Nat)
    (ha : a < n) (hb : b < n) (hc : c < n) (h : dom n A [a,b,c] = true) :
    ∀ v, v < n → Ball n A 3 a v ∨ Ball n A 2 b v ∨ Ball n A 1 c v := by
  intro v hv
  have hh := List.all_eq_true.mp h v (List.mem_range.mpr hv)
  simp only [List.any_cons, List.any_nil, Bool.or_false, Bool.or_eq_true] at hh
  rcases hh with h1 | h2 | h3
  · exact Or.inl (Ball.stay (Ball.stay ((ball1_iff n A a v ha hv).mpr h1)))
  · exact Or.inr (Or.inl (Ball.stay ((ball1_iff n A b v hb hv).mpr h2)))
  · exact Or.inr (Or.inr ((ball1_iff n A c v hc hv).mpr h3))

-- Three copies of K10. A-B boundary groups are local 0,1 / 2,3;
-- B-C boundary groups are local 4,5 / 6,7 in B, 0,1 / 2,3 in C.
-- Each deleted internal K2,2 is replaced by the corresponding external K2,2.
def cluster (x : Nat) : Nat := x / 10

def loc (x : Nat) : Nat := x % 10

def firstBoundary (x : Nat) : Bool := decide (loc x < 4)

def secondBoundary (x : Nat) : Bool := decide (4 ≤ loc x ∧ loc x < 8)

def differentGroup (x y : Nat) : Bool := !(loc x / 2 == loc y / 2)

def reg30 (x y : Nat) : Bool :=
  if x == y then false
  else if cluster x == cluster y then
    !((firstBoundary x && firstBoundary y && differentGroup x y) ||
      (cluster x == 1 && secondBoundary x && secondBoundary y && differentGroup x y))
  else if cluster x == 0 && cluster y == 1 || cluster x == 1 && cluster y == 0 then
    firstBoundary x && firstBoundary y && !differentGroup x y
  else if cluster x == 1 && cluster y == 2 then
    secondBoundary x && firstBoundary y && ((loc x-4)/2 == loc y/2)
  else if cluster x == 2 && cluster y == 1 then
    secondBoundary y && firstBoundary x && ((loc y-4)/2 == loc x/2)
  else false

-- Cactus: three private triangles at hubs 0,1,2 and two 6-cycles
-- linking consecutive hubs via two internally disjoint length-three paths.
def cactusEdges : List (Nat × Nat) :=
  [(0,3),(0,4),(0,9),(0,10),(1,5),(1,6),(1,11),(1,12),
   (1,13),(1,14),(2,7),(2,8),(2,15),(2,16),(3,4),(5,6),(7,8),
   (9,11),(10,12),(13,15),(14,16)]

def cactus17 (x y : Nat) : Bool := cactusEdges.contains (x,y) || cactusEdges.contains (y,x)

-- All certificates compute only finite exact adjacency, not the original
-- empirical data. The graph-walk bridge above quantifies over all ignitions.
theorem reg30_symm : checkSymm 30 reg30 = true := by decide

theorem reg30_loopless : checkLoopless 30 reg30 = true := by decide

theorem reg30_regular : checkReg 30 9 reg30 = true := by decide

theorem reg30_dom : dom 30 reg30 [4,18,24] = true := by decide

theorem cactus17_symm : checkSymm 17 cactus17 = true := by decide

theorem cactus17_loopless : checkLoopless 17 cactus17 = true := by decide

theorem cactus17_even : checkEven 17 cactus17 = true := by decide

theorem cactus17_dom : dom 17 cactus17 [0,1,2] = true := by decide

-- Direct evaluation of missed counts; this is a finite proof of the literal
-- graph property, not merely a hash of Python output.
theorem reg30_obstruction : checkObstruction 30 reg30 = true := by decide

theorem cactus17_obstruction : checkObstruction 17 cactus17 = true := by decide

-- Witness checks for connectedness via finite walks from a root.
def traceOK (n : Nat) (A : Graph) (x : Nat) : List Nat → Bool
  | [] => true
  | y::ys => decide (y < n) && (x == y || A x y) && traceOK n A y ys

def traceEnd (x : Nat) : List Nat → Nat
  | [] => x
  | y::ys => traceEnd y ys

theorem trace_extend (n : Nat) (A : Graph) (l : List Nat) (r s x : Nat)
    (h : Ball n A r s x) (ht : traceOK n A x l = true) :
    Ball n A (r+l.length) s (traceEnd x l) := by
  induction l generalizing r x with
  | nil => simpa [traceEnd] using h
  | cons y ys ih =>
    simp only [traceOK, Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq, decide_eq_true_eq] at ht
    have hb : Ball n A (r+1) s y := by
      rcases ht.1.2 with he | he
      · subst y; exact Ball.stay h
      · exact Ball.step h ht.1.1 he
    have hb' := ih (r+1) y hb ht.2
    simpa [traceEnd, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using hb'

def checkRoot (n : Nat) (A : Graph) (r : Nat) (routes : Nat → List Nat) : Bool :=
  decide (r < n) && (vertices n).all fun v => traceOK n A r (routes v) && traceEnd r (routes v) == v

theorem root_reach (n : Nat) (A : Graph) (r : Nat) (routes : Nat → List Nat)
    (h : checkRoot n A r routes = true) (v : Nat) (hv : v < n) :
    ∃ k, Ball n A k r v := by
  simp only [checkRoot, Bool.and_eq_true, decide_eq_true_eq] at h
  have htrace := List.all_eq_true.mp h.2 v (List.mem_range.mpr hv)
  simp only [Bool.and_eq_true, beq_iff_eq] at htrace
  have hb := trace_extend n A (routes v) 0 r r (Ball.zero h.1) htrace.1
  rw [htrace.2] at hb
  exact ⟨_,hb⟩

def regRoutes (v : Nat) : List Nat :=
  if v < 10 then [v]
  else if v < 20 then [0,10,18,v]
  else [0,10,18,14,20,24,v]

def cactusRoutes (v : Nat) : List Nat :=
  if v == 0 then []
  else if v == 3 || v == 4 || v == 9 || v == 10 then [v]
  else if v == 11 then [9,11]
  else if v == 12 then [10,12]
  else if v == 1 || v == 5 || v == 6 || v == 13 || v == 14 then [9,11,1,v]
  else if v == 15 then [9,11,1,13,15]
  else if v == 16 then [9,11,1,14,16]
  else [9,11,1,13,15,2,v]

theorem reg30_root : checkRoot 30 reg30 4 regRoutes = true := by decide

theorem cactus17_root : checkRoot 17 cactus17 0 cactusRoutes = true := by decide

-- All 4-cliques are excluded (including repeated entries, by looplessness).
def checkNoK4 (n : Nat) (A : Graph) : Bool :=
  (vertices n).all fun x => (vertices n).all fun y =>
    (vertices n).all fun z => (vertices n).all fun w =>
      !(A x y && A x z && A x w && A y z && A y w && A z w)

theorem cactus17_k4free : checkNoK4 17 cactus17 = true := by decide

def labels (hubs : List Nat) (k v : Nat) : Nat := if hubs.contains v then k else 0

def weight (n : Nat) (f : Nat → Nat) : Nat := ((vertices n).map f).sum

def checkRoman (n : Nat) (A : Graph) (f : Nat → Nat) : Bool :=
  (vertices n).all fun v => decide (f v ≤ 2) &&
    (f v != 0 || (vertices n).any fun w => A v w && f w == 2)

def checkDoubleRoman (n : Nat) (A : Graph) (f : Nat → Nat) : Bool :=
  (vertices n).all fun v => decide (f v ≤ 3) &&
    (f v != 0 || (vertices n).any (fun w => A v w && f w == 3) ||
      decide (2 ≤ (vertices n).countP (fun w => A v w && f w == 2))) &&
    (f v != 1 || (vertices n).any fun w => A v w && decide (2 ≤ f w))

theorem reg30_double_label : checkDoubleRoman 30 reg30 (labels [4,18,24] 3) = true := by decide

theorem reg30_double_weight : weight 30 (labels [4,18,24] 3) = 9 := by decide

theorem cactus17_roman_label : checkRoman 17 cactus17 (labels [0,1,2] 2) = true := by decide

theorem cactus17_roman_weight : weight 17 (labels [0,1,2] 2) = 6 := by decide

theorem cactus17_double_label : checkDoubleRoman 17 cactus17 (labels [0,1,2] 3) = true := by decide

theorem cactus17_double_weight : weight 17 (labels [0,1,2] 3) = 9 := by decide

-- Literal radius-cover statements, beyond the finite Boolean checks.
theorem reg30_no_three (x y z : Nat) (hx : x < 30) (hy : y < 30) (hz : z < 30) :
    ∃ v, v < 30 ∧ ¬ Ball 30 reg30 2 x v ∧ ¬ Ball 30 reg30 1 y v ∧ ¬ Ball 30 reg30 0 z v :=
  two_missed_no_three 30 reg30 reg30_obstruction x y z hx hy hz

theorem cactus17_no_three (x y z : Nat) (hx : x < 17) (hy : y < 17) (hz : z < 17) :
    ∃ v, v < 17 ∧ ¬ Ball 17 cactus17 2 x v ∧ ¬ Ball 17 cactus17 1 y v ∧ ¬ Ball 17 cactus17 0 z v :=
  two_missed_no_three 17 cactus17 cactus17_obstruction x y z hx hy hz

theorem reg30_cover_four : ∀ v, v < 30 → Ball 30 reg30 3 4 v ∨ Ball 30 reg30 2 18 v ∨ Ball 30 reg30 1 24 v :=
  dominating_three_cover_four 30 reg30 4 18 24 (by decide) (by decide) (by decide) reg30_dom

theorem cactus17_cover_four : ∀ v, v < 17 → Ball 17 cactus17 3 0 v ∨ Ball 17 cactus17 2 1 v ∨ Ball 17 cactus17 1 2 v :=
  dominating_three_cover_four 17 cactus17 0 1 2 (by decide) (by decide) (by decide) cactus17_dom

#print axioms reg30_no_three
#print axioms cactus17_no_three
#print axioms reg30_cover_four
#print axioms cactus17_cover_four
#print axioms reg30_root
#print axioms cactus17_root
#print axioms root_reach
#print axioms cactus17_k4free
#print axioms reg30_double_label
#print axioms reg30_double_weight
#print axioms cactus17_roman_label
#print axioms cactus17_roman_weight
#print axioms cactus17_double_label
#print axioms cactus17_double_weight
#print axioms reg30_obstruction
#print axioms cactus17_obstruction
#print axioms two_missed_no_three
#print axioms dominating_three_cover_four
end RomanBurningCounter91
