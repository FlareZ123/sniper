import Std

/-! Independent all-level optimization for Agent20's literal 14-vertex graph.
Each tree is represented by its ordered edge sublist of the augmented graph.
The internal-edge bounds and existence of a root edge are redundant consequences
of being a tree (each seven-vertex induced subgraph is a forest). Connectivity
is tested by at most fourteen rounds of finite reachability from the apex.
The mathematical bridge to actual spanning trees uses connected + (v-1) edges.
This kernel certificate includes all integer levels, not just multiples of 3. -/
namespace ThirdForest45
abbrev Edge := Nat × Nat

def edges : List Edge := [(0,3),(1,4),(2,5),(3,4),(4,5),(3,5),(0,6),(1,6),
  (7,10),(8,11),(9,12),(10,11),(11,12),(10,12),(7,13),(8,13),
  (6,10),(3,13),(0,14),(1,14),(2,14),(3,14),(4,14),(5,14),(6,14),
  (7,14),(8,14),(9,14),(10,14),(11,14),(12,14),(13,14)]

def step (es : List Edge) (seen : List Nat) : List Nat :=
  (List.range 15).filter fun i => seen.contains i || es.any fun e =>
    (e.1 == i && seen.contains e.2) || (e.2 == i && seen.contains e.1)

def reach (es : List Edge) : Nat → List Nat
  | 0 => [14]
  | n+1 => step es (reach es n)

def rootEdge (e : Edge) : Bool := e.2 == 14
def inFirst (e : Edge) : Bool := e.1 < 7 && e.2 < 7
def inSecond (e : Edge) : Bool := 7 ≤ e.1 && e.1 < 14 && 7 ≤ e.2 && e.2 < 14

def base (i : Nat) : Int :=
  if i < 14 then (if i % 7 < 3 then 3 else if i % 7 < 6 then 2 else 1) else 0

def highEdge (e : Edge) : Bool := base e.1 + base e.2 == 5

def Tree (t : List Edge) : Prop := t.Sublist edges ∧ t.length = 14 ∧
  t.countP inFirst ≤ 6 ∧ t.countP inSecond ≤ 6 ∧ 0 < t.countP rootEdge ∧
  (reach t 14).length = 15

def score (w : Nat → Int) (es : List Edge) : Int :=
  (es.map fun e => w e.1 + w e.2).sum

def total (w : Nat → Int) : Int := ((List.range 14).map w).sum

def feasible (w : Nat → Int) (d : Int) : Prop :=
  ∀ t, Tree t → d ≤ 2 * total w - score w t

def box (k : Int) (w : Nat → Int) : Prop :=
  w 14 = 0 ∧ ∀ i : Nat, i < 14 → 0 ≤ w i ∧ w i ≤ k

-- Exactly the three tree certificates in the reviewed manuscript, ordered as edges.
def t1 : List Edge := [(0,3),(1,4),(2,5),(3,4),(3,5),(1,6),
  (7,10),(8,11),(9,12),(10,11),(10,12),(8,13),(0,14),(7,14)]
def t2 : List Edge := [(0,3),(1,4),(2,5),(4,5),(0,6),(1,6),
  (7,10),(8,11),(9,12),(11,12),(7,13),(8,13),(6,10),(2,14)]
def t3 : List Edge := [(0,3),(1,4),(2,5),(4,5),(0,6),(1,6),
  (7,10),(8,11),(9,12),(11,12),(7,13),(8,13),(3,13),(2,14)]

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem witness1 : Tree t1 := by unfold Tree; decide
theorem witness2 : Tree t2 := by unfold Tree; decide
theorem witness3 : Tree t3 := by unfold Tree; decide

theorem upper (k d : Int) (w : Nat → Int) (hw : box k w) (hd : feasible w d) :
    d ≤ 4*k/3 := by
  have p1 := hd t1 witness1
  have p2 := hd t2 witness2
  have p3 := hd t3 witness3
  simp [score,total,t1,t2,t3,List.range_succ,hw.1] at p1 p2 p3
  have h2 := (hw.2 2 (by decide)).2
  have h9 := (hw.2 9 (by decide)).2
  omega

def ones (i : Nat) : Int := if i < 14 then 1 else 0

theorem edgeBound (e : Edge) (he : e ∈ edges) :
    base e.1 + base e.2 ≤ 3 + (if inFirst e then 1 else 0) +
      (if inSecond e then 1 else 0) + (if highEdge e then 1 else 0) ∧
    ones e.1 + ones e.2 ≤ 2 - (if rootEdge e then 1 else 0) := by
  have h : edges.all (fun e => decide
    (base e.1 + base e.2 ≤ 3 + (if inFirst e then 1 else 0) +
      (if inSecond e then 1 else 0) + (if highEdge e then 1 else 0) ∧
    ones e.1 + ones e.2 ≤ 2 - (if rootEdge e then 1 else 0))) = true := by decide
  exact of_decide_eq_true (List.all_eq_true.mp h e he)

theorem sumBounds (t : List Edge) (h : ∀ e ∈ t, e ∈ edges) :
    score base t ≤ 3*(t.length : Int) + t.countP inFirst + t.countP inSecond +
      t.countP highEdge ∧
    score ones t ≤ 2*(t.length : Int) - t.countP rootEdge := by
  induction t with
  | nil => simp [score]
  | cons e t ih =>
    have he := edgeBound e (h e (by simp))
    have hh := ih (fun f hf => h f (by simp [hf]))
    simp only [score,List.map_cons,List.sum_cons,List.length_cons,List.countP_cons] at *
    by_cases h1 : inFirst e = true <;> by_cases h2 : inSecond e = true <;>
      by_cases h3 : highEdge e = true <;> by_cases h4 : rootEdge e = true <;>
      simp [h1,h2,h3,h4] at * <;> omega

theorem treeBounds (t : List Edge) (ht : Tree t) : score base t ≤ 60 ∧ score ones t ≤ 27 := by
  have h := sumBounds t (fun e he => ht.1.mem he)
  have hp : t.countP highEdge ≤ edges.countP highEdge := ht.1.countP_le
  have hhigh : edges.countP highEdge = 6 := by decide
  have hl := ht.2.1
  have h1 := ht.2.2.1
  have h2 := ht.2.2.2.1
  have hr := ht.2.2.2.2.1
  omega

def mix (a r : Int) (i : Nat) : Int := a*base i+r*ones i

theorem mixScore (a r : Int) (t : List Edge) :
    score (mix a r) t = a*score base t+r*score ones t := by
  induction t with
  | nil => simp [score]
  | cons e t ih =>
    change mix a r e.1+mix a r e.2+score (mix a r) t =
      a*(base e.1+base e.2+score base t)+r*(ones e.1+ones e.2+score ones t)
    rw [ih]
    simp only [mix,Int.mul_add]
    omega

theorem mixTotal (a r : Int) : total (mix a r) = 32*a+14*r := by
  simp [total,mix,base,ones,List.range_succ]
  omega

theorem profileBox (i : Nat) (hi : i < 14) : 0 ≤ base i ∧ base i ≤ 3 ∧ ones i = 1 := by
  have h : (List.range 14).all (fun i => decide
    (0 ≤ base i ∧ base i ≤ 3 ∧ ones i = 1)) = true := by decide
  exact of_decide_eq_true (List.all_eq_true.mp h i (List.mem_range.mpr hi))

theorem mixBox (a r : Int) (ha : 0 ≤ a) (hr : 0 ≤ r) : box (3*a+r) (mix a r) := by
  constructor
  · simp [mix,base,ones]
  · intro i hi
    have hb := profileBox i hi
    have h1 := Int.mul_le_mul_of_nonneg_left hb.1 ha
    have h2 := Int.mul_le_mul_of_nonneg_left hb.2.1 ha
    simp [mix,hb.2.2] at *
    omega

theorem mixFeasible (a r : Int) (ha : 0 ≤ a) (hr : 0 ≤ r) : feasible (mix a r) (4*a+r) := by
  intro t ht
  have hb := treeBounds t ht
  have h1 := Int.mul_le_mul_of_nonneg_left hb.1 ha
  have h2 := Int.mul_le_mul_of_nonneg_left hb.2 hr
  rw [mixScore,mixTotal]
  omega

theorem exact_integer_optimum (k : Int) (hk : 0 ≤ k) (d : Int) :
    (∃ w, box k w ∧ feasible w d) ↔ d ≤ 4*k/3 := by
  constructor
  · rintro ⟨w,hw,hd⟩
    exact upper k d w hw hd
  · intro hd
    let a := k/3
    let r := k%3
    have ha : 0 ≤ a := by omega
    have hr : 0 ≤ r := by omega
    have hkr : k=3*a+r := by omega
    have hval : 4*k/3=4*a+r := by omega
    refine ⟨mix a r, ?_, ?_⟩
    · rw [hkr]
      exact mixBox a r ha hr
    · intro t ht
      have h := mixFeasible a r ha hr t ht
      omega

#print axioms upper
#print axioms treeBounds
#print axioms mixFeasible
#print axioms exact_integer_optimum
end ThirdForest45
