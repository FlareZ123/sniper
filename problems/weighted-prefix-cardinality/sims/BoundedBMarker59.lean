import Std

namespace Agent59

abbrev Word := List Bool

def aCount (w : Word) : Nat := w.count true
def bCount (w : Word) : Nat := w.count false
def marker (m : Nat) : Word := List.replicate m false
def NoMarker (m : Nat) (w : Word) : Prop :=
  ∀ l r : Word, w ≠ l ++ marker m ++ r
def Allowed (d m : Nat) (w : Word) : Prop :=
  w = marker m ∨ (0 < aCount w ∧ bCount w ≤ d)
def EndsA (w : Word) : Prop := w.getLast? = some true
def StartsA (w : Word) : Prop := w.head? = some true

@[simp] theorem a_append (u v : Word) : aCount (u ++ v) = aCount u + aCount v :=
  List.count_append
@[simp] theorem b_append (u v : Word) : bCount (u ++ v) = bCount u + bCount v :=
  List.count_append
@[simp] theorem a_marker (m : Nat) : aCount (marker m) = 0 := by
  simp [aCount, marker, List.count_replicate]
@[simp] theorem b_marker (m : Nat) : bCount (marker m) = m := by
  simp [bCount, marker, List.count_replicate]

theorem starts_pos {v : Word} (h : StartsA v) : 0 < aCount v := by
  obtain ⟨u, rfl⟩ := List.head?_eq_some_iff.mp h
  simp [aCount, List.count_cons]

theorem ends_pos {v : Word} (h : EndsA v) : 0 < aCount v := by
  obtain ⟨u, rfl⟩ := List.getLast?_eq_some_iff.mp h
  simp [aCount, List.count_append]

theorem noMarker_suffix {m : Nat} {u v : Word} (h : NoMarker m (u ++ v)) : NoMarker m v := by
  intro l r e
  apply h (u ++ l) r
  rw [e]
  simp [List.append_assoc]

theorem ends_suffix {u v : Word} (h : (u ++ v) = [] ∨ EndsA (u ++ v)) :
    v = [] ∨ EndsA v := by
  rcases h with h | h
  · exact Or.inl (List.append_eq_nil_iff.mp h).2
  · cases v with
    | nil => exact Or.inl rfl
    | cons a vs =>
      right
      simp only [EndsA, List.getLast?_append, List.getLast?_cons, Option.or_some] at h ⊢
      simpa using h

-- A positive chunk of a source word has at most d b's.
theorem one_chunk {d m : Nat} {l v r : Word}
    (h : Allowed d m (l ++ v ++ r)) (ha : 0 < aCount v) :
    bCount v ≤ d * aCount v := by
  rcases h with h | ⟨_, hb⟩
  · have hh := congrArg aCount h
    simp only [a_append, a_marker] at hh
    omega
  · simp only [b_append] at hb
    have hd : d ≤ d * aCount v := by
      have hm := Nat.mul_le_mul_left d (show 1 ≤ aCount v by omega)
      simpa using hm
    omega

-- Prefix of a concatenation ending at an a, with no full marker inside.
theorem prefix_bound {d m : Nat} (xs : List Word)
    (hallow : ∀ w ∈ xs, Allowed d m w) (v r : Word)
    (heq : xs.flatten = v ++ r) (hend : v = [] ∨ EndsA v)
    (hn : NoMarker m v) : bCount v ≤ d * aCount v := by
  induction xs generalizing v r with
  | nil =>
    have hv : v = [] := by
      simp at heq
      exact heq.1
    subst v
    simp [aCount, bCount]
  | cons w ws ih =>
    have hw := hallow w (by simp)
    have ht : ∀ t ∈ ws, Allowed d m t := fun t h => hallow t (by simp [h])
    have hsplit : w ++ ws.flatten = v ++ r := by simpa using heq
    rcases List.append_eq_append_iff.mp hsplit with ⟨u, hv, hr⟩ | ⟨u, hwv, _⟩
    · subst v
      have hnv : NoMarker m u := noMarker_suffix hn
      have heu := ends_suffix hend
      have hwgood : 0 < aCount w ∧ bCount w ≤ d := by
        rcases hw with h | h
        · exfalso
          exact hn [] u (by simp [h])
        · exact h
      have hwb : bCount w ≤ d * aCount w := by
        have hd := Nat.mul_le_mul_left d (show 1 ≤ aCount w by omega)
        simp at hd
        omega
      have hub := ih ht u r hr heu hnv
      simp only [a_append, b_append, Nat.mul_add]
      omega
    · rcases hend with hv | hv
      · subst v; simp [aCount, bCount]
      · rw [hwv] at hw
        apply one_chunk (l := []) (r := u)
        · simpa using hw
        · exact ends_pos hv

-- General factor starts and ends at an a. Every intersecting chunk then
-- contains an a, or is a complete marker (forbidden by hn).
theorem factor_bound {d m : Nat} (xs : List Word)
    (hallow : ∀ w ∈ xs, Allowed d m w) (l v r : Word)
    (heq : xs.flatten = l ++ v ++ r) (hstart : StartsA v)
    (hend : EndsA v) (hn : NoMarker m v) : bCount v ≤ d * aCount v := by
  induction xs generalizing l v r with
  | nil =>
    have hv : v = [] := by
      simp at heq
      exact heq.2.1
    subst v
    simp [StartsA] at hstart
  | cons w ws ih =>
    have hw := hallow w (by simp)
    have ht : ∀ t ∈ ws, Allowed d m t := fun t h => hallow t (by simp [h])
    have hsplit : w ++ ws.flatten = l ++ (v ++ r) := by simpa [List.append_assoc] using heq
    rcases List.append_eq_append_iff.mp hsplit with ⟨u, _, hr⟩ | ⟨u, hwv, hr⟩
    · exact ih ht u v r (by simpa [List.append_assoc] using hr) hstart hend hn
    · have hsplit2 : u ++ ws.flatten = v ++ r := by exact hr.symm
      rcases List.append_eq_append_iff.mp hsplit2 with ⟨t, hv, htail⟩ | ⟨t, hu, _⟩
      · subst v
        have htailbound := prefix_bound ws ht t r htail (ends_suffix (Or.inr hend)) (noMarker_suffix hn)
        cases u with
        | nil => simpa using htailbound
        | cons a us =>
          have huStart : StartsA (a :: us) := by simpa [StartsA] using hstart
          have hwb : bCount (a :: us) ≤ d * aCount (a :: us) := by
            rw [hwv] at hw
            exact one_chunk (l := l) (r := []) (by simpa using hw) (starts_pos huStart)
          simp only [a_append, b_append, Nat.mul_add]
          omega
      · rw [hwv, hu] at hw
        exact one_chunk (l := l) (r := t) (by simpa [List.append_assoc] using hw) (starts_pos hstart)

-- Our explicit forbidden word: a(b^(d+1)a)^(d+1).
def pattern (g : Nat) : Nat → Word
  | 0 => [true]
  | n+1 => true :: (marker g ++ pattern g n)

@[simp] theorem pattern_starts (g n : Nat) : StartsA (pattern g n) := by
  cases n <;> rfl
@[simp] theorem pattern_ends (g n : Nat) : EndsA (pattern g n) := by
  induction n with
  | zero => rfl
  | succ n ih => simp [pattern, EndsA, List.getLast?_cons, List.getLast?_append, EndsA] at ih ⊢; simp [ih]
@[simp] theorem pattern_a (g n : Nat) : aCount (pattern g n) = n+1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [pattern, aCount, List.count_cons, List.count_append, beq_self_eq_true, ite_true]
    change aCount (marker g) + aCount (pattern g n) + 1 = n+1+1
    simp [ih]
@[simp] theorem pattern_b (g n : Nat) : bCount (pattern g n) = g*n := by
  induction n with
  | zero => simp [pattern, bCount]
  | succ n ih =>
    change (marker g ++ pattern g n).count false + 0 = g*(n+1)
    rw [List.count_append]
    change bCount (marker g) + bCount (pattern g n) + 0 = g*(n+1)
    simp [ih, Nat.mul_succ, Nat.add_comm]

-- A run of fewer than m b's followed by an a cannot create a new m-run.
theorem noMarker_cons_a {m : Nat} {s : Word} (hm : 0 < m)
    (hs : NoMarker m s) : NoMarker m (true :: s) := by
  intro l r e
  cases l with
  | nil =>
    obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show m ≠ 0 by omega)
    simp [marker, List.replicate_succ] at e
  | cons c l =>
    have he : s = l ++ marker m ++ r := by simpa using (List.cons.inj (by simpa using e)).2
    exact hs l r he

theorem noMarker_shortRun {g m : Nat} {s : Word}
    (hgm : g < m) (ha : StartsA s) (hs : NoMarker m s) :
    NoMarker m (marker g ++ s) := by
  intro l r e
  have e' : marker g ++ s = l ++ (marker m ++ r) := by simpa [List.append_assoc] using e
  rcases List.append_eq_append_iff.mp e' with ⟨u, _, hu⟩ | ⟨u, hg, hu⟩
  · exact hs u r (by simpa [List.append_assoc] using hu)
  · have hgu := congrArg List.length hg
    simp [marker] at hgu
    have hu' : u ++ s = marker m ++ r := hu.symm
    rcases List.append_eq_append_iff.mp hu' with ⟨t, hmt, hst⟩ | ⟨t, hut, _⟩
    · have hlen := congrArg List.length hmt
      simp [marker] at hlen
      have ht : t ≠ [] := by
        intro hh; subst t; simp at hlen; omega
      cases t with
      | nil => exact ht rfl
      | cons x t =>
        have hx : x ∈ marker m := by rw [hmt]; simp
        have hxfalse : x = false := by simpa [marker, List.mem_replicate] using (List.mem_replicate.mp hx).2
        subst x
        rw [hst] at ha
        simp [StartsA] at ha
    · have hlen := congrArg List.length hut
      simp [marker] at hlen
      omega

theorem pattern_noMarker {g m : Nat} (hgm : g < m) (n : Nat) :
    NoMarker m (pattern g n) := by
  induction n with
  | zero =>
    apply noMarker_cons_a (show 0 < m by omega)
    intro l r e
    have he := congrArg List.length e
    simp [marker] at he
    omega
  | succ n ih =>
    exact noMarker_cons_a (show 0 < m by omega)
      (noMarker_shortRun hgm (pattern_starts g n) ih)

-- Fully literal forbidden-factor theorem, independent of unique decoding.
theorem forbidden_pattern (d m : Nat) (hm : d+2 ≤ m)
    (xs : List Word) (hallow : ∀ w ∈ xs, Allowed d m w)
    (l r : Word) : xs.flatten ≠ l ++ pattern (d+1) (d+1) ++ r := by
  intro e
  have hb := factor_bound xs hallow l (pattern (d+1) (d+1)) r e
      (pattern_starts _ _) (pattern_ends _ _) (pattern_noMarker (show d+1 < m by omega) _)
  simp only [pattern_a, pattern_b] at hb
  simp only [Nat.mul_add, Nat.add_mul, Nat.mul_one, Nat.one_mul] at hb
  omega

#print axioms Agent59.factor_bound
#print axioms Agent59.pattern_noMarker
#print axioms Agent59.forbidden_pattern
end Agent59
