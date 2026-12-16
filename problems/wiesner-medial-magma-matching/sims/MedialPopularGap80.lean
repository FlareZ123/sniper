import Std

namespace MedialPopularGap80

universe u v

def total {A : Type u} : List A -> (A -> Nat) -> Nat
  | [], _ => 0
  | a :: as, f => f a + total as f

@[simp] theorem total_nil {A : Type u} (f : A -> Nat) : total [] f = 0 := rfl
@[simp] theorem total_cons {A : Type u} (a : A) (as : List A) (f : A -> Nat) :
    total (a::as) f = f a + total as f := rfl

theorem total_congr {A : Type u} (as : List A) {f g : A -> Nat}
    (h : forall a, a ∈ as -> f a = g a) : total as f = total as g := by
  induction as with
  | nil => rfl
  | cons a as ih =>
    simp only [total_cons]
    rw [h a (by simp), ih (fun b hb => h b (by simp [hb]))]

theorem total_le {A : Type u} (as : List A) {f g : A -> Nat}
    (h : forall a, a ∈ as -> f a <= g a) : total as f <= total as g := by
  induction as with
  | nil => simp
  | cons a as ih =>
    exact Nat.add_le_add (h a (by simp)) (ih (fun b hb => h b (by simp [hb])))

theorem total_add {A : Type u} (as : List A) (f g : A -> Nat) :
    total as (fun a => f a + g a) = total as f + total as g := by
  induction as <;> simp only [total_nil,total_cons, *] <;> omega

theorem total_mul_left {A : Type u} (as : List A) (k : Nat) (f : A -> Nat) :
    total as (fun a => k*f a) = k*total as f := by
  induction as <;> simp [Nat.mul_add, *]

theorem total_mul_right {A : Type u} (as : List A) (k : Nat) (f : A -> Nat) :
    total as (fun a => f a*k) = total as f*k := by
  induction as <;> simp [Nat.add_mul, *]

@[simp] theorem total_const {A : Type u} (as : List A) (k : Nat) :
    total as (fun _ => k) = as.length*k := by
  induction as with
  | nil => simp
  | cons a as ih => simp [ih,Nat.add_mul]; omega

theorem total_swap {A : Type u} {B : Type v} (as : List A) (bs : List B)
    (f : A -> B -> Nat) : total as (fun a => total bs (f a)) =
      total bs (fun b => total as (fun a => f a b)) := by
  induction as with
  | nil => simp
  | cons a as ih => simp only [total_cons,ih,total_add]

theorem total_filter {A : Type u} (as : List A) (p : A -> Bool) (f : A -> Nat) :
    total (as.filter p) f = total as (fun a => if p a then f a else 0) := by
  induction as with
  | nil => rfl
  | cons a as ih => cases h : p a <;> simp [h,ih]

theorem total_diag {A : Type u} [DecidableEq A] (as : List A) (hn : as.Nodup)
    (a : A) (f : A -> Nat) : total as (fun b => if b=a then f b else 0) =
      if a ∈ as then f a else 0 := by
  induction as with
  | nil => simp
  | cons b bs ih =>
    have hp := List.nodup_cons.mp hn
    by_cases he : b=a
    . subst b; simp [ih hp.2,hp.1]
    . have hne : Not (a=b) := Ne.symm he
      simp [he,hne,ih hp.2]

theorem total_offdiag {A : Type u} [DecidableEq A] (as : List A) (hn : as.Nodup)
    (f : A -> A -> Nat) :
    total as (fun a => total as (f a)) = total as (fun a => f a a) +
      total as (fun a => total as (fun b => if b=a then 0 else f a b)) := by
  rw [←total_add]
  apply total_congr
  intro a ha
  have hd := total_diag as hn a (f a)
  rw [if_pos ha] at hd
  rw [←hd,←total_add]
  apply total_congr
  intro b hb
  by_cases h : b=a <;> simp [h]

theorem total_offdiag_const {A : Type u} [DecidableEq A] (as : List A) (hn : as.Nodup) :
    total as (fun a => total as (fun b => if b=a then 0 else 1)) = as.length*(as.length-1) := by
  have h := total_offdiag as hn (fun _ _ => 1)
  simp only [total_const,Nat.mul_one] at h
  have he : as.length*as.length = as.length + as.length*(as.length-1) := by
    cases hlen : as.length with
    | zero => simp
    | succ k => simp [Nat.succ_mul,Nat.mul_succ]; omega
  omega

theorem two_mul_le_sq (a b : Nat) : 2*a*b <= a*a+b*b := by
  by_cases h : a<=b
  . obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le h
    rw [hd]
    have he : a*a+(a+d)*(a+d) = 2*a*(a+d)+d*d := by grind
    rw [he]; omega
  . have hb : b<=a := by omega
    obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le hb
    rw [hd]
    have he : (b+d)*(b+d)+b*b = 2*(b+d)*b+d*d := by grind
    rw [he]; omega

theorem cauchy {A : Type u} (as : List A) (f : A -> Nat) :
    total as f * total as f <= as.length * total as (fun a => f a*f a) := by
  have h := total_le as (f := fun a => total as (fun b => 2*f a*f b))
    (g := fun a => total as (fun b => f a*f a+f b*f b))
    (fun a ha => total_le as (fun b hb => two_mul_le_sq (f a) (f b)))
  have hl : total as (fun a => total as (fun b => 2*f a*f b)) = 2*(total as f*total as f) := by
    simp only [total_mul_left]
    rw [total_mul_right,total_mul_left]
    grind
  have hr : total as (fun a => total as (fun b => f a*f a+f b*f b)) =
      2*(as.length*total as (fun a => f a*f a)) := by
    simp only [total_add,total_const,total_mul_left]
    grind
  rw [hl,hr] at h
  omega


theorem total_product {A : Type u} (as : List A) (f g : A -> Nat) :
    total as f * total as g = total as (fun a => total as (fun b => f a*g b)) := by
  simp only [total_mul_left,total_mul_right]

def rowDegree {A : Type u} {B : Type v} (bs : List B) (p : A -> B -> Nat) (a : A) :=
  total bs (p a)
def colDegree {A : Type u} {B : Type v} (as : List A) (p : A -> B -> Nat) (z : B) :=
  total as (fun a => p a z)
def rowMeet {A : Type u} {B : Type v} (bs : List B) (p : A -> B -> Nat) (a b : A) :=
  total bs (fun z => p a z*p b z)
def colMeet {A : Type u} {B : Type v} (as : List A) (p : A -> B -> Nat) (z w : B) :=
  total as (fun a => p a z*p a w)

def sq (n : Nat) := n*n
def fac2 (n : Nat) := n*(n-1)

theorem sq_eq_fac2_add (n : Nat) : sq n = fac2 n+n := by
  cases n <;> simp [sq,fac2,Nat.succ_mul,Nat.mul_succ] <;> omega

def off {A : Type u} [DecidableEq A] (as : List A) (f : A -> A -> Nat) :=
  total as (fun a => total as (fun b => if b=a then 0 else f a b))

theorem off_le {A : Type u} [DecidableEq A] (as : List A) {f g : A -> A -> Nat}
    (h : forall a, a ∈ as -> forall b, b ∈ as -> Not (b=a) -> f a b <= g a b) :
    off as f <= off as g := by
  unfold off
  apply total_le
  intro a ha
  apply total_le
  intro b hb
  by_cases he : b=a
  . simp [he]
  . simpa [he] using h a ha b hb he

theorem off_add {A : Type u} [DecidableEq A] (as : List A) (f g : A -> A -> Nat) :
    off as (fun a b => f a b+g a b) = off as f+off as g := by
  unfold off
  rw [←total_add]
  apply total_congr
  intro a ha
  rw [←total_add]
  apply total_congr
  intro b hb
  by_cases h : b=a <;> simp [h]

theorem off_const {A : Type u} [DecidableEq A] (as : List A) (hn : as.Nodup) :
    off as (fun _ _ => 1) = fac2 as.length := total_offdiag_const as hn

theorem incidence_mass {A : Type u} {B : Type v} (as : List A) (bs : List B)
    (p : A -> B -> Nat) : total as (rowDegree bs p) = total bs (colDegree as p) := by
  exact total_swap as bs p

theorem gram_first {A : Type u} {B : Type v} (as : List A) (bs : List B)
    (p : A -> B -> Nat) : total as (fun a => total as (rowMeet bs p a)) =
      total bs (fun z => sq (colDegree as p z)) := by
  unfold rowMeet colDegree sq
  calc
    _ = total as (fun a => total bs (fun z => total as (fun b => p a z*p b z))) := by
      apply total_congr; intro a ha; exact total_swap as bs _
    _ = total bs (fun z => total as (fun a => total as (fun b => p a z*p b z))) := total_swap as bs _
    _ = _ := by
      apply total_congr; intro z hz; exact (total_product as _ _).symm

theorem gram_first_transpose {A : Type u} {B : Type v} (as : List A) (bs : List B)
    (p : A -> B -> Nat) : total bs (fun z => total bs (colMeet as p z)) =
      total as (fun a => sq (rowDegree bs p a)) := gram_first bs as (fun z a => p a z)

theorem gram_square {A : Type u} {B : Type v} (as : List A) (bs : List B)
    (p : A -> B -> Nat) : total as (fun a => total as (fun b => sq (rowMeet bs p a b))) =
      total bs (fun z => total bs (fun w => sq (colMeet as p z w))) := by
  let f := fun (a b : A) (z w : B) => (p a z*p b z)*(p a w*p b w)
  calc
    _ = total as (fun a => total as (fun b => total bs (fun z => total bs (f a b z)))) := by
      apply total_congr; intro a ha; apply total_congr; intro b hb
      exact total_product bs _ _
    _ = total as (fun a => total bs (fun z => total as (fun b => total bs (f a b z)))) := by
      apply total_congr; intro a ha; exact total_swap as bs _
    _ = total bs (fun z => total as (fun a => total as (fun b => total bs (f a b z)))) := total_swap as bs _
    _ = total bs (fun z => total as (fun a => total bs (fun w => total as (fun b => f a b z w)))) := by
      apply total_congr; intro z hz; apply total_congr; intro a ha; exact total_swap as bs _
    _ = total bs (fun z => total bs (fun w => total as (fun a => total as (fun b => f a b z w)))) := by
      apply total_congr; intro z hz; exact total_swap as bs _
    _ = total bs (fun z => total bs (fun w => total as (fun a => total as (fun b => (p a z*p a w)*(p b z*p b w))))) := by
      apply total_congr; intro z hz; apply total_congr; intro w hw
      apply total_congr; intro a ha; apply total_congr; intro b hb
      dsimp [f]; grind
    _ = _ := by
      apply total_congr; intro z hz; apply total_congr; intro w hw
      exact (total_product as _ _).symm

theorem rowMeet_diag {A : Type u} {B : Type v} (bs : List B) (p : A -> B -> Nat)
    (h : forall a z, p a z <= 1) (a : A) : rowMeet bs p a a = rowDegree bs p a := by
  unfold rowMeet rowDegree
  apply total_congr; intro z hz; have hp := h a z
  have he : Or (p a z = 0) (p a z = 1) := by omega
  cases he <;> simp [*]

theorem colMeet_diag {A : Type u} {B : Type v} (as : List A) (p : A -> B -> Nat)
    (h : forall a z, p a z <= 1) (z : B) : colMeet as p z z = colDegree as p z :=
  rowMeet_diag as (fun z a => p a z) (fun z a => h a z) z

theorem total_fac2_add {A : Type u} (as : List A) (f : A -> Nat) :
    total as (fun a => sq (f a)) = total as (fun a => fac2 (f a))+total as f := by
  simp only [sq_eq_fac2_add,total_add]

theorem off_fac2_add {A : Type u} [DecidableEq A] (as : List A) (f : A -> A -> Nat) :
    off as (fun a b => sq (f a b)) = off as (fun a b => fac2 (f a b))+off as f := by
  simp only [sq_eq_fac2_add,off_add]

-- Ordered distinct row pairs and ordered distinct color pairs have the same
-- second factorial incidence count. No approximation or omitted diagonal.
theorem factorial_second {A : Type u} {B : Type v} [DecidableEq A] [DecidableEq B]
    (as : List A) (bs : List B) (ha : as.Nodup) (hb : bs.Nodup)
    (p : A -> B -> Nat) (hp : forall a z, p a z <= 1) :
    off as (fun a b => fac2 (rowMeet bs p a b)) =
    off bs (fun z w => fac2 (colMeet as p z w)) := by
  have h0 := gram_first as bs p
  have h1 := gram_first_transpose as bs p
  have h2 := gram_square as bs p
  have h3 := incidence_mass as bs p
  rw [total_offdiag as ha (rowMeet bs p)] at h0
  rw [total_offdiag bs hb (colMeet as p)] at h1
  rw [total_offdiag as ha (fun a b => sq (rowMeet bs p a b)),
      total_offdiag bs hb (fun z w => sq (colMeet as p z w))] at h2
  simp only [rowMeet_diag bs p hp,colMeet_diag as p hp] at h0 h1 h2
  change total as (rowDegree bs p) + off as (rowMeet bs p) = _ at h0
  change total bs (colDegree as p) + off bs (colMeet as p) = _ at h1
  change total as (fun a => sq (rowDegree bs p a)) + off as (fun a b => sq (rowMeet bs p a b)) =
    total bs (fun z => sq (colDegree as p z)) + off bs (fun z w => sq (colMeet as p z w)) at h2
  rw [off_fac2_add,off_fac2_add] at h2
  omega


theorem row_first_off {A : Type u} {B : Type v} [DecidableEq A]
    (as : List A) (bs : List B) (ha : as.Nodup) (p : A -> B -> Nat)
    (hp : forall a z, p a z <= 1) :
    off as (rowMeet bs p) = total bs (fun z => fac2 (colDegree as p z)) := by
  have h := gram_first as bs p
  rw [total_offdiag as ha (rowMeet bs p),total_fac2_add] at h
  simp only [rowMeet_diag bs p hp] at h
  have hi := incidence_mass as bs p
  change total as (rowDegree bs p) + off as (rowMeet bs p) = _ at h
  omega

theorem color_first_off {A : Type u} {B : Type v} [DecidableEq B]
    (as : List A) (bs : List B) (hb : bs.Nodup) (p : A -> B -> Nat)
    (hp : forall a z, p a z <= 1) :
    off bs (colMeet as p) = total as (fun a => fac2 (rowDegree bs p a)) :=
  row_first_off bs as hb (fun z a => p a z) (fun z a => hp a z)

-- Cauchy's exact bound for a family whose distinct members meet in <= 1 color.
theorem one_intersection_capacity {A : Type u} {B : Type v} [DecidableEq A]
    (as : List A) (bs : List B) (ha : as.Nodup) (p : A -> B -> Nat)
    (hp : forall a z, p a z <= 1)
    (hm : forall a, a ∈ as -> forall b, b ∈ as -> Not (b=a) -> rowMeet bs p a b <= 1) :
    sq (total bs (colDegree as p)) <=
      bs.length*(total bs (colDegree as p)+fac2 as.length) := by
  have h1 := off_le as hm
  rw [off_const as ha,row_first_off as bs ha p hp] at h1
  have hc := cauchy bs (colDegree as p)
  change sq (total bs (colDegree as p)) <= bs.length*total bs (fun z => sq (colDegree as p z)) at hc
  rw [total_fac2_add] at hc
  exact Nat.le_trans hc (Nat.mul_le_mul_left _ (by omega))

-- The companion color-pair packing inequality, proved without division.
theorem one_intersection_pair_budget {A : Type u} {B : Type v} [DecidableEq A] [DecidableEq B]
    (as : List A) (bs : List B) (ha : as.Nodup) (hb : bs.Nodup) (p : A -> B -> Nat)
    (hp : forall a z, p a z <= 1)
    (hm : forall a, a ∈ as -> forall b, b ∈ as -> Not (b=a) -> rowMeet bs p a b <= 1) :
    total as (fun a => fac2 (rowDegree bs p a)) <= fac2 bs.length := by
  have hz : off as (fun a b => fac2 (rowMeet bs p a b)) <= off as (fun _ _ => 0) := by
    apply off_le as
    intro a ha b hb he
    have h := hm a ha b hb he
    have hh : Or (rowMeet bs p a b = 0) (rowMeet bs p a b = 1) := by omega
    cases hh <;> simp [fac2, *]
  have hz0 : off as (fun _ _ => 0) = 0 := by
    unfold off
    simp only [ite_self]
    simp [total_const]
  rw [hz0,factorial_second as bs ha hb p hp] at hz
  have hbnd : off bs (colMeet as p) <= off bs (fun z w => 1+fac2 (colMeet as p z w)) := by
    apply off_le bs
    intro z hz w hw hzw
    generalize colMeet as p z w = k
    cases k with
    | zero => simp [fac2]
    | succ k =>
      cases k with
      | zero => simp [fac2]
      | succ k =>
        simp [fac2,Nat.succ_mul,Nat.mul_succ]
        omega
  rw [off_add,off_const bs hb,color_first_off as bs hb p hp] at hbnd
  omega

-- All ordered distinct pair-color incidences, with the exact diagonal error.
theorem off_cauchy {A : Type u} [DecidableEq A] (as : List A) (f : A -> A -> Nat) :
    sq (off as f) <= sq as.length * off as (fun a b => sq (f a b)) := by
  unfold off sq
  let g := fun a b => if b=a then 0 else f a b
  have h := cauchy as (fun a => total as (g a))
  have hg : total as (fun a => total as (g a)*total as (g a)) <=
      as.length*total as (fun a => total as (fun b => g a b*g a b)) := by
    rw [←total_mul_left]
    exact total_le as (fun a ha => cauchy as (g a))
  have hc := Nat.mul_le_mul_left as.length hg
  have hsum : total as (fun a => total as (fun b => g a b*g a b)) =
      total as (fun a => total as (fun b => if b=a then 0 else f a b*f a b)) := by
    apply total_congr; intro a ha; apply total_congr; intro b hb
    by_cases h : b=a <;> simp [g,h]
  rw [hsum] at hc
  exact Nat.le_trans h (by simpa [g,Nat.mul_assoc] using hc)

theorem second_lower_exact {A : Type u} {B : Type v} [DecidableEq A] [DecidableEq B]
    (as : List A) (bs : List B) (ha : as.Nodup) (hb : bs.Nodup) (p : A -> B -> Nat)
    (hp : forall a z, p a z <= 1) :
    sq (total as (fun a => fac2 (rowDegree bs p a))) <= sq bs.length *
      (off as (fun a b => fac2 (rowMeet bs p a b)) + total as (fun a => fac2 (rowDegree bs p a))) := by
  have h := off_cauchy bs (colMeet as p)
  rw [off_fac2_add,←factorial_second as bs ha hb p hp,color_first_off as bs hb p hp] at h
  exact h

-- Under pairwise meet <= 2 the mean meet is precisely coverage plus half
-- the second factorial moment.
theorem two_intersection_identity {A : Type u} {B : Type v} [DecidableEq A]
    (as : List A) (bs : List B) (p : A -> B -> Nat)
    (hm : forall a, a ∈ as -> forall b, b ∈ as -> Not (b=a) -> rowMeet bs p a b <= 2) :
    2*off as (rowMeet bs p) =
    2*off as (fun a b => if 0 < rowMeet bs p a b then 1 else 0) +
      off as (fun a b => fac2 (rowMeet bs p a b)) := by
  have he : off as (fun a b => 2*rowMeet bs p a b) =
      off as (fun a b => 2*(if 0 < rowMeet bs p a b then 1 else 0)+fac2 (rowMeet bs p a b)) := by
    have hs (k : Nat) (hk : k <= 2) : 2*k = 2*(if 0 < k then 1 else 0)+fac2 k := by
      have hh : Or (k=0) (Or (k=1) (k=2)) := by omega
      rcases hh with he | he | he <;> subst k <;> decide
    apply Nat.le_antisymm <;> apply off_le as <;> intro a ha b hb hn
    . exact Nat.le_of_eq (hs _ (hm a ha b hb hn))
    . exact Nat.le_of_eq (hs _ (hm a ha b hb hn)).symm
  -- Avoid arithmetic on filtered list lengths: distribute multiplication through off.
  have hm2 (f : A -> A -> Nat) : off as (fun a b => 2*f a b) = 2*off as f := by
    unfold off
    simp only [←total_mul_left]
    apply total_congr; intro a ha; apply total_congr; intro b hb
    by_cases h : b=a <;> simp [h]
  rw [off_add,hm2,hm2] at he
  exact he


def rowsAt {A : Type u} {B : Type v} (as : List A) (p : A -> B -> Nat) (z : B) :=
  as.filter (fun a => decide (p a z=1))
def otherColors {B : Type v} [DecidableEq B] (bs : List B) (z : B) :=
  bs.filter (fun w => decide (Not (w=z)))

theorem otherColors_length_le {B : Type v} [DecidableEq B] (bs : List B) (z : B) :
    (otherColors bs z).length <= bs.length := List.length_filter_le _ _

theorem remove_color {B : Type v} [DecidableEq B] (bs : List B) (hn : bs.Nodup)
    (z : B) (hz : z ∈ bs) (f : B -> Nat) :
    total bs f = f z+total (otherColors bs z) f := by
  have hd := total_diag bs hn z f
  rw [if_pos hz] at hd
  rw [←hd,otherColors,total_filter,←total_add]
  apply total_congr
  intro w hw
  by_cases h : w=z <;> simp [h]

theorem conditional_meet_le_one {A : Type u} {B : Type v} [DecidableEq A] [DecidableEq B]
    (as : List A) (bs : List B) (hb : bs.Nodup) (p : A -> B -> Nat)
    (hm : forall a, a ∈ as -> forall b, b ∈ as -> Not (b=a) -> rowMeet bs p a b <= 2)
    (z : B) (hz : z ∈ bs) (a : A) (ha : a ∈ rowsAt as p z)
    (b : A) (hbr : b ∈ rowsAt as p z) (hne : Not (b=a)) :
    rowMeet (otherColors bs z) p a b <= 1 := by
  have hpa : And (a ∈ as) (p a z=1) := by simpa [rowsAt] using ha
  have hpb : And (b ∈ as) (p b z=1) := by simpa [rowsAt] using hbr
  have h := hm a hpa.1 b hpb.1 hne
  unfold rowMeet at h |- 
  rw [remove_color bs hb z hz (fun w => p a w*p b w),hpa.2,hpb.2,Nat.one_mul] at h
  omega

-- Both conditional packing inequalities used in the proof, with the
-- conditioning literal (the row must actually contain the fixed color).
theorem conditional_packing {A : Type u} {B : Type v} [DecidableEq A] [DecidableEq B]
    (as : List A) (bs : List B) (ha : as.Nodup) (hb : bs.Nodup) (p : A -> B -> Nat)
    (hp : forall a z, p a z <= 1)
    (hm : forall a, a ∈ as -> forall b, b ∈ as -> Not (b=a) -> rowMeet bs p a b <= 2)
    (z : B) (hz : z ∈ bs) :
    let rows := rowsAt as p z
    let cols := otherColors bs z
    let I := total cols (colDegree rows p)
    And (sq I <= cols.length*(I+fac2 rows.length))
        (total rows (fun a => fac2 (rowDegree cols p a)) <= fac2 cols.length) := by
  dsimp
  have hA : (rowsAt as p z).Nodup := by
    unfold rowsAt; exact ha.filter _
  have hB : (otherColors bs z).Nodup := by
    unfold otherColors; exact hb.filter _
  exact And.intro
    (one_intersection_capacity _ _ hA p hp (conditional_meet_le_one as bs hb p hm z hz))
    (one_intersection_pair_budget _ _ hA hB p hp (conditional_meet_le_one as bs hb p hm z hz))

theorem degree_square_scalar (d threshold upper : Nat) (hd : d <= upper) :
    d*d <= threshold*d+upper*(d-threshold) := by
  by_cases ht : d <= threshold
  . have h := Nat.mul_le_mul_right d ht
    have he : d-threshold = 0 := by omega
    simpa [he] using h
  . have h := Nat.mul_le_mul_right (d-threshold) hd
    have he : threshold*d+d*(d-threshold)=d*d := by
      have he0 : threshold+(d-threshold)=d := by omega
      calc
        _ = d*(threshold+(d-threshold)) := by rw [Nat.mul_add,Nat.mul_comm threshold d]
        _ = d*d := by rw [he0]
    omega

theorem degree_square_envelope {A : Type u} (as : List A) (d D : A -> Nat)
    (threshold upper : Nat)
    (hd : forall a, a ∈ as -> d a <= upper)
    (hD : forall a, a ∈ as -> And (threshold <= D a) (d a <= D a)) :
    total as (fun a => d a*d a) <=
      threshold*total as D+upper*total as (fun a => D a-threshold) := by
  rw [←total_mul_left,←total_mul_left,←total_add]
  apply total_le
  intro a ha
  have h := degree_square_scalar (d a) threshold upper (hd a ha)
  exact Nat.le_trans h (Nat.add_le_add (Nat.mul_le_mul_left _ (hD a ha).2)
    (Nat.mul_le_mul_left _ (Nat.sub_le_sub_right (hD a ha).2 _)))

theorem total_ge_of_mem {A : Type u} (as : List A) (f : A -> Nat) (a : A) (ha : a ∈ as) :
    f a <= total as f := by
  induction as with
  | nil => simp at ha
  | cons b bs ih =>
    simp only [List.mem_cons] at ha
    rcases ha with h | h
    . subst b; simp
    . have he := ih h; simp only [total_cons]; omega

-- Exact symmetric-cell coverage. p encodes membership in the selected high
-- supports (zero for unselected rows); any marked product must be in bs.
theorem symmetric_coverage {A : Type u} {B : Type v} [DecidableEq A]
    (as : List A) (bs : List B) (ha : as.Nodup) (op : A -> A -> B)
    (comm : forall a b, op a b=op b a) (p : A -> B -> Nat)
    (hp : forall a z, p a z<=1)
    (hm : forall a, a ∈ as -> forall b, b ∈ as -> p a (op a b)=1 -> op a b ∈ bs) :
    2*total as (fun a => total as (fun b => p a (op a b))) <=
      as.length*as.length+as.length+
      off as (fun a b => if 0 < rowMeet bs p a b then 1 else 0) := by
  let marked := fun a b => p a (op a b)
  let covered := fun a b => if 0 < rowMeet bs p a b then 1 else 0
  have hpnt : forall a, a ∈ as -> forall b, b ∈ as ->
      marked a b+marked b a <= 1+covered a b := by
    intro a ha b hb
    have h1 := hp a (op a b); have h2 := hp b (op b a)
    by_cases h : marked a b+marked b a <= 1
    . dsimp [marked,covered] at *; omega
    . have he1 : p a (op a b)=1 := by dsimp [marked] at h; omega
      have he2 : p b (op b a)=1 := by dsimp [marked] at h; omega
      have he3 : p b (op a b)=1 := by rw [comm]; exact he2
      have hz := hm a ha b hb he1
      have hmeet := total_ge_of_mem bs (fun z => p a z*p b z) (op a b) hz
      rw [he1,he3,Nat.one_mul] at hmeet
      have hpos : 0 < rowMeet bs p a b := by unfold rowMeet; omega
      simp [marked,covered,he1,he2,hpos]
  have hs := total_le as (f := fun a => total as (fun b => marked a b+marked b a))
      (g := fun a => total as (fun b => 1+covered a b))
      (fun a ha => total_le as (fun b hb => hpnt a ha b hb))
  simp only [total_add] at hs
  rw [total_swap as as (fun a b => marked b a)] at hs
  have hdiag := total_offdiag as ha covered
  have hdiagBound : total as (fun a => covered a a) <= as.length := by
    rw [←Nat.mul_one as.length,←total_const]
    apply total_le; intro a ha; unfold covered; split <;> omega
  have hc : total as (fun _ => as.length) = as.length*as.length := total_const as _
  change total as (fun a => total as (marked a)) + total as (fun a => total as (marked a)) <=
    total as (fun _ => total as (fun _ => 1)) + total as (fun a => total as (covered a)) at hs
  simp only [total_const,Nat.mul_one] at hs
  change total as (fun a => total as (covered a)) = total as (fun a => covered a a)+off as covered at hdiag
  change 2*total as (fun a => total as (marked a)) <= _+_+off as covered
  omega


-- Exact rational certificate for the limiting contradiction.
def t : Rat := 497/1000
def s : Rat := 482/1000
def lam : Rat := 9/50
def beta : Rat := 1/4000
def gap : Rat := 7/10000000000
def delta : Rat := beta*(1+t/(t-s))
def p0 : Rat := 1-delta
def gamma : Rat := 1-delta/lam
def kappa : Rat := 2*(1-lam)
def upperBound : Rat := s/t+(p0/t-4*s*p0^2)/(2*t^2*s^2*kappa^2)
def lowerBound : Rat := 2*gamma-1+8*gamma^2*p0^4*t^2*s^2

theorem threshold_ranges : And (1/3 < t) (And (t < 1/2) (And (0<s) (And (s<t) (And (0<lam) (lam<1))))) := by
  decide +kernel

theorem beta_margin : t*gap/(1-2*t) < beta^2 := by decide +kernel

theorem gamma_positive : And (0 < gamma) (And (0 < p0) (kappa <= 2*p0)) := by decide +kernel

theorem excess_monotone_margin : 1/t <= 8*s*p0 := by decide +kernel

theorem numerical_contradiction : upperBound < lowerBound := by decide +kernel

theorem energy_identity (x t : Rat) :
    (1-2*t)*x^2+2*t*(1-x)^2 = 2*t*(1-2*t)+(x-2*t)^2 := by grind

theorem loss_identity (c t : Rat) (hc : 0<=c) (ht : 0<t) (hh : t<1/2) :
    (if c<=t then (1-2*t)*c else 0) <= min c t-2*t*min c (1/2) := by
  simp only [Rat.min_def]
  by_cases h : c<=t
  . have h2 : c<=1/2 := by grind
    simp only [if_pos h,if_pos h2]
    grind
  . simp only [if_neg h]
    by_cases h2 : c<=1/2
    . simp only [if_pos h2]
      have hn : 0<=1-2*c := by grind
      have hm := Rat.mul_nonneg (Rat.le_of_lt ht) hn
      grind
    . simp only [if_neg h2]
      grind

-- The two partition features, after multiplying their Gram kernel by the
-- positive interval widths. This avoids any division in the symbolic proof.
theorem partition_kernel (u1 u2 v1 v2 U a b : Rat)
    (hu1 : 0<=u1) (hu2 : 0<=u2) (ha : 0<=a) (hb : 0<=b)
    (hv1 : v1<=a) (hv2 : v2<=b) (hu : u1+u2<=U) :
    b*u1*v1+a*u2*v2<=a*b*U := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hv1 (Rat.mul_nonneg hb hu1)
  have h2 := Rat.mul_le_mul_of_nonneg_left hv2 (Rat.mul_nonneg ha hu2)
  have h3 := Rat.mul_le_mul_of_nonneg_left hu (Rat.mul_nonneg ha hb)
  grind

theorem excess_decreases (p q s c : Rat) (h : q<=p) (hs : 0<=s) (hc : c<=8*s*q) :
    c*p-4*s*p^2<=c*q-4*s*q^2 := by
  have hd : 0<=p-q := by grind
  have h0 := Rat.mul_nonneg hs hd
  have h1 : 0<=4*s*(p+q)-c := by grind
  have h2 := Rat.mul_nonneg hd h1
  grind


def cellCount {A : Type u} {B : Type v} [DecidableEq B]
    (as : List A) (op : A -> A -> B) (a : A) (z : B) :=
  total as (fun b => if op a b=z then 1 else 0)

def missedColor {A : Type u} {B : Type v} [DecidableEq B]
    (as : List A) (op : A -> A -> B) (p : A -> B -> Nat) (a : A) (z : B) :=
  total as (fun b => if op a b=z then 1-p b z else 0)

theorem transfer_scalar (T S c h miss : Nat) (hs : S<=T) (hc : T<=c)
    (hh : h<=S) (he : h+miss=c) : (T-S)*c<=T*miss := by
  have h1 := Nat.mul_le_mul_left T hh
  have h2 := Nat.mul_le_mul_right S hc
  have h3 : T*h<=S*c := by
    rw [Nat.mul_comm S c]; exact Nat.le_trans h1 h2
  have h4 : T*c=T*h+T*miss := by rw [←he,Nat.mul_add]
  have he2 : T-S+S=T := by omega
  have h5 : T*c=(T-S)*c+S*c := by
    calc
      _ = (T-S+S)*c := by rw [he2]
      _ = _ := Nat.add_mul _ _ _
  omega

-- Unpopular high colors force a quantitative amount of opposite-endpoint
-- missing mass. The table is literal; p is any binary row-color marking.
theorem unpopular_transfer {A : Type u} {B : Type v} [DecidableEq B]
    (as : List A) (bs : List B) (hb : bs.Nodup) (op : A -> A -> B)
    (comm : forall a b, op a b=op b a) (p : A -> B -> Nat)
    (hp : forall a z, p a z<=1)
    (memOp : forall a, a ∈ as -> forall b, b ∈ as -> op a b ∈ bs)
    (unpop : B -> Bool) (T S : Nat) (hs : S<=T)
    (hT : forall a, a ∈ as -> forall z, z ∈ bs -> p a z=1 -> T<=cellCount as op a z)
    (hS : forall z, z ∈ bs -> unpop z=true -> colDegree as p z<=S) :
    (T-S)*total as (fun a => total bs (fun z => if unpop z then p a z*cellCount as op a z else 0)) <=
      T*(as.length*as.length-total as (fun a => total as (fun b => p a (op a b)))) := by
  have localBound : forall a, a ∈ as -> forall z, z ∈ bs ->
      (T-S)*(if unpop z then p a z*cellCount as op a z else 0) <= T*missedColor as op p a z := by
    intro a ha z hz
    cases hu : unpop z
    . simp [hu]
    . have he : Or (p a z=0) (p a z=1) := by have h := hp a z; omega
      rcases he with he | he
      . simp [hu,he]
      . let hit := total as (fun b => if op a b=z then p b z else 0)
        have hitLe : hit<=colDegree as p z := by
          unfold hit colDegree
          apply total_le; intro b hb; split <;> omega
        have hitS := Nat.le_trans hitLe (hS z hz hu)
        have hSum : hit+missedColor as op p a z=cellCount as op a z := by
          unfold hit missedColor cellCount
          rw [←total_add]
          apply total_congr; intro b hb
          have h := hp b z
          by_cases h0 : op a b=z <;> simp [h0] <;> omega
        have h := transfer_scalar T S (cellCount as op a z) hit (missedColor as op p a z)
          hs (hT a ha z hz he) hitS hSum
        simpa [hu,he] using h
  have h := total_le as (f := fun a => total bs (fun z =>
      (T-S)*(if unpop z then p a z*cellCount as op a z else 0)))
      (g := fun a => total bs (fun z => T*missedColor as op p a z))
      (fun a ha => total_le bs (fun z hz => localBound a ha z hz))
  simp only [total_mul_left] at h
  have missedSum : total as (fun a => total bs (missedColor as op p a)) =
      total as (fun a => total as (fun b => 1-p b (op a b))) := by
    apply total_congr; intro a ha
    unfold missedColor
    rw [total_swap bs as]
    apply total_congr; intro b hb0
    have hd := total_diag bs hb (op a b) (fun z => 1-p b z)
    -- Use the enumeration of output colors, not an assumption of surjectivity.
    have he : total bs (fun z => if op a b=z then 1-p b z else 0) =
        total bs (fun z => if z=op a b then 1-p b z else 0) := by
      apply total_congr; intro z hz
      by_cases h0 : z=op a b
      . simp [h0]
      . have hn : Not (op a b=z) := Ne.symm h0
        simp [h0,hn]
    rw [he,hd,if_pos (memOp a ha b hb0)]
  have transpose : total as (fun a => total as (fun b => 1-p b (op a b))) =
      total as (fun a => total as (fun b => 1-p a (op a b))) := by
    rw [total_swap as as]
    apply total_congr; intro a ha; apply total_congr; intro b hb
    rw [comm b a]
  have massSum : total as (fun a => total as (fun b => p a (op a b)))+
      total as (fun a => total as (fun b => 1-p a (op a b)))=as.length*as.length := by
    rw [←total_add]
    have he : total as (fun a => total as (fun b => p a (op a b))+
        total as (fun b => 1-p a (op a b))) = total as (fun _ => as.length) := by
      apply total_congr; intro a ha
      rw [←total_add,←Nat.mul_one as.length,←total_const]
      apply total_congr; intro b hb
      have hh := hp a (op a b); omega
    rw [he,total_const]
  have finalMass : total as (fun a => total bs (missedColor as op p a)) =
      as.length*as.length-total as (fun a => total as (fun b => p a (op a b))) := by
    rw [missedSum,transpose]; omega
  rw [finalMass] at h
  exact h

#print axioms unpopular_transfer
#print axioms incidence_mass
#print axioms factorial_second
#print axioms one_intersection_capacity
#print axioms one_intersection_pair_budget
#print axioms conditional_packing
#print axioms second_lower_exact
#print axioms two_intersection_identity
#print axioms degree_square_envelope
#print axioms symmetric_coverage
#print axioms threshold_ranges
#print axioms beta_margin
#print axioms gamma_positive
#print axioms excess_monotone_margin
#print axioms numerical_contradiction
#print axioms energy_identity
#print axioms loss_identity
#print axioms partition_kernel
#print axioms excess_decreases
end MedialPopularGap80
