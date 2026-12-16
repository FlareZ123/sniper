import Std

/-! Small-characteristic PSD5 local certificates and arbitrary-index structure.
All computations are literal modular arithmetic in Fin 3 or Fin 7.
The determinant-to-field bridge, diagonal scaling, column compression and
enumerative species argument are supplied in the accompanying manuscript. -/
namespace PSD7Blocks80

abbrev F7 := Fin 7
abbrev F3 := Fin 3

def sq7 (x : F7) : Prop := x=0 ∨ x=1 ∨ x=2 ∨ x=4
def sq3 (x : F3) : Prop := x=0 ∨ x=1
instance (x : F7) : Decidable (sq7 x) := inferInstanceAs (Decidable (x=0 ∨ x=1 ∨ x=2 ∨ x=4))
instance (x : F3) : Decidable (sq3 x) := inferInstanceAs (Decidable (x=0 ∨ x=1))
def nz7 (x : F7) : Prop := x=2 ∨ x=5
instance (x : F7) : Decidable (nz7 x) := inferInstanceAs (Decidable (x=2 ∨ x=5))
def pair7 (x : F7) : Prop := x=0 ∨ nz7 x
instance (x : F7) : Decidable (pair7 x) := inferInstanceAs (Decidable (x=0 ∨ nz7 x))

def d37 (x y z : F7) : F7 := 1 + 2*x*y*z - x*x-y*y-z*z
def d33 (x y z : F3) : F3 := 1 + 2*x*y*z - x*x-y*y-z*z

def d47 (x y z u v w : F7) : F7 :=
  1-(x*x+y*y+z*z+u*u+v*v+w*w)
  +2*(x*y*z+x*u*v+y*u*w+z*v*w)
  +(x*x*w*w+y*y*v*v+u*u*z*z)
  -2*(x*z*w*u+x*v*w*y+y*z*v*u)

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem sq7_correct : ∀ a : F7, sq7 a ↔ ∃ x : F7, x*x=a := by decide
theorem sq3_correct : ∀ a : F3, sq3 a ↔ ∃ x : F3, x*x=a := by decide
theorem zero7 : ∀ a : F7, sq7 (0-a*a) → a=0 := by decide
theorem zero3 : ∀ a : F3, sq3 (0-a*a) → a=0 := by decide
theorem allowed7 : ∀ a : F7, sq7 (1-a*a) ↔ a=1 ∨ a=6 ∨ pair7 a := by decide
theorem allowed3 : ∀ a : F3, sq3 (1-a*a) ↔ a=0 ∨ a=1 ∨ a=2 := by decide
theorem singularPair7 : ∀ a b c : F7,
    (a=1 ∨ a=6) → sq7 (d37 a b c) → b=a*c := by decide
theorem singularPair3 : ∀ a b c : F3,
    (a=1 ∨ a=2) → sq3 (d33 a b c) → b=a*c := by decide

theorem p3_det7 : ∀ x z : F7, nz7 x → nz7 z → d37 x 0 z=0 := by decide

theorem p3_lift_22 : ∀ u v w : F7, sq7 (d47 2 0 2 u v w) → v=2*u+2*w := by decide
theorem p3_lift_25 : ∀ u v w : F7, sq7 (d47 2 0 5 u v w) → v=2*u+5*w := by decide
theorem p3_lift_52 : ∀ u v w : F7, sq7 (d47 5 0 2 u v w) → v=5*u+2*w := by decide
theorem p3_lift_55 : ∀ u v w : F7, sq7 (d47 5 0 5 u v w) → v=5*u+5*w := by decide

theorem p3_lift7 (x z u v w : F7) (hx : nz7 x) (hz : nz7 z)
    (h : sq7 (d47 x 0 z u v w)) : v=x*u+z*w := by
  rcases hx with hx|hx <;> rcases hz with hz|hz <;> subst x <;> subst z
  · exact p3_lift_22 u v w h
  · exact p3_lift_25 u v w h
  · exact p3_lift_52 u v w h
  · exact p3_lift_55 u v w h

def sign7 (b : Bool) : F7 := if b then 2 else 5
def val7 (b : Fin 3) : F7 := if b=0 then 0 else if b=1 then 2 else 5

theorem sign_witness : ∀ x : F7, nz7 x → ∃ t : Bool, x=sign7 t := by decide
theorem val_witness : ∀ x : F7, pair7 x → ∃ t : Fin 3, x=val7 t := by decide

-- The output of a P3 relation cannot itself be an edge to a new line.
theorem p3_no_external_small : ∀ x z : Bool, ∀ u v w : Fin 3,
    val7 v=sign7 x*val7 u+sign7 z*val7 w → val7 v=0 ∧ (val7 u=0 ↔ val7 w=0) := by decide

theorem p3_no_external_edge7 (x z u v w : F7)
    (hx : nz7 x) (hz : nz7 z) (hu : pair7 u) (hv : pair7 v) (hw : pair7 w)
    (h : v=x*u+z*w) : v=0 ∧ (u=0 ↔ w=0) := by
  obtain ⟨tx,rfl⟩ := sign_witness x hx
  obtain ⟨tz,rfl⟩ := sign_witness z hz
  obtain ⟨tu,rfl⟩ := val_witness u hu
  obtain ⟨tv,rfl⟩ := val_witness v hv
  obtain ⟨tw,rfl⟩ := val_witness w hw
  exact p3_no_external_small tx tz tu tv tw h

-- Two putative additional lines adjacent to both endpoints would coincide
-- projectively: their inner product is ±1, not a permitted compressed entry.
theorem p3_unique_extra_small : ∀ x z u w u' w' : Bool,
    sign7 x*sign7 u+sign7 z*sign7 w=0 →
    sign7 x*sign7 u'+sign7 z*sign7 w'=0 →
    ¬pair7 (sign7 u*sign7 u'+sign7 w*sign7 w') := by decide

theorem p3_unique_extra7 (x z u w u' w' : F7)
    (hx : nz7 x) (hz : nz7 z) (hu : nz7 u) (hw : nz7 w)
    (hu' : nz7 u') (hw' : nz7 w')
    (h : x*u+z*w=0) (h' : x*u'+z*w'=0) : ¬pair7 (u*u'+w*w') := by
  obtain ⟨tx,rfl⟩ := sign_witness x hx
  obtain ⟨tz,rfl⟩ := sign_witness z hz
  obtain ⟨tu,rfl⟩ := sign_witness u hu
  obtain ⟨tw,rfl⟩ := sign_witness w hw
  obtain ⟨tu',rfl⟩ := sign_witness u' hu'
  obtain ⟨tw',rfl⟩ := sign_witness w' hw'
  exact p3_unique_extra_small tx tz tu tw tu' tw' h h'

theorem tri7 : ∀ x y z : F7, nz7 x → nz7 y → nz7 z →
    (sq7 (d37 x y z) ↔ x*y*z=6) := by decide

theorem k4_bool : ∀ a b c d e f : Bool,
    sq7 (d37 (sign7 a) (sign7 b) (sign7 c)) →
    sq7 (d37 (sign7 a) (sign7 d) (sign7 e)) →
    sq7 (d37 (sign7 b) (sign7 d) (sign7 f)) →
    sq7 (d37 (sign7 c) (sign7 e) (sign7 f)) →
    ¬sq7 (d47 (sign7 a) (sign7 b) (sign7 c) (sign7 d) (sign7 e) (sign7 f)) := by decide

theorem k4_7 (a b c d e f : F7) (ha : nz7 a) (hb : nz7 b)
    (hc : nz7 c) (hd : nz7 d) (he : nz7 e) (hf : nz7 f)
    (h1 : sq7 (d37 a b c)) (h2 : sq7 (d37 a d e))
    (h3 : sq7 (d37 b d f)) (h4 : sq7 (d37 c e f)) : ¬sq7 (d47 a b c d e f) := by
  have witness : ∀ x : F7, nz7 x → ∃ t : Bool, x=sign7 t := by decide
  obtain ⟨ta, rfl⟩ := witness a ha
  obtain ⟨tb, rfl⟩ := witness b hb
  obtain ⟨tc, rfl⟩ := witness c hc
  obtain ⟨td, rfl⟩ := witness d hd
  obtain ⟨te, rfl⟩ := witness e he
  obtain ⟨tf, rfl⟩ := witness f hf
  exact k4_bool ta tb tc td te tf h1 h2 h3 h4

-- Literal verification of the signed canonical connected blocks.
theorem block_edge7 : sq7 (1-(2:F7)*2) := by decide
theorem block_path7 : sq7 (d37 2 0 2) := by decide
theorem block_triangle7 : sq7 (d37 2 2 5) ∧ d37 2 2 5=1 := by decide
theorem block_cycle7 : d47 2 0 2 5 0 2=0 ∧
  sq7 (d37 2 0 2) ∧ sq7 (d37 2 5 0) ∧ sq7 (d37 0 5 2) ∧ sq7 (d37 2 0 2) := by decide

theorem order4_sharp7 : sq7 (1-(5:F7)*5) ∧ sq7 (d37 5 5 5) ∧ ¬sq7 (d47 5 5 5 5 5 5) := by decide

-- Compressed normalized symmetric matrix over an arbitrary index type.
structure Model (V : Type) where
  a : V → V → F7
  sym : ∀ i j, a i j = a j i
  diag : ∀ i, a i i=1
  pair : ∀ i j, i≠j → pair7 (a i j)
  tri : ∀ i j k, i≠j → i≠k → j≠k → sq7 (d37 (a i j) (a i k) (a j k))
  quad : ∀ i j k l, i≠j → i≠k → i≠l → j≠k → j≠l → k≠l →
    sq7 (d47 (a i j) (a i k) (a j k) (a i l) (a j l) (a k l))

variable {V : Type} (G : Model V)

def P3 (i j k : V) : Prop := i≠j ∧ i≠k ∧ j≠k ∧ nz7 (G.a i j) ∧ G.a i k=0 ∧ nz7 (G.a j k)
def outside (i j k l : V) : Prop := i≠l ∧ j≠l ∧ k≠l

theorem outside_relation {i j k l : V} (h : P3 G i j k) (ho : outside i j k l) :
    G.a j l = G.a i j * G.a i l + G.a j k * G.a k l := by
  obtain ⟨hij,hik,hjk,hx,hy,hz⟩ := h
  obtain ⟨hil,hjl,hkl⟩ := ho
  have h4 := G.quad i j k l hij hik hil hjk hjl hkl
  rw [hy] at h4
  exact p3_lift7 _ _ _ _ _ hx hz h4

theorem outside_zero_mid {i j k l : V} (h : P3 G i j k) (ho : outside i j k l) :
    G.a j l=0 ∧ (G.a i l=0 ↔ G.a k l=0) := by
  exact p3_no_external_edge7 _ _ _ _ _ h.2.2.2.1 h.2.2.2.2.2
    (G.pair i l ho.1) (G.pair j l ho.2.1) (G.pair k l ho.2.2)
    (outside_relation G h ho)

theorem extra_p3 {i j k l : V} (h : P3 G i j k) (ho : outside i j k l)
    (ha : G.a i l≠0) : P3 G i l k := by
  have p := G.pair i l ho.1
  have q := G.pair k l ho.2.2
  have hb : G.a k l≠0 := fun hzero => ha ((outside_zero_mid G h ho).2.mpr hzero)
  refine ⟨ho.1,h.2.1,Ne.symm ho.2.2,p.resolve_left ha,h.2.2.2.2.1,?_⟩
  rw [G.sym l k]
  exact q.resolve_left hb

theorem unique_extra {i j k l m : V} (h : P3 G i j k)
    (hl : outside i j k l) (hm : outside i j k m)
    (hlA : G.a i l≠0) (hmA : G.a i m≠0) : l=m := by
  classical
  by_cases hne : l=m
  · exact hne
  exfalso
  have hl3 := extra_p3 G h hl hlA
  have hm3 := extra_p3 G h hm hmA
  have hlrel := outside_relation G h hl
  have hmrel := outside_relation G h hm
  rw [(outside_zero_mid G h hl).1] at hlrel
  rw [(outside_zero_mid G h hm).1] at hmrel
  have hrel := outside_relation G hl3 (show outside i l k m from ⟨hm.1,hne,hm.2.2⟩)
  rw [G.sym l k] at hrel
  have hbad := p3_unique_extra7 _ _ _ _ _ _ h.2.2.2.1 h.2.2.2.2.2
    hl3.2.2.2.1 (by simpa only [G.sym l k] using hl3.2.2.2.2.2)
    hm3.2.2.2.1 (by simpa only [G.sym m k] using hm3.2.2.2.2.2)
    hlrel.symm hmrel.symm
  exact hbad (hrel ▸ G.pair l m hne)

-- If no extra point exists, the path's three vertices have no external edge.
theorem sealed_path {i j k : V} (h : P3 G i j k)
    (none : ∀ l, outside i j k l → G.a i l=0) :
    ∀ l, outside i j k l → G.a i l=0 ∧ G.a j l=0 ∧ G.a k l=0 := by
  intro l hl
  have hz := outside_zero_mid G h hl
  exact ⟨none l hl,hz.1,hz.2.mp (none l hl)⟩

-- If an extra point exists, the four vertices form an isolated 4-cycle.
theorem sealed_cycle {i j k l : V} (h : P3 G i j k)
    (hl : outside i j k l) (ha : G.a i l≠0) :
    G.a j l=0 ∧ nz7 (G.a i l) ∧ nz7 (G.a k l) ∧
    ∀ m, outside i j k m → l≠m →
      G.a i m=0 ∧ G.a j m=0 ∧ G.a k m=0 ∧ G.a l m=0 := by
  have hl3 := extra_p3 G h hl ha
  refine ⟨(outside_zero_mid G h hl).1,hl3.2.2.2.1,?_,?_⟩
  · simpa only [G.sym l k] using hl3.2.2.2.2.2
  intro m hm hne
  have hi : G.a i m=0 := by
    by_cases hn : G.a i m=0
    · exact hn
    · exact False.elim (hne (unique_extra G h hl hm ha hn))
  have hz := outside_zero_mid G h hm
  have hk := hz.2.mp hi
  have hrel := outside_relation G hl3 (show outside i l k m from ⟨hm.1,hne,hm.2.2⟩)
  refine ⟨hi,hz.1,hk,?_⟩
  rw [hi,hk] at hrel
  -- multiplication by zero is definitional for Fin residues, checked separately.
  have zero : ∀ a b : F7, a*0+b*0=0 := by decide
  exact hrel.trans (zero _ _)

-- No clique of order four in a compressed model.
theorem no_k4 {i j k l : V} (hij : i≠j) (hik : i≠k) (hil : i≠l)
    (hjk : j≠k) (hjl : j≠l) (hkl : k≠l)
    (a : nz7 (G.a i j)) (b : nz7 (G.a i k)) (c : nz7 (G.a j k))
    (d : nz7 (G.a i l)) (e : nz7 (G.a j l)) (f : nz7 (G.a k l)) : False :=
  k4_7 _ _ _ _ _ _ a b c d e f
    (G.tri i j k hij hik hjk) (G.tri i j l hij hil hjl)
    (G.tri i k l hik hil hkl) (G.tri j k l hjk hjl hkl)
    (G.quad i j k l hij hik hil hjk hjl hkl)

-- Kernel-checked row-compression implications in literal normalized models.
def link7 (a : F7) : Prop := a=1 ∨ a=6
instance (a : F7) : Decidable (link7 a) := inferInstanceAs (Decidable (a=1 ∨ a=6))
def link3 (a : F3) : Prop := a=1 ∨ a=2
instance (a : F3) : Decidable (link3 a) := inferInstanceAs (Decidable (a=1 ∨ a=2))

theorem link7_arith : ∀ a b : F7, link7 a → (1=a*a ∧ a=a*1 ∧ b=1*b) := by decide
theorem link3_arith : ∀ a b : F3, link3 a → (1=a*a ∧ a=a*1 ∧ b=1*b) := by decide
theorem link7_mul : ∀ a b : F7, link7 a → link7 b → link7 (a*b) := by decide
theorem link3_mul : ∀ a b : F3, link3 a → link3 b → link3 (a*b) := by decide

structure Raw7 (V : Type) where
  a : V → V → F7
  sym : ∀ i j, a i j=a j i
  diag : ∀ i, a i i=1
  tri : ∀ i j k, i≠j → i≠k → j≠k → sq7 (d37 (a i j) (a i k) (a j k))

structure Raw3 (V : Type) where
  a : V → V → F3
  sym : ∀ i j, a i j=a j i
  diag : ∀ i, a i i=1
  tri : ∀ i j k, i≠j → i≠k → j≠k → sq3 (d33 (a i j) (a i k) (a j k))

theorem compress7 (R : Raw7 V) {i j : V} (h : link7 (R.a i j)) (k : V) :
    R.a i k=R.a i j * R.a j k := by
  classical
  by_cases hij : i=j
  · subst j
    rw [R.diag i]
    exact (link7_arith 1 _ (Or.inl rfl)).2.2
  by_cases hik : i=k
  · subst k
    rw [R.diag i, R.sym j i]
    exact (link7_arith _ 0 h).1
  by_cases hjk : j=k
  · subst k
    rw [R.diag j]
    exact (link7_arith _ 0 h).2.1
  exact singularPair7 _ _ _ h (R.tri i j k hij hik hjk)

theorem compress3 (R : Raw3 V) {i j : V} (h : link3 (R.a i j)) (k : V) :
    R.a i k=R.a i j * R.a j k := by
  classical
  by_cases hij : i=j
  · subst j
    rw [R.diag i]
    exact (link3_arith 1 _ (Or.inl rfl)).2.2
  by_cases hik : i=k
  · subst k
    rw [R.diag i, R.sym j i]
    exact (link3_arith _ 0 h).1
  by_cases hjk : j=k
  · subst k
    rw [R.diag j]
    exact (link3_arith _ 0 h).2.1
  exact singularPair3 _ _ _ h (R.tri i j k hij hik hjk)

theorem link_equiv7 (R : Raw7 V) : Equivalence (fun i j => link7 (R.a i j)) := by
  constructor
  · intro i; rw [R.diag i]; exact Or.inl rfl
  · intro i j h; rw [R.sym j i]; exact h
  · intro i j k h h'
    rw [compress7 R h k]
    exact link7_mul _ _ h h'

theorem link_equiv3 (R : Raw3 V) : Equivalence (fun i j => link3 (R.a i j)) := by
  constructor
  · intro i; rw [R.diag i]; exact Or.inl rfl
  · intro i j h; rw [R.sym j i]; exact h
  · intro i j k h h'
    rw [compress3 R h k]
    exact link3_mul _ _ h h'

theorem unlinked3 : ∀ x : F3, ¬link3 x → x=0 := by decide

theorem no_p3_trans (G : Model V) (h : ∀ i j k, ¬ P3 G i j k)
    {i j k : V} (hij : i≠j) (hik : i≠k) (hjk : j≠k)
    (ha : nz7 (G.a i j)) (hb : nz7 (G.a j k)) : nz7 (G.a i k) := by
  have p := G.pair i k hik
  exact p.resolve_left (fun hz => h i j k ⟨hij,hik,hjk,ha,hz,hb⟩)

-- Integral polynomial determinant identities (hence valid after reduction).
theorem det3_laplace (x y z : Int) :
    (1-z*z)-x*(x-y*z)+y*(x*z-y)=1+2*x*y*z-x*x-y*y-z*z := by grind

theorem det4_laplace (x y z u v w : Int) :
    (1+2*z*v*w-z*z-v*v-w*w)
      -x*(x*(1-w*w)-z*(y-w*u)+v*(y*w-u))
      +y*(x*(z-w*v)-(y-w*u)+v*(y*v-z*u))
      -u*(x*(z*w-v)-(y*w-u)+z*(y*v-z*u))
    = 1-(x*x+y*y+z*z+u*u+v*v+w*w)
       +2*(x*y*z+x*u*v+y*u*w+z*v*w)
       +(x*x*w*w+y*y*v*v+u*u*z*z)
       -2*(x*z*w*u+x*v*w*y+y*z*v*u) := by grind

-- F27 line witness: reduce these integral identities modulo 3 and
-- theta^3-theta-1. Thus 1 ± (theta+theta^2) are explicit nonzero squares.
theorem f27_plus (t : Int) : (2+t)^2 - (1+t+t^2)=3*(1+t) := by grind
theorem f27_minus (t : Int) : (t^2-t)^2 - (1-t-t^2)=
    (t-2)*(t^3-t-1)+3*(t^2-1) := by grind
theorem cubic_no_root : ∀ t : F3, t*t*t-t-1≠0 := by decide
theorem order3_sharp3 : sq3 (1-(1:F3)*1) ∧ ¬sq3 (d33 1 1 2) := by decide
#print axioms f27_plus
#print axioms f27_minus
#print axioms cubic_no_root
#print axioms order3_sharp3
#print axioms compress7
#print axioms compress3
#print axioms link_equiv7
#print axioms link_equiv3
#print axioms unlinked3
#print axioms no_p3_trans
#print axioms det3_laplace
#print axioms det4_laplace
#print axioms sq7_correct
#print axioms sq3_correct
#print axioms zero7
#print axioms zero3
#print axioms allowed7
#print axioms allowed3
#print axioms singularPair7
#print axioms singularPair3
#print axioms p3_det7
#print axioms p3_lift7
#print axioms p3_no_external_edge7
#print axioms p3_unique_extra7
#print axioms tri7
#print axioms k4_7
#print axioms block_edge7
#print axioms block_path7
#print axioms block_triangle7
#print axioms block_cycle7
#print axioms order4_sharp7
#print axioms outside_relation
#print axioms outside_zero_mid
#print axioms unique_extra
#print axioms sealed_path
#print axioms sealed_cycle
#print axioms no_k4
end PSD7Blocks80
