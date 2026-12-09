import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FortLP11

-- Integer coefficient vectors, lowest degree first.
abbrev Poly := List Int
def peval : Poly → Int → Int
  | [], _ => 0
  | a :: as, t => a + t * peval as t
def padd : Poly → Poly → Poly
  | [], q => q
  | p, [] => p
  | a :: as, b :: bs => (a+b) :: padd as bs
def pneg (p : Poly) : Poly := p.map (fun x => -x)
def psub (p q : Poly) : Poly := padd p (pneg q)
def pscale (a : Int) (p : Poly) : Poly := p.map (fun x => a*x)
def pmul : Poly → Poly → Poly
  | [], _ => []
  | a :: as, q => padd (pscale a q) (0 :: pmul as q)
def psum (ps : List Poly) : Poly := ps.foldr padd []
def nn (p : Poly) : Bool := p.all (fun a => decide (0 ≤ a))
def zz (p : Poly) : Bool := p.all (fun a => a == 0)

infixl:65 " +p " => padd
infixl:65 " -p " => psub
infixl:70 " *p " => pmul

theorem eval_add (p q : Poly) (t : Int) : peval (p +p q) t = peval p t + peval q t := by
  induction p generalizing q with
  | nil => simp [padd, peval]
  | cons a as ih =>
    cases q with
    | nil => simp [padd, peval]
    | cons b bs =>
      simp only [padd, peval, ih, Int.mul_add]
      omega

theorem eval_neg (p : Poly) (t : Int) : peval (pneg p) t = -(peval p t) := by
  induction p with
  | nil => simp [pneg, peval]
  | cons a as ih =>
    simp only [pneg, List.map_cons, peval] at ih ⊢
    rw [ih, Int.mul_neg]
    omega

theorem eval_sub (p q : Poly) (t : Int) : peval (p -p q) t = peval p t - peval q t := by
  simp [psub, eval_add, eval_neg, Int.sub_eq_add_neg]

theorem eval_scale (a : Int) (p : Poly) (t : Int) : peval (pscale a p) t = a * peval p t := by
  induction p with
  | nil => simp [pscale, peval]
  | cons b bs ih =>
    simp only [pscale, List.map_cons, peval] at ih ⊢
    rw [ih, Int.mul_add, ← Int.mul_assoc, Int.mul_comm t a, Int.mul_assoc]

theorem eval_mul (p q : Poly) (t : Int) : peval (p *p q) t = peval p t * peval q t := by
  induction p with
  | nil => simp [pmul, peval]
  | cons a as ih =>
    simp only [pmul, eval_add, eval_scale, peval, Int.zero_add, ih, Int.add_mul, Int.mul_assoc]

theorem eval_sum (ps : List Poly) (t : Int) : peval (psum ps) t = (ps.map (fun p => peval p t)).sum := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    simp only [psum, List.foldr_cons, List.map_cons, List.sum_cons] at ih ⊢
    rw [eval_add, ih]

theorem eval_nonneg (p : Poly) (t : Int) (ht : 0 ≤ t) (h : nn p = true) : 0 ≤ peval p t := by
  induction p with
  | nil => simp [peval]
  | cons a as ih =>
    simp [nn] at h
    simp only [peval]
    have hb := ih (by simpa [nn] using h.2)
    exact Int.add_nonneg h.1 (Int.mul_nonneg ht hb)

theorem eval_zero (p : Poly) (t : Int) (h : zz p = true) : peval p t = 0 := by
  induction p with
  | nil => rfl
  | cons a as ih =>
    simp [zz] at h
    simp [peval, h.1, ih (by simpa [zz] using h.2)]

abbrev Sig := Nat × Nat
-- Core vertices 4,5,6,9,10,11, in this order.
def direct : List (Nat × Nat) := [(0,1),(0,2),(0,3),(3,4),(0,5),(3,5)]
def paths : List (Nat × Nat) := [(0,1),(0,2),(1,3),(2,4),(4,5),(0,5)]
def bit (n j : Nat) : Bool := n.testBit j
def bi (b : Bool) : Int := if b then 1 else 0
def coreBit (s : Sig) (v : Nat) : Bool := bit s.1 v
def active (s : Sig) (j : Nat) : Bool := bit s.2 j

def neighbors (v : Nat) : List Nat := direct.filterMap (fun (u,w) => if u==v then some w else if w==v then some u else none)
def incident (v : Nat) : List Nat := (List.range 6).filter (fun j => let (u,w) := paths[j]!; u==v || w==v)
def valid (s : Sig) : Bool :=
  (s.1 != 0 || s.2 != 0) &&
  (List.range 6).all (fun j => let (u,v) := paths[j]!; !(coreBit s u || coreBit s v) || active s j) &&
  (List.range 6).all (fun v => coreBit s v ||
    ((neighbors v).filter (coreBit s)).length + ((incident v).filter (active s)).length != 1)
def sigs : List Sig := ((List.range 64).flatMap (fun c => (List.range 64).map (fun h => (c,h)))).filter valid

theorem signature_count : sigs.length = 98 := by decide

inductive Row where
  | u (v : Nat)
  | w (j : Nat)
  | e (j v : Nat)
  | p (j : Nat)
  deriving DecidableEq, Repr

def rows : List Row := (List.range 6).map Row.u ++ (List.range 6).flatMap (fun j => let (u,v) := paths[j]!; [Row.w j, Row.e j u, Row.e j v, Row.p j])

def K (m : Poly) (j : Nat) : Poly :=
  if j==0 then [3] *p m +p [2] else if j==1 || j==5 then m +p [1]
  else if j==4 then m else [2] *p m +p [1]
def coeff (m : Poly) (r : Row) (s : Sig) : Poly :=
  match r with
  | .u v => [bi (coreBit s v)]
  | .w j => [bi (active s j)]
  | .e j v => [bi (active s j) - bi (coreBit s v)]
  | .p j =>
    let (u,v) := paths[j]!
    let f := K m j *p [bi (active s j)]
    if j==4 then f +p [bi (active s j && !coreBit s u && !coreBit s v)]
    else f -p [bi (coreBit s u && coreBit s v)]
def rhs (m : Poly) (r : Row) : Poly := match r with
  | .u _ => [1]
  | .w _ => [2]
  | .e _ _ => [1]
  | .p j => [2] *p K m j -p [if j==4 then 0 else 1]

abbrev Primal := List (Sig × Poly)
abbrev Dual := List (Row × Poly)
def primalValue (x : Primal) : Poly := psum (x.map Prod.snd)
def dualValue (m : Poly) (y : Dual) : Poly := psum (y.map (fun (r,p) => rhs m r *p p))
def lhs (m : Poly) (x : Primal) (r : Row) : Poly := psum (x.map (fun (s,p) => coeff m r s *p p))
def coverage (m : Poly) (y : Dual) (s : Sig) : Poly := psum (y.map (fun (r,p) => coeff m r s *p p))

def check (m D O : Poly) (x : Primal) (y : Dual) : Bool :=
  nn (D -p [1]) &&
  x.all (fun (s,p) => sigs.contains s && nn p) &&
  y.all (fun (r,p) => rows.contains r && nn p) &&
  rows.all (fun r => nn (D *p rhs m r -p lhs m x r)) &&
  sigs.all (fun s => nn (coverage m y s -p D)) &&
  zz (primalValue x -p O) && zz (dualValue m y -p O)

-- Fixed, small cases. D is the common positive denominator, O the objective numerator.
def x1 : Primal := [((3,39),[94]),((8,21),[87]),((8,47),[35]),((10,21),[54]),((12,47),[94]),((15,47),[12]),((26,31),[6]),((39,63),[122]),((48,58),[106]),((53,59),[60])]
def y1 : Dual := [(.u 0,[56]),(.u 1,[2]),(.u 3,[50]),(.p 0,[8]),(.p 1,[48]),(.p 2,[2]),(.p 4,[96]),(.p 5,[48])]
def x2 : Primal := [((1,39),[48]),((3,39),[30]),((8,21),[28]),((10,21),[44]),((15,47),[6]),((26,31),[4]),((40,53),[2]),((52,58),[54])]
def y2 : Dual := [(.u 0,[8]),(.u 1,[1]),(.u 3,[8]),(.p 0,[1]),(.p 1,[7]),(.p 2,[1]),(.p 4,[21]),(.e 5 5,[21]),(.p 5,[7])]
def x3 : Primal := [((1,39),[220]),((3,39),[140]),((8,21),[138]),((10,21),[213]),((15,47),[20]),((26,31),[7]),((40,53),[2]),((52,58),[283])]
def y3 : Dual := [(.u 0,[22]),(.u 1,[3]),(.u 3,[22]),(.p 0,[3]),(.p 1,[19]),(.p 2,[3]),(.p 4,[76]),(.e 5 5,[152]),(.p 5,[19])]

-- m=4+t, t≥0. Polynomial coefficient positivity certifies every m≥4.
def m : Poly := [4,1]
def m2 := m *p m
def m3 := m2 *p m
def m4 := m3 *p m
def r := m +p [1]
def P := [5] *p m3 +p [11] *p m2 +p [10] *p m +p [3]
def D := [2] *p r *p P
def O := ([2] *p m +p [1]) *p ([15] *p m3 +p [35] *p m2 +p [31] *p m +p [9])
def a := m2 +p [6] *p m +p [3]
def b := [2] *p m +p [1]
def xp : Primal := [
  ((1,39), [2] *p r *p ([3] *p m3 +p [6] *p m2 +p [6] *p m +p [2])),
  ((3,39), r *p r *p b *p b),
  ((8,21), [2] *p ([2] *p m4 +p [6] *p m3 +p [6] *p m2 -p [1])),
  ((10,21), r *p r *p b *p ([3] *p m +p [2])),
  ((15,47), r *p a),
  ((24,31), a),
  ((52,58), [10] *p m4 +p [23] *p m3 +p [18] *p m2 +p m -p [2])]
def yp : Dual := [
  (.u 1,m *p r *p r),(.u 3,r *p a),(.p 0,m *p r *p r),
  (.p 1,r *p ([5] *p m +p [3])),(.p 2,m *p r *p r),
  (.p 4,r *p r *p ([5] *p m +p [3])),
  (.p 5,[5] *p m3 +p [9] *p m2 +p [9] *p m +p [3])]

theorem small1 : check [1] [288] [670] x1 y1 = true := by decide
theorem small2 : check [2] [84] [216] x2 y2 = true := by decide
theorem small3 : check [3] [380] [1023] x3 y3 = true := by decide
theorem all_large : check m D O xp yp = true := by decide

-- Semantic bridge: the checker certifies all integer evaluations, not just coefficients.
theorem check_sound (m D O : Poly) (x : Primal) (y : Dual) (t : Int) (ht : 0 ≤ t)
    (h : check m D O x y = true) :
    1 ≤ peval D t ∧
    (∀ s p, (s,p) ∈ x → s ∈ sigs ∧ 0 ≤ peval p t) ∧
    (∀ r p, (r,p) ∈ y → r ∈ rows ∧ 0 ≤ peval p t) ∧
    (∀ r ∈ rows, peval (lhs m x r) t ≤ peval D t * peval (rhs m r) t) ∧
    (∀ s ∈ sigs, peval D t ≤ peval (coverage m y s) t) ∧
    peval (primalValue x) t = peval O t ∧ peval (dualValue m y) t = peval O t := by
  simp only [check, Bool.and_eq_true, List.all_eq_true, List.contains_iff_mem] at h
  obtain ⟨⟨⟨⟨⟨⟨hD,hx⟩,hy⟩,hp⟩,hd⟩,ho⟩,hv⟩ := h
  refine ⟨?_,?_,?_,?_,?_,?_,?_⟩
  · have hh := eval_nonneg _ t ht hD
    rw [eval_sub] at hh
    simp [peval] at hh
    omega
  · intro s p hs
    have hh := hx (s,p) hs
    simp only [Bool.and_eq_true] at hh
    exact ⟨hh.1,eval_nonneg p t ht hh.2⟩
  · intro r p hr
    have hh := hy (r,p) hr
    simp only [Bool.and_eq_true] at hh
    exact ⟨hh.1,eval_nonneg p t ht hh.2⟩
  · intro r hr
    have hh := eval_nonneg _ t ht (hp r hr)
    rw [eval_sub,eval_mul] at hh
    omega
  · intro s hs
    have hh := eval_nonneg _ t ht (hd s hs)
    rw [eval_sub] at hh
    omega
  · have hh := eval_zero _ t ho
    rw [eval_sub] at hh
    omega
  · have hh := eval_zero _ t hv
    rw [eval_sub] at hh
    omega

#print axioms signature_count
#print axioms small1
#print axioms small2
#print axioms small3
#print axioms all_large
#print axioms check_sound
end FortLP11
