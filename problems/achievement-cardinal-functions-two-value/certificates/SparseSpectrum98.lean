import Std

namespace SparseSpectrum98

/-- A nonempty mask fiber is either singleton or of size at least m. -/
def Allowed (m v : Nat) : Prop := v = 1 ∨ m ≤ v

theorem sum_ge_length (l : List Nat) (h : ∀ v ∈ l, 1 ≤ v) : l.length ≤ l.sum := by
  induction l with
  | nil => simp
  | cons a t ih =>
    have ha := h a (by simp)
    have ht := ih (fun v hv => h v (by simp [hv]))
    simp only [List.length_cons, List.sum_cons]
    omega

/-- A large component contributes its excess in addition to one per mask. -/
theorem sum_ge_length_excess (l : List Nat) (m : Nat)
    (h : ∀ v ∈ l, 1 ≤ v) (hex : ∃ v ∈ l, m ≤ v) :
    l.length + m ≤ l.sum + 1 := by
  induction l with
  | nil => simp at hex
  | cons a t ih =>
    have ha := h a (by simp)
    have ht : ∀ v ∈ t, 1 ≤ v := fun v hv => h v (by simp [hv])
    obtain ⟨v, hv, hm⟩ := hex
    simp only [List.mem_cons] at hv
    simp only [List.length_cons, List.sum_cons]
    rcases hv with rfl | hv
    · have hsum := sum_ge_length t ht
      omega
    · have he := ih ht ⟨v, hv, hm⟩
      omega

theorem all_ones_sum (l : List Nat) (h : ∀ v ∈ l, v = 1) : l.sum = l.length := by
  induction l with
  | nil => rfl
  | cons a t ih =>
    have ha := h a (by simp)
    have ht := ih (fun v hv => h v (by simp [hv]))
    simp [ha, ht, Nat.add_comm]

/-- More than d+1 occupied masks force every fiber to be singleton. -/
theorem high_singletons (l : List Nat) (m d : Nat) (hm : 1 ≤ m)
    (ha : ∀ v ∈ l, Allowed m v) (hlen : d + 2 ≤ l.length)
    (hs : l.sum ≤ m + d) : ∀ v ∈ l, v = 1 := by
  have hp : ∀ v ∈ l, 1 ≤ v := by
    intro v hv
    rcases ha v hv with h | h <;> omega
  intro v hv
  rcases ha v hv with he | he
  · exact he
  · have hh := sum_ge_length_excess l m hp ⟨v, hv, he⟩
    omega

/-- Exactly d+1 transported masks in a low fiber saturate the global bound. -/
theorem low_saturation (l : List Nat) (m d : Nat) (hd : 1 ≤ d)
    (hm : d + 1 < m) (ha : ∀ v ∈ l, Allowed m v)
    (hlen : l.length = d + 1) (hs : l.sum ≤ m + d)
    (htotal : Allowed m l.sum) : l.sum = m + d := by
  have hp : ∀ v ∈ l, 1 ≤ v := by
    intro v hv
    rcases ha v hv with h | h <;> omega
  by_cases hex : ∃ v ∈ l, m ≤ v
  · have hh := sum_ge_length_excess l m hp hex
    omega
  · have hone : ∀ v ∈ l, v = 1 := by
      intro v hv
      rcases ha v hv with h | h
      · exact h
      · exact False.elim (hex ⟨v, hv, h⟩)
    have hh := all_ones_sum l hone
    rcases htotal with h | h <;> omega

/-- At every occupied integer position, the number of zero and one rows sums to q.
    The transport axioms model a single signed atom flip on a bounded-below
    real-lattice component, with its integer positions shifted to Nat. -/
theorem no_two_sided_split (q d : Nat)
    (V : Nat → Prop) (z o : Nat → Nat)
    (hcount : ∀ n, V n → z n + o n = q)
    (hpos : ∀ n, V n → d+1 ≤ z n → V (n+1) ∧ z n ≤ o (n+1))
    (hneg : ∀ n, V n → d+1 ≤ o n → 0 < n ∧ V (n-1) ∧ o n ≤ z (n-1)) :
    ∀ n, V n → z n ≤ d ∨ o n ≤ d := by
  intro n
  induction n with
  | zero =>
    intro hv
    by_cases hz : z 0 ≤ d
    · exact Or.inl hz
    · by_cases ho : o 0 ≤ d
      · exact Or.inr ho
      · have hh := hneg 0 hv (by omega)
        omega
  | succ n ih =>
    intro hv
    by_cases hz : z (n+1) ≤ d
    · exact Or.inl hz
    · by_cases ho : o (n+1) ≤ d
      · exact Or.inr ho
      · have hn := hneg (n+1) hv (by omega)
        have hvn : V n := by simpa using hn.2.1
        have hzo : o (n+1) ≤ z n := by simpa using hn.2.2
        have hprev := ih hvn
        have hon : o n ≤ d := by
          rcases hprev with h | h
          · omega
          · exact h
        have hp := hpos n hvn (by omega)
        have hc := hcount n hvn
        have hc' := hcount (n+1) hv
        omega

/-- Number of bits equal to b on the old side of a row-wise pairing. -/
def oldCount (b : Bool) : List (Bool × Bool) → Nat
  | [] => 0
  | p :: t => (if p.1 = b then 1 else 0) + oldCount b t

def newCount (b : Bool) : List (Bool × Bool) → Nat
  | [] => 0
  | p :: t => (if p.2 = b then 1 else 0) + newCount b t

def changed : List (Bool × Bool) → Nat
  | [] => 0
  | p :: t => (if p.1 = p.2 then 0 else 1) + changed t

theorem old_partition (b : Bool) (l : List (Bool × Bool)) :
    oldCount b l + oldCount (!b) l = l.length := by
  induction l with
  | nil => rfl
  | cons p t ih =>
    obtain ⟨x,y⟩ := p
    cases b <;> cases x <;> simp [oldCount] at * <;> omega

theorem new_partition (b : Bool) (l : List (Bool × Bool)) :
    newCount b l + newCount (!b) l = l.length := by
  induction l with
  | nil => rfl
  | cons p t ih =>
    obtain ⟨x,y⟩ := p
    cases b <;> cases y <;> simp [newCount] at * <;> omega

theorem count_transfer (b : Bool) (l : List (Bool × Bool)) :
    oldCount b l ≤ newCount b l + changed l := by
  induction l with
  | nil => simp [oldCount, newCount, changed]
  | cons p t ih =>
    obtain ⟨x,y⟩ := p
    cases b <;> cases x <;> cases y <;> simp [oldCount, newCount, changed] at * <;> omega

/-- With at most d minority rows at each coordinate, changing at most d whole
    rows cannot reverse another coordinate's majority if q >= 3d+1. -/
theorem majority_stays (b : Bool) (l : List (Bool × Bool)) (d : Nat)
    (hq : 3*d+1 ≤ l.length)
    (hold : oldCount (!b) l ≤ d)
    (hchanged : changed l ≤ d)
    (hnew : newCount b l ≤ d ∨ newCount (!b) l ≤ d) :
    newCount (!b) l ≤ d := by
  have hp := old_partition b l
  have ht := count_transfer b l
  rcases hnew with h | h
  · omega
  · exact h

/-- The gap theorem's injective-tail contradiction has enough pair unions. -/
theorem pair_count_exceeds (m d q : Nat) (hd : 1 ≤ d)
    (hm : 3*d+1 ≤ m) (hq : m ≤ q) : m+d < q*(q-1)/2 := by
  have hq4 : 4 ≤ q := by omega
  have hmul : q*3 ≤ q*(q-1) := Nat.mul_le_mul_left q (by omega)
  omega

#print axioms high_singletons
#print axioms low_saturation
#print axioms no_two_sided_split
#print axioms majority_stays
#print axioms pair_count_exceeds

end SparseSpectrum98
