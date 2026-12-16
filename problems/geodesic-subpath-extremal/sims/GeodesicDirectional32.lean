import Std

namespace GeodesicDirectional32

/-- A column of the consecutive BFS transition matrix; Boolean support is in row order. -/
def count : List Nat → List Bool → Nat
  | x :: xs, b :: bs => (if b then x else 0) + count xs bs
  | _, _ => 0

/-- Disjoint supports, with exactly matching column lengths. -/
def separated : List Bool → List Bool → Prop
  | a :: as, b :: bs => (a = false ∨ b = false) ∧ separated as bs
  | [], [] => True
  | _, _ => False

theorem column_cap (xs : List Nat) (bs : List Bool) : count xs bs ≤ xs.sum := by
  induction xs generalizing bs with
  | nil => simp [count]
  | cons x xs ih =>
    cases bs with
    | nil => simp [count]
    | cons b bs =>
      have h := ih bs
      cases b <;> simp [count, List.sum_cons] <;> omega

theorem column_min (xs : List Nat) (bs : List Bool) (m : Nat)
    (len : xs.length = bs.length) (nonempty : true ∈ bs)
    (low : ∀ x ∈ xs, m ≤ x) : m ≤ count xs bs := by
  induction xs generalizing bs with
  | nil => cases bs <;> simp_all
  | cons x xs ih =>
    cases bs with
    | nil => simp at len
    | cons b bs =>
      simp only [List.length_cons, Nat.add_right_cancel_iff] at len
      cases b with
      | true =>
        have h := low x (by simp)
        simp [count]; omega
      | false =>
        have hmem : true ∈ bs := by simpa using nonempty
        have h := ih bs len hmem (fun y hy => low y (by simp [hy]))
        simpa [count] using h

theorem missing_column_cap (xs : List Nat) (bs : List Bool) (m : Nat)
    (len : xs.length = bs.length) (missing : false ∈ bs)
    (low : ∀ x ∈ xs, m ≤ x) : count xs bs + m ≤ xs.sum := by
  induction xs generalizing bs with
  | nil => cases bs <;> simp_all
  | cons x xs ih =>
    cases bs with
    | nil => simp at len
    | cons b bs =>
      simp only [List.length_cons, Nat.add_right_cancel_iff] at len
      cases b with
      | false =>
        have h := low x (by simp)
        have h' := column_cap xs bs
        simp [count, List.sum_cons]; omega
      | true =>
        have hmem : false ∈ bs := by simpa using missing
        have h := ih bs len hmem (fun y hy => low y (by simp [hy]))
        simp [count, List.sum_cons]; omega

theorem disjoint_pair_cap (xs : List Nat) (a b : List Bool)
    (sep : separated a b) : count xs a + count xs b ≤ xs.sum := by
  induction xs generalizing a b with
  | nil => simp [count]
  | cons x xs ih =>
    cases a with
    | nil => simp [count]; exact Nat.le_trans (column_cap (x :: xs) b) (by simp)
    | cons u us =>
      cases b with
      | nil => simp [count]; exact Nat.le_trans (column_cap (x :: xs) (u :: us)) (by simp)
      | cons v vs =>
        have h := ih us vs sep.2
        have hsep := sep.1
        cases u <;> cases v <;> simp [count, List.sum_cons] at * <;> omega

theorem sum_cap (ys : List Nat) (cap : Nat) (upper : ∀ y ∈ ys, y ≤ cap) :
    ys.sum ≤ ys.length * cap := by
  induction ys with
  | nil => simp
  | cons y ys ih =>
    have h := upper y (by simp)
    have h' := ih (fun z hz => upper z (by simp [hz]))
    simp [List.sum_cons, Nat.add_mul]; omega

theorem sum_omit_cap (ys : List Nat) (cap t : Nat) (mem : t ∈ ys)
    (upper : ∀ y ∈ ys, y ≤ cap) : ys.sum - t ≤ (ys.length - 1) * cap := by
  induction ys with
  | nil => simp at mem
  | cons y ys ih =>
    have h := upper y (by simp)
    have ht : ∀ z ∈ ys, z ≤ cap := fun z hz => upper z (by simp [hz])
    simp only [List.mem_cons] at mem
    rcases mem with rfl | mem
    · simpa [List.sum_cons] using sum_cap ys cap ht
    · have h' := ih mem ht
      have hlen : 1 ≤ ys.length := by cases ys <;> simp_all
      have he : ys.length = (ys.length-1)+1 := by omega
      have hm := congrArg (fun z => z * cap) he
      simp only [Nat.add_mul, Nat.one_mul] at hm
      have hsum : t ≤ ys.sum := by
        clear ih h' hm ht upper hlen he
        induction ys with
        | nil => simp at mem
        | cons z zs ih =>
          simp only [List.mem_cons] at mem
          rcases mem with rfl | mem
          · simp
          · have h := ih mem; simp [List.sum_cons]; omega
      simp [List.sum_cons]; omega

/-- Disjoint-column transition, with two designated columns plus the other columns. -/
theorem stronger_column_transition (xs : List Nat) (a b : List Bool)
    (rest : List (List Bool)) (m m' : Nat)
    (sep : separated a b)
    (low : ∀ x ∈ xs, m ≤ x)
    (valid : ∀ c ∈ a :: b :: rest, xs.length = c.length ∧ true ∈ c)
    (minmem : m' ∈ (a :: b :: rest).map (count xs)) :
    let S := xs.sum
    let T := S - m
    let S' := ((a :: b :: rest).map (count xs)).sum
    S' ≤ (rest.length + 1) * S ∧ S' - m' ≤ rest.length * S + T := by
  dsimp
  have hp := disjoint_pair_cap xs a b sep
  have hr := sum_cap (rest.map (count xs)) xs.sum (by
    intro y hy
    obtain ⟨c, _, rfl⟩ := List.mem_map.mp hy
    exact column_cap xs c)
  simp only [List.length_map] at hr
  have hm' : m ≤ m' := by
    obtain ⟨c, hc, rfl⟩ := List.mem_map.mp minmem
    exact column_min xs c m (valid c hc).1 (valid c hc).2 low
  simp only [List.map_cons, List.sum_cons, Nat.add_mul, Nat.one_mul]
  omega

/-- Simultaneous disjoint-row/column transition. Every column omits a row;
    the two disjoint columns have sum at most S. -/
theorem stronger_both_transition (xs : List Nat) (a b : List Bool)
    (rest : List (List Bool)) (m m' : Nat)
    (sep : separated a b)
    (low : ∀ x ∈ xs, m ≤ x)
    (valid : ∀ c ∈ a :: b :: rest, xs.length = c.length ∧ false ∈ c)
    (minmem : m' ∈ (a :: b :: rest).map (count xs)) :
    let S := xs.sum
    let T := S - m
    let S' := ((a :: b :: rest).map (count xs)).sum
    S' ≤ S + rest.length * T ∧ S' - m' ≤ (rest.length + 1) * T := by
  dsimp
  have hc : ∀ c ∈ a :: b :: rest, count xs c ≤ xs.sum - m := by
    intro c h
    have H := missing_column_cap xs c m (valid c h).1 (valid c h).2 low
    omega
  have hp := disjoint_pair_cap xs a b sep
  have hr := sum_cap (rest.map (count xs)) (xs.sum - m) (by
    intro y hy
    obtain ⟨c, h, rfl⟩ := List.mem_map.mp hy
    exact hc c (by simp [h]))
  simp only [List.length_map] at hr
  have ht := sum_omit_cap ((a :: b :: rest).map (count xs)) (xs.sum - m) m' minmem (by
    intro y hy
    obtain ⟨c, h, rfl⟩ := List.mem_map.mp hy
    exact hc c h)
  simp only [List.length_map, List.length_cons, Nat.add_sub_cancel] at ht
  constructor
  · simp only [List.map_cons, List.sum_cons]; omega
  · exact ht

/-- Pruning by both cone endpoints: coefficient-wise dominance is unnecessary. -/
theorem affine_dominance (c d c' d' S T : Nat) (h : T ≤ S)
    (h0 : c ≤ c') (h1 : c+d ≤ c'+d') : c*S+d*T ≤ c'*S+d'*T := by
  have hs : S = (S-T)+T := by omega
  have eq1 : c*S+d*T = c*(S-T)+(c+d)*T := by
    conv => lhs; rw [hs]; rw [Nat.mul_add]
    rw [Nat.add_mul]; omega
  have eq2 : c'*S+d'*T = c'*(S-T)+(c'+d')*T := by
    conv => lhs; rw [hs]; rw [Nat.mul_add]
    rw [Nat.add_mul]; omega
  rw [eq1, eq2]
  exact Nat.add_le_add (Nat.mul_le_mul_right _ h0) (Nat.mul_le_mul_right _ h1)

/-- Combined crossing and retained-twin side expression is monotone. The
    subtraction is expressed as a comparison of differences in Int. -/
theorem retained_twins_monotone (x y X Y r s : Nat)
    (hx : x ≤ X) (hy : y ≤ Y) (hr : r ≤ y) (hs : s ≤ x) :
    x*y + r*X+s*Y ≤ X*Y+r*x+s*y := by
  have h1 : r*(X-x) ≤ (X-x)*y := by
    rw [Nat.mul_comm r (X-x)]
    exact Nat.mul_le_mul_left _ hr
  have h2 : s*(Y-y) ≤ x*(Y-y) := Nat.mul_le_mul_right _ hs
  have ex : X = x+(X-x) := by omega
  have ey : Y = y+(Y-y) := by omega
  conv => lhs; rw [ex, ey]; simp only [Nat.mul_add]
  conv => rhs; rw [ex, ey]; simp only [Nat.mul_add, Nat.add_mul]
  omega

#print axioms column_cap
#print axioms column_min
#print axioms missing_column_cap
#print axioms disjoint_pair_cap
#print axioms sum_cap
#print axioms sum_omit_cap
#print axioms stronger_column_transition
#print axioms stronger_both_transition
#print axioms affine_dominance
#print axioms retained_twins_monotone
end GeodesicDirectional32
