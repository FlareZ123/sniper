import Std

namespace CactusTwoThirdsCritic

-- The suffix-reversal operation is the Director's earlier rotation.
def rot (xs : List α) (j : Nat) : List α := xs.take j ++ (xs.drop j).reverse

theorem rot_len (xs : List α) (j : Nat) : (rot xs j).length = xs.length := by
  simp [rot, List.length_take, List.length_drop]
  omega

theorem rot_inv (xs : List α) (j : Nat) (hj : j ≤ xs.length) :
    rot (rot xs j) j = xs := by
  let a := xs.take j
  let b := xs.drop j
  have ha : a.length = j := by simp [a, List.length_take, Nat.min_eq_left hj]
  have ht : (a ++ b.reverse).take j = a := by rw [← ha]; exact List.take_left
  have hd : (a ++ b.reverse).drop j = b.reverse := by rw [← ha]; exact List.drop_left
  change (a ++ b.reverse).take j ++ ((a ++ b.reverse).drop j).reverse = xs
  rw [ht, hd, List.reverse_reverse]
  exact List.take_append_drop j xs

theorem rot_last (xs : List α) (j : Nat) (hj : j < xs.length) :
    (rot xs j).getLast? = xs[j]? := by
  rw [rot, List.getLast?_append, List.getLast?_reverse, List.head?_drop,
    List.getElem?_eq_getElem hj]
  rfl

theorem rot_nodup (xs : List α) (j : Nat) (h : xs.Nodup) : (rot xs j).Nodup := by
  have p := (List.reverse_perm (xs.drop j)).append_left (xs.take j)
  rw [List.take_append_drop] at p
  exact p.nodup_iff.mpr h

def Walk (adj : α → α → Prop) : List α → Prop
  | [] => True
  | a::xs => (∀ b, xs.head? = some b → adj a b) ∧ Walk adj xs

def Join (adj : α → α → Prop) (xs ys : List α) : Prop :=
  ∀ a b, xs.getLast? = some a → ys.head? = some b → adj a b


theorem walk_append (adj : α → α → Prop) (xs ys : List α) :
    Walk adj (xs ++ ys) ↔ Walk adj xs ∧ Walk adj ys ∧ Join adj xs ys := by
  induction xs with
  | nil => simp [Walk, Join]
  | cons a xs ih =>
    cases xs with
    | nil =>
      simp [Walk, Join]
      constructor
      · intro h; refine ⟨h.2, ?_⟩; intro x y he hy; subst x; exact h.1 y hy
      · intro h; exact ⟨fun y hy => h.2 a y rfl hy, h.1⟩
    | cons b bs =>
      simp only [List.cons_append, Walk, List.head?_cons, Option.some.injEq,
        List.getLast?_cons_cons, Join] at ih ⊢
      simp only [forall_eq'] at ih ⊢
      rw [ih]
      exact ⟨fun h => ⟨⟨h.1,h.2.1⟩,h.2.2⟩, fun h => ⟨h.1.1,h.1.2,h.2⟩⟩

theorem walk_reverse (adj : α → α → Prop) (sym : ∀ a b, adj a b → adj b a)
    (xs : List α) (h : Walk adj xs) : Walk adj xs.reverse := by
  induction xs with
  | nil => simp [Walk]
  | cons a xs ih =>
    rw [List.reverse_cons, walk_append]
    refine ⟨ih h.2, by simp [Walk], ?_⟩
    intro x y hx hy
    rw [List.getLast?_reverse] at hx
    simp at hy
    subst y
    exact sym a x (h.1 x hx)

theorem rotated_walk (adj : α → α → Prop) (sym : ∀ a b, adj a b → adj b a)
    (pre suf : List α) (h : Walk adj (pre ++ suf))
    (hchord : ∀ a b, pre.getLast? = some a → suf.getLast? = some b → adj a b) :
    Walk adj (pre ++ suf.reverse) := by
  have h0 := (walk_append adj pre suf).mp h
  apply (walk_append adj pre suf.reverse).mpr
  refine ⟨h0.1, walk_reverse adj sym suf h0.2.1, ?_⟩
  intro x y hx hy
  rw [List.head?_reverse] at hy
  exact hchord x y hx hy

-- Actual valid simple-path rotation and fresh extension, with fixed root.
theorem valid_rotated_extension (adj : α → α → Prop)
    (sym : ∀ a b, adj a b → adj b a) (xs : List α) (j : Nat) (w : α)
    (hj : 0 < j) (hjl : j < xs.length) (hwalk : Walk adj xs) (hn : xs.Nodup)
    (hchord : ∀ a b, (xs.take j).getLast? = some a →
       (xs.drop j).getLast? = some b → adj a b)
    (hw : w ∉ xs) (hjoin : ∀ z, xs[j]? = some z → adj z w) :
    Walk adj (rot xs j ++ [w]) ∧ (rot xs j ++ [w]).Nodup ∧
      (rot xs j ++ [w]).head? = xs.head? := by
  have hw0 : Walk adj (xs.take j ++ xs.drop j) := by simpa only [List.take_append_drop] using hwalk
  have hrot : Walk adj (rot xs j) := rotated_walk adj sym _ _ hw0 hchord
  have hperm := (List.reverse_perm (xs.drop j)).append_left (xs.take j)
  rw [List.take_append_drop] at hperm
  have hwrot : w ∉ rot xs j := fun h => hw (hperm.mem_iff.mp h)
  refine ⟨?_, ?_, ?_⟩
  · apply (walk_append adj _ _).mpr
    refine ⟨hrot, by simp [Walk], ?_⟩
    intro u v hu hv
    simp at hv
    subst v
    rw [rot_last xs j hjl] at hu
    exact hjoin u hu
  · rw [List.nodup_append]
    refine ⟨rot_nodup xs j hn, by simp, ?_⟩
    intro u hu v hv he
    simp at hv
    subst v
    subst u
    exact hwrot hu
  · cases xs with
    | nil => simp at hjl
    | cons x ys =>
      cases j with
      | zero => omega
      | succ j => simp [rot]

-- For a fixed input with no repeated vertices, the last vertex of a rotated
-- prefix determines the rotation index, and the final appended vertex is recovered.
theorem forward_pair_injective (xs : List α) (i j : Nat) (v w : α)
    (hi : i < xs.length) (hj : j < xs.length) (hn : xs.Nodup)
    (h : rot xs i ++ [v] = rot xs j ++ [w]) : i = j ∧ v = w := by
  have hv := congrArg List.getLast? h
  simp [List.getLast?_append] at hv
  have hp := congrArg List.dropLast h
  simp at hp
  have he := congrArg List.getLast? hp
  rw [rot_last xs i hi, rot_last xs j hj] at he
  exact ⟨(List.Nodup.getElem?_inj hi hn).mp he, hv⟩

-- Conversely, for a fixed output and index, the preimage is unique.
theorem backward_index_injective (xs ys : List α) (i : Nat) (v w : α)
    (hi : i ≤ xs.length) (hj : i ≤ ys.length)
    (h : rot xs i ++ [v] = rot ys i ++ [w]) : xs = ys ∧ v = w := by
  have hv := congrArg List.getLast? h
  simp [List.getLast?_append] at hv
  have hp := congrArg List.dropLast h
  simp at hp
  have hpp := congrArg (fun z => rot z i) hp
  rw [rot_inv xs i hi, rot_inv ys i hj] at hpp
  exact ⟨hpp, hv⟩

-- Counting two classes of prefixes: direct appending is injective,
-- while each rotated extension has at most L inverse indices.
theorem two_class_growth (a g L D R Q : Nat)
    (hL : 0 < L) (ha : a ≤ L) (hbudget : 2*g*L ≤ a*a)
    (hdirect : a*D ≤ Q) (hrot : a*a*R ≤ L*Q) :
    g*(D+R) ≤ Q := by
  have h2ga : 2*g ≤ a := by
    apply Nat.le_of_mul_le_mul_right (c := L) _ hL
    exact Nat.le_trans hbudget (Nat.mul_le_mul_left a ha)
  have hd := Nat.le_trans (Nat.mul_le_mul_right D h2ga) hdirect
  have hr : 2*g*R ≤ Q := by
    apply Nat.le_of_mul_le_mul_left (c := L) _ hL
    have hb := Nat.mul_le_mul_right R hbudget
    calc
      L*(2*g*R) = (2*g*L)*R := by ac_rfl
      _ ≤ a*a*R := hb
      _ ≤ L*Q := hrot
  rw [Nat.mul_assoc] at hd hr
  rw [Nat.mul_add]
  omega

-- Double-counting edges into the low-outside-degree region excludes at most b
-- high-incidence outside vertices.
theorem high_outside_bound (a L b B : Nat) (hb : 0 < b)
    (h1 : b*B ≤ a*L) (h2 : a*L ≤ b*b) : B ≤ b := by
  exact Nat.le_of_mul_le_mul_left (Nat.le_trans h1 h2) hb

-- Integer rather than truncated Nat differences make all degree bounds literal.
-- d=min degree, s=low-endpoint count, L=target length, b=reservoir size.
theorem bad_region_arithmetic (d L a b s N S : Int)
    (_ha : 0 < a) (_hab : a ≤ b) (hdb : 2*b ≤ d) (hda : 2*a+b ≤ d)
    (hbudget : 2*L+4*a+4*b ≤ 3*d)
    (hs : d-2*a ≤ s) (_hS : s ≤ S) (hSL : S ≤ L+1)
    (hN : 2*d-1 ≤ N) (hout : L+b+2 < 2*d) :
    0 < N-S-b ∧
    s+4*b ≤ 2*(d-a-L+s) ∧
    b ≤ d-2*b-L+s ∧
    L ≤ (s-b)+(d-2*b-L+s-b) ∧
    0 ≤ s-b := by
  omega

-- When |R| >= delta-b and each outside vertex has degree >= delta,
-- the degree deficit bound supplies at least b rotation destinations.
theorem dense_rotation_destinations (s delta b R nbor : Int)
    (h : s+4*b ≤ 2*delta) (hb : 0 ≤ b)
    (hR : delta-b ≤ R) (hn : delta-(s-R) ≤ nbor) : b ≤ nbor := by
  omega

-- Fixed edge contraction strictly lowers density iff the codegree threshold holds.
theorem contraction_codegree (M N c d : Int) (hN : 2 < N)
    (hrho : d*(N-1) ≤ M)
    (hcontract : (M-1-c)*(N-1) < M*(N-2)) : d ≤ c := by
  have h1 : M < (1+c)*(N-1) := by
    simp only [Int.sub_mul, Int.mul_sub, Int.mul_one, Int.one_mul] at hcontract
    simp only [Int.add_mul, Int.one_mul, Int.mul_sub, Int.mul_one]
    omega
  by_cases h : d ≤ c
  · exact h
  · have hh : 1+c ≤ d := by omega
    have hnon : 0 ≤ N-1 := by omega
    have hm := Int.mul_le_mul_of_nonneg_right hh hnon
    omega

#print axioms walk_append
#print axioms walk_reverse
#print axioms rotated_walk
#print axioms valid_rotated_extension
#print axioms rot_len
#print axioms rot_inv
#print axioms rot_last
#print axioms rot_nodup
#print axioms forward_pair_injective
#print axioms backward_index_injective
#print axioms two_class_growth
#print axioms high_outside_bound
#print axioms bad_region_arithmetic
#print axioms dense_rotation_destinations
#print axioms contraction_codegree
end CactusTwoThirdsCritic
