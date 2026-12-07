import Std

namespace CPControl35
abbrev Arc := Nat → Bool → Nat → Bool → Bool
abbrev Choice := Nat → Bool

def B (a : Arc) (x : Choice) (i j : Nat) : Bool :=
  a i (x i) j (!(x j))

def Oriented (a : Arc) (n : Nat) : Prop :=
  (∀ i < n, ∀ b c, a i b i c = false) ∧
  (∀ i < n, ∀ j < n, i ≠ j → ∀ b c, a i b j c = !(a j c i b))

def Balanced (a : Arc) (i j : Nat) : Prop :=
  ∀ b c, a i b j c = a i (!b) j (!c)

def Controls (a : Arc) (i j : Nat) : Prop :=
  ∀ b c, a i b j (!c) = false → a i (!b) j c = true → a i b j c = false

def LocatesSuffix (a : Arc) (n lo : Nat) (x : Choice) : Prop :=
  ∀ i j, lo ≤ i → i < j → j < n →
    ∃ k, lo ≤ k ∧ k < n ∧ B a x k i ≠ B a x k j

def setBit (x : Choice) (i : Nat) (b : Bool) : Choice :=
  fun k => if k = i then b else x k

@[simp] theorem setBit_eq (x : Choice) (i : Nat) (b : Bool) : setBit x i b i = b := by simp [setBit]
@[simp] theorem setBit_ne (x : Choice) (i k : Nat) (b : Bool) (h : k ≠ i) :
    setBit x i b k = x k := by simp [setBit, h]

def matrix (p q r s : Bool) (x y : Bool) : Bool :=
  if x then (if y then s else r) else (if y then q else p)

def MatBalanced (m : Bool → Bool → Bool) : Prop :=
  ∀ x y, m x y = m (!x) (!y)

def MatLeft (m : Bool → Bool → Bool) : Prop :=
  ∀ x y, m x (!y) = false → m (!x) y = true → m x y = false

def MatRight (m : Bool → Bool → Bool) : Prop :=
  ∀ x y, m x (!y) = false → m (!x) y = true → m x y = true

def PairBad (a : Arc) (x : Choice) (i j : Nat) : Prop :=
  B a x i j = false ∧ B a x j i = false

def SafePeel (a : Arc) (n i : Nat) : Prop :=
  (∀ j, i < j → j < n → Balanced a i j ∨ Controls a i j) ∧
  (∀ j k, i < j → i < k → j < n → k < n → j ≠ k → ∀ x : Choice,
    PairBad a (setBit x i false) i j → PairBad a (setBit x i true) i k →
    ¬ (B a x j k = true ∧ B a x k j = true))

def OrderedControl (a : Arc) (n : Nat) : Prop :=
  ∀ i < n, SafePeel a n i

theorem matrix_classification (p q r s : Bool) :
    let m := matrix p q r s
    (MatBalanced m ∧ MatLeft m ∧ MatRight m) ∨
    (¬ MatBalanced m ∧ ((MatLeft m ∧ ¬ MatRight m) ∨ (MatRight m ∧ ¬ MatLeft m))) := by
  cases p <;> cases q <;> cases r <;> cases s <;>
    simp [MatBalanced, MatLeft, MatRight, matrix, Bool.forall_bool]

theorem right_control_equiv (a : Arc) (n i j : Nat)
    (o : Oriented a n) (hi : i < n) (hj : j < n) (hne : i ≠ j) :
    MatRight (fun b c => a i b j c) ↔ Controls a j i := by
  constructor
  · intro h c b h1 h2
    have hne' := Ne.symm hne
    have q1 : a i b j (!c) = false := by rw [o.2 i hi j hj hne]; simp [h2]
    have q2 : a i (!b) j c = true := by rw [o.2 i hi j hj hne]; simp [h1]
    have q := h b c q1 q2
    rw [o.2 j hj i hi hne']; simp [q]
  · intro h b c h1 h2
    have hne' := Ne.symm hne
    have q1 : a j c i (!b) = false := by rw [o.2 j hj i hi hne']; simp [h2]
    have q2 : a j (!c) i b = true := by rw [o.2 j hj i hi hne']; simp [h1]
    have q := h c b q1 q2
    change a i b j c = true
    rw [o.2 i hi j hj hne]; simp [q]

theorem block_classification (a : Arc) (n i j : Nat)
    (o : Oriented a n) (hi : i < n) (hj : j < n) (hne : i ≠ j) :
    (Balanced a i j ∧ Controls a i j ∧ Controls a j i) ∨
    (¬ Balanced a i j ∧ ((Controls a i j ∧ ¬ Controls a j i) ∨
      (Controls a j i ∧ ¬ Controls a i j))) := by
  let m := matrix (a i false j false) (a i false j true) (a i true j false) (a i true j true)
  have he : m = (fun b c => a i b j c) := by
    funext b c
    cases b <;> cases c <;> rfl
  have h := matrix_classification (a i false j false) (a i false j true) (a i true j false) (a i true j true)
  change (MatBalanced m ∧ MatLeft m ∧ MatRight m) ∨
    (¬ MatBalanced m ∧ ((MatLeft m ∧ ¬ MatRight m) ∨ (MatRight m ∧ ¬ MatLeft m))) at h
  rw [he] at h
  change (Balanced a i j ∧ Controls a i j ∧ MatRight (fun b c => a i b j c)) ∨
    (¬ Balanced a i j ∧ ((Controls a i j ∧ ¬ MatRight (fun b c => a i b j c)) ∨
      (MatRight (fun b c => a i b j c) ∧ ¬ Controls a i j))) at h
  rwa [right_control_equiv a n i j o hi hj hne] at h

theorem balanced_cross (a : Arc) (n i j : Nat) (x : Choice)
    (o : Oriented a n) (hi : i < n) (hj : j < n) (hne : i ≠ j)
    (h : Balanced a i j) : B a x i j = !(B a x j i) := by
  unfold B
  rw [h (x i) (!(x j))]
  simp only [Bool.not_not]
  exact o.2 i hi j hj hne (!(x i)) (x j)

theorem collision_bad (a : Arc) (n i j : Nat) (x : Choice)
    (o : Oriented a n) (hi : i < n) (hj : j < n)
    (h : ∀ k, i ≤ k → k < n → B a x k i = B a x k j)
    (hij : i < j) : B a x i j = false ∧ B a x j i = false := by
  constructor
  · rw [← h i (by omega) hi]
    exact o.1 i hi _ _
  · rw [h j (by omega) hj]
    exact o.1 j hj _ _

theorem flip_control (a : Arc) (n i j : Nat) (x : Choice) (b : Bool)
    (o : Oriented a n) (hi : i < n) (hj : j < n) (hne : i ≠ j)
    (ctrl : Controls a i j)
    (h1 : B a (setBit x i b) i j = false)
    (h2 : B a (setBit x i b) j i = false) :
    B a (setBit x i (!b)) j i = true := by
  have hji : j ≠ i := Ne.symm hne
  have q1 : a i b j (!(x j)) = false := by simpa [B, hji] using h1
  have q2 : a j (x j) i (!b) = false := by simpa [B, hji] using h2
  have q3 : a i (!b) j (x j) = true := by rw [o.2 i hi j hj hne]; simp [q2]
  have q4 := ctrl b (x j) q1 q3
  simp [B, hji, o.2 j hj i hi hji, q4]

theorem choose_bit (a : Arc) (n i : Nat) (x : Choice)
    (o : Oriented a n) (safe : SafePeel a n i) (hi : i < n) :
    ∃ b : Bool, ∀ j, i < j → j < n →
      ∃ k, i ≤ k ∧ k < n ∧ B a (setBit x i b) k i ≠ B a (setBit x i b) k j := by
  classical
  apply Classical.byContradiction
  intro hn
  simp only [not_exists, Classical.not_forall, not_and, Classical.not_not] at hn
  obtain ⟨j, hij, hj, hjbad⟩ := hn false
  obtain ⟨k, hik, hk, hkbad⟩ := hn true
  have jbad := collision_bad a n i j (setBit x i false) o hi hj hjbad hij
  have kbad := collision_bad a n i k (setBit x i true) o hi hk hkbad hik
  have jnb : ¬ Balanced a i j := by
    intro h
    have hb := balanced_cross a n i j (setBit x i false) o hi hj (by omega) h
    simp [jbad.1, jbad.2] at hb
  have knb : ¬ Balanced a i k := by
    intro h
    have hb := balanced_cross a n i k (setBit x i true) o hi hk (by omega) h
    simp [kbad.1, kbad.2] at hb
  have jc := (safe.1 j hij hj).resolve_left jnb
  have kc := (safe.1 k hik hk).resolve_left knb
  have jgood : B a (setBit x i true) j i = true :=
    flip_control a n i j x false o hi hj (by omega) jc jbad.1 jbad.2
  have kgood : B a (setBit x i false) k i = true :=
    flip_control a n i k x true o hi hk (by omega) kc kbad.1 kbad.2
  have hjk : j ≠ k := by
    intro he
    subst k
    rw [kbad.2] at jgood
    contradiction
  have hki : k ≠ i := by omega
  have hji : j ≠ i := by omega
  have cross1 : B a x k j = true := by
    have h := hjbad k (by omega) hk
    rw [kgood] at h
    simpa [B, hki, hji] using h.symm
  have cross2 : B a x j k = true := by
    have h := hkbad j (by omega) hj
    rw [jgood] at h
    simpa [B, hji, hki] using h.symm
  exact safe.2 j k hij hik hj hk hjk x jbad kbad ⟨cross2, cross1⟩

theorem safe_from_balanced_neighbors (a : Arc) (n i : Nat)
    (o : Oriented a n) (hi : i < n)
    (hctrl : ∀ j, i < j → j < n → Balanced a i j ∨ Controls a i j)
    (hbal : ∀ j k, i < j → i < k → j < n → k < n → j ≠ k →
      ¬ Balanced a i j → ¬ Balanced a i k → Balanced a j k) :
    SafePeel a n i := by
  refine ⟨hctrl, ?_⟩
  intro j k hij hik hj hk hjk x jbad kbad hboth
  have jnb : ¬ Balanced a i j := by
    intro h
    have hb := balanced_cross a n i j (setBit x i false) o hi hj (by omega) h
    simp [jbad.1, jbad.2] at hb
  have knb : ¬ Balanced a i k := by
    intro h
    have hb := balanced_cross a n i k (setBit x i true) o hi hk (by omega) h
    simp [kbad.1, kbad.2] at hb
  have hb := balanced_cross a n j k x o hj hk hjk
    (hbal j k hij hik hj hk hjk jnb knb)
  simp [hboth.1, hboth.2] at hb

theorem extend_suffix (a : Arc) (n i : Nat) (x : Choice)
    (o : Oriented a n) (safe : SafePeel a n i) (hi : i < n)
    (h : LocatesSuffix a n (i+1) x) :
    ∃ y : Choice, LocatesSuffix a n i y := by
  obtain ⟨b, hb⟩ := choose_bit a n i x o safe hi
  refine ⟨setBit x i b, ?_⟩
  intro j k hj hjk hk
  by_cases he : j = i
  · subst j
    exact hb k hjk hk
  · have hj' : i+1 ≤ j := by omega
    obtain ⟨l, hl, hln, hsep⟩ := h j k hj' hjk hk
    refine ⟨l, by omega, hln, ?_⟩
    simpa [B, show l ≠ i by omega, he, show k ≠ i by omega] using hsep

theorem extend_core (a : Arc) (n cut : Nat) (o : Oriented a n)
    (hc : cut ≤ n) (safe : ∀ i < cut, SafePeel a n i)
    (core : ∃ x : Choice, LocatesSuffix a n cut x) :
    ∃ x : Choice, LocatesSuffix a n 0 x := by
  have h : ∀ m, m ≤ cut → ∃ x : Choice, LocatesSuffix a n (cut-m) x := by
    intro m
    induction m with
    | zero =>
      intro _
      simpa using core
    | succ m ih =>
      intro hm
      obtain ⟨x, hx⟩ := ih (by omega)
      have hn : cut-(m+1)+1 = cut-m := by omega
      have hx' : LocatesSuffix a n (cut-(m+1)+1) x := by simpa only [hn] using hx
      exact extend_suffix a n (cut-(m+1)) x o (safe _ (by omega)) (by omega) hx'
  simpa using h cut (Nat.le_refl cut)

theorem ordered_transversal (a : Arc) (n : Nat)
    (o : Oriented a n) (ord : OrderedControl a n) :
    ∃ x : Choice, LocatesSuffix a n 0 x := by
  apply extend_core a n n o (Nat.le_refl n) ord
  refine ⟨fun _ => false, ?_⟩
  intro i j hi hij hj
  omega

#print axioms matrix_classification
#print axioms block_classification
#print axioms balanced_cross
#print axioms collision_bad
#print axioms flip_control
#print axioms choose_bit
#print axioms safe_from_balanced_neighbors
#print axioms extend_suffix
#print axioms extend_core
#print axioms ordered_transversal
end CPControl35
