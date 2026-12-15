import Std

namespace OrderedModule27

/-- Root-child labels different from `a`: the exact cross-child nonneighbor count
    when the list is the relevant (closed) complement neighborhood. -/
def cross (a : Nat) : List Nat → Nat
  | [] => 0
  | b :: bs => (if b = a then 0 else 1) + cross a bs

@[simp] theorem cross_append (a : Nat) (xs ys : List Nat) :
    cross a (xs ++ ys) = cross a xs + cross a ys := by
  induction xs with
  | nil => simp [cross]
  | cons x xs ih => simp [cross, ih, Nat.add_assoc]

/-- A position cannot agree with two different child labels. -/
theorem cross_two (a b : Nat) (h : a ≠ b) (xs : List Nat) :
    xs.length ≤ cross a xs + cross b xs := by
  induction xs with
  | nil => simp [cross]
  | cons x xs ih =>
    simp only [List.length_cons, cross]
    by_cases ha : x = a
    · subst x
      simp [h]; omega
    · by_cases hb : x = b
      · subst x
        simp [Ne.symm h]; omega
      · simp [ha, hb]; omega

/-- If every label is a, a vertex in a different child misses the entire list. -/
theorem cross_uniform (a b : Nat) (h : b ≠ a) (xs : List Nat)
    (hu : ∀ x ∈ xs, x = a) : cross b xs = xs.length := by
  induction xs with
  | nil => simp [cross]
  | cons x xs ih =>
    have hx : x = a := hu x (by simp)
    have ht : ∀ z ∈ xs, z = a := fun z hz => hu z (by simp [hz])
    have hxb : x ≠ b := by intro e; exact h (e.symm.trans hx)
    simp [cross, hxb, ih ht]; omega

/-- An entire size-k complement block of one label forces the adjacent
    complement block into that same child if every cross count is < k. -/
theorem propagate (k a : Nat) (xs ys : List Nat)
    (hlen : xs.length = k) (hu : ∀ x ∈ xs, x = a)
    (hcross : ∀ y ∈ ys, cross y xs < k) : ∀ y ∈ ys, y = a := by
  intro y hy
  by_cases hn : y = a
  · exact hn
  · have he := cross_uniform a y hn xs hu
    have hc := hcross y hy
    omega

/-- Universal root obstruction, with any number of root children.
    X,Y,Z,W are the four equal blocks in complement-path order C,A,D,B.
    A cross count below k at every physical vertex forces all blocks into
    ONE root child. Thus a genuine root join of a P4 blow-up has defect ≥ k.
    The four hypotheses use only necessary subsets of its nonneighbors. -/
theorem p4_root_obstruction (k : Nat) (hk : 0 < k)
    (X Y Z W : List Nat)
    (hX : X.length = k) (hY : Y.length = k)
    (hZ : Z.length = k) (_hW : W.length = k)
    (cX : ∀ x ∈ X, cross x (X ++ Y) < k)
    (cY : ∀ y ∈ Y, cross y X < k)
    (cZ : ∀ z ∈ Z, cross z Y < k)
    (cW : ∀ w ∈ W, cross w Z < k) :
    ∃ a : Nat, ∀ v ∈ X ++ Y ++ Z ++ W, v = a := by
  have hn : X ≠ [] := by intro he; simp [he] at hX; omega
  cases X with
  | nil => contradiction
  | cons a xs =>
    have ha : a ∈ a :: xs := by simp
    have ua : ∀ x ∈ a :: xs, x = a := by
      intro x hx
      by_cases hne : x = a
      · exact hne
      · have htwo := cross_two x a hne ((a :: xs) ++ Y)
        have hc1 := cX x hx
        have hc2 := cX a ha
        simp only [List.length_append] at htwo
        omega
    have uy := propagate k a (a :: xs) Y hX ua cY
    have uz := propagate k a Y Z hY uy cZ
    have uw := propagate k a Z W hZ uz cW
    refine ⟨a, ?_⟩
    intro v hv
    simp only [List.mem_append] at hv
    rcases hv with ((hx | hy) | hz) | hw
    · exact ua v hx
    · exact uy v hy
    · exact uz v hz
    · exact uw v hw

/-- At the normalized level consecutive block numbers and one-block reach
    give exactly the blow-up path's complete consecutive-block edges. -/
theorem path_block_edge (a b : Nat) (hab : a ≤ b) :
    (b ≤ a + 1 ∧ a < b) ↔ b = a + 1 := by omega

/-- Reversed matching bridge, with lexicographic infinitesimal endpoints.
    The second coordinate of an anchor is zero; that of a reach is positive.
    A strict start-before-anchor comparison is exactly inclusive reach. -/
theorem reach_matching_bridge (r j : Int) (eps : Nat) (he : 0 < eps) :
    ((-r < -j) ∨ (-r = -j ∧ 0 < eps)) ↔ j ≤ r := by omega

/-- The actual reversed matching conflict, including the strict weight test. -/
theorem matching_conflict_iff (r j h_i h_j : Int) (eps : Nat) (he : 0 < eps) :
    (((-r < -j) ∨ (-r = -j ∧ 0 < eps)) ∧ h_j > h_i) ↔
      (j ≤ r ∧ h_i < h_j) := by
  rw [reach_matching_bridge r j eps he]

/-- The cross-left/right matching edges are exactly the diagonal, for every m.
    The common anchor and height offsets cancel. -/
theorem nested_pair_edge (m i j : Int) (_hi : 0 ≤ i ∧ i < m)
    (_hj : 0 ≤ j ∧ j < m) :
    (2*m-1-j ≤ 2*m-1-i ∧ -2*i < -2*j+1) ↔ i = j := by omega

/-- Matching fooling-set cross words: every cross edge is proper exactly
    when the two binary strings agree at every coordinate. -/
theorem binary_cross_iff (m : Nat) (x y : Fin m → Bool) :
    (∀ i, x i ≠ !(y i)) ↔ x = y := by
  constructor
  · intro h
    funext i
    have hi := h i
    cases hx : x i <;> cases hy : y i <;> simp [hx, hy] at hi ⊢
  · intro h i
    subst y
    cases x i <;> simp

def edge4 (a b : Fin 4) : Bool := decide (a.val + 1 = b.val ∨ b.val + 1 = a.val)
/-- The bipartition root of the P4 blow-up has exactly one missing block pair. -/
theorem p4_upper_cut : ∀ a b : Fin 4,
    (a.val % 2 ≠ b.val % 2 ∧ edge4 a b = false) ↔
    ((a = 0 ∧ b = 3) ∨ (a = 3 ∧ b = 0)) := by decide

/-- Three-color palette with a literal bit for each physical color. -/
structure Palette where
  b0 : Bool
  b1 : Bool
  b2 : Bool
  deriving DecidableEq, Repr

def palettes : List Palette :=
  [⟨false,false,false⟩,⟨true,false,false⟩,⟨false,true,false⟩,
   ⟨true,true,false⟩,⟨false,false,true⟩,⟨true,false,true⟩,
   ⟨false,true,true⟩,⟨true,true,true⟩]

def subset (a b : Palette) : Bool :=
  (!a.b0 || b.b0) && (!a.b1 || b.b1) && (!a.b2 || b.b2)

def disjoint (a b : Palette) : Bool :=
  !(a.b0 && b.b0) && !(a.b1 && b.b1) && !(a.b2 && b.b2)

def used (xs : List (Fin 3)) : Palette :=
  ⟨xs.contains 0, xs.contains 1, xs.contains 2⟩

def has (a : Palette) (c : Fin 3) : Bool :=
  if c = 0 then a.b0 else if c = 1 then a.b1 else a.b2

/-- The mask is the actual set of colors in a word, not a chosen superset. -/
theorem used_has (xs : List (Fin 3)) (c : Fin 3) :
    has (used xs) c = true ↔ c ∈ xs := by
  have hc : c = 0 ∨ c = 1 ∨ c = 2 := by omega
  rcases hc with h | h | h <;> subst c <;> simp [has, used]

def union (a b : Palette) : Palette := ⟨a.b0 || b.b0, a.b1 || b.b1, a.b2 || b.b2⟩

/-- Concatenation preserves exactly the union of actual used palettes. -/
theorem used_append (xs ys : List (Fin 3)) :
    used (xs ++ ys) = union (used xs) (used ys) := by
  simp [used, union]

/-- Cumulative restrictions are literal physical color restrictions. -/
theorem used_subset_iff (xs : List (Fin 3)) (t : Palette) :
    subset (used xs) t = true ↔ ∀ c ∈ xs, has t c = true := by
  constructor
  · intro h c hc
    have h' : (0 ∉ xs ∨ t.b0 = true) ∧ (1 ∉ xs ∨ t.b1 = true) ∧ (2 ∉ xs ∨ t.b2 = true) := by
      simpa [subset, used, and_assoc] using h
    have ht : c = 0 ∨ c = 1 ∨ c = 2 := by omega
    rcases ht with ht | ht | ht
    · subst c; simpa [has] using h'.1.elim (fun hn => False.elim (hn hc)) id
    · subst c; simpa [has] using h'.2.1.elim (fun hn => False.elim (hn hc)) id
    · subst c; simpa [has] using h'.2.2.elim (fun hn => False.elim (hn hc)) id
  · intro h
    have aux (c : Fin 3) : c ∉ xs ∨ has t c = true := by
      by_cases hc : c ∈ xs
      · exact Or.inr (h c hc)
      · exact Or.inl hc
    simpa [subset, used, and_assoc, has] using And.intro (aux 0) (And.intro (aux 1) (aux 2))

/-- Complete bipartite cross constraints are exactly disjoint used masks. -/
theorem complete_cross_iff (xs ys : List (Fin 3)) :
    disjoint (used xs) (used ys) = true ↔
      ∀ x ∈ xs, ∀ y ∈ ys, x ≠ y := by
  constructor
  · intro h x hx y hy he
    subst y
    have hc : x = 0 ∨ x = 1 ∨ x = 2 := by omega
    rcases hc with h0 | h1 | h2
    · subst x
      simp [disjoint, used, hx, hy] at h
    · subst x
      simp [disjoint, used, hx, hy] at h
    · subst x
      simp [disjoint, used, hx, hy] at h
  · intro h
    have aux (c : Fin 3) : c ∉ xs ∨ c ∉ ys := by
      by_cases hx : c ∈ xs
      · exact Or.inr (fun hy => h c hx c hy rfl)
      · exact Or.inl hx
    simpa [disjoint, used] using And.intro (And.intro (aux 0) (aux 1)) (aux 2)

def indicator (a t : Palette) : Int := if subset a t then 1 else 0

def exactIndicator (a s : Palette) : Int := if a = s then 1 else 0

def missing (s t : Palette) : Nat :=
  (if s.b0 && !t.b0 then 1 else 0) +
  (if s.b1 && !t.b1 then 1 else 0) +
  (if s.b2 && !t.b2 then 1 else 0)

def coeff (s t : Palette) : Int :=
  if subset t s then if missing s t % 2 = 0 then 1 else -1 else 0

def sumOver : List Palette → (Palette → Int) → Int
  | [], _ => 0
  | p :: ps, f => f p + sumOver ps f

/-- Exact three-color Boolean-lattice Möbius inversion on one word. -/
theorem mobius_indicator (a s : Palette) :
    sumOver palettes (fun t => coeff s t * indicator a t) = exactIndicator a s := by
  rcases a with ⟨a0,a1,a2⟩; rcases s with ⟨s0,s1,s2⟩
  cases a0 <;> cases a1 <;> cases a2 <;> cases s0 <;> cases s1 <;> cases s2 <;> decide

theorem sumOver_add (ps : List Palette) (f g : Palette → Int) :
    sumOver ps (fun t => f t + g t) = sumOver ps f + sumOver ps g := by
  induction ps with
  | nil => simp [sumOver]
  | cons p ps ih => simp only [sumOver, ih]; omega

theorem sumOver_mul_right (ps : List Palette) (f : Palette → Int) (w : Int) :
    sumOver ps (fun t => f t * w) = sumOver ps f * w := by
  induction ps with
  | nil => simp [sumOver]
  | cons p ps ih => simp [sumOver, ih, Int.add_mul]

@[simp] theorem sumOver_zero (ps : List Palette) :
    sumOver ps (fun _ => 0) = 0 := by
  induction ps with
  | nil => rfl
  | cons p ps ih => simp [sumOver, ih]

def cumulative : List (Palette × Int) → Palette → Int
  | [], _ => 0
  | (a,w) :: es, t => indicator a t * w + cumulative es t

def exactWeight : List (Palette × Int) → Palette → Int
  | [], _ => 0
  | (a,w) :: es, s => exactIndicator a s * w + exactWeight es s

/-- Exact mask table recovery for arbitrary integer word weights. Apply
    entrywise to ordered matrix products, so no commuting is assumed. -/
theorem mobius_weighted (es : List (Palette × Int)) (s : Palette) :
    sumOver palettes (fun t => coeff s t * cumulative es t) = exactWeight es s := by
  induction es with
  | nil => simp [cumulative, exactWeight]
  | cons p es ih =>
    rcases p with ⟨a,w⟩
    simp only [cumulative, exactWeight, Int.mul_add, ← Int.mul_assoc]
    rw [sumOver_add, sumOver_mul_right, mobius_indicator, ih]

end OrderedModule27

#print axioms OrderedModule27.p4_root_obstruction
#print axioms OrderedModule27.path_block_edge
#print axioms OrderedModule27.reach_matching_bridge
#print axioms OrderedModule27.used_has
#print axioms OrderedModule27.complete_cross_iff
#print axioms OrderedModule27.mobius_indicator
#print axioms OrderedModule27.mobius_weighted

#print axioms OrderedModule27.matching_conflict_iff
#print axioms OrderedModule27.nested_pair_edge
#print axioms OrderedModule27.binary_cross_iff
#print axioms OrderedModule27.p4_upper_cut
#print axioms OrderedModule27.used_append
#print axioms OrderedModule27.used_subset_iff
