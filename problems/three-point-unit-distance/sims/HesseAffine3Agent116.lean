import Std.Tactic
inductive F3 where | z | o | t deriving DecidableEq, Repr
abbrev Pt := F3 × F3
def add3 : F3 → F3 → F3
  | .z, b => b
  | .o, .z => .o
  | .o, .o => .t
  | .o, .t => .z
  | .t, .z => .t
  | .t, .o => .z
  | .t, .t => .o
def neg3 : F3 → F3
  | .z => .z
  | .o => .t
  | .t => .o
def mul3 : F3 → F3 → F3
  | .z, _ => .z
  | .o, y => y
  | .t, .z => .z
  | .t, .o => .t
  | .t, .t => .o
def T (p : Pt) : Pt := (add3 p.1 .o, p.2)
def S (p : Pt) : Pt := (add3 p.1 p.2, p.2)
def C (p : Pt) : Pt := (neg3 p.1, p.2)
/-- W is parametrized by (a,b) and acts by (x,y) -> (x+a+by,y). -/
def WAct (a b : F3) (p : Pt) : Pt :=
  (add3 (add3 p.1 a) (mul3 b p.2), p.2)
theorem T3 : ∀ p : Pt, T (T (T p)) = p := by
  intro p; cases p with | mk x y => cases x <;> cases y <;> decide
theorem S3 : ∀ p : Pt, S (S (S p)) = p := by
  intro p; cases p with | mk x y => cases x <;> cases y <;> decide
theorem TS_commute : ∀ p : Pt, T (S p) = S (T p) := by
  intro p; cases p with | mk x y => cases x <;> cases y <;> decide
theorem C2 : ∀ p : Pt, C (C p) = p := by
  intro p; cases p with | mk x y => cases x <;> cases y <;> decide
theorem CTC : ∀ p : Pt, C (T (C p)) = T (T p) := by
  intro p; cases p with | mk x y => cases x <;> cases y <;> decide
theorem CSC : ∀ p : Pt, C (S (C p)) = S (S p) := by
  intro p; cases p with | mk x y => cases x <;> cases y <;> decide
theorem WAct_comp : ∀ a b c d p,
    WAct a b (WAct c d p) = WAct (add3 a c) (add3 b d) p := by
  intro a b c d p
  cases a <;> cases b <;> cases c <;> cases d <;>
  cases p with | mk x y => cases x <;> cases y <;> decide
theorem T_eq_WAct : ∀ p, T p = WAct .o .z p := by
  intro p; cases p with | mk x y => cases x <;> cases y <;> decide
theorem S_eq_WAct : ∀ p, S p = WAct .z .o p := by
  intro p; cases p with | mk x y => cases x <;> cases y <;> decide
theorem WAct_identity : ∀ p, WAct .z .z p = p := by
  intro p; cases p with | mk x y => cases x <;> cases y <;> decide
theorem WAct_inverse : ∀ a b p,
    WAct (neg3 a) (neg3 b) (WAct a b p) = p := by
  intro a b p; cases a <;> cases b <;>
  cases p with | mk x y => cases x <;> cases y <;> decide
theorem WAct_faithful : ∀ a b, (∀ p : Pt, WAct a b p = p) → a = .z ∧ b = .z := by
  intro a b h
  have h0 := h (.z,.z)
  have h1 := h (.z,.o)
  cases a <;> cases b <;> simp [WAct, mul3, add3] at h0 h1 ⊢
theorem WAct_preserves_row : ∀ a b x y,
    (WAct a b (x,y)).2 = y := by
  intro a b x y; cases a <;> cases b <;> cases x <;> cases y <;> decide
theorem every_row_is_one_W_orbit : ∀ x x' y,
    ∃ a b, WAct a b (x,y) = (x',y) := by
  intro x x' y
  refine ⟨add3 x' (neg3 x), .z, ?_⟩
  cases x <;> cases x' <;> cases y <;> decide
theorem C_conjugates_W_to_inverse : ∀ a b p,
    C (WAct a b (C p)) = WAct (neg3 a) (neg3 b) p := by
  intro a b p; cases a <;> cases b <;>
  cases p with | mk x y => cases x <;> cases y <;> decide
def detCLinear : F3 := mul3 (neg3 .o) .o
def detScalarInversion : F3 := mul3 (neg3 .o) (neg3 .o)
theorem detCLinear_is_minus_one : detCLinear = .t := by decide
theorem detScalarInversion_is_plus_one : detScalarInversion = .o := by decide
theorem C_fixed_iff : ∀ p : Pt, C p = p ↔ p.1 = .z := by
  intro p; cases p with | mk x y => cases x <;> cases y <;> decide
theorem fixed_transversal_exists : ∀ y : F3, ∃ p : Pt, p.2 = y ∧ C p = p := by
  intro y
  refine ⟨(.z,y), ?_⟩
  cases y <;> decide
theorem fixed_transversal_unique : ∀ y : F3, ∀ p q : Pt,
    p.2 = y → C p = p → q.2 = y → C q = q → p = q := by
  intro y p q hpy hpc hqy hqc
  have hp : p.1 = .z := (C_fixed_iff p).mp hpc
  have hq : q.1 = .z := (C_fixed_iff q).mp hqc
  cases p with | mk px py => cases q with | mk qx qy => simp_all
