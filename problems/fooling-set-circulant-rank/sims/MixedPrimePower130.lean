import Std

/-! Kernel-checked algebra and support-budget descent for the mixed prime-power
rank theorem. This file does not formalize Fourier analysis or cyclotomic
irreducibility; the inductive support trace records their exact consequences. -/
namespace MixedPrimePower130

-- A trace of the primitive p-power support recursion. At level a+1, the
-- primitive stratum has (p-1)*p^a frequencies. If only one function has it,
-- the other descends and averaging preserves the lower support exactly.
-- The Boolean records whether the second function is nonconstant.
inductive SupportTrace (p : Nat) : Nat → Nat → Nat → Bool → Prop where
  | base : SupportTrace p 0 1 1 false
  | both (a u v : Nat) (hu : (p-1)*p^a ≤ u) (hv : (p-1)*p^a ≤ v) :
      SupportTrace p (a+1) u v true
  | onlyU {a u v : Nat} {vary : Bool} (h : SupportTrace p a u v vary) :
      SupportTrace p (a+1) (u+(p-1)*p^a) v vary
  | onlyV {a u v : Nat} {vary : Bool} (h : SupportTrace p a u v vary) :
      SupportTrace p (a+1) u (v+(p-1)*p^a) true

-- The arithmetic inequality for the both-primitive branch.
theorem both_primitive_cost (p m t u v : Nat) (hp : 3 ≤ p) (hm : 1 ≤ m)
    (ht : 1 ≤ t) (hu : (p-1)*m ≤ u) (hv : (p-1)*m ≤ v) :
    p*m+2*t ≤ u+t*v+1 := by
  have hpm : 2*m ≤ (p-1)*m := Nat.mul_le_mul_right m (by omega)
  have hm2 : 2 ≤ 2*m := by omega
  have hw : 2 ≤ (p-1)*m := by omega
  have huv : (p-1)*m+t*((p-1)*m) ≤ u+t*v := Nat.add_le_add hu (Nat.mul_le_mul_left t hv)
  have hsum : (p-1)*m+(p-1)*m = p*m+(p-2)*m := by
    rw [← Nat.add_mul, ← Nat.add_mul]
    congr 1
    omega
  have hsplit : t*((p-1)*m) = (t-1)*((p-1)*m)+(p-1)*m := by
    calc
      t*((p-1)*m) = ((t-1)+1)*((p-1)*m) := by congr 1; omega
      _ = (t-1)*((p-1)*m)+(p-1)*m := by rw [Nat.add_mul,Nat.one_mul]
  have h3 : 2*(t-1) ≤ (t-1)*((p-1)*m) := by
    rw [Nat.mul_comm 2 (t-1)]
    exact Nat.mul_le_mul_left (t-1) hw
  have h4 : 1 ≤ (p-2)*m := by
    have h := Nat.mul_le_mul (by omega : 1 ≤ p-2) hm
    simpa using h
  omega

theorem pow_succ_split (p a : Nat) (hp : 1 ≤ p) :
    p^(a+1) = p^a+(p-1)*p^a := by
  calc
    p^(a+1) = ((p-1)+1)*p^a := by rw [Nat.sub_add_cancel hp, Nat.pow_succ, Nat.mul_comm]
    _ = p^a+(p-1)*p^a := by rw [Nat.add_mul,Nat.one_mul,Nat.add_comm]

theorem support_trace_bound {p a u v : Nat} {vary : Bool}
    (hp : 3 ≤ p) (t : Nat) (ht : 1 ≤ t) (h : SupportTrace p a u v vary) :
    p^a+t ≤ u+t*v ∧ (vary = true → p^a+2*t ≤ u+t*v+1) := by
  induction h with
  | base => simp
  | both a u v hu hv =>
    have hm : 1 ≤ p^a := Nat.one_le_pow _ _ (by omega)
    have hc := both_primitive_cost p (p^a) t u v hp hm ht hu hv
    rw [Nat.pow_succ, Nat.mul_comm (p^a) p]
    exact ⟨by omega, fun _ => hc⟩
  | @onlyU a u v vary h ih =>
    have hpw := pow_succ_split p a (by omega)
    rw [hpw]
    exact ⟨by omega, fun hv => by have hi := ih.2 hv; omega⟩
  | @onlyV a u v vary h ih =>
    have hpw := pow_succ_split p a (by omega)
    rw [hpw, Nat.mul_add]
    have hm : 1 ≤ p^a := Nat.one_le_pow _ _ (by omega)
    have hprim : 1 ≤ (p-1)*p^a := by
      have h := Nat.mul_le_mul (by omega : 1 ≤ p-1) hm
      simpa using h
    have he : (p-1)*p^a+t ≤ t*((p-1)*p^a)+1 := by
      generalize hw : (p-1)*p^a = w at hprim ⊢
      have hh := Nat.mul_le_mul_left (t-1) hprim
      have hsplit : t*w = (t-1)*w+w := by
        calc
          t*w = ((t-1)+1)*w := by congr 1; omega
          _ = (t-1)*w+w := by rw [Nat.add_mul,Nat.one_mul]
      simp only [Nat.mul_one] at hh
      omega
    exact ⟨by omega, fun _ => by omega⟩

-- If the weight t is the number of primitive x frequencies, a nonconstant
-- difference forces the full m+2t-1 rank at that stage of the descent.
theorem nonconstant_fold_budget {p a u v r t : Nat} (hp : 3 ≤ p)
    (ht : 1 ≤ t) (h : SupportTrace p a u v true)
    (hr : u+t*v ≤ r) : p^a+2*t ≤ r+1 := by
  have h' := (support_trace_bound hp t ht h).2 rfl
  omega

-- If the zero y-frequency is already present in the primitive x stratum,
-- a further nontrivial p-power y conductor costs at least 2t more.
theorem extra_primitive_impossible (m t e r : Nat) (ht : 1 ≤ t)
    (he : 2 ≤ e) (hr : m+t+t*e ≤ r) : m+2*t ≤ r+1 := by
  have h := Nat.mul_le_mul_left t he
  omega

-- Sum/product identity for the two folded slices.
theorem mixed_fold_identity (a b c d : Rat) :
    (a+c)*(b-d)+(a-c)*(b+d) = 2*(a*b-c*d) := by grind

-- The even-subgroup additive classification used in the descent.
-- Here x and y have involutions; s is a nonidentity self-inverse x.
theorem even_additive_shape {X Y : Type} (x0 : X) (y0 : Y)
    (nx : X → X) (ny : Y → Y) (A : X → Rat) (B : Y → Rat)
    (s : X) (hs : s ≠ x0) (hns : nx s = s)
    (hnx : nx x0 = x0) (hny : ny y0 = y0)
    (hnyinv : ∀ y, ny (ny y) = y)
    (ha : A x0 = 1) (hb : B y0 = 1)
    (hex : ∃ y, y ≠ y0)
    (hprod : ∀ x y, x ≠ x0 ∨ y ≠ y0 →
       (A x+B y-1)*(A (nx x)+B (ny y)-1)=0) :
    (∀ x, x ≠ x0 → A x=0) ∧
      (∀ y, y ≠ y0 → (B y=0 ∧ B (ny y)=1) ∨ (B y=1 ∧ B (ny y)=0)) := by
  have hss := hprod s y0 (Or.inl hs)
  rw [hns,hny,hb] at hss
  have hAs : A s = 0 := by grind
  have hB (y : Y) (hy : y ≠ y0) :
      (B y=0 ∧ B (ny y)=1) ∨ (B y=1 ∧ B (ny y)=0) := by
    have h0 := hprod x0 y (Or.inr hy)
    have h1 := hprod s y (Or.inl hs)
    rw [ha,hnx,ha] at h0
    rw [hAs,hns,hAs] at h1
    grind
  obtain ⟨y,hy⟩ := hex
  have hnyne : ny y ≠ y0 := by
    intro hh
    have hh2 := hnyinv y
    rw [hh,hny] at hh2
    exact hy hh2.symm
  constructor
  · intro x hx
    have h0 := hprod x y0 (Or.inl hx)
    have h1 := hprod x y (Or.inl hx)
    have h2 := hprod x (ny y) (Or.inl hx)
    rw [hny,hb] at h0
    rw [hnyinv] at h2
    rcases hB y hy with h | h <;> obtain ⟨h1',h2'⟩ := h <;> rw [h1',h2'] at h1 <;> rw [h1',h2'] at h2 <;> grind
  · exact hB

-- Finite sum expansion; the sums over the same coset and its negation
-- both have zero additive offset by the exact Fourier projection.
theorem sum_expand {X : Type} (xs : List X) (g h : X → Rat) (a b : Rat) :
    (xs.map (fun x => (a+g x)*(b+h x))).sum =
      (xs.length : Rat)*a*b + a*(xs.map h).sum + b*(xs.map g).sum +
      (xs.map (fun x => g x*h x)).sum := by
  induction xs with
  | nil => simp; grind
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons, ih]
    push_cast
    grind

theorem sum_map_zero {X : Type} (xs : List X) (g : X → Rat)
    (h : ∀ x ∈ xs, g x = 0) : (xs.map g).sum = 0 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [h x (by simp), ih (fun z hz => h z (by simp [hz]))]
    grind

theorem sum_map_const {X : Type} (xs : List X) (g : X → Rat) (c : Rat)
    (h : ∀ x ∈ xs, g x = c) : (xs.map g).sum = (xs.length : Rat)*c := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    rw [h x (by simp), ih (fun z hz => h z (by simp [hz]))]
    push_cast
    grind

-- For any self-inverse coset away from x=0, the paired products of its
-- average slice are constant, and equal to the square at y=0.
theorem coset_constant_product {X Y : Type} (xs : List X) (g h : X → Rat)
    (F : Y → Rat) (ny : Y → Y) (y0 : Y) (hy0 : ny y0=y0)
    (hn : (xs.length : Rat) ≠ 0)
    (hg : (xs.map g).sum=0) (hh : (xs.map h).sum=0)
    (hp : ∀ x ∈ xs, ∀ y, (F y+g x)*(F (ny y)+h x)=0) :
    ∀ y, F y*F (ny y)=F y0*F y0 := by
  have hsum (y : Y) :
      (xs.length : Rat)*F y*F (ny y) + (xs.map (fun x => g x*h x)).sum=0 := by
    have hz := sum_map_zero xs (fun x => (F y+g x)*(F (ny y)+h x)) (fun x hx => hp x hx y)
    rw [sum_expand, hg, hh] at hz
    grind
  intro y
  have h1 := hsum y
  have h0 := hsum y0
  rw [hy0] at h0
  grind

-- A non-even slice forces every pure-x offset on a self-inverse coset
-- to vanish, because the two zero products differ by a nonzero factor.
theorem non_even_coset_zero {X Y : Type} (xs : List X) (g h : X → Rat)
    (F : Y → Rat) (ny : Y → Y) (y0 : Y) (hy0 : ny y0=y0)
    (hInv : ∀ y, ny (ny y)=y) (hn : (xs.length : Rat) ≠ 0)
    (hg : (xs.map g).sum=0) (hne : ∃ y, F y ≠ F (ny y))
    (hp : ∀ x ∈ xs, ∀ y, (F y+g x)*(F (ny y)+h x)=0) :
    F y0=0 ∧ ∀ x ∈ xs, g x=0 ∧ h x=0 := by
  obtain ⟨y,hy⟩ := hne
  have heq (x : X) (hx : x ∈ xs) : g x = h x := by
    have h1 := hp x hx y
    have h2 := hp x hx (ny y)
    rw [hInv] at h2
    grind
  have hc (x : X) (hx : x ∈ xs) : g x = -(F y0) := by
    have h0 := hp x hx y0
    rw [hy0, ← heq x hx] at h0
    grind
  have hs := sum_map_const xs g (-(F y0)) hc
  rw [hg] at hs
  have hf : F y0=0 := by grind
  exact ⟨hf,fun x hx => by have h1 := hc x hx; have h2 := heq x hx; grind⟩

-- The shifted mixed identity has nonzero mean at every quotient level.
-- invm = 1/m <= 1/3 and alpha = d/q <= 1/2.
theorem shifted_mean_negative (alpha invm z : Rat) (ha : 0 < alpha)
    (ha' : alpha ≤ 1/2) (hm : invm ≤ 1/3) :
    2*alpha*invm+2*alpha*(alpha-1)-2*z*z < 0 := by
  have h1 : invm+alpha-1 ≤ -(1/6) := by grind
  have h2 : alpha*(invm+alpha-1) ≤ alpha*(-(1/6)) := by
    exact Rat.mul_le_mul_of_nonneg_left h1 (by grind)
  have h3 : 0 ≤ z*z := by
    by_cases hz : 0 ≤ z
    · exact Rat.mul_nonneg hz hz
    · have hneg : 0 ≤ -z := by grind
      have h := Rat.mul_nonneg hneg hneg
      grind
  grind

-- For y!=0, the orientation values are complementary in {0,1}.
theorem orientation_product (a u v : Rat) (hu : u=0 ∧ v=1 ∨ u=1 ∧ v=0) :
    (a-u)*(a-v)=a*(a-1) := by grind

#print axioms support_trace_bound
#print axioms nonconstant_fold_budget
#print axioms extra_primitive_impossible
#print axioms mixed_fold_identity
#print axioms even_additive_shape
#print axioms coset_constant_product
#print axioms non_even_coset_zero
#print axioms shifted_mean_negative
#print axioms orientation_product

end MixedPrimePower130
