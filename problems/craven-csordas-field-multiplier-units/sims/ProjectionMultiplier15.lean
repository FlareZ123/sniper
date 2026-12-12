import Std
namespace ProjectionMultiplier15
open Lean.Grind
universe u
variable {K : Type u} [Field K]
local instance : NatCast K := Semiring.natCast

-- Literal encoding: a monomial of f(X^q)*X^(M-d)*h(X).
def encExp (M d q j r : Nat) : Nat := q*j+(M-d)+r

theorem retained_iff (M d A j r : Nat)
    (hd : d < M) (hj : j ≤ d) (hr : r ≤ d) :
    encExp M d (M*A+1) j r % M = 0 ↔ j+r=d := by
  have he : encExp M d (M*A+1) j r = (M-d+j+r)+M*(A*j) := by
    unfold encExp
    rw [Nat.add_mul, Nat.one_mul, Nat.mul_assoc]
    omega
  rw [he,Nat.add_mul_mod_self_left]
  by_cases h : M-d+j+r < M
  · rw [Nat.mod_eq_of_lt h]
    omega
  · rw [Nat.mod_eq_sub_mod (by omega : M-d+j+r ≥ M)]
    rw [Nat.mod_eq_of_lt (by omega : M-d+j+r-M < M)]
    omega

theorem retained_exponent (M d A j r : Nat)
    (hd : d < M) (hs : j+r=d) :
    encExp M d (M*A+1) j r = M*(A*j+1) := by
  unfold encExp
  rw [Nat.add_mul, Nat.one_mul, Nat.mul_assoc, Nat.mul_add, Nat.mul_one]
  omega

-- A finite list of contributions from h indexed by its exponent r.
-- The retained pair contains the exact exponent and product coefficient.
def term (M d q j r : Nat) (f h : Nat → K) : Option (Nat × K) :=
  if encExp M d q j r % M = 0 then some (encExp M d q j r, f j*h r) else none

theorem term_iff (M d A j r : Nat) (f h : Nat → K)
    (hd : d<M) (hj : j≤d) (hr : r≤d) :
    term M d (M*A+1) j r f h =
      if r=d-j then some (M*(A*j+1),f j*h (d-j)) else none := by
  unfold term
  have h0 := retained_iff M d A j r hd hj hr
  by_cases he : r=d-j
  · have hs : j+r=d := by omega
    rw [ite_eq_left he, ite_eq_left (h0.mpr hs), retained_exponent M d A j r hd hs, he]
  · rw [ite_eq_right he, ite_eq_right (by intro h; have hs := h0.mp h; omega)]

-- A one-point filterMap of a range is either empty or the indicated singleton.
omit [Field K] in
theorem select_range (n k : Nat) (x : Nat × K) :
    (List.range n).filterMap (fun r => if r=k then some x else none) =
      if k<n then [x] else [] := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.range_succ, List.filterMap_append, ih]
    by_cases h : k<n
    · have hne : n≠k := by omega
      simp [h,hne,show k<n+1 by omega]
    · by_cases hk : n=k
      · simp [hk]
      · have hk' : ¬ k<n+1 := by omega
        simp [h,hk,hk']

omit [Field K] in
theorem filterMap_congr_mem (l : List Nat) (f g : Nat → Option (Nat × K))
    (h : ∀ r ∈ l, f r = g r) : l.filterMap f = l.filterMap g := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    have he := h a (by simp)
    have ht : ∀ r ∈ l, f r = g r := by
      intro r hr
      exact h r (by simp [hr])
    simp only [List.filterMap_cons,he,ih ht]

-- The literal single retained monomial for a fixed j, without division or
-- coefficient invertibility assumptions.
theorem encoder_row (M d A j : Nat) (f h : Nat → K)
    (hd : d<M) (hj : j≤d) :
    (List.range (d+1)).filterMap (fun r => term M d (M*A+1) j r f h) =
      [(M*(A*j+1), f j*h (d-j))] := by
  have hh : ∀ r ∈ List.range (d+1), term M d (M*A+1) j r f h =
        if r=d-j then some (M*(A*j+1),f j*h (d-j)) else none := by
    intro r hr
    exact term_iff M d A j r f h hd hj (by have := List.mem_range.mp hr; omega)
  have he : (List.range (d+1)).filterMap (fun r => term M d (M*A+1) j r f h) =
      (List.range (d+1)).filterMap (fun r => if r=d-j then some (M*(A*j+1),f j*h (d-j)) else none) := by
    apply filterMap_congr_mem
    exact hh
  rw [he,select_range]
  simp [show d-j<d+1 by omega]

-- All retained monomial contributions, before collection of equal powers.
theorem encoder_all (M d A : Nat) (f h : Nat → K) (hd : d<M) :
    (List.range (d+1)).flatMap (fun j =>
      (List.range (d+1)).filterMap (fun r => term M d (M*A+1) j r f h)) =
    (List.range (d+1)).map (fun j => (M*(A*j+1),f j*h (d-j))) := by
  have aux : ∀ l : List Nat, (∀ j ∈ l, j≤d) →
      l.flatMap (fun j => (List.range (d+1)).filterMap (fun r => term M d (M*A+1) j r f h)) =
      l.map (fun j => (M*(A*j+1),f j*h (d-j))) := by
    intro l hl
    induction l with
    | nil => rfl
    | cons j l ih =>
      have hj := hl j (by simp)
      have ht : ∀ k ∈ l, k≤d := by
        intro k hk
        exact hl k (by simp [hk])
      simp only [List.flatMap_cons, List.map_cons, encoder_row M d A j f h hd hj, ih ht, List.singleton_append]
  apply aux
  intro j hj
  have := List.mem_range.mp hj
  omega

-- For A>0 the retained powers are distinct, so there is no unintended
-- merging of different f-coefficients after projection.
theorem encoder_injective (M A j k : Nat) (hM : 0<M) (hA : 0<A)
    (h : M*(A*j+1)=M*(A*k+1)) : j=k := by
  have h0 := Nat.eq_of_mul_eq_mul_left hM h
  have h1 : A*j=A*k := by omega
  exact Nat.eq_of_mul_eq_mul_left hA h1

-- Field identities used to show that Artin-Schreier values form a field
-- once they are closed under products in characteristic two.
def AS (x : K) : K := x*x+x

theorem AS_add (h2 : (1:K)+1=0) (a b : K) : AS (a+b)=AS a+AS b := by
  unfold AS
  grind

theorem AS_inverse_square (s : K) (hs : s≠0) :
    s*s*AS s⁻¹ = 1+s := by
  have hi := Field.mul_inv_cancel hs
  unfold AS
  grind

theorem AS_inverse (s : K) (hs : s≠0) :
    s*AS s⁻¹ = s⁻¹+1 := by
  have hi := Field.mul_inv_cancel hs
  unfold AS
  grind

theorem AS_product (a x : K) :
    AS (a*x) = a*a*AS x+(a-a*a)*x := by
  unfold AS
  grind

def inAS (x : K) : Prop := ∃ y : K, AS y = x

theorem inAS_add (h2 : (1:K)+1=0) (a b : K) (ha : inAS a) (hb : inAS b) : inAS (a+b) := by
  obtain ⟨x,hx⟩ := ha
  obtain ⟨y,hy⟩ := hb
  exact ⟨x+y,by rw [AS_add h2,hx,hy]⟩

theorem inAS_self (x : K) : inAS (AS x) := ⟨x,rfl⟩

theorem inAS_one (h2 : (1:K)+1=0)
    (hm : ∀ a b : K, inAS a → inAS b → inAS (a*b))
    (s : K) (hs : s≠0) (hS : inAS s) : inAS (1:K) := by
  have h0 := hm (s*s) (AS s⁻¹) (hm s s hS hS) (inAS_self s⁻¹)
  rw [AS_inverse_square s hs] at h0
  have h1 := inAS_add h2 (1+s) s h0 hS
  have he : (1:K)+s+s=1 := by grind
  rwa [he] at h1

theorem inAS_inv (h2 : (1:K)+1=0)
    (hm : ∀ a b : K, inAS a → inAS b → inAS (a*b))
    (s : K) (hs : s≠0) (hS : inAS s) : inAS s⁻¹ := by
  have h0 := hm s (AS s⁻¹) hS (inAS_self s⁻¹)
  rw [AS_inverse s hs] at h0
  have h1 := inAS_add h2 (s⁻¹+1) 1 h0 (inAS_one h2 hm s hs hS)
  have he : s⁻¹+(1:K)+1=s⁻¹ := by grind
  rwa [he] at h1

theorem proper_AS_only_prime_field (h2 : (1:K)+1=0)
    (hm : ∀ a b : K, inAS a → inAS b → inAS (a*b))
    (x a : K) (hx : ¬inAS x) (ha : inAS a) : a=0 ∨ a=1 := by
  have h0 := inAS_self (a*x)
  have h1 := hm (a*a) (AS x) (hm a a ha ha) (inAS_self x)
  rw [AS_product] at h0
  have h3 := inAS_add h2 (a*a*AS x+(a-a*a)*x) (a*a*AS x) h0 h1
  have he : a*a*AS x+(a-a*a)*x+a*a*AS x=(a-a*a)*x := by grind
  rw [he] at h3
  by_cases hab : a-a*a=0
  · have hh : a*(1-a)=0 := by grind
    rcases Field.of_mul_eq_zero hh with h | h
    · exact Or.inl h
    · exact Or.inr (by grind)
  · have h4 := inAS_add h2 a (a*a) ha (hm a a ha ha)
    have he2 : a+a*a=a-a*a := by grind
    rw [he2] at h4
    have h5 := hm (a-a*a)⁻¹ ((a-a*a)*x) (inAS_inv h2 hm (a-a*a) hab h4) h3
    have hi := Field.mul_inv_cancel hab
    have he3 : (a-a*a)⁻¹*((a-a*a)*x)=x := by grind
    rw [he3] at h5
    exact False.elim (hx h5)

-- The quadratic witness in odd characteristic: its discriminant as a
-- quadratic in u is 64abc(AB+4abc). This identity is characteristic-free.
theorem witness_discriminant (A B v : K) :
    (2*A*B+16*v)^2-4*(A^2)*(B^2) = 64*v*(A*B+4*v) := by
  grind

#print axioms retained_iff
#print axioms retained_exponent
#print axioms term_iff
#print axioms select_range
#print axioms encoder_row
#print axioms encoder_all
#print axioms encoder_injective
#print axioms AS_add
#print axioms AS_inverse_square
#print axioms AS_inverse
#print axioms AS_product
#print axioms inAS_one
#print axioms inAS_inv
#print axioms proper_AS_only_prime_field
#print axioms witness_discriminant
end ProjectionMultiplier15
