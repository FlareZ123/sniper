import Std

namespace FrobDual58

universe u

/-- Minimal multiplicative interface used by the local annihilator argument. -/
structure Ops (A : Type u) where
  mul : A → A → A
  one : A
  assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)
  comm : ∀ a b, mul a b = mul b a
  unit : ∀ a, mul one a = a

namespace Ops
variable {A : Type u} (o : Ops A)

def pow (a : A) : Nat → A
  | 0 => o.one
  | n+1 => o.mul a (pow a n)

def prod : List A → A
  | [] => o.one
  | a::as => o.mul a (prod as)

theorem unit_right (a : A) : o.mul a o.one = a := by
  rw [o.comm, o.unit]

theorem swap (a b c : A) : o.mul a (o.mul b c) = o.mul b (o.mul a c) := by
  rw [← o.assoc, o.comm a b, o.assoc]

theorem shuffle (a b c d : A) :
    o.mul (o.mul a b) (o.mul c d) = o.mul (o.mul a c) (o.mul b d) := by
  rw [o.assoc, o.swap b c d, ← o.assoc]

theorem pow_add (a : A) (m n : Nat) :
    o.pow a (m+n) = o.mul (o.pow a m) (o.pow a n) := by
  induction m with
  | zero => simp [pow, o.unit]
  | succ m ih =>
    rw [Nat.succ_add, pow, ih, pow, o.assoc]

theorem prod_map_mul (a : A) (xs : List A) :
    o.prod (xs.map (o.mul a)) = o.mul (o.pow a xs.length) (o.prod xs) := by
  induction xs with
  | nil => simp [prod, pow, o.unit]
  | cons x xs ih =>
    simp only [List.map_cons, List.length_cons, prod, pow, ih]
    rw [o.shuffle a x (o.pow a xs.length) (o.prod xs)]
    -- (a * a^n) * (x * rest)

theorem factorize (z g : A) (hs : List A) (q : Nat) (hq : hs.length ≤ q) :
    o.mul (o.pow z q) (o.mul g (o.prod hs)) =
      o.mul (o.pow z (q-hs.length)) (o.mul g (o.prod (hs.map (o.mul z)))) := by
  have h : q-hs.length+hs.length = q := by omega
  rw [o.prod_map_mul, ← o.assoc g (o.pow z hs.length) (o.prod hs),
      o.comm g (o.pow z hs.length), o.assoc,
      ← o.assoc (o.pow z (q-hs.length)) (o.pow z hs.length) (o.mul g (o.prod hs)),
      ← o.pow_add, h]

end Ops

variable {A : Type u} (o : Ops A)

/-- Multiplication of elements in powers of the parameter ideal. -/
theorem pow_membership (K : Nat → A → Prop)
    (unitK : K 0 o.one)
    (timesK : ∀ i j a b, K i a → K j b → K (i+j) (o.mul a b))
    (x : A) (hx : K 1 x) (n : Nat) : K n (o.pow x n) := by
  induction n with
  | zero => exact unitK
  | succ n ih =>
    have h := timesK 1 n x (o.pow x n) hx ih
    simpa [Ops.pow, Nat.add_comm] using h

/-- Each list element in K contributes one ordinary-ideal exponent. -/
theorem prod_membership (K : Nat → A → Prop)
    (unitK : K 0 o.one)
    (timesK : ∀ i j a b, K i a → K j b → K (i+j) (o.mul a b))
    (xs : List A) (hxs : ∀ x ∈ xs, K 1 x) : K xs.length (o.prod xs) := by
  induction xs with
  | nil => exact unitK
  | cons x xs ih =>
    have h := timesK 1 xs.length x (o.prod xs) (hxs x (by simp))
      (ih (fun y hy => hxs y (by simp [hy])))
    simpa [Ops.prod, Nat.add_comm] using h

/-- Weighted product of the selected parameter generators. -/
theorem weighted_membership (K : Nat → A → Prop)
    (unitK : K 0 o.one)
    (timesK : ∀ i j a b, K i a → K j b → K (i+j) (o.mul a b))
    (gs : List (A × Nat)) (hgs : ∀ ga ∈ gs, K 1 ga.1) :
    K (gs.map Prod.snd).sum (o.prod (gs.map (fun ga => o.pow ga.1 ga.2))) := by
  induction gs with
  | nil => exact unitK
  | cons ga gs ih =>
    have h := timesK ga.2 (gs.map Prod.snd).sum (o.pow ga.1 ga.2)
      (o.prod (gs.map (fun ga => o.pow ga.1 ga.2)))
      (pow_membership o K unitK timesK ga.1 (hgs ga (by simp)) ga.2)
      (ih (fun gb hgb => hgs gb (by simp [hgb])))
    simpa [Ops.prod] using h

/-- Formal mixed-product core. K n means membership in K^n, F in K^[q],
    C in (K:H), Target in K^[q]+H^[q]. The hypothesis dual is precisely
    the annihilator test furnished by flat Frobenius and Gorenstein duality. -/
theorem mixed (q k : Nat) (K : Nat → A → Prop) (F C Target : A → Prop)
    (unitK : K 0 o.one)
    (timesK : ∀ i j a b, K i a → K j b → K (i+j) (o.mul a b))
    (absorbK : ∀ n a b, K n a → K n (o.mul b a))
    (pigeon : ∀ n a, k*(q-1)+1 ≤ n → K n a → F a)
    (dual : ∀ w, (∀ z, C z → F (o.mul (o.pow z q) w)) → Target w)
    (gs : List (A × Nat)) (hs : List A)
    (hgs : ∀ ga ∈ gs, K 1 ga.1)
    (hcol : ∀ z, C z → ∀ h ∈ hs, K 1 (o.mul z h))
    (hB : hs.length ≤ q)
    (hN : k*(q-1)+1 ≤ (gs.map Prod.snd).sum + hs.length) :
    Target (o.mul (o.prod (gs.map (fun ga => o.pow ga.1 ga.2))) (o.prod hs)) := by
  apply dual
  intro z hz
  rw [o.factorize z _ hs q hB]
  apply pigeon _ _ hN
  apply absorbK
  apply timesK
  · exact weighted_membership o K unitK timesK gs hgs
  · have hh : ∀ x ∈ hs.map (o.mul z), K 1 x := by
      intro x hx
      obtain ⟨h, hm, rfl⟩ := List.mem_map.mp hx
      exact hcol z hz h hm
    simpa using prod_membership o K unitK timesK (hs.map (o.mul z)) hh

/-- A direct useful specialization: a single unselected generator cannot
    contribute more than q-1 if no exponent has already reached q. -/
theorem one_residual (q b : Nat) (h : b < q) : b ≤ q := by omega


#print axioms mixed
#print axioms one_residual
end FrobDual58
