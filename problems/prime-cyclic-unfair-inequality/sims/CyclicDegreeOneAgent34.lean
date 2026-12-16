import Std
set_option linter.unusedSectionVars false

/-! Independent algebraic reconstruction of the sharp cyclic degree-one inequality.
All statements use a generic linearly ordered field, including the real numbers.
No external solver or Mathlib is required. -/
namespace CyclicDegreeOneAgent34
open Lean.Grind

variable {K : Type} [Field K] [LE K] [LT K] [Std.IsLinearOrder K]
  [Std.LawfulOrderLT K] [OrderedRing K] [IsCharP K 0]

private theorem nnmul {a b : K} (ha : 0 ≤ a) (hb : 0 ≤ b) : 0 ≤ a*b :=
  OrderedRing.mul_nonneg ha hb
private theorem pmul {a b : K} (ha : 0 < a) (hb : 0 < b) : 0 < a*b :=
  OrderedRing.mul_pos ha hb
private theorem nnsq (a : K) : 0 ≤ a^2 := OrderedRing.sq_nonneg
private theorem psq {a : K} (ha : a ≠ 0) : 0 < a^2 := by
  have h := nnsq a
  apply Classical.byContradiction
  intro hn
  have he : a^2 = 0 := by grind
  have : a*a = 0 := by grind
  have hi := Field.mul_inv_cancel ha
  have : a = 0 := by grind
  exact ha this
private theorem qpos {d : K} (hd : 0 < d) (hd1 : d < 1) : 0 < 1-d^2 := by
  have h : 0 < (1-d)*(1+d) := pmul (by grind) (by grind)
  grind
private theorem wpos {d : K} (hd : 0 < d) : 0 < d^4 := by
  have h : 0 < d*d := pmul hd hd
  have hh := pmul h h
  grind

private def q (d : K) : K := 1-d^2
private def w (d : K) : K := d^4
private def den (d : K) : K := q d+16*w d
private def c0 (d : K) : K := (q d+w d)*den d
private def c1 (d : K) : K := 3*d*q d*(q d+7*w d)
private def b1 (d : K) : K := 3*d*q d*(q d+10*w d)
private def a1 (d : K) : K := 3*d*q d*(q d+13*w d)
private def e1 (d : K) : K := -3*d*w d*q d

private def AA (d m r : K) : K :=
  c0 d*m^3 + a1 d*r*m^2 + 3*w d*den d*r^2*m + e1 d*r^3
private def BB (d m r : K) : K := c0 d*m^2 + b1 d*r*m + w d*den d*r^2
private def CC (d m r : K) : K := c0 d*m+c1 d*r
private def SS (d : K) : K := w d^2 * den d^2 + 9*d^2*w d*q d^2*(q d+7*w d)
private def TT (d : K) : K := den d*w d*q d*(5*d^2-1)^2

-- Homogenized determinant identity: no division by a coordinate or by a filter parameter.
private theorem det_identity (d m r : K) :
    AA d m r * CC d m r - BB d m r^2 =
    r^2*(m^2*TT d+(m^2-r^2)*SS d) := by
  simp only [AA, BB, CC, SS, TT, c0, c1, b1, a1, e1, den, q, w]
  grind

private theorem den_pos {d : K} (hd : 0 < d) (hd1 : d < 1) : 0 < den d := by
  have hq := qpos hd hd1
  have hw := wpos hd
  simp only [den,q,w]
  grind
private theorem c0_pos {d : K} (hd : 0 < d) (hd1 : d < 1) : 0 < c0 d := by
  have hq := qpos hd hd1
  have hw := wpos hd
  have hsum : 0 < q d+w d := by simp only [q,w]; grind
  exact pmul hsum (den_pos hd hd1)
private theorem c1_pos {d : K} (hd : 0 < d) (hd1 : d < 1) : 0 < c1 d := by
  have hq : 0 < q d := qpos hd hd1
  have hw : 0 < w d := wpos hd
  have hsum : 0 < q d+7*w d := by grind
  have hd3 : 0 < 3*d := by grind
  exact pmul (pmul hd3 hq) hsum
private theorem SS_pos {d : K} (hd : 0 < d) (hd1 : d < 1) : 0 < SS d := by
  have hw : 0 < w d := wpos hd
  have hD := den_pos hd hd1
  have hq : 0 < q d := qpos hd hd1
  have hsum : 0 ≤ q d+7*w d := by grind
  have hwp := psq (a:=w d) (by grind)
  have hDp := psq (a:=den d) (by grind)
  have hfirst := pmul hwp hDp
  have hd2 := nnsq d
  have hq2 := nnsq (q d)
  have hn : (0:K) ≤ 9 := by grind
  have hother := nnmul (nnmul (nnmul (nnmul hn hd2) (by grind : 0 ≤ w d)) hq2) hsum
  unfold SS
  grind
private theorem TT_nn {d : K} (hd : 0 < d) (hd1 : d < 1) : 0 ≤ TT d := by
  have hD := den_pos hd hd1
  have hw : 0 < w d := wpos hd
  have hq : 0 < q d := qpos hd hd1
  exact nnmul (nnmul (nnmul (by grind : 0 ≤ den d) (by grind : 0 ≤ w d)) (by grind : 0 ≤ q d)) (nnsq _)
private theorem TT_pos {d : K} (hd : 0 < d) (hd1 : d < 1) (hx : 5*d^2-1 ≠ 0) : 0 < TT d :=
  pmul (pmul (pmul (den_pos hd hd1) (wpos hd : 0 < w d)) (qpos hd hd1 : 0 < q d)) (psq hx)

-- The denominator of the completed square is strictly positive even on the
-- one-zero boundary. This replaces any reliance on a continuity argument.
private theorem c0_gt_c1 {d : K} (hd : 0 < d) (hd1 : d < 1) : c1 d < c0 d := by
  have h0 := c0_pos hd hd1
  have h1 := c1_pos hd hd1
  have hs := SS_pos hd hd1
  have ht := TT_nn hd hd1
  apply Classical.byContradiction
  intro hh
  have h01 : c0 d ≤ c1 d := by grind
  let m := c1 d
  let r := -c0 d
  have hm : 0 < m := h1
  have hr : r < 0 := by dsimp [r]; grind
  have hmr : 0 ≤ m+r := by dsimp [m,r]; grind
  have hmr' : 0 < m-r := by grind
  have hdiff : 0 ≤ m^2-r^2 := by
    have h := nnmul hmr (by grind : 0 ≤ m-r)
    grind
  have hcc : CC d m r = 0 := by simp only [CC,m,r]; grind
  have heq := det_identity d m r
  rw [hcc] at heq
  have hr2 := psq (a:=r) (by grind)
  have hm2 := psq (a:=m) (by grind)
  have hB := nnsq (BB d m r)
  have ha := nnmul (by grind : 0 ≤ m^2) ht
  have hb := nnmul hdiff (by grind : 0 ≤ SS d)
  have hsum : 0 ≤ m^2*TT d+(m^2-r^2)*SS d := by grind
  have hprod := nnmul (by grind : 0 ≤ r^2) hsum
  have hzero : r^2*(m^2*TT d+(m^2-r^2)*SS d) = 0 := by grind
  have hzsum : m^2*TT d+(m^2-r^2)*SS d = 0 := by
    apply Classical.byContradiction
    intro hne
    have hp : 0 < m^2*TT d+(m^2-r^2)*SS d := by grind
    have h := pmul hr2 hp
    grind
  have hdiff0 : m^2-r^2 = 0 := by
    apply Classical.byContradiction
    intro hn
    have h := pmul (by grind : 0 < m^2-r^2) hs
    grind
  have hT0 : TT d = 0 := by
    apply Classical.byContradiction
    intro hn
    have h := pmul hm2 (by grind : 0 < TT d)
    grind
  have hx : 5*d^2-1 = 0 := by
    apply Classical.byContradiction
    intro hn
    have h := TT_pos hd hd1 hn
    grind
  have hequal : m+r = 0 := by
    apply Classical.byContradiction
    intro hn
    have h := pmul (by grind : 0 < m+r) hmr'
    grind
  have hc : c0 d = c1 d := by dsimp [m,r] at hequal; grind
  -- At the only possible determinant-zero parameter d^2=1/5,
  -- equality of these coefficients would force d=7/15, impossible.
  simp only [c0,c1,den,q,w] at hc
  grind

private theorem det_nn {d m r : K} (hd : 0 < d) (hd1 : d < 1)
    (hrl : -m ≤ r) (hru : r ≤ m) : 0 ≤ AA d m r*CC d m r-BB d m r^2 := by
  rw [det_identity]
  have hdiff : 0 ≤ m^2-r^2 := by
    have h := nnmul (by grind : 0 ≤ m+r) (by grind : 0 ≤ m-r)
    grind
  have h1 := nnmul (nnsq m) (TT_nn hd hd1)
  have hs := SS_pos hd hd1
  have h2 := nnmul hdiff (by grind : 0 ≤ SS d)
  exact nnmul (nnsq r) (by grind)

private theorem quad_nn {d m r t : K} (hd : 0 < d) (hd1 : d < 1)
    (hm : 0 ≤ m) (hrl : -m ≤ r) (hru : r ≤ m) :
    0 ≤ AA d m r-4*t*BB d m r+4*t^2*CC d m r := by
  by_cases hm0 : m = 0
  · have hr0 : r=0 := by grind
    simp only [AA,BB,CC,hm0,hr0]
    grind
  · have hmpos : 0 < m := by grind
    have hc := c0_gt_c1 hd hd1
    have hp := c1_pos hd hd1
    have h1 := pmul (by grind : 0 < c0 d-c1 d) hmpos
    have h2 := nnmul (by grind : 0 ≤ c1 d) (by grind : 0 ≤ m+r)
    have hcc : 0 < CC d m r := by unfold CC; grind
    have hdet := det_nn hd hd1 hrl hru
    have hsq := nnsq (2*t*CC d m r-BB d m r)
    have heq : CC d m r*(AA d m r-4*t*BB d m r+4*t^2*CC d m r) =
      (2*t*CC d m r-BB d m r)^2+(AA d m r*CC d m r-BB d m r^2) := by grind
    have hp' : 0 ≤ CC d m r*(AA d m r-4*t*BB d m r+4*t^2*CC d m r) := by grind
    rcases (OrderedRing.mul_nonneg_iff.mp hp') with h|h
    · exact h.2
    · grind

private def h (t u : K) : K := u*(u-t)^2
private def kk (d : K) : K := d^2*q d
private def z2 (d u v : K) : K := (1+d)*u+(1-d)*v
private def e3 (d : K) : K := 4*d*(q d*(q d+13*w d)-den d)
private def e2 (d : K) : K := 4*(2*d*den d-b1 d)
private def e0 (d : K) : K := 4*(c1 d-d*den d)

private theorem energy_certificate_identity (d t u v : K) :
    den d*(z2 d u v*(z2 d u v-2*t)^2-4*kk d*(h t u+h t v))
      +e3 d*(u^3-v^3)+e2 d*t*(u^2-v^2)+e0 d*t^2*(u-v) =
    AA d (u+v) (u-v)-4*t*BB d (u+v) (u-v)+4*t^2*CC d (u+v) (u-v) := by
  simp only [den,kk,h,z2,e3,e2,e0,AA,BB,CC,c0,c1,b1,a1,e1,q,w]
  grind

-- Local inequality including zeros, any real reference level t.
theorem local_certificate (d t u v : K) (hd : 0 < d) (hd1 : d < 1)
    (hu : 0 ≤ u) (hv : 0 ≤ v) :
    0 ≤ den d*(z2 d u v*(z2 d u v-2*t)^2-4*kk d*(h t u+h t v))
      +e3 d*(u^3-v^3)+e2 d*t*(u^2-v^2)+e0 d*t^2*(u-v) := by
  rw [energy_certificate_identity]
  exact quad_nn hd hd1 (by grind) (by grind) (by grind)


-- Finite lists implement the literal finite sequence problem. The zero-length
-- vector is allowed as a harmless strengthening (the source requires N>3).
def mass (xs : List K) : K := xs.sum
def second (xs : List K) : K := (xs.map fun x => x^2).sum
def third (xs : List K) : K := (xs.map fun x => x^3).sum
def varianceEnergy (xs : List K) : K := mass xs * third xs - (second xs)^2
def energy (t : K) (xs : List K) : K := (xs.map (h t)).sum

def nonnegList (xs : List K) : Prop := ∀ x ∈ xs, 0 ≤ x

private theorem energy_expand (t : K) (xs : List K) :
    energy t xs = third xs-2*t*second xs+t^2*mass xs := by
  induction xs with
  | nil => simp only [energy,third,second,mass,List.map_nil,List.sum_nil]; grind
  | cons x xs ih =>
    change h t x + energy t xs = x^3+third xs-2*t*(x^2+second xs)+t^2*(x+mass xs)
    rw [ih]
    have hh : h t x=x^3-2*t*x^2+t^2*x := by unfold h; grind
    rw [hh]
    grind

private theorem complete_square (t : K) (xs : List K) :
    mass xs*energy t xs = varianceEnergy xs+(second xs-mass xs*t)^2 := by
  rw [energy_expand]
  unfold varianceEnergy
  grind

private theorem nonneg_cons {x : K} {xs : List K} (hh : nonnegList (x::xs)) :
    0 ≤ x ∧ nonnegList xs := by
  constructor
  · exact hh x (by simp)
  · intro y hy
    exact hh y (by simp [hy])

private theorem mass_nn {xs : List K} (hh : nonnegList xs) : 0 ≤ mass xs := by
  induction xs with
  | nil => simp only [mass,List.sum_nil]; grind
  | cons x xs ih =>
    have hx := nonneg_cons hh
    have ht := ih hx.2
    simp only [mass,List.sum_cons] at ht ⊢
    grind

private theorem energy_nn (t : K) {xs : List K} (hh : nonnegList xs) : 0 ≤ energy t xs := by
  induction xs with
  | nil => simp only [energy,List.map_nil,List.sum_nil]; grind
  | cons x xs ih =>
    have hx := nonneg_cons hh
    have ht := ih hx.2
    have hhead : 0 ≤ h t x := nnmul hx.1 (nnsq _)
    simp only [energy,List.map_cons,List.sum_cons] at ht ⊢
    grind

private theorem mass_zero_all_zero {xs : List K} (hh : nonnegList xs) (hz : mass xs=0) :
    ∀ x ∈ xs, x=0 := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have hnn := nonneg_cons hh
    have htail := mass_nn hnn.2
    simp only [mass,List.sum_cons] at hz htail
    have ha : a=0 := by grind
    have hmass : mass xs=0 := by unfold mass; grind
    intro x hx
    rcases List.mem_cons.mp hx with h|h
    · grind
    · exact ih hnn.2 hmass x h

private theorem F_zero {xs : List K} (hh : ∀ x ∈ xs, x=0) : varianceEnergy xs=0 := by
  have hz : mass xs=0 ∧ second xs=0 ∧ third xs=0 := by
    induction xs with
    | nil => simp only [mass,second,third,List.map_nil,List.sum_nil]; grind
    | cons a xs ih =>
      have ha := hh a (by simp)
      have ht := ih (fun x hx => hh x (by simp [hx]))
      simp only [mass,second,third,List.map_cons,List.sum_cons] at ht ⊢
      grind
  unfold varianceEnergy
  grind

private theorem F_nn {xs : List K} (hh : nonnegList xs) : 0 ≤ varianceEnergy xs := by
  have hn := mass_nn hh
  by_cases hz : mass xs=0
  · rw [F_zero (mass_zero_all_zero hh hz)]
    grind
  · let t := second xs/(mass xs)
    have hi := Field.mul_inv_cancel hz
    have ht : mass xs*t=second xs := by dsimp [t]; grind
    have he := complete_square t xs
    have hp := nnmul hn (energy_nn t hh)
    grind

private def firsts (ps : List (K×K)) : List K := ps.map Prod.fst
private def lasts (ps : List (K×K)) : List K := ps.map Prod.snd
private def filtered2 (d : K) (ps : List (K×K)) : List K :=
  ps.map (fun p => z2 d p.1 p.2)
private def pairNonneg (ps : List (K×K)) : Prop :=
  ∀ p ∈ ps, 0 ≤ p.1 ∧ 0 ≤ p.2

private theorem pair_firsts_nn {ps : List (K×K)} (hh : pairNonneg ps) : nonnegList (firsts ps) := by
  intro x hx
  rcases List.mem_map.mp hx with ⟨p,hp,he⟩
  have := (hh p hp).1
  grind
private theorem pair_lasts_nn {ps : List (K×K)} (hh : pairNonneg ps) : nonnegList (lasts ps) := by
  intro x hx
  rcases List.mem_map.mp hx with ⟨p,hp,he⟩
  have := (hh p hp).2
  grind
private theorem filtered2_nn {d : K} {ps : List (K×K)}
    (hh : pairNonneg ps) (hd : -1 ≤ d) (hd1 : d ≤ 1) : nonnegList (filtered2 d ps) := by
  intro x hx
  rcases List.mem_map.mp hx with ⟨p,hp,he⟩
  have hp := hh p hp
  have h1 := nnmul (by grind : 0 ≤ 1+d) hp.1
  have h2 := nnmul (by grind : 0 ≤ 1-d) hp.2
  unfold z2 at he
  grind

private theorem filtered2_mass (d : K) (ps : List (K×K)) :
    mass (filtered2 d ps)=(1+d)*mass (firsts ps)+(1-d)*mass (lasts ps) := by
  induction ps with
  | nil => simp only [mass,filtered2,firsts,lasts,List.map_nil,List.sum_nil]; grind
  | cons p ps ih =>
    change z2 d p.1 p.2 + mass (filtered2 d ps) = (1+d)*(p.1+mass (firsts ps))+(1-d)*(p.2+mass (lasts ps))
    rw [ih]
    have hz : z2 d p.1 p.2 = (1+d)*p.1+(1-d)*p.2 := rfl
    rw [hz]
    grind

-- Summing the local certificate over an arbitrary finite list of adjacent
-- pairs. The algebra of all boundary terms remains explicit.
private theorem sum_certificate (d t : K) (ps : List (K×K))
    (hd : 0 < d) (hd1 : d < 1) (hh : pairNonneg ps) :
    0 ≤ den d*(energy (2*t) (filtered2 d ps)-4*kk d*(energy t (firsts ps)+energy t (lasts ps)))
      +e3 d*(third (firsts ps)-third (lasts ps))
      +e2 d*t*(second (firsts ps)-second (lasts ps))
      +e0 d*t^2*(mass (firsts ps)-mass (lasts ps)) := by
  induction ps with
  | nil => simp only [energy,third,second,mass,filtered2,firsts,lasts,List.map_nil,List.sum_nil]; grind
  | cons p ps ih =>
    have hp := hh p (by simp)
    have ht := ih (fun p hp => hh p (by simp [hp]))
    have hl := local_certificate d t p.1 p.2 hd hd1 hp.1 hp.2
    change 0 ≤ den d*(h (2*t) (z2 d p.1 p.2)+energy (2*t) (filtered2 d ps)-4*kk d*(h t p.1+energy t (firsts ps)+ (h t p.2+energy t (lasts ps))))
      +e3 d*(p.1^3+third (firsts ps)-(p.2^3+third (lasts ps)))
      +e2 d*t*(p.1^2+second (firsts ps)-(p.2^2+second (lasts ps)))
      +e0 d*t^2*(p.1+mass (firsts ps)-(p.2+mass (lasts ps)))
    have hhead : h (2*t) (z2 d p.1 p.2) = z2 d p.1 p.2*(z2 d p.1 p.2-2*t)^2 := rfl
    rw [hhead]
    grind

-- Identical first, second, third marginal moments suffice; a cyclic sequence
-- satisfies these exact equalities, with no numerical or distributional premise.
private def matchingMoments (ps : List (K×K)) : Prop :=
  mass (firsts ps)=mass (lasts ps) ∧
  second (firsts ps)=second (lasts ps) ∧
  third (firsts ps)=third (lasts ps)

private theorem equal_energy {ps : List (K×K)} (hm : matchingMoments ps) (t : K) :
    energy t (firsts ps)=energy t (lasts ps) := by
  rw [energy_expand,energy_expand]
  rcases hm with ⟨h1,h2,h3⟩
  grind

private theorem cancel_den {d a : K} (hd : 0 < d) (hd1 : d < 1) (ha : 0 ≤ den d*a) : 0 ≤ a := by
  have hp := den_pos hd hd1
  rcases OrderedRing.mul_nonneg_iff.mp ha with h|h
  · exact h.2
  · grind

private theorem summed_energy_bound (d t : K) (ps : List (K×K))
    (hd : 0 < d) (hd1 : d < 1) (hn : pairNonneg ps) (hm : matchingMoments ps) :
    energy (2*t) (filtered2 d ps) ≥ 8*kk d*energy t (firsts ps) := by
  have he := equal_energy hm t
  have hc := sum_certificate d t ps hd hd1 hn
  rcases hm with ⟨h1,h2,h3⟩
  have hprod : 0 ≤ den d*(energy (2*t) (filtered2 d ps)-8*kk d*energy t (firsts ps)) := by grind
  have hh := cancel_den hd hd1 hprod
  grind

private theorem kk_nn {d : K} (hd : 0 < d) (hd1 : d < 1) : 0 ≤ kk d := by
  have hq' : 0 < q d := qpos hd hd1
  have hq : 0 ≤ q d := by grind
  exact nnmul (nnsq d) hq

-- A common lemma converting every-reference-level energy comparison into the
-- literal F comparison. This will also prove the new small-asymmetry result.
private theorem energy_to_F (d k : K) (ps : List (K×K))
    (hd : -1 ≤ d) (hd1 : d ≤ 1) (hk : 0 ≤ k)
    (hn : pairNonneg ps) (hm : matchingMoments ps)
    (he : ∀ t : K, energy (2*t) (filtered2 d ps) ≥ 8*k*energy t (firsts ps)) :
    varianceEnergy (filtered2 d ps) ≥ 16*k*varianceEnergy (firsts ps) := by
  have hnn := pair_firsts_nn hn
  have hznn := filtered2_nn hn hd hd1
  have hmass := mass_nn hnn
  have hmz := filtered2_mass d ps
  have hm' := hm.1
  have hmz' : mass (filtered2 d ps)=2*mass (firsts ps) := by grind
  by_cases hz : mass (firsts ps)=0
  · have hf := F_zero (mass_zero_all_zero hnn hz)
    have hFz := F_nn hznn
    grind
  · let t := second (filtered2 d ps)/(4*mass (firsts ps))
    have h4 : 4*mass (firsts ps) ≠ 0 := by grind
    have hi := Field.mul_inv_cancel h4
    have ht : mass (filtered2 d ps)*(2*t)=second (filtered2 d ps) := by dsimp [t]; grind
    have hsx := complete_square t (firsts ps)
    have hsz := complete_square (2*t) (filtered2 d ps)
    have hbound := he t
    have hprod := OrderedRing.mul_le_mul_of_nonneg_left hbound (by grind : 0 ≤ mass (filtered2 d ps))
    have hsq := nnsq (second (firsts ps)-mass (firsts ps)*t)
    have hksq := nnmul (by grind : 0 ≤ 16*k) hsq
    have hzres : second (filtered2 d ps)-mass (filtered2 d ps)*(2*t)=0 := by grind
    rw [hzres] at hsz
    have hsz' : mass (filtered2 d ps)*energy (2*t) (filtered2 d ps)=varianceEnergy (filtered2 d ps) := by grind
    have hp1 : mass (filtered2 d ps)*(8*k*energy t (firsts ps)) = 16*k*(mass (firsts ps)*energy t (firsts ps)) := by rw [hmz']; grind
    rw [hp1,hsz',hsx] at hprod
    grind

private theorem positive_filter_bound (d : K) (ps : List (K×K))
    (hd : 0 < d) (hd1 : d < 1) (hn : pairNonneg ps) (hm : matchingMoments ps) :
    varianceEnergy (filtered2 d ps) ≥ 16*kk d*varianceEnergy (firsts ps) :=
  energy_to_F d (kk d) ps (by grind) (by grind) (kk_nn hd hd1) hn hm
    (fun t => summed_energy_bound d t ps hd hd1 hn hm)


-- The stronger fixed-filter coefficient d^2 has a particularly simple
-- local certificate, with no rational-function multipliers.
private theorem small_local_identity (d t u v : K) :
    z2 d u v*(z2 d u v-2*t)^2-4*d^2*(h t u+h t v)
      -4*d^3*(u^3-v^3)+4*(3*d^3-d)*t*(u^2-v^2)
      +4*(2*d-3*d^3)*t^2*(u-v) =
    (1-d^2)*((u+v)+3*d*(u-v))*(u+v-2*t)^2 := by
  simp only [z2,h]
  grind

private theorem small_local (d t u v : K) (hdl : -1 ≤ 3*d) (hdu : 3*d ≤ 1)
    (hu : 0 ≤ u) (hv : 0 ≤ v) :
    0 ≤ z2 d u v*(z2 d u v-2*t)^2-4*d^2*(h t u+h t v)
      -4*d^3*(u^3-v^3)+4*(3*d^3-d)*t*(u^2-v^2)
      +4*(2*d-3*d^3)*t^2*(u-v) := by
  rw [small_local_identity]
  have hq := nnmul (by grind : 0 ≤ 1+d) (by grind : 0 ≤ 1-d)
  have hq' : 0 ≤ 1-d^2 := by grind
  have h1 := nnmul (by grind : 0 ≤ 1+3*d) hu
  have h2 := nnmul (by grind : 0 ≤ 1-3*d) hv
  exact nnmul (nnmul hq' (by grind)) (nnsq _)

private theorem small_sum_certificate (d t : K) (ps : List (K×K))
    (hdl : -1 ≤ 3*d) (hdu : 3*d ≤ 1) (hh : pairNonneg ps) :
    0 ≤ energy (2*t) (filtered2 d ps)-4*d^2*(energy t (firsts ps)+energy t (lasts ps))
      -4*d^3*(third (firsts ps)-third (lasts ps))
      +4*(3*d^3-d)*t*(second (firsts ps)-second (lasts ps))
      +4*(2*d-3*d^3)*t^2*(mass (firsts ps)-mass (lasts ps)) := by
  induction ps with
  | nil => simp only [energy,third,second,mass,filtered2,firsts,lasts,List.map_nil,List.sum_nil]; grind
  | cons p ps ih =>
    have hp := hh p (by simp)
    have ht := ih (fun p hp => hh p (by simp [hp]))
    have hl := small_local d t p.1 p.2 hdl hdu hp.1 hp.2
    change 0 ≤ h (2*t) (z2 d p.1 p.2)+energy (2*t) (filtered2 d ps)-4*d^2*(h t p.1+energy t (firsts ps)+(h t p.2+energy t (lasts ps)))
      -4*d^3*(p.1^3+third (firsts ps)-(p.2^3+third (lasts ps)))
      +4*(3*d^3-d)*t*(p.1^2+second (firsts ps)-(p.2^2+second (lasts ps)))
      +4*(2*d-3*d^3)*t^2*(p.1+mass (firsts ps)-(p.2+mass (lasts ps)))
    have hhead : h (2*t) (z2 d p.1 p.2)=z2 d p.1 p.2*(z2 d p.1 p.2-2*t)^2 := rfl
    rw [hhead]
    grind

private theorem small_filter_bound (d : K) (ps : List (K×K))
    (hdl : -1 ≤ 3*d) (hdu : 3*d ≤ 1) (hn : pairNonneg ps) (hm : matchingMoments ps) :
    varianceEnergy (filtered2 d ps) ≥ 16*d^2*varianceEnergy (firsts ps) := by
  apply energy_to_F d (d^2) ps (by grind) (by grind) (nnsq d) hn hm
  intro t
  have he := equal_energy hm t
  have hc := small_sum_certificate d t ps hdl hdu hn
  rcases hm with ⟨h1,h2,h3⟩
  grind

private def lastOr (p : K) : List K → K
  | [] => p
  | x::xs => lastOr x xs

private def stepPairs (p : K) : List K → List (K×K)
  | [] => []
  | x::xs => (x,p)::stepPairs x xs

def cyclicPairs (xs : List K) : List (K×K) := stepPairs (lastOr 0 xs) xs

private theorem firsts_step (p : K) (xs : List K) : firsts (stepPairs p xs)=xs := by
  induction xs generalizing p with
  | nil => rfl
  | cons x xs ih =>
    change x::firsts (stepPairs x xs)=x::xs
    rw [ih]

private theorem lastOr_stable (p : K) (xs : List K) :
    lastOr (lastOr p xs) xs=lastOr p xs := by
  cases xs <;> rfl

private theorem moment_step (f : K → K) (p : K) (xs : List K) :
    ((lasts (stepPairs p xs)).map f).sum+f (lastOr p xs)=f p+(xs.map f).sum := by
  induction xs generalizing p with
  | nil => simp only [stepPairs,lasts,lastOr,List.map_nil,List.sum_nil]; grind
  | cons x xs ih =>
    change f p+((lasts (stepPairs x xs)).map f).sum+f (lastOr x xs)=f p+(f x+(xs.map f).sum)
    have ht := ih x
    grind

private theorem moment_cycle (f : K → K) (xs : List K) :
    ((lasts (cyclicPairs xs)).map f).sum=(xs.map f).sum := by
  have ht := moment_step f (lastOr 0 xs) xs
  have hh := lastOr_stable (0:K) xs
  rw [hh] at ht
  unfold cyclicPairs
  grind

private theorem lastOr_nn {p : K} {xs : List K} (hp : 0 ≤ p) (hh : nonnegList xs) :
    0 ≤ lastOr p xs := by
  induction xs generalizing p with
  | nil => exact hp
  | cons x xs ih =>
    have h := nonneg_cons hh
    exact ih h.1 h.2

private theorem stepPairs_nn {p : K} {xs : List K} (hp : 0 ≤ p) (hh : nonnegList xs) :
    pairNonneg (stepPairs p xs) := by
  induction xs generalizing p with
  | nil => intro p hp; simp [stepPairs] at hp
  | cons x xs ih =>
    have h := nonneg_cons hh
    have ht := ih h.1 h.2
    intro a ha
    change a ∈ (x,p)::stepPairs x xs at ha
    rcases List.mem_cons.mp ha with hEq|hmem
    · rw [hEq]; exact ⟨h.1,hp⟩
    · exact ht a hmem

private theorem cycle_nn {xs : List K} (hh : nonnegList xs) : pairNonneg (cyclicPairs xs) :=
  stepPairs_nn (lastOr_nn (by grind : (0:K) ≤ 0) hh) hh

private theorem cycle_firsts (xs : List K) : firsts (cyclicPairs xs)=xs := firsts_step _ _
private theorem cycle_matches (xs : List K) : matchingMoments (cyclicPairs xs) := by
  unfold matchingMoments
  rw [cycle_firsts]
  have hm := moment_cycle (fun x : K => x) xs
  change ((lasts (cyclicPairs xs)).map id).sum=(xs.map id).sum at hm
  rw [List.map_id,List.map_id] at hm
  exact ⟨hm.symm,(moment_cycle (fun x : K => x^2) xs).symm,(moment_cycle (fun x : K => x^3) xs).symm⟩

-- Swapping the ordered pair is equivalent to changing d to -d.
private def swapped (ps : List (K×K)) := ps.map (fun p => (p.2,p.1))
private theorem swap_firsts (ps : List (K×K)) : firsts (swapped ps)=lasts ps := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    change p.2::firsts (swapped ps)=p.2::lasts ps
    rw [ih]
private theorem swap_lasts (ps : List (K×K)) : lasts (swapped ps)=firsts ps := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    change p.1::lasts (swapped ps)=p.1::firsts ps
    rw [ih]
private theorem swap_filter (d : K) (ps : List (K×K)) : filtered2 (-d) (swapped ps)=filtered2 d ps := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    change z2 (-d) p.2 p.1::filtered2 (-d) (swapped ps)=z2 d p.1 p.2::filtered2 d ps
    rw [ih]
    have hh : z2 (-d) p.2 p.1=z2 d p.1 p.2 := by unfold z2; grind
    rw [hh]
private theorem swap_nn {ps : List (K×K)} (hh : pairNonneg ps) : pairNonneg (swapped ps) := by
  intro p hp
  rcases List.mem_map.mp hp with ⟨p',hp',he⟩
  have hh' := hh p' hp'
  rw [←he]
  exact ⟨hh'.2,hh'.1⟩
private theorem swap_matches {ps : List (K×K)} (hm : matchingMoments ps) : matchingMoments (swapped ps) := by
  unfold matchingMoments
  rw [swap_firsts,swap_lasts]
  exact ⟨hm.1.symm,hm.2.1.symm,hm.2.2.symm⟩
private theorem kk_even (d : K) : kk (-d)=kk d := by simp only [kk,q]; grind
private theorem matching_F {ps : List (K×K)} (hm : matchingMoments ps) :
    varianceEnergy (lasts ps)=varianceEnergy (firsts ps) := by
  unfold varianceEnergy
  rw [hm.1,hm.2.1,hm.2.2]

private theorem all_filter_bound (d : K) (ps : List (K×K))
    (hd : -1 ≤ d) (hd1 : d ≤ 1) (hn : pairNonneg ps) (hm : matchingMoments ps) :
    varianceEnergy (filtered2 d ps) ≥ 16*kk d*varianceEnergy (firsts ps) := by
  by_cases h0 : d=0 ∨ d=1 ∨ d= -1
  · have hk : kk d=0 := by unfold kk q; grind
    have h := F_nn (filtered2_nn hn hd hd1)
    rw [hk]
    grind
  · by_cases hp : 0 < d
    · exact positive_filter_bound d ps hp (by grind) hn hm
    · have h := positive_filter_bound (-d) (swapped ps) (by grind) (by grind) (swap_nn hn) (swap_matches hm)
      rw [swap_filter,swap_firsts,matching_F hm,kk_even] at h
      exact h

-- Literal doubled normalized two-tap circular convolution: the first pair is
-- (y_0,y_(N-1)); each subsequent pair is (y_i,y_(i-1)).
def doubledNormalizedConvolution (d : K) (xs : List K) : List K := filtered2 d (cyclicPairs xs)

theorem normalized_bound (d : K) (xs : List K) (hd : -1 ≤ d) (hd1 : d ≤ 1) (hh : nonnegList xs) :
    varianceEnergy (doubledNormalizedConvolution d xs) ≥ 16*(d^2*(1-d^2))*varianceEnergy xs := by
  have h := all_filter_bound d (cyclicPairs xs) hd hd1 (cycle_nn hh) (cycle_matches xs)
  rw [cycle_firsts] at h
  exact h

theorem normalized_small_bound (d : K) (xs : List K) (hdl : -1 ≤ 3*d) (hdu : 3*d ≤ 1) (hh : nonnegList xs) :
    varianceEnergy (doubledNormalizedConvolution d xs) ≥ 16*d^2*varianceEnergy xs := by
  have h := small_filter_bound d (cyclicPairs xs) hdl hdu (cycle_nn hh) (cycle_matches xs)
  rw [cycle_firsts] at h
  exact h

-- Pairwise variance is literally the source's sum over i<j, counting
-- multiplicities (including repeated equal values).
def pairVariance : List K → K
  | [] => 0
  | x::xs => (xs.map (fun y => x*y*(x-y)^2)).sum + pairVariance xs

private theorem pair_head (x : K) (xs : List K) :
    (xs.map (fun y => x*y*(x-y)^2)).sum = x^3*mass xs-2*x^2*second xs+x*third xs := by
  induction xs with
  | nil => simp only [mass,second,third,List.map_nil,List.sum_nil]; grind
  | cons y ys ih =>
    change x*y*(x-y)^2+(ys.map (fun y => x*y*(x-y)^2)).sum = x^3*(y+mass ys)-2*x^2*(y^2+second ys)+x*(y^3+third ys)
    rw [ih]
    grind

theorem pairVariance_eq (xs : List K) : pairVariance xs=varianceEnergy xs := by
  induction xs with
  | nil => simp only [pairVariance,varianceEnergy,mass,second,third,List.map_nil,List.sum_nil]; grind
  | cons x xs ih =>
    change (xs.map (fun y => x*y*(x-y)^2)).sum+pairVariance xs = (x+mass xs)*(x^3+third xs)-(x^2+second xs)^2
    rw [pair_head,ih]
    unfold varianceEnergy
    grind

private theorem mass_scale (s : K) (xs : List K) : mass (xs.map fun x => s*x)=s*mass xs := by
  induction xs with
  | nil => simp only [mass,List.map_nil,List.sum_nil]; grind
  | cons x xs ih =>
    change s*x+mass (xs.map fun x => s*x)=s*(x+mass xs)
    rw [ih]
    grind
private theorem second_scale (s : K) (xs : List K) : second (xs.map fun x => s*x)=s^2*second xs := by
  induction xs with
  | nil => simp only [second,List.map_nil,List.sum_nil]; grind
  | cons x xs ih =>
    change (s*x)^2+second (xs.map fun x => s*x)=s^2*(x^2+second xs)
    rw [ih]
    grind
private theorem third_scale (s : K) (xs : List K) : third (xs.map fun x => s*x)=s^3*third xs := by
  induction xs with
  | nil => simp only [third,List.map_nil,List.sum_nil]; grind
  | cons x xs ih =>
    change (s*x)^3+third (xs.map fun x => s*x)=s^3*(x^3+third xs)
    rw [ih]
    grind
private theorem F_scale (s : K) (xs : List K) : varianceEnergy (xs.map fun x => s*x)=s^4*varianceEnergy xs := by
  unfold varianceEnergy
  rw [mass_scale,second_scale,third_scale]
  grind

-- Actual unnormalized source convolution and filter F([a,b]).
def cyclicConvolution (a b : K) (xs : List K) : List K :=
  (cyclicPairs xs).map (fun p => a*p.1+b*p.2)
private theorem scaled_filter (a b d : K) (xs : List K)
    (hd : (a+b)*d=a-b) : (cyclicConvolution a b xs).map (fun z => 2*z) =
      (doubledNormalizedConvolution d xs).map (fun z => (a+b)*z) := by
  unfold cyclicConvolution doubledNormalizedConvolution filtered2
  rw [List.map_map,List.map_map]
  apply congrArg (fun f => (cyclicPairs xs).map f)
  funext p
  simp only [Function.comp_apply,z2]
  have h1 : (a+b)*(1+d)=2*a := by grind
  have h2 : (a+b)*(1-d)=2*b := by grind
  have he : (a+b)*((1+d)*p.1+(1-d)*p.2)=((a+b)*(1+d))*p.1+((a+b)*(1-d))*p.2 := by grind
  rw [he,h1,h2]
  grind
private theorem filter_F (a b : K) : varianceEnergy [a,b]=a*b*(a-b)^2 := by
  rw [←pairVariance_eq]
  simp only [pairVariance,List.map_cons,List.map_nil,List.sum_cons,List.sum_nil]
  grind
private theorem raw_filter_nn {a b : K} {xs : List K} (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hh : nonnegList xs) : nonnegList (cyclicConvolution a b xs) := by
  intro z hz
  rcases List.mem_map.mp hz with ⟨p,hp,he⟩
  have h := cycle_nn hh p hp
  have h1 := nnmul ha h.1
  have h2 := nnmul hb h.2
  grind

-- Source-faithful universal inequality. No length bound is needed; the
-- source asks N>3, hence is a direct special case. This is the exact constant 4.
theorem cyclic_degree_one (a b : K) (xs : List K)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hh : nonnegList xs) :
    pairVariance (cyclicConvolution a b xs) ≥ 4*pairVariance [a,b]*pairVariance xs := by
  rw [pairVariance_eq,pairVariance_eq,pairVariance_eq,filter_F]
  by_cases hs0 : a+b=0
  · have ha0 : a=0 := by grind
    have hb0 : b=0 := by grind
    have h := F_nn (raw_filter_nn ha hb hh)
    rw [ha0,hb0] at h ⊢
    grind
  · let s := a+b
    let d := (a-b)/s
    have hs : 0 < s := by dsimp [s]; grind
    have hsinv := Field.mul_inv_cancel hs0
    have hsd : s*d=a-b := by dsimp [s,d]; grind
    have h1 : s*(1+d)=2*a := by grind
    have h2 : s*(1-d)=2*b := by grind
    have hp : 0 ≤ s*(1+d) := by grind
    have hq : 0 ≤ s*(1-d) := by grind
    have hdlo : -1 ≤ d := by
      rcases OrderedRing.mul_nonneg_iff.mp hp with h|h <;> grind
    have hdhi : d ≤ 1 := by
      rcases OrderedRing.mul_nonneg_iff.mp hq with h|h <;> grind
    have hbound := normalized_bound d xs hdlo hdhi hh
    have he := scaled_filter a b d xs hsd
    have hF := congrArg varianceEnergy he
    rw [F_scale,F_scale] at hF
    have hnon := nnsq (s^2)
    have hs4 : 0 ≤ s^4 := by grind
    have hmul := OrderedRing.mul_le_mul_of_nonneg_left hbound hs4
    have hF' : 16*varianceEnergy (cyclicConvolution a b xs)=s^4*varianceEnergy (doubledNormalizedConvolution d xs) := by grind
    rw [←hF'] at hmul
    have hs_d2 : s^2*d^2=(a-b)^2 := by
      have h := congrArg (fun x : K => x^2) hsd
      grind
    have hs_q : s^2*(1-d^2)=4*a*b := by
      have h := congrArg (fun x : K => x^2) (show s=a+b from rfl)
      grind
    have hfactor : s^4*(16*(d^2*(1-d^2))*varianceEnergy xs)=16*(4*a*b*(a-b)^2*varianceEnergy xs) := by
      have h : s^4*(16*(d^2*(1-d^2))*varianceEnergy xs)=16*((s^2*d^2)*(s^2*(1-d^2)))*varianceEnergy xs := by grind
      rw [h,hs_d2,hs_q]
      grind
    rw [hfactor] at hmul
    grind

-- The exact stronger coefficient for |a-b|/(a+b)<=1/3, expressed without
-- division or absolute-value conventions in the original (unnormalized) filter.
theorem cyclic_small_asymmetry (a b : K) (xs : List K)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hh : nonnegList xs)
    (hlo : -(a+b) ≤ 3*(a-b)) (hhi : 3*(a-b) ≤ a+b) :
    pairVariance (cyclicConvolution a b xs) ≥ (a+b)^2*(a-b)^2*pairVariance xs := by
  rw [pairVariance_eq,pairVariance_eq]
  by_cases hs0 : a+b=0
  · have h := F_nn (raw_filter_nn ha hb hh)
    rw [hs0]
    grind
  · let s := a+b
    let d := (a-b)/s
    have hs : 0 < s := by dsimp [s]; grind
    have hsinv := Field.mul_inv_cancel hs0
    have hsd : s*d=a-b := by dsimp [s,d]; grind
    have h1 : 0 ≤ s*(1+3*d) := by grind
    have h2 : 0 ≤ s*(1-3*d) := by grind
    have hdlo : -1 ≤ 3*d := by rcases OrderedRing.mul_nonneg_iff.mp h1 with h|h <;> grind
    have hdhi : 3*d ≤ 1 := by rcases OrderedRing.mul_nonneg_iff.mp h2 with h|h <;> grind
    have hbound := normalized_small_bound d xs hdlo hdhi hh
    have hF := congrArg varianceEnergy (scaled_filter a b d xs hsd)
    rw [F_scale,F_scale] at hF
    have hF' : 16*varianceEnergy (cyclicConvolution a b xs)=s^4*varianceEnergy (doubledNormalizedConvolution d xs) := by grind
    have hnon := nnsq (s^2)
    have hmul := OrderedRing.mul_le_mul_of_nonneg_left hbound (by grind : 0 ≤ s^4)
    rw [←hF'] at hmul
    have hsd2 : s^2*d^2=(a-b)^2 := by
      have h := congrArg (fun x : K => x^2) hsd
      grind
    have hf : s^4*(16*d^2*varianceEnergy xs)=16*(s^2*((s^2)*d^2)*varianceEnergy xs) := by grind
    rw [hf,hsd2] at hmul
    grind

#print axioms pairVariance_eq
#print axioms cyclic_degree_one
#print axioms cyclic_small_asymmetry
end CyclicDegreeOneAgent34
