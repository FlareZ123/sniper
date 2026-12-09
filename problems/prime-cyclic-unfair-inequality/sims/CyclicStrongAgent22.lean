import Std
set_option linter.unusedSectionVars false
namespace CyclicStrongA22
open Lean.Grind
variable {K : Type} [Field K] [LE K] [LT K] [Std.IsLinearOrder K]
  [Std.LawfulOrderLT K] [OrderedRing K] [IsCharP K 0]

private theorem nn {a b : K} (ha : 0 ≤ a) (hb : 0 ≤ b) : 0 ≤ a*b :=
  OrderedRing.mul_nonneg ha hb
private theorem pp {a b : K} (ha : 0 < a) (hb : 0 < b) : 0 < a*b :=
  OrderedRing.mul_pos ha hb
private theorem sq (a : K) : 0 ≤ a^2 := OrderedRing.sq_nonneg
private theorem sqp {a : K} (ha : a ≠ 0) : 0 < a^2 := by
  have h := sq a
  apply Classical.byContradiction
  intro hneg
  have hz : a^2 = 0 := by grind
  have hinv := Field.mul_inv_cancel ha
  grind

def h (t u : K) : K := u*(u-t)^2
def Z (d u v : K) : K := (1+d)*u+(1-d)*v
def P (d : K) : K := 1+3*d^2
private def C0 (d : K) : K := 3*d*(15+9*d^2)
private def C1 (d : K) : K := 9*(1+7*d^2)
private def A1 (d : K) : K := 3*(1+39*d^2)
private def B1 (d : K) : K := 3*(2+30*d^2)
private def W (d : K) : K := 3*d*(9*d^2-1)
private def A (d m r : K) : K := C0 d*m^3+A1 d*r*m^2+3*W d*r^2*m-(9*d^2-1)*r^3
private def B (d m r : K) : K := C0 d*m^2+B1 d*r*m+W d*r^2
private def C (d m r : K) : K := C0 d*m+C1 d*r
private def E3 (d : K) : K := -4*P d*(13*d^2-1)
private def E2 (d : K) : K := 24*P d*(5*d^2-1)
private def E1 (d : K) : K := -12*P d*(7*d^2-3)

-- Optimized cubic certificate: no rational denominators.
theorem determinant (d m r : K) :
    A d m r*C d m r-B d m r^2 =
      9*r^2*(m-r)*(m+r)*(3*d-1)*(3*d+1)*P d^2 := by
  simp only [A,B,C,C0,C1,A1,B1,W,P]
  grind

private theorem linear_factor (d u v : K) :
    C d (u+v) (u-v) =
      9*((d+1)^2*(3*d+1)*u+(d-1)^2*(3*d-1)*v) := by
  simp only [C,C0,C1]
  grind

private theorem nonnegative_quad (d t u v : K)
    (hd : 1 < 3*d) (hd1 : d < 1) (hu : 0 ≤ u) (hv : 0 ≤ v) :
    0 ≤ A d (u+v) (u-v)-4*t*B d (u+v) (u-v)+4*t^2*C d (u+v) (u-v) := by
  by_cases hz : u=0 ∧ v=0
  · rcases hz with ⟨rfl,rfl⟩
    simp only [A,B,C]
    grind
  · have hdu : 0 < (d+1)^2*(3*d+1) := pp (sqp (by grind)) (by grind)
    have hdv : 0 < (d-1)^2*(3*d-1) := pp (sqp (by grind)) (by grind)
    have hpu := nn (by grind : 0 ≤ (d+1)^2*(3*d+1)) hu
    have hpv := nn (by grind : 0 ≤ (d-1)^2*(3*d-1)) hv
    have hC : 0 < C d (u+v) (u-v) := by
      rw [linear_factor]
      by_cases h0 : 0 < u
      · have hpos := pp hdu h0
        grind
      · have hpos := pp hdv (by grind : 0 < v)
        grind
    have hdet : 0 ≤ A d (u+v) (u-v)*C d (u+v) (u-v)-B d (u+v) (u-v)^2 := by
      rw [determinant]
      exact nn (nn (nn (nn (nn (nn (by grind : (0:K) ≤ 9) (sq _))
        (by grind : 0 ≤ u+v-(u-v))) (by grind : 0 ≤ u+v+(u-v)))
        (by grind : 0 ≤ 3*d-1)) (by grind : 0 ≤ 3*d+1)) (sq _)
    have heq : C d (u+v) (u-v)*(A d (u+v) (u-v)-4*t*B d (u+v) (u-v)+4*t^2*C d (u+v) (u-v)) =
      (2*t*C d (u+v) (u-v)-B d (u+v) (u-v))^2+
      (A d (u+v) (u-v)*C d (u+v) (u-v)-B d (u+v) (u-v)^2) := by grind
    have hprod : 0 ≤ C d (u+v) (u-v)*(A d (u+v) (u-v)-4*t*B d (u+v) (u-v)+4*t^2*C d (u+v) (u-v)) := by
      rw [heq]
      have hh := sq (2*t*C d (u+v) (u-v)-B d (u+v) (u-v))
      grind
    rcases (OrderedRing.mul_nonneg_iff.mp hprod) with h1|h1 <;> grind

theorem local_identity (d t u v : K) :
    48*d*h (2*t) (Z d u v)-12*d*P d^2*(h t u+h t v)+
      E3 d*(u^3-v^3)+E2 d*t*(u^2-v^2)+E1 d*t^2*(u-v) =
    (1-d^2)*(A d (u+v) (u-v)-4*t*B d (u+v) (u-v)+4*t^2*C d (u+v) (u-v)) := by
  simp only [h,Z,A,B,C,C0,C1,A1,B1,W,P,E3,E2,E1]
  grind

theorem local_bound (d t u v : K) (hd : 1 < 3*d) (hd1 : d < 1)
    (hu : 0 ≤ u) (hv : 0 ≤ v) :
    0 ≤ 48*d*h (2*t) (Z d u v)-12*d*P d^2*(h t u+h t v)+
      E3 d*(u^3-v^3)+E2 d*t*(u^2-v^2)+E1 d*t^2*(u-v) := by
  rw [local_identity]
  have hq := nn (by grind : 0 ≤ 1-d) (by grind : 0 ≤ 1+d)
  exact nn (by grind) (nonnegative_quad d t u v hd hd1 hu hv)

-- Generic local-to-cycle summation lemma, using the actual ordered predecessor.
def lastOr (p : K) : List K → K
  | [] => p
  | u::us => lastOr u us

def pathZ (d p : K) : List K → List K
  | [] => []
  | u::us => Z d u p :: pathZ d u us

def cyclicZ (d : K) (xs : List K) : List K := pathZ d (lastOr 0 xs) xs

def H (t : K) (xs : List K) : K := (xs.map (h t)).sum

def NN (xs : List K) : Prop := ∀ u ∈ xs, 0 ≤ u

private theorem path_telescopes (d t alpha beta e3 e2 e1 p : K) (xs : List K)
    (hp : 0 ≤ p) (hxs : NN xs)
    (hl : ∀ u v : K, 0 ≤ u → 0 ≤ v → 0 ≤ alpha*h (2*t) (Z d u v)-beta*(h t u+h t v)+
       e3*(u^3-v^3)+e2*(u^2-v^2)+e1*(u-v)) :
    0 ≤ alpha*H (2*t) (pathZ d p xs)-beta*(2*H t xs+h t p-h t (lastOr p xs))+
       e3*((lastOr p xs)^3-p^3)+e2*((lastOr p xs)^2-p^2)+e1*(lastOr p xs-p) := by
  induction xs generalizing p with
  | nil => simp only [pathZ,lastOr,H,List.map_nil,List.sum_nil]; grind
  | cons u us ih =>
    have hu := hxs u (by simp)
    have ht := ih u hu (fun v hv => hxs v (by simp [hv]))
    have he := hl u p hu hp
    change 0 ≤ alpha*(h (2*t) (Z d u p)+H (2*t) (pathZ d u us))-
      beta*(2*(h t u+H t us)+h t p-h t (lastOr u us))+
      e3*((lastOr u us)^3-p^3)+e2*((lastOr u us)^2-p^2)+e1*(lastOr u us-p)
    grind

private theorem last_nn (p : K) (xs : List K) (hp : 0 ≤ p) (hxs : NN xs) : 0 ≤ lastOr p xs := by
  induction xs generalizing p with
  | nil => exact hp
  | cons u us ih => exact ih u (hxs u (by simp)) (fun v hv => hxs v (by simp [hv]))

private theorem last_idem (p : K) (xs : List K) : lastOr (lastOr p xs) xs=lastOr p xs := by
  cases xs <;> rfl

private theorem cycle_telescopes (d t alpha beta e3 e2 e1 : K) (xs : List K) (hxs : NN xs)
    (hl : ∀ u v : K, 0 ≤ u → 0 ≤ v → 0 ≤ alpha*h (2*t) (Z d u v)-beta*(h t u+h t v)+
       e3*(u^3-v^3)+e2*(u^2-v^2)+e1*(u-v)) :
    0 ≤ alpha*H (2*t) (cyclicZ d xs)-2*beta*H t xs := by
  have ht := path_telescopes d t alpha beta e3 e2 e1 (lastOr 0 xs) xs
    (last_nn 0 xs (by grind) hxs) hxs hl
  rw [last_idem] at ht
  unfold cyclicZ
  grind

theorem cyclic_energy (d t : K) (xs : List K) (hd : 1 < 3*d) (hd1 : d < 1) (hxs : NN xs) :
    2*H (2*t) (cyclicZ d xs) ≥ P d^2*H t xs := by
  have hh := cycle_telescopes d t (48*d) (12*d*P d^2) (E3 d) (E2 d*t) (E1 d*t^2) xs hxs
    (fun u v hu hv => local_bound d t u v hd hd1 hu hv)
  have he : 0 ≤ (24*d)*(2*H (2*t) (cyclicZ d xs)-P d^2*H t xs) := by grind
  have hp : 0 < 24*d := by grind
  rcases OrderedRing.mul_nonneg_iff.mp he with h1|h1 <;> grind

-- The small-asymmetry identity yields the exact d^2 coefficient.
theorem small_local (d t u v : K) (hlo : -1 ≤ 3*d) (hhi : 3*d ≤ 1)
    (hu : 0 ≤ u) (hv : 0 ≤ v) :
    0 ≤ h (2*t) (Z d u v)-4*d^2*(h t u+h t v)
      -4*d^3*(u^3-v^3)+4*(3*d^3-d)*t*(u^2-v^2)+4*(2*d-3*d^3)*t^2*(u-v) := by
  have he : h (2*t) (Z d u v)-4*d^2*(h t u+h t v)
      -4*d^3*(u^3-v^3)+4*(3*d^3-d)*t*(u^2-v^2)+4*(2*d-3*d^3)*t^2*(u-v) =
      (1-d^2)*((1+3*d)*u+(1-3*d)*v)*(u+v-2*t)^2 := by
    simp only [h,Z]
    grind
  rw [he]
  have hq := nn (by grind : 0 ≤ 1-d) (by grind : 0 ≤ 1+d)
  have h1 := nn (by grind : 0 ≤ 1+3*d) hu
  have h2 := nn (by grind : 0 ≤ 1-3*d) hv
  exact nn (nn (by grind) (by grind)) (sq _)

theorem cyclic_small_energy (d t : K) (xs : List K) (hlo : -1 ≤ 3*d) (hhi : 3*d ≤ 1) (hxs : NN xs) :
    H (2*t) (cyclicZ d xs) ≥ 8*d^2*H t xs := by
  have he := cycle_telescopes d t 1 (4*d^2) (-4*d^3) (4*(3*d^3-d)*t) (4*(2*d-3*d^3)*t^2) xs hxs
    (fun u v hu hv => by have h := small_local d t u v hlo hhi hu hv; grind)
  grind

-- The negative imbalance case follows by applying the same local inequality
-- to (v,u), changing the signs of telescoping terms.
theorem cyclic_energy_negative (d t : K) (xs : List K) (hd : 1 < 3*(-d))
    (hd1 : -d < 1) (hxs : NN xs) :
    2*H (2*t) (cyclicZ d xs) ≥ P d^2*H t xs := by
  let e := -d
  have heven : P e=P d := by simp only [e,P]; grind
  have hh := cycle_telescopes d t (48*e) (12*e*P e^2) (-E3 e) (-E2 e*t) (-E1 e*t^2) xs hxs
    (fun u v hu hv => by
      have h := local_bound e t v u hd hd1 hv hu
      have hz : Z e v u=Z d u v := by simp only [Z,e]; grind
      rw [hz] at h
      grind)
  have he : 0 ≤ (24*e)*(2*H (2*t) (cyclicZ d xs)-P e^2*H t xs) := by grind
  have hp : 0 < 24*e := by simp only [e]; grind
  rw [←heven]
  rcases OrderedRing.mul_nonneg_iff.mp he with h1|h1 <;> grind

def S (xs : List K) : K := xs.sum
def Q (xs : List K) : K := (xs.map (fun x => x^2)).sum
def T (xs : List K) : K := (xs.map (fun x => x^3)).sum
def F (xs : List K) : K := S xs*T xs-Q xs^2

def pairF : List K → K
  | [] => 0
  | x::xs => (xs.map (fun y => x*y*(x-y)^2)).sum + pairF xs

private theorem h_expand (t : K) (xs : List K) : H t xs=T xs-2*t*Q xs+t^2*S xs := by
  induction xs with
  | nil => simp only [H,S,Q,T,List.map_nil,List.sum_nil]; grind
  | cons u us ih =>
    change h t u+H t us = u^3+T us-2*t*(u^2+Q us)+t^2*(u+S us)
    rw [ih]
    unfold h
    grind

theorem complete_square (t : K) (xs : List K) : S xs*H t xs=F xs+(Q xs-S xs*t)^2 := by
  rw [h_expand]
  unfold F
  grind

private theorem pair_head (u : K) (xs : List K) :
    (xs.map (fun v => u*v*(u-v)^2)).sum = u^3*S xs-2*u^2*Q xs+u*T xs := by
  induction xs with
  | nil => simp only [S,Q,T,List.map_nil,List.sum_nil]; grind
  | cons v vs ih =>
    change u*v*(u-v)^2+(vs.map (fun v => u*v*(u-v)^2)).sum =
      u^3*(v+S vs)-2*u^2*(v^2+Q vs)+u*(v^3+T vs)
    rw [ih]
    grind

theorem pairF_eq (xs : List K) : pairF xs=F xs := by
  induction xs with
  | nil => simp only [pairF,F,S,Q,T,List.map_nil,List.sum_nil]; grind
  | cons u us ih =>
    change (us.map (fun v => u*v*(u-v)^2)).sum+pairF us = (u+S us)*(u^3+T us)-(u^2+Q us)^2
    rw [pair_head,ih]
    unfold F
    grind

private theorem sum_nn (xs : List K) (hxs : NN xs) : 0 ≤ S xs := by
  induction xs with
  | nil => simp only [S,List.sum_nil]; grind
  | cons u us ih =>
    have ht := ih (fun v hv => hxs v (by simp [hv]))
    have hu := hxs u (by simp)
    change 0 ≤ u+S us
    grind

private theorem F_nn (xs : List K) (hxs : NN xs) : 0 ≤ F xs := by
  rw [←pairF_eq]
  induction xs with
  | nil => simp only [pairF]; grind
  | cons u us ih =>
    have hu := hxs u (by simp)
    have ht := ih (fun v hv => hxs v (by simp [hv]))
    have hmap : NN (us.map (fun v => u*v*(u-v)^2)) := by
      intro v hv
      rcases List.mem_map.mp hv with ⟨w,hw,rfl⟩
      exact nn (nn hu (hxs w (by simp [hw]))) (sq _)
    have hm := sum_nn _ hmap
    change 0 ≤ (us.map (fun v => u*v*(u-v)^2)).sum + pairF us
    unfold S at hm
    grind

private theorem zero_sum (xs : List K) (hxs : NN xs) (hs : S xs=0) : ∀ u ∈ xs, u=0 := by
  induction xs with
  | nil => simp
  | cons u us ih =>
    have hu := hxs u (by simp)
    have ht : NN us := fun v hv => hxs v (by simp [hv])
    have hmass := sum_nn us ht
    change u+S us=0 at hs
    have hu0 : u=0 := by grind
    have hs0 : S us=0 := by grind
    intro v hv
    rcases List.mem_cons.mp hv with h|h
    · grind
    · exact ih ht hs0 v h

private theorem F_all_zero (xs : List K) (hxs : ∀ x ∈ xs, x=0) : F xs=0 := by
  have h : S xs=0 ∧ Q xs=0 ∧ T xs=0 := by
    induction xs with
    | nil => simp only [S,Q,T,List.map_nil,List.sum_nil]; grind
    | cons u us ih =>
      have hu := hxs u (by simp)
      have ht := ih (fun v hv => hxs v (by simp [hv]))
      change u+S us=0 ∧ u^2+Q us=0 ∧ u^3+T us=0
      grind
  unfold F
  grind

private theorem path_mass (d p : K) (xs : List K) :
    S (pathZ d p xs)=2*S xs+(1-d)*(p-lastOr p xs) := by
  induction xs generalizing p with
  | nil => simp only [pathZ,lastOr,S,List.sum_nil]; grind
  | cons u us ih =>
    change Z d u p+S (pathZ d u us)=2*(u+S us)+(1-d)*(p-lastOr u us)
    rw [ih]
    unfold Z
    grind

private theorem cycle_mass (d : K) (xs : List K) : S (cyclicZ d xs)=2*S xs := by
  unfold cyclicZ
  rw [path_mass,last_idem]
  grind

private theorem path_nonneg (d p : K) (xs : List K) (hdl : -1 ≤ d) (hdh : d ≤ 1)
    (hp : 0 ≤ p) (hxs : NN xs) : NN (pathZ d p xs) := by
  induction xs generalizing p with
  | nil => intro v hv; simp [pathZ] at hv
  | cons u us ih =>
    have hu := hxs u (by simp)
    have ht := ih u hu (fun v hv => hxs v (by simp [hv]))
    have h1 := nn (by grind : 0 ≤ 1+d) hu
    have h2 := nn (by grind : 0 ≤ 1-d) hp
    intro v hv
    change v ∈ Z d u p::pathZ d u us at hv
    rcases List.mem_cons.mp hv with he|he
    · rw [he]; unfold Z; grind
    · exact ht v he

private theorem cycle_nn (d : K) (xs : List K) (hdl : -1 ≤ d) (hdh : d ≤ 1) (hxs : NN xs) : NN (cyclicZ d xs) :=
  path_nonneg d (lastOr 0 xs) xs hdl hdh (last_nn 0 xs (by grind) hxs) hxs

private theorem energy_to_F (d c : K) (xs : List K) (hdl : -1 ≤ d) (hdh : d ≤ 1)
    (hc : 0 ≤ c) (hxs : NN xs)
    (he : ∀ t : K, 2*H (2*t) (cyclicZ d xs) ≥ c*H t xs) :
    F (cyclicZ d xs) ≥ c*F xs := by
  have hs := sum_nn xs hxs
  have hm := cycle_mass d xs
  by_cases hz : S xs=0
  · have hf := F_all_zero xs (zero_sum xs hxs hz)
    have hzn := F_nn _ (cycle_nn d xs hdl hdh hxs)
    grind
  · let t := Q (cyclicZ d xs)/(4*S xs)
    have h4 : 4*S xs ≠ 0 := by grind
    have hi := Field.mul_inv_cancel h4
    have hrt : S (cyclicZ d xs)*(2*t)=Q (cyclicZ d xs) := by dsimp [t]; grind
    have hy := complete_square t xs
    have hzz := complete_square (2*t) (cyclicZ d xs)
    have hr : Q (cyclicZ d xs)-S (cyclicZ d xs)*(2*t)=0 := by grind
    rw [hr] at hzz
    have hmul := OrderedRing.mul_le_mul_of_nonneg_left (he t) hs
    have hsq := nn hc (sq (Q xs-S xs*t))
    have hy' : S xs*(c*H t xs)=c*(S xs*H t xs) := by grind
    have hz' : S xs*(2*H (2*t) (cyclicZ d xs))=S (cyclicZ d xs)*H (2*t) (cyclicZ d xs) := by rw [hm]; grind
    have hzz' : S (cyclicZ d xs)*H (2*t) (cyclicZ d xs)=F (cyclicZ d xs) := by grind
    rw [hy',hz',hy,hzz'] at hmul
    have heq : c*(F xs+(Q xs-S xs*t)^2)=c*F xs+c*(Q xs-S xs*t)^2 := by grind
    rw [heq] at hmul
    grind

-- Literal doubled normalized convolution, F(2z)=16 F(z).
-- For 1/3<|d|<1 the new coefficient is ((1+3d²)/4)^2.
theorem cyclic_fixed_filter (d : K) (xs : List K) (hdl : -1 < d) (hdh : d < 1)
    (hmid : 1 < 3*d ∨ 1 < 3*(-d)) (hxs : NN xs) :
    F (cyclicZ d xs) ≥ P d^2*F xs := by
  apply energy_to_F d (P d^2) xs (by grind) (by grind) (sq _) hxs
  intro t
  rcases hmid with hp|hn
  · exact cyclic_energy d t xs hp hdh hxs
  · exact cyclic_energy_negative d t xs hn (by grind) hxs

theorem cyclic_small_filter (d : K) (xs : List K) (hdl : -1 ≤ 3*d) (hdh : 3*d ≤ 1) (hxs : NN xs) :
    F (cyclicZ d xs) ≥ 16*d^2*F xs := by
  apply energy_to_F d (16*d^2) xs (by grind) (by grind) (nn (by grind) (sq _)) hxs
  intro t
  have he := cyclic_small_energy d t xs hdl hdh hxs
  grind

-- Original coefficient follows immediately from the stronger piecewise bound:
-- (1+3d²)^2-16d²(1-d²)=(5d²-1)^2.
theorem normalized_original (d : K) (xs : List K) (hdl : -1 ≤ d) (hdh : d ≤ 1) (hxs : NN xs) :
    F (cyclicZ d xs) ≥ 16*d^2*(1-d^2)*F xs := by
  have hf := F_nn xs hxs
  by_cases hend : d=1 ∨ d= -1
  · have hn := F_nn _ (cycle_nn d xs hdl hdh hxs)
    rcases hend with h|h <;> rw [h] <;> grind
  · by_cases hm : -1 ≤ 3*d ∧ 3*d ≤ 1
    · have h := cyclic_small_filter d xs hm.1 hm.2 hxs
      have hcoef := nn (nn (by grind : (0:K) ≤ 16) (nn (sq d) (sq d))) hf
      grind
    · have h := cyclic_fixed_filter d xs (by grind) (by grind) (by grind) hxs
      have hcoef := nn (sq (5*d^2-1)) hf
      unfold P at h
      grind

-- Arbitrary nonnegative two-tap filter, literal unnormalized circular list.
def rawPath (a b p : K) : List K → List K
  | [] => []
  | u::us => (a*u+b*p)::rawPath a b u us

def convolution (a b : K) (xs : List K) : List K := rawPath a b (lastOr 0 xs) xs

private theorem scaled_path (a b d p : K) (xs : List K) (hd : (a+b)*d=a-b) :
    (rawPath a b p xs).map (fun z => 2*z) = (pathZ d p xs).map (fun z => (a+b)*z) := by
  induction xs generalizing p with
  | nil => rfl
  | cons u us ih =>
    change 2*(a*u+b*p)::(rawPath a b u us).map (fun z => 2*z) =
      ((a+b)*Z d u p)::(pathZ d u us).map (fun z => (a+b)*z)
    rw [ih]
    have h1 : (a+b)*(1+d)=2*a := by grind
    have h2 : (a+b)*(1-d)=2*b := by grind
    have he : (a+b)*Z d u p=((a+b)*(1+d))*u+((a+b)*(1-d))*p := by unfold Z; grind
    rw [he,h1,h2]
    have hhead : 2*(a*u+b*p)=2*a*u+2*b*p := by grind
    rw [hhead]

private theorem F_scale (a : K) (xs : List K) : F (xs.map (fun x => a*x))=a^4*F xs := by
  have h : S (xs.map (fun x => a*x))=a*S xs ∧ Q (xs.map (fun x => a*x))=a^2*Q xs ∧ T (xs.map (fun x => a*x))=a^3*T xs := by
    induction xs with
    | nil => simp only [S,Q,T,List.map_nil,List.sum_nil]; grind
    | cons u us ih =>
      change a*u+S (us.map (fun x => a*x))=a*(u+S us) ∧
        (a*u)^2+Q (us.map (fun x => a*x))=a^2*(u^2+Q us) ∧
        (a*u)^3+T (us.map (fun x => a*x))=a^3*(u^3+T us)
      grind
  unfold F
  rw [h.1,h.2.1,h.2.2]
  grind

private theorem raw_path_nn (a b p : K) (xs : List K) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hp : 0 ≤ p) (hxs : NN xs) : NN (rawPath a b p xs) := by
  induction xs generalizing p with
  | nil => intro x hx; simp [rawPath] at hx
  | cons u us ih =>
    have hu := hxs u (by simp)
    have ht := ih u hu (fun v hv => hxs v (by simp [hv]))
    have h1 := nn ha hu
    have h2 := nn hb hp
    intro x hx
    change x ∈ (a*u+b*p)::rawPath a b u us at hx
    rcases List.mem_cons.mp hx with he|he
    · rw [he]; grind
    · exact ht x he

private theorem filter_F (a b : K) : F [a,b]=a*b*(a-b)^2 := by
  rw [←pairF_eq]
  simp only [pairF,List.map_cons,List.map_nil,List.sum_cons,List.sum_nil]
  grind

theorem cyclic_original (a b : K) (xs : List K) (ha : 0 ≤ a) (hb : 0 ≤ b) (hxs : NN xs) :
    pairF (convolution a b xs) ≥ 4*pairF [a,b]*pairF xs := by
  rw [pairF_eq,pairF_eq,pairF_eq,filter_F]
  by_cases hs0 : a+b=0
  · have hn := F_nn _ (raw_path_nn a b (lastOr 0 xs) xs ha hb (last_nn 0 xs (by grind) hxs) hxs)
    change 0 ≤ F (convolution a b xs) at hn
    have ha0 : a=0 := by grind
    have hb0 : b=0 := by grind
    rw [ha0,hb0] at hn ⊢
    grind
  · let s := a+b
    let d := (a-b)/s
    have hs : 0 < s := by dsimp [s]; grind
    have hi := Field.mul_inv_cancel hs0
    have hd : s*d=a-b := by dsimp [s,d]; grind
    have h1 : s*(1+d)=2*a := by grind
    have h2 : s*(1-d)=2*b := by grind
    have hdl : -1 ≤ d := by
      have h : 0 ≤ s*(1+d) := by grind
      rcases OrderedRing.mul_nonneg_iff.mp h with h|h <;> grind
    have hdh : d ≤ 1 := by
      have h : 0 ≤ s*(1-d) := by grind
      rcases OrderedRing.mul_nonneg_iff.mp h with h|h <;> grind
    have h := normalized_original d xs hdl hdh hxs
    have hh := congrArg F (scaled_path a b d (lastOr 0 xs) xs hd)
    rw [F_scale,F_scale] at hh
    change (2:K)^4*F (convolution a b xs)=s^4*F (cyclicZ d xs) at hh
    have hmul := OrderedRing.mul_le_mul_of_nonneg_left h (by have h := sq (s^2); grind : 0 ≤ s^4)
    have hd2 : s^2*d^2=(a-b)^2 := by have h := congrArg (fun x : K => x^2) hd; grind
    have hq : s^2*(1-d^2)=4*a*b := by dsimp [s] at hd2 ⊢; grind
    have he : s^4*(16*d^2*(1-d^2)*F xs)=16*(s^2*d^2)*(s^2*(1-d^2))*F xs := by grind
    rw [he,hd2,hq,←hh] at hmul
    grind

-- Four explicit entries, so sharpness has no limiting or analytic premise.
theorem alternating_witness (d : K) :
    pairF [1+d,1-d]=4*d^2*(1-d^2) ∧
    pairF [1+d,1-d,1+d,1-d]=16*d^2*(1-d^2) ∧
    pairF (convolution (1+d) (1-d) [1+d,1-d,1+d,1-d])=256*d^4*(1-d^4) := by
  simp only [pairF,convolution,rawPath,lastOr,List.map_cons,List.map_nil,List.sum_cons,List.sum_nil]
  grind

theorem sharp_four (c : K) (hc : 4 < c) : ∃ (a b : K) (xs : List K),
    0 ≤ a ∧ 0 ≤ b ∧ xs.length=4 ∧ NN xs ∧
    0 < pairF [a,b]*pairF xs ∧
    pairF (convolution a b xs) < c*pairF [a,b]*pairF xs := by
  let d := (c-4)/(c+4)
  have hs : 0 < c+4 := by grind
  have hn : c+4 ≠ 0 := by grind
  have hi := Field.mul_inv_cancel hn
  have he : (c+4)*d=c-4 := by dsimp [d]; grind
  have hp : 0 < d := by
    have hh : 0 < (c+4)*d := by grind
    rcases OrderedRing.mul_pos_iff.mp hh with h|h <;> grind
  have hd : d < 1 := by
    have hh : 0 < (c+4)*(1-d) := by grind
    rcases OrderedRing.mul_pos_iff.mp hh with h|h <;> grind
  have hd2 : 0 < d^2 := sqp (by grind)
  have hq : 0 < 1-d^2 := by
    have hh := pp (by grind : 0 < 1-d) (by grind : 0 < 1+d)
    grind
  have hsmall : d^2 < d := by
    have hh := pp hp (by grind : 0 < 1-d)
    grind
  have hgap : 0 < c*(1-d^2)-4*(1+d^2) := by
    have hh := pp hs (by grind : 0 < d-d^2)
    grind
  refine ⟨1+d,1-d,[1+d,1-d,1+d,1-d],by grind,by grind,rfl,?_,?_,?_⟩
  · intro u hu
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hu
    rcases hu with h|h|h|h <;> rw [h] <;> grind
  · have hh := alternating_witness d
    rw [hh.1,hh.2.1]
    have hp1 := pp (by grind : 0 < (4:K)) (pp hd2 hq)
    have hp2 := pp (by grind : 0 < (16:K)) (pp hd2 hq)
    exact pp (by grind) (by grind)
  · have hh := alternating_witness d
    rw [hh.1,hh.2.1,hh.2.2]
    have hpos := pp (pp (by grind : 0 < (64:K)) (pp hd2 hd2)) (pp hq hgap)
    grind

#print axioms alternating_witness
#print axioms sharp_four
#print axioms determinant
#print axioms local_bound
#print axioms cyclic_energy
#print axioms cyclic_fixed_filter
#print axioms cyclic_small_filter
#print axioms pairF_eq
#print axioms cyclic_original
end CyclicStrongA22
