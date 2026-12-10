import Std
set_option maxHeartbeats 0
set_option maxRecDepth 8192

/- Independent finite counterexample to HPPSZ Question 3.8.
   G = (C4 x C2 x C2) semidirect C4, where T(b,c,d) = (b,c+b,d+c).
   All finite equalities are proved by kernel reduction (decide +kernel).
   No Mathlib or native_decide. -/
namespace Halasi36

structure G where
  a : BitVec 2
  b : BitVec 2
  c : BitVec 1
  d : BitVec 1
  deriving DecidableEq

structure Q where
  a : BitVec 2
  b : BitVec 2
  deriving DecidableEq

abbrev lo (x : BitVec 2) : BitVec 1 := x.extractLsb' 0 1
abbrev hi (x : BitVec 2) : BitVec 1 := x.extractLsb' 1 1

def one : G := ⟨0,0,0,0⟩
def mul (g h : G) : G :=
  ⟨g.a + h.a, g.b + h.b,
    g.c + h.c + lo g.a * lo h.b,
    g.d + h.d + lo g.a * h.c + hi g.a * lo h.b⟩
def sq (g : G) := mul g g
def inv (g : G) := mul (sq g) g
def comm (g h : G) := mul (mul (mul (inv g) (inv h)) g) h
def triple (g h k : G) := comm (comm g h) k

def zero : Q := ⟨0,0⟩
def add (u v : Q) : Q := ⟨u.a+v.a,u.b+v.b⟩
def proj (g : G) : Q := ⟨g.a,g.b⟩
def evenG (g : G) : Prop := lo g.a = 0 ∧ lo g.b = 0
def evenQ (q : Q) : Prop := lo q.a = 0 ∧ lo q.b = 0
def sameRed (g h : G) : Prop := lo g.a = lo h.a ∧ lo g.b = lo h.b

instance (g : G) : Decidable (evenG g) := by unfold evenG; infer_instance
instance (q : Q) : Decidable (evenQ q) := by unfold evenQ; infer_instance
instance (g h : G) : Decidable (sameRed g h) := by unfold sameRed; infer_instance

theorem low_add : ∀ a b : BitVec 2, lo (a+b) = lo a + lo b := by decide +kernel

theorem high_add : ∀ a b : BitVec 2, hi (a+b) = hi a + hi b + lo a * lo b := by decide +kernel

private theorem c_assoc : ∀ x y b B c C E : BitVec 1,
    (c+C+x*b)+E+(x+y)*B = c+(C+E+y*B)+x*(b+B) := by decide +kernel
private theorem d_assoc : ∀ x y u v b B c C d D E : BitVec 1,
    (d+D+x*c+u*b)+E+(x+y)*C+(u+v+x*y)*B =
      d+(D+E+y*C+v*B)+x*(c+C+y*B)+u*(b+B) := by decide +kernel

theorem assoc (g h k : G) : mul (mul g h) k = mul g (mul h k) := by
  cases g with | mk a b c d =>
  cases h with | mk A B C D =>
  cases k with | mk e f g h =>
  simp only [mul, G.mk.injEq, low_add, high_add]
  exact ⟨BitVec.add_assoc a A e, BitVec.add_assoc b B f,
    c_assoc (lo a) (lo A) (lo B) (lo f) c C g,
    d_assoc (lo a) (lo A) (hi a) (hi A) (lo B) (lo f) C g d D h⟩

theorem left_id (g : G) : mul one g = g := by
  cases g
  simp [mul, one]

theorem right_id (g : G) : mul g one = g := by
  cases g
  simp [mul, one]

private theorem fourth_fin : ∀ a b : BitVec 2, ∀ c d : BitVec 1,
    sq (sq ⟨a,b,c,d⟩) = one := by decide +kernel

theorem fourth (g : G) : sq (sq g) = one := by
  cases g with | mk a b c d => exact fourth_fin a b c d

theorem left_inv (g : G) : mul (inv g) g = one := by
  change mul (mul (sq g) g) g = one
  rw [assoc]
  exact fourth g

theorem right_inv (g : G) : mul g (inv g) = one := by
  change mul g (mul (sq g) g) = one
  rw [← assoc]
  have he : mul g (sq g) = mul (sq g) g := by
    change mul g (mul g g) = mul (mul g g) g
    exact (assoc g g g).symm
  rw [he]
  exact left_inv g
theorem proj_mul (g h : G) : proj (mul g h) = add (proj g) (proj h) := rfl

theorem proj_surj (q : Q) : ∃ g, proj g = q := by
  cases q with | mk a b => exact ⟨⟨a,b,0,0⟩,rfl⟩

private theorem kernel_square_fin : ∀ a b : BitVec 2, ∀ c d : BitVec 1,
    evenG ⟨a,b,c,d⟩ → sq ⟨a,b,c,d⟩ = one := by decide +kernel

theorem kernel_square (g : G) (hg : evenG g) : sq g = one := by
  cases g with | mk a b c d => exact kernel_square_fin a b c d hg

theorem same_red_product (g h : G) (he : sameRed g h) : evenG (mul g h) := by
  unfold evenG sameRed at *
  change lo (g.a+h.a) = 0 ∧ lo (g.b+h.b) = 0
  rw [low_add, low_add, he.1, he.2]
  have hh : ∀ x : BitVec 1, x+x=0 := by decide +kernel
  exact ⟨hh _,hh _⟩

private theorem even_fin : ∀ a b : BitVec 2,
    add ⟨a,b⟩ ⟨a,b⟩ = zero → evenQ ⟨a,b⟩ := by decide +kernel

theorem even_of_double_zero (q : Q) (h : add q q = zero) : evenQ q := by
  cases q with | mk a b => exact even_fin a b h

theorem left_cancel {x y z : G} (h : mul x y = mul x z) : y = z := by
  calc
    y = mul (inv x) (mul x y) := by rw [← assoc, left_inv, left_id]
    _ = mul (inv x) (mul x z) := by rw [h]
    _ = z := by rw [← assoc, left_inv, left_id]

theorem comm_mul (g h : G) : mul (mul h g) (comm g h) = mul g h := by
  unfold comm
  calc
    _ = mul (mul (mul (mul (mul h g) (inv g)) (inv h)) g) h := by simp only [assoc]
    _ = mul g h := by rw [assoc h g (inv g), right_inv, right_id, right_inv, left_id]

def det (g h : G) : BitVec 1 := lo g.a * lo h.b + lo h.a * lo g.b

def commC (g h : G) : G :=
  ⟨0,0,det g h,(mul g h).d + (mul h g).d + lo (mul h g).a * det g h⟩

private theorem ccancel : ∀ c C x y : BitVec 1, C+c+y+(x+y)=c+C+x := by decide +kernel
private theorem dcancel : ∀ x y z : BitVec 1, x+(y+x+z)+z=y := by decide +kernel
private theorem dcross : ∀ u v x : BitVec 1, u+v+(v+u+x)=x := by decide +kernel

theorem comm_formula (g h : G) : comm g h = commC g h := by
  apply left_cancel (x := mul h g)
  rw [comm_mul]
  cases g with | mk a b c d =>
  cases h with | mk A B C D =>
  simp only [mul,commC,det,G.mk.injEq]
  simp
  refine ⟨BitVec.add_comm a A, BitVec.add_comm b B, ?_, ?_⟩
  · exact (ccancel c C (lo a * lo B) (lo A * lo b)).symm
  · exact (dcancel (D+d+lo A*c+hi A*lo b) (d+D+lo a*C+hi a*lo B)
      (lo (A+a)*(lo a*lo B+lo A*lo b))).symm

theorem triple_formula (g h k : G) : triple g h k = ⟨0,0,0,det g h * lo k.a⟩ := by
  unfold triple
  rw [comm_formula g h, comm_formula]
  cases k with | mk a b c d =>
  simp [commC,det,mul]
  rw [dcross, BitVec.mul_comm]

private theorem det_obstruction : ∀ a b A B : BitVec 1,
    ¬ (a=0 ∧ b=0) → ¬ (A=0 ∧ B=0) → ¬ (a=A ∧ b=B) →
    (a*B+A*b)*a ≠ 0 ∨ (a*B+A*b)*A ≠ 0 := by decide +kernel

theorem triple_obstruction (g h : G) (hg : ¬ evenG g) (hh : ¬ evenG h)
    (hne : ¬ sameRed g h) : triple g h g ≠ one ∨ triple g h h ≠ one := by
  rw [triple_formula, triple_formula]
  rcases det_obstruction (lo g.a) (lo g.b) (lo h.a) (lo h.b) hg hh hne with hx | hy
  · left; intro he; exact hx (congrArg G.d he)
  · right; intro he; exact hy (congrArg G.d he)

theorem triple_central (g h k w : G) : comm (triple g h k) w = one := by
  rw [triple_formula, comm_formula]
  cases w
  simp [commC,det,mul,one]
  have hadd : ∀ x y : BitVec 1, x+y+(y+x)=0 := by decide +kernel
  exact hadd _ _

theorem triple_nontrivial : triple ⟨1,0,0,0⟩ ⟨0,1,0,0⟩ ⟨1,0,0,0⟩ ≠ one := by
  decide +kernel

theorem no_class_two_quotient (S : G → Prop) (f : G → Q)
    (hclosed : ∀ g h, S g → S h → S (mul g h))
    (hzero : f one = zero)
    (hhom : ∀ g h, S g → S h → f (mul g h) = add (f g) (f h))
    (hclass : ∀ g h, S g → S h → triple g h g = one ∧ triple g h h = one)
    (hsurj : ∀ q, ∃ g, S g ∧ f g = q) : False := by
  have hk : ∀ g, S g → evenG g → evenQ (f g) := by
    intro g hg he
    apply even_of_double_zero
    rw [← hhom g g hg hg, ← sq, kernel_square g he, hzero]
  obtain ⟨g,hg,hfg⟩ := hsurj ⟨1,0⟩
  obtain ⟨h,hh,hfh⟩ := hsurj ⟨0,1⟩
  have ng : ¬ evenG g := by
    intro he
    have H := hk g hg he
    rw [hfg] at H
    simp [evenQ,lo] at H
  have nh : ¬ evenG h := by
    intro he
    have H := hk h hh he
    rw [hfh] at H
    simp [evenQ,lo] at H
  have nd : ¬ sameRed g h := by
    intro he
    have H := hk (mul g h) (hclosed g h hg hh) (same_red_product g h he)
    rw [hhom g h hg hh,hfg,hfh] at H
    simp [evenQ,add,lo] at H
  rcases triple_obstruction g h ng nh nd with H | H
  · exact H (hclass g h hg hh).1
  · exact H (hclass g h hg hh).2

-- All six independent bits are represented: explicit bijection with BitVec 6.
def pack (g : G) : BitVec 6 := ((g.a.append g.b).append g.c).append g.d
def unpack (x : BitVec 6) : G :=
  ⟨x.extractLsb' 4 2, x.extractLsb' 2 2, x.extractLsb' 1 1, x.extractLsb' 0 1⟩
private theorem unpack_pack_fin : ∀ a b : BitVec 2, ∀ c d : BitVec 1,
    unpack (pack ⟨a,b,c,d⟩) = ⟨a,b,c,d⟩ := by decide +kernel

theorem unpack_pack (g : G) : unpack (pack g) = g := by
  cases g with | mk a b c d => exact unpack_pack_fin a b c d

theorem pack_unpack : ∀ x : BitVec 6, pack (unpack x) = x := by decide +kernel

#print axioms low_add
#print axioms high_add
#print axioms assoc
#print axioms left_id
#print axioms right_id
#print axioms fourth
#print axioms left_inv
#print axioms right_inv
#print axioms proj_mul
#print axioms proj_surj
#print axioms kernel_square
#print axioms same_red_product
#print axioms even_of_double_zero
#print axioms left_cancel
#print axioms comm_mul
#print axioms comm_formula
#print axioms triple_formula
#print axioms triple_obstruction
#print axioms triple_central
#print axioms triple_nontrivial
#print axioms no_class_two_quotient
#print axioms unpack_pack
#print axioms pack_unpack
end Halasi36
