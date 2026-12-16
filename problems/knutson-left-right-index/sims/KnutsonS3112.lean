import Std

/-! Independent arithmetic of the S3 Knutson index calculation.
The manuscript supplies the group-ring and Eisenstein-integer lifting bridge. -/
namespace KnutsonS3112

structure Eis where
  re : Int
  im : Int
  deriving DecidableEq, Repr

def mul (a b : Eis) : Eis := ⟨a.re*b.re-a.im*b.im, a.re*b.im+a.im*b.re-a.im*b.im⟩
def conj (a : Eis) : Eis := ⟨a.re-a.im,-a.im⟩
def norm (a : Eis) : Int := a.re*a.re-a.re*a.im+a.im*a.im
def residue (a : Eis) : Int := (a.re+a.im)%3
def lam : Eis := ⟨1,-1⟩
def one : Eis := ⟨1,0⟩
def unit : Eis := ⟨1,1⟩

theorem norm_mul (a b : Eis) : norm (mul a b) = norm a * norm b := by
  cases a; cases b
  simp [mul, norm]
  grind

theorem norm_conj (a : Eis) : norm (conj a) = norm a := by
  cases a
  simp [conj, norm]
  grind

theorem norm_lam : norm lam = 3 := by decide

theorem conjugate_lam : conj lam = mul lam unit := by decide

theorem residue_conj (a : Eis) : residue (conj a) = residue a := by
  cases a
  simp [conj,residue]
  omega

theorem residue_mul (a b : Eis) : residue (mul a b) = (residue a * residue b)%3 := by
  cases a with
  | mk x y =>
    cases b with
    | mk u v =>
      simp [residue, mul]
      have he : x*u-y*v+(x*v+y*u-y*v) = (x+y)*(u+v)-3*(y*v) := by grind
      rw [he]
      rw [Int.sub_emod]
      simp [Int.mul_emod]

-- Dividing by lambda changes coordinates integrally exactly at residue zero.
theorem lam_divisible (a : Eis) : residue a = 0 ↔ ∃ b : Eis, mul lam b = a := by
  constructor
  · intro h
    cases a with
    | mk x y =>
      refine ⟨⟨(2*x-y)/3,(x+y)/3⟩,?_⟩
      simp [mul,lam,residue] at *
      constructor <;> omega
  · rintro ⟨b,hb⟩
    rw [← hb,residue_mul]
    simp [residue,lam]

-- Norm is nonnegative, zero precisely at zero, and vanishes modulo 3
-- precisely when the element is divisible by lambda.
theorem norm_twice (a : Eis) : 4*norm a = (2*a.re-a.im)*(2*a.re-a.im)+3*a.im*a.im := by
  simp [norm]
  grind

theorem norm_nonnegative (a : Eis) : 0 ≤ norm a := by
  have h := norm_twice a
  have h1 : 0 ≤ (2*a.re-a.im)*(2*a.re-a.im) := by simpa [Int.pow_succ] using Int.sq_nonneg (2*a.re-a.im)
  have h2 : 0 ≤ a.im*a.im := by simpa [Int.pow_succ] using Int.sq_nonneg a.im
  have h3 : 0 ≤ 3*a.im*a.im := by
    rw [Int.mul_assoc]
    exact Int.mul_nonneg (by decide) h2
  omega

theorem norm_mod (a : Eis) : norm a % 3 = (residue a * residue a) % 3 := by
  have he : norm a = (a.re+a.im)*(a.re+a.im)-3*(a.re*a.im) := by
    simp [norm]
    grind
  rw [he, Int.sub_emod]
  simp [residue, Int.mul_emod]

theorem norm_div3_iff (a : Eis) : norm a % 3 = 0 ↔ residue a = 0 := by
  rw [norm_mod]
  have hp : 0 ≤ residue a := Int.emod_nonneg _ (by decide)
  have hq : residue a < 3 := Int.emod_lt_of_pos _ (by decide)
  have hr : residue a = 0 ∨ residue a = 1 ∨ residue a = 2 := by omega
  rcases hr with h | h | h <;> simp [h]

-- If the two nonnegative triples have positive sums divisible by three,
-- dimension >= 6 is forced.  At dimension 6, each sum is exactly three.
theorem min_dimension (a b : Nat) (ha : 0<a) (hb : 0<b)
    (h3a : a%3=0) (h3b : b%3=0) : 6≤a+b := by omega

theorem min_dimension_equal (a b : Nat) (ha : 0<a) (hb : 0<b)
    (h3a : a%3=0) (h3b : b%3=0) (h : a+b=6) : a=3 ∧ b=3 := by omega

def eval (x y z : Nat) : Eis := ⟨(x:Int)-(z:Int),(y:Int)-(z:Int)⟩

theorem eval_residue (x y z : Nat) : residue (eval x y z) = ((x:Int)+(y:Int)+(z:Int))%3 := by
  simp [residue,eval]
  omega

-- At sum 3 the only triples of norm with odd 3-adic valuation are
-- permutations of (0,1,2). All possibilities are certified here.
def is012 (x y z : Nat) : Prop :=
  (x=0 ∧ y=1 ∧ z=2) ∨ (x=0 ∧ y=2 ∧ z=1) ∨
  (x=1 ∧ y=0 ∧ z=2) ∨ (x=1 ∧ y=2 ∧ z=0) ∨
  (x=2 ∧ y=0 ∧ z=1) ∨ (x=2 ∧ y=1 ∧ z=0)

instance (x y z : Nat) : Decidable (is012 x y z) := by unfold is012; infer_instance

theorem triples_small : ∀ x y z : Fin 4, x.val+y.val+z.val=3 →
    (norm (eval x.val y.val z.val)=0 ∨ norm (eval x.val y.val z.val)=9 ∨
    norm (eval x.val y.val z.val)=3) ∧
    (norm (eval x.val y.val z.val)=3 ↔ is012 x.val y.val z.val) := by decide +kernel

theorem triples_sum3 (x y z : Nat) (h : x+y+z=3) :
    (norm (eval x y z)=0 ∨ norm (eval x y z)=9 ∨ norm (eval x y z)=3) ∧
    (norm (eval x y z)=3 ↔ is012 x y z) := by
  exact triples_small ⟨x,by omega⟩ ⟨y,by omega⟩ ⟨z,by omega⟩ h

-- Independent group realization: R^i S^b with the semidirect law,
-- not the author's lexicographic multiplication table.
abbrev G := Fin 3 × Bool

def gm (g h : G) : G :=
  (if g.2 then g.1-h.1 else g.1+h.1, xor g.2 h.2)
def gi (g : G) : G := (if g.2 then g.1 else -g.1,g.2)
def ge : G := (0,false)
def elems : List G := [(0,false),(1,false),(2,false),(0,true),(1,true),(2,true)]

theorem group_semidirect : (∀ a b c : G, gm (gm a b) c = gm a (gm b c)) ∧
    (∀ a : G, gm ge a=a ∧ gm a ge=a ∧ gm (gi a) a=ge ∧ gm a (gi a)=ge) := by
  simp only [Prod.forall, Bool.forall_bool]
  decide +kernel

abbrev ZG := G → Int

def convolution (x y : ZG) (g : G) : Int :=
  (elems.map fun h => x h * y (gm (gi h) g)).sum

def vec (a b c d e f : Int) : ZG := fun g =>
  if g.2 then ([d,e,f].getD g.1.val 0) else ([a,b,c].getD g.1.val 0)

def x : ZG := vec 2 1 0 2 1 0
def y : ZG := vec (-1) 0 0 1 1 0
def z : ZG := vec 1 1 0 0 1 0

theorem right_witness : ∀ g : G, convolution y x g=1 := by
  simp only [Prod.forall, Bool.forall_bool]
  decide +kernel
theorem left_witness : ∀ g : G, convolution x z g=3 := by
  simp only [Prod.forall, Bool.forall_bool]
  decide +kernel

-- In the independent coordinate order the obstruction is at R^2 and R^2 S.
theorem row_pair (w : ZG) : convolution x w (2,false) + convolution x w (2,true) =
    3*(w (1,false)+w (2,false)+w (1,true)+w (2,true)) := by
  simp [convolution,elems,x,vec,gm,gi,
    show -(0:Fin 3)+2=2 by decide, show -(1:Fin 3)+2=1 by decide]
  omega

theorem exact_indices : (∃ w : ZG, ∀ g : G, convolution w x g=1) ∧
    (∃ w : ZG, ∀ g : G, convolution x w g=3) ∧
    (∀ (w : ZG) (n : Int), (∀ g : G, convolution x w g=n) → 3 ∣ n) := by
  refine ⟨⟨y,right_witness⟩,⟨z,left_witness⟩,?_⟩
  intro w n h
  have hh := row_pair w
  rw [h,h] at hh
  omega

#print axioms norm_mul
#print axioms norm_conj
#print axioms norm_lam
#print axioms conjugate_lam
#print axioms residue_conj
#print axioms residue_mul
#print axioms lam_divisible
#print axioms norm_nonnegative
#print axioms norm_div3_iff
#print axioms min_dimension
#print axioms min_dimension_equal
#print axioms eval_residue
#print axioms triples_sum3
#print axioms group_semidirect
#print axioms exact_indices
end KnutsonS3112
