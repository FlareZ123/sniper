import Std

/-! Agent47: exact graph-level private-two-path reduction for any commutative
additive group.  The finite-abelian invariant-factor capacity calculation in
accompanying manuscript uses the usual structure theorem.  This file separately
checks its arithmetic bound and the entire graph/affine-coset bridge. -/
namespace PaletteDegreePorts47

class AG (A : Type) extends Add A, Zero A, Neg A where
  assoc : ∀ a b c : A, (a+b)+c = a+(b+c)
  comm : ∀ a b : A, a+b = b+a
  zid : ∀ a : A, 0+a = a
  inv : ∀ a : A, -a+a = 0

variable {A : Type} [AG A]

@[simp] theorem zero_add (a : A) : 0+a=a := AG.zid a
@[simp] theorem add_zero (a : A) : a+0=a := by rw [AG.comm]; exact zero_add a
@[simp] theorem neg_add (a : A) : -a+a=0 := AG.inv a
@[simp] theorem add_neg (a : A) : a+(-a)=0 := by rw [AG.comm]; exact neg_add a

theorem add_left_cancel {a b c : A} (h : a+b=a+c) : b=c := by
  have h' := congrArg (fun x => -a+x) h
  simpa only [← AG.assoc, neg_add, zero_add] using h'

theorem add_right_cancel {a b c : A} (h : a+c=b+c) : a=b := by
  rw [AG.comm a c, AG.comm b c] at h
  exact add_left_cancel h

theorem add_eq_zero_iff (a b : A) : a+b=0 ↔ a= -b := by
  constructor
  · intro h
    apply add_right_cancel (c := b)
    rw [h, neg_add]
  · intro h; rw [h, neg_add]

theorem neg_neg (a : A) : -(-a)=a := by
  apply add_right_cancel (c := -a)
  rw [neg_add,add_neg]

theorem neg_plus (a b : A) : -(a+b)=(-a)+(-b) := by
  apply add_right_cancel (c := a+b)
  rw [neg_add]
  calc
    0 = (-a+a)+(-b+b) := by simp
    _ = (-a + -b) + (a+b) := by
      rw [AG.assoc, ← AG.assoc a (-b) b, AG.comm a (-b), AG.assoc, ← AG.assoc (-a) (-b) (a+b)]

-- All sums are explicit finite sums; no graph-library axioms are used.
def nsmul : Nat → A → A
  | 0, _ => 0
  | n+1, a => a + nsmul n a

@[simp] theorem nsmul_zero (a : A) : nsmul 0 a=0 := rfl
@[simp] theorem nsmul_succ (n : Nat) (a : A) : nsmul (n+1) a=a+nsmul n a := rfl

theorem nsmul_add (n m : Nat) (a : A) : nsmul (n+m) a=nsmul n a+nsmul m a := by
  induction n with
  | zero => simp [Nat.zero_add]
  | succ n ih => rw [Nat.succ_add,nsmul_succ,ih,nsmul_succ,AG.assoc]

theorem nsmul_mul (n m : Nat) (a : A) : nsmul (n*m) a=nsmul n (nsmul m a) := by
  induction n with
  | zero => simp
  | succ n ih => rw [Nat.succ_mul,nsmul_add,ih,nsmul_succ,AG.comm]

def asum : List A → A
  | [] => 0
  | x :: xs => x + asum xs

@[simp] theorem asum_nil : asum ([] : List A) = 0 := rfl
@[simp] theorem asum_cons (x : A) (xs : List A) : asum (x::xs)=x+asum xs := rfl

theorem asum_append (xs ys : List A) : asum (xs++ys)=asum xs+asum ys := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.cons_append,asum_cons,ih,AG.assoc]

theorem asum_const {B : Type} (xs : List B) (a : A) :
    asum (xs.map (fun _ => a))=nsmul xs.length a := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [List.map_cons,asum_cons,List.length_cons,nsmul_succ,ih]

theorem asum_replicate (n : Nat) (a : A) : asum (List.replicate n a)=nsmul n a := by
  induction n with
  | zero => rfl
  | succ n ih => rw [List.replicate_succ,asum_cons,ih,nsmul_succ]

@[simp] theorem nsmul_z (n : Nat) : nsmul n (0:A)=0 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [nsmul_succ,ih,zero_add]

theorem add_shuffle (a b c d : A) : (a+b)+(c+d)=(a+c)+(b+d) := by
  calc
    (a+b)+(c+d) = a+(b+(c+d)) := AG.assoc ..
    _ = a+((b+c)+d) := by rw [AG.assoc b c d]
    _ = a+((c+b)+d) := by rw [AG.comm b c]
    _ = (a+c)+(b+d) := by rw [AG.assoc c b d, ← AG.assoc a c (b+d)]

theorem asum_translate (a : A) (xs : List A) :
    asum (xs.map (fun x=>a+x))=nsmul xs.length a+asum xs := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons,asum_cons,List.length_cons,nsmul_succ,ih]
    exact add_shuffle a x (nsmul xs.length a) (asum xs)

structure Sub (M : A→Prop) : Prop where
  z : M 0
  plus : ∀ {a b}, M a → M b → M (a+b)
  minus : ∀ {a}, M a → M (-a)

theorem sum_mem {M : A→Prop} (hM : Sub M) (xs : List A) (h : ∀ x ∈ xs, M x) : M (asum xs) := by
  induction xs with
  | nil => exact hM.z
  | cons x xs ih =>
    exact hM.plus (h x (by simp)) (ih (fun y hy=> h y (by simp [hy])))

theorem nsmul_mem {M : A→Prop} (hM : Sub M) (n : Nat) {a : A} (h : M a) : M (nsmul n a) := by
  induction n with
  | zero => exact hM.z
  | succ n ih => exact hM.plus h ih

theorem diff_nsmul_mod {M : A→Prop} (hM : Sub M) (a : A) (n t : Nat)
    (ht : M (nsmul t a)) : M (nsmul n a + -(nsmul (n%t) a)) := by
  have e : n = n%t + (n/t)*t := by
    rw [Nat.mul_comm]; exact (Nat.mod_add_div n t).symm
  have e' : nsmul n a = nsmul (n%t) a + nsmul (n/t) (nsmul t a) := by
    conv => lhs; rw [e]
    rw [nsmul_add,nsmul_mul]
  rw [e',AG.comm (nsmul (n%t) a),AG.assoc,add_neg,add_zero]
  exact nsmul_mem hM _ ht

-- A proper labeling of the graph obtained by attaching private paths of
-- length 2 is represented by one core label per edge and one (first,second)
-- pair per port.  No constraints are omitted: each port has two edges.
variable {V : Type} [DecidableEq V]

def incident (E : List (V×V)) (v : V) : List (V×V) :=
  E.filter (fun e => decide (e.1=v ∨ e.2=v))

def degree (E : List (V×V)) (v : V) : Nat := (incident E v).length

structure PortLabelling (V A : Type) where
  core : V×V → A
  ports : V → List (A×A)

def weight (E : List (V×V)) (w : PortLabelling V A) (v : V) : A :=
  asum (((incident E v).map w.core) ++ ((w.ports v).map Prod.fst))

def proper (E : List (V×V)) (w : PortLabelling V A) : Prop :=
  (∀ e ∈ E, weight E w e.1 ≠ weight E w e.2) ∧
  (∀ v p, p ∈ w.ports v → weight E w v ≠ p.1+p.2 ∧ p.1+p.2 ≠ p.2)

def uses (E : List (V×V)) (P : A→Prop) (w : PortLabelling V A) : Prop :=
  (∀ e ∈ E, P (w.core e)) ∧ (∀ v p, p ∈ w.ports v → P p.1 ∧ P p.2)

def sized (L : V→Nat) (w : PortLabelling V A) : Prop := ∀ v, (w.ports v).length=L v

def totalDegree (E : List (V×V)) (L : V→Nat) (v : V) : Nat := degree E v + L v

variable [DecidableEq A]

def second (target x b c : A) : A := if x+b=target then c else b

theorem second_spec (target x b c : A) (hx : x≠0) (hbc : b≠c) :
    (second target x b c=b ∨ second target x b c=c) ∧
    target≠x+second target x b c ∧ x+second target x b c≠second target x b c := by
  have nonzero (y:A) : x+y≠y := by
    intro h; apply hx; apply add_right_cancel (c:=y); simpa only [zero_add] using h
  unfold second
  split
  · rename_i h
    refine ⟨Or.inr rfl,?_,nonzero c⟩
    intro he
    apply hbc
    exact add_left_cancel (h.trans he)
  · rename_i h
    exact ⟨Or.inl rfl,Ne.symm h,nonzero b⟩

-- An arbitrary proper target weight on the core can be extended whenever
-- suitable first labels exist. The two port edges are checked individually.
theorem extend_targets (E : List (V×V)) (L : V→Nat) (P : A→Prop)
    (a b c : A) (ha : P a) (hb : P b) (hc : P c) (hbc : b≠c)
    (target : V→A) (first : V→List A)
    (hl : ∀ v, (first v).length=L v)
    (hp : ∀ v x, x ∈ first v → P x ∧ x≠0)
    (hw : ∀ v, nsmul (degree E v) a + asum (first v)=target v)
    (hproper : ∀ e ∈ E, target e.1≠target e.2) :
    ∃ w : PortLabelling V A, sized L w ∧ uses E P w ∧ proper E w ∧ ∀ v, weight E w v=target v := by
  let w : PortLabelling V A := ⟨fun _=>a,fun v=>(first v).map (fun x=>(x,second (target v) x b c))⟩
  have w_eq (v:V) : weight E w v=target v := by
    unfold weight w
    rw [asum_append,asum_const,List.map_map]
    simp only [Function.comp_def]
    change nsmul ((incident E v).length) a+asum ((first v).map id)=target v
    rw [List.map_id]
    exact hw v
  refine ⟨w,?_,?_,?_,w_eq⟩
  · intro v; simp [w,hl]
  · constructor
    · intro e he; exact ha
    · intro v p h
      change p ∈ (first v).map _ at h
      rcases List.mem_map.mp h with ⟨x,hx,rfl⟩
      refine ⟨(hp v x hx).1,?_⟩
      rcases (second_spec (target v) x b c (hp v x hx).2 hbc).1 with h|h <;> simp [h,hb,hc]
  · constructor
    · intro e he; rw [w_eq,w_eq]; exact hproper e he
    · intro v p h
      change p ∈ (first v).map _ at h
      rcases List.mem_map.mp h with ⟨x,hx,rfl⟩
      rw [w_eq]
      exact (second_spec (target v) x b c (hp v x hx).2 hbc).2

-- Pad a representation by zero differences, then translate by a.  This
-- proves first-label reachability with the actual port-count constraint.
theorem pad_translate (a m : A) (D : A→Prop) (hzero : D 0) (L : Nat)
    (xs : List A) (hlen : xs.length ≤ L) (hs : asum xs=m)
    (hx : ∀ x ∈ xs, D x) :
    ∃ first : List A, first.length=L ∧
      (∀ y ∈ first, ∃ d, D d ∧ y=a+d) ∧ asum first=nsmul L a+m := by
  let ds := xs ++ List.replicate (L-xs.length) (0:A)
  have dl : ds.length=L := by simp [ds]; omega
  have dm : asum ds=m := by simp [ds,asum_append,asum_replicate,hs]
  refine ⟨ds.map (fun x=>a+x),by simp [dl],?_,?_⟩
  · intro y hy
    rcases List.mem_map.mp hy with ⟨x,hx',rfl⟩
    refine ⟨x,?_,rfl⟩
    rcases List.mem_append.mp hx' with h|h
    · exact hx x h
    · rw [(List.mem_replicate.mp h).2]; exact hzero
  · rw [asum_translate,dl,dm]

-- Integer exponent bound in the primary subgroup-capacity calculation.
-- X=|M[p^B]|, Y=|p^B M|, S=sum of r largest invariant exponents,
-- B=next exponent, j=required quotient-order exponent.
theorem primary_capacity_bound (p S r B j X Y : Nat)
    (hS : r*B≤S) (hj : j-B≤S-r*B)
    (hX : X≤p^(r*B)) (hY : Y≤p^(S-r*B-(j-B))) :
    X*Y≤p^(S-(j-B)) := by
  have h := Nat.mul_le_mul hX hY
  rw [← Nat.pow_add] at h
  have e : r*B+(S-r*B-(j-B))=S-(j-B) := by omega
  rwa [e] at h


-- Affine-coset necessity and sufficiency, with the exact edge-list degree
-- (including the port count), not an independently postulated degree code.
theorem diff_trans (x y z : A) : (x+-y)+(y+-z)=x+-z := by
  rw [AG.assoc x (-y) (y+-z), ← AG.assoc (-y) y (-z), neg_add,zero_add]

theorem sum_differences {M : A→Prop} (hM : Sub M) (a : A) (xs : List A)
    (hx : ∀ x ∈ xs, M (x+-a)) : M (asum xs + -(nsmul xs.length a)) := by
  induction xs with
  | nil => simpa [nsmul_zero] using hM.z
  | cons x xs ih =>
    simp only [asum_cons,List.length_cons,nsmul_succ,neg_plus,add_shuffle]
    exact hM.plus (hx x (by simp)) (ih (fun y hy=>hx y (by simp [hy])))

def residueColorable (E : List (V×V)) (L : V→Nat) (M : A→Prop) (t : Nat) : Prop :=
  ∃ color : V→A, (∀ v, M (color v)) ∧
    (∀ e ∈ E, totalDegree E L e.1 % t=totalDegree E L e.2 % t → color e.1≠color e.2)

theorem affine_necessity (E : List (V×V)) (L : V→Nat) (M : A→Prop) (hM : Sub M)
    (a : A) (t : Nat) (ht : M (nsmul t a))
    (w : PortLabelling V A) (hs : sized L w) (hp : uses E (fun x=>M (x+-a)) w)
    (hproper : proper E w) : residueColorable E L M t := by
  let color := fun v=> weight E w v + -(nsmul (totalDegree E L v % t) a)
  have cm (v : V) : M (color v) := by
    let xs := ((incident E v).map w.core) ++ ((w.ports v).map Prod.fst)
    have hl : xs.length=totalDegree E L v := by simp [xs,totalDegree,degree,hs v]
    have hx : ∀ x ∈ xs, M (x+-a) := by
      intro x hx
      rcases List.mem_append.mp hx with hc|hc
      · rcases List.mem_map.mp hc with ⟨e,he,rfl⟩
        exact hp.1 e (List.mem_filter.mp he).1
      · rcases List.mem_map.mp hc with ⟨p,hp',rfl⟩
        exact (hp.2 v p hp').1
    have hm := sum_differences hM a xs hx
    rw [hl] at hm
    change M (weight E w v + -(nsmul (totalDegree E L v) a)) at hm
    have hmod := diff_nsmul_mod hM a (totalDegree E L v) t ht
    have hc := hM.plus hm hmod
    rw [diff_trans] at hc
    exact hc
  refine ⟨color,cm,?_⟩
  intro e he hres hcol
  apply hproper.1 e he
  apply add_right_cancel (c:= -(nsmul (totalDegree E L e.2 % t) a))
  dsimp [color] at hcol
  rwa [hres] at hcol

theorem sub_eq_of_add_eq {x y m n : A} (h : x+m=y+n) : x+-y=n+-m := by
  apply add_right_cancel (c:=y+m)
  calc
    (x+-y)+(y+m) = x+m := by rw [AG.assoc x (-y) (y+m), ← AG.assoc (-y) y m,neg_add,zero_add]
    _ = y+n := h
    _ = (n+-m)+(y+m) := by rw [add_shuffle,neg_add,add_zero,AG.comm n y]

def affinePalette (D : A→Prop) (a x : A) : Prop := ∃ d, D d ∧ x=a+d

theorem affine_sufficiency (E : List (V×V)) (L : V→Nat)
    (M D : A→Prop) (hM : Sub M) (h0 : D 0)
    (a b c : A) (hb : affinePalette D a b) (hc : affinePalette D a c) (hbc : b≠c)
    (hnz : ∀ d, D d → a+d≠0)
    (t : Nat) (ht0 : 0<t) (ht : M (nsmul t a))
    (horder : ∀ i j, i<t → j<t → i≠j → ¬M (nsmul i a + -(nsmul j a)))
    (hrep : ∀ v m, M m → ∃ xs : List A, xs.length≤L v ∧ asum xs=m ∧ ∀ x ∈ xs,D x)
    (hcolor : residueColorable E L M t) :
    ∃ w : PortLabelling V A, sized L w ∧ uses E (affinePalette D a) w ∧ proper E w := by
  rcases hcolor with ⟨color,cm,cp⟩
  let target := fun v=> nsmul (totalDegree E L v % t) a + color v
  have tproper : ∀ e ∈ E, target e.1≠target e.2 := by
    intro e he heq
    by_cases h : totalDegree E L e.1%t=totalDegree E L e.2%t
    · apply cp e he h
      dsimp [target] at heq
      rw [h] at heq
      exact add_left_cancel heq
    · apply horder _ _ (Nat.mod_lt _ ht0) (Nat.mod_lt _ ht0) h
      have hd := sub_eq_of_add_eq heq
      rw [hd]
      exact hM.plus (cm e.2) (hM.minus (cm e.1))
  have firstExists (v:V) : ∃ xs : List A, xs.length=L v ∧
      (∀ x ∈ xs, affinePalette D a x ∧ x≠0) ∧
      nsmul (degree E v) a + asum xs=target v := by
    let m := target v + -(nsmul (totalDegree E L v) a)
    have hm : M m := by
      have h := hM.minus (diff_nsmul_mod hM a (totalDegree E L v) t ht)
      rw [neg_plus,neg_neg,AG.comm] at h
      have hh := hM.plus h (cm v)
      rw [AG.assoc,AG.comm (-(nsmul (totalDegree E L v) a)),← AG.assoc] at hh
      exact hh
    rcases hrep v m hm with ⟨ds,dl,dm,hd⟩
    rcases pad_translate a m D h0 (L v) ds dl dm hd with ⟨xs,xl,xp,xs_sum⟩
    refine ⟨xs,xl,?_,?_⟩
    · intro x hx
      rcases xp x hx with ⟨d,hd',rfl⟩
      exact ⟨⟨d,hd',rfl⟩,hnz d hd'⟩
    · rw [xs_sum,← AG.assoc,← nsmul_add]
      change nsmul (totalDegree E L v) a + (target v + -(nsmul (totalDegree E L v) a))=target v
      rw [AG.comm (target v) _,← AG.assoc,add_neg,zero_add]
  let first := fun v=>Classical.choose (firstExists v)
  have hf (v:V) := Classical.choose_spec (firstExists v)
  rcases extend_targets E L (affinePalette D a) a b c ⟨0,h0,(add_zero a).symm⟩ hb hc hbc
      target first (fun v=>(hf v).1) (fun v x hx=>(hf v).2.1 x hx) (fun v=>(hf v).2.2) tproper
    with ⟨w,hs,hu,hp,_⟩
  exact ⟨w,hs,hu,hp⟩

theorem exact_affine_port_reduction (E : List (V×V)) (L : V→Nat)
    (M D : A→Prop) (hM : Sub M) (h0 : D 0) (hDM : ∀ d,D d→M d)
    (a b c : A) (hb : affinePalette D a b) (hc : affinePalette D a c) (hbc : b≠c)
    (hnz : ∀ d,D d→a+d≠0)
    (t : Nat) (ht0 : 0<t) (ht : M (nsmul t a))
    (horder : ∀ i j, i<t → j<t → i≠j → ¬M (nsmul i a + -(nsmul j a)))
    (hrep : ∀ v m, M m → ∃ xs : List A, xs.length≤L v ∧ asum xs=m ∧ ∀ x ∈ xs,D x) :
    (∃ w : PortLabelling V A, sized L w ∧ uses E (affinePalette D a) w ∧ proper E w) ↔
    residueColorable E L M t := by
  constructor
  · rintro ⟨w,hs,hp,hpr⟩
    have hsub {x:A} (hx : affinePalette D a x) : M (x+-a) := by
      rcases hx with ⟨d,hd,rfl⟩
      rw [AG.comm a d,AG.assoc,add_neg,add_zero]
      exact hDM d hd
    exact affine_necessity E L M hM a t ht w hs
      ⟨fun e he=>hsub (hp.1 e he),fun v p hh=>⟨hsub (hp.2 v p hh).1,hsub (hp.2 v p hh).2⟩⟩ hpr
  · exact affine_sufficiency E L M D hM h0 a b c hb hc hbc hnz t ht0 ht horder hrep

#print axioms primary_capacity_bound
#print axioms diff_nsmul_mod
#print axioms extend_targets
#print axioms pad_translate
#print axioms affine_necessity
#print axioms affine_sufficiency
#print axioms exact_affine_port_reduction
end PaletteDegreePorts47
