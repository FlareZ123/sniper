import Std
namespace FixedLabelFlow3

/-- Median pieces have at most half the marks and at most k crossing
    endpoints, hence every local moment is within the 2k induction cap. -/
theorem markCap (k m mi b : Nat) (hm : m ≤ 2*k) (hmi : 2*mi ≤ m)
    (hb : b ≤ k) : mi+b ≤ 2*k := by omega

/-- Each tree component with an anchor spends one edge per free vertex;
    each unanchored tree has exactly one free color variable left. -/
structure Component where
  free : Nat
  edges : Nat
  anchored : Bool

def residual (c : Component) : Nat := if c.anchored then 0 else 1

def valid (c : Component) : Prop := c.free = c.edges + residual c

theorem forestRank (cs : List Component) (h : ∀ c ∈ cs, valid c) :
  (cs.map Component.free).sum = (cs.map Component.edges).sum + (cs.map residual).sum := by
  induction cs with
  | nil => simp
  | cons c cs ih =>
    have hc : valid c := h c (by simp)
    have hr : ∀ x ∈ cs, valid x := fun x hx => h x (by simp [hx])
    have h' := ih hr
    simp only [List.map_cons, List.sum_cons]
    unfold valid at hc
    omega

/-- Counting unordered pairs using twice the count. The local equality
    scope consists of free-free pairs and free-to-anchor pairs only. -/
theorem localPairBudget (k n L b : Nat) (hk : 1 ≤ k) (hn : n ≤ k)
    (hL : L ≤ 2*k+1) (hb : 2*b ≤ n*(n-1)+2*n*L) : b ≤ 3*k*n := by
  have h : (n-1)+2*L ≤ 6*k := by omega
  have h' := Nat.mul_le_mul_left n h
  have he : n*((n-1)+2*L) = n*(n-1)+2*n*L := by
    rw [Nat.mul_add]
    congr 1
    ac_rfl
  have he' : n*(6*k) = 2*(3*k*n) := by ac_rfl
  rw [he, he'] at h'
  omega

/-- The factor 6kr bounds the total local pair scope when a forest has r
    edges and at most 2r unmarked endpoints. -/
theorem totalPairBudget (k r n b : Nat) (hn : n ≤ 2*r) (hb : b ≤ 3*k*n) :
    b ≤ 6*k*r := by
  have h := Nat.mul_le_mul_left (3*k) hn
  have he : 3*k*(2*r)=6*k*r := by ac_rfl
  omega

/-- Exactness on the specified local pairs makes the pattern determined
    by its generated equality closure. This is the tuple-to-closure
    injectivity step used before the binomial forest overcount. -/
theorem closureInjective {V : Type} (scope : V → V → Prop)
    (p p' E : V → V → Prop)
    (hp : ∀ x y, scope x y → (p x y ↔ E x y))
    (hp' : ∀ x y, scope x y → (p' x y ↔ E x y)) :
    ∀ x y, scope x y → (p x y ↔ p' x y) := by
  intro x y h
  exact (hp x y h).trans (hp' x y h).symm

/-- Clearing the factor Q^n in a forest moment leaves exactly the rank
    penalty Q^(r+t), not one factor per all potential boundary variables. -/
theorem rankPower (Q n r t : Nat) (h : r+t ≤ n) :
    Q^(n-r-t) * Q^(r+t) = Q^n := by
  rw [← Nat.pow_add]
  congr 1
  omega

/-- Pointwise group margin, including one singleton root if marked. -/
theorem groupMargin (ms : List Nat) (h : ∀ m ∈ ms, 1 ≤ m) :
    (ms.map fun m => m-1).sum + ms.length = ms.sum := by
  induction ms with
  | nil => simp
  | cons m ms ih =>
    have hm := h m (by simp)
    have hr : ∀ x ∈ ms, 1 ≤ x := fun x hx => h x (by simp [hx])
    have h' := ih hr
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    omega

theorem activeGroupBudget (a g : Nat) (hg : 2 ≤ g) (ha : a ≤ g) : a ≤ 2*(g-1) := by omega

/-- Pin-only terms can be expanded by a distinguished first pin.
    Integer algebra version of prod(1-p)-1 = -sum_p p prod_earlier(1-p). -/
def avoid (ps : List Int) : Int := (ps.map fun p => 1-p).prod

def pinSum (ps : List Int) : Int :=
  match ps with
  | [] => 0
  | p::rest => p + (1-p)*pinSum rest

theorem pinTelescoping (ps : List Int) : avoid ps = 1-pinSum ps := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    simp only [avoid, List.map_cons, List.prod_cons, pinSum] at ih ⊢
    rw [ih, Int.mul_sub]
    omega

/-- Constants in the linear closure, written over the common denominator D. -/
theorem constantBudget (a g : Nat) (hg : 2 ≤ g) (ha : a ≤ g) :
    2110*a+4 ≤ 4224*(g-1) := by omega

theorem closeMargin : 2*(4224:Nat) < 1000000 := by decide

#print axioms markCap
#print axioms forestRank
#print axioms localPairBudget
#print axioms totalPairBudget
#print axioms closureInjective
#print axioms rankPower
#print axioms groupMargin
#print axioms activeGroupBudget
#print axioms pinTelescoping
#print axioms constantBudget
#print axioms closeMargin
end FixedLabelFlow3
