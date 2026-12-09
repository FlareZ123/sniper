import Std.Tactic

/-! Noncommutative local core for sharp five-port square-complex separation.
    No commutativity is assumed. The graph-of-spaces presentation theorem
    is proved in the accompanying manuscript, not asserted as a Lean axiom. -/
namespace DowkerFivePort70
set_option linter.unusedSectionVars false

structure MonoidCore (G : Type) where
  one : G
  mul : G → G → G
  assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)
  one_mul : ∀ a, mul one a = a
  mul_one : ∀ a, mul a one = a

section Walk
variable {V G : Type} [DecidableEq V]
variable (M : MonoidCore G) (p : V → V → G)

/-- The noncommutative product along a walk. -/
def product (x : V) : List V → G
  | [] => M.one
  | y :: ys => M.mul (p x y) (product y ys)

def last (x : V) : List V → V
  | [] => x
  | y :: ys => last y ys

def walk (E : V → V → Prop) (x : V) : List V → Prop
  | [] => True
  | y :: ys => (x = y ∨ E x y) ∧ walk E y ys

def strict (E : V → V → Prop) (x : V) : List V → Prop
  | [] => True
  | y :: ys => E x y ∧ strict E y ys

def compress (x : V) : List V → List V
  | [] => []
  | y :: ys => if x = y then compress x ys else y :: compress y ys

theorem compress_length (x : V) (ys : List V) : (compress x ys).length ≤ ys.length := by
  induction ys generalizing x with
  | nil => simp [compress]
  | cons y ys ih =>
    by_cases h : x = y
    · subst y
      simp only [compress, List.length_cons]
      exact Nat.le_succ_of_le (ih x)
    · simp [compress, h]
      exact ih y

theorem compress_last (x : V) (ys : List V) : last x (compress x ys) = last x ys := by
  induction ys generalizing x with
  | nil => rfl
  | cons y ys ih =>
    by_cases h : x = y
    · subst y
      simpa [compress, last] using ih x
    · simp [compress, h, last, ih]

theorem compress_product (idle : ∀ x, p x x = M.one) (x : V) (ys : List V) :
    product M p x (compress x ys) = product M p x ys := by
  induction ys generalizing x with
  | nil => rfl
  | cons y ys ih =>
    by_cases h : x = y
    · subst y
      simpa [compress, product, idle, M.one_mul] using ih x
    · simp [compress, h, product, ih]

theorem compress_strict (E : V → V → Prop) (x : V) (ys : List V)
    (h : walk E x ys) : strict E x (compress x ys) := by
  induction ys generalizing x with
  | nil => trivial
  | cons y ys ih =>
    change (x=y ∨ E x y) ∧ walk E y ys at h
    by_cases he : x=y
    · subst y
      simpa [compress] using ih x h.2
    · have e : E x y := h.1.resolve_left he
      simpa [compress, he, strict, e] using ih y h.2

/-- Parity of strict edges in any two-colored graph. -/
theorem walk_parity (E : V → V → Prop) (c : V → Bool)
    (bip : ∀ x y, E x y → c x ≠ c y) (x : V) (ys : List V)
    (hv : strict E x ys) : (c x = c (last x ys)) ↔ ys.length % 2 = 0 := by
  induction ys generalizing x with
  | nil => simp [last]
  | cons y ys ih =>
    change E x y ∧ strict E y ys at hv
    have hb := bip x y hv.1
    have hr := ih y hv.2
    change (c x = c (last y ys)) ↔ (ys.length + 1) % 2 = 0
    cases hx : c x <;> cases hy : c y <;> cases hz : c (last y ys) <;>
      simp_all <;> omega

/-- Exact product of any strict length-four closed walk, by four-cycle
    relation or cancellation of a two-edge backtrack. -/
theorem four_product (E : V → V → Prop) (c : V → Bool)
    (bip : ∀ x y, E x y → c x ≠ c y)
    (back : ∀ x y, E x y → M.mul (p x y) (p y x) = M.one)
    (sq : ∀ w x y z, E w x → E x y → E y z → E z w →
      w ≠ x → w ≠ y → w ≠ z → x ≠ y → x ≠ z → y ≠ z →
      M.mul (p w x) (M.mul (p x y) (M.mul (p y z) (p z w))) = M.one)
    (w x y z : V) (h1 : E w x) (h2 : E x y) (h3 : E y z) (h4 : E z w) :
    M.mul (p w x) (M.mul (p x y) (M.mul (p y z) (p z w))) = M.one := by
  have ne1 : w ≠ x := fun h => bip w x h1 (congrArg c h)
  have ne2 : x ≠ y := fun h => bip x y h2 (congrArg c h)
  have ne3 : y ≠ z := fun h => bip y z h3 (congrArg c h)
  have ne4 : z ≠ w := fun h => bip z w h4 (congrArg c h)
  by_cases a : w=y
  · subst y
    rw [back w z h3, M.mul_one, back w x h1]
  by_cases b : x=z
  · subst z
    rw [← M.assoc (p x y) (p y x) (p x w), back x y h2, M.one_mul, back w x h1]
  exact sq w x y z h1 h2 h3 h4 ne1 a (Ne.symm ne4) ne2 b ne3

/-- Any closed walk of at most five edges (with stationary padding) has
    trivial label in every group satisfying the four-cycle relators. -/
theorem five_product (E : V → V → Prop) (c : V → Bool)
    (bip : ∀ x y, E x y → c x ≠ c y)
    (idle : ∀ x, p x x = M.one)
    (back : ∀ x y, E x y → M.mul (p x y) (p y x) = M.one)
    (sq : ∀ w x y z, E w x → E x y → E y z → E z w →
      w ≠ x → w ≠ y → w ≠ z → x ≠ y → x ≠ z → y ≠ z →
      M.mul (p w x) (M.mul (p x y) (M.mul (p y z) (p z w))) = M.one)
    (x : V) (ys : List V) (hv : walk E x ys) (hc : last x ys = x)
    (hl : ys.length ≤ 5) : product M p x ys = M.one := by
  rw [← compress_product M p idle x ys]
  have hlen : (compress x ys).length ≤ 5 := Nat.le_trans (compress_length x ys) hl
  have hv' : strict E x (compress x ys) := compress_strict E x ys hv
  have hc' : last x (compress x ys) = x := by rw [compress_last, hc]
  have he := (walk_parity E c bip x (compress x ys) hv').mp (by rw [hc'])
  generalize hzs : compress x ys = zs at hlen hv' hc' he ⊢
  clear hzs
  have h024 : zs.length=0 ∨ zs.length=2 ∨ zs.length=4 := by omega
  rcases h024 with h0 | h2 | h4
  · have hnil := List.length_eq_zero_iff.mp h0
    subst zs
    rfl
  · cases zs with
    | nil => simp at h2
    | cons a t =>
      cases t with
      | nil => simp at h2
      | cons b t =>
        have ht : t = [] := List.length_eq_zero_iff.mp (by simpa using h2)
        subst t
        simp [last] at hc'
        subst b
        simp only [product, M.mul_one]
        exact back x a hv'.1
  · cases zs with
    | nil => simp at h4
    | cons a t =>
      cases t with
      | nil => simp at h4
      | cons b t =>
        cases t with
        | nil => simp at h4
        | cons d t =>
          cases t with
          | nil => simp at h4
          | cons e t =>
            have ht : t = [] := List.length_eq_zero_iff.mp (by simpa using h4)
            subst t
            simp [last] at hc'
            subst e
            simp only [product, M.mul_one]
            exact four_product M p E c bip back sq x a b d hv'.1 hv'.2.1 hv'.2.2.1 hv'.2.2.2.1

/-- Noncommutative telescope of the two dangling leaf arcs for arbitrary
    port sequences. This requires reversibility of the leaf labels only. -/
def portLabel (n : V → V) (x y : V) : G :=
  M.mul (p x (n x)) (M.mul (p (n x) (n y)) (p (n y) y))

theorem port_product (n : V → V) (leaf : ∀ x, M.mul (p (n x) x) (p x (n x)) = M.one)
    (other : ∀ x, M.mul (p x (n x)) (p (n x) x) = M.one)
    (x : V) (ys : List V) :
    product M (portLabel M p n) x ys =
      M.mul (p x (n x)) (M.mul (product M p (n x) (ys.map n)) (p (n (last x ys)) (last x ys))) := by
  induction ys generalizing x with
  | nil => simp [product, last, M.one_mul, other]
  | cons y ys ih =>
    simp only [product, portLabel, List.map_cons, last, ih]
    -- reassociate to the unique fully right-associated normal form.
    simp only [M.assoc, ← M.assoc (p (n y) y) (p y (n y)), leaf, M.one_mul]

/-- The dangling leaf labels cancel from every closed port loop whose
    compressed outside walk has length at most five. -/
theorem five_port_loop (E : V → V → Prop) (c : V → Bool)
    (bip : ∀ x y, E x y → c x ≠ c y)
    (idle : ∀ x, p x x = M.one)
    (back : ∀ x y, E x y → M.mul (p x y) (p y x) = M.one)
    (sq : ∀ w x y z, E w x → E x y → E y z → E z w →
      w ≠ x → w ≠ y → w ≠ z → x ≠ y → x ≠ z → y ≠ z →
      M.mul (p w x) (M.mul (p x y) (M.mul (p y z) (p z w))) = M.one)
    (n : V → V)
    (leaf : ∀ x, M.mul (p (n x) x) (p x (n x)) = M.one)
    (other : ∀ x, M.mul (p x (n x)) (p (n x) x) = M.one)
    (x : V) (ys : List V) (hv : walk E (n x) (ys.map n))
    (hc : last x ys = x) (hl : ys.length ≤ 5) :
    product M (portLabel M p n) x ys = M.one := by
  have last_map (x : V) (ys : List V) : last (n x) (ys.map n) = n (last x ys) := by
    induction ys generalizing x with
    | nil => rfl
    | cons y ys ih => simpa [last] using ih y
  have hclosed : last (n x) (ys.map n) = n x := by rw [last_map, hc]
  have hlen : (ys.map n).length ≤ 5 := by simpa using hl
  rw [port_product M p n leaf other, hc,
      five_product M p E c bip idle back sq (n x) (ys.map n) hv hclosed hlen,
      M.one_mul, other x]

end Walk

section Elimination
variable {G : Type}
variable (M : MonoidCore G) (inv : G → G)
variable (left : ∀ x, M.mul (inv x) x = M.one)
variable (right : ∀ x, M.mul x (inv x) = M.one)

include inv right

/-- A common terminal-root letter can be cancelled on the right. -/
theorem cancel_root (u v r : G) : M.mul u r = M.mul v r ↔ u=v := by
  constructor
  · intro h
    have hh := congrArg (fun z => M.mul z (inv r)) h
    simp only [M.assoc, right, M.mul_one] at hh
    exact hh
  · intro h
    rw [h]

/-- Residual same-tree relators do not involve its root stable letter. -/
theorem residual_pure (a u v r : G) :
    M.mul u r = M.mul a (M.mul v r) ↔ u = M.mul a v := by
  rw [← M.assoc a v r, cancel_root M inv right]

include left

/-- A forest relator solves exactly one stable letter, without imposing
    a relation on the group that supplies the edge label. -/
theorem forest_solve (a su sv : G) : su = M.mul a sv ↔ sv = M.mul (inv a) su := by
  constructor
  · intro h
    rw [h, ← M.assoc, left, M.one_mul]
  · intro h
    rw [h, ← M.assoc, right, M.one_mul]

omit left

/-- All elements squaring to the identity forces commutativity. -/
theorem exponent_two_comm (sq : ∀ x, M.mul x x = M.one) (x y : G) :
    M.mul x y = M.mul y x := by
  have h : M.mul (M.mul x y) (M.mul x y) = M.one := sq _
  have h' : M.mul (M.mul y x) (M.mul x y) = M.one := by
    rw [M.assoc y x (M.mul x y), ← M.assoc x x y, sq, M.one_mul, sq]
  exact (cancel_root M inv right _ _ _).mp (h.trans h'.symm)

end Elimination

/-! A literal six-port counterexample: hexagonal prism, inner chord 0--3.
    Inner vertices 0..5, outer vertices 6..11. -/
namespace Six

def edges : List (Fin 12 × Fin 12) :=
  [(0,1),(1,2),(2,3),(3,4),(4,5),(5,0),
   (6,7),(7,8),(8,9),(9,10),(10,11),(11,6),
   (0,6),(1,7),(2,8),(3,9),(4,10),(5,11),(0,3)]

def adj (x y : Fin 12) : Bool :=
  edges.any (fun (u,v) => (u==x && v==y)||(u==y && v==x))

def color (x : Fin 12) : Bool := ((x.val % 6) % 2 == 1) != (x.val ≥ 6)

def degree (x : Fin 12) : Nat := ((List.finRange 12).filter (adj x)).length

theorem bipartite : ∀ x y : Fin 12, adj x y = true → color x ≠ color y := by decide

theorem cap_four : ∀ x : Fin 12, degree x ≤ 4 := by decide

theorem exactly_six_ports : ∀ x : Fin 12, x.val < 6 →
    ((List.finRange 12).filter (fun y => y.val ≥ 6 && adj x y)).length = 1 := by decide

def quadList : List (Fin 12 × Fin 12 × Fin 12 × Fin 12) :=
  [(0,1,2,3),(0,3,4,5),
   (0,1,7,6),(1,2,8,7),(2,3,9,8),(3,4,10,9),(4,5,11,10),(5,0,6,11)]

def isSquare (s : Fin 12 × Fin 12 × Fin 12 × Fin 12) : Bool :=
  let (w,x,y,z) := s
  w != x && w != y && w != z && x != y && x != z && y != z &&
  adj w x && adj x y && adj y z && adj z w

theorem eight_squares : quadList.all isSquare = true := by decide

theorem outside_square_free : ∀ w x y z : Fin 12,
    w.val ≥ 6 → x.val ≥ 6 → y.val ≥ 6 → z.val ≥ 6 →
    isSquare (w,x,y,z) = false := by decide

def arc (x y a b : Fin 12) : Int :=
  (if x=a ∧ y=b then 1 else 0) - (if x=b ∧ y=a then 1 else 0)

def quad (s : Fin 12 × Fin 12 × Fin 12 × Fin 12) (a b : Fin 12) : Int :=
  let (w,x,y,z) := s
  arc w x a b + arc x y a b + arc y z a b + arc z w a b

def outer (a b : Fin 12) : Int :=
  arc 6 7 a b + arc 7 8 a b + arc 8 9 a b + arc 9 10 a b + arc 10 11 a b + arc 11 6 a b

/-- The outside hexagon is a nonzero chain, but is the signed sum of the
    two inner and six lateral square boundaries in the full graph. -/
theorem outer_nonzero : outer 6 7 = 1 := by decide

theorem outer_cycle : ∀ a : Fin 12,
    ((List.finRange 12).map (fun b => outer a b)).sum = 0 := by decide

theorem outer_killed : ∀ a b : Fin 12,
    outer a b = quad (0,1,2,3) a b + quad (0,3,4,5) a b -
      (((quadList.drop 2).map (fun s => quad s a b)).sum) := by decide

end Six

#print axioms compress_length
#print axioms compress_last
#print axioms compress_product
#print axioms compress_strict
#print axioms walk_parity
#print axioms four_product
#print axioms five_product
#print axioms port_product
#print axioms five_port_loop
#print axioms cancel_root
#print axioms residual_pure
#print axioms forest_solve
#print axioms exponent_two_comm
#print axioms Six.bipartite
#print axioms Six.cap_four
#print axioms Six.exactly_six_ports
#print axioms Six.eight_squares
#print axioms Six.outside_square_free
#print axioms Six.outer_nonzero
#print axioms Six.outer_cycle
#print axioms Six.outer_killed

end DowkerFivePort70
