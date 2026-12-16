import Lean
import Std

/-! Agent 47: an equilateral 18-vertex triangulated sphere with a moving
    eight-edge separating belt. Algebraic geometry and literal incidence
    checks, over an arbitrary commutative ring for the coordinate identities.
    Real parameter existence and open-interval injectivity are in the proof. -/
namespace DomePrism47
open Lean.Grind

structure C2 (K : Type) where
  re : K
  im : K

structure P3 (K : Type) where
  x : K
  y : K
  z : K

variable {K : Type} [CommRing K]

def one : C2 K := ⟨1,0⟩
def cmul (u v : C2 K) : C2 K := ⟨u.re*v.re-u.im*v.im,u.re*v.im+u.im*v.re⟩
def cnorm (u : C2 K) : K := u.re*u.re+u.im*u.im
def cdot (u v : C2 K) : K := u.re*v.re+u.im*v.im

theorem cmul_assoc (u v w : C2 K) : cmul (cmul u v) w = cmul u (cmul v w) := by
  cases u; cases v; cases w
  simp [cmul]; grind

theorem cmul_comm (u v : C2 K) : cmul u v = cmul v u := by
  cases u; cases v
  simp [cmul]; grind

theorem cmul_one (u : C2 K) : cmul one u = u := by
  cases u
  simp [cmul,one]; grind

theorem cnorm_one : cnorm (one : C2 K)=1 := by
  unfold cnorm one; grind

theorem cnorm_mul (u v : C2 K) : cnorm (cmul u v)=cnorm u*cnorm v := by
  unfold cnorm cmul; grind

theorem cdot_step (u v : C2 K) : cdot u (cmul u v)=cnorm u*v.re := by
  unfold cdot cmul cnorm; grind

def sqdist (p q : P3 K) : K := (p.x-q.x)*(p.x-q.x)+(p.y-q.y)*(p.y-q.y)+(p.z-q.z)*(p.z-q.z)
def pole : P3 K := ⟨0,0,0⟩
def up (p : P3 K) : P3 K := ⟨p.x,p.y,p.z+1⟩
def pt (r z : K) (u : C2 K) : P3 K := ⟨r*u.re,r*u.im,z⟩

theorem dist_symm (p q : P3 K) : sqdist p q = sqdist q p := by
  unfold sqdist; grind

theorem on_sphere (r z : K) (u : C2 K) (hn : cnorm u=1) (hs : r*r+z*z=1) :
    sqdist pole (pt r z u)=1 := by
  unfold sqdist pole pt cnorm at *; grind

theorem one_step (r s z w : K) (u v : C2 K)
    (hu : cnorm u=1) (hv : cnorm v=1)
    (hr : r*r+z*z=1) (hs : s*s+w*w=1)
    (hc : 2*(r*s*v.re+z*w)=1) :
    sqdist (pt r z u) (pt s w (cmul u v)) = 1 := by
  have h1 := cnorm_mul u v
  have h2 := cdot_step u v
  unfold sqdist pt cnorm cdot at *
  grind

theorem up_isometry (p q : P3 K) : sqdist (up p) (up q)=sqdist p q := by
  unfold sqdist up; grind

theorem vertical (p : P3 K) : sqdist p (up p)=1 := by
  unfold sqdist up; grind

theorem down_cross (p q : P3 K) (hd : sqdist p q=1) (hz : 2*(p.z-q.z)=1) :
    sqdist p (up q)=1 := by
  unfold sqdist up at *; grind

theorem up_cross (p q : P3 K) (hd : sqdist p q=1) (hz : 2*(q.z-p.z)=1) :
    sqdist q (up p)=1 := by
  have h := dist_symm q p
  exact down_cross q p (h.trans hd) hz

structure Data (K : Type) where
  a : K
  b : K
  c : K
  r : K
  s : K
  t : K
  u : C2 K
  v : C2 K

def Good (d : Data K) : Prop :=
  d.r*d.r+d.a*d.a=1 ∧ d.s*d.s+d.b*d.b=1 ∧ d.t*d.t+d.c*d.c=1 ∧
  cnorm d.u=1 ∧ cnorm d.v=1 ∧
  2*(d.r*d.s*d.u.re+d.a*d.b)=1 ∧
  2*(d.s*d.t*d.v.re+d.b*d.c)=1 ∧
  2*(d.b-d.a)=1 ∧ 2*(d.c-d.b)=1

def q0 (d : Data K) := pt d.s d.b one
def q1 (d : Data K) := pt d.r d.a d.u
def q2 (d : Data K) := pt d.s d.b (cmul d.u d.u)
def q3 (d : Data K) := pt d.t d.c (cmul (cmul d.u d.u) d.v)
def q4 (d : Data K) := pt d.s d.b (cmul (cmul (cmul d.u d.u) d.v) d.v)
def q5 (d : Data K) := pt d.r d.a (cmul (cmul d.v d.v) d.u)
def q6 (d : Data K) := pt d.s d.b (cmul d.v d.v)
def q7 (d : Data K) := pt d.t d.c d.v

def ring (d : Data K) : List (P3 K) := [q0 d,q1 d,q2 d,q3 d,q4 d,q5 d,q6 d,q7 d]

theorem q4_alt (d : Data K) : q4 d=pt d.s d.b (cmul (cmul (cmul d.v d.v) d.u) d.u) := by
  unfold q4
  congr 1
  rw [cmul_assoc (cmul d.u d.u) d.v d.v,cmul_assoc (cmul d.v d.v) d.u d.u,cmul_comm (cmul d.u d.u) (cmul d.v d.v)]

theorem ring_sphere (d : Data K) (h : Good d) :
    ∀ q ∈ ring d, sqdist pole q=1 := by
  rcases h with ⟨hr,hs,ht,hu,hv,_,_,_,_⟩
  intro q hq
  simp [ring] at hq
  rcases hq with hq|hq|hq|hq|hq|hq|hq|hq <;> subst q <;>
    simp only [q0,q1,q2,q3,q4,q5,q6,q7] <;>
    apply on_sphere <;> simp [cnorm_mul,cnorm_one,hu,hv,hr,hs,ht] <;> grind

theorem ring_edges (d : Data K) (h : Good d) :
    sqdist (q0 d) (q1 d)=1 ∧ sqdist (q1 d) (q2 d)=1 ∧
    sqdist (q2 d) (q3 d)=1 ∧ sqdist (q3 d) (q4 d)=1 ∧
    sqdist (q4 d) (q5 d)=1 ∧ sqdist (q5 d) (q6 d)=1 ∧
    sqdist (q6 d) (q7 d)=1 ∧ sqdist (q7 d) (q0 d)=1 := by
  rcases h with ⟨hr,hs,ht,hu,hv,h0,h1,hb,hc⟩
  have h0' : 2*(d.s*d.r*d.u.re+d.b*d.a)=1 := by
    clear hr hs ht hu hv h1 hb hc
    grind
  have h1' : 2*(d.t*d.s*d.v.re+d.c*d.b)=1 := by
    clear hr hs ht hu hv h0 h0' hb hc
    grind
  have huv : cnorm (cmul d.u d.u)=1 := by rw [cnorm_mul,hu]; grind
  have hvv : cnorm (cmul d.v d.v)=1 := by rw [cnorm_mul,hv]; grind
  have huuv : cnorm (cmul (cmul d.u d.u) d.v)=1 := by rw [cnorm_mul,huv,hv]; grind
  have hvvu : cnorm (cmul (cmul d.v d.v) d.u)=1 := by rw [cnorm_mul,hvv,hu]; grind
  refine ⟨?_,?_,?_,?_,?_,?_,?_,?_⟩
  · unfold q0 q1
    have H := one_step d.s d.r d.b d.a one d.u cnorm_one hu hs hr h0'
    rwa [cmul_one] at H
  · exact one_step _ _ _ _ _ _ hu hu hr hs h0
  · exact one_step _ _ _ _ _ _ huv hv hs ht h1
  · exact one_step _ _ _ _ _ _ huuv hv ht hs h1'
  · rw [q4_alt,dist_symm]
    exact one_step _ _ _ _ _ _ hvvu hu hr hs h0
  · rw [dist_symm]
    exact one_step _ _ _ _ _ _ hvv hu hs hr h0'
  · rw [dist_symm]
    exact one_step _ _ _ _ _ _ hv hv ht hs h1'
  · rw [dist_symm]
    unfold q0 q7
    have H := one_step d.s d.t d.b d.c one d.v cnorm_one hv hs ht h1
    rwa [cmul_one] at H

-- Exact diagonal identity controlling the flex. Work without division.
theorem double_step_dist (s z : K) (u : C2 K) (hu : cnorm u=1) :
    sqdist (pt s z one) (pt s z (cmul u u)) = 4*s*s*u.im*u.im := by
  unfold sqdist pt one cmul cnorm at *
  grind

theorem lower_diagonal_num (a b r s : K) (u : C2 K)
    (hr : r*r+a*a=1) (hs : s*s+b*b=1) (hu : cnorm u=1)
    (hc : 2*(r*s*u.re+a*b)=1) (hb : 2*(b-a)=1) :
    r*r*(4*s*s*u.im*u.im)=(1+a)*(2-4*a) := by
  have hc' : 2*r*s*u.re=1-2*a*b := by grind
  have hsquare : (2*r*s*u.re)*(2*r*s*u.re)=(1-2*a*b)*(1-2*a*b) := congrArg (fun x => x*x) hc'
  have huv : u.re*u.re+u.im*u.im=1 := hu
  have H : r*r*(4*s*s*u.im*u.im)=4*r*r*s*s-(1-2*a*b)*(1-2*a*b) := by
    clear hr hs hb hc hc' hu
    grind
  have H' : 4*r*r*s*s-(1-2*a*b)*(1-2*a*b)=3-4*a*a-4*b*b+4*a*b := by
    clear hu hc hb hc' hsquare huv H
    grind
  have H'' : 3-4*a*a-4*b*b+4*a*b=(1+a)*(2-4*a) := by
    clear hr hs hu hc hc' hsquare huv H H'
    grind
  exact H.trans (H'.trans H'')

theorem flex_diagonal (d : Data K) (h : Good d)
    (nozd : ∀ x y : K, x*y=0 → x=0 ∨ y=0) (hn : 1+d.a≠0) :
    (1-d.a)*sqdist (q0 d) (q2 d)=2-4*d.a := by
  rcases h with ⟨hr,hs,_,hu,_,h0,_,hb,_⟩
  have hd : sqdist (q0 d) (q2 d)=4*d.s*d.s*d.u.im*d.u.im := double_step_dist d.s d.b d.u hu
  have hnum := lower_diagonal_num d.a d.b d.r d.s d.u hr hs hu h0 hb
  rw [← hd] at hnum
  have he : (1+d.a)*((1-d.a)*sqdist (q0 d) (q2 d)-(2-4*d.a))=0 := by
    clear hs hu h0 hb hd nozd hn
    grind
  have hz := (nozd _ _ he).resolve_left hn
  clear hr hs hu h0 hb hd hnum he nozd hn
  grind

-- The literal combinatorial complex: 0..7 bottom, 8..15 top, 16,17 poles.
-- Each rectangle has its short diagonal, with alternating down/up steps
-- of the explicit ring: down,up,up,down,down,up,up,down.
abbrev Face := Nat × Nat × Nat

def bottom : List Face := [(16,0,1),(16,1,2),(16,2,3),(16,3,4),(16,4,5),(16,5,6),(16,6,7),(16,7,0)]
def top : List Face := [(17,8,9),(17,9,10),(17,10,11),(17,11,12),(17,12,13),(17,13,14),(17,14,15),(17,15,8)]
def band : List Face := [(0,1,9),(0,9,8),(1,2,9),(2,10,9),(2,3,10),(3,11,10),(3,4,12),(3,12,11),(4,5,13),(4,13,12),(5,6,13),(6,14,13),(6,7,14),(7,15,14),(7,0,8),(7,8,15)]
def faces : List Face := bottom ++ top ++ band

def canon (u v : Nat) : Nat × Nat := (min u v,max u v)
def fedges (f : Face) : List (Nat × Nat) := [canon f.1 f.2.1,canon f.2.1 f.2.2,canon f.2.2 f.1]
def edges : List (Nat × Nat) := faces.flatMap fedges
def uniqEdges : List (Nat × Nat) := edges.eraseDups

theorem face_count : faces.length=32 := by decide

theorem edge_count : uniqEdges.length=48 := by decide

theorem edge_incidence : ∀ e ∈ uniqEdges, edges.count e=2 := by decide

theorem faces_distinct : faces.Nodup := by decide

theorem proper_faces : ∀ f ∈ faces, f.1<18 ∧ f.2.1<18 ∧ f.2.2<18 ∧ f.1≠f.2.1 ∧ f.1≠f.2.2 ∧ f.2.1≠f.2.2 := by decide

def belt : List (Nat × Nat) := [(0,1),(1,2),(2,3),(3,4),(4,5),(5,6),(6,7),(0,7)]
theorem separating_interface : ∀ e ∈ uniqEdges,
    ((bottom.flatMap fedges).count e=1 ∧ ((top++band).flatMap fedges).count e=1) ↔ e ∈ belt := by decide

def point (d : Data K) (i : Nat) : P3 K :=
  match i with
  | 0 => q0 d
  | 1 => q1 d
  | 2 => q2 d
  | 3 => q3 d
  | 4 => q4 d
  | 5 => q5 d
  | 6 => q6 d
  | 7 => q7 d
  | 8 => up (q0 d)
  | 9 => up (q1 d)
  | 10 => up (q2 d)
  | 11 => up (q3 d)
  | 12 => up (q4 d)
  | 13 => up (q5 d)
  | 14 => up (q6 d)
  | 15 => up (q7 d)
  | 16 => pole
  | 17 => up pole
  | _ => pole

-- Exact edge set: the code checks this characterization from the faces.
def edgeCatalog : List (Nat × Nat) := [(0,16),(0,1),(1,16),(1,2),(2,16),(2,3),(3,16),(3,4),(4,16),(4,5),(5,16),(5,6),(6,16),(6,7),(7,16),(0,7),(8,17),(8,9),(9,17),(9,10),(10,17),(10,11),(11,17),(11,12),(12,17),(12,13),(13,17),(13,14),(14,17),(14,15),(15,17),(8,15),(1,9),(0,9),(0,8),(2,9),(2,10),(3,10),(3,11),(4,12),(3,12),(5,13),(4,13),(6,13),(6,14),(7,14),(7,15),(7,8)]

theorem edge_catalog : ∀ e ∈ uniqEdges, e ∈ edgeCatalog := by decide

-- All 48 mesh edges, not merely the moving ring, have squared length one.
theorem mesh_unit (d : Data K) (h : Good d) :
    ∀ e ∈ uniqEdges, sqdist (point d e.1) (point d e.2)=1 := by
  have ⟨e0,e1,e2,e3,e4,e5,e6,e7⟩ := ring_edges d h
  have S := ring_sphere d h
  have hz0 := h.2.2.2.2.2.2.2.1
  have hz1 := h.2.2.2.2.2.2.2.2
  have p0 : sqdist (q0 d) pole=1 := (dist_symm _ _).trans (S _ (by simp [ring]))
  have p1 : sqdist (q1 d) pole=1 := (dist_symm _ _).trans (S _ (by simp [ring]))
  have p2 : sqdist (q2 d) pole=1 := (dist_symm _ _).trans (S _ (by simp [ring]))
  have p3 : sqdist (q3 d) pole=1 := (dist_symm _ _).trans (S _ (by simp [ring]))
  have p4 : sqdist (q4 d) pole=1 := (dist_symm _ _).trans (S _ (by simp [ring]))
  have p5 : sqdist (q5 d) pole=1 := (dist_symm _ _).trans (S _ (by simp [ring]))
  have p6 : sqdist (q6 d) pole=1 := (dist_symm _ _).trans (S _ (by simp [ring]))
  have p7 : sqdist (q7 d) pole=1 := (dist_symm _ _).trans (S _ (by simp [ring]))
  have e7r : sqdist (q0 d) (q7 d)=1 := (dist_symm _ _).trans e7
  have x0 : sqdist (q0 d) (up (q1 d))=1 := down_cross _ _ e0 (by simpa [q0,q1,pt] using hz0)
  have x1 : sqdist (q2 d) (up (q1 d))=1 := up_cross _ _ e1 (by simpa [q1,q2,pt] using hz0)
  have x2 : sqdist (q3 d) (up (q2 d))=1 := up_cross _ _ e2 (by simpa [q2,q3,pt] using hz1)
  have x3 : sqdist (q3 d) (up (q4 d))=1 := down_cross _ _ e3 (by simpa [q3,q4,pt] using hz1)
  have x4 : sqdist (q4 d) (up (q5 d))=1 := down_cross _ _ e4 (by simpa [q4,q5,pt] using hz0)
  have x5 : sqdist (q6 d) (up (q5 d))=1 := up_cross _ _ e5 (by simpa [q5,q6,pt] using hz0)
  have x6 : sqdist (q7 d) (up (q6 d))=1 := up_cross _ _ e6 (by simpa [q6,q7,pt] using hz1)
  have x7 : sqdist (q7 d) (up (q0 d))=1 := down_cross _ _ e7 (by simpa [q7,q0,pt] using hz1)
  intro e he
  have he' := edge_catalog e he
  simp only [edgeCatalog,List.mem_cons,List.not_mem_nil,or_false] at he'
  rcases he' with he|he|he|he|he|he|he|he|he|he|he|he|he|he|he|he|he|he|he|he|he|he|he|he|he|he|he|he|he|he|he|he|he|he|he|he|he|he|he|he|he|he|he|he|he|he|he|he <;> subst e <;>
    simp [point,up_isometry,vertical,e0,e1,e2,e3,e4,e5,e6,e7,e7r,p0,p1,p2,p3,p4,p5,p6,p7,x0,x1,x2,x3,x4,x5,x6,x7]

#print axioms cmul_assoc
#print axioms cnorm_mul
#print axioms one_step
#print axioms up_isometry
#print axioms vertical
#print axioms down_cross
#print axioms up_cross
#print axioms q4_alt
#print axioms ring_sphere
#print axioms ring_edges
#print axioms flex_diagonal
#print axioms face_count
#print axioms edge_count
#print axioms edge_incidence
#print axioms faces_distinct
#print axioms proper_faces
#print axioms separating_interface
#print axioms edge_catalog
#print axioms mesh_unit
end DomePrism47
