import Std

/-! A universal ordered-field certificate for the cubic signed height
    H(x,y) = x * (1 - x*x - y*y). The geometric meaning of Square is
    the four cyclically ordered vertices about (a,b), with radius
    vector (u,v) and its ninety-degree rotation (-v,u).
    All statements are valid in every linearly ordered field, in
    particular the real numbers. No numerical approximation is used. -/
namespace SignedSquare50
open Lean.Grind Std

variable {R : Type} [Field R] [LE R] [LT R] [IsLinearOrder R]
  [LawfulOrderLT R] [OrderedRing R]

def H (x y : R) : R := x * (1 - x*x - y*y)

def Disk (x y : R) : Prop := x*x + y*y ≤ 1

def LevelSquare (a b u v : R) : Prop :=
  Disk (a+u) (b+v) ∧ Disk (a-v) (b+u) ∧
  Disk (a-u) (b-v) ∧ Disk (a+v) (b-u) ∧
  H (a+u) (b+v) = H (a-v) (b+u) ∧
  H (a+u) (b+v) = H (a-u) (b-v) ∧
  H (a+u) (b+v) = H (a+v) (b-u)

/-- Opposite and adjacent heights determine all coefficients. -/
theorem level_constraints (a b u v : R) (hr : 0 < u*u+v*v)
    (h : LevelSquare a b u v) :
    1 = 3*a*a+b*b+u*u+v*v ∧ a*b=0 ∧
      a*(u*u-v*v)+2*b*u*v=0 := by
  rcases h with ⟨h0,h1,h2,h3,e01,e02,e03⟩
  unfold H at e01 e02 e03
  let A := 1-3*a*a-b*b-u*u-v*v
  have p : A*u-2*a*b*v=0 := by
    dsimp [A]
    grind
  have q : -A*v-2*a*b*u=0 := by
    dsimp [A]
    grind
  have hp := congrArg (fun x => x*u) p
  have hq := congrArg (fun x => x*v) q
  have hA : A*(u*u+v*v)=0 := by grind
  have hA0 : A=0 := by grind
  have hp' := congrArg (fun x => x*v) p
  have hq' := congrArg (fun x => x*u) q
  have hB : a*b*(u*u+v*v)=0 := by grind
  have hB0 : a*b=0 := by grind
  constructor
  · dsimp [A] at hA0
    grind
  constructor
  · exact hB0
  · grind

/-- Strictly inside the geometric size limit, a level square for H must
    be axis-parallel and its side length squared is at most 4/5. -/
theorem level_bound (a b u v : R) (hr : 0 < u*u+v*v)
    (hr1 : u*u+v*v < 1) (h : LevelSquare a b u v) :
    b=0 ∧ a≠0 ∧ u*u=v*v ∧ 3*a*a=1-u*u-v*v ∧
      5*(u*u+v*v) ≤ 2 := by
  obtain ⟨eq1,eq2,eq3⟩ := level_constraints a b u v hr h
  rcases h with ⟨h0,h1,h2,h3,e01,e02,e03⟩
  unfold Disk at h0 h1 h2 h3
  have ha : a≠0 := by
    intro ha0
    subst a
    have hb : b≠0 := by
      intro hb0
      subst b
      have he : u*u+v*v=1 := by grind
      rw [he] at hr1
      grind
    have hbv : b*v=0 := by grind
    have hbu : b*u=0 := by grind
    have hv : v=0 := by grind
    have hu : u=0 := by grind
    grind
  have hb : b=0 := by grind
  subst b
  have hUV : u*u=v*v := by grind
  have hA : 3*a*a=1-u*u-v*v := by grind
  have hpu : a*u ≤ a*a := by grind
  have hmu : -(a*u) ≤ a*a := by grind
  have hsq : u*u ≤ a*a := by
    by_cases hpos : 0<a
    · have hleft : -a ≤ u := by
        apply Classical.byContradiction
        intro hn
        have hu : u < -a := by grind
        have hm := OrderedRing.mul_lt_mul_of_pos_left hu hpos
        grind
      have hright : u ≤ a := by
        apply Classical.byContradiction
        intro hn
        have hu : a < u := by grind
        have hm := OrderedRing.mul_lt_mul_of_pos_left hu hpos
        grind
      have hn1 : 0 ≤ a-u := by grind
      have hn2 : 0 ≤ a+u := by grind
      have hmul := OrderedRing.mul_nonneg hn1 hn2
      grind
    · have hneg : a<0 := by grind
      have hleft : a ≤ u := by
        apply Classical.byContradiction
        intro hn
        have hu : u<a := by grind
        have hm := OrderedRing.mul_lt_mul_of_neg_left hu hneg
        grind
      have hright : u ≤ -a := by
        apply Classical.byContradiction
        intro hn
        have hu : -a<u := by grind
        have hm := OrderedRing.mul_lt_mul_of_neg_left hu hneg
        grind
      have hn1 : 0 ≤ -a-u := by grind
      have hn2 : 0 ≤ u-a := by grind
      have hmul := OrderedRing.mul_nonneg hn1 hn2
      grind
  refine ⟨rfl,ha,hUV,hA,?_⟩
  grind

/-- The literal counterexample at side 1 (squared circumradius 1/2).
    It quantifies over all coordinates in any linearly ordered field. -/
theorem no_unit_square (a b u v : R) (hr : 2*(u*u+v*v)=1) :
    ¬ LevelSquare a b u v := by
  intro h
  have h0 : 0 < u*u+v*v := by grind
  have h1 : u*u+v*v < 1 := by grind
  obtain ⟨_,_,_,_,hh⟩ := level_bound a b u v h0 h1 h
  grind

/-- Sufficiency, without assuming the field has square roots: when a
    candidate a,s is supplied with 3a^2+2s^2=1 and 0<s≤a, the four
    vertices (a±s,±s) are inside the disk and level. -/
theorem construct (a s : R) (hs : 0<s) (ha : s≤a)
    (heq : 3*a*a+2*s*s=1) : LevelSquare a 0 s s := by
  have h0 : 0 ≤ a := by grind
  have h1 : 0 ≤ a-s := by grind
  have hm := OrderedRing.mul_nonneg h0 h1
  have hq := OrderedRing.mul_nonneg h0 h0
  have h2 : 0 ≤ a+s := by grind
  have hm2 := OrderedRing.mul_nonneg h0 h2
  unfold LevelSquare Disk H
  grind

/-- The polynomial vanishes at every boundary point. -/
theorem boundary_zero (x y : R) (h : x*x+y*y=1) : H x y=0 := by
  unfold H
  grind

/-! Literal distance-based square formulation, to connect the center/
    radius parameterization with the geometric question. -/
abbrev Point (R : Type) := R × R

def distSq (p q : Point R) : R :=
  (p.1-q.1)*(p.1-q.1)+(p.2-q.2)*(p.2-q.2)

def Square (p q r s : Point R) (d2 : R) : Prop :=
  0<d2 ∧ distSq p q=d2 ∧ distSq q r=d2 ∧ distSq r s=d2 ∧
  distSq s p=d2 ∧ distSq p r=2*d2 ∧ distSq q s=2*d2

/-- A sum of two squares is zero only when both summands vanish. -/
theorem sq_sum_zero (x y : R) (h : x*x+y*y=0) : x=0 ∧ y=0 := by
  have hn1 : 0 ≤ x*x := by
    by_cases h : 0≤x
    · exact OrderedRing.mul_nonneg h h
    · have h' : x≤0 := by grind
      exact OrderedRing.mul_nonneg_of_nonpos_of_nonpos h' h'
  have hn2 : 0 ≤ y*y := by
    by_cases h : 0≤y
    · exact OrderedRing.mul_nonneg h h
    · have h' : y≤0 := by grind
      exact OrderedRing.mul_nonneg_of_nonpos_of_nonpos h' h'
  have hx : x*x=0 := by grind
  have hy : y*y=0 := by grind
  grind

/-- The diagonal midpoints coincide. This derives the parallelogram
    property solely from the six squared distance conditions. -/
theorem diagonal_midpoints (p q r s : Point R) (d2 : R)
    (h : Square p q r s d2) : p.1+r.1=q.1+s.1 ∧ p.2+r.2=q.2+s.2 := by
  rcases p with ⟨px,py⟩
  rcases q with ⟨qx,qy⟩
  rcases r with ⟨rx,ry⟩
  rcases s with ⟨sx,sy⟩
  rcases h with ⟨hd,hpq,hqr,hrs,hsp,hpr,hqs⟩
  simp only [distSq] at hpq hqr hrs hsp hpr hqs
  have hz : (px+rx-qx-sx)*(px+rx-qx-sx)+
      (py+ry-qy-sy)*(py+ry-qy-sy)=0 := by grind
  obtain ⟨hx,hy⟩ := sq_sum_zero _ _ hz
  grind

/-- Any two nonzero equal-length orthogonal vectors are a quarter-turn
    or its negative. Both orientations are admitted. -/
theorem perpendicular_turn (u v w z : R) (hr : 0<u*u+v*v)
    (he : u*u+v*v=w*w+z*z) (ho : u*w+v*z=0) :
    (w=-v ∧ z=u) ∨ (w=v ∧ z=-u) := by
  have hdet : (u*z-v*w)*(u*z-v*w)=(u*u+v*v)*(u*u+v*v) := by
    have ho2 := congrArg (fun x => x*x) ho
    have he2 := congrArg (fun x => x*(u*u+v*v)) he
    grind
  have hfact : (u*z-v*w-(u*u+v*v))*(u*z-v*w+(u*u+v*v))=0 := by grind
  have hcases : u*z-v*w=u*u+v*v ∨ u*z-v*w=-(u*u+v*v) := by grind
  rcases hcases with hpos|hneg
  · left
    have h1 := congrArg (fun x => x*u) ho
    have h2 := congrArg (fun x => x*v) hpos
    have hw : (w+v)*(u*u+v*v)=0 := by grind
    have h3 := congrArg (fun x => x*v) ho
    have h4 := congrArg (fun x => x*u) hpos
    have hz : (z-u)*(u*u+v*v)=0 := by grind
    grind
  · right
    have h1 := congrArg (fun x => x*u) ho
    have h2 := congrArg (fun x => x*v) hneg
    have hw : (w-v)*(u*u+v*v)=0 := by grind
    have h3 := congrArg (fun x => x*v) ho
    have h4 := congrArg (fun x => x*u) hneg
    have hz : (z+u)*(u*u+v*v)=0 := by grind
    grind

/-- Every square in the literal distance formulation admits the normal
    form used in LevelSquare, up to reversing its cyclic order. -/
theorem square_normal_form (p q r s : Point R) (d2 : R)
    (h : Square p q r s d2) :
    ∃ a b u v : R, 2*(u*u+v*v)=d2 ∧
      p=(a+u,b+v) ∧ r=(a-u,b-v) ∧
      ((q=(a-v,b+u) ∧ s=(a+v,b-u)) ∨
       (s=(a-v,b+u) ∧ q=(a+v,b-u))) := by
  have hmid := diagonal_midpoints p q r s d2 h
  rcases p with ⟨px,py⟩
  rcases q with ⟨qx,qy⟩
  rcases r with ⟨rx,ry⟩
  rcases s with ⟨sx,sy⟩
  rcases hmid with ⟨hmx,hmy⟩
  rcases h with ⟨hd,hpq,hqr,hrs,hsp,hpr,hqs⟩
  simp only [distSq] at hpq hqr hrs hsp hpr hqs
  let a := (px+rx)/2
  let b := (py+ry)/2
  let u := (px-rx)/2
  let v := (py-ry)/2
  let w := (qx-sx)/2
  let z := (qy-sy)/2
  have hr : 2*(u*u+v*v)=d2 := by dsimp [u,v]; grind
  have hqw : 2*(w*w+z*z)=d2 := by dsimp [w,z]; grind
  have ho : u*w+v*z=0 := by dsimp [u,v,w,z]; grind
  have hpos : 0<u*u+v*v := by grind
  have he : u*u+v*v=w*w+z*z := by grind
  have hturn := perpendicular_turn u v w z hpos he ho
  have hp : (px,py)=(a+u,b+v) := by dsimp [a,b,u,v]; congr 1 <;> grind
  have hrr : (rx,ry)=(a-u,b-v) := by dsimp [a,b,u,v]; congr 1 <;> grind
  have hq : (qx,qy)=(a+w,b+z) := by dsimp [a,b,w,z]; congr 1 <;> grind
  have hs : (sx,sy)=(a-w,b-z) := by dsimp [a,b,w,z]; congr 1 <;> grind
  refine ⟨a,b,u,v,hr,hp,hrr,?_⟩
  rcases hturn with ⟨hw,hz⟩|⟨hw,hz⟩
  · left
    rw [hw,hz] at hq hs
    constructor <;> (first | exact hq | exact hs | (congr 1 <;> grind))
  · right
    rw [hw,hz] at hq hs
    constructor <;> (first | exact hq | exact hs | (congr 1 <;> grind))

/-- Literal unit-side counterexample: arbitrary ordered quadruple with
    side lengths 1 and diagonal lengths sqrt(2), all four in the disk. -/
theorem no_literal_unit_square (p q r s : Point R)
    (hs : Square p q r s 1)
    (hp : Disk p.1 p.2) (hq : Disk q.1 q.2)
    (hr : Disk r.1 r.2) (ht : Disk s.1 s.2) :
    ¬ (H p.1 p.2=H q.1 q.2 ∧ H p.1 p.2=H r.1 r.2 ∧
       H p.1 p.2=H s.1 s.2) := by
  intro h
  obtain ⟨a,b,u,v,hrad,hp',hr',hqs⟩ := square_normal_form p q r s 1 hs
  rw [hp'] at hp h
  rw [hr'] at hr h
  rcases hqs with ⟨hq',hs'⟩|⟨hs',hq'⟩
  · rw [hq'] at hq h
    rw [hs'] at ht h
    exact no_unit_square a b u v hrad ⟨hp,hq,hr,ht,h.1,h.2.1,h.2.2⟩
  · rw [hq'] at hq h
    rw [hs'] at ht h
    exact no_unit_square a b u v hrad ⟨hp,ht,hr,hq,h.2.2,h.2.1,h.1⟩

#print axioms level_constraints
#print axioms level_bound
#print axioms no_unit_square
#print axioms construct
#print axioms boundary_zero
#print axioms diagonal_midpoints
#print axioms perpendicular_turn
#print axioms square_normal_form
#print axioms no_literal_unit_square
end SignedSquare50
