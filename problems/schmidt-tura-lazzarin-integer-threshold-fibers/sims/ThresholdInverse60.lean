import Std

namespace ThresholdInverse60

structure Blocks where
  a : Int
  b : Int
  c : Int
  d : Int
  deriving DecidableEq, Repr

def Blocks.order (g : Blocks) : Int := g.a+g.b+g.c+g.d
def Blocks.positive (g : Blocks) : Prop := 0<g.a ∧ 0<g.b ∧ 0<g.c ∧ 0<g.d
instance (g : Blocks) : Decidable g.positive := by unfold Blocks.positive; infer_instance

def qpoly (g : Blocks) (t : Int) : Int :=
  t^4+(2-g.b-g.d)*t^3+(1-g.b-g.d-g.a*(g.b+g.d)-g.c*g.d)*t^2+
    (g.b*g.c*g.d-g.a*(g.b+g.d)-g.c*g.d)*t+g.a*g.b*g.c*g.d

def rpoly (x y u v t : Int) : Int := (t-x)*(t-y)*(t+u)*(t+v)

def valid (g : Blocks) (x y u v : Int) : Prop :=
  g.b+g.d=x+y-u-v+2 ∧
  g.a*g.b*g.c*g.d=x*y*u*v ∧
  (g.a-1)*g.b*g.c*g.d=(x+1)*(y+1)*(u-1)*(v-1) ∧
  1-(g.b+g.d)-g.a*(g.b+g.d)-g.c*g.d=x*y+u*v-(x+y)*(u+v)
instance (g : Blocks) (x y u v : Int) : Decidable (valid g x y u v) := by unfold valid; infer_instance

def inverse (x y u v : Int) : Blocks :=
  let B := x+y-u-v+2
  let E := x*y*u*v
  let W := E-(x+1)*(y+1)*(u-1)*(v-1)
  let a := E/W
  let V := 1-B-(x*y+u*v-(x+y)*(u+v))-a*B
  let b := W/V
  let d := B-b
  let c := V/d
  ⟨a,b,c,d⟩

-- Four integer identities determine the full quartic, at every integer t.
theorem valid_poly (g : Blocks) (x y u v t : Int) (h : valid g x y u v) :
    qpoly g t = rpoly x y u v t := by
  rcases g with ⟨a,b,c,d⟩
  simp [valid] at h
  simp [qpoly,rpoly]
  rcases h with ⟨hB,hE,hW,hL⟩
  have hlin : b*c*d-a*(b+d)-c*d = x*y*(u+v)-(x+y)*u*v := by
    grind (splits := 0)
  -- note: expand (t-x)(t-y)(t+u)(t+v) to match coefficients
  grind (splits := 0)

-- The inverse divisions are exact whenever the root equations hold.
theorem inverse_complete (g : Blocks) (x y u v : Int) (hp : g.positive)
    (h : valid g x y u v) : inverse x y u v = g := by
  rcases g with ⟨a,b,c,d⟩
  simp [valid,Blocks.positive] at h hp
  rcases h with ⟨hB,hE,hF,hL⟩
  rcases hp with ⟨ha,hb,hc,hd⟩
  have hW : x*y*u*v-(x+1)*(y+1)*(u-1)*(v-1)=b*c*d := by grind
  have hw0 : b*c*d ≠ 0 := by
    have hbc : 0 < b*c := Int.mul_pos hb hc
    exact Int.ne_of_gt (Int.mul_pos hbc hd)
  have hv0 : c*d ≠ 0 := Int.ne_of_gt (Int.mul_pos hc hd)
  have hd0 : d ≠ 0 := Int.ne_of_gt hd
  have hA : (x*y*u*v)/(x*y*u*v-(x+1)*(y+1)*(u-1)*(v-1))=a := by
    rw [hW, ← hE]
    have he : a*b*c*d=a*(b*c*d) := by grind
    rw [he, Int.mul_ediv_cancel a hw0]
  have hV : 1-(x+y-u-v+2)-(x*y+u*v-(x+y)*(u+v))-a*(x+y-u-v+2)=c*d := by grind
  have hbb : (b*c*d)/(c*d)=b := by
    have hmul : b*c*d=b*(c*d) := by grind
    rw [hmul,Int.mul_ediv_cancel b hv0]
  dsimp only [inverse]
  rw [hA, hV, hW, hbb, ← hB]
  have hd' : b+d-b=d := by omega
  rw [hd', Int.mul_ediv_cancel c hd0]

-- Exact bounded inverse-root enumeration, including repeated roots.
def candidates (x : Nat) : List Blocks :=
  (List.range x).flatMap fun y0 =>
  (List.range x).flatMap fun u0 =>
  ((List.range (u0+1)).filterMap fun v0 =>
    let X : Int := x
    let Y : Int := (y0+1 : Nat)
    let U : Int := (u0+1 : Nat)
    let V : Int := (v0+1 : Nat)
    let g := inverse X Y U V
    if g.positive ∧ valid g X Y U V then some g else none)

theorem candidate_mem (g : Blocks) (x y u v : Nat) (_hx : 0<x) (hy : 0<y ∧ y≤x)
    (hu : 0<u ∧ u≤x) (hv : 0<v ∧ v≤u) (hp : g.positive)
    (h : valid g x y u v) : g ∈ candidates x := by
  unfold candidates
  apply List.mem_flatMap.mpr
  refine ⟨y-1,List.mem_range.mpr (by omega),?_⟩
  apply List.mem_flatMap.mpr
  refine ⟨u-1,List.mem_range.mpr (by omega),?_⟩
  apply List.mem_filterMap.mpr
  refine ⟨v-1,List.mem_range.mpr (by omega),?_⟩
  have ey : y-1+1=y := by omega
  have eu : u-1+1=u := by omega
  have ev : v-1+1=v := by omega
  simp only [ey,eu,ev]
  rw [inverse_complete g x y u v hp h]
  simp [hp,h]

def accepted (g : Blocks) : Bool :=
  decide (19 ≤ g.order ∧ (g.order=19 → g=⟨1,7,5,6⟩) ∧
    (2≤g.a → 27≤g.order) ∧ (2≤g.a ∧ g.order=27 → g=⟨6,8,10,3⟩))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check0 : (candidates 0).all accepted = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check1 : (candidates 1).all accepted = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check2 : (candidates 2).all accepted = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check3 : (candidates 3).all accepted = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check4 : (candidates 4).all accepted = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check5 : (candidates 5).all accepted = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check6 : (candidates 6).all accepted = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check7 : (candidates 7).all accepted = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check8 : (candidates 8).all accepted = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check9 : (candidates 9).all accepted = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check10 : (candidates 10).all accepted = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check11 : (candidates 11).all accepted = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check12 : (candidates 12).all accepted = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check13 : (candidates 13).all accepted = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check14 : (candidates 14).all accepted = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check15 : (candidates 15).all accepted = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check16 : (candidates 16).all accepted = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check17 : (candidates 17).all accepted = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check18 : (candidates 18).all accepted = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check19 : (candidates 19).all accepted = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check20 : (candidates 20).all accepted = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check21 : (candidates 21).all accepted = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check22 : (candidates 22).all accepted = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check23 : (candidates 23).all accepted = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check24 : (candidates 24).all accepted = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check25 : (candidates 25).all accepted = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check26 : (candidates 26).all accepted = true := by decide +kernel

theorem bounded_checks : (List.range 27).all (fun x => (candidates x).all accepted) = true := by
  apply List.all_eq_true.mpr
  intro x hx
  have hb : x < 27 := List.mem_range.mp hx
  by_cases h0 : x = 0
  · subst x; exact check0
  by_cases h1 : x = 1
  · subst x; exact check1
  by_cases h2 : x = 2
  · subst x; exact check2
  by_cases h3 : x = 3
  · subst x; exact check3
  by_cases h4 : x = 4
  · subst x; exact check4
  by_cases h5 : x = 5
  · subst x; exact check5
  by_cases h6 : x = 6
  · subst x; exact check6
  by_cases h7 : x = 7
  · subst x; exact check7
  by_cases h8 : x = 8
  · subst x; exact check8
  by_cases h9 : x = 9
  · subst x; exact check9
  by_cases h10 : x = 10
  · subst x; exact check10
  by_cases h11 : x = 11
  · subst x; exact check11
  by_cases h12 : x = 12
  · subst x; exact check12
  by_cases h13 : x = 13
  · subst x; exact check13
  by_cases h14 : x = 14
  · subst x; exact check14
  by_cases h15 : x = 15
  · subst x; exact check15
  by_cases h16 : x = 16
  · subst x; exact check16
  by_cases h17 : x = 17
  · subst x; exact check17
  by_cases h18 : x = 18
  · subst x; exact check18
  by_cases h19 : x = 19
  · subst x; exact check19
  by_cases h20 : x = 20
  · subst x; exact check20
  by_cases h21 : x = 21
  · subst x; exact check21
  by_cases h22 : x = 22
  · subst x; exact check22
  by_cases h23 : x = 23
  · subst x; exact check23
  by_cases h24 : x = 24
  · subst x; exact check24
  by_cases h25 : x = 25
  · subst x; exact check25
  by_cases h26 : x = 26
  · subst x; exact check26
  omega

theorem min_and_unique (g : Blocks) (x y u v : Nat) (hx : 0<x ∧ x≤26)
    (hy : 0<y ∧ y≤x) (hu : 0<u ∧ u≤x) (hv : 0<v ∧ v≤u)
    (hp : g.positive) (h : valid g x y u v) :
    19 ≤ g.order ∧ (g.order=19 → g=⟨1,7,5,6⟩) ∧
    (2≤g.a → 27≤g.order) ∧ (2≤g.a ∧ g.order=27 → g=⟨6,8,10,3⟩) := by
  have h1 := (List.all_eq_true.mp bounded_checks) x (List.mem_range.mpr (by omega))
  have h2 := (List.all_eq_true.mp h1) g (candidate_mem g x y u v hx.1 hy hu hv hp h)
  exact of_decide_eq_true h2

theorem witness19 : valid ⟨1,7,5,6⟩ 14 3 5 1 ∧ Blocks.positive ⟨1,7,5,6⟩ ∧ Blocks.order ⟨1,7,5,6⟩=19 := by decide

theorem witness27 : valid ⟨6,8,10,3⟩ 15 4 6 4 ∧ Blocks.positive ⟨6,8,10,3⟩ ∧ Blocks.order ⟨6,8,10,3⟩=27 := by decide

#print axioms valid_poly
#print axioms inverse_complete
#print axioms candidate_mem
#print axioms bounded_checks
#print axioms min_and_unique
#print axioms witness19
#print axioms witness27
end ThresholdInverse60
