import Std

namespace A4Square36

/-- Coefficients in F2 are represented by booleans. -/
def add : Bool → Bool → Bool := Bool.xor

def parity : List Bool → Bool
  | [] => false
  | x :: xs => add x (parity xs)

theorem add_assoc (a b c : Bool) : add (add a b) c = add a (add b c) := by
  cases a <;> cases b <;> cases c <;> decide

theorem add_comm (a b : Bool) : add a b = add b a := by
  cases a <;> cases b <;> decide

@[simp] theorem add_self (a : Bool) : add a a = false := by cases a <;> decide
@[simp] theorem add_zero (a : Bool) : add a false = a := by cases a <;> decide
@[simp] theorem zero_add (a : Bool) : add false a = a := by cases a <;> decide

theorem parity_append (xs ys : List Bool) :
    parity (xs ++ ys) = add (parity xs) (parity ys) := by
  induction xs with
  | nil => simp [parity]
  | cons x xs ih => simp [parity, ih, add_assoc]

theorem parity_pointwise {α : Type} (xs : List α) (f g : α → Bool) :
    parity (xs.map (fun x => add (f x) (g x))) =
      add (parity (xs.map f)) (parity (xs.map g)) := by
  induction xs with
  | nil => simp [parity]
  | cons x xs ih =>
    simp only [List.map_cons, parity, ih]
    generalize f x = a
    generalize g x = b
    generalize parity (List.map f xs) = c
    generalize parity (List.map g xs) = d
    cases a <;> cases b <;> cases c <;> cases d <;> decide

abbrev Chain := List (Nat × Nat)

def wedge (u v b : Nat) : Chain := [(u,b),(v,b)]
def square (u v a b : Nat) : Chain := wedge u v a ++ wedge u v b
def tri (u a b : Nat) : Chain := [(u,a),(u,b),(a,b)]

def eEq (e : Nat × Nat) (i j : Nat) : Bool :=
  ((e.1 == i) && (e.2 == j)) || ((e.1 == j) && (e.2 == i))

def coeff (c : Chain) (i j : Nat) : Bool := parity (c.map (fun e => eEq e i j))
def boundary (c : Chain) (x : Nat) : Bool :=
  parity (c.map (fun e => add (e.1 == x) (e.2 == x)))

theorem coeff_append (c d : Chain) (i j : Nat) :
    coeff (c ++ d) i j = add (coeff c i j) (coeff d i j) := by
  simp [coeff, List.map_append, parity_append]

theorem boundary_append (c d : Chain) (x : Nat) :
    boundary (c ++ d) x = add (boundary c x) (boundary d x) := by
  simp [boundary, List.map_append, parity_append]

theorem boundary_wedge (u v b x : Nat) :
    boundary (wedge u v b) x = add (u == x) (v == x) := by
  unfold boundary wedge
  simp only [List.map_cons, List.map_nil, parity, add_zero]
  generalize (u == x) = U
  generalize (v == x) = V
  generalize (b == x) = B
  cases U <;> cases V <;> cases B <;> decide

/-- Every square has zero simplicial boundary, for arbitrary vertex labels. -/
theorem square_cycle (u v a b x : Nat) : boundary (square u v a b) x = false := by
  simp [square, boundary_append, boundary_wedge]

/-- A square with an allowed diagonal between its middle vertices is the sum
    of the two literal triangles. No division or orientation assumption. -/
theorem square_two_triangles (u v a b i j : Nat) :
    coeff (square u v a b) i j = add (coeff (tri u a b) i j) (coeff (tri v a b) i j) := by
  unfold square wedge tri coeff
  simp only [List.cons_append, List.nil_append, List.map_cons, List.map_nil, parity, add_zero]
  generalize eEq (u,a) i j = A
  generalize eEq (v,a) i j = B
  generalize eEq (u,b) i j = C
  generalize eEq (v,b) i j = D
  generalize eEq (a,b) i j = E
  cases A <;> cases B <;> cases C <;> cases D <;> cases E <;> decide

/-- Telescoping between arbitrary common neighbors, modulo two. -/
theorem square_telescope (u v a b c i j : Nat) :
    add (coeff (square u v a b) i j) (coeff (square u v b c) i j) =
      coeff (square u v a c) i j := by
  simp only [square, coeff_append]
  generalize coeff (wedge u v a) i j = A
  generalize coeff (wedge u v b) i j = B
  generalize coeff (wedge u v c) i j = C
  cases A <;> cases B <;> cases C <;> decide

def wedges (u v : Nat) : List Nat → Chain
  | [] => []
  | b::bs => wedge u v b ++ wedges u v bs

def squares (u v a : Nat) : List Nat → Chain
  | [] => []
  | b::bs => square u v a b ++ squares u v a bs

/-- A square expansion of a chosen list of middle vertices has only one
    possible extra wedge: the anchor wedge when the list length is odd. -/
theorem square_expansion (u v a i j : Nat) (bs : List Nat) :
    coeff (squares u v a bs) i j =
      add (coeff (wedges u v bs) i j)
        (if bs.length % 2 = 1 then coeff (wedge u v a) i j else false) := by
  induction bs with
  | nil => simp [squares, wedges, coeff, parity]
  | cons b bs ih =>
    simp only [squares, wedges, coeff_append, square, ih, List.length_cons]
    generalize coeff (wedge u v a) i j = A
    generalize coeff (wedge u v b) i j = B
    generalize coeff (wedges u v bs) i j = C
    by_cases h : bs.length % 2 = 1
    · have h1 : (bs.length + 1) % 2 ≠ 1 := by omega
      simp [h, h1] <;>
        cases A <;> cases B <;> cases C <;> decide
    · have h1 : (bs.length + 1) % 2 = 1 := by omega
      simp [h, h1] <;>
      cases A <;> cases B <;> cases C <;> decide

/-- Every even subset admits an anchored-square lift with exactly the same
    edge coefficients. (For a subset, pass its nodup list.) -/
theorem even_wedge_lift (u v a i j : Nat) (bs : List Nat)
    (h : bs.length % 2 = 0) :
    coeff (squares u v a bs) i j = coeff (wedges u v bs) i j := by
  simp [square_expansion, h]

theorem squares_cycle (u v a x : Nat) (bs : List Nat) :
    boundary (squares u v a bs) x = false := by
  induction bs with
  | nil => rfl
  | cons b bs ih => simp [squares, boundary_append, square_cycle, ih]

/-- A rooted family of edge coefficients. The last two indices are endpoints. -/
def Family := Nat → Nat → Nat → Bool

def delta (b : Family) (u v w : Nat) : Bool :=
  add (b u v w) (add (b v u w) (b w u v))

def supported (adj : Nat → Nat → Bool) (b : Family) : Prop :=
  ∀ r i j, adj i j = false → b r i j = false

/-- At a one-edge nontriangle, the entire exterior coefficient is forced zero. -/
theorem one_edge_kernel (adj : Nat → Nat → Bool) (b : Family)
    (hs : supported adj b) (u v w : Nat)
    (huv : adj u v = false) (huw : adj u w = false)
    (h : delta b u v w = false) : b u v w = false := by
  simpa [delta, hs v u w huw, hs w u v huv] using h

/-- At an induced length-two path u-v-w the two exterior edge coordinates
    agree in the incidence kernel. -/
theorem path_kernel (adj : Nat → Nat → Bool) (b : Family)
    (hs : supported adj b) (u v w : Nat) (huw : adj u w = false)
    (h : delta b u v w = false) : b u v w = b w u v := by
  simp [delta, hs v u w huw] at h
  generalize b u v w = A at *
  generalize b w u v = B at *
  cases A <;> cases B <;> simp_all [add]

/-- The converse is local and exact: the root-exterior conditions imply a
    vanishing nontriangle incidence. -/
theorem path_kernel_converse (b : Family) (u v w : Nat)
    (h0 : b v u w = false) (heq : b u v w = b w u v) :
    delta b u v w = false := by simp [delta, h0, heq]

#print axioms square_cycle
#print axioms square_two_triangles
#print axioms square_telescope
#print axioms even_wedge_lift
#print axioms squares_cycle
#print axioms one_edge_kernel
#print axioms path_kernel
#print axioms path_kernel_converse
end A4Square36
