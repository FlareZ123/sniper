import Std

set_option linter.unusedSectionVars false

namespace IndexTwoQuotients

/-- An abelian additive group, without a Mathlib dependency. -/
class Abelian (A : Type) extends Add A, Neg A, Zero A where
  assoc : ∀ a b c : A, (a + b) + c = a + (b + c)
  comm : ∀ a b : A, a + b = b + a
  zero_add : ∀ a : A, 0 + a = a
  neg_add : ∀ a : A, -a + a = 0

variable {A : Type} [Abelian A]

instance : Std.Associative (fun a b : A => a + b) := ⟨Abelian.assoc⟩
instance : Std.Commutative (fun a b : A => a + b) := ⟨Abelian.comm⟩

@[simp] theorem zero_add (a : A) : 0 + a = a := Abelian.zero_add a
@[simp] theorem add_zero (a : A) : a + 0 = a := by rw [Abelian.comm, zero_add]
@[simp] theorem neg_add (a : A) : -a + a = 0 := Abelian.neg_add a
@[simp] theorem add_neg (a : A) : a + -a = 0 := by rw [Abelian.comm, neg_add]

theorem add_left_cancel {a b c : A} (h : a+b=a+c) : b=c := by
  have h' := congrArg (fun z => -a + z) h
  simpa only [← Abelian.assoc, neg_add, zero_add] using h'

theorem add_right_cancel {a b c : A} (h : a+c=b+c) : a=b := by
  apply add_left_cancel (a := c)
  simpa only [Abelian.comm c] using h

@[simp] theorem neg_zero : -(0:A) = 0 := by
  simpa only [add_zero] using neg_add (0:A)

@[simp] theorem neg_neg (a : A) : -(-a)=a := by
  apply add_right_cancel (c := -a)
  rw [neg_add, add_neg]

theorem neg_add_dist (a b : A) : -(a+b) = -a + -b := by
  apply add_right_cancel (c := a+b)
  rw [neg_add]
  calc
    (0:A) = (-a+a)+(-b+b) := by simp
    _ = (-a + -b)+(a+b) := by ac_rfl

theorem eq_neg_of_add_zero {a b : A} (h : a+b=0) : a = -b := by
  apply add_right_cancel (c := b)
  rw [h, neg_add]

theorem add_eq_of_eq_neg {a b : A} (h : a = -b) : a+b=0 := by rw [h, neg_add]

/-- Group multiplication in normal form a s^p, with s^2=t and conjugation alpha. -/
structure Extension (A : Type) [Abelian A] where
  alpha : A → A
  map_add : ∀ a b, alpha (a+b) = alpha a + alpha b
  invol : ∀ a, alpha (alpha a) = a
  t : A
  fixed : alpha t = t

namespace Extension
variable (E : Extension A)
@[simp] theorem map_zero : E.alpha 0 = 0 := by
  apply add_left_cancel (a := E.alpha 0)
  simpa only [add_zero] using (E.map_add 0 0).symm.trans (congrArg E.alpha (zero_add 0))
@[simp] theorem map_neg (a : A) : E.alpha (-a) = - E.alpha a := by
  apply eq_neg_of_add_zero
  rw [← E.map_add, neg_add, map_zero]

def mul (u v : A × Bool) : A × Bool :=
  (u.1 + (if u.2 then E.alpha v.1 else v.1) + (if u.2 && v.2 then E.t else 0), xor u.2 v.2)

@[simp] theorem mul00 (a x : A) : E.mul (a,false) (x,false) = (a+x,false) := by simp [mul]
@[simp] theorem mul01 (a y : A) : E.mul (a,false) (y,true) = (a+y,true) := by simp [mul]
@[simp] theorem mul10 (a x : A) : E.mul (a,true) (x,false) = (a+E.alpha x,true) := by simp [mul]
@[simp] theorem mul11 (b y : A) : E.mul (b,true) (y,true) = (b+E.alpha y+E.t,false) := by simp [mul]

theorem mul_assoc (u v w : A × Bool) : E.mul (E.mul u v) w = E.mul u (E.mul v w) := by
  rcases u with ⟨a,p⟩; rcases v with ⟨b,q⟩; rcases w with ⟨c,r⟩
  cases p <;> cases q <;> cases r <;>
    simp [E.map_add,E.invol,E.fixed] <;> ac_rfl

@[simp] theorem one_mul (u : A × Bool) : E.mul (0,false) u=u := by
  rcases u with ⟨a,p⟩; cases p <;> simp
@[simp] theorem mul_one (u : A × Bool) : E.mul u (0,false)=u := by
  rcases u with ⟨a,p⟩; cases p <;> simp

def inv (u : A × Bool) : A × Bool :=
  if u.2 then (- E.alpha u.1 + -E.t,true) else (-u.1,false)
@[simp] theorem mul_inv (u : A × Bool) : E.mul u (E.inv u) = (0,false) := by
  rcases u with ⟨a,p⟩; cases p <;> simp [inv,E.map_add,E.invol,E.fixed,Abelian.assoc]
@[simp] theorem inv_mul (u : A × Bool) : E.mul (E.inv u) u = (0,false) := by
  rcases u with ⟨a,p⟩
  cases p
  · simp [inv]
  · simp only [inv,ite_true,E.mul11]
    congr 1
    calc
      (-E.alpha a + -E.t)+E.alpha a+E.t = (-E.alpha a+E.alpha a)+(-E.t+E.t) := by ac_rfl
      _ = 0 := by simp

def quotient (v u : A × Bool) := E.mul v (E.inv u)

theorem quotient_eq_iff (a u v : A × Bool) : E.quotient v u = a ↔ E.mul a u = v := by
  constructor
  · intro h; rw [← h, quotient, E.mul_assoc, E.inv_mul, E.mul_one]
  · intro h; rw [← h, quotient, E.mul_assoc, E.mul_inv, E.mul_one]
end Extension

/-- Sum over occurrences, including repeated labels. -/
def sum : List A → A
  | [] => 0
  | x :: xs => x + sum xs
@[simp] theorem sum_nil : sum ([] : List A) = 0 := rfl
@[simp] theorem sum_cons (a : A) (L : List A) : sum (a::L)=a+sum L := rfl

theorem sum_perm {L M : List A} (h : L.Perm M) : sum L=sum M := by
  induction h with
  | nil => rfl
  | cons a h ih => simp only [sum_cons, ih]
  | swap a b l => simp only [sum_cons]; ac_rfl
  | trans h₁ h₂ ih₁ ih₂ => exact ih₁.trans ih₂

theorem sum_append (L M : List A) : sum (L++M)=sum L+sum M := by
  induction L with
  | nil => simp
  | cons a l ih => simp [ih,Abelian.assoc]

def zipAdd (R X : List A) := List.zipWith (fun a x => a+x) R X
@[simp] theorem zipAdd_cons (a x : A) (R X : List A) : zipAdd (a::R) (x::X) = (a+x)::zipAdd R X := rfl

theorem sum_zipAdd (R X : List A) (h : R.length=X.length) : sum (zipAdd R X)=sum R+sum X := by
  induction R generalizing X with
  | nil => cases X with
    | nil => simp [zipAdd]
    | cons x xs => simp at h
  | cons a r ih => cases X with
    | nil => simp at h
    | cons x xs =>
      simp only [List.length_cons,Nat.succ.injEq] at h
      simp only [zipAdd_cons,sum_cons,ih xs h]
      ac_rfl

theorem zipAdd_translate (R X : List A) (d : A) :
    zipAdd R (X.map (fun x => x+d)) = (zipAdd R X).map (fun x => x+d) := by
  induction R generalizing X with
  | nil => simp [zipAdd]
  | cons a r ih => cases X with
    | nil => simp [zipAdd]
    | cons x xs => simp [ih,Abelian.assoc]

/-- L is an enumeration of every group element exactly once. -/
def Full (L : List A) := L.Nodup ∧ ∀ x : A, x ∈ L

/-- Hall's prescribed differences theorem, expressed in the exact list model.
    Classical Hall (1952) supplies this hypothesis for a finite abelian group. -/
def HallAt (L : List A) : Prop :=
  ∀ R : List A, R.length=L.length → sum R=0 →
    ∃ X : List A, X.Perm L ∧ (zipAdd R X).Perm L

omit [Abelian A] in
theorem nodup_map_inj {B : Type} (f : A → B) (hf : Function.Injective f) {L : List A} (h : L.Nodup) :
    (L.map f).Nodup := by
  induction L with
  | nil => simp
  | cons a l ih =>
    simp only [List.nodup_cons] at h
    simp only [List.map_cons,List.nodup_cons]
    refine ⟨?_,ih h.2⟩
    intro hm
    obtain ⟨x,hx,he⟩ := List.mem_map.mp hm
    exact h.1 (hf he ▸ hx)

theorem translate_perm (L : List A) (hL : Full L) (d : A) : (L.map (fun x => x+d)).Perm L := by
  apply (List.perm_ext_iff_of_nodup (nodup_map_inj _ (fun _ _ h => add_right_cancel h) hL.1) hL.1).2
  intro a
  constructor
  · intro _; exact hL.2 a
  · intro _
    apply List.mem_map.mpr
    refine ⟨a + -d, hL.2 _, ?_⟩
    rw [Abelian.assoc,neg_add,add_zero]

/-- Fixed split of rotations and oriented crossing labels, in actual source
    and target enumeration form. Exactly one crossing occurs in each direction. -/
def TwoCross (E : Extension A) (L R0 R1 : List A) (a b : A) : Prop :=
  ∃ (x y : A) (X Y : List A),
    R0.length = X.length ∧ R1.length = Y.length ∧
    (x::X).Perm L ∧ (y::Y).Perm L ∧
    ((b+E.alpha y+E.t)::zipAdd R0 X).Perm L ∧
    ((a+E.alpha x)::zipAdd R1 Y).Perm L

theorem twoCross_necessary (E : Extension A) (L R0 R1 : List A) (a b : A)
    (h : TwoCross E L R0 R1 a b) :
    R0.length+1=L.length ∧ R1.length+1=L.length ∧
    sum R1 + E.alpha (sum R0) + a + E.alpha b + E.t = 0 := by
  obtain ⟨x,y,X,Y,hx,hy,hX,hY,hU,hV⟩ := h
  have hlenX := hX.length_eq
  have hlenY := hY.length_eq
  refine ⟨by simpa [hx] using hlenX, by simpa [hy] using hlenY, ?_⟩
  have h0 := (sum_perm hU).trans (sum_perm hX).symm
  have h1 := (sum_perm hV).trans (sum_perm hY).symm
  simp only [sum_cons,sum_zipAdd _ _ hx] at h0
  simp only [sum_cons,sum_zipAdd _ _ hy] at h1
  have hx' : (b+E.alpha y+E.t)+sum R0=x := by
    apply add_right_cancel (c := sum X)
    simpa only [Abelian.assoc] using h0
  have hy' : (a+E.alpha x)+sum R1=y := by
    apply add_right_cancel (c := sum Y)
    simpa only [Abelian.assoc] using h1
  have hxalpha := congrArg E.alpha hx'
  simp only [E.map_add,E.invol,E.fixed] at hxalpha
  have hsum : y + (sum R1 + E.alpha (sum R0) + a + E.alpha b + E.t) = y + 0 := by
    rw [add_zero]
    calc
      y + (sum R1 + E.alpha (sum R0) + a + E.alpha b + E.t)
        = (a + ((E.alpha b+y+E.t)+E.alpha (sum R0)))+sum R1 := by ac_rfl
      _ = y := by rw [hxalpha,hy']
  exact add_left_cancel hsum

theorem twoCross_sufficient (E : Extension A) (L R0 R1 : List A) (a b : A)
    (hL : Full L) (hall : HallAt L)
    (h0 : R0.length+1=L.length) (h1 : R1.length+1=L.length)
    (h : sum R1 + E.alpha (sum R0) + a + E.alpha b + E.t = 0) :
    TwoCross E L R0 R1 a b := by
  let c := - sum R0
  let d := - sum R1
  obtain ⟨Xs,hXs,hUs⟩ := hall (c::R0) (by simpa using h0) (by simp [c])
  obtain ⟨Ys,hYs,hVs⟩ := hall (d::R1) (by simpa using h1) (by simp [d])
  have lenXs := hXs.length_eq
  have lenYs := hYs.length_eq
  cases Xs with
  | nil => simp at lenXs; omega
  | cons x X =>
    cases Ys with
    | nil => simp at lenYs; omega
    | cons y Y =>
      let y' := E.alpha (c+x + -(b+E.t))
      let delta := y' + -y
      let Y' := Y.map (fun z => z+delta)
      have hy : y+delta=y' := by
        dsimp [delta]; calc
          y+(y'+ -y) = y'+(y+-y) := by ac_rfl
          _ = y' := by simp
      have hyalpha : E.alpha y' = c+x + -(b+E.t) := E.invol _
      have hu : b+E.alpha y'+E.t = c+x := by
        rw [hyalpha,neg_add_dist]
        calc
          b+(c+x+(-b+-E.t))+E.t = (c+x)+(b+-b)+(E.t+-E.t) := by ac_rfl
          _ = c+x := by simp
      have hd : d = E.alpha (sum R0)+a+E.alpha b+E.t := by
        have h' : sum R1 + (E.alpha (sum R0)+a+E.alpha b+E.t)=0 := by
          calc
            _ = sum R1 + E.alpha (sum R0) + a + E.alpha b + E.t := by ac_rfl
            _ = 0 := h
        have hs := eq_neg_of_add_zero h'
        dsimp [d]
        rw [hs,neg_neg]
      have hv : a+E.alpha x=d+y' := by
        rw [hd]
        dsimp [y',c]
        simp only [E.map_add,E.map_neg,E.fixed,neg_add_dist]
        symm
        calc
          (E.alpha (sum R0)+a+E.alpha b+E.t)+(-E.alpha (sum R0)+E.alpha x+(-E.alpha b+-E.t))
             = (a+E.alpha x)+(E.alpha (sum R0)+-E.alpha (sum R0))+(E.alpha b+-E.alpha b)+(E.t+-E.t) := by ac_rfl
          _ = a+E.alpha x := by simp
      have hY' : (y'::Y').Perm L := by
        have hm := (hYs.map (fun z => z+delta)).trans (translate_perm L hL delta)
        simpa [Y',hy] using hm
      have hV' : ((a+E.alpha x)::zipAdd R1 Y').Perm L := by
        have hm := (hVs.map (fun z => z+delta)).trans (translate_perm L hL delta)
        simp only [zipAdd_cons,List.map_cons] at hm
        have hh : (d+y)+delta=a+E.alpha x := by rw [Abelian.assoc,hy,hv]
        simpa only [Y',zipAdd_translate,hh] using hm
      refine ⟨x,y',X,Y',?_,?_,hXs,hY',?_,hV'⟩
      · simp at lenXs; omega
      · simp [Y'] at *; omega
      · rw [hu]; exact hUs

/-- Labels and sources/targets are two genuine enumerations of A × Bool. -/
def tag (p : Bool) (L : List A) : List (A × Bool) := L.map (fun a => (a,p))
def fullEnum (L : List A) : List (A × Bool) := tag false L ++ tag true L

def Realizes (E : Extension A) (L : List A) (R : List (A × Bool)) : Prop :=
  ∃ W : List ((A × Bool) × (A × Bool)),
    (W.map Prod.fst).Perm R ∧
    (W.map Prod.snd).Perm (fullEnum L) ∧
    (W.map (fun e => E.mul e.1 e.2)).Perm (fullEnum L)

/-- The equivalent literal quotient model (first coordinate target, second source). -/
def QuotientRealizes (E : Extension A) (L : List A) (R : List (A × Bool)) : Prop :=
  ∃ W : List ((A × Bool) × (A × Bool)),
    (W.map (fun e => E.quotient e.1 e.2)).Perm R ∧
    (W.map Prod.snd).Perm (fullEnum L) ∧
    (W.map Prod.fst).Perm (fullEnum L)

theorem realizes_iff_quotients (E : Extension A) (L : List A) (R : List (A × Bool)) :
    Realizes E L R ↔ QuotientRealizes E L R := by
  constructor
  · rintro ⟨W,hR,hS,hT⟩
    refine ⟨W.map (fun e => (E.mul e.1 e.2,e.2)),?_,?_,?_⟩
    · simp only [List.map_map,Function.comp_def]
      have hh : (fun e : (A × Bool) × (A × Bool) => E.quotient (E.mul e.1 e.2) e.2) = Prod.fst := by
        funext e
        exact (E.quotient_eq_iff _ _ _).mpr rfl
      rwa [hh]
    · simpa only [List.map_map,Function.comp_def] using hS
    · simpa only [List.map_map,Function.comp_def] using hT
  · rintro ⟨W,hR,hS,hT⟩
    refine ⟨W.map (fun e => (E.quotient e.1 e.2,e.2)),?_,?_,?_⟩
    · simpa only [List.map_map,Function.comp_def] using hR
    · simpa only [List.map_map,Function.comp_def] using hS
    · simp only [List.map_map,Function.comp_def]
      have hh : (fun e : (A × Bool) × (A × Bool) => E.mul (E.quotient e.1 e.2) e.2) = Prod.fst := by
        funext e
        exact (E.quotient_eq_iff _ _ _).mp rfl
      rwa [hh]

/-- Projection to a single layer, retaining multiplicities. -/
def project (p : Bool) (L : List (A × Bool)) := L.filterMap (fun x => if x.2=p then some x.1 else none)
@[simp] theorem project_append (p : Bool) (U V : List (A × Bool)) :
    project p (U++V) = project p U ++ project p V := List.filterMap_append
@[simp] theorem project_tag_same (p : Bool) (L : List A) : project p (tag p L)=L := by
  induction L with
  | nil => rfl
  | cons a l ih => simp [project,tag] at *; exact ih
@[simp] theorem project_tag_other (p q : Bool) (L : List A) (h : q ≠ p) : project p (tag q L)=[] := by
  induction L with
  | nil => rfl
  | cons a l ih => simp [project,tag,h] at *
@[simp] theorem project_fullEnum (p : Bool) (L : List A) : project p (fullEnum L)=L := by
  cases p <;> simp [fullEnum]

theorem project_perm (p : Bool) {L M : List (A × Bool)} (h : L.Perm M) :
    (project p L).Perm (project p M) := h.filterMap _

def block (label source : Bool) (U : List (A × A)) : List ((A × Bool) × (A × Bool)) :=
  U.map (fun e => ((e.1,label),(e.2,source)))

@[simp] theorem block_labels (p q : Bool) (U : List (A × A)) :
    (block p q U).map Prod.fst = tag p (U.map Prod.fst) := by simp [block,tag,List.map_map,Function.comp_def]
@[simp] theorem block_sources (p q : Bool) (U : List (A × A)) :
    (block p q U).map Prod.snd = tag q (U.map Prod.snd) := by simp [block,tag,List.map_map,Function.comp_def]
@[simp] theorem block_targets00 (E : Extension A) (U : List (A × A)) :
    (block false false U).map (fun e => E.mul e.1 e.2) = tag false (U.map (fun e => e.1+e.2)) := by simp [block,tag,List.map_map,Function.comp_def]
@[simp] theorem block_targets01 (E : Extension A) (U : List (A × A)) :
    (block false true U).map (fun e => E.mul e.1 e.2) = tag true (U.map (fun e => e.1+e.2)) := by simp [block,tag,List.map_map,Function.comp_def]
@[simp] theorem block_targets10 (E : Extension A) (U : List (A × A)) :
    (block true false U).map (fun e => E.mul e.1 e.2) = tag true (U.map (fun e => e.1+E.alpha e.2)) := by simp [block,tag,List.map_map,Function.comp_def]
@[simp] theorem block_targets11 (E : Extension A) (U : List (A × A)) :
    (block true true U).map (fun e => E.mul e.1 e.2) = tag false (U.map (fun e => e.1+E.alpha e.2+E.t)) := by simp [block,tag,List.map_map,Function.comp_def]

/-- Partition actual occurrences into the four source/label parity blocks. -/
theorem partition_blocks (W : List ((A × Bool) × (A × Bool))) :
    ∃ U V P Q : List (A × A),
      W.Perm (block false false U ++ block false true V ++ block true false P ++ block true true Q) := by
  induction W with
  | nil => exact ⟨[],[],[],[],List.Perm.refl _⟩
  | cons e W ih =>
    obtain ⟨U,V,P,Q,h⟩ := ih
    rcases e with ⟨⟨a,p⟩,⟨x,q⟩⟩
    cases p <;> cases q
    · exact ⟨(a,x)::U,V,P,Q,h.cons _⟩
    · refine ⟨U,(a,x)::V,P,Q,?_⟩
      have hh := List.perm_cons_append_cons ((a,false),(x,true)) (by simpa only [List.append_assoc] using h : W.Perm (block false false U ++ (block false true V ++ block true false P ++ block true true Q)))
      simpa only [block,List.map_cons,List.cons_append,List.append_assoc] using hh
    · refine ⟨U,V,(a,x)::P,Q,?_⟩
      have hh := List.perm_cons_append_cons ((a,true),(x,false)) (by simpa only [List.append_assoc] using h : W.Perm ((block false false U ++ block false true V) ++ (block true false P ++ block true true Q)))
      simpa only [block,List.map_cons,List.cons_append,List.append_assoc] using hh
    · refine ⟨U,V,P,(a,x)::Q,?_⟩
      have hh := List.perm_cons_append_cons ((a,true),(x,true)) h
      simpa only [block,List.map_cons,List.cons_append,List.append_assoc] using hh

@[simp] theorem tag_append (p : Bool) (U V : List A) : tag p (U++V)=tag p U++tag p V := List.map_append

theorem tagged_perms {U V R C : List A} (h0 : U.Perm R) (h1 : V.Perm C) :
    (tag false U ++ tag true V).Perm (tag false R ++ tag true C) :=
  (h0.map _).append (h1.map _)

theorem perm_0213 {B : Type} (U V P Q : List B) :
    (U++V++P++Q).Perm ((U++P)++(V++Q)) := by
  have h : (V++P).Perm (P++V) := List.perm_append_comm
  simpa only [List.append_assoc] using (h.append_left U).append_right Q

theorem perm_0312 {B : Type} (U V P Q : List B) :
    (U++V++P++Q).Perm ((U++Q)++(V++P)) := by
  have h : ((V++P)++Q).Perm (Q++(V++P)) := List.perm_append_comm
  simpa only [List.append_assoc] using h.append_left U

/-- Exact four-block normal form for any number of crossings. -/
theorem realizes_blocks_iff (E : Extension A) (L R C : List A) :
    Realizes E L (tag false R ++ tag true C) ↔
    ∃ U V P Q : List (A × A),
      (U.map Prod.fst ++ V.map Prod.fst).Perm R ∧
      (P.map Prod.fst ++ Q.map Prod.fst).Perm C ∧
      (U.map Prod.snd ++ P.map Prod.snd).Perm L ∧
      (V.map Prod.snd ++ Q.map Prod.snd).Perm L ∧
      (U.map (fun e => e.1+e.2) ++ Q.map (fun e => e.1+E.alpha e.2+E.t)).Perm L ∧
      (V.map (fun e => e.1+e.2) ++ P.map (fun e => e.1+E.alpha e.2)).Perm L := by
  constructor
  · rintro ⟨W,hR,hS,hT⟩
    obtain ⟨U,V,P,Q,hW⟩ := partition_blocks W
    have hl := (hW.map Prod.fst).symm.trans hR
    have hs := (hW.map Prod.snd).symm.trans hS
    have ht := (hW.map (fun e => E.mul e.1 e.2)).symm.trans hT
    refine ⟨U,V,P,Q,?_,?_,?_,?_,?_,?_⟩
    · simpa using project_perm false hl
    · simpa using project_perm true hl
    · simpa using project_perm false hs
    · simpa using project_perm true hs
    · simpa using project_perm false ht
    · simpa using project_perm true ht
  · rintro ⟨U,V,P,Q,hR,hC,h0,h1,h2,h3⟩
    refine ⟨block false false U ++ block false true V ++ block true false P ++ block true true Q,?_,?_,?_⟩
    · simpa only [List.map_append,block_labels,tag_append,List.append_assoc] using tagged_perms hR hC
    · simp only [List.map_append,block_sources]
      apply (perm_0213 _ _ _ _).trans
      simpa only [tag_append,fullEnum] using tagged_perms h0 h1
    · simp only [List.map_append,block_targets00,block_targets01,block_targets10,block_targets11]
      apply (perm_0312 _ _ _ _).trans
      simpa only [tag_append,fullEnum] using tagged_perms h2 h3


theorem zipAdd_pairMaps (U : List (A × A)) :
    zipAdd (U.map Prod.fst) (U.map Prod.snd) = U.map (fun e => e.1+e.2) := by
  induction U with
  | nil => rfl
  | cons a l ih => simp [ih]

theorem list_eq_single_of_length {B : Type} (P : List B) (h : P.length=1) : ∃ a : B, P=[a] := by
  cases P with
  | nil => simp at h
  | cons a l =>
    have he : l.length=0 := by simpa using h
    exact ⟨a,by rw [List.eq_nil_of_length_eq_zero he]⟩

/-- Exactly two crossing labels in the original multiset: the fixed-split
    representation is equivalent to the original two-enumeration predicate. -/
theorem realizes_twoCross_iff (E : Extension A) (L R : List A) (a b : A) :
    Realizes E L (tag false R ++ tag true [a,b]) ↔
    ∃ (R0 R1 : List A) (a' b' : A),
      (R0++R1).Perm R ∧ [a',b'].Perm [a,b] ∧ TwoCross E L R0 R1 a' b' := by
  constructor
  · intro h
    obtain ⟨U,V,P,Q,hR,hC,h0,h1,h2,h3⟩ := (realizes_blocks_iff E L R [a,b]).mp h
    have l0 := h0.length_eq
    have l2 := h2.length_eq
    have lC := hC.length_eq
    simp only [List.length_append,List.length_map,List.length_cons,List.length_nil] at l0 l2 lC
    obtain ⟨p,hp⟩ := list_eq_single_of_length P (by omega)
    obtain ⟨q,hq⟩ := list_eq_single_of_length Q (by omega)
    subst P; subst Q
    refine ⟨U.map Prod.fst,V.map Prod.fst,p.1,q.1,hR,?_,?_⟩
    · simpa using hC
    · refine ⟨p.2,q.2,U.map Prod.snd,V.map Prod.snd,by simp,by simp,?_,?_,?_,?_⟩
      · simpa using (List.perm_append_comm (l₁ := [p.2]) (l₂ := U.map Prod.snd)).trans h0
      · simpa using (List.perm_append_comm (l₁ := [q.2]) (l₂ := V.map Prod.snd)).trans h1
      · rw [zipAdd_pairMaps]
        simpa using (List.perm_append_comm (l₁ := [q.1+E.alpha q.2+E.t]) (l₂ := U.map (fun e => e.1+e.2))).trans h2
      · rw [zipAdd_pairMaps]
        simpa using (List.perm_append_comm (l₁ := [p.1+E.alpha p.2]) (l₂ := V.map (fun e => e.1+e.2))).trans h3
  · rintro ⟨R0,R1,a',b',hR,hC,x,y,X,Y,hx,hy,hX,hY,hU,hV⟩
    apply (realizes_blocks_iff E L R [a,b]).mpr
    have r0 : (R0.zip X).map Prod.fst = R0 := List.map_fst_zip (by omega)
    have r1 : (R1.zip Y).map Prod.fst = R1 := List.map_fst_zip (by omega)
    have x0 : (R0.zip X).map Prod.snd = X := List.map_snd_zip (by omega)
    have x1 : (R1.zip Y).map Prod.snd = Y := List.map_snd_zip (by omega)
    have u0 : (R0.zip X).map (fun e => e.1+e.2) = zipAdd R0 X := by
      rw [← zipAdd_pairMaps,r0,x0]
    have u1 : (R1.zip Y).map (fun e => e.1+e.2) = zipAdd R1 Y := by
      rw [← zipAdd_pairMaps,r1,x1]
    refine ⟨R0.zip X,R1.zip Y,[(a',x)],[(b',y)],?_,?_,?_,?_,?_,?_⟩
    · simpa only [r0,r1] using hR
    · simpa using hC
    · rw [x0]; simpa using (List.perm_append_comm (l₁ := X) (l₂ := [x])).trans hX
    · rw [x1]; simpa using (List.perm_append_comm (l₁ := Y) (l₂ := [y])).trans hY
    · rw [u0]; simpa using (List.perm_append_comm (l₁ := zipAdd R0 X) (l₂ := [b'+E.alpha y+E.t])).trans hU
    · rw [u1]; simpa using (List.perm_append_comm (l₁ := zipAdd R1 Y) (l₂ := [a'+E.alpha x])).trans hV

/-- Main two-crossing theorem, in Aliabadi's literal quotient-multiset sense.
    Only the classical Hall theorem is supplied as a named hypothesis. -/
theorem two_crossing_quotient_criterion (E : Extension A) (L R : List A) (a b : A)
    (hL : Full L) (hall : HallAt L) :
    QuotientRealizes E L (tag false R ++ tag true [a,b]) ↔
    ∃ (R0 R1 : List A) (a' b' : A),
      (R0++R1).Perm R ∧ [a',b'].Perm [a,b] ∧
      R0.length+1=L.length ∧ R1.length+1=L.length ∧
      sum R1 + E.alpha (sum R0) + a' + E.alpha b' + E.t = 0 := by
  rw [← realizes_iff_quotients, realizes_twoCross_iff]
  constructor
  · rintro ⟨R0,R1,a',b',hR,hC,h⟩
    exact ⟨R0,R1,a',b',hR,hC,twoCross_necessary E L R0 R1 a' b' h⟩
  · rintro ⟨R0,R1,a',b',hR,hC,h0,h1,h⟩
    exact ⟨R0,R1,a',b',hR,hC,twoCross_sufficient E L R0 R1 a' b' hL hall h0 h1 h⟩

/-- The two layers really enumerate the entire extension without repetitions. -/
theorem fullEnum_full (L : List A) (hL : Full L) :
    (fullEnum L).Nodup ∧ ∀ x : A × Bool, x ∈ fullEnum L := by
  constructor
  · unfold fullEnum
    apply List.nodup_append.mpr
    refine ⟨nodup_map_inj _ (fun _ _ h => congrArg Prod.fst h) hL.1,
      nodup_map_inj _ (fun _ _ h => congrArg Prod.fst h) hL.1, ?_⟩
    intro u hu v hv he
    obtain ⟨x,hx,hxu⟩ := List.mem_map.mp hu
    obtain ⟨y,hy,hyv⟩ := List.mem_map.mp hv
    have hh := congrArg Prod.snd (hxu.trans (he.trans hyv.symm))
    contradiction
  · rintro ⟨a,p⟩
    cases p
    · apply List.mem_append.mpr; left; exact List.mem_map.mpr ⟨a,hL.2 a,rfl⟩
    · apply List.mem_append.mpr; right; exact List.mem_map.mpr ⟨a,hL.2 a,rfl⟩

def nsmul : Nat → A → A
  | 0, _ => 0
  | n+1, a => a+nsmul n a

@[simp] theorem nsmul_zero (a : A) : nsmul 0 a=0 := rfl
@[simp] theorem nsmul_succ (n : Nat) (a : A) : nsmul (n+1) a=a+nsmul n a := rfl

theorem sum_map_add {B : Type} (L : List B) (f g : B → A) :
    sum (L.map (fun x => f x+g x))=sum (L.map f)+sum (L.map g) := by
  induction L with
  | nil => simp
  | cons a l ih => simp only [List.map_cons,sum_cons,ih]; ac_rfl

theorem sum_map_alpha {B : Type} (E : Extension A) (L : List B) (f : B → A) :
    sum (L.map (fun x => E.alpha (f x)))=E.alpha (sum (L.map f)) := by
  induction L with
  | nil => simp
  | cons a l ih => simp only [List.map_cons,sum_cons,E.map_add,ih]

theorem sum_map_const {B : Type} (L : List B) (t : A) : sum (L.map (fun _ => t))=nsmul L.length t := by
  induction L with
  | nil => rfl
  | cons a l ih => simp [ih]

/-- Necessary signed-partition condition for an arbitrary number of crossings.
    Here C0 consists of the labels from layer 0 to layer 1. -/
theorem signed_partition_necessary (E : Extension A) (L R C : List A)
    (h : QuotientRealizes E L (tag false R ++ tag true C)) :
    ∃ (R0 R1 C0 C1 : List A) (k : Nat),
      (R0++R1).Perm R ∧ (C0++C1).Perm C ∧
      C0.length=k ∧ C1.length=k ∧ R0.length+k=L.length ∧ R1.length+k=L.length ∧
      E.alpha (sum R0)+sum R1+sum C0+E.alpha (sum C1)+nsmul k E.t=0 := by
  obtain ⟨U,V,P,Q,hR,hC,h0,h1,h2,h3⟩ :=
    (realizes_blocks_iff E L R C).mp ((realizes_iff_quotients E L _).mpr h)
  have l0 := h0.length_eq
  have l1 := h1.length_eq
  have l2 := h2.length_eq
  simp only [List.length_append,List.length_map] at l0 l1 l2
  have hpq : P.length=Q.length := by omega
  refine ⟨U.map Prod.fst,V.map Prod.fst,P.map Prod.fst,Q.map Prod.fst,P.length,
    hR,hC,by simp,by simpa using hpq.symm,by simpa using l0,by simp [hpq,l1],?_⟩
  have a0 := (sum_perm h2).trans (sum_perm h0).symm
  have a1 := (sum_perm h3).trans (sum_perm h1).symm
  simp only [sum_append,sum_map_add,sum_map_alpha,sum_map_const] at a0 a1
  have e0 : sum (U.map Prod.fst)+sum (Q.map Prod.fst)+E.alpha (sum (Q.map Prod.snd)) + nsmul Q.length E.t = sum (P.map Prod.snd) := by
    apply add_right_cancel (c := sum (U.map Prod.snd))
    calc
      _ = sum (U.map Prod.fst)+sum (U.map Prod.snd)+(sum (Q.map Prod.fst)+E.alpha (sum (Q.map Prod.snd))+nsmul Q.length E.t) := by ac_rfl
      _ = sum (U.map Prod.snd)+sum (P.map Prod.snd) := a0
      _ = _ := by ac_rfl
  have e1 : sum (V.map Prod.fst)+sum (P.map Prod.fst)+E.alpha (sum (P.map Prod.snd))=sum (Q.map Prod.snd) := by
    apply add_right_cancel (c := sum (V.map Prod.snd))
    calc
      _ = sum (V.map Prod.fst)+sum (V.map Prod.snd)+(sum (P.map Prod.fst)+E.alpha (sum (P.map Prod.snd))) := by ac_rfl
      _ = sum (V.map Prod.snd)+sum (Q.map Prod.snd) := a1
      _ = _ := by ac_rfl
  have hmap : ∀ n : Nat, E.alpha (nsmul n E.t)=nsmul n E.t := by
    intro n; induction n with
    | zero => simp
    | succ n ih => simp [E.map_add,E.fixed,ih]
  have e0a := congrArg E.alpha e0
  simp only [E.map_add,E.invol,hmap] at e0a
  apply add_right_cancel (c := sum (Q.map Prod.snd))
  rw [zero_add, hpq]
  calc
    _ = (sum (V.map Prod.fst)+sum (P.map Prod.fst)) + (E.alpha (sum (U.map Prod.fst))+E.alpha (sum (Q.map Prod.fst))+sum (Q.map Prod.snd)+nsmul Q.length E.t) := by ac_rfl
    _ = sum (Q.map Prod.snd) := by rw [e0a,e1]

#print axioms Extension.mul_assoc
#print axioms Extension.quotient_eq_iff
#print axioms fullEnum_full
#print axioms realizes_iff_quotients
#print axioms realizes_blocks_iff
#print axioms twoCross_necessary
#print axioms twoCross_sufficient
#print axioms two_crossing_quotient_criterion
#print axioms signed_partition_necessary
end IndexTwoQuotients
