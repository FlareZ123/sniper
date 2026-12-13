import Std

/-! Multiplicative Boolean Mobius inversion for arbitrary commutative
unit groups. The group-theoretic witness extraction and graph profile
realization are analytic in the paired manuscript. -/
namespace FixedHostSpectrum64

structure Laws (G : Type) where
  one : G
  mul : G → G → G
  inv : G → G
  assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)
  comm : ∀ a b, mul a b = mul b a
  one_mul : ∀ a, mul one a = a
  mul_inv : ∀ a, mul a (inv a) = one

theorem Laws.cancel_ratio {G : Type} (L : Laws G) (a b : G) :
    L.mul a (L.mul b (L.inv a)) = b := by
  rw [← L.assoc, L.comm a b, L.assoc, L.mul_inv, L.comm b L.one, L.one_mul]

/-- Boolean multiplicative differences, in coordinate order. -/
def mobius {G : Type} (L : Laws G) : Nat → (List Bool → G) → List Bool → G
  | 0, f, _ => f []
  | n+1, f, false::m => mobius L n (fun t => f (false::t)) m
  | n+1, f, true::m => mobius L n (fun t => L.mul (f (true::t)) (L.inv (f (false::t)))) m
  | _+1, _, [] => L.one

/-- Product over submasks. No division in the coefficient ring is
    needed: the values live in its commutative unit group. -/
def zeta {G : Type} (L : Laws G) : Nat → (List Bool → G) → List Bool → G
  | 0, g, _ => g []
  | n+1, g, false::m => zeta L n (fun t => g (false::t)) m
  | n+1, g, true::m => L.mul (zeta L n (fun t => g (false::t)) m)
                              (zeta L n (fun t => g (true::t)) m)
  | _+1, _, [] => L.one

theorem zeta_mobius {G : Type} (L : Laws G) (n : Nat)
    (f : List Bool → G) (m : List Bool) (hm : m.length = n) :
    zeta L n (mobius L n f) m = f m := by
  induction n generalizing f m with
  | zero =>
    cases m with
    | nil => rfl
    | cons b bs => simp at hm
  | succ n ih =>
    cases m with
    | nil => simp at hm
    | cons b bs =>
      have ht : bs.length = n := by simpa using hm
      cases b with
      | false =>
        change zeta L n (mobius L n (fun t => f (false::t))) bs = f (false::bs)
        exact ih _ _ ht
      | true =>
        change L.mul (zeta L n (mobius L n (fun t => f (false::t))) bs)
          (zeta L n (mobius L n (fun t => L.mul (f (true::t)) (L.inv (f (false::t))))) bs)
          = f (true::bs)
        rw [ih _ _ ht, ih _ _ ht]
        exact L.cancel_ratio _ _

theorem mobius_one {G : Type} (L : Laws G) (n : Nat) (m : List Bool) :
    mobius L n (fun _ => L.one) m = L.one := by
  induction n generalizing m with
  | zero => rfl
  | succ n ih =>
    cases m with
    | nil => rfl
    | cons b bs =>
      cases b with
      | false => exact ih bs
      | true =>
        change mobius L n (fun _ => L.mul L.one (L.inv L.one)) bs = L.one
        simp only [L.mul_inv]
        exact ih bs

/-- A constant restriction has no nonempty interaction factor. -/
theorem mobius_constant_nonempty {G : Type} (L : Laws G) (n : Nat)
    (c : G) (m : List Bool) (h : true ∈ m) (hm : m.length = n) :
    mobius L n (fun _ => c) m = L.one := by
  induction n generalizing m with
  | zero =>
    cases m with
    | nil => simp at h
    | cons b bs => simp at hm
  | succ n ih =>
    cases m with
    | nil => simp at h
    | cons b bs =>
      have ht : bs.length = n := by simpa using hm
      cases b with
      | false =>
        have htail : true ∈ bs := by simpa using h
        exact ih bs htail ht
      | true =>
        change mobius L n (fun _ => L.mul c (L.inv c)) bs = L.one
        simp only [L.mul_inv]
        exact mobius_one L n bs

/-- If the first source type centralizes every remaining type, the
    ratio between including and omitting it is constant. Every mixed
    interaction involving it then vanishes. -/
theorem isolated_type_interaction {G : Type} (L : Laws G) (n : Nat)
    (f : List Bool → G) (c : G)
    (factor : ∀ t, f (true::t) = L.mul c (f (false::t)))
    (m : List Bool) (hm : m.length = n) (h : true ∈ m) :
    mobius L (n+1) f (true::m) = L.one := by
  have ratio : (fun t => L.mul (f (true::t)) (L.inv (f (false::t)))) = (fun _ : List Bool => c) := by
    funext t
    rw [factor, L.assoc, L.mul_inv, L.comm c L.one, L.one_mul]
  change mobius L n (fun t => L.mul (f (true::t)) (L.inv (f (false::t)))) m = L.one
  rw [ratio]
  exact mobius_constant_nonempty L n c m h hm

/-- Abstract two-top-height reconstruction: the desired function is
    a lower slice times a correction which is one on that slice. -/
theorem top_slice_reconstruction {G : Type} (L : Laws G) (f g : G) :
    L.mul g (L.mul f (L.inv g)) = f := L.cancel_ratio g f

end FixedHostSpectrum64

#print axioms FixedHostSpectrum64.Laws.cancel_ratio
#print axioms FixedHostSpectrum64.zeta_mobius
#print axioms FixedHostSpectrum64.mobius_one
#print axioms FixedHostSpectrum64.mobius_constant_nonempty
#print axioms FixedHostSpectrum64.isolated_type_interaction
#print axioms FixedHostSpectrum64.top_slice_reconstruction
