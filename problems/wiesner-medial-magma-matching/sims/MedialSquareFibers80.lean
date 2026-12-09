import MedialPopularGap80

namespace MedialSquareFibers80
open MedialPopularGap80
universe u v w

def Comm {A : Type u} (op : A -> A -> A) : Prop := forall a b, op a b=op b a
def Medial {A : Type u} (op : A -> A -> A) : Prop :=
  forall a b c d, op (op a b) (op c d)=op (op a c) (op b d)
def Hom {A : Type u} {B : Type v} (op : A -> A -> A) (oq : B -> B -> B) (f : A -> B) : Prop :=
  forall a b, f (op a b)=oq (f a) (f b)
def square {A : Type u} (op : A -> A -> A) (a : A) := op a a

theorem square_hom {A : Type u} (op : A -> A -> A) (h : Medial op) : Hom op op (square op) := by
  intro a b; exact h a b a b

def iterate {A : Type u} (f : A -> A) : Nat -> A -> A
  | 0, a => a
  | n+1, a => f (iterate f n a)

theorem iterate_hom {A : Type u} (op : A -> A -> A) (f : A -> A)
    (h : Hom op op f) (k : Nat) : Hom op op (iterate f k) := by
  induction k with
  | zero => intro a b; rfl
  | succ k ih => intro a b; simp only [iterate]; rw [ih a b,h]

theorem inverse_hom {A : Type u} {B : Type v} (op : A -> A -> A) (oq : B -> B -> B)
    (f : A -> B) (g : B -> A) (h : Hom op oq f)
    (left : Function.LeftInverse g f) (right : Function.RightInverse g f) : Hom oq op g := by
  intro a b
  have he := h (g a) (g b)
  rw [right a,right b] at he
  rw [←he,left]

-- If the square map is invertible, inverse output transport gives an
-- idempotent commutative medial operation, without associativity.
theorem square_isotope {A : Type u} (op : A -> A -> A) (comm : Comm op) (med : Medial op)
    (g : A -> A) (left : Function.LeftInverse g (square op))
    (right : Function.RightInverse g (square op)) :
    let ot := fun a b => g (op a b)
    And (Comm ot) (And (Medial ot) (forall a, ot a a=a)) := by
  have hg := inverse_hom op op (square op) g (square_hom op med) left right
  dsimp
  constructor
  . intro a b; change g (op a b)=g (op b a); rw [comm a b]
  constructor
  . intro a b c d
    change g (op (g (op a b)) (g (op c d)))=g (op (g (op a c)) (g (op b d)))
    rw [←hg (op a b) (op c d),←hg (op a c) (op b d),med a b c d]
  . exact left

-- A homomorphic map onto a submagma with invertible restriction can be
-- corrected by that inverse to a retraction; this is the stable-square case.
theorem corrected_retraction {A : Type u} {B : Type v}
    (op : A -> A -> A) (oq : B -> B -> B) (inc : B -> A) (e : A -> B) (g : B -> B)
    (hi : Hom oq op inc) (he : Hom op oq e)
    (left : Function.LeftInverse g (fun b => e (inc b)))
    (right : Function.RightInverse g (fun b => e (inc b))) :
    let pi := fun a => g (e a)
    And (Hom op oq pi) (Function.LeftInverse pi inc) := by
  have hcomp : Hom oq oq (fun b => e (inc b)) := by
    intro a b; change e (inc (oq a b))=oq (e (inc a)) (e (inc b)); rw [hi a b,he]
  have hg := inverse_hom oq oq _ g hcomp left right
  dsimp
  exact And.intro (fun a b => by change g (e (op a b))=oq (g (e a)) (g (e b)); rw [he a b,hg]) left

theorem fiber_product {A : Type u} {B : Type v} (op : A -> A -> A) (oq : B -> B -> B)
    (pi : A -> B) (h : Hom op oq pi) (a x : A) (s t : B)
    (ha : pi a=s) (hx : pi x=t) : pi (op a x)=oq s t := by rw [h a x,ha,hx]

-- Helpers for the literal finite block count.
theorem total_append {A : Type u} (xs ys : List A) (f : A -> Nat) :
    total (xs++ys) f=total xs f+total ys f := by
  induction xs <;> simp [*] <;> omega

theorem total_map {A : Type u} {B : Type v} (xs : List A) (f : A -> B) (g : B -> Nat) :
    total (xs.map f) g=total xs (fun x => g (f x)) := by
  induction xs <;> simp [*]

theorem total_flatMap {A : Type u} {B : Type v} (xs : List A) (f : A -> List B) (g : B -> Nat) :
    total (xs.flatMap f) g=total xs (fun x => total (f x) g) := by
  induction xs <;> simp [List.flatMap_cons,total_append, *]

theorem count_pos {A : Type u} {B : Type v} [DecidableEq B] (xs : List A) (f : A -> B) (z : B) :
    (0 < total xs (fun x => if f x=z then 1 else 0)) ↔ Exists (fun x => And (x ∈ xs) (f x=z)) := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    by_cases h : f a=z
    . simp [h] <;> omega
    . simp only [total_cons,if_neg h,Nat.zero_add,ih,List.mem_cons]
      constructor
      . intro he; obtain ⟨x,hx,hfx⟩ := he; exact ⟨x,Or.inr hx,hfx⟩
      . intro he; obtain ⟨x,hx,hfx⟩ := he
        rcases hx with he | he
        . subst x; exact False.elim (h hfx)
        . exact ⟨x,he,hfx⟩

theorem sum_cellCount {A : Type u} {B : Type v} [DecidableEq B] (xs : List A) (zs : List B)
    (hz : zs.Nodup) (op : A -> A -> B) (a : A)
    (hall : forall x, x ∈ xs -> op a x ∈ zs) : total zs (cellCount xs op a)=xs.length := by
  unfold cellCount
  rw [total_swap zs xs,←Nat.mul_one xs.length,←total_const]
  apply total_congr; intro x hx
  have h := total_diag zs hz (op a x) (fun _ => 1)
  rw [if_pos (hall x hx)] at h
  have he : total zs (fun z => if op a x=z then 1 else 0)=
      total zs (fun z => if z=op a x then 1 else 0) := by
    apply total_congr; intro z hz
    by_cases he : z=op a x
    . simp [he]
    . have he2 : Not (op a x=z) := Ne.symm he; simp [he,he2]
  rw [he,h]

theorem block_collision_identity {A : Type u} {B : Type v} [DecidableEq B]
    (xs : List A) (zs : List B) (hz : zs.Nodup) (op : A -> A -> B) (a : A)
    (hall : forall x, x ∈ xs -> op a x ∈ zs) :
    total zs (fun z => sq (cellCount xs op a z)) =
      total xs (fun x => total xs (fun y => if op a x=op a y then 1 else 0)) := by
  let p := fun x z => if op a x=z then 1 else 0
  have hg := gram_first xs zs p
  change total xs (fun x => total xs (rowMeet zs p x))=total zs (fun z => sq (cellCount xs op a z)) at hg
  rw [←hg]
  apply total_congr; intro x hx
  apply total_congr; intro y hy
  unfold rowMeet
  by_cases he : op a x=op a y
  . rw [if_pos he]
    have ht : total zs (fun z => p x z*p y z)=total zs (fun z => if z=op a x then 1 else 0) := by
      apply total_congr; intro z hz
      by_cases hz0 : z=op a x
      . have hy0 : op a y=z := by rw [←he,hz0]
        simp [p,hz0,hy0]
      . have hn : Not (op a x=z) := Ne.symm hz0
        simp [p,hz0,hn]
    rw [ht,total_diag zs hz (op a x) (fun _ => 1),if_pos (hall x hx)]
  . rw [if_neg he]
    have ht : total zs (fun z => p x z*p y z)=total zs (fun _=>0) := by
      apply total_congr; intro z hz
      by_cases h : op a x=z
      . have hn : Not (op a y=z) := by intro hh; exact he (h.trans hh.symm)
        simp [p,h,hn]
      . simp [p,h]
    rw [ht]; simp

def supportSize {A : Type u} {B : Type v} [DecidableEq B]
    (xs : List A) (zs : List B) (op : A -> A -> B) (a : A) :=
  total zs (fun z => if 0 < cellCount xs op a z then 1 else 0)

-- Cauchy across all nonzero histogram cells of a rectangle.
theorem positive_cell_cauchy {A : Type u} {B : Type v} (as : List A) (bs : List B) (f : A -> B -> Nat) :
    sq (total as (fun a => total bs (f a))) <=
      total as (fun a => total bs (fun b => if 0 < f a b then 1 else 0))*
      total as (fun a => total bs (fun b => sq (f a b))) := by
  let xs := as.flatMap (fun a => bs.map (f a))
  let ys := xs.filter (fun n => decide (0<n))
  have h := cauchy ys id
  have hm : total ys id=total xs id := by
    unfold ys; rw [total_filter]; apply total_congr; intro x hx
    by_cases h : 0<x <;> simp [h] <;> omega
  have hs : total ys (fun x => x*x)=total xs (fun x => x*x) := by
    unfold ys; rw [total_filter]; apply total_congr; intro x hx
    by_cases h : 0<x
    . simp [h] <;> omega
    . have he : x=0 := by omega
      subst x; simp
  have hl : ys.length=total xs (fun x => if 0<x then 1 else 0) := by
    rw [←Nat.mul_one ys.length,←total_const]; unfold ys; rw [total_filter]
    apply total_congr; intro x hx; by_cases h : 0<x <;> simp [h]
  change total ys id * total ys id <= ys.length * total ys (fun x=>x*x) at h
  rw [hm,hs,hl] at h
  unfold xs at h
  simp only [total_flatMap,total_map,id] at h
  exact h

-- Ordered input-pair count: the diagonal contributes k*w and each
-- distinct ordered pair contributes at most R.
theorem block_collision_bound {A : Type u} {B : Type v} [DecidableEq A] [DecidableEq B]
    (rows xs : List A) (zs : List B) (hx : xs.Nodup) (hz : zs.Nodup)
    (op : A -> A -> B) (R : Nat)
    (hall : forall a, a ∈ rows -> forall x, x ∈ xs -> op a x ∈ zs)
    (hcap : forall x, x ∈ xs -> forall y, y ∈ xs -> Not (y=x) ->
       total rows (fun a => if op a x=op a y then 1 else 0) <= R) :
    total rows (fun a => total zs (fun z => sq (cellCount xs op a z))) <=
      rows.length*xs.length+R*fac2 xs.length := by
  let F := fun x y => total rows (fun a => if op a x=op a y then 1 else 0)
  have he : total rows (fun a => total zs (fun z => sq (cellCount xs op a z))) =
      total xs (fun x => total xs (F x)) := by
    calc
      _ = total rows (fun a => total xs (fun x => total xs (fun y => if op a x=op a y then 1 else 0))) := by
        apply total_congr; intro a ha; exact block_collision_identity xs zs hz op a (hall a ha)
      _ = total xs (fun x => total rows (fun a => total xs (fun y => if op a x=op a y then 1 else 0))) := by rw [total_swap rows xs]
      _ = _ := by
        apply total_congr; intro x hxx; unfold F; exact total_swap rows xs _
  rw [he,total_offdiag xs hx F]
  have hd : total xs (fun a => F a a)=rows.length*xs.length := by
    unfold F; simp [Nat.mul_comm]
  rw [hd]
  have h := off_le xs (g := fun _ _ => R) hcap
  have hr : off xs (fun _ _ => R)=R*fac2 xs.length := by
    rw [←off_const xs hx]
    unfold off
    rw [←total_mul_left]
    apply total_congr; intro x hxx
    rw [←total_mul_left]
    apply total_congr; intro y hyy
    by_cases h : y=x <;> simp [h]
  rw [hr] at h
  exact Nat.add_le_add_left h _

-- Integer, denominator-cleared block inequality. The hypotheses permit any
-- list of chosen rows and any complete list of output colors for the block.
theorem block_capacity {A : Type u} {B : Type v} [DecidableEq A] [DecidableEq B]
    (rows xs : List A) (zs : List B) (hx : xs.Nodup) (hz : zs.Nodup) (hw : 0<xs.length)
    (op : A -> A -> B) (R : Nat)
    (hall : forall a, a ∈ rows -> forall x, x ∈ xs -> op a x ∈ zs)
    (hcap : forall x, x ∈ xs -> forall y, y ∈ xs -> Not (y=x) ->
       total rows (fun a => if op a x=op a y then 1 else 0) <= R) :
    rows.length*rows.length*xs.length <=
       total rows (supportSize xs zs op)*(rows.length+R*(xs.length-1)) := by
  have h := positive_cell_cauchy rows zs (cellCount xs op)
  have hm : total rows (fun a => total zs (cellCount xs op a))=rows.length*xs.length := by
    rw [←total_const]; apply total_congr; intro a ha
    exact sum_cellCount xs zs hz op a (hall a ha)
  rw [hm] at h
  change sq (rows.length*xs.length)<=total rows (supportSize xs zs op)*_ at h
  have hb := block_collision_bound rows xs zs hx hz op R hall hcap
  have hh := Nat.le_trans h (Nat.mul_le_mul_left _ hb)
  have hh1 : sq (rows.length*xs.length)=(rows.length*rows.length*xs.length)*xs.length := by
    simp [sq,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm]
  have hh2 : total rows (supportSize xs zs op)*(rows.length*xs.length+R*fac2 xs.length)=
      (total rows (supportSize xs zs op)*(rows.length+R*(xs.length-1)))*xs.length := by
    simp only [fac2,Nat.add_mul,Nat.mul_add]
    ac_rfl
  rw [hh1,hh2] at hh
  exact Nat.le_of_mul_le_mul_right hh hw

-- A homomorphic quotient separates all block images whenever the projected
-- products are different. This proves literal support disjointness.
theorem quotient_disjoint_images {A : Type u} {B : Type v} [DecidableEq A]
    (op : A -> A -> A) (oq : B -> B -> B) (pi : A -> B) (h : Hom op oq pi)
    (a z : A) (xs ys : List A) (t u : B)
    (ht : forall x, x ∈ xs -> pi x=t) (hu : forall y, y ∈ ys -> pi y=u)
    (hsep : Not (oq (pi a) t=oq (pi a) u)) :
    Not (And (0<cellCount xs op a z) (0<cellCount ys op a z)) := by
  intro hboth
  obtain ⟨x,hx,hxz⟩ := (count_pos xs (op a) z).mp hboth.1
  obtain ⟨y,hy,hyz⟩ := (count_pos ys (op a) z).mp hboth.2
  apply hsep
  rw [←ht x hx,←hu y hy,←h a x,←h a y,hxz,hyz]

-- At most one true indicator on a nodup index list.
theorem total_indicator_le_one {B : Type v} (bs : List B) (hn : bs.Nodup)
    (P : B -> Prop) [DecidablePred P]
    (h : forall t, t ∈ bs -> forall u, u ∈ bs -> Not (t=u) -> Not (And (P t) (P u))) :
    total bs (fun b => if P b then 1 else 0)<=1 := by
  induction bs with
  | nil => simp
  | cons b bs ih =>
    have hp := List.nodup_cons.mp hn
    by_cases hb : P b
    . have he : total bs (fun b => if P b then 1 else 0)=0 := by
        rw [←Nat.mul_zero bs.length,←total_const]
        apply total_congr; intro u hu
        have hne : Not (b=u) := by intro hh; subst u; exact hp.1 hu
        have hnu : Not (P u) := fun hu2 => h b (by simp) u (by simp [hu]) hne ⟨hb,hu2⟩
        simp [hnu]
      simp [hb,he]
    . simp only [total_cons,if_neg hb,Nat.zero_add]
      exact ih hp.2 (fun t ht u hu hne => h t (by simp [ht]) u (by simp [hu]) hne)

-- The sum of block-image sizes is no larger than the global image size.
-- No additional multiplicity assumption on the colors is needed.
theorem block_support_budget {A : Type u} {B : Type v} [DecidableEq A]
    (rows xs zs : List A) (ts : List B) (hts : ts.Nodup) (F : B -> List A)
    (op : A -> A -> A) (oq : B -> B -> B) (pi : A -> B) (h : Hom op oq pi)
    (hsub : forall t, t ∈ ts -> forall x, x ∈ F t -> x ∈ xs)
    (hf : forall t, t ∈ ts -> forall x, x ∈ F t -> pi x=t)
    (hsep : forall a, a ∈ rows -> forall t, t ∈ ts -> forall u, u ∈ ts ->
       Not (t=u) -> Not (oq (pi a) t=oq (pi a) u)) :
    total ts (fun t => total rows (supportSize (F t) zs op)) <=
      total rows (supportSize xs zs op) := by
  rw [total_swap ts rows]
  apply total_le; intro a ha
  unfold supportSize
  rw [total_swap ts zs]
  apply total_le; intro z hz
  let P := fun t => 0<cellCount (F t) op a z
  have h1 := total_indicator_le_one ts hts P (fun t ht u hu hne =>
     quotient_disjoint_images op oq pi h a z (F t) (F u) t u (hf t ht) (hf u hu) (hsep a ha t ht u hu hne))
  by_cases hh : 0<cellCount xs op a z
  . simpa [P,hh] using h1
  . rw [if_neg hh]
    have he : total ts (fun t => if 0<cellCount (F t) op a z then 1 else 0)=0 := by
      rw [←Nat.mul_zero ts.length,←total_const]
      apply total_congr; intro t ht
      have hn : Not (0<cellCount (F t) op a z) := by
        intro hpos
        obtain ⟨x,hx,hxz⟩ := (count_pos (F t) (op a) z).mp hpos
        exact hh ((count_pos xs (op a) z).mpr ⟨x,hsub t ht x hx,hxz⟩)
      simp [hn]
    rw [he]
    exact Nat.le_refl 0

-- Thus the complete sum of block supports obeys the common row-image cap.
theorem quotient_integer_budget {A : Type u} {B : Type v} [DecidableEq A]
    (rows xs zs : List A) (ts : List B) (hts : ts.Nodup) (F : B -> List A)
    (op : A -> A -> A) (oq : B -> B -> B) (pi : A -> B) (h : Hom op oq pi)
    (hsub : forall t, t ∈ ts -> forall x, x ∈ F t -> x ∈ xs)
    (hf : forall t, t ∈ ts -> forall x, x ∈ F t -> pi x=t)
    (hsep : forall a, a ∈ rows -> forall t, t ∈ ts -> forall u, u ∈ ts ->
       Not (t=u) -> Not (oq (pi a) t=oq (pi a) u))
    (R : Nat) (hc : forall a, a ∈ rows -> supportSize xs zs op a<=R) :
    total ts (fun t => total rows (supportSize (F t) zs op))<=rows.length*R := by
  apply Nat.le_trans (block_support_budget rows xs zs ts hts F op oq pi h hsub hf hsep)
  rw [←total_const]; exact total_le rows hc

-- The exact rational harmonic inequality, not a floating-point relaxation.
def totalRat {A : Type u} : List A -> (A -> Rat) -> Rat
  | [], _ => 0
  | a::as, f => f a+totalRat as f

theorem totalRat_mul_right {A : Type u} (as : List A) (f : A -> Rat) (k : Rat) :
    totalRat as f*k=totalRat as (fun a=>f a*k) := by
  induction as with
  | nil => simp [totalRat]
  | cons a as ih => simp only [totalRat, Rat.add_mul,ih]

theorem totalRat_le {A : Type u} (as : List A) (f g : A -> Rat)
    (h : forall a, a ∈ as -> f a<=g a) : totalRat as f<=totalRat as g := by
  induction as with
  | nil => simp [totalRat]
  | cons a as ih =>
    have ha := h a (by simp)
    have hh := ih (fun a ha=>h a (by simp [ha]))
    simp only [totalRat]; grind

theorem totalRat_cast {A : Type u} (as : List A) (f : A -> Nat) :
    totalRat as (fun a => (f a:Rat))=(total as f:Rat) := by
  induction as <;> simp [totalRat, Rat.natCast_add, *]

theorem harmonic_budget {B : Type v} (ts : List B) (k R : Nat) (hk : 0<k)
    (w S : B -> Nat) (hb : forall t, t ∈ ts -> k*k*w t<=S t*(k+R*(w t-1)))
    (hs : total ts S<=k*R) :
    totalRat ts (fun t => (k:Rat)*(w t:Rat)/((k+R*(w t-1):Nat):Rat))<=(R:Rat) := by
  have hkp : (0:Rat)<(k:Rat) := Rat.natCast_pos.mpr hk
  apply Rat.le_of_mul_le_mul_right (c := (k:Rat)) _ hkp
  rw [totalRat_mul_right]
  have he : totalRat ts (fun t => (k:Rat)*(w t:Rat)/((k+R*(w t-1):Nat):Rat)*(k:Rat)) <=
      totalRat ts (fun t => (S t:Rat)) := by
    apply totalRat_le; intro t ht
    let d := ((k+R*(w t-1):Nat):Rat)
    have hdp : 0<d := by dsimp [d]; apply Rat.natCast_pos.mpr; omega
    have hd0 : d≠0 := by grind
    change (k:Rat)*(w t:Rat)/d*(k:Rat)<=(S t:Rat)
    apply Rat.le_of_mul_le_mul_right (c:=d) _ hdp
    have hc : ((k:Rat)*(w t:Rat)/d*(k:Rat))*d=(k:Rat)*(k:Rat)*(w t:Rat) := by
      calc
        _ = ((k:Rat)*(w t:Rat)/d*d)*(k:Rat) := by rw [Rat.mul_assoc, Rat.mul_comm (k:Rat) d, ←Rat.mul_assoc]
        _ = _ := by rw [Rat.div_mul_cancel hd0, Rat.mul_assoc, Rat.mul_comm (w t:Rat) (k:Rat), ←Rat.mul_assoc]
    rw [hc]
    have hbb : ((k*k*w t:Nat):Rat)<=((S t*(k+R*(w t-1)):Nat):Rat) := Rat.natCast_le_natCast.mpr (hb t ht)
    simp only [Rat.natCast_mul] at hbb
    exact hbb
  apply Rat.le_trans he
  rw [totalRat_cast]
  have hh : (total ts S:Rat)<=((k*R:Nat):Rat) := Rat.natCast_le_natCast.mpr hs
  simpa [Rat.natCast_mul,Rat.mul_comm] using hh

#print axioms square_hom
#print axioms iterate_hom
#print axioms inverse_hom
#print axioms square_isotope
#print axioms corrected_retraction
#print axioms fiber_product
#print axioms sum_cellCount
#print axioms block_collision_identity
#print axioms positive_cell_cauchy
#print axioms block_collision_bound
#print axioms block_capacity
#print axioms quotient_disjoint_images
#print axioms block_support_budget
#print axioms quotient_integer_budget
#print axioms harmonic_budget

end MedialSquareFibers80
