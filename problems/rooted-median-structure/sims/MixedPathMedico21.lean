import Std

namespace MixedPathMedico21

/-! Boolean coordinate statements underlying the local obstruction. -/
abbrev Bits (α : Type) := α → Bool

def incl {α : Type} (p q : Bits α) : Prop := ∀ i, p i = true → q i = true

def union {α : Type} (p q : Bits α) : Bits α := fun i => p i || q i

def inter {α : Type} (p q : Bits α) : Bits α := fun i => p i && q i

def singleton {α : Type} [DecidableEq α] (a : α) : Bits α := fun i => decide (i = a)

def pair {α : Type} [DecidableEq α] (a b : α) : Bits α := union (singleton a) (singleton b)

def passes {α : Type} (p : Bits α) (a b : α) : Prop := p a = true → p b = true

def interior {α : Type} (p : Bits α) : Prop := (∃ i, p i = true) ∧ (∃ i, p i = false)

theorem choose_away_two {α : Type} [DecidableEq α] (x y z a c : α)
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z) :
    ∃ e, (e = x ∨ e = y ∨ e = z) ∧ e ≠ a ∧ e ≠ c := by
  by_cases hx : x = a ∨ x = c
  · by_cases hy : y = a ∨ y = c
    · refine ⟨z, Or.inr (Or.inr rfl), ?_, ?_⟩
      · intro hza
        rcases hx with hxa | hxc <;> rcases hy with hya | hyc
        · exact hxy (hxa.trans hya.symm)
        · exact hxz (hxa.trans hza.symm)
        · exact hyz (hya.trans hza.symm)
        · exact hxy (hxc.trans hyc.symm)
      · intro hzc
        rcases hx with hxa | hxc <;> rcases hy with hya | hyc
        · exact hxy (hxa.trans hya.symm)
        · exact hyz (hyc.trans hzc.symm)
        · exact hxz (hxc.trans hzc.symm)
        · exact hxy (hxc.trans hyc.symm)
    · exact ⟨y, Or.inr (Or.inl rfl), fun h => hy (Or.inl h), fun h => hy (Or.inr h)⟩
  · exact ⟨x, Or.inl rfl, fun h => hx (Or.inl h), fun h => hx (Or.inr h)⟩

/- Two bottom-anchored rank-two failing clamps each forbid exactly one singleton.
   If all four available singleton supports are in the base lattice, a third
   coordinate prevents these two failures from excluding every proper ideal. -/
theorem two_bottom_pairs_not_enough {α : Type} [DecidableEq α]
    (H : Bits α → Prop) (a b c d x y z : α)
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z)
    (ha : H (singleton a)) (hb : H (singleton b))
    (hc : H (singleton c)) (hd : H (singleton d))
    (hu : ∀ p q, H p → H q → H (union p q)) :
    ∃ p, H p ∧ interior p ∧ passes p a b ∧ passes p c d := by
  classical
  let p := union (pair a b) (pair c d)
  have hp : H p := hu _ _ (hu _ _ ha hb) (hu _ _ hc hd)
  by_cases hfull : ∀ i, p i = true
  · obtain ⟨e, he, hea, hec⟩ := choose_away_two x y z a c hxy hxz hyz
    have hes : H (singleton e) := by
      have hh := hfull e
      simp [p, pair, union, singleton] at hh
      rcases hh with (h | h) | (h | h) <;> subst e <;> assumption
    refine ⟨singleton e, hes, ⟨⟨e, by simp [singleton]⟩, ?_⟩, ?_, ?_⟩
    · by_cases h : x = e
      · have hye : y ≠ e := fun he => hxy (h.trans he.symm)
        exact ⟨y, by simp [singleton, hye]⟩
      · exact ⟨x, by simp [singleton, h]⟩
    · simp [passes, singleton, Ne.symm hea]
    · simp [passes, singleton, Ne.symm hec]
  · have hh : ∃ i, p i = false := by
      apply Classical.byContradiction
      intro hn
      apply hfull
      intro i
      cases hi : p i
      · exact False.elim (hn ⟨i, hi⟩)
      · rfl
    exact ⟨p, hp, ⟨⟨a, by simp [p, pair, union, singleton]⟩, hh⟩,
      by simp [passes, p, pair, union, singleton],
      by simp [passes, p, pair, union, singleton]⟩

/- A leading light coordinate can be bypassed by two different atom ideals.
   Intersect the actual upper fiber endpoint with the two prefix-extended atoms. -/
theorem intersect_prefix_atom {α : Type} [DecidableEq α]
    (H : Bits α → Prop) (pref u : Bits α) (a : α)
    (hu : H u) (ha : H (union pref (singleton a)))
    (hcl : ∀ p q, H p → H q → H (inter p q))
    (hdisj : ∀ i, pref i = true → u i = false) (hbit : u a = true) :
    H (singleton a) := by
  have heq : inter u (union pref (singleton a)) = singleton a := by
    funext i
    by_cases h : i = a
    · subst i; simp [inter, union, singleton, hbit]
    · cases hpi : pref i
      · simp [inter, union, singleton, h, hpi]
      · have hui := hdisj i hpi
        simp [inter, union, singleton, h, hpi, hui]
  rw [← heq]
  exact hcl _ _ hu ha

theorem distinct_singletons {α : Type} [DecidableEq α] (a b : α) (h : a ≠ b) :
    singleton a ≠ singleton b := by
  intro heq
  have hh := congrFun heq a
  simp [singleton, h] at hh

theorem light_bypass_two_atoms {α : Type} [DecidableEq α]
    (H : Bits α → Prop) (pref u : Bits α) (a b light : α)
    (hu : H u) (ha : H (union pref (singleton a)))
    (hb : H (union pref (singleton b)))
    (hcl : ∀ p q, H p → H q → H (inter p q))
    (hdisj : ∀ i, pref i = true → u i = false)
    (hua : u a = true) (hub : u b = true)
    (hab : a ≠ b) (hal : a ≠ light) (hbl : b ≠ light) :
    H (singleton a) ∧ H (singleton b) ∧
    singleton a ≠ singleton b ∧ singleton a ≠ singleton light ∧
    singleton b ≠ singleton light :=
  ⟨intersect_prefix_atom H pref u a hu ha hcl hdisj hua,
   intersect_prefix_atom H pref u b hu hb hcl hdisj hub,
   distinct_singletons a b hab, distinct_singletons a light hal,
   distinct_singletons b light hbl⟩

/- If every vertex of a monotone chain is comparable to every other, a chain
   through a point incomparable to a cut cannot contain the cut at its rank. -/
theorem incomparable_cut_alternate {α : Type} (p cut : Bits α)
    (chain : Nat → Bits α) (j r : Nat)
    (hmono : ∀ a b, a ≤ b → incl (chain a) (chain b))
    (hp : chain j = p) (hpc : ¬ incl p cut) (hcp : ¬ incl cut p) :
    chain r ≠ cut := by
  intro heq
  by_cases h : j ≤ r
  · apply hpc; rw [← hp, ← heq]; exact hmono j r h
  · apply hcp; rw [← hp, ← heq]; exact hmono r j (by omega)

structure Fiber where
  free : Nat
  selected : Nat
  left : Bool
  right : Bool
  deriving Repr

def both (q : Fiber) : Bool := q.left && q.right

def fullSelected (h : Nat) (q : Fiber) : Bool := both q && decide (q.selected = h)

def excess (q : Fiber) : Nat := q.free - 2 * q.selected

def E (fs : List Fiber) : Nat := (fs.map excess).sum

def L (fs : List Fiber) : Nat := fs.countP Fiber.left

def R (fs : List Fiber) : Nat := fs.countP Fiber.right

def B (fs : List Fiber) : Nat := fs.countP both

def T (h : Nat) (fs : List Fiber) : Nat := fs.countP (fullSelected h)

theorem count_overlap (fs : List Fiber) : L fs + R fs ≤ fs.length + B fs := by
  induction fs with
  | nil => simp [L, R, B]
  | cons q qs ih =>
    cases hl : q.left <;> cases hr : q.right <;>
      simp [L, R, B, both, hl, hr] at * <;> omega

theorem count_ports (fs : List Fiber) : L fs ≤ fs.length ∧ R fs ≤ fs.length := by
  induction fs with
  | nil => simp [L, R]
  | cons q qs ih =>
    cases hl : q.left <;> cases hr : q.right <;>
      simp [L, R, hl, hr] at * <;> omega

theorem excess_sum_identity (fs : List Fiber)
    (hn : ∀ q ∈ fs, 2 * q.selected ≤ q.free) :
    (fs.map Fiber.free).sum = 2 * (fs.map Fiber.selected).sum + E fs := by
  induction fs with
  | nil => simp [E]
  | cons q qs ih =>
    have hq := hn q (by simp)
    have hqs : ∀ r ∈ qs, 2*r.selected ≤ r.free := by
      intro r hr; exact hn r (by simp [hr])
    have hi := ih hqs
    simp [E, excess] at *
    omega

/- At most two fully selected fibers can be selected in all heavy blocks;
   every other both-crossing fiber has at least one unit of excess. -/
theorem both_excess_general (fs : List Fiber) (h W : Nat)
    (hW : 2*h ≤ W)
    (hlocal : ∀ q ∈ fs, q.selected ≤ h ∧ (both q = true → q.free = W)) :
    B fs ≤ E fs + T h fs := by
  induction fs with
  | nil => simp [B, E, T]
  | cons q qs ih =>
    have hq := hlocal q (by simp)
    have hqs : ∀ r ∈ qs, r.selected ≤ h ∧ (both r = true → r.free = W) := by
      intro r hr; exact hlocal r (by simp [hr])
    have hi := ih hqs
    cases hb : both q
    · simp [B, E, T, fullSelected, hb] at *
      omega
    · have hfree := hq.2 hb
      by_cases hs : q.selected = h
      · simp [B, E, T, fullSelected, hb, hs] at *
        omega
      · have he : 1 ≤ excess q := by unfold excess; omega
        simp [B, E, T, fullSelected, hb, hs] at *
        omega

theorem both_excess_wide (fs : List Fiber) (h W : Nat)
    (hW : 2*h < W)
    (hlocal : ∀ q ∈ fs, q.selected ≤ h ∧ (both q = true → q.free = W)) :
    B fs ≤ E fs := by
  induction fs with
  | nil => simp [B, E]
  | cons q qs ih =>
    have hq := hlocal q (by simp)
    have hqs : ∀ r ∈ qs, r.selected ≤ h ∧ (both r = true → r.free = W) := by
      intro r hr; exact hlocal r (by simp [hr])
    have hi := ih hqs
    cases hb : both q
    · simp [B, E, hb] at *; omega
    · have hfree := hq.2 hb
      have he : 1 ≤ excess q := by unfold excess; omega
      simp [B, E, hb] at *; omega

/- The complete local port inequality.  Side conditions hsL/hsR are exactly
   the two-bottom-pair obstruction or light-bypass surplus lemma. -/
theorem local_port_bound (n E B L R a b delta : Nat)
    (hn : 2 ≤ n) (hL : L ≤ n) (hR : R ≤ n)
    (hLR : L + R ≤ n + B)
    (ha : 1 ≤ a ∧ a ≤ 2) (hb : 1 ≤ b ∧ b ≤ 2)
    (hE : B ≤ E + 2)
    (hwide : a = 1 ∨ b = 1 → B ≤ E)
    (hsL : a = 1 → L = n → 1 ≤ E + delta)
    (hsR : b = 1 → R = n → 1 ≤ E + delta) :
    (L-a) + (R-b) ≤ n-2 + E + delta := by
  by_cases hLa : L ≤ a
  · by_cases hRb : R ≤ b
    · omega
    · by_cases hb1 : b = 1
      · by_cases hRn : R = n
        · have hh := hsR hb1 hRn; omega
        · omega
      · omega
  · by_cases hRb : R ≤ b
    · by_cases ha1 : a = 1
      · by_cases hLn : L = n
        · have hh := hsL ha1 hLn; omega
        · omega
      · omega
    · by_cases h1 : a = 1 ∨ b = 1
      · have hh := hwide h1; omega
      · omega

theorem local_heavy_piece (h f n E B L R a b delta : Nat)
    (hf : f = 4*h+E) (hn : 2 ≤ n) (hL : L ≤ n) (hR : R ≤ n)
    (hLR : L+R ≤ n+B) (ha : 1 ≤ a ∧ a ≤ 2) (hb : 1 ≤ b ∧ b ≤ 2)
    (hE : B ≤ E+2) (hwide : a = 1 ∨ b = 1 → B ≤ E)
    (hsL : a = 1 → L = n → 1 ≤ E+delta)
    (hsR : b = 1 → R = n → 1 ≤ E+delta) :
    4*h+2+(L-a)+(R-b) ≤ f+n+delta := by
  have hh := local_port_bound n E B L R a b delta hn hL hR hLR ha hb hE hwide hsL hsR
  omega

theorem light_piece (n f L R : Nat) (hf : n ≤ f) (hL : L ≤ n) (hR : R ≤ n) :
    L + R ≤ f + n := by omega

/- Each boundary may save at most its smaller cap after local penalties. -/
theorem cut_saving (t a b : Nat) : t ≤ min a b + (t-a) + (t-b) := by omega

theorem global_count (g J R M cuts out delta localSum penalty : Nat)
    (hloc : 4*g+2*J+penalty ≤ localSum+delta)
    (hcuts : cuts ≤ 2*(J-R)-M+penalty)
    (hdecomp : localSum ≤ out+cuts)
    (hJR : R ≤ J) (hM : M ≤ 2*(J-R)) :
    4*g+2*R+M ≤ out+delta := by omega

theorem gap_charge (g c a b R M nonserial out delta base base0 : Nat)
    (hb : a+b+c = g) (hRc : R ≤ c)
    (hgaps : b+2*(c-R) ≤ M+nonserial)
    (hbase : base0+nonserial+delta ≤ base)
    (hout : 4*g+2*R+M ≤ out+delta) :
    base0+5*g+c-a ≤ base+out := by omega

theorem construction_count (g c a joins : Nat)
    (hc : c ≤ g) (ha : a ≤ g-c) (hj : joins = g-c+a) :
    6*g-joins = 5*g+c-a := by omega

#print axioms choose_away_two
#print axioms two_bottom_pairs_not_enough
#print axioms light_bypass_two_atoms
#print axioms incomparable_cut_alternate
#print axioms count_overlap
#print axioms count_ports
#print axioms excess_sum_identity
#print axioms both_excess_general
#print axioms both_excess_wide
#print axioms local_port_bound
#print axioms local_heavy_piece
#print axioms light_piece
#print axioms cut_saving
#print axioms global_count
#print axioms gap_charge
#print axioms construction_count

end MixedPathMedico21
