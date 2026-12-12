import Std

set_option warningAsError true

namespace WeightedFiber83

/-- A coordinate change with a left and right inverse preserves a complete,
    duplicate-free enumeration. The hypotheses are actual inverse identities. -/
theorem map_nodup_of_leftInverse {α β : Type} (f : α → β) (g : β → α)
    (inv : ∀ x, g (f x) = x) (xs : List α) (nd : xs.Nodup) :
    (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.nodup_cons, List.map_cons] at nd ⊢
    refine ⟨?_, ih nd.2⟩
    intro h
    obtain ⟨y, hy, heq⟩ := List.mem_map.mp h
    have hyx : y = x := by
      calc y = g (f y) := (inv y).symm
           _ = g (f x) := congrArg g heq
           _ = x := inv x
    exact nd.1 (hyx ▸ hy)

theorem perm_of_twoSidedInverse {α : Type} (xs : List α)
    (nd : xs.Nodup) (complete : ∀ x : α, x ∈ xs)
    (f g : α → α) (leftInv : ∀ x, g (f x) = x)
    (rightInv : ∀ x, f (g x) = x) :
    (xs.map f).Perm xs := by
  apply (List.perm_ext_iff_of_nodup (map_nodup_of_leftInverse f g leftInv xs nd) nd).2
  intro x
  constructor
  · intro _
    exact complete x
  · intro _
    exact List.mem_map.mpr ⟨g x, complete _, rightInv x⟩

/-- One-coordinate counting: evaluate an affine form by an invertible
    coordinate, with all remaining variables held fixed. -/
def rows {α β : Type} (xs : List β) (ys : List α) : List (β × α) :=
  xs.flatMap (fun x => ys.map (fun y => (x,y)))

theorem filter_row_count {α β : Type} (xs : List β) (ys : List α)
    (eval : β → α → α) (good : α → Bool)
    (hperm : ∀ x, (ys.map (eval x)).Perm ys) :
    ((rows xs ys).filter (fun z => good (eval z.1 z.2))).length =
      xs.length * (ys.filter good).length := by
  induction xs with
  | nil => simp [rows]
  | cons x xs ih =>
    have hp := ((hperm x).filter good).length_eq
    rw [List.filter_map, List.length_map] at hp
    simp only [rows, List.flatMap_cons, List.filter_append, List.length_append,
      List.filter_map, List.length_map, List.length_cons]
    change ((ys.filter (good ∘ eval x)).length +
      ((rows xs ys).filter (fun z => good (eval z.1 z.2))).length) = _
    rw [hp, ih, Nat.add_mul, Nat.one_mul, Nat.add_comm]

/-- Cartesian product of coordinate blocks, with no identification of
    coordinates. Each output list is one distinct block assignment when the
    input block lists contain no duplicates. -/
def productSpace {α : Type} : List (List α) → List (List α)
  | [] => [[]]
  | xs :: xss => xs.flatMap (fun x => (productSpace xss).map (List.cons x))

def fits {α : Type} : List (α → Bool) → List α → Bool
  | [], [] => true
  | p :: ps, x :: xs => p x && fits ps xs
  | _, _ => false

theorem flatMap_const_length {α β : Type} (xs : List α) (f : α → List β)
    (c : Nat) (hc : ∀ x, (f x).length = c) :
    (xs.flatMap f).length = xs.length * c := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [List.flatMap_cons, hc, ih, Nat.add_mul, Nat.add_comm]

theorem product_length {α : Type} (blocks : List (List α)) :
    (productSpace blocks).length = (blocks.map List.length).prod := by
  induction blocks with
  | nil => rfl
  | cons xs xss ih =>
    simp only [productSpace, List.map_cons, List.prod_cons]
    apply flatMap_const_length
    intro x
    simpa using ih

/-- Filter a product by independent predicates. This is the exact finite
    independence identity, not a probabilistic independence assumption. -/
theorem filter_product {α : Type} (blocks : List (List α))
    (ps : List (α → Bool)) (h : blocks.length = ps.length) :
    (productSpace blocks).filter (fits ps) =
      productSpace (List.zipWith (fun xs p => xs.filter p) blocks ps) := by
  induction blocks generalizing ps with
  | nil =>
    have : ps = [] := List.length_eq_zero_iff.mp (by simpa using h.symm)
    subst ps
    rfl
  | cons xs xss ih =>
    cases ps with
    | nil => simp at h
    | cons p ps =>
      have h' : xss.length = ps.length := by simpa using h
      have ih' := ih ps h'
      simp only [productSpace, List.zipWith_cons_cons]
      induction xs with
      | nil => rfl
      | cons x xs ix =>
        simp only [List.flatMap_cons, List.filter_append, List.filter_map]
        by_cases hx : p x = true
        · simp only [List.filter_cons, hx, ite_true, List.flatMap_cons]
          rw [← ix (by simpa using h')]
          congr 1
          simp only [Function.comp_def, fits, hx, Bool.true_and, ih']
        · have hf : p x = false := Bool.eq_false_iff.mpr hx
          simp only [List.filter_cons, hf, Bool.false_eq_true, ite_false]
          rw [← ix (by simpa using h')]
          simp [Function.comp_def, fits, hf]

theorem independent_count {α : Type} (blocks : List (List α))
    (ps : List (α → Bool)) (h : blocks.length = ps.length) :
    ((productSpace blocks).filter (fits ps)).length =
      ((List.zipWith (fun xs p => xs.filter p) blocks ps).map List.length).prod := by
  rw [filter_product blocks ps h, product_length]

/-- Product enumeration is complete for the recursively defined tuple
    membership relation. It contains no repeated tuples when each block
    contains no repeated choices. -/
def tupleIn {α : Type} : List (List α) → List α → Prop
  | [], [] => True
  | ys :: yss, x :: xs => x ∈ ys ∧ tupleIn yss xs
  | _, _ => False

theorem mem_product_iff {α : Type} (blocks : List (List α)) (xs : List α) :
    xs ∈ productSpace blocks ↔ tupleIn blocks xs := by
  induction blocks generalizing xs with
  | nil => cases xs <;> simp [productSpace, tupleIn]
  | cons ys yss ih =>
    cases xs with
    | nil => simp [productSpace, tupleIn, List.mem_flatMap, List.mem_map]
    | cons x xs =>
      simp only [productSpace, tupleIn, List.mem_flatMap, List.mem_map, List.cons.injEq]
      constructor
      · rintro ⟨y, hy, ys, hys, hyx, heq⟩
        exact ⟨hyx ▸ hy, (ih xs).1 (heq ▸ hys)⟩
      · rintro ⟨hx, hxs⟩
        exact ⟨x, hx, xs, (ih xs).2 hxs, rfl, rfl⟩

theorem nodup_product {α : Type} (blocks : List (List α))
    (h : ∀ xs ∈ blocks, (xs : List α).Nodup) :
    (productSpace blocks).Nodup := by
  induction blocks with
  | nil => simp [productSpace]
  | cons ys yss ih =>
    have hy : ys.Nodup := h ys (by simp)
    have hyss : (productSpace yss).Nodup := ih (fun xs hx => h xs (by simp [hx]))
    simp only [productSpace]
    clear h ih
    induction ys with
    | nil => simp
    | cons y ys iy =>
      simp only [List.nodup_cons] at hy
      rw [List.flatMap_cons, List.nodup_append]
      refine ⟨map_nodup_of_leftInverse (List.cons y) List.tail (by intro x; rfl) _ hyss,
        iy hy.2, ?_⟩
      intro a ha b hb hab
      obtain ⟨as, _, rfl⟩ := List.mem_map.mp ha
      obtain ⟨z, hz, hb⟩ := List.mem_flatMap.mp hb
      obtain ⟨bs, _, rfl⟩ := List.mem_map.mp hb
      exact hy.1 ((List.cons.inj hab).1 ▸ hz)

/-- Concrete characteristic-two coordinate model: additive subtraction
    is XOR on an m-bit coordinate block. -/
def bitChoices (m : Nat) : List (BitVec m) :=
  (List.finRange (2^m)).map BitVec.ofFin

theorem bitChoices_nodup (m : Nat) : (bitChoices m).Nodup := by
  apply map_nodup_of_leftInverse BitVec.ofFin BitVec.toFin
  · intro x; rfl
  · exact List.nodup_finRange _

theorem bitChoices_complete (m : Nat) (x : BitVec m) : x ∈ bitChoices m :=
  List.mem_map.mpr ⟨x.toFin, List.mem_finRange _, BitVec.ofFin_toFin x⟩

theorem bitChoices_length (m : Nat) : (bitChoices m).length = 2^m := by
  simp [bitChoices]

theorem xor_inverse (m : Nat) (x y : BitVec m) : x ^^^ (x ^^^ y) = y := by
  rw [← BitVec.xor_assoc, BitVec.xor_self, BitVec.zero_xor]

/-- Exactly B times the number of allowed differences, for B=2^m,
    counting ordered pairs in the graph-edge fiber constraint. -/
theorem xor_pair_count (m : Nat) (good : BitVec m → Bool) :
    ((rows (bitChoices m) (bitChoices m)).filter
      (fun z => good (z.1 ^^^ z.2))).length =
        2^m * ((bitChoices m).filter good).length := by
  rw [← bitChoices_length m]
  apply filter_row_count
  intro x
  exact perm_of_twoSidedInverse (bitChoices m) (bitChoices_nodup m)
    (bitChoices_complete m) (fun y => x ^^^ y) (fun y => x ^^^ y)
    (xor_inverse m x) (xor_inverse m x)

/-- The factor (j+1)/j is strictly stronger than ordinary LC whenever
    the two neighbors are positive. Exact natural-number form, applicable
    after clearing all rational denominators. -/
theorem factorial_strict (j a b c : Nat) (_hj : 0 < j) (ha : 0 < a) (hc : 0 < c)
    (h : (j + 1) * (a*c) ≤ j * (b*b)) : a*c < b*b := by
  have hac := Nat.mul_pos ha hc
  have hlt : j*(a*c) < (j+1)*(a*c) :=
    Nat.mul_lt_mul_of_pos_right (Nat.lt_succ_self j) hac
  exact Nat.lt_of_mul_lt_mul_left (Nat.lt_of_lt_of_le hlt h)

/-- The original one-color endpoint has a literal zero constant term
    already on two vertices joined by an edge. This checks the algebraic
    endpoint polynomial q(q-1), over the integers, without truncated subtraction. -/
theorem edge_endpoint (q : Int) : q*(q-1) = q*q-q := by grind

#print axioms map_nodup_of_leftInverse
#print axioms perm_of_twoSidedInverse
#print axioms filter_row_count
#print axioms product_length
#print axioms filter_product
#print axioms independent_count
#print axioms mem_product_iff
#print axioms nodup_product
#print axioms bitChoices_nodup
#print axioms bitChoices_complete
#print axioms xor_pair_count
#print axioms factorial_strict
#print axioms edge_endpoint

end WeightedFiber83
