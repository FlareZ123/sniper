import Std

namespace Agent14.RootedFormula

-- All sets are represented by their characteristic functions. The list count
-- is literal cardinality whenever the enumerating list has no duplicates.
def bit (b : Bool) : Nat := if b then 1 else 0

def count {V : Type} (s : V -> Bool) (xs : List V) : Nat :=
  (xs.map s).count true

@[simp] theorem count_nil {V : Type} (s : V -> Bool) : count s [] = 0 := rfl
@[simp] theorem count_cons {V : Type} (s : V -> Bool) (x : V) (xs : List V) :
    count s (x :: xs) = bit (s x) + count s xs := by
  cases h : s x <;> simp [count, bit, h, Nat.add_comm]

@[simp] theorem count_append {V : Type} (s : V -> Bool) (xs ys : List V) :
    count s (xs ++ ys) = count s xs + count s ys := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.add_assoc]

@[simp] theorem count_map {V W : Type} (s : W -> Bool) (f : V -> W) (xs : List V) :
    count s (xs.map f) = count (fun x => s (f x)) xs := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih]

theorem count_complement {V : Type} (s : V -> Bool) (xs : List V) :
    count s xs + count (fun x => !s x) xs = xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    cases h : s x <;> simp [h, bit] <;> omega

@[simp] theorem bit_false : bit false = 0 := rfl
@[simp] theorem bit_true : bit true = 1 := rfl

theorem bit_le_one (b : Bool) : bit b <= 1 := by cases b <;> decide

def Diss {V : Type} (F : V -> List V) (T : V -> Bool) : Prop :=
  ∀ x, T x = true -> count T (F x) <= 1

inductive Vertex (V : Type) where
  | old : V -> Vertex V
  | u | r | v
  deriving DecidableEq

open Vertex

def qNeighbors {V : Type} [DecidableEq V] (F : V -> List V) (a b : V) :
    Vertex V -> List (Vertex V)
  | old x => (F x).map old ++ (if x = a then [u] else if x = b then [v] else [])
  | u => [old a, r]
  | r => [u, v]
  | v => [r, old b]

def qVertices {V : Type} (xs : List V) : List (Vertex V) := xs.map old ++ [u,r,v]

def Restr {V : Type} (s : Vertex V -> Bool) : V -> Bool := fun x => s (old x)

def OmitOK {V : Type} [DecidableEq V] (F : V -> List V) (a b : V)
    (j : Nat) (s : Vertex V -> Bool) : Prop :=
  ∀ x, s x = true ->
    (if x = r then j else 2) <= count (fun y => !s y) (qNeighbors F a b x)

-- The degree assumptions are exactly those for a cubic graph with ab removed.
-- All old vertices have three neighbors in Q; u,r,v have two each.
theorem old_degree {V : Type} [DecidableEq V] (F : V -> List V) (a b : V)
    (hdeg : ∀ x, (F x).length = if x = a ∨ x = b then 2 else 3) (x : V) :
    (qNeighbors F a b (old x)).length = 3 := by
  by_cases ha : x = a
  · simp [qNeighbors, hdeg, ha]
  · by_cases hb : x = b
    · subst x
      simp [qNeighbors, hdeg, ha]
    · simp [qNeighbors, hdeg, ha, hb]

-- An omitted u or v is possible exactly when both its neighbors are selected.
theorem port_u {V : Type} [DecidableEq V] (F : V -> List V) (a b : V)
    (j : Nat) (s : Vertex V -> Bool) (h : OmitOK F a b j s) :
    s u = true -> s (old a) = false ∧ s r = false := by
  intro hu
  have h' := h u hu
  cases ha : s (old a) <;> cases hr : s r <;>
    simp [qNeighbors, ha, hr, bit] at h' ⊢

theorem port_v {V : Type} [DecidableEq V] (F : V -> List V) (a b : V)
    (j : Nat) (s : Vertex V -> Bool) (h : OmitOK F a b j s) :
    s v = true -> s (old b) = false ∧ s r = false := by
  intro hv
  have h' := h v hv
  cases hb : s (old b) <;> cases hr : s r <;>
    simp [qNeighbors, hb, hr, bit] at h' ⊢

theorem omitted_old_count {V : Type} [DecidableEq V] (F : V -> List V) (a b : V)
    (s : Vertex V -> Bool) (x : V)
    (hx : s (old x) = true)
    (hu : s u = true -> s (old a) = false ∧ s r = false)
    (hv : s v = true -> s (old b) = false ∧ s r = false) :
    count s (qNeighbors F a b (old x)) = count (Restr s) (F x) := by
  by_cases ha : x = a
  · have hu' : s u = false := by
      cases hsu : s u
      · rfl
      · have h := (hu hsu).1
        rw [ha] at hx
        simp [hx] at h
    simp [qNeighbors, ha, hu'] <;> rfl
  · by_cases hb : x = b
    · have hv' : s v = false := by
        cases hsv : s v
        · rfl
        · have h := (hv hsv).1
          rw [hb] at hx
          simp [hx] at h
      subst x
      simp [qNeighbors, ha, hv'] <;> rfl
    · simp [qNeighbors, ha, hb] <;> rfl

theorem valid_iff {V : Type} [DecidableEq V] (F : V -> List V) (a b : V)
    (hdeg : ∀ x, (F x).length = if x = a ∨ x = b then 2 else 3)
    (j : Nat) (hj : j <= 2) (s : Vertex V -> Bool) :
    OmitOK F a b j s ↔
      Diss F (Restr s) ∧
      (s u = true -> s (old a) = false ∧ s r = false) ∧
      (s v = true -> s (old b) = false ∧ s r = false) := by
  constructor
  · intro h
    have hu := port_u F a b j s h
    have hv := port_v F a b j s h
    refine ⟨?_, hu, hv⟩
    intro x hx
    have hx' : s (old x) = true := hx
    have h2 := h (old x) hx'
    have hc := count_complement s (qNeighbors F a b (old x))
    rw [old_degree F a b hdeg x, omitted_old_count F a b s x hx' hu hv] at hc
    simp at h2
    omega
  · rintro ⟨hd, hu, hv⟩
    intro x hx
    cases x with
    | old x =>
      have hc := count_complement s (qNeighbors F a b (old x))
      rw [old_degree F a b hdeg x, omitted_old_count F a b s x hx hu hv] at hc
      have hd' := hd x hx
      simp
      omega
    | u =>
      obtain ⟨ha, hr⟩ := hu hx
      simp [qNeighbors, ha, hr, bit]
    | v =>
      obtain ⟨hb, hr⟩ := hv hx
      simp [qNeighbors, hb, hr, bit]
    | r =>
      have hu' : s u = false := by
        cases hsu : s u
        · rfl
        · have h := (hu hsu).2
          simp [hx] at h
      have hv' : s v = false := by
        cases hsv : s v
        · rfl
        · have h := (hv hsv).2
          simp [hx] at h
      simpa [qNeighbors, hu', hv', bit] using hj

@[simp] theorem q_count {V : Type} (xs : List V) (s : Vertex V -> Bool) :
    count s (qVertices xs) = count (Restr s) xs + bit (s u) + bit (s r) + bit (s v) := by
  simp [qVertices, Nat.add_assoc] <;> rfl

def extend {V : Type} (T : V -> Bool) (U R W : Bool) : Vertex V -> Bool
  | old x => T x
  | u => U
  | r => R
  | v => W

@[simp] theorem restrict_extend {V : Type} (T : V -> Bool) (U R W : Bool) :
    Restr (extend T U R W) = T := rfl

-- Exact maximum omitted cardinality, including attainment, for arbitrary F.
-- The two maxima are given by their literal upper bounds and witnesses.
theorem exact_omitted {V : Type} [DecidableEq V] (F : V -> List V) (a b : V)
    (xs : List V)
    (hdeg : ∀ x, (F x).length = if x = a ∨ x = b then 2 else 3)
    (j : Nat) (hj : j <= 2) (A B : Nat)
    (hA : ∀ T, Diss F T -> count T xs <= A)
    (hB : ∀ T, Diss F T -> T a = false -> T b = false -> count T xs <= B)
    (Ta : V -> Bool) (haD : Diss F Ta) (haN : count Ta xs = A)
    (Tb : V -> Bool) (hbD : Diss F Tb) (hbN : count Tb xs = B)
    (hba : Tb a = false) (hbb : Tb b = false) :
    (∀ s, OmitOK F a b j s -> count s (qVertices xs) <= max (A+1) (B+2)) ∧
    (∃ s, OmitOK F a b j s ∧ count s (qVertices xs) = max (A+1) (B+2)) := by
  constructor
  · intro s hs
    obtain ⟨hd, hu, hv⟩ := (valid_iff F a b hdeg j hj s).mp hs
    have ha := hA (Restr s) hd
    have hl := Nat.le_max_left (A+1) (B+2)
    have hr := Nat.le_max_right (A+1) (B+2)
    rw [q_count]
    cases hU : s u <;> cases hR : s r <;> cases hV : s v <;>
      simp [hU, hR, hV, bit] at hu hv ⊢
    all_goals try omega
    have hb := hB (Restr s) hd hu hv
    omega
  · by_cases h : B+2 <= A+1
    · refine ⟨extend Ta false true false, ?_, ?_⟩
      · apply (valid_iff F a b hdeg j hj _).mpr
        exact ⟨haD, by simp [extend], by simp [extend]⟩
      · simp [q_count, extend, haN, Nat.max_eq_left h]
    · have h' : A+1 <= B+2 := by omega
      refine ⟨extend Tb true false true, ?_, ?_⟩
      · apply (valid_iff F a b hdeg j hj _).mpr
        exact ⟨hbD, by simp [extend, hba], by simp [extend, hbb]⟩
      · simp [q_count, extend, hbN, Nat.max_eq_right h']

-- Therefore the actual selected cardinality is n+3 minus that maximum.
theorem selected_complement {V : Type} (xs : List V) (s : Vertex V -> Bool) :
    count s (qVertices xs) + count (fun x => !s x) (qVertices xs) = xs.length + 3 := by
  simpa [qVertices] using count_complement s (qVertices xs)

theorem exact_selected {V : Type} [DecidableEq V] (F : V -> List V) (a b : V)
    (xs : List V)
    (hdeg : ∀ x, (F x).length = if x = a ∨ x = b then 2 else 3)
    (j : Nat) (hj : j <= 2) (A B : Nat)
    (hA : ∀ T, Diss F T -> count T xs <= A)
    (hB : ∀ T, Diss F T -> T a = false -> T b = false -> count T xs <= B)
    (Ta : V -> Bool) (haD : Diss F Ta) (haN : count Ta xs = A)
    (Tb : V -> Bool) (hbD : Diss F Tb) (hbN : count Tb xs = B)
    (hba : Tb a = false) (hbb : Tb b = false) :
    (∀ s, OmitOK F a b j s -> xs.length + 3 - max (A+1) (B+2) <=
      count (fun x => !s x) (qVertices xs)) ∧
    (∃ s, OmitOK F a b j s ∧ count (fun x => !s x) (qVertices xs) =
      xs.length + 3 - max (A+1) (B+2)) := by
  obtain ⟨hl, ⟨w, hw, hwn⟩⟩ := exact_omitted F a b xs hdeg j hj A B hA hB Ta haD haN Tb hbD hbN hba hbb
  constructor
  · intro s hs
    have h := hl s hs
    have hc := selected_complement xs s
    omega
  · refine ⟨w, hw, ?_⟩
    have hc := selected_complement xs w
    omega

theorem root_invariance {V : Type} [DecidableEq V] (F : V -> List V) (a b : V)
    (hdeg : ∀ x, (F x).length = if x = a ∨ x = b then 2 else 3)
    (j k : Nat) (hj : j <= 2) (hk : k <= 2) (s : Vertex V -> Bool) :
    OmitOK F a b j s ↔ OmitOK F a b k s := by
  rw [valid_iff F a b hdeg j hj, valid_iff F a b hdeg k hk]

theorem perfect_matching_defect_iff (m A B : Nat) (hA : m <= A) (hB : m <= B + 1) :
    m + 1 < 2*m+3-max (A+1) (B+2) ↔ A = m ∧ B + 1 = m := by
  have h1 := Nat.le_max_left (A+1) (B+2)
  have h2 := Nat.le_max_right (A+1) (B+2)
  by_cases h : A+1 <= B+2
  · rw [Nat.max_eq_right h]
    omega
  · rw [Nat.max_eq_left (by omega : B+2 <= A+1)]
    omega

#print axioms valid_iff
#print axioms exact_omitted
#print axioms selected_complement
#print axioms exact_selected
#print axioms root_invariance
#print axioms perfect_matching_defect_iff

end Agent14.RootedFormula
