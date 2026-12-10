import Std
open Lean.Grind Std
namespace WeightedFour50
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false

section Scalar
variable {R : Type u} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- Cross multiplication, with explicit strictly positive denominators.
theorem div_le_cross (a b d : R) (hd : 0 < d) : a/d ≤ b ↔ a ≤ b*d := by
  rw [← Field.IsOrdered.mul_le_mul_iff_of_pos_right hd, Field.div_mul_cancel (Preorder.ne_of_gt hd)]

theorem le_div_cross (a b d : R) (hd : 0 < d) : a ≤ b/d ↔ a*d ≤ b := by
  rw [← Field.IsOrdered.mul_le_mul_iff_of_pos_right hd, Field.div_mul_cancel (Preorder.ne_of_gt hd)]

theorem div_nonneg' {a d : R} (ha : 0 ≤ a) (hd : 0 < d) : 0 ≤ a/d := by
  apply (le_div_cross 0 a d hd).2
  simpa [Semiring.zero_mul] using ha

def rad (L t : R) : R := 2*t/(2*L-t)

theorem rad_posden (L t : R) (hL : 0 < L) (ht : t ≤ L) : 0 < 2*L-t := by grind

theorem rad_times (L t : R) (hL : 0 < L) (ht : t ≤ L) : rad L t * (2*L-t) = 2*t := by
  unfold rad
  exact Field.div_mul_cancel (Preorder.ne_of_gt (rad_posden L t hL ht))

theorem rad_nonneg (L t : R) (hL : 0 < L) (ht : 0≤t) (htL : t≤L) : 0≤rad L t := by
  apply div_nonneg' (by grind) (rad_posden L t hL htL)

theorem rad_lower (L t : R) (hL : 0<L) (ht : 0≤t) (htL : t≤L) : t/L ≤ rad L t := by
  have hd := rad_posden L t hL htL
  have h := rad_times L t hL htL
  have ht2 : 0≤t*t := OrderedRing.mul_nonneg ht ht
  have h2 : (2*t)*L = t*(2*L-t)+t*t := by grind
  apply (le_div_cross (t/L) (2*t) (2*L-t) hd).2
  apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right hL).1
  rw [Semiring.mul_assoc, CommSemiring.mul_comm (2*L-t) L, ← Semiring.mul_assoc, Field.div_mul_cancel (Preorder.ne_of_gt hL)]
  grind

theorem rad_le_self (L t : R) (hL : 0<L) (ht : 0≤t) (htL : t≤L) (hden : 2≤2*L-t) : rad L t≤t := by
  apply (div_le_cross (2*t) t (2*L-t) (rad_posden L t hL htL)).2
  have h := OrderedRing.mul_le_mul_of_nonneg_left hden ht
  grind

theorem rad_zero (L : R) : rad L 0 = 0 := by
  unfold rad
  rw [Semiring.mul_zero,Field.div_eq_mul_inv,Semiring.zero_mul]

-- Algebraic supermultiplicativity of the radius: (1+R(a))(1+R(b)) ≤ 1+R(a+b).
theorem rad_parallel (L a b : R) (hL : 0<L) (ha : 0≤a) (hb : 0≤b) (hab : a+b≤L) :
    rad L a + rad L b + rad L a * rad L b ≤ rad L (a+b) := by
  have haL : a≤L := by grind
  have hbL : b≤L := by grind
  have hda := rad_posden L a hL haL
  have hdb := rad_posden L b hL hbL
  have hdc := rad_posden L (a+b) hL hab
  have hden := OrderedRing.mul_pos (OrderedRing.mul_pos hda hdb) hdc
  have ha' := rad_times L a hL haL
  have hb' := rad_times L b hL hbL
  have hc' := rad_times L (a+b) hL hab
  have hnon : 0≤2*a*b*(a+b) := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg (by grind) hb) (by grind)
  have he : (rad L (a+b) - (rad L a+rad L b+rad L a*rad L b))*((2*L-a)*(2*L-b)*(2*L-(a+b))) = 2*a*b*(a+b) := by
    grind
  apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right hden).1
  have he' : (rad L (a+b) - (rad L a+rad L b+rad L a*rad L b))*((2*L-a)*(2*L-b)*(2*L-(a+b))) =
      rad L (a+b)*((2*L-a)*(2*L-b)*(2*L-(a+b))) - (rad L a+rad L b+rad L a*rad L b)*((2*L-a)*(2*L-b)*(2*L-(a+b))) := by grind
  rw [he'] at he
  grind

-- The total magnitude is at most min(d,2)+R(lambda-d).
-- For Lambda≤2, take L=2 and U=Lambda. For Lambda≥2, L=Lambda and U=4*Lambda/(Lambda+2).
theorem rad_small_cap (M t d u : R) (hM : 0<M) (hM2 : M≤2) (ht : t≤M) (hd : 0≤d) (hdt : d≤t) (hu : 0≤u) (hud : u≤d) :
    u + rad 2 (t-d) ≤ t ∧ u + rad 2 (t-d) ≤ M := by
  have h : rad (2:R) (t-d)≤t-d := rad_le_self _ _ (by grind) (by grind) (by grind) (by grind)
  exact ⟨by grind,by grind⟩

-- R is monotone on [0,L].
theorem rad_mono (L a b : R) (hL : 0<L) (ha : 0≤a) (hab : a≤b) (hb : b≤L) : rad L a≤rad L b := by
  have hda := rad_posden L a hL (by grind)
  have hdb := rad_posden L b hL hb
  have ha' := rad_times L a hL (by grind)
  have hb' := rad_times L b hL hb
  have hden := OrderedRing.mul_pos hda hdb
  have hnon := OrderedRing.mul_nonneg (a:=2*L) (b:=b-a) (by grind) (by grind)
  have he : (rad L b-rad L a)*((2*L-a)*(2*L-b)) = 2*L*(b-a)*2 := by grind
  have he' : (rad L b-rad L a)*((2*L-a)*(2*L-b)) = rad L b*((2*L-a)*(2*L-b))-rad L a*((2*L-a)*(2*L-b)) := by grind
  rw [he'] at he
  have hh : 0≤2*L*(b-a)*2 := OrderedRing.mul_nonneg hnon (by grind)
  apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right hden).1
  grind

-- Convexity endpoint shortcut, in algebraic form: for 0≤d≤2,
-- d+R(M-d) is bounded by the maximum of its values at d=0 and d=2.
-- Here R(M)=2, and the value at d=2 equals U=4M/(M+2).
theorem rad_large_cap (M t d u : R) (hM : 2≤M) (ht : t≤M) (hd : 0≤d) (hdt : d≤t) (hu : 0≤u) (hud : u≤d) (hu2 : u≤2) :
    u + rad M (t-d) ≤ t ∧ u + rad M (t-d) ≤ 4*M/(M+2) := by
  have hM0 : 0<M := by grind
  have h : rad M (t-d)≤t-d := rad_le_self _ _ hM0 (by grind) (by grind) (by grind)
  constructor
  · grind
  · have hupper : rad M (t-d)≤rad M (M-d) := rad_mono _ _ _ hM0 (by grind) (by grind) (by grind)
    by_cases h2 : 2≤d
    · have hmono : rad M (M-d)≤rad M (M-2) := rad_mono _ _ _ hM0 (by grind) (by grind) (by grind)
      have he : 2+rad M (M-2)=4*M/(M+2) := by
        have hr := rad_times M (M-2) hM0 (by grind)
        have hden : 0<M+2 := by grind
        have hleft : (2+rad M (M-2))*(M+2)=4*M := by grind
        have hright : (4*M/(M+2))*(M+2)=4*M := Field.div_mul_cancel (Preorder.ne_of_gt hden)
        apply le_antisymm
        · exact (Field.IsOrdered.mul_le_mul_iff_of_pos_right hden).1 (by rw [hleft,hright]; exact le_refl _)
        · exact (Field.IsOrdered.mul_le_mul_iff_of_pos_right hden).1 (by rw [hleft,hright]; exact le_refl _)
      grind
    · -- direct cross multiplication of d+R(M-d) ≤ U.
      have hden1 : 0<M+d := by grind
      have hden2 : 0<M+2 := by grind
      have hr := rad_times M (M-d) hM0 (by grind)
      have hu' : d+rad M (M-d) ≤ 4*M/(M+2) := by
        apply (le_div_cross _ _ _ hden2).2
        apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right hden1).1
        have hnon := OrderedRing.mul_nonneg (a:=d) (b:=2-d) hd (by grind)
        have hnon2 := OrderedRing.mul_nonneg (a:=2-d) (b:=M*(M-2)) (by grind) (OrderedRing.mul_nonneg (by grind) (by grind))
        -- difference = (2-d)*(M*(M-2)+d*(M+2))
        have hsum : 0≤(2-d)*(M*(M-2)+d*(M+2)) := by
          apply OrderedRing.mul_nonneg (by grind)
          have hA := OrderedRing.mul_nonneg (a:=M) (b:=M-2) (by grind) (by grind)
          have hB := OrderedRing.mul_nonneg (a:=d) (b:=M+2) hd (by grind)
          grind
        have he : (4*M)*(M+d)-((d+rad M (M-d))*(M+2))*(M+d) = (2-d)*(M*(M-2)+d*(M+2)) := by grind
        grind
      grind
noncomputable def scale (M : R) : R := by classical exact if M≤2 then 2 else M
noncomputable def bound (M : R) : R := by classical exact if M≤2 then M else 4*M/(M+2)

theorem scale_spec (M : R) (hM : 0<M) : 0<scale M ∧ M≤scale M ∧ 2≤scale M := by
  unfold scale
  split <;> grind

theorem bound_spec (M : R) (hM : 0<M) : 0<bound M ∧ bound M≤M ∧ (scale M+2)*bound M=4*M := by
  unfold scale bound
  by_cases hh : M≤2
  · simp [hh]; grind
  · simp [hh]
    have hden : 0<M+2 := by grind
    have hb : (4*M/(M+2))*(M+2)=4*M := Field.div_mul_cancel (Preorder.ne_of_gt hden)
    have hn : 0≤M*(M-2) := OrderedRing.mul_nonneg (by grind) (by grind)
    constructor
    · apply (Field.IsOrdered.mul_lt_mul_iff_of_pos_right hden).1
      rw [hb,Semiring.zero_mul]
      grind
    constructor
    · exact (div_le_cross _ _ _ hden).2 (by grind)
    · grind

theorem total_bound (M t d u e : R) (hM : 0<M) (ht : t≤M) (hd : 0≤d) (hdt : d≤t) (hu : 0≤u) (hud : u≤d) (hu2 : u≤2) (he : e≤rad (scale M) (t-d)) :
    u+e≤t ∧ u+e≤bound M := by
  unfold scale at he
  unfold bound
  by_cases hh : M≤2
  · simp [hh] at he ⊢
    have h := rad_small_cap M t d u hM hh ht hd hdt hu hud
    grind
  · simp [hh] at he ⊢
    have h := rad_large_cap M t d u (by grind) ht hd hdt hu hud hu2
    grind

theorem series_scalar (M Q lam x y den w : R) (hM : 0<M) (hQ : 4*M≤Q) (hlam : 0≤lam) (hlamM : lam≤M)
    (hx : 0≤x) (hy : 0≤y) (hxlam : x≤lam) (hxb : x≤bound M) (hyb : y≤bound M)
    (hden : Q-x-y≤den) (hw : 0≤w) (hmul : w*den=x*y) :
    0<den ∧ w≤rad (scale M) lam := by
  obtain ⟨hL,hML,hL2⟩ := scale_spec M hM
  obtain ⟨hU,hUM,hEq⟩ := bound_spec M hM
  have hLU : 0<scale M * bound M := OrderedRing.mul_pos hL hU
  have hden' : scale M * bound M ≤ den := by grind
  have hden0 : 0<den := by grind
  constructor
  · exact hden0
  · have hprod1 := OrderedRing.mul_le_mul_of_nonneg_left hden' hw
    have hprod2 := OrderedRing.mul_le_mul_of_nonneg_left hyb hx
    have hprod3 := OrderedRing.mul_le_mul_of_nonneg_right hxlam (Preorder.le_of_lt hU)
    have hmul' : (w*scale M)*bound M≤lam*bound M := by grind
    have hcancel := (Field.IsOrdered.mul_le_mul_iff_of_pos_right hU).1 hmul'
    have hdiv := (le_div_cross w lam (scale M) hL).2 hcancel
    exact le_trans hdiv (rad_lower _ _ hL hlam (le_trans hlamM hML))

theorem denominator_positive (M Q x y den : R) (hM : 0<M) (hQ : 4*M≤Q) (hx : x≤bound M) (hy : y≤bound M) (hd : Q-x-y≤den) : 0<den := by
  obtain ⟨hL,hML,hL2⟩ := scale_spec M hM
  obtain ⟨hU,hUM,hEq⟩ := bound_spec M hM
  have hLU : 0<scale M * bound M := OrderedRing.mul_pos hL hU
  grind

theorem root_denominator_positive (M Q x den : R) (hM : 0<M) (hQ : 4*M≤Q) (hx : x≤bound M) (hd : Q-x≤den) : 0<den := by
  obtain ⟨hU,hUM,hEq⟩ := bound_spec M hM
  grind
end Scalar

-- A field-valued norm. The intended instance is C=complex, R=real with the
-- ordinary absolute value; no analytic estimate is hidden in these axioms.
structure NormData (C : Type u) (R : Type v) [Field C] [Field R] [LE R] where
  val : C → R
  nonneg : ∀ z, 0≤val z
  zero : val 0=0
  one : val 1=1
  neg : ∀ z, val (-z)=val z
  add : ∀ z w, val (z+w)≤val z+val w
  mul : ∀ z w, val (z*w)=val z*val w

inductive Net (C : Type u) where
  | edge (v : C)
  | par (a b : Net C)
  | ser (a b : Net C)

section Network
variable {C : Type u} {R : Type v} [Field C] [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]
variable (N : NormData C R)

noncomputable def cap : Net C → R
  | .edge v => N.val v
  | .par a b => cap a+cap b
  | .ser a b => by classical exact if cap a≤cap b then cap a else cap b

def direct : Net C → R
  | .edge v => N.val v
  | .par a b => direct a+direct b
  | .ser _ _ => 0

theorem cap_ser (a b : Net C) : cap N (.ser a b)= @ite R (cap N a≤cap N b) (Classical.propDecidable _) (cap N a) (cap N b) := by classical rfl

theorem cap_direct (H : Net C) : 0≤direct N H ∧ direct N H≤cap N H := by
  induction H with
  | edge v => simp [direct,cap,N.nonneg]
  | par a b ha hb => simp only [direct,cap]; grind
  | ser a b ha hb => rw [cap_ser]; simp [direct]; split <;> grind

inductive Valid (M : R) : Net C → Prop
  | edge (v : C) : N.val (1+v)≤1 → N.val v≤M → Valid M (.edge v)
  | par (a b : Net C) : Valid M a → Valid M b → cap N a+cap N b≤M → Valid M (.par a b)
  | ser (a b : Net C) : Valid M a → Valid M b → Valid M (.ser a b)

theorem valid_cap {M : R} {H : Net C} (h : Valid N M H) : cap N H≤M := by
  induction h with
  | edge v h₁ h₂ => exact h₂
  | par a b ha hb hc => exact hc
  | ser a b ha hb ia ib => rw [cap_ser]; split <;> assumption

-- A and B are the fixed equal- and distinct-terminal-colour polynomials.
-- These recursions are polynomial identities, including at noninteger q.
def ab (q : C) : Net C → C×C
  | .edge v => (1+v,1)
  | .par a b => ((ab q a).1*(ab q b).1,(ab q a).2*(ab q b).2)
  | .ser a b => ((ab q a).1*(ab q b).1+(q-1)*(ab q a).2*(ab q b).2,
                 (ab q a).1*(ab q b).2+(ab q a).2*(ab q b).1+(q-2)*(ab q a).2*(ab q b).2)

def eff (q : C) (H : Net C) : C := (ab q H).1/(ab q H).2-1

def zval (q : C) (H : Net C) : C := q*(ab q H).1+q*(q-1)*(ab q H).2

theorem eff_reconstruct (q : C) (H : Net C) (hB : (ab q H).2≠0) : (ab q H).1=(1+eff q H)*(ab q H).2 := by
  unfold eff
  have h := Field.div_mul_cancel (x:=(ab q H).1) hB
  grind

theorem eff_unique (q : C) (H : Net C) (hB : (ab q H).2≠0) (v : C) (h : (ab q H).1=(1+v)*(ab q H).2) : eff q H=v := by
  have he := eff_reconstruct q H hB
  have hi := Field.mul_inv_cancel hB
  grind

theorem edge_eff (q v : C) : (ab q (.edge v)).2≠0 ∧ eff q (.edge v)=v := by
  have h : (ab q (.edge v)).2≠0 := by simp [ab]; exact Ne.symm Field.zero_ne_one
  exact ⟨h,eff_unique q _ h v (by simp [ab,Semiring.mul_one])⟩

theorem mul_ne_zero' (a b : C) (ha : a≠0) (hb : b≠0) : a*b≠0 := by
  intro h; exact (Field.of_mul_eq_zero h).elim ha hb

theorem par_eff (q : C) (a b : Net C) (ha : (ab q a).2≠0) (hb : (ab q b).2≠0) :
    (ab q (.par a b)).2≠0 ∧ eff q (.par a b)=eff q a+eff q b+eff q a*eff q b := by
  have h : (ab q (.par a b)).2≠0 := mul_ne_zero' _ _ ha hb
  have hA := eff_reconstruct q a ha
  have hB := eff_reconstruct q b hb
  refine ⟨h,eff_unique q _ h _ ?_⟩
  simp only [ab]
  rw [hA,hB]
  grind

theorem ser_eff (q : C) (a b : Net C) (ha : (ab q a).2≠0) (hb : (ab q b).2≠0) (hd : q+eff q a+eff q b≠0) :
    (ab q (.ser a b)).2≠0 ∧ eff q (.ser a b)*(q+eff q a+eff q b)=eff q a*eff q b := by
  have hA := eff_reconstruct q a ha
  have hB := eff_reconstruct q b hb
  have hbb : (ab q (.ser a b)).2=(ab q a).2*(ab q b).2*(q+eff q a+eff q b) := by
    simp only [ab]
    rw [hA,hB]
    grind
  have haa : (ab q (.ser a b)).1=(ab q a).2*(ab q b).2*(q+eff q a+eff q b+eff q a*eff q b) := by
    simp only [ab]
    rw [hA,hB]
    grind
  have hh : (ab q (.ser a b)).2≠0 := by rw [hbb]; exact mul_ne_zero' _ _ (mul_ne_zero' _ _ ha hb) hd
  have he := eff_reconstruct q (.ser a b) hh
  have hmul := Field.mul_inv_cancel (mul_ne_zero' _ _ ha hb)
  exact ⟨hh,by grind⟩

theorem norm_subone (u : C) (h : N.val (1+u)≤1) : N.val u≤2 := by
  have he : u=(1+u)+(-1) := by grind
  have h' := N.add (1+u) (-1)
  rw [←he,N.neg,N.one] at h'
  grind

theorem norm_nonzero (z : C) (h : 0<N.val z) : z≠0 := by
  intro hz; rw [hz,N.zero] at h; exact Preorder.lt_irrefl _ h

theorem norm_den_series (q x y : C) : N.val q-N.val x-N.val y≤N.val (q+x+y) := by
  have h := N.add ((q+x+y)+(-x)) (-y)
  have h' := N.add (q+x+y) (-x)
  have he : (q+x+y)+(-x)+(-y)=q := by grind
  rw [he,N.neg] at h
  rw [N.neg] at h'
  grind

theorem norm_den_root (q x : C) : N.val q-N.val x≤N.val (q+x) := by
  have h := N.add (q+x) (-x)
  have he : q+x+(-x)=q := by grind
  rw [he,N.neg] at h
  grind

-- Direct terminal edge capacity is separated from capacity carried by series branches.
def Good (M : R) (q : C) (H : Net C) : Prop :=
  (ab q H).2≠0 ∧ ∃ u e : C,
    eff q H=u+e ∧ N.val (1+u)≤1 ∧ N.val u≤direct N H ∧
    N.val e≤rad (scale M) (cap N H-direct N H)

theorem good_bound (M : R) (q : C) (H : Net C) (hM : 0<M) (hc : cap N H≤M) (h : Good N M q H) :
    N.val (eff q H)≤cap N H ∧ N.val (eff q H)≤bound M := by
  obtain ⟨hb,u,e,he,hu,hud,her⟩ := h
  obtain ⟨hd,hdt⟩ := cap_direct N H
  have htotal := total_bound M (cap N H) (direct N H) (N.val u) (N.val e) hM hc hd hdt (N.nonneg u) hud (norm_subone N u hu) her
  have hsum := N.add u e
  rw [he]
  exact ⟨le_trans hsum htotal.1,le_trans hsum htotal.2⟩

theorem good_edge (M : R) (q v : C) (h : N.val (1+v)≤1) : Good N M q (.edge v) := by
  obtain ⟨hb,hv⟩ := edge_eff q v
  refine ⟨hb,v,0,?_,h,?_,?_⟩
  · rw [hv,Semiring.add_zero]
  · exact le_refl _
  · simp [cap,direct,N.zero,AddCommGroup.sub_self,rad_zero,le_refl]

theorem good_par (M : R) (q : C) (a b : Net C) (hM : 0<M) (hc : cap N a+cap N b≤M)
    (ha : Good N M q a) (hb : Good N M q b) : Good N M q (.par a b) := by
  obtain ⟨haB,ua,ea,hae,hua,huad,hear⟩ := ha
  obtain ⟨hbB,ub,eb,hbe,hub,hubd,hebr⟩ := hb
  obtain ⟨hB,hv⟩ := par_eff q a b haB hbB
  let u := (1+ua)*(1+ub)-1
  let e := (1+ua)*eb+(1+ub)*ea+ea*eb
  refine ⟨hB,u,e,?_,?_,?_,?_⟩
  · dsimp [u,e]
    rw [hv,hae,hbe]; grind
  · have he : 1+u=(1+ua)*(1+ub) := by dsimp [u]; grind
    rw [he,N.mul]
    have h1 := OrderedRing.mul_le_mul_of_nonneg_right hua (N.nonneg (1+ub))
    grind
  · have he : u=ua+(1+ua)*ub := by dsimp [u]; grind
    rw [he]
    have h1 := N.add ua ((1+ua)*ub)
    rw [N.mul] at h1
    have h2 := OrderedRing.mul_le_mul_of_nonneg_right hua (N.nonneg ub)
    change N.val (ua+(1+ua)*ub)≤direct N a+direct N b
    grind
  · obtain ⟨hda,hda'⟩ := cap_direct N a
    obtain ⟨hdb,hdb'⟩ := cap_direct N b
    obtain ⟨hL,hML,hL2⟩ := scale_spec M hM
    let xa := cap N a-direct N a
    let xb := cap N b-direct N b
    have hx : 0≤xa := by dsimp [xa]; grind
    have hy : 0≤xb := by dsimp [xb]; grind
    have hxy : xa+xb≤scale M := by dsimp [xa,xb]; grind
    have hrad := rad_parallel (scale M) xa xb hL hx hy hxy
    have h1 := N.add ((1+ua)*eb+(1+ub)*ea) (ea*eb)
    have h2 := N.add ((1+ua)*eb) ((1+ub)*ea)
    rw [N.mul] at h1
    rw [N.mul,N.mul] at h2
    have h3 := OrderedRing.mul_le_mul_of_nonneg_right hua (N.nonneg eb)
    have h4 := OrderedRing.mul_le_mul_of_nonneg_right hub (N.nonneg ea)
    have h5 := OrderedRing.mul_le_mul_of_nonneg_right hear (N.nonneg eb)
    have hnra : 0≤rad (scale M) xa := rad_nonneg _ _ hL hx (by grind)
    have h6 := OrderedRing.mul_le_mul_of_nonneg_left hebr hnra
    change N.val e≤rad (scale M) (cap N a+cap N b-(direct N a+direct N b))
    have hex : cap N a+cap N b-(direct N a+direct N b)=xa+xb := by dsimp [xa,xb]; grind
    rw [hex]
    dsimp [e]
    change N.val ea≤rad (scale M) xa at hear
    change N.val eb≤rad (scale M) xb at hebr
    grind

theorem good_ser (M : R) (q : C) (a b : Net C) (hM : 0<M) (hQ : 4*M≤N.val q)
    (hca : cap N a≤M) (hcb : cap N b≤M) (ha : Good N M q a) (hb : Good N M q b) : Good N M q (.ser a b) := by
  have hba := good_bound N M q a hM hca ha
  have hbb := good_bound N M q b hM hcb hb
  let x := eff q a
  let y := eff q b
  let den := q+x+y
  have hden := norm_den_series N q x y
  have hdenpos := denominator_positive M (N.val q) (N.val x) (N.val y) (N.val den) hM hQ hba.2 hbb.2 hden
  have hdennz := norm_nonzero N den hdenpos
  obtain ⟨hB,hv⟩ := ser_eff q a b ha.1 hb.1 hdennz
  refine ⟨hB,0,eff q (.ser a b),?_,?_,?_,?_⟩
  · rw [AddCommMonoid.zero_add]
  · simp [Semiring.add_zero,N.one,le_refl]
  · simp [direct,N.zero,le_refl]
  · have hnorm := congrArg N.val hv
    rw [N.mul,N.mul] at hnorm
    have hsub : cap N (.ser a b)-direct N (.ser a b)=cap N (.ser a b) := by simp [direct]; grind
    rw [hsub,cap_ser]
    split
    · rename_i hle
      have hlam : 0≤cap N a := le_trans (cap_direct N a).1 (cap_direct N a).2
      exact (series_scalar M (N.val q) (cap N a) (N.val x) (N.val y) (N.val den) (N.val (eff q (.ser a b))) hM hQ hlam hca (N.nonneg x) (N.nonneg y) hba.1 hba.2 hbb.2 hden (N.nonneg _) hnorm).2
    · rename_i hle
      have hlam : 0≤cap N b := le_trans (cap_direct N b).1 (cap_direct N b).2
      have hden' : N.val q-N.val y-N.val x≤N.val den := by grind
      have hnorm' : N.val (eff q (.ser a b))*N.val den=N.val y*N.val x := by dsimp [den,x,y]; grind
      exact (series_scalar M (N.val q) (cap N b) (N.val y) (N.val x) (N.val den) (N.val (eff q (.ser a b))) hM hQ hlam hcb (N.nonneg y) (N.nonneg x) hbb.1 hbb.2 hba.2 hden' (N.nonneg _) hnorm').2

theorem good_all (M : R) (q : C) (H : Net C) (hM : 0<M) (hQ : 4*M≤N.val q) (h : Valid N M H) : Good N M q H := by
  induction h with
  | edge v h₁ h₂ => exact good_edge N M q v h₁
  | par a b ha hb hc ia ib => exact good_par N M q a b hM hc ia ib
  | ser a b ha hb ia ib => exact good_ser N M q a b hM hQ (valid_cap N ha) (valid_cap N hb) ia ib

-- Full abstract recursive partition polynomial theorem for all finite binary
-- series/parallel expressions and all field/norm instances satisfying the
-- stated standard algebraic norm laws. The graph-to-expression and flow
-- identities, and complex modulus instance, are the external bridges.
theorem zero_free (M : R) (q : C) (H : Net C) (hM : 0<M) (hQ : 4*M≤N.val q) (h : Valid N M H) : zval q H≠0 := by
  have hg := good_all N M q H hM hQ h
  have hB := hg.1
  have hb := (good_bound N M q H hM (valid_cap N h) hg).2
  have hden := root_denominator_positive M (N.val q) (N.val (eff q H)) (N.val (q+eff q H)) hM hQ hb (norm_den_root N q (eff q H))
  have hq := norm_nonzero N q (by grind)
  have hd := norm_nonzero N (q+eff q H) hden
  have he := eff_reconstruct q H hB
  have hz : zval q H=q*(ab q H).2*(q+eff q H) := by unfold zval; rw [he]; grind
  rw [hz]
  exact mul_ne_zero' _ _ (mul_ne_zero' _ _ hq hB) hd
end Network

#print axioms rad_parallel
#print axioms rad_small_cap
#print axioms rad_large_cap
#print axioms series_scalar
#print axioms par_eff
#print axioms ser_eff
#print axioms good_par
#print axioms good_ser
#print axioms good_all
#print axioms zero_free
end WeightedFour50
