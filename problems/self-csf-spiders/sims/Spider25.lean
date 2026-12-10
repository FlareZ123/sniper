import Std

/-! Independent exact formal-series algebra for the disputed Case IV of
Lin--Pierson self-CSF spider distinction. Coefficients are rational; no
finite truncation is assumed in the product-order theorem. -/
namespace Spider25
abbrev Series := Nat → Rat

def vanishes (n : Nat) (f : Series) : Prop := ∀ i, i < n → f i = 0

def add (f g : Series) : Series := fun i => f i + g i
def sub (f g : Series) : Series := fun i => f i - g i
def scale (c : Rat) (f : Series) : Series := fun i => c * f i
def one : Series := fun i => if i = 0 then 1 else 0
def X : Series := fun i => if i = 1 then 1 else 0
def zero : Series := fun _ => 0

def conv (f g : Series) (n : Nat) : Nat → Rat
  | 0 => 0
  | k+1 => conv f g n k + f k * g (n-k)

def mul (f g : Series) : Series := fun n => conv f g n (n+1)

theorem coeff0 (f g : Series) : mul f g 0 = f 0 * g 0 := by
  simp [mul, conv, Rat.zero_add]

theorem coeff1 (f g : Series) : mul f g 1 = f 0 * g 1 + f 1 * g 0 := by
  simp [mul, conv, Rat.zero_add]

theorem coeff2 (f g : Series) : mul f g 2 = f 0 * g 2 + f 1 * g 1 + f 2 * g 0 := by
  simp [mul, conv, Rat.zero_add]

theorem weaken {m n : Nat} {f : Series} (hmn : m ≤ n) (h : vanishes n f) : vanishes m f := by
  intro i hi
  exact h i (by omega)

theorem vanish_add {n : Nat} {f g : Series} (hf : vanishes n f) (hg : vanishes n g) : vanishes n (add f g) := by
  intro i hi
  simp [add, hf i hi, hg i hi, Rat.zero_add]

theorem vanish_sub {n : Nat} {f g : Series} (hf : vanishes n f) (hg : vanishes n g) : vanishes n (sub f g) := by
  intro i hi
  simp [sub, hf i hi, hg i hi, Rat.sub_self]

theorem vanish_self (n : Nat) (f : Series) : vanishes n (sub f f) := by
  intro i hi
  simp [sub, Rat.sub_self]

theorem vanish_any_zero (f : Series) : vanishes 0 f := by
  intro i hi
  omega

theorem vanish_mul_aux (f g : Series) (n a b : Nat) (hf : vanishes a f)
    (hg : vanishes b g) (hn : n < a+b) (k : Nat) (hk : k ≤ n+1) : conv f g n k = 0 := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [conv, ih (by omega), Rat.zero_add]
    by_cases h : k < a
    · rw [hf k h, Rat.zero_mul]
    · rw [hg (n-k) (by omega), Rat.mul_zero]

theorem vanish_mul {a b : Nat} {f g : Series} (hf : vanishes a f) (hg : vanishes b g) : vanishes (a+b) (mul f g) := by
  intro n hn
  exact vanish_mul_aux f g n a b hf hg hn (n+1) (by omega)

theorem conv_low_left (f g : Series) (n k : Nat) (h : vanishes k f) : conv f g n k = 0 := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [conv, ih (weaken (by omega) h), h k (by omega), Rat.zero_mul, Rat.add_zero]

theorem leading_mul (f g : Series) (n : Nat) (h : vanishes n f) : mul f g n = f n * g 0 := by
  simp only [mul, conv, Nat.sub_self]
  rw [conv_low_left f g n n h, Rat.zero_add]

theorem vanish_of_unit_mul (f g h : Series) (hg : g 0 ≠ 0) (hh : mul f g = h)
    (n : Nat) (hn : vanishes n h) : vanishes n f := by
  induction n with
  | zero => exact vanish_any_zero _
  | succ n ih =>
    have hz : vanishes n f := ih (weaken (by omega) hn)
    intro i hi
    by_cases hlt : i < n
    · exact hz i hlt
    · have hEq : i = n := by omega
      subst i
      have he := leading_mul f g n hz
      rw [hh, hn n (by omega)] at he
      exact (Rat.mul_eq_zero.mp he.symm).resolve_right hg

theorem conv_telescoping (a b p q : Series) (n k : Nat) :
    conv a p n k - conv b q n k = conv (sub a b) p n k + conv b (sub p q) n k := by
  induction k with
  | zero => simp [conv, Rat.sub_self, Rat.zero_add]
  | succ k ih =>
    simp only [conv, sub]
    grind

theorem mul_telescoping (a b p q : Series) : sub (mul a p) (mul b q) = add (mul (sub a b) p) (mul b (sub p q)) := by
  funext n
  exact conv_telescoping a b p q n (n+1)

def product : List Series → Series
  | [] => one
  | f::fs => mul f (product fs)

theorem product_vanish (xs : List Series) (h : ∀ f ∈ xs, vanishes 1 f) : vanishes xs.length (product xs) := by
  induction xs with
  | nil => exact vanish_any_zero _
  | cons f fs ih =>
    have hf := h f (by simp)
    have hfs : ∀ g ∈ fs, vanishes 1 g := fun g hg => h g (by simp [hg])
    have hh := vanish_mul hf (ih hfs)
    simpa [product, Nat.add_comm] using hh

/-- Arbitrary-size telescoping product: each selected-parent leg supplies one
power of t, and each unequal paired factor agrees through degree m-1. -/
theorem paired_product_vanish (ps : List (Series × Series)) (m : Nat) (hm : 1 ≤ m)
    (h : ∀ p ∈ ps, vanishes 1 p.1 ∧ vanishes 1 p.2 ∧ vanishes m (sub p.1 p.2)) :
    vanishes (m + ps.length - 1) (sub (product (ps.map Prod.fst)) (product (ps.map Prod.snd))) := by
  induction ps with
  | nil => exact vanish_self _ _
  | cons p ps ih =>
    have hp := h p (by simp)
    have hps : ∀ q ∈ ps, vanishes 1 q.1 ∧ vanishes 1 q.2 ∧ vanishes m (sub q.1 q.2) := fun q hq => h q (by simp [hq])
    have hleft : ∀ f ∈ ps.map Prod.fst, vanishes 1 f := by
      intro f hf
      obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hf
      exact (hps q hq).1
    have hl := product_vanish (ps.map Prod.fst) hleft
    simp only [List.length_map] at hl
    have h1 := vanish_mul hp.2.2 hl
    have h2 := vanish_mul hp.2.1 (ih hps)
    have h2' : vanishes (m+ps.length) (mul p.2 (sub (product (ps.map Prod.fst)) (product (ps.map Prod.snd)))) := by
      exact weaken (by omega) h2
    simp only [List.map_cons, product, List.length_cons]
    rw [mul_telescoping]
    exact weaken (by omega) (vanish_add h1 h2')

-- Polynomial identities for the actual numerator of the four projections,
-- valid over the coefficient field; no division assumptions are needed.
theorem iv_numerators (l k u v t : Rat) (h : l+k=u+(u+v)*t) :
    l-(u*(1+t)+v*t) = -k ∧
    l-(u*t+v*t) = u-k ∧
    l*(1+t)-(u*(1+t)*(1+t)+v*t*t) = v*t-k*(1+t) ∧
    l*t-(u*t*(1+t)+v*t*t) = -t*k := by grind

theorem iv_odd_numerator_identity (l k u v t : Rat) (h : l+k=u+(u+v)*t)
    (hdet : l*k=u*v*t) : l*(v*t-k*(1+t))=v*t*(v*t-k) := by grind

def const (u : Rat) : Series := scale u one

theorem iv_root_jet (u v : Rat) (l k : Series) (hu : u ≠ 0)
    (hl : l 0 = u) (hk : k 0 = 0)
    (htr : add l k = add (const u) (scale (u+v) X))
    (hdet : mul l k = scale (u*v) X) :
    k 1 = v ∧ l 1 = u ∧ k 2 = -v ∧ l 2 = v := by
  have h1 := congrFun hdet 1
  rw [coeff1, hl, hk] at h1
  simp [scale, X, Rat.mul_zero, Rat.mul_one, Rat.add_zero] at h1
  have hk1 : k 1 = v := by grind
  have ht1 := congrFun htr 1
  simp [add, const, scale, one, X, Rat.mul_zero, Rat.mul_one, Rat.zero_add, hk1] at ht1
  have hl1 : l 1 = u := by grind
  have h2 := congrFun hdet 2
  rw [coeff2, hl, hk, hk1, hl1] at h2
  simp [scale, X, Rat.mul_zero, Rat.add_zero] at h2
  have hk2 : k 2 = -v := by grind
  have ht2 := congrFun htr 2
  simp [add, const, scale, one, X, Rat.mul_zero, Rat.zero_add, hk2] at ht2
  have hl2 : l 2 = v := by grind
  exact ⟨hk1, hl1, hk2, hl2⟩

-- All four B-projection numerators from iv_numerators, now as actual
-- Cauchy products of rational formal power series.
def even0num (k : Series) := sub zero k
def even1num (u : Rat) (k : Series) := sub (const u) k
def odd0num (v : Rat) (k : Series) := sub (scale v X) (mul k (add one X))
def odd1num (k : Series) := sub zero (mul X k)

theorem iv_numerator_orders (v : Rat) (k : Series) (hk0 : k 0 = 0)
    (hk1 : k 1 = v) (hk2 : k 2 = -v) :
    vanishes 1 (even0num k) ∧ vanishes 3 (odd0num v k) ∧ vanishes 2 (odd1num k) := by
  constructor
  · intro i hi
    have : i = 0 := by omega
    subst i
    simp [even0num, sub, zero, hk0, Rat.sub_self]
  constructor
  · intro i hi
    have H : i = 0 ∨ i = 1 ∨ i = 2 := by omega
    rcases H with h|h|h <;> subst i
    · simp [odd0num, sub, scale, X, coeff0, add, one, hk0, Rat.zero_mul, Rat.mul_zero, Rat.sub_self]
    · simp [odd0num, sub, scale, X, coeff1, add, one, hk0, hk1, Rat.mul_one, Rat.add_zero, Rat.zero_add, Rat.sub_self]
    · simp [odd0num, sub, scale, X, coeff2, add, one, hk0, hk1, hk2, Rat.mul_zero, Rat.mul_one, Rat.add_zero, Rat.zero_add]
      grind
  · intro i hi
    have H : i = 0 ∨ i = 1 := by omega
    rcases H with h|h <;> subst i
    · simp [odd1num, sub, zero, coeff0, X, Rat.zero_mul, Rat.sub_self]
    · simp [odd1num, sub, zero, coeff1, X, hk0, Rat.zero_mul, Rat.mul_zero, Rat.zero_add, Rat.sub_self]

/-- The asserted constant terms and the two higher odd projection orders,
from only the actual trace and determinant equations and definitions. -/
theorem iv_projection_jet (u v : Rat) (l k be0 be1 bo0 bo1 : Series) (hu : u ≠ 0)
    (hl : l 0 = u) (hk : k 0 = 0)
    (htr : add l k = add (const u) (scale (u+v) X))
    (hdet : mul l k = scale (u*v) X)
    (he0 : mul be0 (sub l k) = even0num k)
    (he1 : mul be1 (sub l k) = even1num u k)
    (ho0 : mul bo0 (sub l k) = odd0num v k)
    (ho1 : mul bo1 (sub l k) = odd1num k) :
    vanishes 1 be0 ∧ be1 0 = 1 ∧ u * be0 1 = -v ∧ be1 1 = -1 ∧
    vanishes 3 bo0 ∧ vanishes 2 bo1 ∧
    (sub one be1) 0 = 0 ∧ (sub one be1) 1 = 1 ∧
    (sub X bo1) 0 = 0 ∧ (sub X bo1) 1 = 1 := by
  obtain ⟨hk1,hl1,hk2,_⟩ := iv_root_jet u v l k hu hl hk htr hdet
  obtain ⟨he0ord,ho0ord,ho1ord⟩ := iv_numerator_orders v k hk hk1 hk2
  have hd0 : (sub l k) 0 = u := by simp [sub, hl, hk]; grind
  have hdu : (sub l k) 0 ≠ 0 := hd0.symm ▸ hu
  have hbe0 := vanish_of_unit_mul be0 (sub l k) _ hdu he0 1 he0ord
  have hbo0 := vanish_of_unit_mul bo0 (sub l k) _ hdu ho0 3 ho0ord
  have hbo1 := vanish_of_unit_mul bo1 (sub l k) _ hdu ho1 2 ho1ord
  have hbe1 := congrFun he1 0
  rw [coeff0, hd0] at hbe1
  simp [even1num, sub, const, scale, one, Rat.mul_one, hk] at hbe1
  have hbe10 : be1 0 = 1 := by grind
  have he01 := congrFun he0 1
  rw [coeff1, hd0, hbe0 0 (by omega)] at he01
  simp [even0num, sub, zero, hk1, Rat.zero_mul, Rat.zero_add] at he01
  have he01' : u*be0 1 = -v := by grind
  have he11 := congrFun he1 1
  rw [coeff1, hd0, hbe10] at he11
  simp [even1num, sub, const, scale, one, Rat.mul_zero, Rat.one_mul, hk1, hl1] at he11
  have he11' : be1 1 = -1 := by grind
  refine ⟨hbe0,hbe10,he01',he11',hbo0,hbo1,?_,?_,?_,?_⟩
  · simp [sub, one, hbe10, Rat.sub_self]
  · simp [sub, one, he11']; grind
  · simp [sub, X, hbo1 0 (by omega), Rat.sub_self]
  · simp [sub, X, hbo1 1 (by omega)]; grind

def power (r : Series) : Nat → Series
  | 0 => one
  | k+1 => mul r (power r k)

theorem power_order (r : Series) (hr : vanishes 1 r) (k : Nat) : vanishes k (power r k) := by
  induction k with
  | zero => exact vanish_any_zero _
  | succ k ih =>
    simpa [power, Nat.add_comm] using vanish_mul hr ih

def selectedLeg (be1 bo1 r : Series) (leg : Bool × Nat) : Series :=
  if leg.1 then add (sub X bo1) (mul bo1 (power r leg.2))
  else add (sub one be1) (mul be1 (power r leg.2))

def validLeg (leg : Bool × Nat) : Prop := leg.1 = true ∨ 1 ≤ leg.2

theorem iv_selected_leg_order (be1 bo1 r : Series) (he : be1 0 = 1)
    (ho : vanishes 2 bo1) (hr : vanishes 1 r) (leg : Bool × Nat) (hv : validLeg leg) :
    vanishes 1 (selectedLeg be1 bo1 r leg) := by
  have hae : vanishes 1 (sub one be1) := by
    intro i hi
    have : i = 0 := by omega
    subst i
    simp [sub, one, he, Rat.sub_self]
  have hao : vanishes 1 (sub X bo1) := by
    intro i hi
    have : i = 0 := by omega
    subst i
    simp [sub, X, ho 0 (by omega), Rat.sub_self]
  unfold selectedLeg
  split
  · exact vanish_add hao (weaken (by omega) (vanish_mul ho (power_order r hr leg.2)))
  · have hk : 1 ≤ leg.2 := by
      rcases hv with h|h
      · contradiction
      · exact h
    exact vanish_add hae (weaken (by omega) (vanish_mul (vanish_any_zero be1) (power_order r hr leg.2)))

theorem sub_add_cancel (a b c : Series) : sub (add a b) (add a c) = sub b c := by
  funext i
  simp [sub, add]
  grind

/-- If paired parity is the same and changed even floors are at least m,
changed odd floors at least m-2, the selected-parent factor difference has
order at least m. Equal lengths are allowed with no floor lower bound. -/
theorem iv_selected_leg_difference (be1 bo1 r : Series) (ho : vanishes 2 bo1)
    (hr : vanishes 1 r) (m : Nat) (a b : Bool × Nat) (hp : a.1 = b.1)
    (hf : a.2 = b.2 ∨ (if a.1 then m ≤ a.2+2 ∧ m ≤ b.2+2 else m ≤ a.2 ∧ m ≤ b.2)) :
    vanishes m (sub (selectedLeg be1 bo1 r a) (selectedLeg be1 bo1 r b)) := by
  rcases hf with heq|hge
  · have h : a = b := Prod.ext hp heq
    subst b
    exact vanish_self _ _
  · unfold selectedLeg
    rw [← hp]
    by_cases hodd : a.1 = true
    · simp [hodd] at hge
      simp [hodd]
      rw [sub_add_cancel]
      exact vanish_sub (weaken (by omega) (vanish_mul ho (power_order r hr a.2)))
        (weaken (by omega) (vanish_mul ho (power_order r hr b.2)))
    · simp [hodd] at hge
      simp [hodd]
      rw [sub_add_cancel]
      exact vanish_sub (weaken (by omega) (vanish_mul (vanish_any_zero be1) (power_order r hr a.2)))
        (weaken (by omega) (vanish_mul (vanish_any_zero be1) (power_order r hr b.2)))

/-- Full arbitrary-size Case IV selected-parent suppression for paired legs.
Taking m as the first changed floor proves (4.2); taking m+1, when the
first even multiplicity agrees, proves the stronger bound needed in (4.3). -/
theorem iv_selected_product (be1 bo1 r : Series) (he : be1 0 = 1)
    (ho : vanishes 2 bo1) (hr : vanishes 1 r) (m : Nat) (hm : 1 ≤ m)
    (ps : List ((Bool × Nat) × (Bool × Nat)))
    (h : ∀ p ∈ ps, validLeg p.1 ∧ validLeg p.2 ∧ p.1.1 = p.2.1 ∧
      (p.1.2 = p.2.2 ∨ (if p.1.1 then m ≤ p.1.2+2 ∧ m ≤ p.2.2+2 else m ≤ p.1.2 ∧ m ≤ p.2.2))) :
    vanishes (m + ps.length - 1)
      (sub (product (ps.map (fun p => selectedLeg be1 bo1 r p.1)))
           (product (ps.map (fun p => selectedLeg be1 bo1 r p.2)))) := by
  let qs := ps.map (fun p => (selectedLeg be1 bo1 r p.1, selectedLeg be1 bo1 r p.2))
  have hq : ∀ q ∈ qs, vanishes 1 q.1 ∧ vanishes 1 q.2 ∧ vanishes m (sub q.1 q.2) := by
    intro q hq
    obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hq
    obtain ⟨h1,h2,h3,h4⟩ := h p hp
    exact ⟨iv_selected_leg_order be1 bo1 r he ho hr p.1 h1,
      iv_selected_leg_order be1 bo1 r he ho hr p.2 h2,
      iv_selected_leg_difference be1 bo1 r ho hr m p.1 p.2 h3 h4⟩
  have H := paired_product_vanish qs m hm hq
  simpa [qs, List.map_map, Function.comp_def] using H

/-! The two-jet map is exact for actual Cauchy-series operations. We use
these low jets to check all remaining projection and cancellation formulas. -/
structure Jet2 where
  c0 : Rat
  c1 : Rat
  c2 : Rat
  deriving DecidableEq, Repr

def jet (f : Series) : Jet2 := ⟨f 0, f 1, f 2⟩
def jc (a : Rat) : Jet2 := ⟨a,0,0⟩
def jx : Jet2 := ⟨0,1,0⟩
def ja (a b : Jet2) : Jet2 := ⟨a.c0+b.c0,a.c1+b.c1,a.c2+b.c2⟩
def js (a b : Jet2) : Jet2 := ⟨a.c0-b.c0,a.c1-b.c1,a.c2-b.c2⟩
def jm (a b : Jet2) : Jet2 := ⟨a.c0*b.c0,a.c0*b.c1+a.c1*b.c0,a.c0*b.c2+a.c1*b.c1+a.c2*b.c0⟩

theorem jet_add (a b : Series) : jet (add a b) = ja (jet a) (jet b) := rfl
theorem jet_sub (a b : Series) : jet (sub a b) = js (jet a) (jet b) := rfl
theorem jet_mul (a b : Series) : jet (mul a b) = jm (jet a) (jet b) := by
  simp [jet,jm,coeff0,coeff1,coeff2]

-- A common exact numerator calculation, independently of specialization.
theorem universal_projection_numerators (l k u v w z : Rat)
    (ht : l+k=u*(w+z)+w*v) :
    l-(u*(w+z)+w*v) = -k ∧
    l-(w*u+w*v) = u*z-k ∧
    l*(w+z)-(u*(w+z)*(w+z)+w*v*w) = w*v*z-k*(w+z) ∧
    l*w-(w*u*(w+z)+w*v*w) = -w*k := by grind

theorem universal_odd_identity (l k u v w z : Rat)
    (ht : l+k=u*(w+z)+w*v) (hd : l*k=u*v*w*z) :
    l*(w*v*z-k*(w+z)) = w*v*z*(w*v-k) := by grind

-- The equations below are precisely the jet images of trace, determinant,
-- B numerators and the ratio K/L. All are denominator-cleared.
def jtr (u v w z : Jet2) : Jet2 := ja (jm u (ja w z)) (jm w v)
def jdet (u v w z : Jet2) : Jet2 := jm (jm (jm u v) w) z

def projectionJet (u v w z l k be0 be1 bo0 bo1 r : Jet2) : Prop :=
  ja l k = jtr u v w z ∧ jm l k = jdet u v w z ∧ k.c0=0 ∧
  jm be0 (js l k) = js (jc 0) k ∧
  jm be1 (js l k) = js (jm u z) k ∧
  jm bo0 (js l k) = js (jm (jm w v) z) (jm k (ja w z)) ∧
  jm bo1 (js l k) = js (jc 0) (jm w k) ∧ jm r l = k

-- An exact first-order root identity, in the four scalar specializations.
theorem caseI_jet (w z : Rat) (l k be0 be1 bo0 bo1 r : Jet2)
    (hH : w+z ≠ 0)
    (hp : projectionJet (jc 1) jx (jc w) (jc z) l k be0 be1 bo0 bo1 r) :
    l.c0=w+z ∧ r.c0=0 ∧ (w+z)^2*r.c1=w*z ∧
    be0.c0=0 ∧ (w+z)^2*be0.c1=-(w*z) ∧ (w+z)*be1.c0=z ∧
    bo0.c0=0 ∧ bo0.c1=0 ∧ (w+z)^3*bo0.c2=w^3*z ∧
    bo1.c0=0 ∧ (w+z)^2*bo1.c1=-(w^2*z) := by
  obtain ⟨ht,hd,hk0,he0,he1,ho0,ho1,hr⟩ := hp
  have ht0 := congrArg Jet2.c0 ht
  have ht1 := congrArg Jet2.c1 ht
  have hd1 := congrArg Jet2.c1 hd
  have hd2 := congrArg Jet2.c2 hd
  have he00 := congrArg Jet2.c0 he0
  have he01 := congrArg Jet2.c1 he0
  have he10 := congrArg Jet2.c0 he1
  have ho00 := congrArg Jet2.c0 ho0
  have ho01 := congrArg Jet2.c1 ho0
  have ho02 := congrArg Jet2.c2 ho0
  have ho10 := congrArg Jet2.c0 ho1
  have ho11 := congrArg Jet2.c1 ho1
  have hr0 := congrArg Jet2.c0 hr
  have hr1 := congrArg Jet2.c1 hr
  simp [jtr,jdet,jc,jx,ja,js,jm] at ht0 ht1 hd1 hd2 he00 he01 he10 ho00 ho01 ho02 ho10 ho11 hr0 hr1
  have hL : l.c0=w+z := by grind
  have hK : (w+z)*k.c1=w*z := by grind
  have hL1 : l.c1=w-k.c1 := by grind
  have hK2 : (w+z)*k.c2=-(l.c1*k.c1) := by grind
  have hb00 : be0.c0=0 := by grind
  have hb01 : (w+z)*be0.c1=-k.c1 := by grind
  have hb10 : (w+z)*be1.c0=z := by grind
  have hbO00 : bo0.c0=0 := by grind
  have hbO01 : bo0.c1=0 := by grind
  have hbO02 : bo0.c2=-k.c2 := by grind
  have hbO10 : bo1.c0=0 := by grind
  have hbO11 : (w+z)*bo1.c1=-(w*k.c1) := by grind
  have hR0 : r.c0=0 := by grind
  have hR1 : (w+z)*r.c1=k.c1 := by grind
  refine ⟨hL,hR0,?_,hb00,?_,hb10,hbO00,hbO01,?_,hbO10,?_⟩
  · grind
  · grind
  · calc
      (w+z)^3*bo0.c2 = (w+z)^2*(l.c1*k.c1) := by grind
      _ = w^3*z := by grind
  · grind

theorem caseII_jet (w z : Rat) (l k be0 be1 bo0 bo1 r : Jet2)
    (hw : w ≠ 0)
    (hp : projectionJet jx (jc 1) (jc w) (jc z) l k be0 be1 bo0 bo1 r) :
    l.c0=w ∧ k.c1=z ∧ l.c1=w ∧ r.c0=0 ∧ w*r.c1=z ∧
    be0.c0=0 ∧ w*be0.c1=-z ∧ be1.c0=0 ∧ be1.c1=0 ∧
    bo0.c0=z ∧ bo1.c0=0 ∧ bo1.c1=-z := by
  obtain ⟨ht,hd,hk0,he0,he1,ho0,ho1,hr⟩ := hp
  have ht0 := congrArg Jet2.c0 ht
  have ht1 := congrArg Jet2.c1 ht
  have hd1 := congrArg Jet2.c1 hd
  have he00 := congrArg Jet2.c0 he0
  have he01 := congrArg Jet2.c1 he0
  have he10 := congrArg Jet2.c0 he1
  have he11 := congrArg Jet2.c1 he1
  have ho00 := congrArg Jet2.c0 ho0
  have ho10 := congrArg Jet2.c0 ho1
  have ho11 := congrArg Jet2.c1 ho1
  have hr0 := congrArg Jet2.c0 hr
  have hr1 := congrArg Jet2.c1 hr
  simp [jtr,jdet,jc,jx,ja,js,jm] at ht0 ht1 hd1 he00 he01 he10 he11 ho00 ho10 ho11 hr0 hr1
  have hL : l.c0=w := by grind
  have hK : k.c1=z := by grind
  have hL1 : l.c1=w := by grind
  have hb00 : be0.c0=0 := by grind
  have hb01 : w*be0.c1=-z := by grind
  have hb10 : be1.c0=0 := by grind
  have hb11 : be1.c1=0 := by grind
  have hbO00 : bo0.c0=z := by grind
  have hbO10 : bo1.c0=0 := by grind
  have hbO11 : bo1.c1=-z := by grind
  have hR0 : r.c0=0 := by grind
  have hR1 : w*r.c1=z := by grind
  exact ⟨hL,hK,hL1,hR0,hR1,hb00,hb01,hb10,hb11,hbO00,hbO10,hbO11⟩

theorem caseIII_jet (u v : Rat) (l k be0 be1 bo0 bo1 r : Jet2)
    (hJ : u+v ≠ 0)
    (hp : projectionJet (jc u) (jc v) (jc 1) jx l k be0 be1 bo0 bo1 r) :
    l.c0=u+v ∧ (u+v)*k.c1=u*v ∧ r.c0=0 ∧ (u+v)^2*r.c1=u*v ∧
    be0.c0=0 ∧ (u+v)^2*be0.c1=-(u*v) ∧
    be1.c0=0 ∧ (u+v)^2*be1.c1=u^2 ∧
    bo0.c0=0 ∧ (u+v)^2*bo0.c1=v^2 ∧
    bo1.c0=0 ∧ (u+v)^2*bo1.c1=-(u*v) := by
  obtain ⟨ht,hd,hk0,he0,he1,ho0,ho1,hr⟩ := hp
  have ht0 := congrArg Jet2.c0 ht
  have hd1 := congrArg Jet2.c1 hd
  have he00 := congrArg Jet2.c0 he0
  have he01 := congrArg Jet2.c1 he0
  have he10 := congrArg Jet2.c0 he1
  have he11 := congrArg Jet2.c1 he1
  have ho00 := congrArg Jet2.c0 ho0
  have ho01 := congrArg Jet2.c1 ho0
  have ho10 := congrArg Jet2.c0 ho1
  have ho11 := congrArg Jet2.c1 ho1
  have hr0 := congrArg Jet2.c0 hr
  have hr1 := congrArg Jet2.c1 hr
  simp [jtr,jdet,jc,jx,ja,js,jm] at ht0 hd1 he00 he01 he10 he11 ho00 ho01 ho10 ho11 hr0 hr1
  have hL : l.c0=u+v := by grind
  have hK : (u+v)*k.c1=u*v := by grind
  have hb00 : be0.c0=0 := by grind
  have hb01 : (u+v)*be0.c1=-k.c1 := by grind
  have hb10 : be1.c0=0 := by grind
  have hb11 : (u+v)*be1.c1=u-k.c1 := by grind
  have hbO00 : bo0.c0=0 := by grind
  have hbO01 : (u+v)*bo0.c1=v-k.c1 := by grind
  have hbO10 : bo1.c0=0 := by grind
  have hbO11 : (u+v)*bo1.c1=-k.c1 := by grind
  have hR0 : r.c0=0 := by grind
  have hR1 : (u+v)*r.c1=k.c1 := by grind
  exact ⟨hL,hK,hR0,by grind,hb00,by grind,hb10,by grind,hbO00,by grind,hbO10,by grind⟩

def projectionSeries (u v w z l k be0 be1 bo0 bo1 r : Series) : Prop :=
  add l k = add (mul u (add w z)) (mul w v) ∧
  mul l k = mul (mul (mul u v) w) z ∧ k 0=0 ∧
  mul be0 (sub l k) = sub zero k ∧
  mul be1 (sub l k) = sub (mul u z) k ∧
  mul bo0 (sub l k) = sub (mul (mul w v) z) (mul k (add w z)) ∧
  mul bo1 (sub l k) = sub zero (mul w k) ∧ mul r l = k

theorem jet_zero : jet zero = jc 0 := rfl
theorem jet_one : jet one = jc 1 := rfl
theorem jet_X : jet X = jx := rfl
theorem jet_const (u : Rat) : jet (const u) = jc u := by
  simp [jet,const,scale,one,jc,Rat.mul_one,Rat.mul_zero]

theorem projection_series_to_jet (u v w z l k be0 be1 bo0 bo1 r : Series)
    (h : projectionSeries u v w z l k be0 be1 bo0 bo1 r) :
    projectionJet (jet u) (jet v) (jet w) (jet z) (jet l) (jet k) (jet be0) (jet be1) (jet bo0) (jet bo1) (jet r) := by
  obtain ⟨htr,hd,hk,he0,he1,ho0,ho1,hr⟩ := h
  have t := congrArg jet htr
  have d := congrArg jet hd
  have e0 := congrArg jet he0
  have e1 := congrArg jet he1
  have o0 := congrArg jet ho0
  have o1 := congrArg jet ho1
  have rr := congrArg jet hr
  simp only [jet_add,jet_sub,jet_mul,jet_zero] at t d e0 e1 o0 o1 rr
  exact ⟨t,d,hk,e0,e1,o0,o1,rr⟩

-- Product first derivative at a unit baseline, without a degree bound.
def jproduct : List Jet2 → Jet2
  | [] => jc 1
  | a::as => jm a (jproduct as)

theorem jet_product (xs : List Series) : jet (product xs) = jproduct (xs.map jet) := by
  induction xs with
  | nil => exact jet_one
  | cons a as ih => simp [product,jproduct,jet_mul,ih]

theorem jproduct_pair_derivative (xs : List (Jet2 × Jet2)) (c : Rat)
    (h : ∀ p ∈ xs, p.1.c0=1 ∧ p.2.c0=1 ∧ p.1.c1-p.2.c1=c) :
    (jproduct (xs.map Prod.fst)).c0=1 ∧ (jproduct (xs.map Prod.snd)).c0=1 ∧
    (jproduct (xs.map Prod.fst)).c1-(jproduct (xs.map Prod.snd)).c1=(xs.length : Rat)*c := by
  induction xs with
  | nil => simp [jproduct,jc]; grind
  | cons p ps ih =>
    obtain ⟨h1,h2,h3⟩ := h p (by simp)
    obtain ⟨ih1,ih2,ih3⟩ := ih (fun q hq => h q (by simp [hq]))
    simp [jproduct,jm,h1,h2,ih1,ih2,Rat.one_mul,Rat.mul_one]
    grind

-- The first derivative difference of each A baseline in Case III.
theorem caseIII_baseline_derivatives (u v : Rat) (l k be0 be1 bo0 bo1 r : Jet2)
    (hJ : u+v ≠ 0)
    (hp : projectionJet (jc u) (jc v) (jc 1) jx l k be0 be1 bo0 bo1 r) :
    (js (jc 1) be0).c0=1 ∧ (js (jc 1) be1).c0=1 ∧
    (js (ja (jc 1) jx) bo0).c0=1 ∧ (js (jc 1) bo1).c0=1 ∧
    (u+v)*((js (jc 1) be0).c1-(js (jc 1) be1).c1)=u ∧
    (u+v)*((js (ja (jc 1) jx) bo0).c1-(js (jc 1) bo1).c1)=u := by
  obtain ⟨_,_,_,_,he0,he1,he10,he11,ho0,ho1,ho10,ho11⟩ := caseIII_jet u v l k be0 be1 bo0 bo1 r hJ hp
  simp [js,jc,ja,jx,he0,he10,ho0,ho10]
  constructor <;> grind

private theorem weighted_pair_split (u v a b p q x y : Rat)
    (h : u*x+v*y=0) :
    u*(p+a*x)+v*(q+b*y)=(u*p+v*q)+(a-b)*(u*x) := by grind

private theorem weighted_pair_scale (J u x a p : Rat) :
    J^3*(p+a*(u*x))=J^2*(J*p)+(J*a)*u*(J^2*x) := by grind

private theorem weighted_pair_finish (J u v k d : Rat) (h : J*k=u*v) :
    J^2*(-k^2)+((d-1)*u)*u*(v^2) = (d-2)*u^2*v^2 := by grind

theorem caseIII_second_cancel (u v d : Rat) (l k be0 be1 bo0 bo1 r D0 D1 : Jet2)
    (hJ : u+v ≠ 0)
    (hp : projectionJet (jc u) (jc v) (jc 1) jx l k be0 be1 bo0 bo1 r)
    (hD0 : D0.c0=1) (hD1 : D1.c0=1)
    (hD : (u+v)*(D0.c1-D1.c1)=(d-1)*u) :
    let C := ja (jm (jc u) (jm D0 bo0)) (jm (jc v) (jm D1 bo1))
    C.c0=0 ∧ C.c1=0 ∧ (u+v)^3*C.c2=(d-2)*u^2*v^2 := by
  obtain ⟨hL,hK,_,_,_,_,_,_,hb00,hb01,hb10,hb11⟩ := caseIII_jet u v l k be0 be1 bo0 bo1 r hJ hp
  obtain ⟨ht,hd,hk0,_,_,ho0,ho1,_⟩ := hp
  have ht1 := congrArg Jet2.c1 ht
  have hd2 := congrArg Jet2.c2 hd
  have ho02 := congrArg Jet2.c2 ho0
  have ho12 := congrArg Jet2.c2 ho1
  simp [jtr,jdet,jc,jx,ja,js,jm,hL,hk0,hb00,hb10] at ht1 hd2 ho02 ho12
  have hcancel : u*bo0.c1+v*bo1.c1=0 := by grind
  have hk2 : (u+v)*k.c2=-(l.c1*k.c1) := by grind
  have hrow : (u+v)*(u*bo0.c2+v*bo1.c2)=-(k.c1^2) := by grind
  simp [ja,jm,jc,hD0,hD1,hb00,hb10,Rat.add_zero]
  refine ⟨hcancel, ?_⟩
  rw [weighted_pair_split u v D0.c1 D1.c1 bo0.c2 bo1.c2 bo0.c1 bo1.c1 hcancel]
  rw [weighted_pair_scale, hrow,hD,hb01]
  exact weighted_pair_finish (u+v) u v k.c1 d hK

theorem caseII_baseline_derivatives (w z : Rat) (l k be0 be1 bo0 bo1 r : Jet2)
    (hw : w ≠ 0)
    (hp : projectionJet jx (jc 1) (jc w) (jc z) l k be0 be1 bo0 bo1 r) :
    (js (jc 1) be0).c0=1 ∧ (js (jc 1) be1).c0=1 ∧
    w*((js (jc 1) be0).c1-(js (jc 1) be1).c1)=z := by
  obtain ⟨_,_,_,_,_,h0,h1,h10,h11,_,_,_⟩ := caseII_jet w z l k be0 be1 bo0 bo1 r hw hp
  simp [js,jc,h0,h10,h11]
  grind

theorem caseII_second_cancel (w z d : Rat) (l k be0 be1 bo0 bo1 r D0 D1 : Jet2)
    (hw : w ≠ 0)
    (hp : projectionJet jx (jc 1) (jc w) (jc z) l k be0 be1 bo0 bo1 r)
    (hD0 : D0.c0=1) (hD1 : D1.c0=1) (hD : w*(D0.c1-D1.c1)=(d-1)*z) :
    let C := ja (jm jx (jm D0 bo0)) (jm D1 bo1)
    C.c0=0 ∧ C.c1=0 ∧ w*C.c2=(d-2)*z^2 := by
  obtain ⟨hL,hK,hL1,_,_,_,_,_,_,hb00,hb10,hb11⟩ := caseII_jet w z l k be0 be1 bo0 bo1 r hw hp
  obtain ⟨_,hd,hk0,_,_,ho0,ho1,_⟩ := hp
  have hd2 := congrArg Jet2.c2 hd
  have ho01 := congrArg Jet2.c1 ho0
  have ho12 := congrArg Jet2.c2 ho1
  simp [jdet,jc,jx,ja,js,jm,hL,hK,hL1,hk0,hb00,hb10,hb11] at hd2 ho01 ho12
  have hk2 : k.c2 = -z := by grind
  have hrow : w*(bo0.c1+bo1.c2)=-(z^2) := by grind
  simp [ja,jm,jx,hD0,hD1,hb00,hb10,hb11]
  grind

end Spider25

#print axioms Spider25.iv_numerators
#print axioms Spider25.iv_odd_numerator_identity
#print axioms Spider25.iv_root_jet
#print axioms Spider25.iv_projection_jet
#print axioms Spider25.paired_product_vanish
#print axioms Spider25.iv_selected_product

#print axioms Spider25.jet_mul
#print axioms Spider25.universal_projection_numerators
#print axioms Spider25.universal_odd_identity
#print axioms Spider25.caseI_jet
#print axioms Spider25.caseII_jet
#print axioms Spider25.caseIII_jet

#print axioms Spider25.projection_series_to_jet
#print axioms Spider25.jproduct_pair_derivative
#print axioms Spider25.caseIII_baseline_derivatives
#print axioms Spider25.caseIII_second_cancel
#print axioms Spider25.caseII_baseline_derivatives
#print axioms Spider25.caseII_second_cancel
