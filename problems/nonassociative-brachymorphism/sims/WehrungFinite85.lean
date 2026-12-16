import Std

namespace WehrungFinite85

universe u v

/-- The properties used below are consequences of the axioms of every unital
nonassociative ring. No associativity of multiplication is imposed. The
slightly more general additive cancellative monoid formulation is intentional. -/
structure AlgebraData (A : Type u) where
  zero : A
  one : A
  add : A → A → A
  mul : A → A → A
  addAssoc : ∀ a b c, add (add a b) c = add a (add b c)
  addComm : ∀ a b, add a b = add b a
  addZero : ∀ a, add a zero = a
  addCancelRight : ∀ {a b c}, add a c = add b c → a = b
  oneMul : ∀ a, mul one a = a
  mulOne : ∀ a, mul a one = a
  zeroMul : ∀ a, mul zero a = zero
  mulZero : ∀ a, mul a zero = zero
  leftDistrib : ∀ a b c, mul a (add b c) = add (mul a b) (mul a c)
  rightDistrib : ∀ a b c, mul (add a b) c = add (mul a c) (mul b c)

def Brachy {A : Type u} {B : Type v} (r : AlgebraData A) (s : AlgebraData B)
    (f : A → B) : Prop :=
  (∀ a, f (r.add r.one a) = s.add s.one (f a)) ∧
  (∀ a b, f (r.mul a b) = s.mul (f a) (f b))

def Additive {A : Type u} {B : Type v} (r : AlgebraData A) (s : AlgebraData B)
    (f : A → B) : Prop := ∀ a b, f (r.add a b) = s.add (f a) (f b)

theorem map_zero_one {A : Type u} {B : Type v} (r : AlgebraData A) (s : AlgebraData B)
    (f : A → B) (hf : Brachy r s f) : f r.zero = s.zero ∧ f r.one = s.one := by
  have hOne : f r.one = s.add s.one (f r.zero) := by
    simpa [r.addZero] using hf.1 r.zero
  have h00 : s.mul (f r.zero) (f r.zero) = f r.zero := by
    simpa [r.mulZero] using (hf.2 r.zero r.zero).symm
  have h10 : s.mul (f r.one) (f r.zero) = f r.zero := by
    simpa [r.mulZero] using (hf.2 r.one r.zero).symm
  rw [hOne, s.rightDistrib, s.oneMul, h00] at h10
  have hz : f r.zero = s.zero := s.addCancelRight (h10.trans ((s.addComm s.zero (f r.zero)).trans (s.addZero _)).symm)
  exact ⟨hz, by rw [hOne,hz,s.addZero]⟩

/-- Iteration means composition of an endomorphism, not an associative
power of an element of a nonassociative algebra. -/
def it {A : Type u} (T : A → A) : Nat → A → A
  | 0, x => x
  | n+1, x => T (it T n x)

theorem it_comm {A : Type u} (T : A → A) (n : Nat) (x : A) :
    it T n (T x) = T (it T n x) := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [it, ih]

theorem commute_it {A : Type u} (T S : A → A)
    (hc : ∀ x, T (S x) = S (T x)) (n : Nat) (x : A) :
    it T n (S x) = S (it T n x) := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [it, ih, hc]

def L {A : Type u} (r : AlgebraData A) (a : A) (x : A) : A := r.mul a x

theorem it_add {A : Type u} (r : AlgebraData A) (a : A) (n : Nat) (x y : A) :
    it (L r a) n (r.add x y) = r.add (it (L r a) n x) (it (L r a) n y) := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [it, ih, L, r.leftDistrib]

theorem map_it {A : Type u} {B : Type v} (r : AlgebraData A) (s : AlgebraData B)
    (f : A → B) (hf : Brachy r s f) (a : A) (n : Nat) (x : A) :
    f (it (L r a) n x) = it (L s (f a)) n (f x) := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [it, L, hf.2, ih]

/-- A stable image requires only the reverse inclusion; the forward inclusion
holds for every map by `it_comm`. -/
def Stable {A : Type u} (T : A → A) (m : Nat) : Prop :=
  ∀ x, ∃ w, it T (m+1) w = it T m x

theorem exists_equal_step (s : Nat → Nat) (hm : ∀ n, s (n+1) ≤ s n)
    (n k : Nat) (hk : s n ≤ k) : ∃ m, s (m+1) = s m := by
  induction k generalizing n with
  | zero => exact ⟨n, by have h := hm n; omega⟩
  | succ k ih =>
    by_cases h : s (n+1) = s n
    · exact ⟨n,h⟩
    · apply ih (n+1)
      have hn := hm n
      omega

/-- Finite means precisely that a finite list covers the whole carrier.
No bound, decidable multiplication, or target finiteness is assumed. -/
theorem finite_stable {A : Type u} (T : A → A) (univ : List A)
    (cover : ∀ x, x ∈ univ) : ∃ m, Stable T m := by
  classical
  let pred (n : Nat) (y : A) : Bool := decide (∃ x, it T n x = y)
  let img (n : Nat) : List A := univ.filter (pred n)
  have pred_mono (n : Nat) (y : A) : pred (n+1) y = true → pred n y = true := by
    intro h
    have hx : ∃ x, it T (n+1) x = y := of_decide_eq_true h
    obtain ⟨x,hx⟩ := hx
    apply decide_eq_true
    exact ⟨T x, (it_comm T n x).trans hx⟩
  have sub (n : Nat) : (img (n+1)).Sublist (img n) := by
    have eq : (img n).filter (pred (n+1)) = img (n+1) := by
      simp only [img,List.filter_filter]
      apply congrArg (fun p : A → Bool => univ.filter p)
      funext y
      cases e : pred (n+1) y with
      | false => simp
      | true => simp [pred_mono n y e]
    rw [← eq]
    exact List.filter_sublist
  obtain ⟨m,hm⟩ := exists_equal_step (fun n => (img n).length)
    (fun n => (sub n).length_le) 0 (img 0).length (Nat.le_refl _)
  have eq : img (m+1) = img m := (sub m).eq_of_length hm
  refine ⟨m,?_⟩
  intro x
  have hx : it T m x ∈ img m := List.mem_filter.mpr ⟨cover _,decide_eq_true ⟨x,rfl⟩⟩
  rw [← eq] at hx
  exact of_decide_eq_true (List.mem_filter.mp hx).2

/-- The heart: stabilize the source image of L_a. It suffices to exhibit
an image preimage after one more application, not an inverse in the ring. -/
theorem stable_annihilates {A : Type u} {B : Type v} (r : AlgebraData A) (s : AlgebraData B)
    (f : A → B) (hf : Brachy r s f) (a b : A) (m : Nat)
    (hs : ∃ w, it (L r a) (m+1) w = it (L r a) m b) :
    it (L s (f a)) m (f (r.add a b)) =
      it (L s (f a)) m (s.add (f a) (f b)) := by
  obtain ⟨w,hw⟩ := hs
  let T := L r a
  let U := L s (f a)
  let e := it T m r.one
  let z := it T m w
  have hTa : T e = it T m a := by
    change L r a (it (L r a) m r.one) = it (L r a) m a
    rw [← it_comm (L r a) m r.one]
    exact congrArg (it (L r a) m) (r.mulOne a)
  have hTb : T z = it T m b := hw
  have hez : f (r.add e z) = s.add (f e) (f z) := by
    change f (r.add (it T m r.one) (it T m w)) = _
    rw [← it_add r a m r.one w]
    rw [map_it r s f hf, hf.1, it_add]
    rw [← (map_zero_one r s f hf).2]
    rw [← map_it r s f hf, ← map_it r s f hf]
  calc
    it U m (f (r.add a b)) = f (it T m (r.add a b)) := (map_it r s f hf a m _).symm
    _ = f (r.add (it T m a) (it T m b)) := congrArg f (it_add r a m a b)
    _ = f (r.add (T e) (T z)) := by rw [hTa,hTb]
    _ = f (T (r.add e z)) := congrArg f (r.leftDistrib a e z).symm
    _ = U (f (r.add e z)) := hf.2 _ _
    _ = U (s.add (f e) (f z)) := congrArg U hez
    _ = s.add (U (f e)) (U (f z)) := s.leftDistrib _ _ _
    _ = s.add (f (T e)) (f (T z)) := by
      change s.add (s.mul (f a) (f e)) (s.mul (f a) (f z)) =
        s.add (f (r.mul a e)) (f (r.mul a z))
      rw [hf.2,hf.2]
    _ = s.add (f (it T m a)) (f (it T m b)) := by rw [hTa,hTb]
    _ = s.add (it U m (f a)) (it U m (f b)) := by rw [map_it r s f hf,map_it r s f hf]
    _ = it U m (s.add (f a) (f b)) := (it_add s (f a) m _ _).symm

/-- Coprime powers of complementary additive operators are jointly
injective. The proof uses induction, not a division or power-associativity. -/
theorem jointly_injective {B : Type v} (s : AlgebraData B) (a : B)
    (m n : Nat) (x y : B)
    (hx : it (L s a) m x = it (L s a) m y)
    (hy : it (L s (s.add s.one a)) n x = it (L s (s.add s.one a)) n y) : x = y := by
  let U := L s a
  let V := L s (s.add s.one a)
  have vform (x : B) : V x = s.add x (U x) := by
    exact (s.rightDistrib s.one a x).trans (congrArg (fun z => s.add z (U x)) (s.oneMul x))
  have comm (x : B) : U (V x) = V (U x) := by
    rw [vform x,vform (U x)]
    exact s.leftDistrib a x (U x)
  change it U m x = it U m y at hx
  change it V n x = it V n y at hy
  have aux : ∀ (k m n : Nat), m+n ≤ k → ∀ x y,
      it U m x = it U m y → it V n x = it V n y → x = y := by
    intro k
    induction k with
    | zero =>
      intro m n hk x y hx hy
      have hm : m = 0 := by omega
      subst m; exact hx
    | succ k ih =>
      intro m n hk x y hx hy
      cases m with
      | zero => exact hx
      | succ m =>
        cases n with
        | zero => exact hy
        | succ n =>
          have hu : U x = U y := ih m (n+1) (by omega) _ _
            (by simpa only [it_comm,it] using hx)
            (by rw [commute_it V U (fun x => (comm x).symm),commute_it V U (fun x => (comm x).symm),hy])
          have hv : V x = V y := ih (m+1) n (by omega) _ _
            (by rw [commute_it U V comm,commute_it U V comm,hx])
            (by simpa only [it_comm,it] using hy)
          rw [vform,vform,hu] at hv
          exact s.addCancelRight hv
  exact aux (m+n) m n (Nat.le_refl _) x y hx hy

/-- Literal generalized theorem: only the two left-multiplication images
need stabilize for each element. The target need not be finite or associative. -/
theorem local_left_brachymorphism_additive {A : Type u} {B : Type v}
    (r : AlgebraData A) (s : AlgebraData B) (f : A → B) (hf : Brachy r s f)
    (stable : ∀ a b, ∃ m w, it (L r a) (m+1) w = it (L r a) m b) : Additive r s f := by
  intro a b
  obtain ⟨m,hm⟩ := stable a b
  obtain ⟨n,hn⟩ := stable (r.add r.one a) b
  have hx := stable_annihilates r s f hf a b m hm
  have hy := stable_annihilates r s f hf (r.add r.one a) b n hn
  rw [r.addAssoc, hf.1, hf.1, s.addAssoc] at hy
  have hv : it (L s (s.add s.one (f a))) n (f (r.add a b)) =
      it (L s (s.add s.one (f a))) n (s.add (f a) (f b)) := by
    rw [it_add,it_add] at hy
    apply s.addCancelRight (c := it (L s (s.add s.one (f a))) n s.one)
    exact (s.addComm _ _).trans (hy.trans (s.addComm _ _))
  exact jointly_injective s (f a) m n _ _ hx hv

/-- Global stabilization is a sufficient special case of the local preimage
condition, which allows the stage to depend on both a and b. -/
theorem stable_left_brachymorphism_additive {A : Type u} {B : Type v}
    (r : AlgebraData A) (s : AlgebraData B) (f : A → B) (hf : Brachy r s f)
    (stable : ∀ a, ∃ m, Stable (L r a) m) : Additive r s f := by
  apply local_left_brachymorphism_additive r s f hf
  intro a b
  obtain ⟨m,hm⟩ := stable a
  exact ⟨m,hm b⟩

theorem finite_source_brachymorphism_additive {A : Type u} {B : Type v}
    (r : AlgebraData A) (s : AlgebraData B) (f : A → B) (hf : Brachy r s f)
    (univ : List A) (cover : ∀ x, x ∈ univ) : Additive r s f :=
  stable_left_brachymorphism_additive r s f hf (fun a => finite_stable (L r a) univ cover)

/-- The ordinary ring axioms, including additive inverse but not multiplicative
associativity. This bridge derives cancellation and zero absorption, so the
finite-ring theorem does not impose extra hypotheses on the source or target. -/
structure UnitalNonassocRing (A : Type u) where
  zero : A
  one : A
  add : A → A → A
  neg : A → A
  mul : A → A → A
  addAssoc : ∀ a b c, add (add a b) c = add a (add b c)
  addComm : ∀ a b, add a b = add b a
  addZero : ∀ a, add a zero = a
  addNeg : ∀ a, add a (neg a) = zero
  oneMul : ∀ a, mul one a = a
  mulOne : ∀ a, mul a one = a
  leftDistrib : ∀ a b c, mul a (add b c) = add (mul a b) (mul a c)
  rightDistrib : ∀ a b c, mul (add a b) c = add (mul a c) (mul b c)

theorem ring_cancel {A : Type u} (r : UnitalNonassocRing A) {a b c : A}
    (h : r.add a c = r.add b c) : a = b := by
  have h' := congrArg (fun x => r.add x (r.neg c)) h
  simpa only [r.addAssoc,r.addNeg,r.addZero] using h'

def toAlgebra {A : Type u} (r : UnitalNonassocRing A) : AlgebraData A where
  zero := r.zero
  one := r.one
  add := r.add
  mul := r.mul
  addAssoc := r.addAssoc
  addComm := r.addComm
  addZero := r.addZero
  addCancelRight := ring_cancel r
  oneMul := r.oneMul
  mulOne := r.mulOne
  leftDistrib := r.leftDistrib
  rightDistrib := r.rightDistrib
  zeroMul a := by
    have h := r.rightDistrib r.zero r.zero a
    rw [r.addZero] at h
    apply ring_cancel r (c := r.mul r.zero a)
    exact h.symm.trans ((r.addComm r.zero _).trans (r.addZero _)).symm
  mulZero a := by
    have h := r.leftDistrib a r.zero r.zero
    rw [r.addZero] at h
    apply ring_cancel r (c := r.mul a r.zero)
    exact h.symm.trans ((r.addComm r.zero _).trans (r.addZero _)).symm

/-- Direct statement using only the ordinary unital nonassociative ring
axioms, with arbitrary (including infinite) target and literal two map laws. -/
theorem finite_ring_brachymorphism_additive {A : Type u} {B : Type v}
    (r : UnitalNonassocRing A) (s : UnitalNonassocRing B) (f : A → B)
    (successor : ∀ a, f (r.add r.one a) = s.add s.one (f a))
    (multiplication : ∀ a b, f (r.mul a b) = s.mul (f a) (f b))
    (univ : List A) (cover : ∀ x, x ∈ univ) :
    ∀ a b, f (r.add a b) = s.add (f a) (f b) :=
  finite_source_brachymorphism_additive (toAlgebra r) (toAlgebra s) f
    ⟨successor,multiplication⟩ univ cover

#print axioms map_zero_one
#print axioms finite_stable
#print axioms stable_annihilates
#print axioms jointly_injective
#print axioms local_left_brachymorphism_additive
#print axioms stable_left_brachymorphism_additive
#print axioms finite_source_brachymorphism_additive
#print axioms toAlgebra
#print axioms finite_ring_brachymorphism_additive

end WehrungFinite85
