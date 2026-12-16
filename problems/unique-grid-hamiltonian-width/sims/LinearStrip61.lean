import Std

/- Arithmetic and ordered-pair cores of the linear strip construction.
   The planar/grid interpretation and the global matching existence are analytic. -/
namespace LinearStrip61

/-- An inward-facing consecutive pair in a noncrossing ordered matching
must be paired to each other. The equivalence is involutivity of the mate map. -/
theorem inward_mates {a b u v : Int} (hab : a < b) (hau : a < u) (hvb : v < b)
    (hu : ¬ (a < u ∧ u < b)) (hv : ¬ (a < v ∧ v < b))
    (hnc : ¬ (v < a ∧ a < b ∧ b < u))
    (hinv : u = b ↔ v = a) : u = b ∧ v = a := by
  by_cases h : u = b
  · exact ⟨h, hinv.mp h⟩
  · have h' : v ≠ a := fun e => h (hinv.mpr e)
    exfalso
    apply hnc
    omega

/-- If an unmatched hole is between the two endpoints of a pair,
that violates the no-enclosed-unmatched condition. -/
theorem unmatched_not_approaching {a b partner : Int} (hab : a < b)
    (hp : partner < b) (hadj : ¬ (a < partner ∧ partner < b))
    (hne : partner ≠ a) (hfree : ¬ (partner < a ∧ a < b)) : False := by omega

/-- Odd-distance inward endpoints remain distinct until exactly adjacent. -/
theorem pair_motion {a b k t : Int} (h : b - a = 2*k + 1)
    (_ht : 0 ≤ t) (hk : t ≤ k) :
    a+t < b-t ∧ ((b-t)-(a+t)=1 ↔ t=k) := by omega

/-- A strictly nested pair disappears earlier than its enclosing pair. -/
theorem nested_earlier {a b c d k l : Int} (hac : a < c) (hdb : d < b)
    (hab : b-a = 2*k+1) (hcd : d-c = 2*l+1) : l < k := by omega

/-- Every matched pair in rows 0,...,m-1 disappears within floor(m/2) columns. -/
theorem pair_time_bound {m a b k : Nat} (hb : b < m) (h : b = a + 2*k + 1) :
    k+1 ≤ m/2 := by omega

/-- The nonmatching possible velocities cannot collide at distance >=3. -/
theorem distant_move {a b u v : Int} (h : a+3 ≤ b)
    (hu : -1 ≤ u ∧ u ≤ 1) (hv : -1 ≤ v ∧ v ≤ 1) : a+u < b+v := by omega

/-- At gap 1 or 2, the only bad order is the inward velocity combination. -/
theorem near_move {a b u v : Int} (h : a < b)
    (hu : u = -1 ∨ u = 1) (hv : v = -1 ∨ v = 1)
    (hbad : ¬ (u = 1 ∧ v = -1)) : a+u < b+v := by omega

/-- A cup over R^p L^q deletes exactly the adjacent central pair and moves
all other holes one step, giving precisely the interior rows. -/
theorem cup_holes {a p q z : Nat} (hp : 0 < p) (hq : 0 < q) :
    (a < z ∧ z < a+p+q-1) ↔
      (∃ i : Nat, i+1<p ∧ z=a+i+1) ∨
      (∃ j : Nat, 0<j ∧ j<q ∧ z+1=a+p+j) := by
  constructor
  · intro ⟨hl,hr⟩
    by_cases hz : z < a+p
    · left
      exact ⟨z-a-1, by omega, by omega⟩
    · right
      exact ⟨z+1-a-p, by omega, by omega, by omega⟩
  · intro h
    rcases h with ⟨i,hi,he⟩ | ⟨j,hj,hq',he⟩ <;> omega

/-- The two moving parts of a cup are disjoint. -/
theorem cup_parts_disjoint {a p q z : Nat}
    (h : ∃ i : Nat, i+1<p ∧ z=a+i+1)
    (g : ∃ j : Nat, 0<j ∧ j<q ∧ z+1=a+p+j) : False := by
  rcases h with ⟨i,hi,he⟩
  rcases g with ⟨j,hj,_,he'⟩
  omega

/-- A right-moving hole run with an occupied row immediately after it
is exactly the complement of the outgoing first-row stub of its through interval. -/
theorem through_right {a k z : Nat} :
    (a < z ∧ z ≤ a+k) ↔ ∃ i : Nat, i < k ∧ z=a+i+1 := by
  constructor
  · intro h
    exact ⟨z-a-1, by omega, by omega⟩
  · rintro ⟨i,hi,he⟩
    omega

/-- The corresponding left-moving hole run. -/
theorem through_left {a k z : Nat} :
    (a ≤ z ∧ z < a+k) ↔ ∃ i : Nat, i < k ∧ z+1=a+i+1 := by
  constructor
  · intro h
    exact ⟨z-a, by omega, by omega⟩
  · rintro ⟨i,hi,he⟩
    omega

/-- Stub-pair chain used for one simultaneous outer-pair layer. -/
def adjacentPairs (a : Nat) : Nat → List (Nat × Nat)
  | 0 => []
  | n+1 => (a,a+1) :: adjacentPairs (a+2) n

def joinFront : List (Nat × Nat) → List (Nat × Nat)
  | (a,_) :: (_,d) :: rest => (a,d) :: rest
  | xs => xs

def collapseChain : Nat → List (Nat × Nat) → List (Nat × Nat)
  | 0, xs => xs
  | n+1, xs => collapseChain n (joinFront xs)

/-- Each prefix cap joins two previously distinct paths. After all boundary
caps in a block, only its two outer stubs are paired. -/
theorem collapse_acc (a b k : Nat) :
    collapseChain k ((a,b)::adjacentPairs (b+1) k) = [(a,b+2*k)] := by
  induction k generalizing b with
  | zero => simp [collapseChain, adjacentPairs]
  | succ k ih =>
    simp only [collapseChain, adjacentPairs, joinFront]
    have he : b+1+1 = b+2 := by omega
    have he' : b+1+2 = (b+2)+1 := by omega
    rw [he, he', ih]
    congr 2
    omega

theorem collapse_adjacent (a k : Nat) :
    collapseChain k (adjacentPairs a (k+1)) = [(a,a+2*k+1)] := by
  simp only [adjacentPairs]
  have he : a+2 = (a+1)+1 := by omega
  rw [he, collapse_acc]
  congr 2
  omega

/-- In a cap chain the next path is disjoint from the accumulated path. -/
theorem chain_cap_distinct {a b : Nat} (h : a < b) :
    a < b ∧ b < b+1 ∧ b+1 < b+2 := by omega

/-- The end of a depth-d active interval cannot support cap index j
unless j is at least two positions before its right end. -/
theorem tail_layer {k j d : Nat} (h : j+2 ≤ k-d) (hd : d ≤ k) :
    d+j+2 ≤ k := by omega

/-- Tail-cap occurrences have the parity of the depth, and at most floor((k-j)/2)
possible depths. This is the exact arithmetic injection used in the proof. -/
theorem tail_depth_slot {k j d : Nat} (hk : k%2=0) (hj : j≤k)
    (h : d+j+2≤k) (hp : d%2=j%2) : d/2 < (k-j)/2 := by omega

/-- The depth-slot map is injective on the prescribed parity class. -/
theorem tail_depth_injective {d e : Nat} (h : d%2=e%2) (he : d/2=e/2) : d=e := by omega

def tailCount : Nat → Nat
  | 0 => 0
  | n+1 => tailCount n + (n+1)/2

theorem tail_two (n : Nat) : tailCount (n+2)=tailCount n+n+1 := by
  simp only [tailCount]
  omega

theorem tail_even (n : Nat) : tailCount (2*n)=n*n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have he : 2*(n+1)=2*n+2 := by omega
    rw [he, tail_two, ih]
    simp [Nat.add_mul, Nat.mul_add]
    omega

theorem tail_odd (n : Nat) : tailCount (2*n+1)=n*(n+1) := by
  simp only [tailCount, tail_even, Nat.mul_succ]
  omega

/-- Nesting of a parenthesis word, summed at the openings. -/
def opens : List Bool → Nat
  | [] => 0
  | true::xs => opens xs+1
  | false::xs => opens xs

def bal : List Bool → Int
  | [] => 0
  | true::xs => 1+bal xs
  | false::xs => -1+bal xs

def nestFrom (h : Int) : List Bool → Int
  | [] => 0
  | true::xs => h+nestFrom (h+1) xs
  | false::xs => nestFrom (h-1) xs

theorem nest_shift_two (h : Int) (xs : List Bool) :
    nestFrom (h+2) xs=nestFrom h xs+2*(opens xs : Int) := by
  induction xs generalizing h with
  | nil => simp [nestFrom, opens]
  | cons x xs ih =>
    cases x
    · simp only [nestFrom, opens]
      have e : h+2-1=(h-1)+2 := by omega
      rw [e, ih]
    · simp only [nestFrom, opens]
      have e : h+2+1=(h+1)+2 := by omega
      rw [e, ih]
      omega

theorem nest_append (h : Int) (xs ys : List Bool) :
    nestFrom h (xs++ys)=nestFrom h xs+nestFrom (h+bal xs) ys := by
  induction xs generalizing h with
  | nil => simp [nestFrom, bal]
  | cons x xs ih =>
    cases x
    · simp only [List.cons_append, nestFrom, bal, ih]
      have e : h-1+bal xs=h+(-1+bal xs) := by omega
      rw [e]
    · simp only [List.cons_append, nestFrom, bal, ih]
      have e : h+1+bal xs=h+(1+bal xs) := by omega
      rw [e]
      omega

/-- Each valley swap adds exactly one nesting, with arbitrary context. -/
theorem valley_gain (h : Int) (pre post : List Bool) :
    nestFrom h (pre++true::false::post)=nestFrom h (pre++false::true::post)+1 := by
  rw [nest_append, nest_append]
  simp only [nestFrom]
  have e : h+bal pre+1-1=h+bal pre-1+1 := by omega
  rw [e]
  omega

/-- Capping two opening endpoints removes their mutual nesting and two
ancestors from each opening in the balanced intervening interior. -/
theorem double_open_drop (h : Int) (A B tail : List Bool) (hA : bal A=0) :
    nestFrom h (true::false::(A++true::(B++false::tail)))
      = nestFrom h (true::true::(A++false::(B++false::tail))) -1-2*(opens A : Int) := by
  simp only [nestFrom]
  rw [nest_append, nest_append, hA]
  have e1 : h+1-1=h := by omega
  have e2 : h+1+1=h+2 := by omega
  rw [e1,e2,nest_shift_two]
  simp only [Int.add_zero,nestFrom]
  have e3 : h+2-1=h+1 := by omega
  rw [e3]
  omega

/-- The two-closing case is the reflected nesting loss. -/
theorem double_close_drop (h : Int) (A B tail : List Bool) (hA : bal A=0) (hB : bal B=0) :
    nestFrom h (true::(B++false::(A++true::false::tail)))
      = nestFrom h (true::(B++true::(A++false::false::tail))) -1-2*(opens A : Int) := by
  simp only [nestFrom]
  rw [nest_append, nest_append, hB]
  simp only [Int.add_zero,nestFrom]
  rw [nest_append,nest_append,hA]
  have e1 : h+1-1=h := by omega
  have e2 : h+1+1=h+2 := by omega
  rw [e1,e2,nest_shift_two]
  simp only [Int.add_zero,nestFrom]
  have e3 : h+2-1-1=h+1-1 := by omega
  rw [e3]
  omega

/-- Moving a virtual adjacent pair left across a closing endpoint is one
valley swap (and the right-across-opening case is its mirror). -/
theorem virtual_left (h : Int) (pre post : List Bool) :
    nestFrom h (pre++true::false::false::post)=nestFrom h (pre++false::true::false::post)+1 := by
  exact valley_gain h pre (false::post)

theorem virtual_right (h : Int) (pre post : List Bool) :
    nestFrom h (pre++true::true::false::post)=nestFrom h (pre++true::false::true::post)+1 := by
  simpa only [List.append_assoc,List.singleton_append] using valley_gain h (pre++[true]) post

/-- A potential gaining at most one per column telescopes. -/
theorem potential_walk (f : Nat → Int) (D : Nat)
    (h : ∀ t<D, f (t+1)≤f t+1) : f D≤f 0+(D : Int) := by
  induction D with
  | zero => omega
  | succ D ih =>
    have h1 := h D (by omega)
    have h2 := ih (fun t ht => h t (by omega))
    omega

/-- The final dense column contributes zero; the same-phase distance is even. -/
theorem exact_even_lower {N D : Nat} (h : N+1≤D) (he : D%2=0) :
    2*(N/2+1)≤D := by omega

/-- If intact runs are shorter than D, b damaged columns and d deletions
force the asserted floor lower bound. -/
theorem floor_bound {n b d D : Nat} (hD : 0 < D) (hb : b ≤ d)
    (hn : n ≤ b+(b+1)*(D-1)) : n/D ≤ d := by
  have h1 : b+(b+1)*(D-1) < (b+1)*D := by
    have h2 : (b+1)*(D-1)+ (b+1) = (b+1)*D := by
      rw [← Nat.mul_succ]
      congr 1
      omega
    omega
  have h2 : (b+1)*D ≤ (d+1)*D := Nat.mul_le_mul_right D (by omega)
  have h3 : n < (d+1)*D := Nat.lt_of_lt_of_le (Nat.lt_of_le_of_lt hn h1) h2
  have h4 : n/D < d+1 := (Nat.div_lt_iff_lt_mul hD).2 h3
  omega

#print axioms inward_mates
#print axioms unmatched_not_approaching
#print axioms pair_motion
#print axioms nested_earlier
#print axioms pair_time_bound
#print axioms distant_move
#print axioms near_move
#print axioms cup_holes
#print axioms cup_parts_disjoint
#print axioms through_right
#print axioms through_left
#print axioms collapse_acc
#print axioms collapse_adjacent
#print axioms chain_cap_distinct
#print axioms tail_layer
#print axioms tail_depth_slot
#print axioms tail_depth_injective
#print axioms tail_even
#print axioms tail_odd
#print axioms nest_shift_two
#print axioms nest_append
#print axioms valley_gain
#print axioms double_open_drop
#print axioms double_close_drop
#print axioms virtual_left
#print axioms virtual_right
#print axioms potential_walk
#print axioms exact_even_lower
#print axioms floor_bound
end LinearStrip61
