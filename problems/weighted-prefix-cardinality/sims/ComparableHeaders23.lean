import Std

namespace ComparableHeaders23

-- This lemma is the finite weighted-chain interval placement bridge. The
-- numerical bound on every chain is a separate analytic hypothesis.
theorem bounded_max_exists (P : Nat -> Prop) (cap : Nat) (hzero : P 0)
    (hcap : forall n, P n -> n <= cap) :
    Exists fun n => P n /\ forall m, P m -> m <= n := by
  induction cap with
  | zero => exact ⟨0, hzero, hcap⟩
  | succ cap ih =>
    by_cases h : P (cap+1)
    · exact ⟨cap+1, h, hcap⟩
    · apply ih
      intro n hn
      have hle := hcap n hn
      by_cases hnle : n <= cap
      · exact hnle
      · have he : n = cap+1 := by omega
        exact False.elim (h (he ▸ hn))

def Chain (R : X -> X -> Prop) (types : List X) (cs : List X) : Prop :=
  cs.Pairwise R /\ forall x, x ∈ cs -> x ∈ types

def Before (R : X -> X -> Prop) (types : List X) (cs : List X) (x : X) : Prop :=
  Chain R types cs /\ forall y, y ∈ cs -> R y x

def mass (w : X -> Nat) (cs : List X) : Nat := (cs.map w).sum

theorem mass_append (w : X -> Nat) (xs ys : List X) :
    mass w (xs ++ ys) = mass w xs + mass w ys := by
  simp [mass, List.sum_append]

theorem append_last {R : X -> X -> Prop} {types cs : List X} {x : X}
    (hx : x ∈ types) (hc : Before R types cs x) : Chain R types (cs ++ [x]) := by
  constructor
  · rw [List.pairwise_append]
    refine ⟨hc.1.1, by simp, ?_⟩
    intro u hu v hv
    simp at hv
    subst v
    exact hc.2 u hu
  · intro y hy
    simp at hy
    rcases hy with hy | rfl
    · exact hc.1.2 y hy
    · exact hx

theorem append_before {R : X -> X -> Prop} {types cs : List X} {x y : X}
    (trans : forall a b c, R a b -> R b c -> R a c)
    (hx : x ∈ types) (hxy : R x y) (hc : Before R types cs x) :
    Before R types (cs ++ [x]) y := by
  refine ⟨append_last hx hc, ?_⟩
  intro z hz
  simp at hz
  rcases hz with hz | rfl
  · exact trans z x y (hc.2 z hz) hxy
  · exact hxy

/-- Integer interval placement; rational widths can be multiplied by a common
    positive denominator before applying it. Starts and ends fit in [0, cap]. -/
theorem chain_interval_placement (R : X -> X -> Prop) (types : List X)
    (w : X -> Nat) (cap : Nat)
    (trans : forall a b c, R a b -> R b c -> R a c)
    (bound : forall cs, Chain R types cs -> mass w cs <= cap) :
    Exists fun start : X -> Nat =>
      (forall x, x ∈ types -> start x + w x <= cap) /\
      (forall x y, x ∈ types -> y ∈ types -> R x y -> start x + w x <= start y) := by
  classical
  let P (x : X) (n : Nat) : Prop := Exists fun cs => Before R types cs x /\ mass w cs = n
  have hz : forall x, P x 0 := by
    intro x
    exact ⟨[], by simp [Before, Chain], by simp [mass]⟩
  have hb : forall x n, P x n -> n <= cap := by
    intro x n hn
    obtain ⟨cs, hc, he⟩ := hn
    rw [← he]
    exact bound cs hc.1
  have hmax : forall x, Exists fun n => P x n /\ forall m, P x m -> m <= n := by
    intro x
    exact bounded_max_exists (P x) cap (hz x) (hb x)
  let start (x : X) : Nat := Classical.choose (hmax x)
  have hs : forall x, P x (start x) /\ forall m, P x m -> m <= start x := by
    intro x
    exact Classical.choose_spec (hmax x)
  refine ⟨start, ?_, ?_⟩
  · intro x hx
    obtain ⟨cs, hc, he⟩ := (hs x).1
    have H := bound (cs ++ [x]) (append_last hx hc)
    rw [mass_append, he] at H
    simpa [mass] using H
  · intro x y hx hy hxy
    obtain ⟨cs, hc, he⟩ := (hs x).1
    have hnew : P y (start x + w x) := by
      refine ⟨cs ++ [x], append_before trans hx hxy hc, ?_⟩
      rw [mass_append, he]
      simp [mass]
    exact (hs y).2 _ hnew

structure Key where
  a : Nat
  b : Nat
  serial : Nat
  deriving DecidableEq

def prec (x y : Key) : Prop :=
  x.a <= y.a /\ x.b <= y.b /\
  (x.a + x.b < y.a + y.b \/ (x.a = y.a /\ x.b = y.b /\ x.serial < y.serial))

theorem prec_trans (x y z : Key) (hxy : prec x y) (hyz : prec y z) : prec x z := by
  unfold prec at *
  rcases hxy with ⟨ha, hb, hc⟩
  rcases hyz with ⟨hd, he, hf⟩
  refine ⟨by omega, by omega, ?_⟩
  rcases hc with hc | ⟨h1,h2,h3⟩ <;> rcases hf with hf | ⟨h4,h5,h6⟩ <;> omega

def aCount (w : List Bool) : Nat := w.count true
def bCount (w : List Bool) : Nat := w.count false

theorem prefix_counts {u v : List Bool} (h : u <+: v) :
    aCount u <= aCount v /\ bCount u <= bCount v := by
  obtain ⟨z, rfl⟩ := h
  simp [aCount, bCount, List.count_append]

theorem counts_length (u : List Bool) : aCount u + bCount u = u.length := by
  induction u with
  | nil => decide
  | cons x xs ih =>
    cases x <;> simp [aCount, bCount] at * <;> omega

theorem key_comparable_of_prefix (x y : Key) (u v : List Bool)
    (hne : x ≠ y) (hx : aCount u = x.a /\ bCount u = x.b)
    (hy : aCount v = y.a /\ bCount v = y.b) (hp : u <+: v) :
    prec x y \/ prec y x := by
  have hc := prefix_counts hp
  have ha : x.a <= y.a := by omega
  have hb : x.b <= y.b := by omega
  by_cases hs : x.a + x.b < y.a + y.b
  · exact Or.inl ⟨ha,hb,Or.inl hs⟩
  · have ea : x.a = y.a := by omega
    have eb : x.b = y.b := by omega
    have ei : x.serial ≠ y.serial := by
      intro he
      apply hne
      cases x; cases y; simp_all
    by_cases hl : x.serial < y.serial
    · exact Or.inl ⟨ha,hb,Or.inr ⟨ea,eb,hl⟩⟩
    · exact Or.inr ⟨by omega,by omega,Or.inr ⟨ea.symm,eb.symm,by omega⟩⟩

/-- Literal codeword prefix conflicts can occur only between comparable keys;
    their headers would then have to be comparable as actual binary words. -/
theorem disjoint_groups (x y : Key) (u v hx hy : List Bool)
    (hne : x ≠ y) (hu : aCount u = x.a /\ bCount u = x.b)
    (hv : aCount v = y.a /\ bCount v = y.b)
    (hxu : hx <+: u) (hyv : hy <+: v)
    (sep : prec x y \/ prec y x -> Not (hx <+: hy) /\ Not (hy <+: hx)) :
    Not (u <+: v) := by
  intro h
  have hc := sep (key_comparable_of_prefix x y u v hne hu hv h)
  have h1 := hxu.trans h
  by_cases hh : hx.length <= hy.length
  · exact hc.1 (List.prefix_of_prefix_length_le h1 hyv hh)
  · exact hc.2 (List.prefix_of_prefix_length_le hyv h1 (by omega))

theorem same_type_no_proper_prefix (u v : List Bool)
    (ha : aCount u = aCount v) (hb : bCount u = bCount v) (hp : u <+: v) : u = v := by
  apply hp.eq_of_length
  have h1 := counts_length u
  have h2 := counts_length v
  omega

-- Generic exact integer split and scaled rational double-count budgets.
theorem split_mass (a e m : Nat) (h : e <= a) :
    (m * 2^e) * 2^(a-e) = m * 2^a := by
  have he : e + (a-e) = a := by omega
  rw [Nat.mul_assoc, ← Nat.pow_add, he]

theorem split_cost (m base s budget : Nat) (h : m * 2^s <= budget) :
    m * 2^(base+s) <= 2^base * budget := by
  rw [Nat.pow_add]
  calc
    m * (2^base * 2^s) = 2^base * (m * 2^s) := by ac_rfl
    _ <= 2^base * budget := Nat.mul_le_mul_left _ h

theorem sum_mono (xs : List X) (f g : X -> Nat)
    (h : forall x, x ∈ xs -> f x <= g x) :
    (xs.map f).sum <= (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    exact Nat.add_le_add (h x (by simp)) (ih fun y hy => h y (by simp [hy]))

theorem sum_add (xs : List X) (f g : X -> Nat) :
    (xs.map (fun x => f x + g x)).sum = (xs.map f).sum + (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons,List.sum_cons,ih]; omega

theorem sum_scale (xs : List X) (f : X -> Nat) (c : Nat) :
    (xs.map (fun x => c * f x)).sum = c * (xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.mul_add]

theorem sum_swap (xs : List X) (ys : List Y) (f : X -> Y -> Nat) :
    (xs.map (fun x => (ys.map (f x)).sum)).sum =
    (ys.map (fun y => (xs.map (fun x => f x y)).sum)).sum := by
  induction xs with
  | nil =>
    simp only [List.map_nil, List.sum_nil]
    induction ys with
    | nil => simp
    | cons y ys ih => simpa only [List.map_cons, List.sum_cons, List.map_nil, List.sum_nil, Nat.zero_add] using ih
  | cons x xs ih =>
    simp only [List.map_cons,List.sum_cons]
    rw [ih, sum_add]

/-- Each column is bounded by the same (scaled) discount budget. No finiteness
    of the universal lattice is assumed, only the finite active type lists. -/
theorem discounted_budget (xs : List X) (ys : List Y)
    (m : Y -> Nat) (charge : X -> Y -> Nat) (M : X -> Nat) (scale C : Nat)
    (row : forall x, x ∈ xs -> scale * M x <= (ys.map (fun y => charge x y * m y)).sum)
    (col : forall y, y ∈ ys -> (xs.map (fun x => charge x y)).sum <= C) :
    scale * (xs.map M).sum <= C * (ys.map m).sum := by
  rw [← sum_scale xs M scale]
  calc
    _ <= (xs.map (fun x => (ys.map (fun y => charge x y * m y)).sum)).sum := sum_mono _ _ _ row
    _ = (ys.map (fun y => (xs.map (fun x => charge x y * m y)).sum)).sum := sum_swap _ _ _
    _ <= (ys.map (fun y => C * m y)).sum := by
      apply sum_mono
      intro y hy
      have H : (xs.map (fun x => charge x y * m y)).sum = m y * (xs.map (fun x => charge x y)).sum := by
        rw [← sum_scale xs (fun x => charge x y) (m y)]
        simp only [Nat.mul_comm (charge _ _) (m y)]
      rw [H, Nat.mul_comm C]
      exact Nat.mul_le_mul_left _ (col y hy)
    _ = _ := sum_scale _ _ _

-- Dyadic cells in an integer-scaled unit interval. A width 2*q contains
-- an aligned cell of width q, regardless of its starting coordinate.
theorem aligned_cell (s q : Nat) (hq : 0 < q) :
    Exists fun j => s <= j*q /\ j*q+q <= s+2*q := by
  have he := Nat.div_add_mod s q
  have hr := Nat.mod_lt s hq
  refine ⟨s/q+1, ?_, ?_⟩
  all_goals rw [Nat.add_mul, Nat.one_mul, Nat.mul_comm (s/q) q]
  all_goals omega

def bits : List Bool -> Nat
  | [] => 0
  | b::w => (if b then 2^w.length else 0) + bits w

theorem bits_lt (w : List Bool) : bits w < 2^w.length := by
  induction w with
  | nil => decide
  | cons b w ih =>
    simp only [bits,List.length_cons,Nat.pow_succ]
    cases b <;> simp <;> omega

theorem bits_append (u v : List Bool) :
    bits (u++v) = bits u * 2^v.length + bits v := by
  induction u with
  | nil => simp [bits]
  | cons b u ih =>
    simp only [List.cons_append,bits,List.length_append,ih,Nat.pow_add,Nat.add_mul]
    cases b <;> simp <;> omega

def cylLo (K : Nat) (u : List Bool) : Nat := bits u * 2^(K-u.length)
def cylHi (K : Nat) (u : List Bool) : Nat := (bits u+1) * 2^(K-u.length)

theorem cylinder_nesting (K : Nat) (u v : List Bool) (hp : u <+: v)
    (hv : v.length <= K) : cylLo K u <= cylLo K v /\ cylHi K v <= cylHi K u := by
  obtain ⟨w,rfl⟩ := hp
  have hlen : u.length+w.length <= K := by simpa using hv
  have he : K-u.length = w.length+(K-(u.length+w.length)) := by omega
  have hbits := bits_lt w
  unfold cylLo cylHi
  simp only [List.length_append,bits_append,he,Nat.pow_add]
  constructor
  · rw [← Nat.mul_assoc]
    apply Nat.mul_le_mul_right
    omega
  · rw [← Nat.mul_assoc]
    apply Nat.mul_le_mul_right
    rw [Nat.add_mul, Nat.one_mul]
    omega

theorem cylinder_disjoint_no_prefix (K : Nat) (u v : List Bool)
    (hu : u.length <= K) (hv : v.length <= K)
    (hd : cylHi K u <= cylLo K v) : Not (u <+: v) /\ Not (v <+: u) := by
  have hpos : forall w : List Bool, cylLo K w < cylHi K w := by
    intro w
    unfold cylLo cylHi
    rw [Nat.add_mul, Nat.one_mul]
    have hp : 0 < 2^(K-w.length) := Nat.pow_pos (by decide)
    omega
  constructor
  · intro hp
    have H := (cylinder_nesting K u v hp hv).2
    have P := hpos v
    omega
  · intro hp
    have H := (cylinder_nesting K v u hp hu).1
    have P := hpos u
    omega

#print axioms chain_interval_placement
#print axioms prec_trans
#print axioms key_comparable_of_prefix
#print axioms disjoint_groups
#print axioms same_type_no_proper_prefix
#print axioms split_mass
#print axioms split_cost
#print axioms discounted_budget
#print axioms aligned_cell
#print axioms cylinder_nesting
#print axioms cylinder_disjoint_no_prefix
end ComparableHeaders23
