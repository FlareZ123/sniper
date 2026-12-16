import Std

/-! Abstract core of the exterior-only block grammar, earliest relaxed
mixed-close scheduler, and punctured-skeleton factorial saving.
The literal parking bridge and the counting of labeled partial injections
are proved in the accompanying manuscript, not assumed kernel checked here. -/
namespace ExteriorMask92

def Primitive (H : Nat → Int) (a b : Nat) : Prop :=
  a < b ∧ H a = H b ∧ ∀ t, a < t → t < b → H t < H a

theorem primitive_unique {H : Nat → Int} {a b c : Nat}
    (hb : Primitive H a b) (hc : Primitive H a c) : b = c := by
  rcases hb with ⟨hab, heq, hint⟩
  rcases hc with ⟨hac, heq', hint'⟩
  rcases Nat.lt_trichotomy b c with h | h | h
  · have := hint' b hab h
    omega
  · exact h
  · have := hint c hac h
    omega

theorem primitive_nested {H : Nat → Int} {a b c d : Nat}
    (hab : Primitive H a b) (hcd : Primitive H c d)
    (hac : a < c) (hcb : c < b) : d < b := by
  rcases hab with ⟨hab, habv, habi⟩
  rcases hcd with ⟨hcd, hcdv, hcdi⟩
  have h := habi c hac hcb
  rcases Nat.lt_trichotomy d b with hlt | he | hgt
  · exact hlt
  · subst d
    omega
  · have := hcdi b hcb hgt
    omega

/-- When all intervening events are exterior, `endpoint + time` is
constant. Subtracting the label gives the numerical H value. -/
theorem primitive_from_labels (label : Nat → Int) (disp : Nat → Int)
    (a b : Nat) (C : Int) (hab : a < b)
    (heq : label a = label b)
    (hin : ∀ t, a < t → t < b → label a < label t)
    (hrank : ∀ t, a ≤ t → t ≤ b → disp t + (t : Int) = C - label t) :
    Primitive (fun t => disp t + (t : Int)) a b := by
  refine ⟨hab, ?_, ?_⟩
  · change disp a + (a : Int) = disp b + (b : Int)
    rw [hrank a (by omega) (by omega), hrank b (by omega) (by omega), heq]
  · intro t h1 h2
    change disp t + (t : Int) < disp a + (a : Int)
    rw [hrank t (by omega) (by omega), hrank a (by omega) (by omega)]
    have := hin t h1 h2
    omega

/-- A temporal pair cannot straddle a lower-label event. -/
theorem lower_barrier {label : Nat → Nat} {a b j : Nat}
    (hpair : ∀ t, a < t → t < b → j < label t) :
    ∀ t, label t < j → ¬ (a < t ∧ t < b) := by
  intro t hl ht
  have := hpair t ht.1 ht.2
  omega

abbrev Pending := Nat → Prop

def Sub (P Q : Pending) : Prop := ∀ j, P j → Q j

def Top (P : Pending) (j : Nat) : Prop := P j ∧ ∀ k, P k → k ≤ j

def erase (P : Pending) (j : Nat) : Pending := fun k => P k ∧ k ≠ j

def add (P : Pending) (j : Nat) : Pending := fun k => P k ∨ k = j

inductive Relaxed (A : Pending) : Pending → Pending → Prop where
  | skip (P : Pending) : Relaxed A P P
  | close (P : Pending) (j : Nat) (h : Top P j) (ok : A j) :
      Relaxed A P (erase P j)

inductive Greedy (A : Pending) : Pending → Pending → Prop where
  | skip (P : Pending) (no : ∀ j, Top P j → ¬ A j) : Greedy A P P
  | close (P : Pending) (j : Nat) (h : Top P j) (ok : A j) :
      Greedy A P (erase P j)

theorem erase_sub (P : Pending) (j : Nat) : Sub (erase P j) P := by
  intro k hk
  exact hk.1

theorem add_sub {P Q : Pending} (h : Sub P Q) (j : Nat) :
    Sub (add P j) (add Q j) := by
  intro k hk
  rcases hk with h1 | h2
  · exact Or.inl (h k h1)
  · exact Or.inr h2

theorem legal_for_subset {P Q : Pending} {j : Nat} (h : Sub P Q)
    (legal : ∀ k, Q k → k < j) : ∀ k, P k → k < j := by
  intro k hk
  exact legal k (h k hk)

/-- At every internal slot the pending set of the earliest greedy schedule
is a subset of the pending set in every feasible relaxed schedule. This
is the step invariant; adding fixed exterior openings preserves it. -/
theorem greedy_sub {A P Q P' Q' : Pending} (hs : Sub P Q)
    (hg : Greedy A P P') (ha : Relaxed A Q Q') : Sub P' Q' := by
  cases hg with
  | skip no =>
    cases ha with
    | skip => exact hs
    | close j top ok =>
      intro k hk
      refine ⟨hs k hk, ?_⟩
      intro eq
      subst k
      exact no j ⟨hk, fun l hl => top.2 l (hs l hl)⟩ ok
  | close i topI okI =>
    cases ha with
    | skip =>
      intro k hk
      exact hs k hk.1
    | close j topJ okJ =>
      intro k hk
      refine ⟨hs k hk.1, ?_⟩
      intro eq
      subst k
      have hij : i ≤ j := topJ.2 i (hs i topI.1)
      have hji : j ≤ i := topI.2 j hk.1
      exact hk.2 (by omega)

/-- As time progresses in the descending-cap matching DP, every active row
remains active. Hence identities of existentially unrecorded active rows
can be exchanged without changing their future eligibility. -/
theorem active_remains {cap now later : Nat} (h : now ≤ cap)
    (hl : later ≤ now) : later ≤ cap := Nat.le_trans hl h

def rise (u : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => rise u k * (u+k+1)

def fact (n : Nat) : Nat := rise 0 n

theorem rise_mono {u v : Nat} (h : u ≤ v) (k : Nat) :
    rise u k ≤ rise v k := by
  induction k with
  | zero => simp [rise]
  | succ k ih =>
    simp only [rise]
    exact Nat.mul_le_mul ih (by omega)

theorem fact_split (u k : Nat) : fact (u+k) = fact u * rise u k := by
  induction k with
  | zero => simp [rise]
  | succ k ih =>
    change rise 0 (u+k+1) = fact u * rise u (k+1)
    simp only [rise]
    change fact (u+k) * (0+(u+k)+1) = fact u * (rise u k * (u+k+1))
    rw [ih]
    simp [Nat.mul_assoc]

theorem min_le_half (a b : Nat) : min a b ≤ (a+b)/2 := by
  omega

/-- Fixed-mask erasure saving, stated without division.  `t` is the number
of doubled labels with no exterior event; `a,b` are mixed labels' internal
parity counts. The capacity uses only one event of each of the `t` labels. -/
theorem erased_factorial_scaled (t a b : Nat) :
    rise (min a b) t * fact ((a+b)/2) ≤ fact ((2*t+a+b)/2) := by
  have h := rise_mono (min_le_half a b) t
  have h' := Nat.mul_le_mul_right (fact ((a+b)/2)) h
  have he : (2*t+a+b)/2 = (a+b)/2+t := by omega
  rw [he, fact_split]
  simpa [Nat.mul_comm] using h'

/-- Two-step geometric tail ratio: the numerator of the simplified
mask-count ratio is bounded by n(n+1) times its cancelled factor. -/
theorem mask_ratio_numerator (n k x R : Nat)
    (hk : k ≤ n) (hx : x + 2*R = n) :
    (k+x+R+2)*R ≤ n*(n+1) := by
  have ha : k+x+R+2 ≤ 2*(n+1) := by omega
  have hb : 2*R ≤ n := by omega
  calc
    (k+x+R+2)*R ≤ (2*(n+1))*R := Nat.mul_le_mul_right R ha
    _ = (n+1)*(2*R) := by ac_rfl
    _ ≤ (n+1)*n := Nat.mul_le_mul_left (n+1) hb
    _ = n*(n+1) := Nat.mul_comm ..

end ExteriorMask92

#print axioms ExteriorMask92.primitive_unique
#print axioms ExteriorMask92.primitive_nested
#print axioms ExteriorMask92.primitive_from_labels
#print axioms ExteriorMask92.lower_barrier
#print axioms ExteriorMask92.add_sub
#print axioms ExteriorMask92.legal_for_subset
#print axioms ExteriorMask92.greedy_sub
#print axioms ExteriorMask92.active_remains
#print axioms ExteriorMask92.rise_mono
#print axioms ExteriorMask92.fact_split
#print axioms ExteriorMask92.erased_factorial_scaled
#print axioms ExteriorMask92.mask_ratio_numerator
