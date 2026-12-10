import Std

namespace FiniteBrachy22

universe u v

/-- Two-sided unital, not necessarily associative, distributive rings. -/
structure Ring (R : Type u) where
  zero : R
  one : R
  add : R -> R -> R
  neg : R -> R
  mul : R -> R -> R
  addAssoc : forall a b c, add (add a b) c = add a (add b c)
  addComm : forall a b, add a b = add b a
  addZero : forall a, add a zero = a
  addNeg : forall a, add a (neg a) = zero
  mulOne : forall a, mul a one = a
  oneMul : forall a, mul one a = a
  leftDistrib : forall a b c, mul a (add b c) = add (mul a b) (mul a c)
  rightDistrib : forall a b c, mul (add a b) c = add (mul a c) (mul b c)

variable {R : Type u} {S : Type v}

theorem Ring.cancelRight (r : Ring R) {x y z : R} (h : r.add x z = r.add y z) : x = y := by
  have e := congrArg (fun w => r.add w (r.neg z)) h
  simpa only [r.addAssoc, r.addNeg, r.addZero] using e

theorem Ring.cancelLeft (r : Ring R) {x y z : R} (h : r.add z x = r.add z y) : x = y := by
  rw [r.addComm z x, r.addComm z y] at h
  exact r.cancelRight h

def Brachy (r : Ring R) (s : Ring S) (f : R -> S) : Prop :=
  (forall a, f (r.add r.one a) = s.add s.one (f a)) /\
  (forall a b, f (r.mul a b) = s.mul (f a) (f b))

def Additive (r : Ring R) (s : Ring S) (f : R -> S) : Prop :=
  forall a b, f (r.add a b) = s.add (f a) (f b)

/-- Function powers, with no multiplication associativity assumption on rings. -/
def iter {A : Type u} (t : A -> A) : Nat -> A -> A
  | 0, x => x
  | n+1, x => t (iter t n x)

theorem iter_add {A : Type u} (t : A -> A) (n m : Nat) (x : A) :
    iter t (n+m) x = iter t n (iter t m x) := by
  induction n with
  | zero => simp [iter]
  | succ n ih => rw [Nat.succ_add]; simp only [iter, ih]

theorem iter_comm_step {A : Type u} (t : A -> A) (n : Nat) (x : A) :
    iter t n (t x) = t (iter t n x) := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [iter, ih]

theorem iter_commute {A : Type u} (t w : A -> A) (h : forall x, t (w x) = w (t x))
    (n : Nat) (x : A) : iter t n (w x) = w (iter t n x) := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [iter, ih, h]

theorem iter_intertwine {A : Type u} {B : Type v} (t : A -> A) (w : B -> B)
    (f : A -> B) (h : forall x, f (t x) = w (f x)) (n : Nat) (x : A) :
    f (iter t n x) = iter w n (f x) := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [iter, h, ih]

theorem iter_additive (r : Ring R) (t : R -> R)
    (h : forall x y, t (r.add x y) = r.add (t x) (t y)) (n : Nat) (x y : R) :
    iter t n (r.add x y) = r.add (iter t n x) (iter t n y) := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [iter, ih, h]

/-- Two commuting endomaps which are jointly injective remain jointly
injective after arbitrary (possibly different) powers. -/
theorem joint_powers_injective {A : Type u} (t w : A -> A)
    (hc : forall x, t (w x) = w (t x))
    (hj : forall x y, t x = t y -> w x = w y -> x = y)
    (n m : Nat) (x y : A)
    (hn : iter t n x = iter t n y) (hm : iter w m x = iter w m y) : x = y := by
  have onePower (x y : A) (hte : t x = t y) (m : Nat)
      (hme : iter w m x = iter w m y) : x = y := by
    induction m with
    | zero => exact hme
    | succ m ih =>
      have ht' : t (iter w m x) = t (iter w m y) := by
        rw [<- iter_commute w t (fun z => (hc z).symm),
          <- iter_commute w t (fun z => (hc z).symm), hte]
      have hw' : w (iter w m x) = w (iter w m y) := hme
      exact ih (hj _ _ ht' hw')
  induction n generalizing x y with
  | zero => exact hn
  | succ n ih =>
    have ht' : iter t n (t x) = iter t n (t y) := by
      simpa only [iter_comm_step, iter] using hn
    have hw' : iter w m (t x) = iter w m (t y) := by
      rw [iter_commute w t (fun z => (hc z).symm),
        iter_commute w t (fun z => (hc z).symm), hm]
    have hte := ih (t x) (t y) ht' hw'
    exact onePower x y hte m hm

/-- A point can be moved into the image of t without changing its nth image. -/
def EventuallyCovered {A : Type u} (t : A -> A) (b : A) : Prop :=
  exists n c, iter t n b = iter t n (t c)

/-- Finite means a finite exhaustive list, without any decidable equality
or enumeration of multiplication tables. -/
def FiniteCarrier (A : Type u) : Prop := exists l : List A, forall x, x ∈ l

theorem finite_orbit_repeat {A : Type u} (h : FiniteCarrier A) (t : A -> A) (b : A) :
    exists i j : Nat, i < j /\ iter t i b = iter t j b := by
  classical
  rcases h with ⟨l, hl⟩
  apply Classical.byContradiction
  intro hn
  let orbit := List.ofFn (fun i : Fin (l.length+1) => iter t i.val b)
  have olen : orbit.length = l.length+1 := by simp [orbit]
  have onodup : orbit.Nodup := by
    rw [List.nodup_iff_eq_of_getElem_eq]
    intro i j hi hj he
    have he' : iter t i b = iter t j b := by
      simpa only [orbit, List.getElem_ofFn] using he
    by_cases hij : i = j
    · exact hij
    · exfalso
      apply hn
      rcases Nat.lt_or_gt_of_ne hij with hlt | hgt
      · exact ⟨i,j,hlt,he'⟩
      · exact ⟨j,i,hgt,he'.symm⟩
  have hlen := onodup.length_le_of_subset (fun x _ => hl x)
  omega

theorem finite_eventually_covered {A : Type u} (h : FiniteCarrier A) (t : A -> A) (b : A) :
    EventuallyCovered t b := by
  rcases finite_orbit_repeat h t b with ⟨i,j,hij,he⟩
  let k := j-i-1
  have hsum : j = i+(k+1) := by dsimp [k]; omega
  refine ⟨i, iter t k b, ?_⟩
  rw [he, hsum, iter_add]
  rfl

/-- Left multiplication by a and by 1+a are commuting additive maps. -/
def L (r : Ring R) (a : R) : R -> R := fun x => r.mul a x

theorem L_additive (r : Ring R) (a : R) (x y : R) :
    L r a (r.add x y) = r.add (L r a x) (L r a y) := r.leftDistrib _ _ _

theorem L_shift (r : Ring R) (a x : R) :
    L r (r.add r.one a) x = r.add x (L r a x) := by
  simp only [L, r.rightDistrib, r.oneMul]

theorem L_shift_commute (r : Ring R) (a x : R) :
    L r a (L r (r.add r.one a) x) = L r (r.add r.one a) (L r a x) := by
  rw [L_shift, L_additive, L_shift]

theorem L_shift_joint_inj (r : Ring R) (a x y : R)
    (h1 : L r a x = L r a y)
    (h2 : L r (r.add r.one a) x = L r (r.add r.one a) y) : x = y := by
  rw [L_shift, L_shift, h1] at h2
  exact r.cancelRight h2

/-- Summability on the image of left multiplication uses only distributivity. -/
theorem sum_on_image (r : Ring R) (s : Ring S) (f : R -> S) (hf : Brachy r s f)
    (a c : R) : f (r.add a (L r a c)) = s.add (f a) (f (L r a c)) := by
  have he : r.add a (L r a c) = r.mul a (r.add r.one c) := by
    simp only [L, r.leftDistrib, r.mulOne]
  rw [he, hf.2, hf.1, s.leftDistrib, s.mulOne]
  rw [show f (L r a c) = s.mul (f a) (f c) from hf.2 a c]

/-- Summability on the image of left multiplication by 1+a. -/
theorem sum_on_shift_image (r : Ring R) (s : Ring S) (f : R -> S) (hf : Brachy r s f)
    (a c : R) : f (r.add a (L r (r.add r.one a) c)) =
      s.add (f a) (f (L r (r.add r.one a) c)) := by
  let b := L r (r.add r.one a) c
  have h := sum_on_image r s f hf (r.add r.one a) c
  change f (r.add (r.add r.one a) b) = s.add (f (r.add r.one a)) (f b) at h
  rw [r.addAssoc, hf.1, hf.1, s.addAssoc] at h
  exact s.cancelLeft h

/-- A cover at one iterate transfers a summability identity to equality
under the matching target iterate. -/
theorem transfer_cover (r : Ring R) (s : Ring S) (f : R -> S)
    (t : R -> R) (w : S -> S) (a b : R) (n : Nat) (c : R)
    (ht : forall x y, t (r.add x y) = r.add (t x) (t y))
    (hw : forall x y, w (s.add x y) = s.add (w x) (w y))
    (hf : forall x, f (t x) = w (f x))
    (he : iter t n b = iter t n (t c))
    (hlocal : f (r.add a (t c)) = s.add (f a) (f (t c))) :
    iter w n (f (r.add a b)) = iter w n (s.add (f a) (f b)) := by
  have hsource : iter t n (r.add a b) = iter t n (r.add a (t c)) := by
    rw [iter_additive r t ht, iter_additive r t ht, he]
  have h1 := congrArg f hsource
  rw [iter_intertwine t w f hf, iter_intertwine t w f hf, hlocal,
    iter_additive s w hw] at h1
  have h2 := congrArg f he
  rw [iter_intertwine t w f hf, iter_intertwine t w f hf] at h2
  rw [iter_additive s w hw, h2]
  exact h1

/-- Local orbit criterion: neither source nor target multiplication is
assumed associative. The criterion requires only an eventual cover for each
point under the two relevant left multiplication operators. -/
theorem additive_of_local_covers (r : Ring R) (s : Ring S) (f : R -> S)
    (hf : Brachy r s f)
    (hcover : forall a b, EventuallyCovered (L r a) b) : Additive r s f := by
  intro a b
  let t := L r a
  let u := L r (r.add r.one a)
  let w := L s (f a)
  let z := L s (s.add s.one (f a))
  have htw : forall x, f (t x) = w (f x) := hf.2 a
  have huz : forall x, f (u x) = z (f x) := by
    intro x
    simp only [u, z, L, hf.2, hf.1]
  obtain ⟨n,c,hc⟩ := hcover a b
  obtain ⟨m,d,hd⟩ := hcover (r.add r.one a) b
  have h1 := transfer_cover r s f t w a b n c (L_additive r a)
    (L_additive s (f a)) htw hc (sum_on_image r s f hf a c)
  have h2 := transfer_cover r s f u z a b m d (L_additive r (r.add r.one a))
    (L_additive s (s.add s.one (f a))) huz hd (sum_on_shift_image r s f hf a d)
  exact joint_powers_injective w z (L_shift_commute s (f a))
    (L_shift_joint_inj s (f a)) n m _ _ h1 h2

/-- Wehrung Section 11.4 Problem 1, finite-domain subcase: always additive,
with arbitrary unital nonassociative target, in all characteristics. -/
theorem finite_brachymorphism_additive (r : Ring R) (s : Ring S)
    (hfin : FiniteCarrier R) (f : R -> S) (hf : Brachy r s f) :
    Additive r s f :=
  additive_of_local_covers r s f hf (fun a b => finite_eventually_covered hfin (L r a) b)

#print axioms Ring.cancelRight
#print axioms joint_powers_injective
#print axioms finite_orbit_repeat
#print axioms finite_eventually_covered
#print axioms sum_on_image
#print axioms sum_on_shift_image
#print axioms transfer_cover
#print axioms additive_of_local_covers
#print axioms finite_brachymorphism_additive

end FiniteBrachy22
