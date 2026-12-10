import Std
namespace GirthFive24
set_option linter.unusedSimpArgs false
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
universe u
variable {V : Type u} [DecidableEq V]

def swap (a b x : V) : V := if x = a then b else if x = b then a else x

def moved (p : V → Option V) (a b : V) : V → Option V :=
  fun x => (p (swap a b x)).map (swap a b)

def near (R : V → V → Prop) (a b x : V) : Prop := R a x ∨ R b x

def leaf (R : V → V → Prop) (a b x : V) : Prop := R a x ∧ x ≠ b

def single (R : V → V → Prop) (a b : V) (p : V → Option V) (x : V) : Prop :=
  match p x with | none => True | some z => ¬near R a b z

-- A live matching has one forbidden edge; every other block is hit by
-- its neighborhood. Only single-hit blocks may transport the forbidden edge.
-- It suffices that each live defect edge, rather than the whole graph,
-- belongs to no triangle or four-cycle.
-- A pair is a good edge and the partner map is an involution off the defect.
structure System (R : V → V → Prop) where
  live : V → V → (V → Option V) → Prop
  irr : ∀ a, ¬ R a a
  sym : ∀ {a b}, R a b → R b a
  noThree : ∀ {a b c p}, live a b p → R b c → R c a → False
  noFour : ∀ {a b c d p}, live a b p → a ≠ c → b ≠ d → R b c → R c d → R d a → False
  edge : ∀ {a b p}, live a b p → R a b
  flip : ∀ {a b p}, live a b p → live b a p
  blocks : ∀ {a b p}, live a b p → ∀ x, x ≠ a → x ≠ b →
    match p x with
    | none => near R a b x
    | some y => y ≠ a ∧ y ≠ b ∧ y ≠ x ∧ p y = some x ∧ ¬R x y ∧ (near R a b x ∨ near R a b y)
  move : ∀ {a b p c}, live a b p → leaf R a b c → single R a b p c → live a c (moved p b c)

variable {R : V → V → Prop} (S : System R)

theorem swap_of_ne {a b x : V} (ha : x ≠ a) (hb : x ≠ b) : swap a b x = x := by simp [swap,ha,hb]
theorem swap_left (a b : V) : swap a b a = b := by simp [swap]

theorem flip_single {a b p x} (h : single R a b p x) : single R b a p x := by
  cases hp : p x with
  | none => simp [single,hp]
  | some z => simpa [single,hp,near,or_comm] using h

include S in
theorem leaf_ne_self {a b x : V} (h : leaf R a b x) : x ≠ a := by
  intro he; subst x; exact S.irr a h.1

theorem leaf_not_other {a b p x} (h : S.live a b p) (hx : leaf R a b x) : ¬R b x :=
  fun hh => S.noThree h hh (S.sym hx.1)

theorem opposite_distinct {a b p x y} (h : S.live a b p) (hx : leaf R a b x) (hy : leaf R b a y) : x ≠ y := by
  intro he; subst y; exact leaf_not_other S h hx hy.1

theorem opposite_nonadj {a b p x y} (h : S.live a b p) (hx : leaf R a b x) (hy : leaf R b a y) : ¬R y x :=
  fun hh => S.noFour h (Ne.symm hy.2) (Ne.symm hx.2) hy.1 hh (S.sym hx.1)

theorem clean_partner {a b p x z} (h : S.live a b p) (hx : leaf R a b x)
    (hs : single R a b p x) (hp : p x = some z) :
    z ≠ a ∧ z ≠ b ∧ p z = some x ∧ ¬R x z ∧ ¬R a z ∧ ¬R b z := by
  have hb := S.blocks h x (leaf_ne_self S hx) hx.2
  rw [hp] at hb
  simp [single,hp,near] at hs
  exact ⟨hb.1,hb.2.1,hb.2.2.2.1,hb.2.2.2.2.1,hs.1,hs.2⟩

-- Opposite single-hit leaves: the unmoved block loses its old neighbor,
-- so it must have a partner adjacent to the newly marked endpoint.
theorem opposite_partner {a b p x y} (h : S.live a b p) (hx : leaf R a b x) (hy : leaf R b a y)
    (hsx : single R a b p x) (hsy : single R a b p y) :
    ∃ z, p x = some z ∧ R y z := by
  have hxy := opposite_distinct S h hx hy
  have hmove := S.move (S.flip h) hy (flip_single hsy)
  have hb := S.blocks hmove x hx.2 hxy
  have hbx := leaf_not_other S h hx
  have hyx := opposite_nonadj S h hx hy
  cases hp : p x with
  | none => simp [moved,swap_of_ne (leaf_ne_self S hx) hxy,hp,near,hbx,hyx] at hb
  | some z =>
    have hz := clean_partner S h hx hsx hp
    have hzy : z ≠ y := by intro he; subst z; exact hz.2.2.2.2.2 hy.1
    simp [moved,swap_of_ne (leaf_ne_self S hx) hxy,hp,swap_of_ne hz.1 hzy,near,hbx,hyx,hz.2.2.2.2.2] at hb
    exact ⟨z,rfl,hb.2.2.2.2.2⟩

-- A 4-cycle results from two single-hit leaves on one side and one on the other.
theorem no_two_one {a b p x x' y} (h : S.live a b p)
    (hx : leaf R a b x) (hx' : leaf R a b x') (hy : leaf R b a y) (hne : x ≠ x')
    (hsx : single R a b p x) (hsx' : single R a b p x') (hsy : single R a b p y) : False := by
  obtain ⟨z,hpz,hxz⟩ := opposite_partner S (S.flip h) hy hx (flip_single hsy) (flip_single hsx)
  obtain ⟨w,hpw,hxw⟩ := opposite_partner S (S.flip h) hy hx' (flip_single hsy) (flip_single hsx')
  have he : z = w := by rw [hpz] at hpw; exact Option.some.inj hpw
  subst w
  have hz := clean_partner S (S.flip h) hy (flip_single hsy) hpz
  exact S.noFour (S.move h hx hsx) hz.2.1.symm hne hxz (S.sym hxw) (S.sym hx'.1)

-- A double-hit block entirely on one side is killed by moving the opposite
-- endpoint through any opposite single-hit leaf.
theorem no_same_double {a b p x z y} (h : S.live a b p)
    (hx : leaf R a b x) (hz : leaf R a b z) (hy : leaf R b a y)
    (hp : p x = some z) (hs : single R a b p y) : False := by
  have hxy := opposite_distinct S h hx hy
  have hzy := opposite_distinct S h hz hy
  have hm := S.move (S.flip h) hy (flip_single hs)
  have hb := S.blocks hm x hx.2 hxy
  have h1 := leaf_not_other S h hx
  have h2 := leaf_not_other S h hz
  have h3 := opposite_nonadj S h hx hy
  have h4 := opposite_nonadj S h hz hy
  simp [moved,swap_of_ne (leaf_ne_self S hx) hxy,hp,swap_of_ne (leaf_ne_self S hz) hzy,near,h1,h2,h3,h4] at hb

-- After moving through c on side a, the old endpoint b is single-hit.
theorem old_endpoint_single {a b p c} (h : S.live a b p) (hc : leaf R a b c)
    (hs : single R a b p c) : single R a c (moved p b c) b := by
  cases hp : p c with
  | none => simp [single,moved,swap_left,hp]
  | some z =>
    have hz := clean_partner S h hc hs hp
    have hzc : z ≠ c := by intro he; subst z; exact hz.2.2.2.2.1 hc.1
    simp [single,moved,swap_left,hp,swap_of_ne hz.2.1 hzc,near,hz.2.2.2.2.1,hz.2.2.2.1]

-- Every old split double-hit block becomes single on the fixed side.
theorem split_becomes_single {a b p c x y} (h : S.live a b p)
    (hc : leaf R a b c) (hx : leaf R a b x) (hy : leaf R b a y)
    (hne : x ≠ c) (hp : p x = some y) : single R a c (moved p b c) x := by
  have hyb := leaf_ne_self S hy
  have hyc := (opposite_distinct S h hc hy).symm
  have hay := leaf_not_other S (S.flip h) hy
  have hcy : ¬R c y := fun hh => opposite_nonadj S h hc hy (S.sym hh)
  simp [single,moved,swap_of_ne hx.2 hne,hp,swap_of_ne hyb hyc,near,hay,hcy]

-- The old opposite single-hit block changes its marked member, but
-- remains a single-hit block on the new opposite side.
theorem opposite_single_after {a b p c y} (h : S.live a b p)
    (hc : leaf R a b c) (hy : leaf R b a y)
    (hsc : single R a b p c) (hsy : single R a b p y) :
    ∃ z, p y = some z ∧ leaf R c a z ∧ single R a c (moved p b c) z := by
  obtain ⟨z,hp,hcz⟩ := opposite_partner S (S.flip h) hy hc (flip_single hsy) (flip_single hsc)
  have hz := clean_partner S (S.flip h) hy (flip_single hsy) hp
  have hzc : z ≠ c := by intro he; subst z; exact hz.2.2.2.2.2 hc.1
  have hyc := (opposite_distinct S h hc hy).symm
  have hay := leaf_not_other S (S.flip h) hy
  have hcy : ¬R c y := fun hh => opposite_nonadj S h hc hy (S.sym hh)
  refine ⟨z,hp,⟨hcz,hz.2.1⟩,?_⟩
  simp [single,moved,swap_of_ne hz.1 hzc,hz.2.2.1,swap_of_ne (leaf_ne_self S hy) hyc,near,hay,hcy]

-- If both sides have a single and there is even one split double,
-- moving the fixed-side single produces two singles opposite a third.
theorem no_single_and_split {a b p c y x z} (h : S.live a b p)
    (hc : leaf R a b c) (hy : leaf R b a y)
    (hx : leaf R a b x) (hz : leaf R b a z) (hne : x ≠ c) (hp : p x = some z)
    (hsc : single R a b p c) (hsy : single R a b p y) : False := by
  have hm := S.move h hc hsc
  obtain ⟨w,_,hw,hsw⟩ := opposite_single_after S h hc hy hsc hsy
  exact no_two_one S hm ⟨S.edge h,hc.2.symm⟩ ⟨hx.1,hne⟩ hw hx.2.symm
    (old_endpoint_single S h hc hsc) (split_becomes_single S h hc hx hz hne hp) hsw

-- When only two single-hit blocks remain, the sixth edge closes a C6.
theorem two_single_cycle {a b p c y} (h : S.live a b p)
    (hc : leaf R a b c) (hy : leaf R b a y)
    (hsc : single R a b p c) (hsy : single R a b p y) :
    ∃ x z, p c = some x ∧ p y = some z ∧ R a b ∧ R a c ∧ R b y ∧ R c z ∧ R y x ∧ R x z := by
  obtain ⟨x,hpx,hyx⟩ := opposite_partner S h hc hy hsc hsy
  obtain ⟨z,hpz,hzl,hsz⟩ := opposite_single_after S h hc hy hsc hsy
  have hx := clean_partner S h hc hsc hpx
  have hm := S.move h hc hsc
  obtain ⟨w,hw,hzw⟩ := opposite_partner S hm ⟨S.edge h,hc.2.symm⟩ hzl (old_endpoint_single S h hc hsc) hsz
  have hxc : x ≠ c := by intro he; subst x; exact hx.2.2.2.2.1 hc.1
  have hb : moved p b c b = some x := by simp [moved,swap_left,hpx,swap_of_ne hx.2.1 hxc]
  rw [hb] at hw
  have he := Option.some.inj hw
  subst w
  exact ⟨x,z,hpx,hpz,S.edge h,hc.1,hy.1,hzl.1,hyx,S.sym hzw⟩

-- Block arithmetic at n-k-1 >= d. With no singles on either side the
-- double count is at most d-1; if all blocks meet one side, likewise.
-- With one single on each side, d>=3 forces a double block.
theorem count_frontier (d r s t a b blocks : Nat)
    (hd : 3 ≤ d) (hr : r ≤ d-1) (hs : s ≤ d-1)
    (hblocks : blocks = t+a+b) (hcount : r+s = 2*t+a+b)
    (hmin : d ≤ blocks) (ha : a ≤ 1) (hb : b ≤ 1)
    (hboth : 0 < a ∧ 0 < b) : a = 1 ∧ b = 1 ∧ 0 < t := by omega

theorem count_one_side (d r blocks : Nat) (hd : 1 ≤ d) (hr : r ≤ d-1) (hmin : d ≤ blocks) (h : blocks ≤ r) : False := by omega

theorem count_no_singles (d r s t blocks : Nat) (hd : 1 ≤ d)
    (hr : r ≤ d-1) (hs : s ≤ d-1) (hmin : d ≤ blocks)
    (h : blocks = t) (hcount : r+s = 2*t) : False := by omega

#print axioms opposite_partner
#print axioms no_two_one
#print axioms no_same_double
#print axioms old_endpoint_single
#print axioms split_becomes_single
#print axioms opposite_single_after
#print axioms no_single_and_split
#print axioms two_single_cycle
#print axioms count_frontier
#print axioms count_one_side
#print axioms count_no_singles
end GirthFive24
