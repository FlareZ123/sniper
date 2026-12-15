import Std

namespace RankRatio23

-- Counts of partial transversals, by their cardinality.
def elem : List Nat → Nat → Nat
  | [], 0 => 1
  | [], _ + 1 => 0
  | _ :: ms, 0 => elem ms 0
  | m :: ms, k + 1 => elem ms (k + 1) + m * elem ms k

theorem elem_zero_rank (ms : List Nat) : elem ms 0 = 1 := by
  induction ms with
  | nil => rfl
  | cons m ms ih => exact ih

theorem elem_above (ms : List Nat) (k : Nat) (h : ms.length < k) : elem ms k = 0 := by
  induction ms generalizing k with
  | nil => cases k <;> simp_all [elem]
  | cons m ms ih =>
    cases k with
    | zero => simp at h
    | succ k =>
      have h0 : ms.length < k := by simp at h; omega
      have h1 : ms.length < k + 1 := by omega
      simp [elem, ih k h0, ih (k + 1) h1]

theorem elem_pos (ms : List Nat) (hp : ∀ x ∈ ms, 0 < x)
    (k : Nat) (hk : k ≤ ms.length) : 0 < elem ms k := by
  induction ms generalizing k with
  | nil =>
    have hz : k = 0 := by simp at hk; exact hk
    subst k
    decide
  | cons m ms ih =>
    cases k with
    | zero => simp [elem_zero_rank]
    | succ k =>
      have hm : 0 < m := hp m (by simp)
      have hms : ∀ x ∈ ms, 0 < x := by intro x hx; exact hp x (by simp [hx])
      have hk' : k ≤ ms.length := by simpa using hk
      have h := Nat.mul_pos hm (ih hms k hk')
      simp only [elem]
      omega

-- A rearrangement inequality in the nonnegative integers.
theorem rearrange (x y u v : Nat) (hxy : y ≤ x) (huv : v ≤ u) :
    x*v + y*u ≤ x*u + y*v := by
  obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_le hxy
  obtain ⟨e, he⟩ := Nat.exists_eq_add_of_le huv
  subst x
  subst u
  simp only [Nat.add_mul, Nat.mul_add]
  omega

-- The one-step comparison of ratios for a downward-closed family.
-- e0,e1,e2 are three consecutive total rank sizes; a and b are the
-- unchosen-group and summed chosen-group counts on the smaller product.
theorem mix_step (e0 e1 e2 a1 a2 b0 b1 w : Nat)
    (he : 0 < e1) (hlc : e0 * e2 ≤ e1 * e1)
    (ha : a2 * e1 ≤ a1 * e2) (hb : b1 * e0 ≤ b0 * e1)
    (hs : b1 ≤ w * a1) :
    (a2 + b1) * (e1 + w * e0) ≤ (a1 + b0) * (e2 + w * e1) := by
  have hA := Nat.mul_le_mul_right (w * e0) ha
  have hB := Nat.mul_le_mul_right e2 hb
  have hr := rearrange (w*a1) b1 (e1*e1) (e0*e2) hs hlc
  have hmid : (w*a2*e0+b1*e1)*e1 ≤ (w*a1*e1+b0*e2)*e1 := by
    calc
      (w*a2*e0+b1*e1)*e1 = (a2*e1)*(w*e0) + b1*(e1*e1) := by grind
      _ ≤ (a1*e2)*(w*e0) + b1*(e1*e1) := Nat.add_le_add_right hA _
      _ = (w*a1)*(e0*e2) + b1*(e1*e1) := by grind
      _ ≤ (w*a1)*(e1*e1) + b1*(e0*e2) := hr
      _ = (w*a1)*(e1*e1) + (b1*e0)*e2 := by grind
      _ ≤ (w*a1)*(e1*e1) + (b0*e1)*e2 := Nat.add_le_add_left hB _
      _ = (w*a1*e1+b0*e2)*e1 := by grind
  have hm := Nat.le_of_mul_le_mul_right hmid he
  have hb' := Nat.mul_le_mul_left w hb
  calc
    (a2+b1)*(e1+w*e0) = a2*e1 + (w*a2*e0+b1*e1) + w*(b1*e0) := by grind
    _ ≤ a1*e2 + (w*a1*e1+b0*e2) + w*(b0*e1) := Nat.add_le_add (Nat.add_le_add ha hm) hb'
    _ = (a1+b0)*(e2+w*e1) := by grind

-- For nonnegative a,b,c,d, adjoining a positive linear factor preserves
-- log concavity at a rank if the two adjacent and the crossed inequalities hold.
theorem lc_step (a b c d w : Nat)
    (h0 : a*c ≤ b*b) (h1 : b*d ≤ c*c) (hc : a*d ≤ b*c) :
    (b+w*a)*(d+w*c) ≤ (c+w*b)*(c+w*b) := by
  have h0' := Nat.mul_le_mul_left (w*w) h0
  have hc' := Nat.mul_le_mul_left w hc
  calc
    (b+w*a)*(d+w*c) = b*d + w*(a*d) + w*(b*c) + (w*w)*(a*c) := by grind
    _ ≤ c*c + w*(b*c) + w*(b*c) + (w*w)*(b*b) :=
      Nat.add_le_add (Nat.add_le_add (Nat.add_le_add h1 hc') (Nat.le_refl _)) h0'
    _ = (c+w*b)*(c+w*b) := by grind

-- The crossed log-concavity inequality follows by multiplication and
-- cancellation, including boundary zeros when the support is contiguous.
theorem lc_cross (a b c d : Nat) (hb : 0 < b) (hc : 0 < c)
    (h0 : a*c ≤ b*b) (h1 : b*d ≤ c*c) : a*d ≤ b*c := by
  have h := Nat.mul_le_mul h0 h1
  have h' : (a*d)*(b*c) ≤ (b*c)*(b*c) := by
    calc
      (a*d)*(b*c) = (a*c)*(b*d) := by grind
      _ ≤ (b*b)*(c*c) := h
      _ = (b*c)*(b*c) := by grind
  exact Nat.le_of_mul_le_mul_right h' (Nat.mul_pos hb hc)

theorem elem_lc (ms : List Nat) (hp : ∀ x ∈ ms, 0 < x) (k : Nat) :
    elem ms k * elem ms (k+2) ≤ elem ms (k+1) * elem ms (k+1) := by
  induction ms generalizing k with
  | nil => cases k <;> simp [elem]
  | cons w ms ih =>
    have hp' : ∀ x ∈ ms, 0 < x := by intro x hx; exact hp x (by simp [hx])
    cases k with
    | zero =>
      have h := ih hp' 0
      simp only [elem_zero_rank, Nat.one_mul] at h
      simp only [elem, elem_zero_rank, Nat.mul_one, Nat.one_mul]
      have h' : elem ms 2 + w*elem ms 1 ≤
          elem ms 1 * elem ms 1 + w*elem ms 1 := Nat.add_le_add_right h _
      calc
        elem ms 2 + w*elem ms 1 ≤ elem ms 1 * elem ms 1 + w*elem ms 1 := h'
        _ ≤ (elem ms 1+w)*(elem ms 1+w) := by
          have he : (elem ms 1+w)*(elem ms 1+w) =
              elem ms 1*elem ms 1 + w*elem ms 1 + (w*elem ms 1+w*w) := by grind
          omega
    | succ k =>
      have h0 := ih hp' k
      have h1 := ih hp' (k+1)
      have hc : elem ms k * elem ms (k+3) ≤ elem ms (k+1) * elem ms (k+2) := by
        by_cases h : k+2 ≤ ms.length
        · exact lc_cross _ _ _ _ (elem_pos ms hp' _ (by omega)) (elem_pos ms hp' _ h) h0 h1
        · have hz := elem_above ms (k+3) (by omega)
          simp [hz]
      simpa only [elem, Nat.succ_eq_add_one, Nat.add_assoc] using
        lc_step (elem ms k) (elem ms (k+1)) (elem ms (k+2)) (elem ms (k+3)) w h0 h1 hc


-- Explicit finite sum over local vertex labels 0,...,m-1.
def sumF (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | m + 1 => sumF f m + f m

theorem sumF_mono (f g : Nat → Nat) (m : Nat)
    (h : ∀ i, i < m → f i ≤ g i) : sumF f m ≤ sumF g m := by
  induction m with
  | zero => simp [sumF]
  | succ m ih =>
    exact Nat.add_le_add (ih (fun i hi => h i (by omega))) (h m (by omega))

theorem sumF_const (m c : Nat) : sumF (fun _ => c) m = m*c := by
  induction m with
  | zero => simp [sumF]
  | succ m ih => simp only [sumF, ih, Nat.succ_mul]

theorem sumF_cross (f g : Nat → Nat) (m x y : Nat)
    (h : ∀ i, i < m → f i*x ≤ g i*y) : sumF f m*x ≤ sumF g m*y := by
  induction m with
  | zero => simp [sumF]
  | succ m ih =>
    simp only [sumF, Nat.add_mul]
    exact Nat.add_le_add (ih (fun i hi => h i (by omega))) (h m (by omega))

-- A partial transversal is encoded by one coordinate per group:
-- none means absent, some i means local vertex i was selected.
-- This definition counts exactly the tuples of given rank accepted by D.
def rankCount : List Nat → (List (Option Nat) → Bool) → Nat → Nat
  | [], D, 0 => if D [] then 1 else 0
  | [], _, _ + 1 => 0
  | _ :: ms, D, 0 => rankCount ms (fun xs => D (none :: xs)) 0
  | m :: ms, D, k + 1 =>
    rankCount ms (fun xs => D (none :: xs)) (k + 1) +
      sumF (fun i => rankCount ms (fun xs => D (some i :: xs)) k) m

-- Deleting a selected vertex, while preserving all group coordinates,
-- preserves membership. This is precisely downward closure.
def Closed (D : List (Option Nat) → Bool) : Prop :=
  ∀ (pre post : List (Option Nat)) (i : Nat),
    D (pre ++ some i :: post) = true → D (pre ++ none :: post) = true

theorem closed_prefix (D : List (Option Nat) → Bool) (a : Option Nat)
    (h : Closed D) : Closed (fun xs => D (a :: xs)) := by
  intro pre post i hi
  exact h (a :: pre) post i hi

theorem closed_choice_le (D : List (Option Nat) → Bool) (h : Closed D) (i : Nat)
    (xs : List (Option Nat)) : D (some i :: xs) = true → D (none :: xs) = true :=
  h [] xs i

theorem rankCount_mono (ms : List Nat) (D E : List (Option Nat) → Bool)
    (h : ∀ xs, D xs = true → E xs = true) (k : Nat) : rankCount ms D k ≤ rankCount ms E k := by
  induction ms generalizing D E k with
  | nil =>
    cases k with
    | zero =>
      simp only [rankCount]
      cases hd : D [] with
      | false => simp
      | true => simp [h [] hd]
    | succ k => simp [rankCount]
  | cons m ms ih =>
    cases k with
    | zero =>
      exact ih _ _ (fun xs => h (none :: xs)) 0
    | succ k =>
      simp only [rankCount]
      exact Nat.add_le_add (ih _ _ (fun xs => h (none :: xs)) (k+1))
        (sumF_mono _ _ m (fun i _ => ih _ _ (fun xs => h (some i :: xs)) k))

theorem count_all (ms : List Nat) (k : Nat) : rankCount ms (fun _ => true) k = elem ms k := by
  induction ms generalizing k with
  | nil => cases k <;> simp [rankCount, elem]
  | cons m ms ih =>
    cases k with
    | zero => exact ih 0
    | succ k =>
      simp only [rankCount, elem, ih, sumF_const]

theorem rankCount_le_elem (ms : List Nat) (D : List (Option Nat) → Bool) (k : Nat) :
    rankCount ms D k ≤ elem ms k := by
  rw [← count_all]
  exact rankCount_mono ms D (fun _ => true) (by simp) k

theorem sum_choice_le (ms : List Nat) (D : List (Option Nat) → Bool)
    (h : Closed D) (m k : Nat) :
    sumF (fun i => rankCount ms (fun xs => D (some i :: xs)) k) m ≤
      m * rankCount ms (fun xs => D (none :: xs)) k := by
  rw [← sumF_const]
  exact sumF_mono _ _ m (fun i _ => rankCount_mono ms _ _ (closed_choice_le D h i) k)

-- Main universally quantified result: the fraction of a rank belonging
-- to ANY downward-closed family of partial transversals never increases.
-- The cross-product statement also includes zero ranks without division.
theorem rank_ratio (ms : List Nat) (hp : ∀ x ∈ ms, 0 < x)
    (D : List (Option Nat) → Bool) (h : Closed D) (k : Nat) :
    rankCount ms D (k+1) * elem ms k ≤ rankCount ms D k * elem ms (k+1) := by
  induction ms generalizing D k with
  | nil => cases k <;> simp [rankCount, elem]
  | cons m ms ih =>
    have hp' : ∀ x ∈ ms, 0 < x := by intro x hx; exact hp x (by simp [hx])
    have h0 := closed_prefix D none h
    have hi (i : Nat) := closed_prefix D (some i) h
    cases k with
    | zero =>
      have ha := ih hp' _ h0 0
      simp only [elem_zero_rank, Nat.mul_one] at ha
      have hb := sum_choice_le ms D h m 0
      simp only [rankCount, elem, elem_zero_rank, Nat.mul_one]
      calc
        rankCount ms (fun xs => D (none :: xs)) 1 +
            sumF (fun i => rankCount ms (fun xs => D (some i :: xs)) 0) m
          ≤ rankCount ms (fun xs => D (none :: xs)) 0 * elem ms 1 +
              m * rankCount ms (fun xs => D (none :: xs)) 0 := Nat.add_le_add ha hb
        _ = rankCount ms (fun xs => D (none :: xs)) 0 * (elem ms 1 + m) := by grind
    | succ k =>
      by_cases hk : k+1 ≤ ms.length
      · have he := elem_pos ms hp' (k+1) hk
        have hlc := elem_lc ms hp' k
        have ha := ih hp' _ h0 (k+1)
        have hb := sumF_cross
          (fun i => rankCount ms (fun xs => D (some i :: xs)) (k+1))
          (fun i => rankCount ms (fun xs => D (some i :: xs)) k)
          m (elem ms k) (elem ms (k+1)) (fun i _ => ih hp' _ (hi i) k)
        have hs := sum_choice_le ms D h m (k+1)
        simp only [rankCount, elem]
        exact mix_step _ _ _ _ _ _ _ _ he hlc ha hb hs
      · have hz : elem (m :: ms) (k+2) = 0 := elem_above _ _ (by simp; omega)
        have hc := rankCount_le_elem (m :: ms) D (k+2)
        rw [hz] at hc
        have hc' : rankCount (m :: ms) D (k+2) = 0 := by omega
        simp [hc', hz]

-- Link the recursively counted family to a literal enumeration of all
-- possible tuples. The group number is the coordinate index.
def enumerate : List Nat → List (List (Option Nat))
  | [] => [[]]
  | m :: ms => (enumerate ms).map (fun xs => none :: xs) ++
      (List.range m).flatMap (fun i => (enumerate ms).map (fun xs => some i :: xs))

def valid : List Nat → List (Option Nat) → Prop
  | [], [] => True
  | m :: ms, a :: xs => (∀ i, a = some i → i < m) ∧ valid ms xs
  | _, _ => False

def rank : List (Option Nat) → Nat
  | [] => 0
  | none :: xs => rank xs
  | some _ :: xs => rank xs + 1

theorem mem_enumerate (ms : List Nat) (xs : List (Option Nat)) :
    xs ∈ enumerate ms ↔ valid ms xs := by
  induction ms generalizing xs with
  | nil => cases xs <;> simp [enumerate, valid]
  | cons m ms ih =>
    cases xs with
    | nil => simp [enumerate, valid, List.mem_flatMap]
    | cons a xs =>
      cases a with
      | none => simp [enumerate, valid, List.mem_flatMap, List.mem_range, ih]
      | some a => simp [enumerate, valid, List.mem_flatMap, List.mem_range, ih]

theorem sumF_as_sum (f : Nat → Nat) (m : Nat) :
    sumF f m = ((List.range m).map f).sum := by
  induction m with
  | zero => rfl
  | succ m ih => simp [sumF, List.range_succ, ih, List.sum_append]

theorem rankCount_enumerate (ms : List Nat) (D : List (Option Nat) → Bool) (k : Nat) :
    rankCount ms D k = (enumerate ms).countP (fun xs => D xs && decide (rank xs = k)) := by
  induction ms generalizing D k with
  | nil => cases k <;> simp [rankCount, enumerate, rank, List.countP_cons]
  | cons m ms ih =>
    cases k with
    | zero =>
      rw [rankCount, enumerate, List.countP_append, List.countP_map, List.countP_flatMap, ih]
      simp [Function.comp_def, rank, List.countP_map, List.countP_false]
      have hz := sumF_as_sum (fun _ => 0) m
      rw [sumF_const, Nat.mul_zero] at hz
      rw [← hz, Nat.add_zero]
      rfl
    | succ k =>
      simp only [rankCount, enumerate, List.countP_append, List.countP_map, List.countP_flatMap]
      rw [ih, sumF_as_sum]
      simp [Function.comp_def, rank, List.countP_map, ih]
      rfl

-- Actual vertex identifiers: (group index, local vertex index).
def selected (start : Nat) : List (Option Nat) → List (Nat × Nat)
  | [] => []
  | none :: xs => selected (start+1) xs
  | some i :: xs => (start,i) :: selected (start+1) xs

theorem selected_delete_sublist (start : Nat) (pre post : List (Option Nat)) (i : Nat) :
    (selected start (pre ++ none :: post)).Sublist (selected start (pre ++ some i :: post)) := by
  induction pre generalizing start with
  | nil => exact List.Sublist.cons _ (List.Sublist.refl _)
  | cons a pre ih =>
    cases a with
    | none => exact ih (start+1)
    | some a => exact List.Sublist.cons_cons _ (ih (start+1))

theorem selected_length (start : Nat) (xs : List (Option Nat)) : (selected start xs).length = rank xs := by
  induction xs generalizing start with
  | nil => rfl
  | cons a xs ih => cases a <;> simp [selected, rank, ih]

-- The nonadjacency test on the selected vertices is downward closed for
-- any Boolean adjacency predicate. Symmetric, loopless adjacency and
-- within-group clique edges give the standard simple graph application.
def independent (adj : (Nat × Nat) → (Nat × Nat) → Bool) (xs : List (Option Nat)) : Bool :=
  decide (List.Pairwise (fun a b => adj a b = false) (selected 0 xs))

theorem independent_closed (adj : (Nat × Nat) → (Nat × Nat) → Bool) : Closed (independent adj) := by
  intro pre post i h
  apply decide_eq_true
  exact List.Pairwise.sublist (selected_delete_sublist 0 pre post i) (of_decide_eq_true h)

theorem independent_rank_ratio (ms : List Nat) (hp : ∀ x ∈ ms, 0 < x)
    (adj : (Nat × Nat) → (Nat × Nat) → Bool) (k : Nat) :
    rankCount ms (independent adj) (k+1) * elem ms k ≤
      rankCount ms (independent adj) k * elem ms (k+1) :=
  rank_ratio ms hp _ (independent_closed adj) k

theorem prefix_nodup (a : Option Nat) (l : List (List (Option Nat))) (h : l.Nodup) :
    (l.map (fun xs => a :: xs)).Nodup := by
  change List.Pairwise (fun x y => x ≠ y) (l.map (fun xs => a :: xs))
  rw [List.pairwise_map]
  exact h.imp (fun hn he => hn (List.cons.inj he).2)

theorem some_groups_nodup (labels : List Nat) (l : List (List (Option Nat)))
    (h : labels.Nodup) (hl : l.Nodup) :
    (labels.flatMap (fun i => l.map (fun xs => some i :: xs))).Nodup := by
  induction labels with
  | nil => simp
  | cons i labels ih =>
    have hp := List.nodup_cons.mp h
    rw [List.flatMap_cons, List.nodup_append]
    refine ⟨prefix_nodup _ _ hl, ih hp.2, ?_⟩
    intro a ha b hb he
    obtain ⟨xs, _, rfl⟩ := List.mem_map.mp ha
    obtain ⟨j, hj, hjb⟩ := List.mem_flatMap.mp hb
    obtain ⟨ys, _, rfl⟩ := List.mem_map.mp hjb
    have he' : i = j := by simpa using (List.cons.inj he).1
    exact hp.1 (he' ▸ hj) -- equality gives i in the tail labels

theorem enumerate_nodup (ms : List Nat) : (enumerate ms).Nodup := by
  induction ms with
  | nil => simp [enumerate]
  | cons m ms ih =>
    rw [enumerate, List.nodup_append]
    refine ⟨prefix_nodup _ _ ih, some_groups_nodup _ _ List.nodup_range ih, ?_⟩
    intro a ha b hb he
    obtain ⟨xs, _, rfl⟩ := List.mem_map.mp ha
    obtain ⟨j, _, hjb⟩ := List.mem_flatMap.mp hb
    obtain ⟨ys, _, rfl⟩ := List.mem_map.mp hjb
    have hn := (List.cons.inj he).1
    simp at hn

-- A literal enumerated rank-size ratio, with exact finite tuple semantics.
theorem enumerated_graph_ratio (ms : List Nat) (hp : ∀ x ∈ ms, 0 < x)
    (adj : (Nat × Nat) → (Nat × Nat) → Bool) (k : Nat) :
    (enumerate ms).countP (fun xs => independent adj xs && decide (rank xs = k+1)) * elem ms k ≤
      (enumerate ms).countP (fun xs => independent adj xs && decide (rank xs = k)) * elem ms (k+1) := by
  rw [← rankCount_enumerate, ← rankCount_enumerate]
  exact independent_rank_ratio ms hp adj k

#print axioms rearrange
#print axioms mix_step
#print axioms elem_lc
#print axioms count_all
#print axioms rankCount_mono
#print axioms rank_ratio
#print axioms mem_enumerate
#print axioms rankCount_enumerate
#print axioms independent_closed
#print axioms independent_rank_ratio
#print axioms enumerate_nodup
#print axioms enumerated_graph_ratio

end RankRatio23
