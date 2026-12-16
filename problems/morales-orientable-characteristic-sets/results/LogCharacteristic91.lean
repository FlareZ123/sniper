import Std
namespace LogCharacteristic91

/-- The private slack-variable coefficient pattern at a column in an interleaved cycle.
false = forward prefix, true = backward suffix. Each such pair labels two adjacent columns. -/
def slack (side : Bool) (i j : Nat) : Bool :=
  if side then decide (i ≤ j) else decide (j < i)

theorem distinct_column_signatures (k i l : Nat) (s t : Bool)
    (hi : i < k) (hl : l < k) (h : s ≠ t ∨ i ≠ l) :
    ∃ j, j < k ∧ slack s i j ≠ slack t l j := by
  cases s <;> cases t
  · have hn : i ≠ l := h.resolve_left (by simp)
    by_cases hlt : i < l
    · refine ⟨i, hi, ?_⟩
      simp [slack, hlt]
    · have hlt' : l < i := by omega
      refine ⟨l, hl, ?_⟩
      simp [slack, hlt']
  · refine ⟨k-1, by omega, ?_⟩
    have hp : ¬ k-1 < i := by omega
    have hs : l ≤ k-1 := by omega
    simp [slack, hp, hs]
  · refine ⟨k-1, by omega, ?_⟩
    have hp : ¬ k-1 < l := by omega
    have hs : i ≤ k-1 := by omega
    simp [slack, hp, hs]
  · have hn : i ≠ l := h.resolve_left (by simp)
    by_cases hlt : i < l
    · refine ⟨i, hi, ?_⟩
      have hn' : ¬ l ≤ i := by omega
      simp [slack, hn']
    · have hlt' : l < i := by omega
      refine ⟨l, hl, ?_⟩
      have hn' : ¬ i ≤ l := by omega
      simp [slack, hn']

/-- Opposite occurrences of slack edge i retain a differing coordinate after excluding i. -/
theorem opposite_slack_separated (k i : Nat) (hk : 2 ≤ k) (hi : i < k) :
    ∃ j, j < k ∧ j ≠ i ∧ (decide (j < i) : Bool) ≠ decide (i < j) := by
  by_cases h : i = 0
  · refine ⟨1, by omega, by omega, ?_⟩
    simp [h]
  · refine ⟨0, by omega, by omega, ?_⟩
    have hpos : 0 < i := by omega
    simp [hpos]

section Algebra
variable {G : Type} [Add G] [Zero G]
variable [Std.Associative (α := G) (· + ·)] [Std.Commutative (α := G) (· + ·)]
variable (zadd : ∀ a : G, 0 + a = a)
variable (cancel : ∀ a b c : G, a + c = b + c → a = b)

def nadd : Nat → G → G
  | 0, _ => 0
  | n+1, d => nadd n d + d

include zadd

theorem nadd_add (m n : Nat) (d : G) : nadd (m+n) d = nadd m d + nadd n d := by
  induction n with
  | zero =>
    simp only [Nat.add_zero, nadd]
    rw [show nadd m d + 0 = 0 + nadd m d from Std.Commutative.comm _ _]
    rw [zadd]
  | succ n ih =>
    rw [Nat.add_succ, nadd, ih, nadd]
    ac_rfl

theorem nadd_one (d : G) : nadd 1 d = d := by
  simp [nadd, zadd]

include cancel

/-- A balanced two-versus-two incidence equation propagates one doubling bit. -/
theorem even_step (b d y x : G) (n : Nat) (hy : y = b + nadd n d)
    (h : x + b = y + y) : x = b + nadd (2*n) d := by
  apply cancel _ _ b
  rw [h, hy, Nat.two_mul, nadd_add zadd]
  ac_rfl

/-- A balanced three-versus-three equation propagates doubling plus one. -/
theorem odd_step (b d a y x : G) (n : Nat) (ha : a = b+d) (hy : y = b + nadd n d)
    (h : x + b + b = y + y + a) : x = b + nadd (2*n+1) d := by
  apply cancel _ _ b
  apply cancel _ _ b
  rw [h, hy, ha, Nat.two_mul, nadd, nadd_add zadd]
  ac_rfl

/-- Binary value, starting from the leading 1. -/
def binValue : Nat → List Bool → Nat
  | n, [] => n
  | n, e::es => binValue (2*n + if e then 1 else 0) es

/-- Every arithmetic row of the gadget chain is the corresponding incidence equation. -/
def Chain (b a : G) : List Bool → List G → G → G → Prop
  | [], [], y, x => y = x
  | e::es, z::zs, y, x =>
    (if e then z+b+b=y+y+a else z+b=y+y) ∧ Chain b a es zs z x
  | _, _, _, _ => False

theorem chain_value (b d a : G) (es : List Bool) (zs : List G) (n : Nat) (y x : G)
    (ha : a = b+d) (hy : y = b+nadd n d)
    (h : Chain b a es zs y x) : x = b+nadd (binValue n es) d := by
  induction es generalizing zs n y with
  | nil =>
    cases zs with
    | nil =>
      simp [Chain] at h
      rw [← h, hy]
      rfl
    | cons z zs => simp [Chain] at h
  | cons e es ih =>
    cases zs with
    | nil => simp [Chain] at h
    | cons z zs =>
      cases e <;> simp [Chain] at h
      · have hz := even_step zadd cancel b d y z n hy h.1
        simpa [binValue] using ih zs (2*n) z hz h.2
      · have hz := odd_step zadd cancel b d a y z n ha hy h.1
        simpa [binValue] using ih zs (2*n+1) z hz h.2

/-- Closed final wire (x=b) forces N*d=0. -/
theorem closed_chain (b d a : G) (es : List Bool) (zs : List G)
    (ha : a = b+d) (h : Chain b a es zs a b) : nadd (binValue 1 es) d = 0 := by
  have hy : a = b + nadd 1 d := by rw [nadd_one zadd, ha]
  have hv := chain_value zadd cancel b d a es zs 1 a b ha hy h
  apply cancel _ _ b
  calc
    nadd (binValue 1 es) d + b = b+nadd (binValue 1 es) d := Std.Commutative.comm _ _
    _ = b := hv.symm
    _ = 0+b := (zadd b).symm
end Algebra

/-- Every zero bit uses k=2, every one bit k=3; each row uses 8k points. -/
def pointCost : List Bool → Nat
  | [] => 0
  | e::es => (if e then 24 else 16) + pointCost es

def ones : List Bool → Nat
  | [] => 0
  | e::es => (if e then 1 else 0) + ones es

theorem cost_formula (es : List Bool) : pointCost es = 16*es.length+8*ones es := by
  induction es with
  | nil => rfl
  | cons e es ih => cases e <;> simp [pointCost, ones, ih] <;> omega

#print axioms distinct_column_signatures
#print axioms opposite_slack_separated
#print axioms even_step
#print axioms odd_step
#print axioms chain_value
#print axioms closed_chain
#print axioms cost_formula
end LogCharacteristic91
