import Std

/-! Exact witness-skeleton and scalar threshold certificate. The graph surgery,
Schur complement, forest and weighted Wiener theorems are separate analytic
bridges, not assertions encoded in this finite arithmetic file. -/
namespace NBCubicThreshold33
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def c : Rat := 395/1512
def ell : Rat := 613/1512
def delta : Rat := 25/756
def beta : Rat := 25/3024
def aff (s k : Rat) : Rat := (c+1/3)*s+ell*(k-2)-1
def U (s k : Rat) : Rat := (19*s+5*k-30)/36
def port (s k : Rat) : Rat := (s-k)/3+(k-1)/2
def att (s : Rat) : Rat := 3/(2*(s+1))
def M (s k : Nat) : Rat :=
  if s=k then 2*((s:Rat)^2-1)/(3*((s:Rat)+2))
  else if s=7 && k=1 then 300611/124124
  else if s=9 && k=1 then 2853437/871332
  else (1-att s)*U s k+att s*port s k

def charge (s k : Nat) : Rat :=
  if (s-k+2)%6=2 then 2*delta else if (s-k+2)%6=4 then delta else 0

def margin (s k : Nat) (L : Rat) : Rat :=
  aff s k-M s k-max 0 (L-((k:Rat)-1)/(3*(k:Rat)))-charge s k

structure Witness where
  k : Nat
  split : Array Nat
  a : Nat
  b : Nat
  d : Nat

def witnesses : List Witness := [
  ⟨3, #[0, 0, 1, 1], 1, 1, 1⟩,
  ⟨4, #[0, 0, 1, 1, 1], 1, 1, 2⟩,
  ⟨5, #[0, 0, 1, 1, 2, 1], 1, 2, 2⟩,
  ⟨6, #[0, 0, 1, 1, 2, 1, 1], 2, 2, 2⟩,
  ⟨7, #[0, 0, 1, 1, 2, 1, 2, 1], 1, 2, 4⟩,
  ⟨8, #[0, 0, 1, 1, 2, 2, 2, 1, 1], 2, 2, 4⟩,
  ⟨9, #[0, 0, 1, 1, 2, 2, 2, 3, 1, 1], 2, 3, 4⟩,
  ⟨10, #[0, 0, 1, 1, 2, 2, 2, 3, 4, 1, 1], 2, 4, 4⟩,
  ⟨11, #[0, 0, 1, 1, 2, 2, 2, 3, 4, 1, 2, 1], 3, 4, 4⟩,
  ⟨12, #[0, 0, 1, 1, 2, 2, 2, 3, 4, 2, 2, 1, 1], 4, 4, 4⟩,
  ⟨13, #[0, 0, 1, 1, 2, 2, 2, 3, 4, 4, 2, 3, 1, 1], 2, 3, 8⟩,
  ⟨14, #[0, 0, 1, 1, 2, 2, 2, 3, 4, 4, 2, 3, 4, 1, 1], 2, 4, 8⟩,
  ⟨15, #[0, 0, 1, 1, 2, 2, 2, 3, 4, 4, 4, 3, 4, 1, 2, 1], 3, 4, 8⟩,
  ⟨16, #[0, 0, 1, 1, 2, 2, 2, 3, 4, 4, 4, 4, 4, 2, 2, 1, 1], 4, 4, 8⟩,
  ⟨17, #[0, 0, 1, 1, 2, 2, 2, 3, 4, 4, 4, 4, 4, 5, 2, 2, 1, 1], 4, 5, 8⟩,
  ⟨18, #[0, 0, 1, 1, 2, 2, 2, 3, 4, 4, 4, 4, 4, 5, 6, 3, 2, 1, 1], 4, 6, 8⟩,
  ⟨19, #[0, 0, 1, 1, 2, 2, 2, 3, 4, 4, 4, 4, 4, 5, 6, 7, 4, 2, 1, 1], 4, 7, 8⟩,
  ⟨20, #[0, 0, 1, 1, 2, 2, 2, 3, 4, 4, 4, 4, 4, 5, 6, 7, 8, 2, 2, 1, 1], 4, 8, 8⟩,
  ⟨21, #[0, 0, 1, 1, 2, 2, 2, 3, 4, 4, 4, 4, 4, 5, 6, 7, 8, 4, 2, 3, 1, 1], 5, 8, 8⟩,
  ⟨22, #[0, 0, 1, 1, 2, 2, 2, 3, 4, 4, 4, 4, 4, 5, 6, 7, 8, 4, 2, 3, 4, 1, 1], 6, 8, 8⟩,
  ⟨23, #[0, 0, 1, 1, 2, 2, 2, 3, 4, 4, 4, 4, 4, 5, 6, 7, 8, 8, 4, 3, 4, 1, 2, 1], 7, 8, 8⟩,
  ⟨24, #[0, 0, 1, 1, 2, 2, 2, 3, 4, 4, 4, 4, 4, 5, 6, 7, 8, 8, 4, 4, 4, 2, 2, 1, 1], 8, 8, 8⟩,
  ⟨25, #[0, 0, 1, 1, 2, 2, 2, 3, 4, 4, 4, 4, 4, 5, 6, 7, 8, 8, 8, 4, 4, 5, 2, 2, 1, 1], 4, 5, 16⟩,
  ⟨26, #[0, 0, 1, 1, 2, 2, 2, 3, 4, 4, 4, 4, 4, 5, 6, 7, 8, 8, 8, 4, 4, 5, 6, 3, 2, 1, 1], 4, 6, 16⟩,
  ⟨27, #[0, 0, 1, 1, 2, 2, 2, 3, 4, 4, 4, 4, 4, 5, 6, 7, 8, 8, 8, 8, 4, 5, 6, 7, 4, 2, 1, 1], 4, 7, 16⟩,
  ⟨28, #[0, 0, 1, 1, 2, 2, 2, 3, 4, 4, 4, 4, 4, 5, 6, 7, 8, 8, 8, 8, 4, 5, 6, 7, 8, 2, 2, 1, 1], 4, 8, 16⟩,
  ⟨29, #[0, 0, 1, 1, 2, 2, 2, 3, 4, 4, 4, 4, 4, 5, 6, 7, 8, 8, 8, 8, 8, 5, 6, 7, 8, 4, 2, 3, 1, 1], 5, 8, 16⟩,
  ⟨30, #[0, 0, 1, 1, 2, 2, 2, 3, 4, 4, 4, 4, 4, 5, 6, 7, 8, 8, 8, 8, 8, 8, 6, 7, 8, 4, 2, 3, 4, 1, 1], 6, 8, 16⟩,
  ⟨31, #[0, 0, 1, 1, 2, 2, 2, 3, 4, 4, 4, 4, 4, 5, 6, 7, 8, 8, 8, 8, 8, 8, 8, 7, 8, 8, 4, 3, 4, 1, 2, 1], 7, 8, 16⟩,
  ⟨32, #[0, 0, 1, 1, 2, 2, 2, 3, 4, 4, 4, 4, 4, 5, 6, 7, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 4, 4, 4, 2, 2, 1, 1], 8, 8, 16⟩,
  ⟨33, #[0, 0, 1, 1, 2, 2, 2, 3, 4, 4, 4, 4, 4, 5, 6, 7, 8, 8, 8, 8, 8, 8, 8, 8, 8, 9, 8, 4, 4, 4, 2, 2, 1, 1], 8, 9, 16⟩,
  ⟨34, #[0, 0, 1, 1, 2, 2, 2, 3, 4, 4, 4, 4, 4, 5, 6, 7, 8, 8, 8, 8, 8, 8, 8, 8, 8, 9, 10, 4, 4, 5, 4, 3, 2, 1, 1], 8, 10, 16⟩,
  ⟨35, #[0, 0, 1, 1, 2, 2, 2, 3, 4, 4, 4, 4, 4, 5, 6, 7, 8, 8, 8, 8, 8, 8, 8, 8, 8, 9, 10, 11, 4, 5, 6, 4, 4, 2, 1, 1], 8, 11, 16⟩,
  ⟨36, #[0, 0, 1, 1, 2, 2, 2, 3, 4, 4, 4, 4, 4, 5, 6, 7, 8, 8, 8, 8, 8, 8, 8, 8, 8, 9, 10, 11, 12, 5, 6, 7, 4, 2, 2, 1, 1], 8, 12, 16⟩,
  ⟨37, #[0, 0, 1, 1, 2, 2, 2, 3, 4, 4, 4, 4, 4, 5, 6, 7, 8, 8, 8, 8, 8, 8, 8, 8, 8, 9, 10, 11, 12, 13, 6, 7, 8, 4, 2, 2, 1, 1], 8, 13, 16⟩,
  ⟨38, #[0, 0, 1, 1, 2, 2, 2, 3, 4, 4, 4, 4, 4, 5, 6, 7, 8, 8, 8, 8, 8, 8, 8, 8, 8, 9, 10, 11, 12, 13, 14, 7, 8, 4, 4, 3, 2, 1, 1], 8, 14, 16⟩,
  ⟨39, #[0, 0, 1, 1, 2, 2, 2, 3, 4, 4, 4, 4, 4, 5, 6, 7, 8, 8, 8, 8, 8, 8, 8, 8, 8, 9, 10, 11, 12, 13, 14, 15, 8, 8, 4, 4, 4, 2, 1, 1], 8, 15, 16⟩
]

def edgeCost (k i : Nat) : Nat := if i>1 then 2*i*(k-i) else 0

def rootTable (w : Witness) : Array (Nat × Nat) :=
  (List.range (w.k-1)).foldl (fun tab j =>
    let i := j+2
    let a := w.split[i]!
    let b := i-a
    let x := tab[a]!
    let y := tab[b]!
    tab.push (x.1+y.1+edgeCost w.k a+edgeCost w.k b, 1+max x.2 y.2))
    #[(0,0),(0,0)]

def rootValue (w : Witness) : Nat × Nat := (rootTable w)[w.k]!

def unrootValue (w : Witness) : Nat × Nat :=
  let t := rootTable w
  let x := t[w.a]!
  let y := t[w.b]!
  let z := t[w.d]!
  (x.1+y.1+z.1+edgeCost w.k w.a+edgeCost w.k w.b+edgeCost w.k w.d,
    max x.2 (max y.2 z.2))

def witnessOK (w : Witness) : Bool :=
  w.split.size == w.k+1 &&
  (List.range (w.k-1)).all (fun j => decide (0<w.split[j+2]! ∧ w.split[j+2]!<j+2)) &&
  decide (0<w.a ∧ 0<w.b ∧ 0<w.d ∧ w.a+w.b+w.d=w.k) &&
  decide ((rootValue w).2≤9 ∧ (unrootValue w).2≤4)

def marginsOK (w : Witness) : Bool :=
  let L0 : Rat := ((unrootValue w).1:Rat)/(w.k:Rat)^2
  let L1 : Rat := ((rootValue w).1:Rat)/(w.k:Rat)^2
  ([0,2,4,6,8]:List Nat).all (fun h =>
    let s := w.k+h
    decide ((s:Rat)/75≤margin s w.k (if h≤2 then L0 else L1)))

theorem witness_coverage : witnesses.map (·.k) = (List.range 37).map (·+3) := by decide +kernel

theorem finite_skeletons : witnesses.all witnessOK = true := by decide +kernel

theorem finite_margins : witnesses.all marginsOK = true := by decide +kernel

theorem small_port_margins :
  ([7,9,11,13,15]:List Nat).all (fun s => decide ((s:Rat)/75≤margin s 1 0)) = true ∧
  ([6,8,10]:List Nat).all (fun s => decide ((s:Rat)/75≤margin s 2 0)) = true := by decide +kernel

theorem small_mass_margins : margin 3 3 0=71/1260 ∧ margin 4 4 (1/2)=13/63 ∧
    907/6300≤margin 5 3 0 ∧ margin 5 5 (24/25)=907/6300 := by decide +kernel

theorem special_any_root : 153017/62062≤(300611/124124:Rat)+1/16 ∧
    3614141/1089165≤(2853437/871332:Rat)+1/16 ∧ (1/21:Rat)≤1/16 := by decide +kernel

theorem attenuation_step (s k : Rat) :
    (7*(s+6)-k-12)*(s+1)-(7*s-k-12)*(s+7)=6*(k+19) := by grind

theorem affine_gain_step : (101:Rat)/252 > 6/75 := by decide +kernel

theorem tail_anchor : 40^3 < (2:Nat)^16 ∧
    (40:Rat)/3-1478/1512-32/3-2*delta > 40/75 ∧
    (1:Rat)/3-1/75-3/40>0 ∧ (101:Rat)/1512>1/75 := by decide +kernel

theorem phase_depth (x : Rat) : 10*x-2 ≤ 6*(1+x)*(x-1/8) := by
  have h := Rat.mul_nonneg (show 0 ≤ (48*x-19)*(48*x-19) by
    by_cases h : 0 ≤ 48*x-19
    · exact Rat.mul_nonneg h h
    · have h' : 0 ≤ -(48*x-19) := by grind
      have hh := Rat.mul_nonneg h' h'
      grind) (show (0:Rat)≤1 by decide)
  grind

theorem comparison_budget :
    (3:Rat)/1000+(20+13/3)/992<1/32 ∧
    (991:Rat)^2/(992^2*3)>1/4 ∧
    1/3+2*ell+1/3000<7/6 ∧
    (1+(2:Rat)/1000)*314/378<5/6 ∧
    2*delta+(158/21+50/3)/1000<1/10 ∧
    -(107:Rat)/16+17/50+21/10 < -4 := by decide +kernel

def N : Nat := 12100
def B : Nat := 4600

theorem bad_mass_anchor : 96*(B+2)<(2:Nat)^19 ∧ beta*(B:Rat)>38 ∧
    beta>3/(B+2:Nat) := by decide +kernel

theorem threshold_constants : N<(2:Nat)^14 ∧ B<N ∧
    (48:Rat)/(N:Rat)≤1/75-beta ∧ (31:Rat)>216/7 ∧
    (865:Rat)/756>1 ∧ B<8192 := by decide +kernel

def ceilLog (x : Nat) : Nat := if x≤1 then 0 else Nat.log2 (x-1)+1

def hFor (b q : Nat) : Nat :=
  if 4*q>b then 0 else
    let e := (b-4*q)/6
    ceilLog (e+1)+(if e=0 then q else min q 1)

def hUpper (b : Nat) : Nat := max (hFor b 0) (max (hFor b 1) (hFor b 2))

def localMargin (u : Nat) : Rat :=
  if u=0 then 0 else if u=3 then 71/1260 else if u=4 then 13/63
  else if u=5 then 907/6300 else (u:Rat)/75

def p0 (b : Nat) : Rat := max 0 (23-beta*(b:Rat)+(b:Rat)/(16*(N:Rat)))

def constant (b R h : Nat) : Rat :=
  let M := (N:Rat)/(N-R:Nat)*p0 b+1/3
  (b:Rat)/16+10*(b:Rat)/9+31+2*(R:Rat)*M+2*((R:Rat)+5)*(h:Rat)

def slope (R : Nat) : Rat := 6*(R:Rat)/(N-R:Nat)
def D (b : Nat) : Nat := 2*min (b-1) 24

def contractOK (b : Nat) : Bool :=
  decide (constant b 8 2+(D b:Rat)*(b:Rat)<(N:Rat)*localMargin b ∧ slope 8<localMargin b)

def bigOK (b : Nat) : Bool :=
  let g := beta*((b:Rat)-8)
  decide ((D b:Rat)≤(N:Rat)*(1/75-beta) ∧
    constant b b (hUpper b)<(N:Rat)*g ∧ slope b<g)

def smallOK (b : Nat) : Bool :=
  (List.range (b/4+1)).all (fun d =>
    let u := b-4*d
    if u=1 || u=2 || (u=0 && d<3) then true else
      let g := if u=0 then delta*((d-d%3:Nat):Rat) else localMargin u+delta*((d-2:Nat):Rat)
      decide (constant b b (hUpper b)+(D b:Rat)*(u:Rat)<(N:Rat)*g ∧ slope b<g))

theorem small_arithmetic : (List.range 16).all (fun b => smallOK (b+4)) = true := by decide +kernel

theorem local_special : (3:Rat)/75≤localMargin 3 ∧ (4:Rat)/75≤localMargin 4 ∧ (5:Rat)/75≤localMargin 5 := by decide +kernel

-- Split into fixed ranges to keep kernel reduction bounded.

-- Interval bounds replace thousands of individual scalar checks. Monotonicity
-- of p0, hUpper, reciprocal factors and the positive margin is analytic.
def bigInterval (lo hi : Nat) : Bool :=
  let g : Rat := beta*(1-8/(lo:Rat))
  let e : Rat := 1/16+10/9+31/(lo:Rat)+
    2*((N:Rat)/(N-hi:Nat)*p0 lo+1/3)+2*(1+5/(lo:Rat))*(hUpper hi:Rat)
  decide (e<(N:Rat)*g ∧ (6:Rat)/(N-hi:Nat)<g)

def contractInterval (lo hi : Nat) : Bool :=
  let e : Rat := 1/16+10/9+83/(lo:Rat)+16/(lo:Rat)*((N:Rat)/(N-8:Nat)*p0 lo+1/3)+(D hi:Rat)
  decide (e<(N:Rat)/75 ∧ slope 8<(lo:Rat)/75)

theorem big_intervals : bigInterval 20 50 = true ∧ bigInterval 51 1000 = true ∧
    bigInterval 1001 4600 = true := by decide +kernel

theorem contraction_intervals : contractOK 3 = true ∧ contractOK 4 = true ∧
    contractOK 5 = true ∧ contractInterval 6 4600 = true := by decide +kernel

theorem p0_decreasing_coefficient : (0:Rat)<beta-1/(16*(N:Rat)) := by decide +kernel

theorem large_u_payment : (48:Rat)≤(N:Rat)*(1/75-beta) := by decide +kernel
#print axioms witness_coverage
#print axioms finite_skeletons
#print axioms finite_margins
#print axioms small_port_margins
#print axioms small_mass_margins
#print axioms special_any_root
#print axioms attenuation_step
#print axioms affine_gain_step
#print axioms tail_anchor
#print axioms phase_depth
#print axioms comparison_budget
#print axioms bad_mass_anchor
#print axioms threshold_constants
#print axioms small_arithmetic
#print axioms local_special
#print axioms big_intervals
#print axioms contraction_intervals
#print axioms p0_decreasing_coefficient
#print axioms large_u_payment
end NBCubicThreshold33
