import Std

/- Ordered path vertices are encoded by pairwise distinct natural-number ranks,
   in their spatial order. A segment between endpoints is unique. The smaller
   endpoint is weakly reachable precisely when it is a minimum on that segment.
   The witness theorem gives a finite set of distinct reachable vertices for
   some terminal vertex of every nonempty path. -/
namespace OrderedPathWeak

def WeakReach (xs : List Nat) (y x : Nat) : Prop :=
  (x = y ∧ x ∈ xs) ∨
  (∃ pre mid post : List Nat, xs = pre ++ [x] ++ mid ++ [y] ++ post ∧
    x ≤ y ∧ ∀ z ∈ mid, x ≤ z) ∨
  (∃ pre mid post : List Nat, xs = pre ++ [y] ++ mid ++ [x] ++ post ∧
    x ≤ y ∧ ∀ z ∈ mid, x ≤ z)

theorem reach_mem {xs : List Nat} {y x : Nat} (h : WeakReach xs y x) :
    x ∈ xs := by
  rcases h with ⟨_, hx⟩ | ⟨a, b, c, heq, _, _⟩ | ⟨a, b, c, heq, _, _⟩
  · exact hx
  · rw [heq]; simp
  · rw [heq]; simp

theorem reach_extend {xs : List Nat} {y x : Nat} (p q : List Nat)
    (h : WeakReach xs y x) : WeakReach (p ++ xs ++ q) y x := by
  rcases h with ⟨hxy, hx⟩ | ⟨a, b, c, heq, hy, hm⟩ | ⟨a, b, c, heq, hy, hm⟩
  · exact Or.inl ⟨hxy, List.mem_append_left q (List.mem_append_right p hx)⟩
  · exact Or.inr (Or.inl ⟨p ++ a, b, c ++ q, by rw [heq]; simp [List.append_assoc], hy, hm⟩)
  · exact Or.inr (Or.inr ⟨p ++ a, b, c ++ q, by rw [heq]; simp [List.append_assoc], hy, hm⟩)

theorem root_left {l r : List Nat} {m y : Nat} (hy : y ∈ l)
    (hmin : ∀ z ∈ l ++ m :: r, m ≤ z) : WeakReach (l ++ m :: r) y m := by
  obtain ⟨p, q, heq⟩ := List.mem_iff_append.mp hy
  right; right
  refine ⟨p, q, r, ?_, ?_, ?_⟩
  · rw [heq]; simp [List.append_assoc]
  · exact hmin y (List.mem_append_left _ hy)
  · intro z hz
    apply hmin z
    apply List.mem_append_left
    rw [heq]
    simp [hz]

theorem root_right {l r : List Nat} {m y : Nat} (hy : y ∈ r)
    (hmin : ∀ z ∈ l ++ m :: r, m ≤ z) : WeakReach (l ++ m :: r) y m := by
  obtain ⟨p, q, heq⟩ := List.mem_iff_append.mp hy
  right; left
  refine ⟨l, p, q, ?_, ?_, ?_⟩
  · rw [heq]; simp [List.append_assoc]
  · exact hmin y (List.mem_append_right _ (List.mem_cons_of_mem _ hy))
  · intro z hz
    apply hmin z
    apply List.mem_append_right
    rw [heq]
    simp [hz]

theorem left_witness {l r ws : List Nat} {m y : Nat}
    (hnd : (l ++ m :: r).Nodup) (hmin : ∀ z ∈ l ++ m :: r, m ≤ z)
    (hy : y ∈ l) (hws : ws.Nodup) (hreach : ∀ x ∈ ws, WeakReach l y x)
    (hbound : l.length + 1 ≤ 2 ^ ws.length) (hbig : r.length ≤ l.length) :
    ∃ y ∈ l ++ m :: r, ∃ vs : List Nat, vs.Nodup ∧
      (∀ x ∈ vs, WeakReach (l ++ m :: r) y x) ∧
      (l ++ m :: r).length + 1 ≤ 2 ^ vs.length := by
  refine ⟨y, List.mem_append_left _ hy, m :: ws, List.nodup_cons.mpr ⟨?_, hws⟩, ?_, ?_⟩
  · intro hm
    have hmL := reach_mem (hreach m hm)
    exact (List.nodup_append.mp hnd).2.2 m hmL m (List.mem_cons_self ..) rfl
  · intro x hx
    rcases List.mem_cons.mp hx with hx | hx
    · subst x
      exact root_left hy hmin
    · simpa using reach_extend [] (m :: r) (hreach x hx)
  · simp only [List.length_append, List.length_cons, Nat.pow_succ]
    omega

theorem right_witness {l r ws : List Nat} {m y : Nat}
    (hnd : (l ++ m :: r).Nodup) (hmin : ∀ z ∈ l ++ m :: r, m ≤ z)
    (hy : y ∈ r) (hws : ws.Nodup) (hreach : ∀ x ∈ ws, WeakReach r y x)
    (hbound : r.length + 1 ≤ 2 ^ ws.length) (hbig : l.length ≤ r.length) :
    ∃ y ∈ l ++ m :: r, ∃ vs : List Nat, vs.Nodup ∧
      (∀ x ∈ vs, WeakReach (l ++ m :: r) y x) ∧
      (l ++ m :: r).length + 1 ≤ 2 ^ vs.length := by
  refine ⟨y, List.mem_append_right _ (List.mem_cons_of_mem _ hy), m :: ws,
    List.nodup_cons.mpr ⟨?_, hws⟩, ?_, ?_⟩
  · intro hm
    have hmR := reach_mem (hreach m hm)
    exact (List.nodup_cons.mp (List.nodup_append.mp hnd).2.1).1 hmR
  · intro x hx
    rcases List.mem_cons.mp hx with hx | hx
    · subst x
      exact root_right hy hmin
    · simpa [List.append_assoc] using reach_extend (l ++ [m]) [] (hreach x hx)
  · simp only [List.length_append, List.length_cons, Nat.pow_succ]
    omega

theorem path_weak_witness (xs : List Nat) (hnd : xs.Nodup) (hne : xs ≠ []) :
    ∃ y ∈ xs, ∃ vs : List Nat, vs.Nodup ∧
      (∀ x ∈ vs, WeakReach xs y x) ∧ xs.length + 1 ≤ 2 ^ vs.length := by
  generalize he : xs.length = n
  induction n using Nat.strongRecOn generalizing xs with
  | ind n ih =>
    cases hmin : xs.min? with
    | none => exact (hne (List.min?_eq_none_iff.mp hmin)).elim
    | some m =>
      obtain ⟨hm, hminall⟩ := List.min?_eq_some_iff.mp hmin
      obtain ⟨l, r, hsplit⟩ := List.mem_iff_append.mp hm
      subst xs
      have hlnd := (List.nodup_append.mp hnd).1
      have hrnd := (List.nodup_cons.mp (List.nodup_append.mp hnd).2.1).2
      have hlen : l.length + r.length + 1 = n := by simpa [Nat.add_assoc] using he
      rw [← he]
      by_cases hl : l.length ≥ r.length
      · by_cases hnil : l = []
        · have hrnil : r = [] := by
            apply List.length_eq_zero_iff.mp
            have hzero : r.length ≤ 0 := by simpa only [hnil, List.length_nil] using hl
            omega
          subst l; subst r
          refine ⟨m, by simp, [m], by simp, ?_, by simp⟩
          intro x hx
          have hx' : x = m := by simpa using hx
          subst x
          exact Or.inl ⟨rfl, by simp⟩
        · obtain ⟨y, hy, ws, hws, hreach, hb⟩ :=
            ih l.length (by omega) l hlnd hnil rfl
          exact left_witness hnd hminall hy hws hreach hb hl
      · have hr : r ≠ [] := by intro h; simp [h] at hl
        obtain ⟨y, hy, ws, hws, hreach, hb⟩ :=
          ih r.length (by omega) r hrnd hr rfl
        exact right_witness hnd hminall hy hws hreach hb (by omega)

#print axioms path_weak_witness

/- Orientations are Boolean edge labels, true for left-to-right.  Arc is
   generated by one oriented adjacency or by skipping a matching prefix.
   Walk is the reflexive transitive closure of these arcs. -/
inductive Arc : List Bool → List Nat → Nat → Nat → Prop
  | forward (ds : List Bool) (a b : Nat) (xs : List Nat) :
      Arc (true :: ds) (a :: b :: xs) a b
  | backward (ds : List Bool) (a b : Nat) (xs : List Nat) :
      Arc (false :: ds) (a :: b :: xs) b a
  | tail {ds : List Bool} {xs : List Nat} {u v : Nat}
      (d : Bool) (a : Nat) : Arc ds xs u v → Arc (d :: ds) (a :: xs) u v

inductive Walk (ds : List Bool) (xs : List Nat) : Nat → Nat → Prop
  | nil (x : Nat) : Walk ds xs x x
  | step {x y z : Nat} : Arc ds xs x y → Walk ds xs y z → Walk ds xs x z

inductive RankedOrientation : List Bool → List Nat → Prop
  | singleton (a : Nat) : RankedOrientation [] [a]
  | forward {ds : List Bool} {a b : Nat} {xs : List Nat} :
      a < b → RankedOrientation ds (b :: xs) →
      RankedOrientation (true :: ds) (a :: b :: xs)
  | backward {ds : List Bool} {a b : Nat} {xs : List Nat} :
      b < a → RankedOrientation ds (b :: xs) →
      RankedOrientation (false :: ds) (a :: b :: xs)

theorem shift_ranked {ds : List Bool} {xs : List Nat}
    (h : RankedOrientation ds xs) : RankedOrientation ds (xs.map Nat.succ) := by
  induction h with
  | singleton a => exact RankedOrientation.singleton (a+1)
  | forward hlt _ ih => exact RankedOrientation.forward (Nat.succ_lt_succ hlt) ih
  | backward hlt _ ih => exact RankedOrientation.backward (Nat.succ_lt_succ hlt) ih

theorem succ_nodup (xs : List Nat) (h : xs.Nodup) : (xs.map Nat.succ).Nodup := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    obtain ⟨hna, hnd⟩ := List.nodup_cons.mp h
    simp only [List.map_cons, List.nodup_cons]
    refine ⟨?_, ih hnd⟩
    intro hm
    obtain ⟨b, hb, heq⟩ := List.mem_map.mp hm
    have hab : b = a := by omega
    subst b
    exact hna hb

theorem ranked_exists (ds : List Bool) :
    ∃ xs : List Nat, RankedOrientation ds xs ∧ xs.Nodup ∧
      xs.length = ds.length + 1 ∧ ∀ x ∈ xs, x < ds.length + 1 := by
  induction ds with
  | nil =>
    exact ⟨[0], RankedOrientation.singleton 0, by simp, by simp, by simp⟩
  | cons d ds ih =>
    obtain ⟨xs, ho, hn, hl, hb⟩ := ih
    cases xs with
    | nil => simp at hl
    | cons b xs =>
      cases d with
      | false =>
        let a := ds.length + 1
        refine ⟨a :: b :: xs, RankedOrientation.backward ?_ ho,
          List.nodup_cons.mpr ⟨?_, hn⟩, ?_, ?_⟩
        · exact hb b (List.mem_cons_self ..)
        · intro hm
          have h := hb a hm
          omega
        · simp only [List.length_cons] at hl ⊢
          omega
        · intro x hx
          rcases List.mem_cons.mp hx with hx | hx
          · simp [hx, a]
          · have h := hb x hx
            simp only [List.length_cons]
            omega
      | true =>
        refine ⟨0 :: (b :: xs).map Nat.succ, ?_,
          List.nodup_cons.mpr ⟨?_, succ_nodup _ hn⟩, ?_, ?_⟩
        · exact RankedOrientation.forward (Nat.zero_lt_succ b) (shift_ranked ho)
        · intro hm
          obtain ⟨z, _, hz⟩ := List.mem_map.mp hm
          omega
        · simp only [List.length_cons, List.length_map] at hl ⊢
          omega
        · intro x hx
          rcases List.mem_cons.mp hx with hx | hx
          · simp [hx]
          · obtain ⟨z, hz, heq⟩ := List.mem_map.mp hx
            have h := hb z hz
            simp only [List.length_cons]
            omega

theorem arc_increases {ds : List Bool} {xs : List Nat} {u v : Nat}
    (ha : Arc ds xs u v) (ho : RankedOrientation ds xs) : u < v := by
  induction ha with
  | forward ds a b xs => cases ho with | forward h _ => exact h
  | backward ds a b xs => cases ho with | backward h _ => exact h
  | tail d a h ih =>
    cases ho with
    | forward _ ht => exact ih ht
    | backward _ ht => exact ih ht

theorem walk_increases {ds : List Bool} {xs : List Nat} {u v : Nat}
    (h : Walk ds xs u v) (ho : RankedOrientation ds xs) : u ≤ v := by
  induction h with
  | nil => omega
  | step ha _ ih => exact Nat.le_trans (Nat.le_of_lt (arc_increases ha ho)) ih

theorem reach_le {xs : List Nat} {y x : Nat} (h : WeakReach xs y x) : x ≤ y := by
  rcases h with ⟨heq, _⟩ | ⟨_, _, _, _, hle, _⟩ | ⟨_, _, _, _, hle, _⟩
  · omega
  · exact hle
  · exact hle

def WeakPlus (ds : List Bool) (xs : List Nat) (y x : Nat) : Prop :=
  WeakReach xs y x ∧ Walk ds xs y x

def WeakBoth (ds : List Bool) (xs : List Nat) (y x : Nat) : Prop :=
  WeakReach xs y x ∧ (Walk ds xs y x ∨ Walk ds xs x y)

theorem one_sided_order (ds : List Bool) :
    ∃ xs : List Nat, xs.Nodup ∧ xs.length = ds.length + 1 ∧
      ∀ y ∈ xs, ∀ x, WeakPlus ds xs y x ↔ x = y := by
  obtain ⟨xs, ho, hn, hl, _⟩ := ranked_exists ds
  refine ⟨xs, hn, hl, ?_⟩
  intro y hy x
  constructor
  · intro h
    exact Nat.le_antisymm (reach_le h.1) (walk_increases h.2 ho)
  · intro heq
    subst x
    exact ⟨Or.inl ⟨rfl, hy⟩, Walk.nil y⟩

def forwardDirections (xs : List Nat) : List Bool :=
  List.replicate (xs.length - 1) true

theorem forward_cons (a b : Nat) (xs : List Nat) :
    forwardDirections (a :: b :: xs) = true :: forwardDirections (b :: xs) := by
  simp [forwardDirections, List.replicate_succ, Nat.add_comm]

theorem walk_tail {ds : List Bool} {xs : List Nat} {u v : Nat} (h : Walk ds xs u v)
    (d : Bool) (a : Nat) : Walk (d :: ds) (a :: xs) u v := by
  induction h with
  | nil x => exact Walk.nil x
  | step ha _ ih => exact Walk.step (Arc.tail d a ha) ih

theorem forward_head (a b : Nat) (mid post : List Nat) :
    Walk (forwardDirections (a :: (mid ++ b :: post))) (a :: (mid ++ b :: post)) a b := by
  induction mid generalizing a with
  | nil =>
    simp only [List.nil_append, forward_cons]
    exact Walk.step (Arc.forward _ _ _ _) (Walk.nil b)
  | cons c mid ih =>
    simp only [List.cons_append, forward_cons]
    exact Walk.step (Arc.forward _ _ _ _) (walk_tail (ih c) true a)

theorem forward_segment (pre mid post : List Nat) (a b : Nat) :
    Walk (forwardDirections (pre ++ [a] ++ mid ++ [b] ++ post))
      (pre ++ [a] ++ mid ++ [b] ++ post) a b := by
  induction pre with
  | nil => simpa [List.append_assoc] using forward_head a b mid post
  | cons c pre ih =>
    cases pre with
    | nil =>
      simp only [List.cons_append, List.nil_append] at ih ⊢
      simpa [List.append_assoc, forward_cons] using walk_tail ih true c
    | cons d pre =>
      simp only [List.cons_append, forward_cons] at ih ⊢
      exact walk_tail ih true c

theorem forward_both {xs : List Nat} {x y : Nat} :
    WeakReach xs y x → WeakBoth (forwardDirections xs) xs y x := by
  intro hr
  refine ⟨hr, ?_⟩
  rcases hr with ⟨heq, _⟩ | ⟨pre, mid, post, heq, _, _⟩ | ⟨pre, mid, post, heq, _, _⟩
  · subst x
    exact Or.inl (Walk.nil y)
  · rw [heq]
    exact Or.inr (forward_segment pre mid post x y)
  · rw [heq]
    exact Or.inl (forward_segment pre mid post y x)

theorem all_forward_unbounded (M : Nat) (xs : List Nat) (hn : xs.Nodup)
    (hlen : xs.length = 2^M + 1) :
    ∃ y ∈ xs, ∃ vs : List Nat, vs.Nodup ∧
      (∀ x ∈ vs, WeakBoth (forwardDirections xs) xs y x) ∧ M < vs.length := by
  have hne : xs ≠ [] := by intro h; simp [h] at hlen
  obtain ⟨y, hy, vs, hnd, hr, hb⟩ := path_weak_witness xs hn hne
  refine ⟨y, hy, vs, hnd, fun x hx => forward_both (hr x hx), ?_⟩
  by_cases h : M < vs.length
  · exact h
  · have hpow : 2^vs.length ≤ 2^M := Nat.pow_le_pow_right (by decide) (by omega)
    omega

#print axioms one_sided_order
#print axioms all_forward_unbounded

end OrderedPathWeak
