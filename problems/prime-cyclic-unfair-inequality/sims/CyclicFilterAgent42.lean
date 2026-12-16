import Std
set_option linter.unusedSectionVars false
set_option maxHeartbeats 2000000

/-! Independent stronger cyclic two-tap inequality. Std only.
The large-asymmetry coefficient is (1+3d^2)^2/16 for normalized filters.
All real inequalities are in an arbitrary linearly ordered field. -/
namespace CyclicFilterAgent42
open Lean.Grind
variable {K : Type} [Field K] [LE K] [LT K] [Std.IsLinearOrder K]
  [Std.LawfulOrderLT K] [OrderedRing K] [IsCharP K 0]

private theorem nn {a b : K} (ha : 0 ≤ a) (hb : 0 ≤ b) : 0 ≤ a*b :=
  OrderedRing.mul_nonneg ha hb
private theorem pos {a b : K} (ha : 0 < a) (hb : 0 < b) : 0 < a*b :=
  OrderedRing.mul_pos ha hb
private theorem sq (a : K) : 0 ≤ a^2 := OrderedRing.sq_nonneg
private theorem cancelPos {a b : K} (ha : 0 < a) (hb : 0 ≤ a*b) : 0 ≤ b := by
  rcases OrderedRing.mul_nonneg_iff.mp hb with hh|hh
  · exact hh.2
  · grind

def H (t x : K) : K := x*(x-t)^2
def Z (d u v : K) : K := (1+d)*u+(1-d)*v
def q (d : K) : K := 1-d^2
def p (d : K) : K := (1+3*d^2)^2

-- Denominator-cleared, simplified determinant at the new coefficient.
private def s (d : K) : K := 45*d+27*d^3
private def e (d : K) : K := 3*d*(9*d^2-1)
private def A (d m r : K) : K := s d*m^3+(3+117*d^2)*r*m^2+3*e d*r^2*m+(1-9*d^2)*r^3
private def B (d m r : K) : K := s d*m^2+(6+90*d^2)*r*m+e d*r^2
private def C (d m r : K) : K := s d*m+(9+63*d^2)*r
private def L3 (d : K) : K := 4*(q d*(3+117*d^2)-144*d^2)
private def L2 (d : K) : K := 12*(96*d^2-q d*(6+90*d^2))
private def L1 (d : K) : K := 12*(q d*(9+63*d^2)-48*d^2)

private theorem determinant (d m r : K) :
    A d m r*C d m r-(B d m r)^2 = 9*(9*d^2-1)*p d*r^2*(m^2-r^2) := by
  simp only [A,B,C,s,e,p]
  grind

private theorem c_pos (d u v : K) (hd : 1 < 3*d) (hd1 : d < 1)
    (hu : 0 ≤ u) (hv : 0 ≤ v) (hm : 0 < u+v) : 0 < C d (u+v) (u-v) := by
  have hh : C d (u+v) (u-v) = 9*(3*d+1)*(d+1)^2*u+9*(3*d-1)*(1-d)^2*v := by
    simp only [C,s]
    grind
  have hp1 : 0 < (d+1)^2 := by
    have := pos (by grind : 0 < d+1) (by grind : 0 < d+1)
    grind
  have hp2 : 0 < (1-d)^2 := by
    have := pos (by grind : 0 < 1-d) (by grind : 0 < 1-d)
    grind
  have h1 := pos (pos (by grind : 0 < (9:K)) (by grind : 0 < 3*d+1)) hp1
  have h2 := pos (pos (by grind : 0 < (9:K)) (by grind : 0 < 3*d-1)) hp2
  rw [hh]
  by_cases h : 0 < u
  · have := pos h1 h
    have := nn (by grind : 0 ≤ 9*(3*d-1)*(1-d)^2) hv
    grind
  · have hv' : 0 < v := by grind
    have := pos h2 hv'
    have := nn (by grind : 0 ≤ 9*(3*d+1)*(d+1)^2) hu
    grind

private theorem quadratic (d t u v : K) (hd : 1 < 3*d) (hd1 : d < 1)
    (hu : 0 ≤ u) (hv : 0 ≤ v) :
    0 ≤ A d (u+v) (u-v)-4*t*B d (u+v) (u-v)+4*t^2*C d (u+v) (u-v) := by
  by_cases hm : u+v=0
  · have hu' : u=0 := by grind
    have hv' : v=0 := by grind
    simp only [hu',hv',A,B,C]
    grind
  · have hc := c_pos d u v hd hd1 hu hv (by grind)
    have hn0 := nn (by grind : 0 ≤ 3*d-1) (by grind : 0 ≤ 3*d+1)
    have hn1 : 0 ≤ 9*d^2-1 := by grind
    have hn2 := nn hu hv
    have hn3 : 0 ≤ (u+v)^2-(u-v)^2 := by grind
    have hn4 := nn (nn (nn (nn (by grind : 0 ≤ (9:K)) hn1) (sq (1+3*d^2))) (sq (u-v))) hn3
    have hdet := determinant d (u+v) (u-v)
    have hdnon : 0 ≤ A d (u+v) (u-v)*C d (u+v) (u-v)-(B d (u+v) (u-v))^2 := by
      unfold p at hdet
      grind
    have hsq := sq (2*t*C d (u+v) (u-v)-B d (u+v) (u-v))
    apply cancelPos hc
    grind

private theorem local_identity (d t u v : K) :
    36*d*(4*H (2*t) (Z d u v)-p d*(H t u+H t v))
      +L3 d*(u^3-v^3)+L2 d*t*(u^2-v^2)+L1 d*t^2*(u-v) =
    3*q d*(A d (u+v) (u-v)-4*t*B d (u+v) (u-v)+4*t^2*C d (u+v) (u-v)) := by
  simp only [H,Z,p,q,L3,L2,L1,A,B,C,s,e]
  grind

theorem large_local (d t u v : K) (hd : 1 < 3*d) (hd1 : d < 1)
    (hu : 0 ≤ u) (hv : 0 ≤ v) :
    0 ≤ 36*d*(4*H (2*t) (Z d u v)-p d*(H t u+H t v))
      +L3 d*(u^3-v^3)+L2 d*t*(u^2-v^2)+L1 d*t^2*(u-v) := by
  rw [local_identity]
  have hq := nn (by grind : 0 ≤ 1-d) (by grind : 0 ≤ 1+d)
  have hq' : 0 ≤ 3*q d := by unfold q; grind
  exact nn hq' (quadratic d t u v hd hd1 hu hv)

-- Complementary small-asymmetry identity (also established by Agent34).
theorem small_local (d t u v : K) (hd : -1 ≤ 3*d) (hd1 : 3*d ≤ 1)
    (hu : 0 ≤ u) (hv : 0 ≤ v) :
    0 ≤ H (2*t) (Z d u v)-4*d^2*(H t u+H t v)
      -4*d^3*(u^3-v^3)+4*(3*d^3-d)*t*(u^2-v^2)+4*(2*d-3*d^3)*t^2*(u-v) := by
  have he : H (2*t) (Z d u v)-4*d^2*(H t u+H t v)
      -4*d^3*(u^3-v^3)+4*(3*d^3-d)*t*(u^2-v^2)+4*(2*d-3*d^3)*t^2*(u-v) =
      (1-d^2)*((1+3*d)*u+(1-3*d)*v)*(u+v-2*t)^2 := by
    simp only [H,Z]
    grind
  rw [he]
  have hq := nn (by grind : 0 ≤ 1-d) (by grind : 0 ≤ 1+d)
  have hq' : 0 ≤ 1-d^2 := by grind
  have h1 := nn (by grind : 0 ≤ 1+3*d) hu
  have h2 := nn (by grind : 0 ≤ 1-3*d) hv
  exact nn (nn hq' (by grind)) (sq _)

-- Independent finite-list reduction, counting each positional pair once.
def sumBy {T : Type} (f : T → K) : List T → K
  | [] => 0
  | x::xs => f x + sumBy f xs

def moment (j : Nat) (xs : List K) : K := sumBy (fun x => x^j) xs
def energy (t : K) (xs : List K) : K := sumBy (H t) xs
def variance (xs : List K) : K := moment 1 xs * moment 3 xs - moment 2 xs^2
def pairVariance : List K → K
  | [] => 0
  | x::xs => sumBy (fun y => x*y*(x-y)^2) xs + pairVariance xs

def nonneg (xs : List K) : Prop := ∀ x ∈ xs, 0 ≤ x

private theorem pairSum (x : K) (xs : List K) :
    sumBy (fun y => x*y*(x-y)^2) xs = x^3*moment 1 xs - 2*x^2*moment 2 xs+x*moment 3 xs := by
  induction xs with
  | nil => simp only [sumBy,moment]; grind
  | cons y ys ih =>
    change x*y*(x-y)^2+sumBy (fun y => x*y*(x-y)^2) ys =
      x^3*(y^1+moment 1 ys)-2*x^2*(y^2+moment 2 ys)+x*(y^3+moment 3 ys)
    rw [ih]
    grind

theorem pairVariance_eq (xs : List K) : pairVariance xs = variance xs := by
  induction xs with
  | nil => simp only [pairVariance,variance,moment,sumBy]; grind
  | cons x xs ih =>
    rw [pairVariance,pairSum,ih]
    unfold variance
    change x^3*moment 1 xs-2*x^2*moment 2 xs+x*moment 3 xs+
      (moment 1 xs*moment 3 xs-moment 2 xs^2) =
      (x^1+moment 1 xs)*(x^3+moment 3 xs)-(x^2+moment 2 xs)^2
    grind

private theorem sumNonneg {T : Type} (f : T → K) (xs : List T)
    (h : ∀ x ∈ xs, 0 ≤ f x) : 0 ≤ sumBy f xs := by
  induction xs with
  | nil => simp only [sumBy]; grind
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [sumBy]
    grind

private theorem variance_nn (xs : List K) (h : nonneg xs) : 0 ≤ variance xs := by
  rw [← pairVariance_eq]
  induction xs with
  | nil => simp only [pairVariance]; grind
  | cons x xs ih =>
    have hx := h x (by simp)
    have htail : nonneg xs := fun y hy => h y (by simp [hy])
    have hsum := sumNonneg (fun y => x*y*(x-y)^2) xs
      (fun y hy => nn (nn hx (htail y hy)) (sq _))
    have ht := ih htail
    simp only [pairVariance]
    grind

private theorem mass_nn (xs : List K) (h : nonneg xs) : 0 ≤ moment 1 xs := by
  apply sumNonneg
  intro x hx
  have := h x hx
  grind

private theorem mass_zero (xs : List K) (h : nonneg xs) (hz : moment 1 xs = 0) :
    moment 2 xs=0 ∧ moment 3 xs=0 := by
  induction xs with
  | nil => simp [moment,sumBy]
  | cons x xs ih =>
    have hx := h x (by simp)
    have htail : nonneg xs := fun y hy => h y (by simp [hy])
    have ht := mass_nn xs htail
    change x^1+moment 1 xs=0 at hz
    have hx0 : x=0 := by grind
    have hz' : moment 1 xs=0 := by grind
    have hres := ih htail hz'
    change x^2+moment 2 xs=0 ∧ x^3+moment 3 xs=0
    grind

private theorem energy_expand (t : K) (xs : List K) :
    energy t xs = moment 3 xs-2*t*moment 2 xs+t^2*moment 1 xs := by
  induction xs with
  | nil => simp only [energy,moment,sumBy]; grind
  | cons x xs ih =>
    change H t x+energy t xs=x^3+moment 3 xs-2*t*(x^2+moment 2 xs)+t^2*(x^1+moment 1 xs)
    rw [ih]
    unfold H
    grind

private theorem energy_square (t : K) (xs : List K) :
    moment 1 xs*energy t xs = variance xs+(moment 2 xs-t*moment 1 xs)^2 := by
  rw [energy_expand]
  unfold variance
  grind

-- A generic telescope for a local cubic certificate. No cycle assumption here.
def fstList (ps : List (K×K)) := ps.map Prod.fst
def sndList (ps : List (K×K)) := ps.map Prod.snd
def out (d : K) (ps : List (K×K)) := ps.map (fun x => Z d x.1 x.2)
def goodPairs (ps : List (K×K)) : Prop := ∀ x ∈ ps, 0 ≤ x.1 ∧ 0 ≤ x.2
def matched (ps : List (K×K)) : Prop := ∀ j : Nat, moment j (fstList ps)=moment j (sndList ps)

private theorem telescope (d t a b c3 c2 c1 : K) (ps : List (K×K))
    (hn : goodPairs ps)
    (hl : ∀ u v : K, 0 ≤ u → 0 ≤ v → 0 ≤
      a*H (2*t) (Z d u v)-b*(H t u+H t v)+c3*(u^3-v^3)+c2*(u^2-v^2)+c1*(u-v)) :
    0 ≤ a*energy (2*t) (out d ps)-b*(energy t (fstList ps)+energy t (sndList ps))
      +c3*(moment 3 (fstList ps)-moment 3 (sndList ps))
      +c2*(moment 2 (fstList ps)-moment 2 (sndList ps))
      +c1*(moment 1 (fstList ps)-moment 1 (sndList ps)) := by
  induction ps with
  | nil => simp only [out,fstList,sndList,List.map_nil,energy,moment,sumBy]; grind
  | cons x ps ih =>
    have hx := hn x (by simp)
    have ht := ih (fun y hy => hn y (by simp [hy]))
    have hloc := hl x.1 x.2 hx.1 hx.2
    change 0 ≤ a*(H (2*t) (Z d x.1 x.2)+energy (2*t) (out d ps))-
      b*(H t x.1+energy t (fstList ps)+(H t x.2+energy t (sndList ps)))+
      c3*(x.1^3+moment 3 (fstList ps)-(x.2^3+moment 3 (sndList ps)))+
      c2*(x.1^2+moment 2 (fstList ps)-(x.2^2+moment 2 (sndList ps)))+
      c1*(x.1^1+moment 1 (fstList ps)-(x.2^1+moment 1 (sndList ps)))
    grind

private theorem eqEnergy (t : K) (ps : List (K×K)) (hm : matched ps) :
    energy t (fstList ps)=energy t (sndList ps) := by
  rw [energy_expand,energy_expand,hm 1,hm 2,hm 3]

private theorem large_energy (d t : K) (ps : List (K×K))
    (hd : 1 < 3*d) (hd1 : d < 1) (hn : goodPairs ps) (hm : matched ps) :
    p d*energy t (fstList ps) ≤ 2*energy (2*t) (out d ps) := by
  have h := telescope d t (144*d) (36*d*p d) (L3 d) (L2 d*t) (L1 d*t^2) ps hn
    (fun u v hu hv => by have hloc := large_local d t u v hd hd1 hu hv; grind)
  rw [←eqEnergy t ps hm,hm 1,hm 2,hm 3] at h
  have hprod : 0 ≤ 72*d*(2*energy (2*t) (out d ps)-p d*energy t (fstList ps)) := by grind
  have h' := cancelPos (by grind : 0 < 72*d) hprod
  grind

private theorem small_energy (d t : K) (ps : List (K×K))
    (hd : -1 ≤ 3*d) (hd1 : 3*d ≤ 1) (hn : goodPairs ps) (hm : matched ps) :
    16*d^2*energy t (fstList ps) ≤ 2*energy (2*t) (out d ps) := by
  have h := telescope d t 1 (4*d^2) (-4*d^3) (4*(3*d^3-d)*t) (4*(2*d-3*d^3)*t^2) ps hn
    (fun u v hu hv => by have hloc := small_local d t u v hd hd1 hu hv; grind)
  rw [←eqEnergy t ps hm,hm 1,hm 2,hm 3] at h
  grind

private theorem inputNN (ps : List (K×K)) (hn : goodPairs ps) : nonneg (fstList ps) := by
  intro x hx
  rcases List.mem_map.mp hx with ⟨a,ha,he⟩
  have := (hn a ha).1
  grind

private theorem outNN (d : K) (ps : List (K×K)) (hd : -1 ≤ d) (hd1 : d ≤ 1)
    (hn : goodPairs ps) : nonneg (out d ps) := by
  intro x hx
  rcases List.mem_map.mp hx with ⟨a,ha,he⟩
  have hp := hn a ha
  have h1 := nn (by grind : 0 ≤ 1+d) hp.1
  have h2 := nn (by grind : 0 ≤ 1-d) hp.2
  unfold Z at he
  grind

private theorem outMass (d : K) (ps : List (K×K)) :
    moment 1 (out d ps)=(1+d)*moment 1 (fstList ps)+(1-d)*moment 1 (sndList ps) := by
  induction ps with
  | nil => simp only [moment,out,fstList,sndList,List.map_nil,sumBy]; grind
  | cons x ps ih =>
    change (Z d x.1 x.2)^1+moment 1 (out d ps)=
      (1+d)*(x.1^1+moment 1 (fstList ps))+(1-d)*(x.2^1+moment 1 (sndList ps))
    rw [ih]
    unfold Z
    grind

-- Convert energy at every reference level to the exact quartic variance.
private theorem toVariance (d k : K) (ps : List (K×K))
    (hd : -1 ≤ d) (hd1 : d ≤ 1) (hk : 0 ≤ k) (hn : goodPairs ps) (hm : matched ps)
    (he : ∀ t : K, k*energy t (fstList ps) ≤ 2*energy (2*t) (out d ps)) :
    k*variance (fstList ps) ≤ variance (out d ps) := by
  let x := fstList ps
  let z := out d ps
  have hmx : 0 ≤ moment 1 x := mass_nn x (inputNN ps hn)
  have hmass : moment 1 z=2*moment 1 x := by
    dsimp [x,z]
    rw [outMass,← hm 1]
    grind
  by_cases hz : moment 1 x=0
  · have hh := mass_zero x (inputNN ps hn) hz
    have hvz := variance_nn z (outNN d ps hd hd1 hn)
    change k*variance x ≤ variance z
    unfold variance at *
    grind
  · let t := moment 2 z/(2*moment 1 z)
    have hden : 2*moment 1 z ≠ 0 := by grind
    have hinv := Field.mul_inv_cancel hden
    have hmin : moment 2 z-(2*t)*moment 1 z=0 := by dsimp [t]; grind
    have hE := he t
    change k*energy t x ≤ 2*energy (2*t) z at hE
    have hh := OrderedRing.mul_le_mul_of_nonneg_left hE hmx
    have hx := energy_square t x
    have hzz := energy_square (2*t) z
    have hsq := nn hk (sq (moment 2 x-t*moment 1 x))
    have hz0 : moment 1 z * energy (2*t) z = variance z := by rw [hmin] at hzz; grind
    have hp1 : moment 1 x*(k*energy t x) = k*(moment 1 x*energy t x) := by grind
    have hp2 : moment 1 x*(2*energy (2*t) z) = moment 1 z*energy (2*t) z := by rw [hmass]; grind
    rw [hp1,hp2,hx,hz0] at hh
    change k*variance x ≤ variance z
    grind

theorem large_pairs (d : K) (ps : List (K×K)) (hd : 1 < 3*d) (hd1 : d < 1)
    (hn : goodPairs ps) (hm : matched ps) : p d*variance (fstList ps) ≤ variance (out d ps) :=
  toVariance d (p d) ps (by grind) (by grind) (sq _) hn hm
    (fun t => large_energy d t ps hd hd1 hn hm)

theorem small_pairs (d : K) (ps : List (K×K)) (hd : -1 ≤ 3*d) (hd1 : 3*d ≤ 1)
    (hn : goodPairs ps) (hm : matched ps) : 16*d^2*variance (fstList ps) ≤ variance (out d ps) :=
  toVariance d (16*d^2) ps (by grind) (by grind) (nn (by grind) (sq d)) hn hm
    (fun t => small_energy d t ps hd hd1 hn hm)

-- Literal cyclic adjacent pairs, in a harmless rotation: each x_i is the
-- first coordinate once, and its predecessor the second coordinate.
def edgesFrom (first prev : K) : List K → List (K×K)
  | [] => [(first,prev)]
  | x::xs => (x,prev)::edgesFrom first x xs

def cyclicEdges : List K → List (K×K)
  | [] => []
  | x::xs => edgesFrom x x xs

private theorem fstMom (j : Nat) (f prev : K) (xs : List K) :
    moment j (fstList (edgesFrom f prev xs)) = moment j xs+f^j := by
  induction xs generalizing prev with
  | nil => simp only [edgesFrom,fstList,List.map_cons,List.map_nil,moment,sumBy]; grind
  | cons x xs ih =>
    change x^j+moment j (fstList (edgesFrom f x xs)) = (x^j+moment j xs)+f^j
    rw [ih]
    grind

private theorem sndMom (j : Nat) (f prev : K) (xs : List K) :
    moment j (sndList (edgesFrom f prev xs)) = prev^j+moment j xs := by
  induction xs generalizing prev with
  | nil => simp only [edgesFrom,sndList,List.map_cons,List.map_nil,moment,sumBy]
  | cons x xs ih =>
    change prev^j+moment j (sndList (edgesFrom f x xs)) = prev^j+(x^j+moment j xs)
    rw [ih]

private theorem cycleMom (j : Nat) (xs : List K) :
    moment j (fstList (cyclicEdges xs))=moment j xs ∧
    moment j (sndList (cyclicEdges xs))=moment j xs := by
  cases xs with
  | nil => simp [cyclicEdges,fstList,sndList]
  | cons x xs =>
    change moment j (fstList (edgesFrom x x xs))=x^j+moment j xs ∧
      moment j (sndList (edgesFrom x x xs))=x^j+moment j xs
    rw [fstMom,sndMom]
    grind

private theorem edgesGood (f prev : K) (xs : List K) (hf : 0 ≤ f) (hp : 0 ≤ prev)
    (hn : nonneg xs) : goodPairs (edgesFrom f prev xs) := by
  induction xs generalizing prev with
  | nil => intro p h; simp [edgesFrom] at h; subst p; exact ⟨hf,hp⟩
  | cons x xs ih =>
    have hx := hn x (by simp)
    have ht := ih x hx (fun y hy => hn y (by simp [hy]))
    intro p h
    simp only [edgesFrom,List.mem_cons] at h
    rcases h with h|h
    · subst p; exact ⟨hx,hp⟩
    · exact ht p h

private theorem cycleGood (xs : List K) (hn : nonneg xs) : goodPairs (cyclicEdges xs) := by
  cases xs with
  | nil => intro p h; simp [cyclicEdges] at h
  | cons x xs =>
    exact edgesGood x x xs (hn x (by simp)) (hn x (by simp)) (fun y hy => hn y (by simp [hy]))

private theorem cycleMatch (xs : List K) : matched (cyclicEdges xs) := by
  intro j
  rw [(cycleMom j xs).1,(cycleMom j xs).2]

private theorem cycleVariance (xs : List K) : variance (fstList (cyclicEdges xs)) = variance xs := by
  unfold variance
  rw [(cycleMom 1 xs).1,(cycleMom 2 xs).1,(cycleMom 3 xs).1]

def doubledFilter (d : K) (xs : List K) : List K := out d (cyclicEdges xs)

theorem large_cycle (d : K) (xs : List K) (hd : 1 < 3*d) (hd1 : d < 1)
    (hn : nonneg xs) : p d*pairVariance xs ≤ pairVariance (doubledFilter d xs) := by
  have h := large_pairs d (cyclicEdges xs) hd hd1 (cycleGood xs hn) (cycleMatch xs)
  rw [cycleVariance] at h
  simpa only [pairVariance_eq,doubledFilter] using h

theorem small_cycle (d : K) (xs : List K) (hd : -1 ≤ 3*d) (hd1 : 3*d ≤ 1)
    (hn : nonneg xs) : 16*d^2*pairVariance xs ≤ pairVariance (doubledFilter d xs) := by
  have h := small_pairs d (cyclicEdges xs) hd hd1 (cycleGood xs hn) (cycleMatch xs)
  rw [cycleVariance] at h
  simpa only [pairVariance_eq,doubledFilter] using h

#print axioms large_cycle
#print axioms small_cycle
#print axioms large_pairs
#print axioms small_pairs
#print axioms pairVariance_eq
end CyclicFilterAgent42
