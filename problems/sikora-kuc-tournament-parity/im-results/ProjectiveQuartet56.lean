import Std

namespace ProjectiveQuartet56

def bx (xs : List Bool) : Bool := xs.foldr Bool.xor false

theorem bx_pointwise {α : Type} (xs : List α) (f g : α → Bool) :
    bx (xs.map (fun x => f x ^^ g x)) = (bx (xs.map f) ^^ bx (xs.map g)) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons, bx, List.foldr_cons] at ih ⊢
    rw [ih]
    cases f x <;> cases g x <;> cases (xs.map f).foldr Bool.xor false <;>
      cases (xs.map g).foldr Bool.xor false <;> rfl

theorem bx_congr {α : Type} (xs : List α) (f g : α → Bool)
    (h : ∀ x ∈ xs, f x = g x) : bx (xs.map f) = bx (xs.map g) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons, bx, List.foldr_cons]
    rw [h x (by simp)]
    exact congrArg (Bool.xor (g x)) (ih (fun y hy => h y (by simp [hy])))

theorem bx_and_const {α : Type} (xs : List α) (f : α → Bool) (b : Bool) :
    bx (xs.map (fun x => b && f x)) = (b && bx (xs.map f)) := by
  cases b
  · induction xs with
    | nil => rfl
    | cons x xs ih =>
      simpa only [List.map_cons, Bool.false_and, bx, List.foldr_cons, Bool.false_xor] using ih
  · simp

-- The two halves of the self-dual graph-code word are (Ax+c, Ax+x+c).
-- Their coordinatewise inner product expands to the three bilinear terms
-- and two constant-shift terms used in the manuscript.
theorem graph_code_dot_at (u v x y c d : Bool) :
    (((u ^^ c) && (v ^^ d)) ^^ (((u ^^ x) ^^ c) && ((v ^^ y) ^^ d))) =
      (((((u && y) ^^ (v && x)) ^^ (x && y)) ^^ (c && y)) ^^ (d && x)) := by
  cases u <;> cases v <;> cases x <;> cases y <;> cases c <;> cases d <;> rfl

theorem graph_code_dot_list {α : Type} (ls : List α) (u v x y : α → Bool)
    (c d : Bool) :
    bx (ls.map (fun i => ((u i ^^ c) && (v i ^^ d)) ^^
      (((u i ^^ x i) ^^ c) && ((v i ^^ y i) ^^ d)))) =
      ((((bx (ls.map (fun i => u i && y i)) ^^ bx (ls.map (fun i => v i && x i))) ^^
      bx (ls.map (fun i => x i && y i))) ^^ (c && bx (ls.map y))) ^^
      (d && bx (ls.map x))) := by
  rw [bx_congr ls _ _ (fun i _ => graph_code_dot_at (u i) (v i) (x i) (y i) c d)]
  repeat rw [bx_pointwise]
  rw [bx_and_const, bx_and_const]

-- Symmetric bilinear cross terms in a skew tournament give the product of
-- the total parities plus the diagonal dot product. This checks the actual
-- unordered-pair combinatorial identity underlying graph-code isotropy.
def triangular {α : Type} (ls : List α) (x y : α → Bool) : Bool :=
  match ls with
  | [] => false
  | i::rest => bx (rest.map (fun j => (x i && y j) ^^ (x j && y i))) ^^ triangular rest x y

theorem triangular_identity {α : Type} (ls : List α) (x y : α → Bool) :
    triangular ls x y = ((bx (ls.map x) && bx (ls.map y)) ^^
      bx (ls.map (fun i => x i && y i))) := by
  induction ls with
  | nil => rfl
  | cons i rest ih =>
    simp only [triangular, ih, List.map_cons]
    rw [bx_pointwise, bx_and_const]
    rw [bx_congr rest (fun j => x j && y i) (fun j => y i && x j)
      (fun j _ => Bool.and_comm (x j) (y i))]
    rw [bx_and_const]
    simp only [bx, List.foldr_cons]
    cases x i <;> cases y i <;> cases (rest.map x).foldr Bool.xor false <;>
      cases (rest.map y).foldr Bool.xor false <;>
      cases (rest.map (fun j => x j && y j)).foldr Bool.xor false <;> rfl

-- Actual skew arc bits between two distinct vertices give the same cross
-- term independently of which direction the tournament edge takes.
theorem skew_arc_pair (a b x1 x2 y1 y2 : Bool) (h : a ^^ b = true) :
    ((((x1 && a) && y2) ^^ ((x2 && b) && y1)) ^^
     (((y1 && a) && x2) ^^ ((y2 && b) && x1))) =
       ((x1 && y2) ^^ (x2 && y1)) := by
  cases a <;> cases b <;> cases x1 <;> cases x2 <;> cases y1 <;> cases y2 <;>
    simp at h ⊢

-- A list of chosen even pairs with common projective profile b and signs c.
-- Each element (z,c) indicates its 00/11 occupancy bit z.
def total (ps : List (Bool × Bool)) := bx (ps.map Prod.fst)
def signedTotal (ps : List (Bool × Bool)) := bx (ps.map (fun p => p.1 && p.2))
def external (ps : List (Bool × Bool)) (b : Bool) :=
  bx (ps.map (fun p => p.1 && (b ^^ p.2)))

theorem external_two_syndromes (ps : List (Bool × Bool)) (b : Bool) :
    external ps b = ((b && total ps) ^^ signedTotal ps) := by
  unfold external total signedTotal
  rw [bx_congr ps _ (fun p => (b && p.1) ^^ (p.1 && p.2))]
  · rw [bx_pointwise, bx_and_const]
  · intro p _
    cases b <;> cases p.1 <;> cases p.2 <;> rfl

-- In a selected 11 pair its own edge contribution is not the common
-- external profile. Subtract the pair's contribution from both syndromes.
theorem selected_endpoint_parity (ps : List (Bool × Bool)) (b c own : Bool) :
    (own ^^ external ps b) =
      ((((own ^^ (b && total ((true,c)::ps))) ^^ signedTotal ((true,c)::ps)) ^^ b) ^^ c) := by
  rw [external_two_syndromes]
  unfold total signedTotal
  simp only [List.map_cons, bx, List.foldr_cons, Bool.true_and]
  cases own <;> cases b <;> cases c <;>
    cases (ps.map Prod.fst).foldr Bool.xor false <;>
    cases (ps.map (fun p => p.1 && p.2)).foldr Bool.xor false <;> rfl

-- The common-profile relation on every pair of disjoint code pairs is
-- equivalent to one shared bit plus an individual pair sign at a vertex.
theorem common_profile (g h c d : Bool) (he : g ^^ h = c ^^ d) :
    g ^^ c = h ^^ d := by
  cases g <;> cases h <;> cases c <;> cases d <;> simp at he ⊢

-- A weight-four word orthogonal to every union of two class pairs cannot
-- touch exactly one coordinate of any pair if the class has >=5 pairs.
-- Here ps are the pair-intersection parity bits; the count bound follows
-- from disjointness and weight four, and orthogonality makes them equal.
theorem all_true_count (ps : List Bool) (hall : ∀ c ∈ ps, c = true) :
    ps.count true = ps.length := by
  induction ps with
  | nil => rfl
  | cons x xs ih =>
    have hx := hall x (by simp)
    have htail : ∀ c ∈ xs, c = true := fun c hm => hall c (by simp [hm])
    simp [hx, ih htail]

theorem even_pair_intersections (ps : List Bool) (h : 5 ≤ ps.length)
    (hc : ps.count true ≤ 4) (he : ∀ b ∈ ps, ∀ c ∈ ps, b = c) :
    ∀ b ∈ ps, b = false := by
  intro b hb
  cases b with
  | false => rfl
  | true =>
    have hall : ∀ c ∈ ps, c = true := fun c hmem => he c hmem true hb
    have hcount := all_true_count ps hall
    omega

#print axioms graph_code_dot_at
#print axioms graph_code_dot_list
#print axioms triangular_identity
#print axioms skew_arc_pair
#print axioms external_two_syndromes
#print axioms selected_endpoint_parity
#print axioms common_profile
#print axioms even_pair_intersections
end ProjectiveQuartet56
