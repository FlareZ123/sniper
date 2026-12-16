import Std

/-! Exact finite combinatorics for the fixed-width frequent-gap theorem.
All real analytic passages (hulls, measures, asymptotics) are in the manuscript.
The tree below is the active-prefix tree after suppressing unary nodes;
its branch depths are the actual bit indices, not its compressed depths. -/

namespace FixedWindowGap40

inductive SplitTree where
  | leaf : SplitTree
  | split (depth : Nat) (left right : SplitTree) : SplitTree
  deriving Repr

def SplitTree.leaves : SplitTree → Nat
  | .leaf => 1
  | .split _ l r => l.leaves + r.leaves

/-- All split depths are at most `top`. At the root `low ≤ a*j`;
on a branch from depth `j` the next split satisfies `b*j ≤ a*j'`.
Choose `low = a*n` for an active n-prefix. -/
def SplitTree.Spaced (a b low top : Nat) : SplitTree → Prop
  | .leaf => True
  | .split j l r =>
      low ≤ a*j ∧ j ≤ top ∧ l.Spaced a b (b*j) top ∧ r.Spaced a b (b*j) top

/-- Cancels a positive factor when passing from a budget of B+1 to B. -/
theorem budget_step (a b low top j B : Nat)
    (_ha : 0 < a) (hj : low ≤ a*j)
    (hc : a^(B+1)*(a*top) < b^(B+1)*low) :
    a^B*(a*top) < b^B*(b*j) := by
  have h1 : a^(B+1)*(a*top) < b^(B+1)*(a*j) :=
    Nat.lt_of_lt_of_le hc (Nat.mul_le_mul_left _ hj)
  have h2 : a*(a^B*(a*top)) < a*(b^B*(b*j)) := by
    calc
      a*(a^B*(a*top)) = a^(B+1)*(a*top) := by
        rw [Nat.pow_succ]
        ac_rfl
      _ < b^(B+1)*(a*j) := h1
      _ = a*(b^B*(b*j)) := by
        rw [Nat.pow_succ]
        ac_rfl
  exact Nat.lt_of_mul_lt_mul_left h2

/-- A compressed active tree with geometric split spacing has at most
2^B leaves if its top index is strictly below the B-th possible
successor of the root lower bound. No logarithms or real arithmetic
are needed for this exact form. -/
theorem local_leaf_bound (a b : Nat) (ha : 0 < a)
    (B : Nat) (low top : Nat) (tree : SplitTree)
    (hs : tree.Spaced a b low top)
    (hc : a^B*(a*top) < b^B*low) :
    tree.leaves ≤ 2^B := by
  induction B generalizing low tree with
  | zero =>
    cases tree with
    | leaf => simp [SplitTree.leaves]
    | split j l r =>
      simp only [SplitTree.Spaced] at hs
      simp only [Nat.pow_zero, Nat.one_mul] at hc
      have hh := Nat.mul_le_mul_left a hs.2.1
      omega
  | succ B ih =>
    cases tree with
    | leaf => simp [SplitTree.leaves, Nat.one_le_pow]
    | split j l r =>
      simp only [SplitTree.Spaced] at hs
      have hh := budget_step a b low top j B ha hs.1 hc
      have hl := ih (b*j) l hs.2.2.1 hh
      have hr := ih (b*j) r hs.2.2.2 hh
      simp only [SplitTree.leaves, Nat.pow_succ]
      omega

/-- Specialization to a fixed n-prefix and any later top index t. -/
theorem prefix_leaf_bound (a b n t B : Nat) (ha : 0 < a)
    (tree : SplitTree) (hs : tree.Spaced a b (a*n) t)
    (hc : a^B*t < b^B*n) :
    tree.leaves ≤ 2^B := by
  apply local_leaf_bound a b ha B (a*n) t tree hs
  calc
    a^B*(a*t) = a*(a^B*t) := by ac_rfl
    _ < a*(b^B*n) := Nat.mul_lt_mul_of_pos_left hc ha
    _ = b^B*(a*n) := by ac_rfl

/-- The analogous spacing predicate for a list of bad dyadic depths. -/
def SpacedDepths (a b low top : Nat) : List Nat → Prop
  | [] => True
  | j::rest => low ≤ a*j ∧ j ≤ top ∧ SpacedDepths a b (b*j) top rest

theorem spaced_depth_count (a b : Nat) (ha : 0 < a)
    (B : Nat) (low top : Nat) (js : List Nat)
    (hs : SpacedDepths a b low top js)
    (hc : a^B*(a*top) < b^B*low) :
    js.length ≤ B := by
  induction B generalizing low js with
  | zero =>
    cases js with
    | nil => simp
    | cons j rest =>
      simp only [SpacedDepths] at hs
      simp only [Nat.pow_zero, Nat.one_mul] at hc
      have hh := Nat.mul_le_mul_left a hs.2.1
      omega
  | succ B ih =>
    cases js with
    | nil => simp
    | cons j rest =>
      simp only [SpacedDepths] at hs
      have hh := budget_step a b low top j B ha hs.1 hc
      have hb := ih (b*j) rest hs.2.2 hh
      simp only [List.length_cons]
      omega

/-- A geometrically spaced list inside [N,3N] has a uniform cardinality
bound whenever (b/a)^B > 3. This is the precise dyadic-shell fact
used in the fixed-width avoidance proof. -/
theorem shell_depth_count (a b N B : Nat) (ha : 0 < a) (hN : 0 < N)
    (js : List Nat) (hs : SpacedDepths a b (a*N) (3*N) js)
    (hc : 3*a^B < b^B) :
    js.length ≤ B := by
  apply spaced_depth_count a b ha B (a*N) (3*N) js hs
  calc
    a^B*(a*(3*N)) = (a*N)*(3*a^B) := by ac_rfl
    _ < (a*N)*b^B := Nat.mul_lt_mul_of_pos_left hc (Nat.mul_pos ha hN)
    _ = b^B*(a*N) := by ac_rfl

/-- Window of possible anchors m with q in [m,m+T]. If q<T, the
saturated zeroes are harmless: the list has at most T+1 entries. -/
def anchors (q T : Nat) : List Nat :=
  (List.range (T+1)).map (fun i => q-i)

theorem mem_anchors (m q T : Nat) (hm : m ≤ q) (hq : q ≤ m+T) :
    m ∈ anchors q T := by
  unfold anchors
  apply List.mem_map.mpr
  refine ⟨q-m, List.mem_range.mpr (by omega), ?_⟩
  omega

theorem anchor_length (q T : Nat) : (anchors q T).length = T+1 := by
  simp [anchors]

theorem flat_anchor_length (qs : List Nat) (T : Nat) :
    (qs.flatMap (fun q => anchors q T)).length = qs.length*(T+1) := by
  induction qs with
  | nil => simp
  | cons q qs ih =>
    simp [List.flatMap_cons, anchor_length, ih, Nat.add_mul, Nat.add_comm]

/-- Every distinct blocked anchor lies in one of T+1 possible
positions per bad depth; overlapping windows only reduce the count. -/
theorem blocked_anchor_count (G qs : List Nat) (T : Nat)
    (hG : G.Nodup)
    (hb : ∀ m ∈ G, ∃ q ∈ qs, m ≤ q ∧ q ≤ m+T) :
    G.length ≤ qs.length*(T+1) := by
  have hs : G ⊆ qs.flatMap (fun q => anchors q T) := by
    intro m hm
    obtain ⟨q,hq,hl,hr⟩ := hb m hm
    exact List.mem_flatMap.mpr ⟨q,hq,mem_anchors m q T hl hr⟩
  calc
    G.length ≤ (qs.flatMap (fun q => anchors q T)).length :=
      hG.length_le_of_subset hs
    _ = qs.length*(T+1) := flat_anchor_length qs T

theorem flat_list_bound (ls : List (List Nat)) (B : Nat)
    (h : ∀ l ∈ ls, l.length ≤ B) :
    (ls.flatten).length ≤ ls.length*B := by
  induction ls with
  | nil => simp
  | cons l ls ih =>
    have hl := h l (by simp)
    have ht : ∀ t ∈ ls, t.length ≤ B := by
      intro t ht
      exact h t (by simp [ht])
    have hh := ih ht
    simp only [List.flatten_cons, List.length_append, List.length_cons, Nat.add_mul, Nat.one_mul]
    omega

/-- With k local representations, each with at most B bad depths
in [N,3N], at most k B (T+1) distinct gap anchors are blocked. -/
theorem simultaneous_avoidance (G : List Nat) (bads : List (List Nat))
    (B T : Nat) (hG : G.Nodup)
    (hB : ∀ l ∈ bads, l.length ≤ B)
    (hbig : bads.length*B*(T+1) < G.length) :
    ∃ m ∈ G, ∀ qs ∈ bads, ∀ q ∈ qs, ¬ (m ≤ q ∧ q ≤ m+T) := by
  classical
  by_cases h : ∃ m ∈ G, ∀ qs ∈ bads, ∀ q ∈ qs, ¬ (m ≤ q ∧ q ≤ m+T)
  · exact h
  · have hb : ∀ m ∈ G, ∃ q ∈ bads.flatten, m ≤ q ∧ q ≤ m+T := by
      intro m hm
      by_cases hw : ∃ q ∈ bads.flatten, m ≤ q ∧ q ≤ m+T
      · exact hw
      · exfalso
        apply h
        refine ⟨m,hm,?_⟩
        intro qs hqs q hq hwin
        apply hw
        exact ⟨q, List.mem_flatten.mpr ⟨qs,hqs,hq⟩, hwin⟩
    have h1 := blocked_anchor_count G bads.flatten T hG hb
    have h2 := Nat.mul_le_mul_right (T+1) (flat_list_bound bads B hB)
    omega

/-- All positive powers of two have even integer numerator. -/
theorem power_two_even (a : Nat) (h : 0 < a) :
    ∃ k : Int, (2:Int)^a = 2*k := by
  cases a with
  | zero => omega
  | succ a =>
    exact ⟨(2:Int)^a, by rw [Int.pow_succ]; ac_rfl⟩

/-- Exact common-denominator numerator of a prefix difference
plus two *different-scale* odd dyadic midpoints. The two
midpoint depths are strictly larger than the prefix depth. -/
theorem midpoint_numerator_odd (n j m : Nat) (u v w : Int)
    (hnj : n < j) (hnm : n < m) (hne : j ≠ m) :
    ∃ k : Int,
      (2:Int)^(max j m - n)*u +
      (2:Int)^(max j m - j)*(2*v+1) -
      (2:Int)^(max j m - m)*(2*w+1) = 2*k+1 := by
  by_cases hj : j < m
  · have hmax : max j m = m := Nat.max_eq_right (by omega)
    rw [hmax, Nat.sub_self]
    simp only [Int.pow_zero, Int.one_mul]
    obtain ⟨k1,h1⟩ := power_two_even (m-n) (by omega)
    obtain ⟨k2,h2⟩ := power_two_even (m-j) (by omega)
    rw [h1,h2]
    refine ⟨k1*u+k2*(2*v+1)-w-1, ?_⟩
    grind
  · have hmj : m < j := by omega
    have hmax : max j m = j := Nat.max_eq_left (by omega)
    rw [hmax, Nat.sub_self]
    simp only [Int.pow_zero, Int.one_mul]
    obtain ⟨k1,h1⟩ := power_two_even (j-n) (by omega)
    obtain ⟨k2,h2⟩ := power_two_even (j-m) (by omega)
    rw [h1,h2]
    refine ⟨k1*u+v-k2*(2*w+1), ?_⟩
    grind

theorem midpoint_numerator_separated (n j m : Nat) (u v w : Int)
    (hnj : n < j) (hnm : n < m) (hne : j ≠ m) :
    1 ≤ Int.natAbs ((2:Int)^(max j m - n)*u +
      (2:Int)^(max j m - j)*(2*v+1) -
      (2:Int)^(max j m - m)*(2*w+1)) := by
  obtain ⟨k,hk⟩ := midpoint_numerator_odd n j m u v w hnj hnm hne
  rw [hk]
  omega

end FixedWindowGap40

#print axioms FixedWindowGap40.budget_step
#print axioms FixedWindowGap40.local_leaf_bound
#print axioms FixedWindowGap40.prefix_leaf_bound
#print axioms FixedWindowGap40.spaced_depth_count
#print axioms FixedWindowGap40.shell_depth_count
#print axioms FixedWindowGap40.mem_anchors
#print axioms FixedWindowGap40.anchor_length
#print axioms FixedWindowGap40.flat_anchor_length
#print axioms FixedWindowGap40.blocked_anchor_count
#print axioms FixedWindowGap40.flat_list_bound
#print axioms FixedWindowGap40.simultaneous_avoidance
#print axioms FixedWindowGap40.power_two_even
#print axioms FixedWindowGap40.midpoint_numerator_odd
#print axioms FixedWindowGap40.midpoint_numerator_separated
