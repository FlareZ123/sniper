import Std

namespace MedialRegularShadow5

-- Integer versions of the frequency estimates. Frequencies are scaled by two
-- so no divisibility or real-arithmetic premise is hidden.
theorem two_line_budget (R O A B F : Nat)
    (ha : O + A <= R) (hb : O + B <= R)
    (hf : 2 * F <= 2 * O + A + B) : F <= R := by omega

theorem eight_no_plane (R O W B F : Nat)
    (_hR : R <= 13) (hW : 8 <= W) (hB : B <= 4)
    (hOW : O + W + B <= R)
    (hf : 2 * F <= 2 * O + W + 4 * B) : F <= R := by omega

-- In the order-eight case every nontrivial lower subgroup has even index
-- weight. Under R<=13 the available per-line residual is at most four.
theorem even_residual (R O W L : Nat)
    (_hR : R <= 13) (hW : 8 <= W) (h : O + W + 2 * L <= R) : L <= 2 := by omega

theorem unique_plane (R O W P Q : Nat)
    (_hR : R <= 13) (hW : 8 <= W) (hp : 4 <= P) (hq : 4 <= Q)
    (h : O + W + P + Q <= R) : False := by omega

theorem plane_line_exclusion (R O W P L : Nat)
    (_hR : R <= 13) (hW : 8 <= W) (hp : 4 <= P) (hl : 2 <= L)
    (h : O + W + P + L <= R) : False := by omega

theorem plane_frequency (R O W P F : Nat)
    (_hR : R <= 13) (hW : W = 8) (hp : P = 4) (h : O + W + P <= R)
    (hf : F <= O + W / 2 + P / 2 + 4) : F <= R := by omega

theorem plane_outer_frequency (R O W P F : Nat)
    (_hR : R <= 13) (hW : W = 8) (hp : P = 4) (h : O + W + P <= R)
    (hf : F <= O + W / 2 + 8) : F <= R := by omega

theorem nine_line_unique (R O W L L' : Nat)
    (_hR : R <= 13) (hW : 9 <= W) (hl : 3 <= L) (hl' : 3 <= L')
    (h : O + W + L + L' <= R) : False := by omega

theorem nine_frequency (R O W L F : Nat)
    (hW : W = 9) (hl : L = 3) (h : O + W + L <= R)
    (hf : F <= O + 12) : F <= R := by omega

def unionClosed (xs : List Nat) : Bool :=
  xs.all fun x => xs.all fun y => xs.contains (x ||| y)

def bitCount (xs : List Nat) (b : Nat) : Nat :=
  (xs.filter fun x => x.testBit b).length

def groups4 : List (List Nat) := [[0], [0,1], [0,2], [0,3], [0,1,2,3]]

theorem four_subgroup_codes : groups4.all unionClosed = true := by decide

theorem four_active_half : (List.range 2).all (fun b => groups4.all fun h =>
    bitCount h b == 0 || 2 * bitCount h b == h.length) = true := by decide

def lines8 : List (List Nat) := (List.range 7).map fun i => [0,i+1]

theorem eight_subgroup_codes :
    ([[0], List.range 8, [0,1,2,3]] ++ lines8).all unionClosed = true := by decide

theorem eight_full_counts : (List.range 3).map (bitCount (List.range 8)) = [4,4,4] := by decide

theorem eight_plane_counts : (List.range 3).map (bitCount [0,1,2,3]) = [2,2,0] := by decide

theorem eight_outside_counts : (List.range 3).map (bitCount [4,5,6,7]) = [2,2,4] := by decide

-- The 3x3 grid uses two initial-segment chains. The four pairs partition
-- the eight nonzero grid points and are comparable in their own chain.
def grid9 : List Nat := [0,1,3,4,5,7,12,13,15]
def lines9 : List (List Nat) := [[0,1,7], [0,3,15], [0,4,5], [0,12,13]]

theorem nine_codes : (grid9 :: lines9).all unionClosed = true := by decide

theorem nine_partition : (grid9.drop 1).all (fun v =>
    (lines9.flatMap fun l => l.drop 1).count v == 1) = true ∧
    (lines9.flatMap fun l => l.drop 1).length = 8 := by decide

theorem nine_full_counts : (List.range 4).map (bitCount grid9) = [6,3,6,3] := by decide

theorem nine_line_counts : (List.range 4).map (fun b =>
    (lines9.map fun h => bitCount h b).foldl (· + ·) 0) = [6,3,6,3] := by decide

-- Abstract pointwise closure of the shadow. The finite cardinality and
-- subgroup-index telescopes are proved in the accompanying manuscript.
universe u v w z
variable {I : Type u} {L : Type v} {B : Type w} {C : L -> Type z} {T : L -> Type z}

def union {X : Type _} (a b : X -> Prop) : X -> Prop := fun x => a x ∨ b x

def encode (inside : L -> I -> Prop) (base : I -> B -> Prop)
    (code : (l : L) -> T l -> C l -> Prop) (i : I) (s : (l : L) -> T l) :
    Sum B (Sigma C) -> Prop
  | .inl b => base i b
  | .inr ⟨l,c⟩ => ¬ inside l i ∨ code l (s l) c

theorem shadow_union
    (meet : I -> I -> I) (inside : L -> I -> Prop)
    (base : I -> B -> Prop) (code : (l : L) -> T l -> C l -> Prop)
    (valid : (l : L) -> I -> T l -> Prop)
    (hinside : ∀ l i j, inside l (meet i j) ↔ inside l i ∧ inside l j)
    (hbase : ∀ i j b, base (meet i j) b ↔ base i b ∨ base j b)
    (hdefault : ∀ l i, ¬ inside l i -> ∃ s, valid l i s)
    (hjoin : ∀ l i j (x y : T l), inside l (meet i j) ->
      valid l i x -> valid l j y ->
      ∃ s, valid l (meet i j) s ∧ ∀ c, code l s c ↔ code l x c ∨ code l y c)
    (i j : I) (x y : (l : L) -> T l)
    (hx : ∀ l, valid l i (x l)) (hy : ∀ l, valid l j (y l)) :
    ∃ s : (l : L) -> T l, (∀ l, valid l (meet i j) (s l)) ∧
      encode inside base code (meet i j) s =
        union (encode inside base code i x) (encode inside base code j y) := by
  classical
  have hw : ∀ l, ∃ s : T l, valid l (meet i j) s ∧
      (inside l (meet i j) -> ∀ c, code l s c ↔ code l (x l) c ∨ code l (y l) c) := by
    intro l
    by_cases h : inside l (meet i j)
    · obtain ⟨s, hs, hc⟩ := hjoin l i j (x l) (y l) h (hx l) (hy l)
      exact ⟨s, hs, fun _ => hc⟩
    · obtain ⟨s, hs⟩ := hdefault l (meet i j) h
      exact ⟨s, hs, fun hh => False.elim (h hh)⟩
  let s : (l : L) -> T l := fun l => Classical.choose (hw l)
  have hs : ∀ l, valid l (meet i j) (s l) ∧
      (inside l (meet i j) -> ∀ c, code l (s l) c ↔ code l (x l) c ∨ code l (y l) c) :=
    fun l => Classical.choose_spec (hw l)
  refine ⟨s, fun l => (hs l).1, ?_⟩
  funext b
  apply propext
  cases b with
  | inl b => exact hbase i j b
  | inr lc =>
    obtain ⟨l,c⟩ := lc
    simp only [encode, union]
    by_cases h : inside l (meet i j)
    · have h' := (hinside l i j).mp h
      simp only [h, h'.1, h'.2, not_true_eq_false, false_or]
      exact (hs l).2 h c
    · have h' : ¬ inside l i ∨ ¬ inside l j := by
        by_cases hi : inside l i
        · right; intro hj; exact h ((hinside l i j).mpr ⟨hi,hj⟩)
        · exact Or.inl hi
      constructor
      · intro _
        cases h' with
        | inl hi => exact Or.inl (Or.inl hi)
        | inr hj => exact Or.inr (Or.inl hj)
      · intro _; exact Or.inl h

#print axioms two_line_budget
#print axioms eight_no_plane
#print axioms even_residual
#print axioms unique_plane
#print axioms plane_line_exclusion
#print axioms plane_frequency
#print axioms plane_outer_frequency
#print axioms nine_line_unique
#print axioms nine_frequency
#print axioms four_subgroup_codes
#print axioms four_active_half
#print axioms eight_subgroup_codes
#print axioms eight_full_counts
#print axioms eight_plane_counts
#print axioms eight_outside_counts
#print axioms nine_codes
#print axioms nine_partition
#print axioms nine_full_counts
#print axioms nine_line_counts
#print axioms shadow_union
end MedialRegularShadow5
