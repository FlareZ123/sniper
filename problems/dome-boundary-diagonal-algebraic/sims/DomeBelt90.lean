import Lean
import Std

namespace DomeBelt90
open Lean.Grind

structure V (K : Type) where
  x : K
  y : K
  z : K

variable {K : Type} [CommRing K]

def dot (p q : V K) : K := p.x*q.x + p.y*q.y + p.z*q.z
def dist (p q : V K) : K := (p.x-q.x)^2 + (p.y-q.y)^2 + (p.z-q.z)^2
def triple (p q r : V K) : K :=
  p.x*(q.y*r.z-q.z*r.y)-p.y*(q.x*r.z-q.z*r.x)+p.z*(q.x*r.y-q.y*r.x)

theorem distance_dot (p q : V K) : dist p q = dot p p + dot q q - 2*dot p q := by
  unfold dist dot
  grind

theorem gram_identity (p q r : V K) :
    triple p q r ^ 2 = dot p p * dot q q * dot r r +
      2 * dot p q * dot q r * dot p r - dot p p * (dot q r)^2 -
      dot q q * (dot p r)^2 - dot r r * (dot p q)^2 := by
  unfold triple dot
  grind

theorem belt_gram (p q r : V K)
    (hp : dot p p=1) (hq : dot q q=1) (hr : dot r r=1)
    (hpq : dist p q=1) (hqr : dist q r=1) :
    4 * (triple p q r)^2 = dist p r * (3-dist p r) := by
  have h1 := distance_dot p q
  have h2 := distance_dot q r
  have h3 := distance_dot p r
  have h4 := gram_identity p q r
  have H1 : 2*dot p q=1 := by grind
  have H2 : 2*dot q r=1 := by grind
  have H3 : 2*dot p r=2-dist p r := by grind
  have Q1 : 4*(dot p q)^2=1 := by
    have H := congrArg (fun x : K => x*x) H1
    grind
  have Q2 : 4*(dot q r)^2=1 := by
    have H := congrArg (fun x : K => x*x) H2
    grind
  have Q3 : 4*(dot p r)^2=(2-dist p r)^2 := by
    have H := congrArg (fun x : K => x*x) H3
    grind
  have M : 4*(dot p q*dot q r)=1 := by
    have H := congrArg (fun x : K => x*(2*dot q r)) H1
    grind
  grind

theorem belt_noncoplanar (p q r : V K)
    (hp : dot p p=1) (hq : dot q q=1) (hr : dot r r=1)
    (hpq : dist p q=1) (hqr : dist q r=1)
    (h0 : dist p r ≠ 0) (h3 : dist p r ≠ 3)
    (nozd : ∀ a b : K, a*b=0 → a=0 ∨ b=0) :
    triple p q r ≠ 0 := by
  intro h
  have G := belt_gram p q r hp hq hr hpq hqr
  have H : dist p r * (3-dist p r)=0 := by rw [h] at G; grind
  rcases nozd _ _ H with h'|h'
  · exact h0 h'
  · exact h3 (by grind)

-- Four-edge belt bounds are exact rational inequalities; real interval is
-- treated by the same ordered-field algebra in the review.
theorem diagonal_bounds_rat (a D : Rat)
    (ha : -1/2 < a) (hb : a < -2/5)
    (hD : (1-a)*D = 2-4*a) : 0 < D ∧ D < 3 := by
  have hp : 0 < 1-a := by grind
  constructor
  · apply Classical.byContradiction; intro h
    have hn : D ≤ 0 := Rat.not_lt.mp h
    have hm := Rat.mul_le_mul_of_nonneg_left hn (Rat.le_of_lt hp)
    grind
  · apply Classical.byContradiction; intro h
    have hge : 3 ≤ D := Rat.not_lt.mp h
    have hm := Rat.mul_le_mul_of_nonneg_left hge (Rat.le_of_lt hp)
    grind

-- All ring angles in complex form, checked independently of trigonometry.
structure C (K : Type) where
  x : K
  y : K

def mulC (p q : C K) : C K := ⟨p.x*q.x-p.y*q.y,p.x*q.y+p.y*q.x⟩
def normC (p : C K) : K := p.x*p.x+p.y*p.y
def cOne : C K := ⟨1,0⟩
def mkV (r z : K) (u : C K) : V K := ⟨r*u.x,r*u.y,z⟩

-- The exact four-edge belt uses q0,q1,q2 from the author's ring.
theorem changing_diag (a b r s : K) (u : C K)
    (hr : r*r+a*a=1) (hs : s*s+b*b=1) (hu : normC u=1)
    (hc : 2*(r*s*u.x+a*b)=1) (hb : 2*(b-a)=1)
    (h1 : 1+a≠0) (nozd : ∀ x y : K, x*y=0 → x=0 ∨ y=0) :
    (1-a)*dist (mkV s b cOne) (mkV s b (mulC u u)) = 2-4*a := by
  let D := dist (mkV s b cOne) (mkV s b (mulC u u))
  have hd : D=4*s*s*u.y*u.y := by
    dsimp [D]; unfold dist mkV cOne mulC normC at *; grind
  have H : 2*r*s*u.x=1-2*a*b := by grind
  have Hsq : 4*r*r*s*s*u.x*u.x=(1-2*a*b)^2 := by
    have hh := congrArg (fun x : K => x*x) H
    grind
  have hnum : r*r*D=(1+a)*(2-4*a) := by
    calc
      r*r*D = 4*r*r*s*s-(1-2*a*b)^2 := by
        clear hr hs hb hc H h1 nozd
        unfold normC at hu
        grind
      _ = 3-4*a*a-4*b*b+4*a*b := by
        clear hu hc hb H Hsq hd h1 nozd
        grind
      _ = (1+a)*(2-4*a) := by
        clear hr hs hu hc H Hsq hd h1 nozd
        grind
  have hprod : (1+a)*((1-a)*D-(2-4*a))=0 := by
    clear hs hu hc hb H Hsq hd h1 nozd
    grind
  rcases nozd _ _ hprod with h|h
  · exact False.elim (h1 h)
  · change (1-a)*D=2-4*a
    clear hr hs hu hc hb H Hsq hd hnum hprod h1 nozd
    grind

theorem diagonal_cross (a a' D D' : K)
    (h : (1-a)*D=2-4*a) (h' : (1-a')*D'=2-4*a') :
    (1-a)*(1-a')*(D-D')=2*(a'-a) := by
  calc
    (1-a)*(1-a')*(D-D') = (1-a')*((1-a)*D)-(1-a)*((1-a')*D') := by grind
    _ = 2*(a'-a) := by rw [h,h']; grind

abbrev Face := Nat × Nat × Nat

def cap (pole base : Nat) : List Face := (List.range 8).map (fun i => (pole,base+i,base+(i+1)%8))
def down (i : Nat) : Bool := [0,3,4,7].contains i
def band : List Face := (List.range 8).flatMap fun i =>
  let j := (i+1)%8
  if down i then [(i,j,j+8),(i,j+8,i+8)]
  else [(i,j,i+8),(j,j+8,i+8)]
def faces : List Face := cap 16 0 ++ cap 17 8 ++ band

def edges (f : Face) : List (Nat × Nat) :=
  let e (x y : Nat) := (min x y,max x y)
  [e f.1 f.2.1,e f.2.1 f.2.2,e f.1 f.2.2]
def twoCap : List Face := (cap 16 0).take 2
def rest : List Face := (cap 16 0).drop 2 ++ cap 17 8 ++ band
def smallBelt : List (Nat × Nat) := [(0,16),(0,1),(1,2),(2,16)]

theorem counts : faces.length=32 ∧ (faces.flatMap edges).eraseDups.length=48 := by decide

theorem all_edges_twice : ∀ e ∈ (faces.flatMap edges).eraseDups, (faces.flatMap edges).count e=2 := by decide

theorem two_cap_interface : ∀ e ∈ (faces.flatMap edges).eraseDups,
  ((twoCap.flatMap edges).count e=1 ∧ (rest.flatMap edges).count e=1) ↔ e ∈ smallBelt := by decide

theorem two_cap_disk : twoCap = [(16,0,1),(16,1,2)] := by decide

#print axioms gram_identity
#print axioms belt_gram
#print axioms belt_noncoplanar
#print axioms diagonal_bounds_rat
#print axioms changing_diag
#print axioms diagonal_cross
#print axioms counts
#print axioms all_edges_twice
#print axioms two_cap_interface
#print axioms two_cap_disk
end DomeBelt90
