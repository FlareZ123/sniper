import Std

/-! Independent finite graph model for the Rossmann--Voll net example.
Vertices 0,1,2 are the triangle; 3,4,5 are its private leaves; 6 is the apex.
The admissible lists are exactly the six-edge connected subsets of the augmented
simple graph. The elementary graph-theoretic bridge is connected + (v-1) edges
iff tree, and reachability stabilizes after at most six steps on seven vertices.
The optimization below is universal in k and all six integer vertex weights. -/
namespace NetForest45
abbrev Edge := Nat × Nat

def edges : List Edge := [(0,1),(0,2),(1,2),(0,3),(1,4),(2,5),
  (0,6),(1,6),(2,6),(3,6),(4,6),(5,6)]

def step (es : List Edge) (seen : List Nat) : List Nat :=
  (List.range 7).filter fun i => seen.contains i || es.any fun e =>
    (e.1 == i && seen.contains e.2) || (e.2 == i && seen.contains e.1)

def reach (es : List Edge) : Nat → List Nat
  | 0 => [6]
  | n+1 => step es (reach es n)

def isRoot (e : Edge) : Bool := e.2 == 6

def isPendant (e : Edge) : Bool := e.2 == 3 || e.2 == 4 || e.2 == 5

-- The root-edge condition follows from connectivity and is included explicitly.
-- The sublist convention fixes the order of the undirected edge subset.
def Tree (t : List Edge) : Prop := t.Sublist edges ∧ t.length = 6 ∧
  0 < t.countP isRoot ∧ (reach t 6).length = 7

def score (w : Nat → Int) (es : List Edge) : Int :=
  (es.map fun e => w e.1 + w e.2).sum

def total (w : Nat → Int) : Int := w 0+w 1+w 2+w 3+w 4+w 5

def feasible (w : Nat → Int) (d : Int) : Prop :=
  ∀ t, Tree t → d ≤ 2 * total w - score w t

def box (k : Int) (w : Nat → Int) : Prop :=
  w 6 = 0 ∧ ∀ i : Nat, i < 6 → 0 ≤ w i ∧ w i ≤ k

-- The three isolated pendant arcs and three different leaf-rooted spanning trees.
def tP : List Edge := [(0,3),(1,4),(2,5),(3,6),(4,6),(5,6)]
def t0 : List Edge := [(0,1),(0,2),(0,3),(1,4),(2,5),(3,6)]
def t1 : List Edge := [(0,1),(1,2),(0,3),(1,4),(2,5),(4,6)]
def t2 : List Edge := [(0,2),(1,2),(0,3),(1,4),(2,5),(5,6)]

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem witnessP : Tree tP := by unfold Tree; decide
theorem witness0 : Tree t0 := by unfold Tree; decide
theorem witness1 : Tree t1 := by unfold Tree; decide
theorem witness2 : Tree t2 := by unfold Tree; decide

theorem upper (k d : Int) (w : Nat → Int) (hw : box k w) (hd : feasible w d) :
    d ≤ 3*k/2 := by
  have p := hd tP witnessP
  have p0 := hd t0 witness0
  have p1 := hd t1 witness1
  have p2 := hd t2 witness2
  simp [score,total,tP,t0,t1,t2,hw.1] at p p0 p1 p2
  have h3 := (hw.2 3 (by decide)).2
  have h4 := (hw.2 4 (by decide)).2
  have h5 := (hw.2 5 (by decide)).2
  omega

def coreFlag (i : Nat) : Int := if i < 3 then 1 else 0
def leafFlag (i : Nat) : Int := if 3 ≤ i ∧ i < 6 then 1 else 0
def uniform (y k : Int) (i : Nat) : Int := coreFlag i*y + leafFlag i*k

def coreCount (es : List Edge) : Int := (es.map fun e => coreFlag e.1 + coreFlag e.2).sum
def leafCount (es : List Edge) : Int := (es.map fun e => leafFlag e.1 + leafFlag e.2).sum

theorem uniform_score (y k : Int) (es : List Edge) :
    score (uniform y k) es = coreCount es*y + leafCount es*k := by
  induction es with
  | nil => simp [score,coreCount,leafCount]
  | cons e es ih =>
    change uniform y k e.1 + uniform y k e.2 + score (uniform y k) es =
      (coreFlag e.1+coreFlag e.2+coreCount es)*y +
      (leafFlag e.1+leafFlag e.2+leafCount es)*k
    rw [ih]
    simp only [uniform,Int.add_mul]
    omega

-- Local coefficient inequalities checked on the actual 12 graph edges.
theorem edgeBound1 (e : Edge) (he : e ∈ edges) :
    2*(leafFlag e.1 + leafFlag e.2) + coreFlag e.1 + coreFlag e.2 ≤
      2 + (if isPendant e then 1 else 0) := by
  have h : edges.all (fun e => decide
      (2*(leafFlag e.1 + leafFlag e.2) + coreFlag e.1 + coreFlag e.2 ≤
        2 + (if isPendant e then 1 else 0))) = true := by decide
  exact of_decide_eq_true (List.all_eq_true.mp h e he)

theorem edgeBound2 (e : Edge) (he : e ∈ edges) :
    leafFlag e.1 + leafFlag e.2 + coreFlag e.1 + coreFlag e.2 ≤
      2 - (if isRoot e then 1 else 0) := by
  have h : edges.all (fun e => decide
      (leafFlag e.1 + leafFlag e.2 + coreFlag e.1 + coreFlag e.2 ≤
        2 - (if isRoot e then 1 else 0))) = true := by decide
  exact of_decide_eq_true (List.all_eq_true.mp h e he)

theorem sumBounds (t : List Edge) (h : ∀ e ∈ t, e ∈ edges) :
    2*leafCount t + coreCount t ≤ 2*(t.length : Int) + t.countP isPendant ∧
    leafCount t + coreCount t ≤ 2*(t.length : Int) - t.countP isRoot := by
  induction t with
  | nil => simp [leafCount,coreCount]
  | cons e t ih =>
    have he := h e (by simp)
    have he1 := edgeBound1 e he
    have he2 := edgeBound2 e he
    have hh := ih (fun f hf => h f (by simp [hf]))
    simp only [leafCount,coreCount,List.map_cons,List.sum_cons,List.length_cons,
      List.countP_cons] at *
    by_cases hp : isPendant e = true <;> by_cases hr : isRoot e = true <;>
      simp [hp,hr] at * <;> omega

theorem coeffBounds (t : List Edge) (ht : Tree t) :
    2*leafCount t + coreCount t ≤ 15 ∧ leafCount t + coreCount t ≤ 11 := by
  have h := sumBounds t (fun e he => ht.1.mem he)
  have hp : t.countP isPendant ≤ edges.countP isPendant := ht.1.countP_le
  have hpend : edges.countP isPendant = 3 := by decide
  have hr := ht.2.2.1
  have hl := ht.2.1
  omega

theorem uniform_bound (k y : Int) (hy : y ≤ k) (hk : k ≤ 2*y) (t : List Edge)
    (ht : Tree t) : score (uniform y k) t ≤ 4*k+7*y := by
  have h := coeffBounds t ht
  let d := k-y
  let e := 2*y-k
  have hd : 0 ≤ d := by omega
  have he : 0 ≤ e := by omega
  have hy' : y = d+e := by omega
  have hk' : k = 2*d+e := by omega
  have h1 := Int.mul_le_mul_of_nonneg_right h.1 hd
  have h2 := Int.mul_le_mul_of_nonneg_right h.2 he
  rw [uniform_score,hy',hk']
  simp only [Int.add_mul,Int.mul_add,Int.mul_assoc] at h1 h2 ⊢
  have hm : leafCount t * (2*d) = 2*(leafCount t*d) := by
    rw [← Int.mul_assoc, Int.mul_comm (leafCount t) 2, Int.mul_assoc]
  omega

theorem uniform_total (y k : Int) : total (uniform y k) = 3*y+3*k := by
  simp [total,uniform,coreFlag,leafFlag]
  omega

theorem uniform_box (k y : Int) (hk : 0 ≤ k) (hy : 0 ≤ y) (hyk : y ≤ k) :
    box k (uniform y k) := by
  constructor
  · simp [uniform,coreFlag,leafFlag]
  · intro i hi
    by_cases h : i < 3
    · have h' : ¬ 3 ≤ i := by omega
      simp [uniform,coreFlag,leafFlag,h,h',hy,hyk]
    · have h' : 3 ≤ i := by omega
      simp [uniform,coreFlag,leafFlag,h,h',hi,hk]

theorem attain (k : Int) (hk : 0 ≤ k) :
    box k (uniform ((k+1)/2) k) ∧ feasible (uniform ((k+1)/2) k) (3*k/2) := by
  let y := (k+1)/2
  have hy : 0 ≤ y := by omega
  have hyk : y ≤ k := by omega
  have hky : k ≤ 2*y := by omega
  constructor
  · exact uniform_box k y hk hy hyk
  · intro t ht
    have hb := uniform_bound k y hyk hky t ht
    have ht' := uniform_total y k
    change 3*k/2 ≤ 2*total (uniform y k) - score (uniform y k) t
    omega

-- Literal all-level maximum of min over augmented spanning trees.
theorem exact_integer_optimum (k : Int) (hk : 0 ≤ k) (d : Int) :
    (∃ w, box k w ∧ feasible w d) ↔ d ≤ 3*k/2 := by
  constructor
  · rintro ⟨w,hw,hd⟩
    exact upper k d w hw hd
  · intro hd
    refine ⟨uniform ((k+1)/2) k, (attain k hk).1, ?_⟩
    intro t ht
    have h := (attain k hk).2 t ht
    omega

#print axioms upper
#print axioms coeffBounds
#print axioms uniform_bound
#print axioms exact_integer_optimum
end NetForest45
