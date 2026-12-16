import Lean
open Lean.Grind
namespace PerfectCommutatorPair43
variable {B : Type} [Ring B]
variable {E : Type} [IntModule E]

def comm (x y : B) : B := x*y-y*x

theorem comm_swap (x y : B) : comm x y = -(comm y x) := by
  unfold comm
  grind

theorem comm_add_left (x y z : B) : comm (x+y) z = comm x z + comm y z := by
  unfold comm
  grind

theorem comm_add_right (x y z : B) : comm x (y+z) = comm x y + comm x z := by
  unfold comm
  grind

theorem comm_neg_left (x y : B) : comm (-x) y = -(comm x y) := by
  unfold comm
  grind

theorem jacobi (a b c : B) : comm (comm a b) c + comm (comm b c) a + comm (comm c a) b = 0 := by
  unfold comm
  grind

structure Bilin (f : B → B → E) : Prop where
  addL : ∀ a b c, f (a+b) c = f a c + f b c
  addR : ∀ a b c, f a (b+c) = f a b + f a c
  negL : ∀ a b, f (-a) b = -(f a b)
  negR : ∀ a b, f a (-b) = -(f a b)
  zeroL : ∀ b, f 0 b = 0
  zeroR : ∀ a, f a 0 = 0

def sumComm (xs : List (B × B)) : B := xs.foldr (fun p t => comm p.1 p.2 + t) 0

theorem extendL (f : B → B → E) (hf : Bilin f) (y : B)
    (xs : List (B × B)) (h : ∀ a b, f (comm a b) y = 0) : f (sumComm xs) y = 0 := by
  induction xs with
  | nil => exact hf.zeroL y
  | cons p xs ih =>
    simp only [sumComm, List.foldr_cons]
    rw [hf.addL, h]
    have ht := ih
    unfold sumComm at ht
    rw [ht]
    grind

/-- Over any 2-torsion-free additive target, the alternating four-tensor
    obtained from shared-commutator annihilation has the indicated signs. -/
def T (f : B → B → E) (a b c d : B) : E := f (comm a b) (comm c d)

theorem t12 (f : B → B → E) (hf : Bilin f) (a b c d : B) : T f b a c d = -(T f a b c d) := by
  unfold T
  rw [comm_swap b a, hf.negL]

theorem t34 (f : B → B → E) (hf : Bilin f) (a b c d : B) : T f a b d c = -(T f a b c d) := by
  unfold T
  rw [comm_swap d c, hf.negR]

theorem t13 (f : B → B → E) (hf : Bilin f)
    (h : ∀ a b d, T f a b a d = 0) (a b c d : B) : T f c b a d = -(T f a b c d) := by
  have hh := h (a+c) b d
  unfold T at hh h ⊢
  rw [comm_add_left, comm_add_left, hf.addL, hf.addR, hf.addR, h, h] at hh
  grind

theorem t23 (f : B → B → E) (hf : Bilin f)
    (h : ∀ a b d, T f a b a d = 0) (a b c d : B) : T f a c b d = -(T f a b c d) := by
  have h1 := t12 f hf a c b d
  have h2 := t13 f hf h c a b d
  have h3 := t12 f hf b a c d
  grind

/-- Each cyclic Jacobi sum in the bracketed first argument vanishes. -/
theorem tJacobi (f : B → B → E) (hf : Bilin f) (a b c d e : B) :
    T f (comm a b) c d e + T f (comm b c) a d e + T f (comm c a) b d e = 0 := by
  unfold T
  rw [← hf.addL, ← hf.addL, jacobi, hf.zeroL]

theorem tNegFirst (f : B → B → E) (hf : Bilin f) (a b c d : B) :
    T f (-a) b c d = -(T f a b c d) := by
  unfold T
  rw [comm_neg_left, hf.negL]

/-- The five-variable disjoint-edge comparison, without dividing by 3. -/
theorem selfAdjointOnComms (f : B → B → E) (hf : Bilin f)
    (h : ∀ a b d, T f a b a d = 0)
    (noTwo : ∀ z : E, z+z=0 → z=0)
    (a b c d e : B) :
    f (comm (comm a b) c) (comm d e) = f (comm a b) (comm (comm d e) c) := by
  -- Label the five positions a,b,c,d,e. For pair i<j, put the
  -- bracket first and multiply by the sign of the permutation.
  let a12 := T f (comm a b) c d e
  let a14 := T f (comm a d) b c e
  let a15 := -(T f (comm a e) b c d)
  let a24 := -(T f (comm b d) a c e)
  let a25 := T f (comm b e) a c d
  let a45 := T f (comm d e) a b c
  have h124 : a12+a14+a24=0 := by
    have hj := tJacobi f hf a b d c e
    have hn0 : T f (comm a b) d c e = -a12 := by
      rw [t23 f hf h (comm a b) c d e]
      all_goals dsimp [a12] <;> grind
    have hn1 : T f (comm b d) a c e = -a24 := by
      all_goals dsimp [a24] <;> grind
    have hn2 : T f (comm d a) b c e = -a14 := by
      rw [comm_swap d a, tNegFirst f hf]
      all_goals dsimp [a14] <;> grind
    rw [hn0,hn1,hn2] at hj
    grind
  have h125 : a12+a15+a25=0 := by
    have hj := tJacobi f hf a b e c d
    have hn0 : T f (comm a b) e c d = a12 := by
      rw [t23 f hf h (comm a b) c e d]
      rw [t34 f hf (comm a b) c d e]
      all_goals dsimp [a12] <;> grind
    have hn1 : T f (comm b e) a c d = a25 := by
      all_goals dsimp [a25] <;> grind
    have hn2 : T f (comm e a) b c d = a15 := by
      rw [comm_swap e a, tNegFirst f hf]
      all_goals dsimp [a15] <;> grind
    rw [hn0,hn1,hn2] at hj
    grind
  have h145 : a14+a15+a45=0 := by
    have hj := tJacobi f hf a d e b c
    have hn0 : T f (comm a d) e b c = a14 := by
      rw [t23 f hf h (comm a d) b e c]
      rw [t34 f hf (comm a d) b c e]
      all_goals dsimp [a14] <;> grind
    have hn1 : T f (comm d e) a b c = a45 := by
      all_goals dsimp [a45] <;> grind
    have hn2 : T f (comm e a) d b c = a15 := by
      rw [comm_swap e a, tNegFirst f hf]
      rw [t23 f hf h (comm a e) b d c]
      rw [t34 f hf (comm a e) b c d]
      all_goals dsimp [a15] <;> grind
    rw [hn0,hn1,hn2] at hj
    grind
  have h245 : a24+a25+a45=0 := by
    have hj := tJacobi f hf b d e a c
    have hn0 : T f (comm b d) e a c = -a24 := by
      rw [t23 f hf h (comm b d) a e c]
      rw [t34 f hf (comm b d) a c e]
      all_goals dsimp [a24] <;> grind
    have hn1 : T f (comm d e) b a c = -a45 := by
      rw [t23 f hf h (comm d e) a b c]
      all_goals dsimp [a45] <;> grind
    have hn2 : T f (comm e b) d a c = -a25 := by
      rw [comm_swap e b, tNegFirst f hf]
      rw [t23 f hf h (comm b e) a d c]
      rw [t34 f hf (comm b e) a c d]
      all_goals dsimp [a25] <;> grind
    rw [hn0,hn1,hn2] at hj
    grind
  have hh : (a12-a45)+(a12-a45)=0 := by
    calc
      (a12-a45)+(a12-a45) = (a12+a14+a24)+(a12+a15+a25)-(a14+a15+a45)-(a24+a25+a45) := by grind
      _ = 0 := by rw [h124,h125,h145,h245] <;> grind
  have hz := noTwo (a12-a45) hh
  have eq45 : a12=a45 := by
    calc
      a12 = (a12-a45)+a45 := by grind
      _ = a45 := by rw [hz, AddCommMonoid.add_comm, AddCommMonoid.add_zero]
  change T f (comm a b) c d e = T f a b (comm d e) c
  calc
    T f (comm a b) c d e = T f (comm d e) a b c := eq45
    _ = T f a b (comm d e) c := by
      rw [t12 f hf a (comm d e) b c, t23 f hf h a b (comm d e) c]
      grind

/-- Extend bilinear identities from commutator generators in both slots. -/
theorem extendL_eq (f g : B → B → E) (hf : Bilin f) (hg : Bilin g)
    (y : B) (xs : List (B × B)) (h : ∀ a b, f (comm a b) y = g (comm a b) y) :
    f (sumComm xs) y = g (sumComm xs) y := by
  induction xs with
  | nil => rw [show sumComm (B := B) [] = 0 from rfl, hf.zeroL, hg.zeroL]
  | cons p xs ih =>
    change f (comm p.1 p.2 + sumComm xs) y = g (comm p.1 p.2 + sumComm xs) y
    rw [hf.addL, hg.addL, h, ih]

theorem extendR_eq (f g : B → B → E) (hf : Bilin f) (hg : Bilin g)
    (x : B) (xs : List (B × B)) (h : ∀ a b, f x (comm a b) = g x (comm a b)) :
    f x (sumComm xs) = g x (sumComm xs) := by
  induction xs with
  | nil => rw [show sumComm (B := B) [] = 0 from rfl, hf.zeroR, hg.zeroR]
  | cons p xs ih =>
    change f x (comm p.1 p.2 + sumComm xs) = g x (comm p.1 p.2 + sumComm xs)
    rw [hf.addR, hg.addR, h, ih]

theorem comm_zero_left (x : B) : comm 0 x = 0 := by unfold comm <;> grind
theorem comm_zero_right (x : B) : comm x 0 = 0 := by unfold comm <;> grind

theorem preL (f : B → B → E) (hf : Bilin f) (c : B) : Bilin (fun x y => f (comm x c) y) := by
  refine ⟨?_,?_,?_,?_,?_,?_⟩
  · intro a b d; rw [comm_add_left,hf.addL]
  · intro a b d; exact hf.addR _ _ _
  · intro a b; rw [comm_neg_left,hf.negL]
  · intro a b; exact hf.negR _ _
  · intro b; rw [comm_zero_left,hf.zeroL]
  · intro a; exact hf.zeroR _

theorem preR (f : B → B → E) (hf : Bilin f) (c : B) : Bilin (fun x y => f x (comm y c)) := by
  refine ⟨?_,?_,?_,?_,?_,?_⟩
  · intro a b d; exact hf.addL _ _ _
  · intro a b d; rw [comm_add_left,hf.addR]
  · intro a b; exact hf.negL _ _
  · intro a b; rw [comm_neg_left,hf.negR]
  · intro b; exact hf.zeroL _
  · intro a; rw [comm_zero_left,hf.zeroR]

theorem selfAdjoint (f : B → B → E) (hf : Bilin f)
    (h : ∀ a b d, T f a b a d = 0)
    (noTwo : ∀ z : E, z+z=0 → z=0)
    (perfect : ∀ b : B, ∃ xs : List (B × B), sumComm xs = b)
    (x y c : B) : f (comm x c) y = f x (comm y c) := by
  obtain ⟨xs,hx⟩ := perfect x
  obtain ⟨ys,hy⟩ := perfect y
  let p := fun x y => f (comm x c) y
  let q := fun x y => f x (comm y c)
  have he : p (sumComm xs) (sumComm ys) = q (sumComm xs) (sumComm ys) := by
    apply extendL_eq p q (preL f hf c) (preR f hf c)
    intro a b
    apply extendR_eq p q (preL f hf c) (preR f hf c)
    intro d e
    exact selfAdjointOnComms f hf h noTwo a b c d e
  rw [hx,hy] at he
  exact he

/-- The commutator of two self-adjoint actions is skew-adjoint; since
    it is also self-adjoint, 2-torsion freeness kills it. -/
theorem nestedKill (f : B → B → E) (hf : Bilin f)
    (adj : ∀ x y c, f (comm x c) y = f x (comm y c))
    (noTwo : ∀ z : E, z+z=0 → z=0) (a b x y : B) :
    f (comm x (comm a b)) y = 0 := by
  have id (z : B) : comm z (comm a b) = comm (comm z a) b - comm (comm z b) a := by
    unfold comm <;> grind
  have hl : f (comm x (comm a b)) y = f x (comm (comm y b) a) - f x (comm (comm y a) b) := by
    rw [id x,AddCommGroup.sub_eq_add_neg,hf.addL,hf.negL,adj,adj,adj,adj]
    rw [AddCommGroup.sub_eq_add_neg]
  have hr : f (comm x (comm a b)) y = f x (comm (comm y a) b) - f x (comm (comm y b) a) := by
    rw [adj, id y,AddCommGroup.sub_eq_add_neg,hf.addR,hf.negR,← AddCommGroup.sub_eq_add_neg]
  apply noTwo
  calc
    f (comm x (comm a b)) y + f (comm x (comm a b)) y =
      (f x (comm (comm y b) a) - f x (comm (comm y a) b)) +
      (f x (comm (comm y a) b) - f x (comm (comm y b) a)) := by exact (congrArg (fun z => z + f (comm x (comm a b)) y) hl).trans (congrArg (fun z => (f x (comm (comm y b) a) - f x (comm (comm y a) b)) + z) hr)
    _ = 0 := by grind

/-- Main universal theorem: no symmetry assumption, no division by 3,
    and arbitrary finite additive commutator decompositions. -/
theorem perfectPairZero (f : B → B → E) (hf : Bilin f)
    (h : ∀ a b d, f (comm a b) (comm a d) = 0)
    (noTwo : ∀ z : E, z+z=0 → z=0)
    (perfect : ∀ b : B, ∃ xs : List (B × B), sumComm xs = b)
    (x y : B) : f x y = 0 := by
  have adj := selfAdjoint f hf h noTwo perfect
  have nk := nestedKill f hf adj noTwo
  have kill (u v w : B) : f (comm u v) w = 0 := by
    obtain ⟨ys,hy⟩ := perfect v
    rw [←hy]
    clear hy
    induction ys with
    | nil => rw [show sumComm (B := B) [] = 0 from rfl,comm_zero_right,hf.zeroL]
    | cons p ys ih =>
      change f (comm u (comm p.1 p.2 + sumComm ys)) w = 0
      rw [comm_add_right,hf.addL,nk,ih]
      grind
  obtain ⟨xs,hx⟩ := perfect x
  rw [←hx]
  exact extendL f hf y xs (fun a b => kill a b y)

#print axioms jacobi
#print axioms t13
#print axioms t23
#print axioms selfAdjointOnComms
#print axioms selfAdjoint
#print axioms nestedKill
#print axioms perfectPairZero

/-- A mixed pairing with alternating f(a,[b,c]) is symmetric on the
    whole of an additively perfect ring, including characteristic 3. -/
def U (f : B → B → E) (a b c : B) := f a (comm b c)

theorem u23 (f : B → B → E) (hf : Bilin f) (a b c : B) :
    U f a c b = -(U f a b c) := by
  unfold U
  rw [comm_swap c b,hf.negR]

theorem u13 (f : B → B → E) (h : ∀ a b c, U f a b c + U f c b a = 0)
    (a b c : B) : U f c b a = -(U f a b c) := by
  have hh := h a b c
  grind

theorem u12 (f : B → B → E) (hf : Bilin f) (h : ∀ a b c, U f a b c + U f c b a = 0)
    (a b c : B) : U f b a c = -(U f a b c) := by
  have h1 := u23 f hf b a c
  have h2 := u13 f h b c a
  have h3 := u23 f hf a b c
  grind

theorem uCycle (f : B → B → E) (hf : Bilin f) (h : ∀ a b c, U f a b c + U f c b a = 0)
    (a b c : B) : U f a b c = U f c a b := by
  have h1 := u13 f h a b c
  have h2 := u23 f hf c a b
  grind

theorem uJacobi (f : B → B → E) (hf : Bilin f) (h : ∀ a b c, U f a b c + U f c b a = 0)
    (a b c d : B) :
    U f (comm a b) c d + U f (comm b c) a d + U f (comm c a) b d = 0 := by
  rw [uCycle f hf h (comm a b) c d,uCycle f hf h (comm b c) a d,uCycle f hf h (comm c a) b d]
  unfold U
  rw [←hf.addR,←hf.addR,jacobi,hf.zeroR]

theorem uNegFirst (f : B → B → E) (hf : Bilin f) (a b c : B) : U f (-a) b c = -(U f a b c) := by
  unfold U
  rw [hf.negL]

theorem mixedSymOnComms (f : B → B → E) (hf : Bilin f) (h : ∀ a b c, U f a b c + U f c b a = 0)
    (noTwo : ∀ z : E, z+z=0 → z=0) (a b c d : B) :
    f (comm a b) (comm c d) = f (comm c d) (comm a b) := by
  let a12 := U f (comm a b) c d
  let a13 := -(U f (comm a c) b d)
  let a14 := U f (comm a d) b c
  let a23 := U f (comm b c) a d
  let a24 := -(U f (comm b d) a c)
  let a34 := U f (comm c d) a b
  have h123 : a12+a13+a23=0 := by
    have hj := uJacobi f hf h a b c d
    rw [comm_swap c a,uNegFirst f hf] at hj
    dsimp [a12,a13,a23]; grind
  have h124 : a12+a14+a24=0 := by
    have hj := uJacobi f hf h a b d c
    rw [comm_swap d a,uNegFirst f hf,u23 f hf (comm a b) c d] at hj
    dsimp [a12,a14,a24]; grind
  have h134 : a13+a14+a34=0 := by
    have hj := uJacobi f hf h a c d b
    rw [comm_swap d a,uNegFirst f hf,u23 f hf (comm a c) b d,u23 f hf (comm a d) b c] at hj
    dsimp [a13,a14,a34]; grind
  have h234 : a23+a24+a34=0 := by
    have hj := uJacobi f hf h b c d a
    rw [comm_swap d b,uNegFirst f hf,u23 f hf (comm b c) a d,u23 f hf (comm c d) a b,u23 f hf (comm b d) a c] at hj
    dsimp [a23,a24,a34]; grind
  have hh : (a12-a34)+(a12-a34)=0 := by
    calc
      (a12-a34)+(a12-a34) = (a12+a13+a23)+(a12+a14+a24)-(a13+a14+a34)-(a23+a24+a34) := by grind
      _ = 0 := by rw [h123,h124,h134,h234]; grind
  have hz := noTwo (a12-a34) hh
  change a12 = a34
  calc
    a12 = (a12-a34)+a34 := by grind
    _ = a34 := by rw [hz,AddCommMonoid.add_comm,AddCommMonoid.add_zero]

theorem flipBilin (f : B → B → E) (hf : Bilin f) : Bilin (fun x y => f y x) :=
  ⟨fun a b c => hf.addR c a b, fun a b c => hf.addL b c a,
    fun a b => hf.negR b a, fun a b => hf.negL b a, hf.zeroR, hf.zeroL⟩

theorem mixedSym (f : B → B → E) (hf : Bilin f) (h : ∀ a b c, U f a b c + U f c b a = 0)
    (noTwo : ∀ z : E, z+z=0 → z=0)
    (perfect : ∀ b : B, ∃ xs : List (B × B), sumComm xs = b) (x y : B) : f x y = f y x := by
  obtain ⟨xs,hx⟩ := perfect x
  obtain ⟨ys,hy⟩ := perfect y
  let g := fun x y => f y x
  have he : f (sumComm xs) (sumComm ys) = g (sumComm xs) (sumComm ys) := by
    apply extendL_eq f g hf (flipBilin f hf)
    intro a b
    apply extendR_eq f g hf (flipBilin f hf)
    intro c d
    exact mixedSymOnComms f hf h noTwo a b c d
  rw [hx,hy] at he
  exact he

/-- Exact degree-four left denominator coefficients, for a division ring
    of left dimension four over its coefficient subring. -/
theorem leftClear4 (x a b c d : B)
    (h : x*x*x*x = a*x*x*x+b*x*x+c*x+d) :
    let p1 := a-x
    let p2 := -b-p1*x
    let p3 := c-p2*x
    p1+x=a ∧ p2+p1*x= -b ∧ p3+p2*x=c ∧ p3*x= -d := by
  dsimp
  refine ⟨by grind,by grind,by grind,?_⟩
  calc
    (c-(-b-(a-x)*x)*x)*x = (a*x*x*x+b*x*x+c*x)-x*x*x*x := by grind
    _ = -d := by rw [h]; grind

theorem clearedFirst (x u a : B) : x*u+u*(a-x) = comm x u + u*a := by
  unfold comm
  grind

/-- The noncommutative identity in the double-adjoint mixed kill. -/
theorem firstNested (s t r v w : B) (hst : s*t=r) (hts : t*s= -r)
    (hvs : v*s=s*v) (hvr : v*r=r*v) (hwr : w*r=r*w) :
    comm (r*w) (comm (t*v) s) = -(r*r*comm w v+r*r*comm w v) := by
  have he : comm (t*v) s = -(r*v+r*v) := by
    unfold comm
    rw [Semiring.mul_assoc t v s,hvs,←Semiring.mul_assoc t s v,hts,←Semiring.mul_assoc s t v,hst,Ring.neg_mul]
    grind
  have hh : comm (r*w) (r*v) = r*r*comm w v := by
    unfold comm
    have hl : (r*w)*(r*v) = r*r*(w*v) := by
      rw [←Semiring.mul_assoc (r*w) r v, Semiring.mul_assoc r w r,hwr,←Semiring.mul_assoc r r w,Semiring.mul_assoc (r*r) w v]
    have hr : (r*v)*(r*w) = r*r*(v*w) := by
      rw [←Semiring.mul_assoc (r*v) r w, Semiring.mul_assoc r v r,hvr,←Semiring.mul_assoc r r v,Semiring.mul_assoc (r*r) v w]
    rw [hl,hr]
    grind
  have hn (a b : B) : comm a (-b) = -(comm a b) := by unfold comm; grind
  rw [he,hn,comm_add_right,hh]


#print axioms mixedSymOnComms
#print axioms mixedSym
#print axioms leftClear4
#print axioms clearedFirst
#print axioms firstNested

theorem doubleAdjointExtract (f : B → B → E) (hf : Bilin f)
    (noTwo : ∀ z : E, z+z=0 → z=0)
    (s t r u v b : B) (hst : s*t=r) (hts : t*s= -r)
    (hvs : v*s=s*v) (hvr : v*r=r*v) (hur : u*r=r*u)
    (h2 : f (comm (t*v) s) (comm (r*u) (s*b))=0)
    (h3 : f (comm (r*u) s) (comm (t*v) (s*b))=0)
    (h4 : f s (comm (r*u) (comm (t*v) (s*b)))=0)
    (h : f (comm (r*u) (comm (t*v) s)) (s*b) +
      f (comm (t*v) s) (comm (r*u) (s*b)) +
      f (comm (r*u) s) (comm (t*v) (s*b)) +
      f s (comm (r*u) (comm (t*v) (s*b)))=0) :
    f (r*r*comm u v) (s*b)=0 := by
  rw [h2,h3,h4,firstNested s t r v u hst hts hvs hvr hur,hf.negL,hf.addL] at h
  apply noTwo
  grind
#print axioms doubleAdjointExtract
end PerfectCommutatorPair43
