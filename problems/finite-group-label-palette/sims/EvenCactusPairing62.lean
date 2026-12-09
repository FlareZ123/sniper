import Std.Tactic

namespace EvenCactusPairing62

-- Literal multigraph edge lists (loops contribute twice).
abbrev Edge := Nat × Nat

def indicator (v x : Nat) : Nat := if v = x then 1 else 0

def incid (v : Nat) (e : Edge) : Nat :=
  indicator v e.1 + indicator v e.2

def degree (E : List Edge) (v : Nat) : Nat :=
  (E.map (incid v)).sum

def weighted (V : List Nat) (B : Nat → Nat) (E : List Edge) : Nat :=
  (V.map (fun v => B v * degree E v)).sum

theorem sum_add (V : List Nat) (f g : Nat → Nat) :
    (V.map (fun v => f v + g v)).sum = (V.map f).sum + (V.map g).sum := by
  induction V with
  | nil => simp
  | cons v V ih => simp only [List.map_cons, List.sum_cons, ih]; omega

theorem indicator_zero (V : List Nat) (B : Nat → Nat) (x : Nat)
    (h : x ∉ V) : (V.map (fun v => B v * indicator v x)).sum = 0 := by
  induction V with
  | nil => simp
  | cons v V ih =>
    have hv : v ≠ x := by intro he; subst v; exact h (by simp)
    have ht : x ∉ V := by intro hm; exact h (by simp [hm])
    simp only [List.map_cons, List.sum_cons, ih ht]
    simp [indicator, hv]

theorem indicator_single (V : List Nat) (B : Nat → Nat) (x : Nat)
    (hn : V.Nodup) (hm : x ∈ V) :
    (V.map (fun v => B v * indicator v x)).sum = B x := by
  induction V with
  | nil => simp at hm
  | cons v V ih =>
    rw [List.nodup_cons] at hn
    by_cases h : v = x
    · subst v
      simp only [List.map_cons, List.sum_cons, indicator_zero V B x hn.1]
      simp [indicator]
    · have ht : x ∈ V := by simpa [List.mem_cons, Ne.symm h] using hm
      simp only [List.map_cons, List.sum_cons, ih hn.2 ht]
      simp [indicator, h]

theorem weighted_cons (V : List Nat) (B : Nat → Nat) (e : Edge) (E : List Edge)
    (hn : V.Nodup) (h1 : e.1 ∈ V) (h2 : e.2 ∈ V) :
    weighted V B (e :: E) = B e.1 + B e.2 + weighted V B E := by
  unfold weighted
  simp only [degree, List.map_cons, List.sum_cons, Nat.mul_add, incid]
  -- distribute the list sum over the two edge incidences and residual degrees
  rw [sum_add, sum_add, indicator_single V B e.1 hn h1, indicator_single V B e.2 hn h2]

theorem weighted_nil (V : List Nat) (B : Nat → Nat) : weighted V B [] = 0 := by
  induction V with
  | nil => rfl
  | cons v V ih =>
    unfold weighted at *
    simp only [List.map_cons, List.sum_cons, ih]
    simp [degree]

theorem weighted_handshake (V : List Nat) (B : Nat → Nat) (E : List Edge)
    (hn : V.Nodup) (he : ∀ e ∈ E, e.1 ∈ V ∧ e.2 ∈ V) :
    weighted V B E = (E.map (fun e => B e.1 + B e.2)).sum := by
  induction E with
  | nil => exact weighted_nil V B
  | cons e E ih =>
    have hh := he e (by simp)
    rw [weighted_cons V B e E hn hh.1 hh.2, ih (by
      intro f hf; exact he f (by simp [hf]))]
    rfl

theorem parity_sum (V : List Nat) (f g : Nat → Nat)
    (h : ∀ v ∈ V, f v % 2 = g v % 2) :
    (V.map f).sum % 2 = (V.map g).sum % 2 := by
  induction V with
  | nil => rfl
  | cons v V ih =>
    have hv := h v (by simp)
    have ht := ih (by intro w hw; exact h w (by simp [hw]))
    simp only [List.map_cons, List.sum_cons]
    omega

theorem even_sum {α : Type} (L : List α) (f : α → Nat)
    (h : ∀ a ∈ L, f a % 2 = 0) : (L.map f).sum % 2 = 0 := by
  induction L with
  | nil => rfl
  | cons a L ih =>
    have ha := h a (by simp)
    have ht := ih (by intro b hb; exact h b (by simp [hb]))
    simp only [List.map_cons, List.sum_cons]
    omega

-- If selected degrees realize the singleton/tight order parities, and
-- every selected edge joins equal B-values mod 2, the B-weighted order is even.
theorem weighted_tjoin (V : List Nat) (B w : Nat → Nat) (E : List Edge)
    (hn : V.Nodup) (he : ∀ e ∈ E, e.1 ∈ V ∧ e.2 ∈ V)
    (hd : ∀ v ∈ V, degree E v % 2 = w v % 2)
    (hb : ∀ e ∈ E, B e.1 % 2 = B e.2 % 2) :
    (V.map (fun v => B v * w v)).sum % 2 = 0 := by
  have hw : (V.map (fun v => B v * w v)).sum % 2 = weighted V B E % 2 := by
    unfold weighted
    apply parity_sum
    intro v hv
    rw [Nat.mul_mod, Nat.mul_mod (B v) (degree E v), hd v hv]
  rw [hw, weighted_handshake V B E hn he]
  have hs : ∀ e ∈ E, (B e.1 + B e.2) % 2 = 0 := by
    intro e hh
    have heq := hb e hh
    omega
  exact even_sum E (fun e => B e.1 + B e.2) hs

-- Cumulative package-order colors telescope along an arbitrary arc.
def arcOrder (start : Nat) : List Nat → Nat
  | [] => 0
  | x :: xs => (start + x) % 2 + arcOrder x xs

def terminal (start : Nat) : List Nat → Nat
  | [] => start
  | x :: xs => terminal x xs

theorem arc_order (start : Nat) (colors : List Nat) :
    arcOrder start colors % 2 = (start + terminal start colors) % 2 := by
  induction colors generalizing start with
  | nil => simp [arcOrder, terminal]; omega
  | cons x xs ih =>
    simp only [arcOrder, terminal]
    have h := ih x
    omega

-- Complementing the edge colors of a cycle preserves every package parity.
theorem complement_transition (x y : Nat) (hx : x ≤ 1) (hy : y ≤ 1) :
    ((1-x)+(1-y)) % 2 = (x+y) % 2 := by omega

-- Every even package split has the same two incident colors.
theorem even_package (x y : Nat) (hx : x ≤ 1) (hy : y ≤ 1)
    (h : (x+y) % 2 = 0) : x = y := by omega

-- Two opposite colors cut an odd-order arc.
theorem opposite_arc (start : Nat) (colors : List Nat)
    (h1 : start ≤ 1) (h2 : terminal start colors ≤ 1)
    (hne : start ≠ terminal start colors) : arcOrder start colors % 2 = 1 := by
  rw [arc_order]
  omega

-- For a middle-zero singleton, an inherited positive pair is impossible
-- if every off-cycle pair is negative. Otherwise a positive off-cycle
-- pair toggles the high bit, with no change in parity.
def spin (x y : Int) := x+y

theorem negative_pair_spin (x : Int) : spin x (-x) = 0 := by unfold spin; omega

theorem forced_middle (x : Int) (hx : x = 1 ∨ x = -1) :
    (spin x x) % 4 = 2 := by rcases hx with h|h <;> simp [spin,h]

theorem toggle_high (s : Int) : (s+4)%8 ≠ s%8 := by omega

theorem mixed_rigid (B C : Int) (hB : B = 0 ∨ B = 1)
    (hC : C = 0 ∨ C = 1) (hne : B ≠ C) (s : Int) :
    (4*B+s)%8 ≠ (4*C+s)%8 := by
  rcases hB with hB|hB <;> rcases hC with hC|hC <;> omega

-- If both roots have middle zero and all loops are negative, then
-- the positive nonloop count is even, since sum of their spins is
-- 2*positive-incidence sum and the latter has the parity of that count.
theorem even_positive_count (p A : Int) (h : (4*A-2*p)%4 = 0) : p%2 = 0 := by omega

theorem balanced_sign_groups (p q : Int) (hp : p%2 = 0) (hq : q%2 = 0) :
    2*(p/2+q/2)-(p+q) = 0 ∧
    2*(p/2+q-q/2)-(p+q) = 0 := by omega

-- Distinct root weights leave at least one valid endpoint for each
-- middle-zero rigid through branch, regardless of its uniform beta.
theorem distinct_root_route (wv wu w : Int) (h : wv ≠ wu) :
    wv ≠ w ∨ wu ≠ w := by by_cases h1 : wv = w <;> omega

#print axioms weighted_handshake
#print axioms weighted_tjoin
#print axioms arc_order
#print axioms complement_transition
#print axioms even_package
#print axioms opposite_arc
#print axioms negative_pair_spin
#print axioms forced_middle
#print axioms toggle_high
#print axioms mixed_rigid
#print axioms even_positive_count
#print axioms balanced_sign_groups
#print axioms distinct_root_route

end EvenCactusPairing62
