import Std

/-! Abstract signed block certificates over integer-valued finite-state
transfer operators. No real-number approximation, division, or spectral
assumption is needed. Literal row sums are included to discharge the
monotonicity and nonnegative homogeneity hypotheses. -/
namespace TwoArrivalCertificate21

abbrev Score (S : Type) := S → Int

def LEq {S : Type} (f g : Score S) : Prop := ∀ s, f s ≤ g s

def scale {S : Type} (a : Int) (f : Score S) : Score S := fun s => a * f s

def lift {S P : Type} (π : S → P) (f : Score P) : Score S := fun s => f (π s)

def Mono {S R : Type} (T : Score S → Score R) : Prop :=
  ∀ {f g}, LEq f g → LEq (T f) (T g)

def Hom {S R : Type} (T : Score S → Score R) : Prop :=
  ∀ a, 0 ≤ a → ∀ f, T (scale a f) = scale a (T f)

 theorem leq_trans {S : Type} {f g h : Score S}
    (a : LEq f g) (b : LEq g h) : LEq f h := fun s => Int.le_trans (a s) (b s)

 theorem scale_mono {S : Type} {a : Int} {f g : Score S}
    (ha : 0 ≤ a) (h : LEq f g) : LEq (scale a f) (scale a g) :=
  fun s => Int.mul_le_mul_of_nonneg_left (h s) ha

 theorem scale_scale {S : Type} (a b : Int) (f : Score S) :
    scale a (scale b f) = scale (a*b) f := by
  funext s
  simp [scale, Int.mul_assoc]

 theorem scale_comm {S : Type} (a b : Int) (f : Score S) :
    scale a (scale b f) = scale b (scale a f) := by
  rw [scale_scale, scale_scale, Int.mul_comm a b]

-- A row is the list of successful successors, repeated once per preference
-- leading to that successor. Failure terms are simply absent.
def rowSum {S : Type} (row : List S) (f : Score S) : Int := (row.map f).sum

def rowOp {S R : Type} (rows : R → List S) (f : Score S) : Score R :=
  fun r => rowSum (rows r) f

 theorem rowSum_mono {S : Type} {f g : Score S} (h : LEq f g) (row : List S) :
    rowSum row f ≤ rowSum row g := by
  induction row with
  | nil => simp [rowSum]
  | cons s row ih =>
    simp only [rowSum, List.map_cons, List.sum_cons] at *
    exact Int.add_le_add (h s) ih

 theorem rowSum_scale {S : Type} (a : Int) (f : Score S) (row : List S) :
    rowSum row (scale a f) = a * rowSum row f := by
  induction row with
  | nil => simp [rowSum]
  | cons s row ih =>
    simp only [rowSum, List.map_cons, List.sum_cons] at *
    rw [ih, Int.mul_add]
    rfl

 theorem rowOp_mono {S R : Type} (rows : R → List S) : Mono (rowOp rows) :=
  fun h r => rowSum_mono h (rows r)

 theorem rowOp_hom {S R : Type} (rows : R → List S) : Hom (rowOp rows) := by
  intro a _ f
  funext r
  exact rowSum_scale a f (rows r)

-- Iteration uses a new transfer on the left.
def iter {S : Type} (T : Score S → Score S) : Nat → Score S → Score S
  | 0, f => f
  | k+1, f => T (iter T k f)

 theorem iter_add {S : Type} (T : Score S → Score S) (h k : Nat) (f : Score S) :
    iter T (h+k) f = iter T k (iter T h f) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    change T (iter T (h+k) f) = T (iter T k (iter T h f))
    rw [ih]

 theorem iter_mono {S : Type} {T : Score S → Score S} (hm : Mono T) (k : Nat) :
    Mono (iter T k) := by
  induction k with
  | zero => intro f g h; exact h
  | succ k ih => intro f g h; exact hm (ih h)

 theorem iter_hom {S : Type} {T : Score S → Score S} (hh : Hom T) (k : Nat) :
    Hom (iter T k) := by
  intro a ha f
  induction k with
  | zero => rfl
  | succ k ih => simp only [iter, ih, hh a ha]

-- A robust row min is sound for every literal lift and attained in each fiber.
def Robust {S P : Type} (π : S → P) (T : Score S → Score S)
    (M : Score P → Score P) : Prop :=
  ∀ f, LEq (lift π (M f)) (T (lift π f)) ∧
    ∀ p, ∃ s, π s = p ∧ T (lift π f) s = M f p

 theorem two_step_dominates {S P : Type} (π : S → P) (T : Score S → Score S)
    (M1 M2 : Score P → Score P) (hm : Mono T)
    (h1 : Robust π T M1) (h2 : Robust π (fun f => T (T f)) M2)
    (f : Score P) : LEq (M1 (M1 f)) (M2 f) := by
  intro p
  obtain ⟨s, hs, he⟩ := (h2 f).2 p
  have h := leq_trans (h1 (M1 f)).1 (hm (h1 f).1) s
  change M1 (M1 f) (π s) ≤ T (T (lift π f)) s at h
  change T (T (lift π f)) s = M2 f p at he
  rw [hs, he] at h
  exact h

-- A rational rate a/b is checked by exact cross multiplication on signed
-- values (no sign assumptions on v). The same proof covers either sign.
 theorem rate_iter {S : Type} {T : Score S → Score S} (hm : Mono T) (hh : Hom T)
    (a b : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) (v : Score S)
    (hr : LEq (scale a v) (scale b (T v))) (k : Nat) :
    LEq (scale (a^k) v) (scale (b^k) (iter T k v)) := by
  induction k with
  | zero => intro s; simp [scale, iter]
  | succ k ih =>
    have ht := hm ih
    rw [hh _ (Int.pow_nonneg ha), hh _ (Int.pow_nonneg hb)] at ht
    have hs := scale_mono (Int.pow_nonneg (m:=k) ha) hr
    rw [scale_scale, scale_scale] at hs
    have hx := scale_mono hb ht
    rw [scale_scale, scale_scale] at hx
    rw [Int.mul_comm b (a^k), Int.mul_comm b (b^k)] at hx
    have hc := leq_trans hs hx
    simpa only [Int.pow_succ, iter] using hc

-- An integer-scaled iterate and a rate witness imply all future block
-- inequalities. E can be a prefix row sum, including an odd extra arrival.
 theorem anchor_iter {S R : Type} {T : Score S → Score S} {E : Score S → Score R}
    (hm : Mono T) (hh : Hom T) (em : Mono E) (eh : Hom E)
    (a b P : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) (hp : 0 ≤ P)
    (v c : Score S) (e : Score R) (h k : Nat)
    (hs : LEq (scale P v) (iter T h c))
    (hr : LEq (scale a v) (scale b (T v))) (he : LEq e (E v)) :
    LEq (scale (P*a^k) e) (scale (b^k) (E (iter T (h+k) c))) := by
  have hrate := rate_iter hm hh a b ha hb v hr k
  have hrateP := scale_mono hp hrate
  rw [scale_scale, scale_scale] at hrateP
  have ht := iter_mono hm k hs
  rw [iter_hom hh k P hp v, ← iter_add] at ht
  have ht' := scale_mono (Int.pow_nonneg (m:=k) hb) ht
  rw [scale_scale, Int.mul_comm (b^k) P] at ht'
  have hfull := leq_trans hrateP ht'
  have hE := em hfull
  rw [eh _ (Int.mul_nonneg hp (Int.pow_nonneg ha)), eh _ (Int.pow_nonneg hb)] at hE
  exact leq_trans (scale_mono (Int.mul_nonneg hp (Int.pow_nonneg ha)) he) hE

-- The two geometric envelopes need not be exact Perron eigenvectors.
-- At a common starting length, strict anchor and weakly separated rational
-- rates imply strict separation at every subsequent step of that stride.
 theorem rational_tail (L U dL dU a b c d k : Nat)
    (hb : 0 < b) (hc : 0 < c)
    (hanchor : U*dL < L*dU) (hrate : c*b ≤ a*d) :
    (U*c^k)*(dL*b^k) < (L*a^k)*(dU*d^k) := by
  have hpow : (c*b)^k ≤ (a*d)^k := Nat.pow_le_pow_left hrate k
  have hpos : 0 < (c*b)^k := Nat.pow_pos (Nat.mul_pos hc hb)
  have hfirst := Nat.mul_lt_mul_of_pos_right hanchor hpos
  have hsecond := Nat.mul_le_mul (Nat.le_refl (L*dU)) hpow
  have h := Nat.lt_of_lt_of_le hfirst hsecond
  simpa only [Nat.mul_pow, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h

-- Integer geometry for the correction when the oldest hidden car is beyond
-- the first hole. For the two-hole case the max product is attained at
-- offsets b=u+1,c=u; if c>b then the presence of c forces b<=u.
 theorem tail_product_upper (a b c u : Nat)
    (hb : b ≤ u+1) (hcase : c ≤ b → c ≤ u) (hcase2 : b < c → b ≤ u) :
    (b-a)*(min b c-a) ≤ (u+1-a)*(u-a) := by
  by_cases h : c ≤ b
  · rw [Nat.min_eq_right h]
    exact Nat.mul_le_mul (Nat.sub_le_sub_right hb a) (Nat.sub_le_sub_right (hcase h) a)
  · have hh : b < c := by omega
    rw [Nat.min_eq_left (Nat.le_of_lt hh)]
    exact Nat.mul_le_mul (Nat.sub_le_sub_right hb a) (Nat.sub_le_sub_right (hcase2 hh) a)

 theorem tail_product_lower (a b c : Nat) (hab : a < b) (hac : a < c) :
    1 ≤ (b-a)*(min b c-a) := by
  have h1 : 1 ≤ b-a := by omega
  have h2 : 1 ≤ min b c-a := by omega
  simpa using Nat.mul_le_mul h1 h2

 theorem one_hole_product_min (G a c : Nat) (h : a < c) :
    G-a ≤ (G-a)*(c-a) := by
  have h1 : 1 ≤ c-a := by omega
  simpa using Nat.mul_le_mul (Nat.le_refl (G-a)) h1

 theorem tail_product_max_attained (a u : Nat) :
    (u+1-a)*(min (u+1) u-a) = (u+1-a)*(u-a) := by
  simp [Nat.min_eq_right (Nat.le_succ u)]

-- Directed rounded projected iterates are valid literal lower bounds in
-- signed order. Products of positive normalizers are carried exactly.
def normProd (d : Nat → Int) : Nat → Int
  | 0 => 1
  | k+1 => normProd d k * d k

theorem normProd_nonneg (d : Nat → Int) (hd : ∀ i, 0 ≤ d i) (h : Nat) :
    0 ≤ normProd d h := by
  induction h with
  | zero => simp [normProd]
  | succ h ih => exact Int.mul_nonneg ih (hd h)

theorem projected_iter_bound {S P : Type} (π : S → P)
    (T : Score S → Score S) (M : Score P → Score P)
    (hm : Mono T) (hh : Hom T) (hr : Robust π T M)
    (v : Nat → Score P) (d : Nat → Int) (hd : ∀ i, 0 ≤ d i)
    (hround : ∀ h, LEq (scale (d h) (v (h+1))) (M (v h))) (h : Nat) :
    LEq (scale (normProd d h) (lift π (v h))) (iter T h (lift π (v 0))) := by
  induction h with
  | zero => intro s; simp [normProd,scale,iter]
  | succ h ih =>
    have ht := hm ih
    rw [hh _ (normProd_nonneg d hd h)] at ht
    have hb : LEq (scale (d h) (lift π (v (h+1)))) (T (lift π (v h))) :=
      fun s => Int.le_trans (hround h (π s)) ((hr (v h)).1 s)
    have hb' := scale_mono (normProd_nonneg d hd h) hb
    rw [scale_scale] at hb'
    exact leq_trans hb' ht

theorem block_stride_two {S : Type} (T : Score S → Score S) (h : Nat) (v : Score S) :
    iter (fun f => T (T f)) h v = iter T (2*h) v := by
  induction h with
  | zero => rfl
  | succ h ih =>
    rw [show 2*(h+1) = 2*h+2 by omega]
    change T (T (iter (fun f => T (T f)) h v)) = T (T (iter T (2*h) v))
    rw [ih]

theorem compare_integer_counts (lo hi a b c d : Nat)
    (hl : a ≤ b*lo) (hu : d*hi ≤ c)
    (hs : c*b < a*d) : hi < lo := by
  by_cases hh : lo ≤ hi
  · exfalso
    have h1 := Nat.mul_le_mul_right d hl
    have h2 := Nat.mul_le_mul_left b (Nat.mul_le_mul_left d hh)
    have h3 := Nat.mul_le_mul_left b hu
    have h12 : a*d ≤ b*(d*hi) := by
      have h1' : a*d ≤ b*(d*lo) := by simpa only [Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using h1
      exact Nat.le_trans h1' h2
    have h123 : a*d ≤ c*b := by
      have h := Nat.le_trans h12 h3
      simpa only [Nat.mul_comm] using h
    omega
  · omega

-- Separate parity witnesses plus the finite bridge cover every length.
theorem parity_cover (L U : Nat → Nat) (start e o : Nat)
    (he : e % 2 = 0) (ho : o % 2 = 1)
    (hE : ∀ k, U (e+2*k) < L (e+2*k))
    (hO : ∀ k, U (o+2*k) < L (o+2*k))
    (hfinite : ∀ m, start ≤ m → m < max e o → U m < L m)
    (m : Nat) (hm : start ≤ m) : U m < L m := by
  by_cases h : m < max e o
  · exact hfinite m hm h
  · by_cases hp : m % 2 = 0
    · have hme : m = e+2*((m-e)/2) := by omega
      rw [hme]
      exact hE _
    · have hmo : m = o+2*((m-o)/2) := by omega
      rw [hmo]
      exact hO _

-- The dense positional demand is a maximum of insertion-closed demands.
-- At most one newly inserted site can supply a newly exact position.
def survivingDemand (r i : Nat) : Nat := r - (if i < r then 1 else 0)

theorem survivingDemand_mono (r s i : Nat) (h : r ≤ s) :
    survivingDemand r i ≤ survivingDemand s i := by
  unfold survivingDemand
  split <;> split <;> omega

theorem insertion_closed_max (k1 k2 l1 l2 i : Nat)
    (h1 : survivingDemand l1 i ≤ k1) (h2 : survivingDemand l2 i ≤ k2) :
    survivingDemand (max l1 l2) i ≤ max k1 k2 := by
  by_cases h : l1 ≤ l2
  · rw [Nat.max_eq_right h]
    exact Nat.le_trans h2 (Nat.le_max_right _ _)
  · rw [Nat.max_eq_left (by omega)]
    exact Nat.le_trans h1 (Nat.le_max_left _ _)

theorem insertion_closed_cap (k l b i : Nat)
    (h : survivingDemand l i ≤ k) (hi : i ≤ b) :
    survivingDemand (min (b+1) l) i ≤ min b k := by
  apply Nat.le_min.mpr
  constructor
  · have hh := Nat.min_le_left (b+1) l
    unfold survivingDemand
    split <;> omega
  · exact Nat.le_trans (survivingDemand_mono _ _ _ (Nat.min_le_right _ _)) h

end TwoArrivalCertificate21

#print axioms TwoArrivalCertificate21.two_step_dominates
#print axioms TwoArrivalCertificate21.rowOp_mono
#print axioms TwoArrivalCertificate21.rowOp_hom
#print axioms TwoArrivalCertificate21.anchor_iter
#print axioms TwoArrivalCertificate21.rational_tail
#print axioms TwoArrivalCertificate21.tail_product_upper
#print axioms TwoArrivalCertificate21.tail_product_lower
#print axioms TwoArrivalCertificate21.one_hole_product_min
#print axioms TwoArrivalCertificate21.tail_product_max_attained

#print axioms TwoArrivalCertificate21.projected_iter_bound
#print axioms TwoArrivalCertificate21.block_stride_two
#print axioms TwoArrivalCertificate21.compare_integer_counts
#print axioms TwoArrivalCertificate21.parity_cover
#print axioms TwoArrivalCertificate21.insertion_closed_max
#print axioms TwoArrivalCertificate21.insertion_closed_cap

namespace TwoArrivalQuadratic21

def quad (A B C x : Int) : Int := A*x*x+B*x+C

theorem quad_diff (A B C x y : Int) :
    quad A B C x - quad A B C y = (x-y)*(A*(x+y)+B) := by
  unfold quad
  grind

theorem concave_endpoint (A B C lo hi x : Int)
    (hA : A ≤ 0) (hlo : lo ≤ x) (hhi : x ≤ hi) :
    min (quad A B C lo) (quad A B C hi) ≤ quad A B C x := by
  by_cases h : 0 ≤ A*(x+lo)+B
  · have hp := Int.mul_nonneg (Int.sub_nonneg.mpr hlo) h
    rw [← quad_diff A B C x lo] at hp
    have hl := Int.le_of_sub_nonneg hp
    exact Int.le_trans (Int.min_le_left _ _) hl
  · have hs : A*(hi+x) ≤ A*(x+lo) := Int.mul_le_mul_of_nonpos_left hA (by omega)
    have ht : A*(hi+x)+B ≤ 0 := by omega
    have hp := Int.mul_nonpos_of_nonneg_of_nonpos (Int.sub_nonneg.mpr hhi) ht
    rw [← quad_diff A B C hi x] at hp
    have hh := Int.le_of_sub_nonpos hp
    exact Int.le_trans (Int.min_le_right _ _) hh

def clip (lo hi x : Int) : Int := max lo (min hi x)

theorem clip_in (lo hi x : Int) (h : lo ≤ hi) :
    lo ≤ clip lo hi x ∧ clip lo hi x ≤ hi := by
  unfold clip
  omega

theorem convex_vertex (A B C lo hi x : Int)
    (hA : 0 < A) (hlo : lo ≤ x) (hhi : x ≤ hi) :
    let v := (-B)/(2*A)
    min (quad A B C (clip lo hi v)) (quad A B C (clip lo hi (v+1))) ≤ quad A B C x := by
  dsimp only
  let v := (-B)/(2*A)
  change min (quad A B C (clip lo hi v)) (quad A B C (clip lo hi (v+1))) ≤ quad A B C x
  have h2A : 0 < 2*A := by omega
  have hv : v*(2*A) ≤ -B := Int.ediv_mul_le _ (by omega)
  have hv' : -B < (v+1)*(2*A) := (Int.ediv_lt_iff_lt_mul h2A).mp (by change v < v+1; omega)
  have hleft : A*(v+v)+B ≤ 0 := by grind
  have hright : 0 ≤ A*((v+1)+(v+1))+B := by grind
  by_cases hx : x ≤ v
  · let z := clip lo hi v
    have hzx : x ≤ z := by dsimp [z,clip]; omega
    have hzv : z ≤ v := by dsimp [z,clip]; omega
    have hcoef : A*(z+x) ≤ A*(v+v) := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
    have hsign : A*(z+x)+B ≤ 0 := by omega
    have hp := Int.mul_nonpos_of_nonneg_of_nonpos (Int.sub_nonneg.mpr hzx) hsign
    rw [← quad_diff A B C z x] at hp
    exact Int.le_trans (Int.min_le_left _ _) (Int.le_of_sub_nonpos hp)
  · let z := clip lo hi (v+1)
    have hxz : z ≤ x := by dsimp [z,clip]; omega
    have hvz : v+1 ≤ z := by dsimp [z,clip]; omega
    have hcoef : A*((v+1)+(v+1)) ≤ A*(x+z) := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
    have hsign : 0 ≤ A*(x+z)+B := by omega
    have hp := Int.mul_nonneg (Int.sub_nonneg.mpr hxz) hsign
    rw [← quad_diff A B C x z] at hp
    exact Int.le_trans (Int.min_le_right _ _) (Int.le_of_sub_nonneg hp)

end TwoArrivalQuadratic21
#print axioms TwoArrivalQuadratic21.concave_endpoint
#print axioms TwoArrivalQuadratic21.clip_in
#print axioms TwoArrivalQuadratic21.convex_vertex
