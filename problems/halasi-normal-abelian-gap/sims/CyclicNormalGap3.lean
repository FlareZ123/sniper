import Std

namespace CyclicNormalGap3

set_option linter.unusedSimpArgs false

-- Exact characteristic-two specialization of the cyclic cocycle construction.
abbrev Vec (n : Nat) := Fin n -> Bool

def z {n : Nat} : Vec n := fun _ => false
def plus {n : Nat} (x y : Vec n) : Vec n := fun i => xor (x i) (y i)

theorem plus_assoc {n : Nat} (x y w : Vec n) : plus (plus x y) w = plus x (plus y w) := by
  funext i; simp [plus, Bool.xor_assoc]
theorem plus_comm {n : Nat} (x y : Vec n) : plus x y = plus y x := by
  funext i; simp [plus, Bool.xor_comm]
theorem plus_z {n : Nat} (x : Vec n) : plus x z = x := by
  funext i; simp [plus, z]
theorem z_plus {n : Nat} (x : Vec n) : plus z x = x := by
  rw [plus_comm, plus_z]
theorem plus_self {n : Nat} (x : Vec n) : plus x x = z := by
  funext i; simp [plus,z]
theorem plus_cancel {n : Nat} (x y : Vec n) : plus (plus x y) y = x := by
  rw [plus_assoc, plus_self, plus_z]
theorem plus_left_cancel {n : Nat} (x y w : Vec n) (h : plus x y = plus x w) : y = w := by
  have hh := congrArg (fun v => plus v x) h
  rw [plus_comm x y, plus_cancel, plus_comm x w, plus_cancel] at hh
  exact hh

theorem plus4 {n : Nat} (a b c d : Vec n) : plus (plus a b) (plus c d) = plus (plus a c) (plus b d) := by
  funext i; simp only [plus]; cases a i <;> cases b i <;> cases c i <;> cases d i <;> rfl

structure Form (d s : Nat) where
  B : Vec d -> Vec d -> Vec s
  left_add : ∀ x y w, B (plus x y) w = plus (B x w) (B y w)
  right_add : ∀ x y w, B x (plus y w) = plus (B x y) (B x w)
  left_zero : ∀ x, B z x = z
  right_zero : ∀ x, B x z = z

structure Base (d s : Nat) where
  x0 : Vec d
  x1 : Vec d
  z0 : Vec s
  z1 : Vec s

variable {d s : Nat} (F : Form d s)

def oneB : Base d s := ⟨z,z,z,z⟩
def mulB (a b : Base d s) : Base d s :=
  ⟨plus a.x0 b.x0, plus a.x1 b.x1,
   plus (plus a.z0 b.z0) (F.B a.x0 b.x1),
   plus (plus a.z1 b.z1) (F.B a.x1 b.x0)⟩
def invB (a : Base d s) : Base d s :=
  ⟨a.x0,a.x1,plus a.z0 (F.B a.x0 a.x1),plus a.z1 (F.B a.x1 a.x0)⟩
def swapB (a : Base d s) : Base d s := ⟨a.x1,a.x0,a.z1,a.z0⟩

@[ext] theorem Base.ext (a b : Base d s) (h0 : a.x0 = b.x0) (h1 : a.x1 = b.x1)
    (h2 : a.z0 = b.z0) (h3 : a.z1 = b.z1) : a = b := by
  cases a; cases b; simp_all

theorem mulB_assoc (a b c : Base d s) : mulB F (mulB F a b) c = mulB F a (mulB F b c) := by
  apply Base.ext
  · simp [mulB,plus_assoc]
  · simp [mulB,plus_assoc]
  · simp only [mulB,F.left_add,F.right_add]
    funext i; simp only [plus]
    cases a.z0 i <;> cases b.z0 i <;> cases c.z0 i <;>
      cases F.B a.x0 b.x1 i <;> cases F.B a.x0 c.x1 i <;> cases F.B b.x0 c.x1 i <;> rfl
  · simp only [mulB,F.left_add,F.right_add]
    funext i; simp only [plus]
    cases a.z1 i <;> cases b.z1 i <;> cases c.z1 i <;>
      cases F.B a.x1 b.x0 i <;> cases F.B a.x1 c.x0 i <;> cases F.B b.x1 c.x0 i <;> rfl

theorem oneB_mul (a : Base d s) : mulB F oneB a = a := by
  apply Base.ext <;> simp [mulB,oneB,z_plus,plus_z,F.left_zero]
theorem mulB_one (a : Base d s) : mulB F a oneB = a := by
  apply Base.ext <;> simp [mulB,oneB,z_plus,plus_z,F.right_zero]
theorem mulB_inv (a : Base d s) : mulB F a (invB F a) = oneB := by
  apply Base.ext <;> simp [mulB,invB,oneB,plus_assoc,plus_self,z_plus,plus_z]
theorem invB_mul (a : Base d s) : mulB F (invB F a) a = oneB := by
  apply Base.ext <;> simp only [mulB,invB,oneB,plus_self]
  all_goals funext i; simp only [plus,z]; cases a.z0 i <;> cases a.z1 i <;>
    cases F.B a.x0 a.x1 i <;> cases F.B a.x1 a.x0 i <;> rfl

theorem swapB_mul (a b : Base d s) : swapB (mulB F a b) = mulB F (swapB a) (swapB b) := rfl
theorem swapB_swap (a : Base d s) : swapB (swapB a) = a := rfl
theorem swapB_one : swapB (oneB : Base d s) = oneB := rfl

structure G (d s : Nat) where
  a : Base d s
  flip : Bool

@[ext] theorem G.ext (g h : G d s) (ha : g.a = h.a) (hf : g.flip = h.flip) : g = h := by
  cases g; cases h; simp_all

def act (f : Bool) (a : Base d s) := if f then swapB a else a

def one : G d s := ⟨oneB,false⟩
def mul (g h : G d s) : G d s := ⟨mulB F g.a (act g.flip h.a),xor g.flip h.flip⟩
def inv (g : G d s) : G d s := ⟨act g.flip (invB F g.a),g.flip⟩

theorem act_mul (f : Bool) (a b : Base d s) : act f (mulB F a b) = mulB F (act f a) (act f b) := by
  cases f <;> rfl
theorem act_act (f h : Bool) (a : Base d s) : act f (act h a) = act (xor f h) a := by
  cases f <;> cases h <;> rfl
theorem act_one (f : Bool) : act f (oneB : Base d s) = oneB := by cases f <;> rfl

theorem mul_assoc (g h k : G d s) : mul F (mul F g h) k = mul F g (mul F h k) := by
  apply G.ext
  · simp only [mul,act_mul,act_act,mulB_assoc]
  · simp [mul,Bool.xor_assoc]
theorem one_mul (g : G d s) : mul F one g = g := by
  apply G.ext <;> simp [mul,one,act,oneB_mul]
theorem mul_one (g : G d s) : mul F g one = g := by
  apply G.ext <;> simp [mul,one,act_one,mulB_one]
theorem mul_inv (g : G d s) : mul F g (inv F g) = one := by
  apply G.ext
  · change mulB F g.a (act g.flip (act g.flip (invB F g.a))) = oneB
    rw [act_act]; simp [act,mulB_inv]
  · simp [mul,inv,one]
theorem inv_mul (g : G d s) : mul F (inv F g) g = one := by
  apply G.ext
  · simp only [mul,inv,one]
    rw [← act_mul, invB_mul,act_one]
  · simp [mul,inv,one]

-- Embedding the base and the elementary abelian one-slot subgroup.
def emb (a : Base d s) : G d s := ⟨a,false⟩
def slot (x : Vec d) (u v : Vec s) : G d s := emb ⟨x,z,u,v⟩
def shift : G d s := ⟨oneB,true⟩

theorem emb_mul (a b : Base d s) : mul F (emb a) (emb b) = emb (mulB F a b) := rfl
theorem slot_mul (x y : Vec d) (u v u' v' : Vec s) :
    mul F (slot x u v) (slot y u' v') = slot (plus x y) (plus u u') (plus v v') := by
  apply G.ext
  · apply Base.ext <;> simp [mul,emb,slot,mulB,act,plus_self,F.left_zero,F.right_zero,plus_z]
  · rfl

theorem shift_conj (a : Base d s) : mul F (mul F shift (emb a)) shift = emb (swapB a) := by
  apply G.ext
  · simp [shift,emb,mul,act,oneB_mul,swapB_one,mulB_one]
  · rfl

theorem diagonal_commute (x y : Vec d) (u v u' v' : Vec s) :
    mulB F ⟨x,x,u,v⟩ ⟨y,y,u',v'⟩ = mulB F ⟨y,y,u',v'⟩ ⟨x,x,u,v⟩ ↔ F.B x y = F.B y x := by
  constructor
  · intro h
    have hh := congrArg Base.z0 h
    change plus (plus u u') (F.B x y) = plus (plus u' u) (F.B y x) at hh
    rw [plus_comm u' u] at hh
    exact plus_left_cancel _ _ _ hh
  · intro h; apply Base.ext
    · exact plus_comm _ _
    · exact plus_comm _ _
    · change plus (plus u u') (F.B x y) = plus (plus u' u) (F.B y x)
      rw [h,plus_comm u u']
    · change plus (plus v v') (F.B x y) = plus (plus v' v) (F.B y x)
      rw [h,plus_comm v v']

-- A normal abelian subgroup is represented by its exact membership predicate.
structure NormalAbelian (P : G d s -> Prop) : Prop where
  one_mem : P one
  mul_mem : ∀ {g h}, P g -> P h -> P (mul F g h)
  inv_mem : ∀ {g}, P g -> P (inv F g)
  conj_mem : ∀ g {h}, P h -> P (mul F (mul F g h) (inv F g))
  commute : ∀ {g h}, P g -> P h -> mul F g h = mul F h g

-- An outside element yields all diagonal projections by normality.
def diagComm (g : G d s) (x : Vec d) : G d s :=
  mul F g (mul F (mul F (slot x z z) (inv F g)) (inv F (slot x z z)))

theorem diagComm_mem (P : G d s -> Prop) (hP : NormalAbelian F P) (g : G d s) (hg : P g) (x : Vec d) :
    P (diagComm F g x) := hP.mul_mem hg (hP.conj_mem _ (hP.inv_mem hg))

theorem diagComm_flip (g : G d s) (x : Vec d) : (diagComm F g x).flip = false := by
  cases g with
  | mk a f => cases f <;> rfl

theorem diagComm_x0 (g : G d s) (hf : g.flip = true) (x : Vec d) : (diagComm F g x).a.x0 = x := by
  cases g with
  | mk a f => simp only [G.flip] at hf; subst f
              simp [diagComm,mul,slot,emb,inv,act,mulB,invB,swapB,plus_z,z_plus,plus_self,plus_assoc]
              rw [← plus_assoc, plus_self, z_plus]

theorem diagComm_x1 (g : G d s) (hf : g.flip = true) (x : Vec d) : (diagComm F g x).a.x1 = x := by
  cases g with
  | mk a f => simp only [G.flip] at hf; subst f
              simp [diagComm,mul,slot,emb,inv,act,mulB,invB,swapB,plus_z,z_plus,plus_self,plus_assoc]
              rw [plus_comm x a.x1, ← plus_assoc, plus_self, z_plus]

-- Commutativity of elements with diagonal projections forces symmetry of B.
theorem group_diag_commute (g h : G d s) (hg : g.flip = false) (hh : h.flip = false)
    (x y : Vec d) (gx0 : g.a.x0 = x) (gx1 : g.a.x1 = x)
    (hy0 : h.a.x0 = y) (hy1 : h.a.x1 = y) (hc : mul F g h = mul F h g) : F.B x y = F.B y x := by
  have eq := congrArg (fun k : G d s => k.a.z0) hc
  simp only [mul,act,hg,hh,if_false,mulB,gx0,gx1,hy0,hy1,Bool.false_eq_true] at eq
  rw [plus_comm h.a.z0 g.a.z0] at eq
  exact plus_left_cancel _ _ _ eq

theorem normal_contained_in_base (P : G d s -> Prop) (hP : NormalAbelian F P)
    (hnonsym : ∃ x y, F.B x y ≠ F.B y x) (g : G d s) (hg : P g) : g.flip = false := by
  cases hf : g.flip
  · rfl
  · obtain ⟨x,y,hxy⟩ := hnonsym
    have hc := hP.commute (diagComm_mem F P hP g hg x) (diagComm_mem F P hP g hg y)
    exact False.elim (hxy (group_diag_commute F _ _ (diagComm_flip F g x) (diagComm_flip F g y) x y
      (diagComm_x0 F g hf x) (diagComm_x1 F g hf x) (diagComm_x0 F g hf y) (diagComm_x1 F g hf y) hc))

def proj (g : G d s) : Vec d × Vec d := (g.a.x0,g.a.x1)
def inS (P : G d s -> Prop) (v : Vec d × Vec d) : Prop := ∃ g, P g ∧ g.flip = false ∧ proj g = v

def pairPlus (v w : Vec d × Vec d) : Vec d × Vec d := (plus v.1 w.1,plus v.2 w.2)
def pairSwap (v : Vec d × Vec d) : Vec d × Vec d := (v.2,v.1)
def diff (v : Vec d × Vec d) : Vec d := plus v.1 v.2

theorem S_add (P : G d s -> Prop) (hP : NormalAbelian F P) {v w : Vec d × Vec d}
    (hv : inS P v) (hw : inS P w) : inS P (pairPlus v w) := by
  obtain ⟨g,hg,hgf,heq⟩ := hv
  obtain ⟨h,hh,hhf,heq'⟩ := hw
  subst v; subst w
  refine ⟨mul F g h,hP.mul_mem hg hh,?_,?_⟩
  · simp [mul,hgf,hhf]
  · simp [mul,act,hgf,proj,mulB,pairPlus]

theorem inv_shift : inv F (shift : G d s) = shift := by
  apply G.ext
  · apply Base.ext <;> simp [inv,shift,act,swapB,invB,oneB,F.left_zero,plus_self]
  · rfl

theorem S_swap (P : G d s -> Prop) (hP : NormalAbelian F P) {v : Vec d × Vec d}
    (hv : inS P v) : inS P (pairSwap v) := by
  obtain ⟨g,hg,hgf,heq⟩ := hv
  have hge : emb g.a = g := G.ext _ _ rfl hgf.symm
  refine ⟨emb (swapB g.a),?_,rfl,?_⟩
  · rw [← shift_conj F g.a,hge]
    simpa only [inv_shift F] using hP.conj_mem shift hg
  · rw [← heq]; rfl

-- The fixed diagonal projection of the subgroup is an isotropic subspace.
def fixed (P : G d s -> Prop) := {x : Vec d // inS P (x,x)}

theorem fixed_isotropic (P : G d s -> Prop) (hP : NormalAbelian F P) (x y : fixed P) : F.B x.val y.val = F.B y.val x.val := by
  obtain ⟨g,hg,hgf,heq⟩ := x.property
  obtain ⟨h,hh,hhf,heq'⟩ := y.property
  exact group_diag_commute F g h hgf hhf x.val y.val
    (congrArg Prod.fst heq) (congrArg Prod.snd heq) (congrArg Prod.fst heq') (congrArg Prod.snd heq') (hP.commute hg hh)

theorem fixed_add (P : G d s -> Prop) (hP : NormalAbelian F P) (x y : fixed P) : inS P (plus x.val y.val,plus x.val y.val) :=
  S_add F P hP x.property y.property

theorem diff_fixed (P : G d s -> Prop) (hP : NormalAbelian F P) {v : Vec d × Vec d}
    (hv : inS P v) : inS P (diff v,diff v) := by
  have hh := S_add F P hP hv (S_swap F P hP hv)
  simpa only [pairPlus,pairSwap,diff,plus_comm v.2 v.1] using hh

def hasFiber (P : G d s -> Prop) (x : Vec d) : Prop := ∃ v, inS P v ∧ diff v = x

noncomputable def rep (P : G d s -> Prop) (x : Vec d) : Vec d × Vec d := by
  classical
  exact if h : hasFiber P x then Classical.choose h else (z,z)

theorem rep_spec (P : G d s -> Prop) (x : Vec d) (h : hasFiber P x) : inS P (rep P x) ∧ diff (rep P x) = x := by
  unfold rep; rw [dif_pos h]; exact Classical.choose_spec h

theorem same_diff (v w : Vec d × Vec d) (h : diff v = diff w) : plus v.1 w.1 = plus v.2 w.2 := by
  funext i; have hi := congrFun h i
  simp only [diff,plus] at hi ⊢
  cases hv0 : v.1 i <;> cases hv1 : v.2 i <;> cases hw0 : w.1 i <;> cases hw1 : w.2 i <;> simp_all

theorem fiber_fixed (P : G d s -> Prop) (hP : NormalAbelian F P) {v : Vec d × Vec d}
    (hv : inS P v) : inS P (plus v.1 (rep P (diff v)).1,plus v.1 (rep P (diff v)).1) := by
  have hr := rep_spec P (diff v) ⟨v,hv,rfl⟩
  have heq := same_diff v (rep P (diff v)) hr.2.symm
  have hs := S_add F P hP hv hr.1
  simp only [pairPlus,← heq] at hs
  exact hs

-- Exact injection |A| <= |fixed(A)|^2 * 2^(2*s), not merely a dimension assertion.
abbrev Code (P : G d s -> Prop) := fixed P × fixed P × Vec s × Vec s

noncomputable def encode (P : G d s -> Prop) (hP : NormalAbelian F P)
    (hnonsym : ∃ x y, F.B x y ≠ F.B y x) (g : {g : G d s // P g}) : Code P := by
  have hs : inS P (proj g.val) := ⟨g.val,g.property,normal_contained_in_base F P hP hnonsym g.val g.property,rfl⟩
  exact (⟨diff (proj g.val),diff_fixed F P hP hs⟩,
    ⟨plus g.val.a.x0 (rep P (diff (proj g.val))).1,fiber_fixed F P hP hs⟩,g.val.a.z0,g.val.a.z1)

noncomputable def decode (P : G d s -> Prop) (c : Code P) : G d s :=
  let x := plus c.2.1.val (rep P c.1.val).1
  emb ⟨x,plus x c.1.val,c.2.2.1,c.2.2.2⟩

theorem decode_encode (P : G d s -> Prop) (hP : NormalAbelian F P)
    (hnonsym : ∃ x y, F.B x y ≠ F.B y x) (g : {g : G d s // P g}) : decode P (encode F P hP hnonsym g) = g.val := by
  apply G.ext
  · apply Base.ext
    · simp [decode,encode,emb,plus_cancel]
    · simp [decode,encode,emb,plus_cancel,diff,proj,← plus_assoc,plus_self,z_plus]
    · rfl
    · rfl
  · exact (normal_contained_in_base F P hP hnonsym g.val g.property).symm

theorem encode_injective (P : G d s -> Prop) (hP : NormalAbelian F P)
    (hnonsym : ∃ x y, F.B x y ≠ F.B y x) : Function.Injective (encode F P hP hnonsym) := by
  intro a b h
  have hh := congrArg (decode P) h
  rw [decode_encode,decode_encode] at hh
  exact Subtype.ext hh

-- A finite parameter witness for both factor-two failures, once the
-- alternating-form counting lemma supplies |fixed(A)| <= 2^9.
theorem numerical_witness : 2*81+2*19+1=201 ∧ 81+2*19=119 ∧ 2*(2*9+2*19) < 119 ∧ 19*9 > 2*81 := by decide

#print axioms mulB_assoc
#print axioms oneB_mul
#print axioms mulB_one
#print axioms mulB_inv
#print axioms invB_mul
#print axioms swapB_mul
#print axioms mul_assoc
#print axioms one_mul
#print axioms mul_one
#print axioms mul_inv
#print axioms inv_mul
#print axioms slot_mul
#print axioms shift_conj
#print axioms diagonal_commute
#print axioms diagComm_mem
#print axioms diagComm_flip
#print axioms diagComm_x0
#print axioms diagComm_x1
#print axioms group_diag_commute
#print axioms normal_contained_in_base
#print axioms S_add
#print axioms S_swap
#print axioms fixed_isotropic
#print axioms fixed_add
#print axioms diff_fixed
#print axioms rep_spec
#print axioms same_diff
#print axioms fiber_fixed
#print axioms decode_encode
#print axioms encode_injective
#print axioms numerical_witness

end CyclicNormalGap3
