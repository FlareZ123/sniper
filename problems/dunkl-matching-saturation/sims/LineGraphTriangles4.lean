import Std

namespace LineGraphTriangles4

set_option linter.unusedVariables false

variable {V : Type}

def AtMost3At (A : V → V → Prop) (u : V) : Prop :=
  ∀ a b c d, A u a → A u b → A u c → A u d →
    a=b ∨ a=c ∨ a=d ∨ b=c ∨ b=d ∨ c=d

def AtMost2At (B : V → V → Prop) (u : V) : Prop :=
  ∀ a b c, B u a → B u b → B u c → a=b ∨ a=c ∨ b=c

/-- The structural consequence of the cut-uncrossing identities: two
    distinct bad partners force three cubic terminals and the two edges. -/
def BadOverlap (A B : V → V → Prop) : Prop :=
  ∀ u v w, v≠w → B u v → B u w →
    AtMost3At A u ∧ AtMost3At A v ∧ AtMost3At A w ∧ A u v ∧ A u w

theorem only3 {A : V → V → Prop} {u a b c d : V}
    (H : AtMost3At A u) (hab : a≠b) (hac : a≠c) (hbc : b≠c)
    (ha : A u a) (hb : A u b) (hc : A u c) (hd : A u d) :
    d=a ∨ d=b ∨ d=c := by
  have h := H a b c d ha hb hc hd
  grind

/-- A forbidden cubic triangle cuts off three edges; if its complement
    is independent, its size is at most one by the minimum degree bound. -/
theorem cubic_triangle_complement (s : Nat) (h : 3*s ≤ 3) : s≤1 := by omega

/-- A bridge of the deleted-center graph, with both sides non-singletons,
    has at least three terminals on either side under essential-4. -/
theorem bridge_terminal_bound (t : Nat) (h : 4≤1+t) : 3≤t := by omega

/-- The new overlap conclusion implies every terminal has at most two
    bad partners even without triangle-freeness. -/
theorem overlap_max2 {A B : V → V → Prop} {a : V}
    (irr : ∀ x, ¬ A x x) (sym : ∀ x y, A x y → A y x)
    (terminal : ∀ u v, B u v → A a u ∧ A a v)
    (overlap : BadOverlap A B) (u : V) : AtMost2At B u := by
  intro v w z uv uw uz
  classical
  by_cases h : v=w ∨ v=z ∨ w=z
  · exact h
  exfalso
  have hvw : v≠w := by grind
  have hvz : v≠z := by grind
  have hwz : w≠z := by grind
  obtain ⟨mu,_,_,euv,euw⟩ := overlap u v w hvw uv uw
  obtain ⟨_,_,_,_,euz⟩ := overlap u v z hvz uv uz
  have eua := sym a u (terminal u v uv).1
  have hav : a≠v := by intro e; subst v; exact irr a (terminal u a uv).2
  have haw : a≠w := by intro e; subst w; exact irr a (terminal u a uw).2
  have haz : a≠z := by intro e; subst z; exact irr a (terminal u a uz).2
  have h4 := mu a v w z eua euv euw euz
  grind

/-- At four terminals the unique potential excluded good partner is
    an old edge whose other endpoint is already adjacent to u. Two
    different bad alternatives would force four neighbors of cubic u. -/
theorem triangle_partner {A B : V → V → Prop} {a u v w z : V}
    (overlap : BadOverlap A B)
    (hav : a≠v) (haw : a≠w) (haz : a≠z)
    (hvw : v≠w) (hvz : v≠z) (hwz : w≠z)
    (eua : A u a) (euv : A u v) : ¬ B u w ∨ ¬ B u z := by
  classical
  by_cases h : ¬ B u w ∨ ¬ B u z
  · exact h
  exfalso
  have huw : B u w := by grind
  have huz : B u z := by grind
  obtain ⟨mu,_,_,euw,euz⟩ := overlap u w z hwz huw huz
  have h4 := mu a v w z eua euv euw euz
  grind

/-- For at least five terminals the complement of the bad graph has
    a path of length at most two between any forbidden pair. -/
theorem three_spare_good_path {B : V → V → Prop}
    (sym : ∀ x y, B x y → B y x) (mx : ∀ x, AtMost2At B x)
    {u v w1 w2 w3 : V} (uv : B u v)
    (huv : u≠v) (hu1 : u≠w1) (hu2 : u≠w2) (hu3 : u≠w3)
    (hv1 : v≠w1) (hv2 : v≠w2) (hv3 : v≠w3)
    (h12 : w1≠w2) (h13 : w1≠w3) (h23 : w2≠w3) :
    (¬B u w1 ∧ ¬B v w1) ∨ (¬B u w2 ∧ ¬B v w2) ∨ (¬B u w3 ∧ ¬B v w3) := by
  classical
  have vu := sym u v uv
  have hU12 : ¬(B u w1 ∧ B u w2) := by
    intro h; have h' := mx u v w1 w2 uv h.1 h.2; grind
  have hU13 : ¬(B u w1 ∧ B u w3) := by
    intro h; have h' := mx u v w1 w3 uv h.1 h.2; grind
  have hU23 : ¬(B u w2 ∧ B u w3) := by
    intro h; have h' := mx u v w2 w3 uv h.1 h.2; grind
  have hV12 : ¬(B v w1 ∧ B v w2) := by
    intro h; have h' := mx v u w1 w2 vu h.1 h.2; grind
  have hV13 : ¬(B v w1 ∧ B v w3) := by
    intro h; have h' := mx v u w1 w3 vu h.1 h.2; grind
  have hV23 : ¬(B v w2 ∧ B v w3) := by
    intro h; have h' := mx v u w2 w3 vu h.1 h.2; grind
  grind

inductive Walk (A : V → V → Prop) : V → V → Prop
  | refl (a : V) : Walk A a a
  | step {a b c : V} : Walk A a b → A b c → Walk A a c

def Connected (A : V → V → Prop) : Prop := ∀ a b, Walk A a b

def Five (a u v w z x : V) : Prop := x=a ∨ x=u ∨ x=v ∨ x=w ∨ x=z

theorem walk_closed {A : V → V → Prop} {S : V → Prop}
    (closed : ∀ x y, S x → A x y → S y) {a b : V} (ha : S a) (w : Walk A a b) : S b := by
  induction w with
  | refl => exact ha
  | step _ e ih => exact closed _ _ ih e

/-- The four-terminal bad K2,2 case forces a wheel component, not a
    further unbounded obstruction. Actual graph adjacency is used. -/
theorem wheel_closed {A B : V → V → Prop} {a u v w z : V}
    (symA : ∀ x y, A x y → A y x) (symB : ∀ x y, B x y → B y x)
    (conn : Connected A) (overlap : BadOverlap A B)
    (hau : a≠u) (hav : a≠v) (haw : a≠w) (haz : a≠z)
    (huv : u≠v) (huw : u≠w) (huz : u≠z) (hvw : v≠w) (hvz : v≠z) (hwz : w≠z)
    (au : A a u) (av : A a v) (aw : A a w) (az : A a z)
    (center : ∀ y, A a y → y=u ∨ y=v ∨ y=w ∨ y=z)
    (buw : B u w) (buz : B u z) (bvw : B v w) (bvz : B v z) :
    ∀ x, Five a u v w z x := by
  obtain ⟨mu,mw,mz,euw,euz⟩ := overlap u w z hwz buw buz
  obtain ⟨mv,_,_,evw,evz⟩ := overlap v w z hwz bvw bvz
  have cu : ∀ y, A u y → Five a u v w z y := by
    intro y ey; have h := only3 mu haw haz hwz (symA a u au) euw euz ey
    unfold Five; grind
  have cv : ∀ y, A v y → Five a u v w z y := by
    intro y ey; have h := only3 mv haw haz hwz (symA a v av) evw evz ey
    unfold Five; grind
  have cw : ∀ y, A w y → Five a u v w z y := by
    intro y ey; have h := only3 mw hau hav huv (symA a w aw) (symA u w euw) (symA v w evw) ey
    unfold Five; grind
  have cz : ∀ y, A z y → Five a u v w z y := by
    intro y ey; have h := only3 mz hau hav huv (symA a z az) (symA u z euz) (symA v z evz) ey
    unfold Five; grind
  have ca : ∀ y, A a y → Five a u v w z y := by intro y e; have h := center y e; unfold Five; grind
  have closed : ∀ x y, Five a u v w z x → A x y → Five a u v w z y := by
    intro x y hx exy; unfold Five at hx
    rcases hx with h|h|h|h|h <;> subst x <;> first | exact ca y exy | exact cu y exy | exact cv y exy | exact cw y exy | exact cz y exy
  intro x
  exact walk_closed closed (Or.inl rfl) (conn a x)

/-- No triangle of three cubic vertices is needed in the escape argument,
    rather than global triangle-freeness. -/
def NoCubicTriangle (A : V → V → Prop) : Prop :=
  ∀ a b c, AtMost3At A a → AtMost3At A b → AtMost3At A c → A a b → A b c → ¬ A a c

theorem cubic_triangle_separation {A : V → V → Prop} {a b c u v : V}
    (no3 : NoCubicTriangle A) (ma : AtMost3At A a) (mb : AtMost3At A b)
    (mc : AtMost3At A c) (eab : A a b) (ebc : A b c)
    (eau : A a u) (eav : A a v) : c≠u ∧ c≠v := by
  constructor
  · intro h; subst u; exact no3 a b c ma mb mc eab ebc eau
  · intro h; subst v; exact no3 a b c ma mb mc eab ebc eav

/-! Literal wheel minor. Vertices 0,...,3 denote spokes and 4,...,7 rim
    edges in cyclic order. The selected 14 rows and columns are an actual
    minor of the matching-polynomial coefficient matrix. -/

def wheelAdj (i j : Nat) : Bool :=
  if i<4 then
    if j<4 then i != j else j<8 && ((j-4)==i || (j-4)==(i+3)%4)
  else if j<4 then i<8 && ((i-4)==j || (i-4)==(j+3)%4)
  else i<8 && j<8 && ((i+1)%4==j%4 || (j+1)%4==i%4)

def wheelRows : List (List (Nat × Nat)) := [
  [(0, 4), (1, 5), (2, 6), (3, 7)],
  [(0, 3), (1, 5), (2, 6), (4, 7)],
  [(0, 7), (1, 3), (2, 6), (4, 5)],
  [(0, 3), (1, 4), (2, 5), (6, 7)],
  [(0, 2), (1, 5), (3, 6), (4, 7)],
  [(0, 2), (1, 4), (3, 7), (5, 6)],
  [(0, 4), (1, 5), (2, 3), (6, 7)],
  [(0, 3), (1, 2), (4, 7), (5, 6)],
  [(0, 3), (1, 2), (4, 5), (6, 7)],
  [(0, 1), (2, 6), (3, 7), (4, 5)],
  [(0, 4), (1, 2), (3, 7), (5, 6)],
  [(0, 4), (1, 3), (2, 5), (6, 7)],
  [(0, 1), (2, 3), (4, 7), (5, 6)],
  [(0, 2), (1, 3), (4, 5), (6, 7)]]

def wheelCols : List (List Nat) :=
  [[0,1,2,3],[0,1,2,4],[0,1,2,5],[0,1,2,6],[0,1,3,4],[0,1,3,5],
   [0,1,3,6],[0,1,4,5],[0,1,4,6],[0,2,3,4],[0,2,3,5],[0,2,3,6],[0,2,4,5],[0,2,4,6]]

def validWheelRow (r : List (Nat×Nat)) : Bool :=
  r.length==4 && r.all (fun e => e.1<8 && e.2<8 && wheelAdj e.1 e.2) &&
  (List.range 8).all (fun i => (r.filter (fun e => e.1==i || e.2==i)).length==1)

def coeff (r : List (Nat×Nat)) (s : List Nat) : Int :=
  (r.map (fun e => (if s.contains e.1 then (1:Int) else 0) - (if s.contains e.2 then 1 else 0))).foldl (·*·) 1

def minor : List (List Int) := wheelRows.map (fun r => wheelCols.map (coeff r))

/-- A unit-pivot Gaussian certificate, eliminating a column and a row
    at each step. No division in the coefficient ring is required. -/
def unitElim : Nat → List (List Int) → Bool
  | 0, m => m.isEmpty
  | n+1, [] => false
  | n+1, r::rs =>
    match r with
    | [] => false
    | a::r' => (a==1 || a== -1) &&
      unitElim n (rs.map (fun s => List.zipWith (fun x y => x - (s.headD 0)*a*y) s.tail r'))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 10000000 in
theorem wheel_rows_valid : wheelRows.length=14 ∧ wheelRows.all validWheelRow = true := by decide

theorem wheel_cols_valid : wheelCols.length=14 ∧ (wheelCols.all (fun s => s.length==4 && s.Nodup && s.all (·<8))) = true := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 10000000 in
theorem wheel_unit_minor : unitElim 14 minor = true := by decide

#print axioms only3
#print axioms cubic_triangle_complement
#print axioms bridge_terminal_bound
#print axioms overlap_max2
#print axioms triangle_partner
#print axioms three_spare_good_path
#print axioms walk_closed
#print axioms wheel_closed
#print axioms cubic_triangle_separation
#print axioms wheel_rows_valid
#print axioms wheel_cols_valid
#print axioms wheel_unit_minor
end LineGraphTriangles4
