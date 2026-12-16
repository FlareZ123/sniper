import Std

namespace CoronaPacking81

-- The degree optimization for a graph with one new pendant at each core
-- vertex reduces to integer stable-set dilates. No graph finiteness
-- convention is hidden: the objective sums over the supplied vertex list.
def Feasible {V : Type} (edge : V → V → Prop) (k : Nat) (y : V → Nat) : Prop :=
  (∀ v, y v ≤ k) ∧ (∀ u v, edge u v → y u + y v ≤ k)

def score {V : Type} (vs : List V) (y : V → Nat) : Nat := (vs.map y).sum

def outer (k x : Nat) : Nat := if x = 0 then 0 else if x = k then 2 else 1

theorem peel_vertex (k x : Nat) (hk : 2 ≤ k) (hx : x ≤ k) :
    outer k x ≤ x ∧ outer k x ≤ 2 ∧ x - outer k x ≤ k - 2 := by
  unfold outer
  split <;> try omega
  split <;> omega

theorem peel_edge (k x y : Nat) (hk : 2 ≤ k) (hxy : x + y ≤ k) :
    outer k x + outer k y ≤ 2 ∧
      (x - outer k x) + (y - outer k y) ≤ k - 2 := by
  have hk0 : k ≠ 0 := by omega
  by_cases hx0 : x=0 <;> by_cases hxk : x=k <;>
    by_cases hy0 : y=0 <;> by_cases hyk : y=k <;>
    simp [outer,hx0,hxk,hy0,hyk,hk0] <;> omega

theorem peel {V : Type} {edge : V → V → Prop} {k : Nat} {y : V → Nat}
    (hk : 2 ≤ k) (hy : Feasible edge k y) :
    Feasible edge 2 (fun v => outer k (y v)) ∧
    Feasible edge (k-2) (fun v => y v - outer k (y v)) ∧
    (∀ v, outer k (y v) + (y v - outer k (y v)) = y v) := by
  constructor
  · exact ⟨fun v => (peel_vertex k (y v) hk (hy.1 v)).2.1,
      fun u v h => (peel_edge k (y u) (y v) hk (hy.2 u v h)).1⟩
  constructor
  · exact ⟨fun v => (peel_vertex k (y v) hk (hy.1 v)).2.2,
      fun u v h => (peel_edge k (y u) (y v) hk (hy.2 u v h)).2⟩
  · intro v
    have h := (peel_vertex k (y v) hk (hy.1 v)).1
    omega

theorem score_add {V : Type} (vs : List V) (x y : V → Nat) :
    score vs (fun v => x v + y v) = score vs x + score vs y := by
  induction vs with
  | nil => simp [score]
  | cons v vs ih =>
    simp only [score, List.map_cons, List.sum_cons] at *
    omega

theorem score_scale {V : Type} (vs : List V) (c : Nat) (x : V → Nat) :
    score vs (fun v => c * x v) = c * score vs x := by
  induction vs with
  | nil => simp [score]
  | cons v vs ih => simp only [score, List.map_cons, List.sum_cons, Nat.mul_add] at *; rw [ih]

theorem score_congr {V : Type} (vs : List V) (x y : V → Nat) (h : ∀ v, x v = y v) :
    score vs x = score vs y := by
  unfold score
  rw [show x = y from funext h]

theorem feasible_add {V : Type} {edge : V → V → Prop} {a b : Nat} {x y : V → Nat}
    (hx : Feasible edge a x) (hy : Feasible edge b y) :
    Feasible edge (a+b) (fun v => x v + y v) := by
  constructor
  · intro v; change x v + y v ≤ a+b; have := hx.1 v; have := hy.1 v; omega
  · intro u v h; change (x u+y u)+(x v+y v) ≤ a+b; have := hx.2 u v h; have := hy.2 u v h; omega

theorem feasible_scale {V : Type} {edge : V → V → Prop} {a : Nat} {x : V → Nat}
    (hx : Feasible edge a x) (c : Nat) : Feasible edge (c*a) (fun v => c*x v) := by
  constructor
  · intro v; exact Nat.mul_le_mul_left c (hx.1 v)
  · intro u v h; rw [← Nat.mul_add]; exact Nat.mul_le_mul_left c (hx.2 u v h)

theorem zero_score {V : Type} (vs : List V) (y : V → Nat) (h : ∀ v, y v ≤ 0) :
    score vs y = 0 := by
  induction vs with
  | nil => simp [score]
  | cons v vs ih =>
    have hz : y v = 0 := by have := h v; omega
    simp only [score, List.map_cons, List.sum_cons] at *
    omega

-- If A and B bound the one- and two-dilates, the exact parity-affine
-- expression bounds all dilates. The proof peels actual feasible layers.
theorem packing_upper {V : Type} (vs : List V) (edge : V → V → Prop) (A B : Nat)
    (h1 : ∀ y, Feasible edge 1 y → score vs y ≤ A)
    (h2 : ∀ y, Feasible edge 2 y → score vs y ≤ B)
    (k : Nat) : ∀ y, Feasible edge k y → score vs y ≤ (k/2)*B+(k%2)*A := by
  induction k using Nat.strongRecOn with
  | ind k ih =>
    intro y hy
    by_cases hz : k=0
    · subst k; simpa using zero_score vs y hy.1
    by_cases ho : k=1
    · subst k; simpa using h1 y hy
    have hk : 2 ≤ k := by omega
    obtain ⟨hp,hr,he⟩ := peel hk hy
    have hP := h2 _ hp
    have hR := ih (k-2) (by omega) _ hr
    have hS : score vs y = score vs (fun v => outer k (y v)) + score vs (fun v => y v - outer k (y v)) := by
      rw [← score_add]
      exact score_congr vs _ _ (fun v => (he v).symm)
    have hd : k/2=(k-2)/2+1 := by omega
    have hm : k%2=(k-2)%2 := by omega
    rw [hd,hm,Nat.add_mul, Nat.one_mul]
    omega

-- Witnesses for A and B combine into an actual optimum, not just a bound.
theorem exact_packing {V : Type} (vs : List V) (edge : V → V → Prop) (x1 x2 : V → Nat)
    (hx1 : Feasible edge 1 x1) (hx2 : Feasible edge 2 x2)
    (h1 : ∀ y, Feasible edge 1 y → score vs y ≤ score vs x1)
    (h2 : ∀ y, Feasible edge 2 y → score vs y ≤ score vs x2)
    (k : Nat) :
    (∃ y, Feasible edge k y ∧ score vs y = (k/2)*score vs x2+(k%2)*score vs x1) ∧
    (∀ y, Feasible edge k y → score vs y ≤ (k/2)*score vs x2+(k%2)*score vs x1) := by
  constructor
  · refine ⟨fun v => (k/2)*x2 v + (k%2)*x1 v, ?_, ?_⟩
    · have h := feasible_add (feasible_scale hx2 (k/2)) (feasible_scale hx1 (k%2))
      have hn : (k/2)*2+(k%2)*1=k := by omega
      simpa only [hn] using h
    · rw [score_add,score_scale,score_scale]
  · exact packing_upper vs edge _ _ h1 h2 k

-- If d is an endpoint penalty assignment covering each positive excess
-- edge (e.g. the parent-edge weights of a maximum weight forest), the
-- vertex weights after subtraction are genuinely feasible, and the total
-- removed amount is exactly the score of d.
theorem penalty_reduction {V : Type} (vs : List V) (edge : V → V → Prop)
    (k : Nat) (y d : V → Nat) (hy : ∀ v, y v ≤ k) (hd : ∀ v, d v ≤ y v)
    (hc : ∀ u v, edge u v → y u + y v ≤ k + d u + d v) :
    Feasible edge k (fun v => y v-d v) ∧
    score vs (fun v => y v-d v)+score vs d=score vs y := by
  constructor
  · constructor
    · intro v; change y v-d v ≤ k; have := hy v; omega
    · intro u v he; change (y u-d u)+(y v-d v) ≤ k; have := hd u; have := hd v; have := hc u v he; omega
  · rw [← score_add]
    exact score_congr vs _ _ (fun v => by have := hd v; omega)

-- Twice the normalized global growth term is maximized at level 1 or 2.
def degGrowth (A B k : Nat) := (k/2)*B+(k%2)*A

theorem global_two_level (A B k : Nat) (hk : 0 < k) :
    2*(degGrowth A B k+1) ≤ k*max (2*(A+1)) (B+1) := by
  let C := max (2*(A+1)) (B+1)
  have hA : 2*(A+1) ≤ C := Nat.le_max_left _ _
  have hB : B+1 ≤ C := Nat.le_max_right _ _
  let q := k/2
  let r := k%2
  have hkqr : k=2*q+r := by dsimp [q,r]; omega
  change 2*(q*B+r*A+1) ≤ k*C
  by_cases hr : r=0
  · have hq : 1 ≤ q := by omega
    have hh := Nat.mul_le_mul_left q hB
    rw [Nat.mul_add,Nat.mul_one] at hh
    have hbnd : q*B+1 ≤ q*C := by omega
    rw [hkqr,hr]
    simp only [Nat.zero_mul,Nat.add_zero,Nat.mul_assoc]
    exact Nat.mul_le_mul_left 2 hbnd
  · have hr' : r=1 := by dsimp [r] at *; omega
    have hB' : B ≤ C := by omega
    have hqC := Nat.mul_le_mul_left q hB'
    have hh := Nat.mul_le_mul_left 2 hqC
    rw [hkqr,hr']
    simp only [Nat.one_mul,Nat.add_mul,Nat.mul_assoc,Nat.mul_add]
    omega

theorem growth_level_one (A B : Nat) : degGrowth A B 1=A := by simp [degGrowth]
theorem growth_level_two (A B : Nat) : degGrowth A B 2=B := by simp [degGrowth]

#print axioms peel_vertex
#print axioms peel_edge
#print axioms peel
#print axioms packing_upper
#print axioms exact_packing
#print axioms penalty_reduction
#print axioms global_two_level
#print axioms growth_level_one
#print axioms growth_level_two

end CoronaPacking81
