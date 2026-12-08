import Std

/-! Elementary arithmetic bridges for the cyclotomic-ring proof.
The determinant/index, finite-field factorization, induced module and
finite-group homomorphism-count bridges are proved in the manuscript.
The principal-unit lifting below is universal in the base and degree,
not a finite test. -/
namespace WangCyclotomic23

def geom : Nat → Int → Int
  | 0, _ => 1
  | n+1, x => 1 + x * geom n x

@[simp] theorem geom_zero (n : Nat) : geom n 0 = 1 := by
  cases n <;> simp [geom]

theorem geom_cong (n : Nat) (m x y : Int) (h : m ∣ x-y) :
    m ∣ geom n x - geom n y := by
  induction n with
  | zero => simp [geom]
  | succ n ih =>
    obtain ⟨a, ha⟩ := h
    obtain ⟨b, hb⟩ := ih
    refine ⟨a * geom n x + y*b, ?_⟩
    simp only [geom]
    grind

theorem geom_one_mod (n : Nat) (p x : Int) (h : p ∣ x) :
    p ∣ geom n x - 1 := by
  cases n with
  | zero => simp [geom]
  | succ n =>
    obtain ⟨a, ha⟩ := h
    refine ⟨a * geom n x, ?_⟩
    simp only [geom]
    grind

theorem base_dvd_pow_succ (p : Int) (j : Nat) : p ∣ p^(j+1) := by
  exact ⟨p^j, by rw [Int.pow_succ, Int.mul_comm]⟩

theorem geom_delta (n j : Nat) (p x y : Int)
    (hx : p ∣ x) (hy : p^(j+1) ∣ y) :
    p^(j+2) ∣ geom (n+1) (x+y) - geom (n+1) x - y := by
  have hy' : p ∣ y := Int.dvd_trans (base_dvd_pow_succ p j) hy
  have hxy : p ∣ x+y := Int.dvd_add hx hy'
  have hd : p^(j+1) ∣ geom n (x+y) - geom n x :=
    geom_cong n _ _ _ (by
      have heq : x+y-x = y := by omega
      rw [heq]
      exact hy)
  have he : p ∣ geom n (x+y)-1 := geom_one_mod n p (x+y) hxy
  obtain ⟨a, ha⟩ := hx
  obtain ⟨b, hb⟩ := hy
  obtain ⟨c, hc⟩ := hd
  obtain ⟨d, hd⟩ := he
  refine ⟨a*c+b*d, ?_⟩
  simp only [geom, show j+2 = (j+1)+1 by omega, Int.pow_succ]
  grind

-- Norm(1-x*zeta_q)=geom (q-1) x. On x divisible by p,
-- this polynomial surjects onto 1+pZ modulo every p-power.
-- No primality or finite-field inverse is needed in this principal-unit step.
theorem principal_norm_surj (n : Nat) (p u : Int) (hu : p ∣ u-1) (k : Nat) :
    ∃ x : Int, p ∣ x ∧ p^(k+1) ∣ geom (n+1) x-u := by
  induction k with
  | zero =>
    refine ⟨0, by simp, ?_⟩
    simp only [geom_zero, Nat.zero_add, Int.pow_one]
    obtain ⟨a, ha⟩ := hu
    exact ⟨-a, by grind⟩
  | succ k ih =>
    obtain ⟨x, hx, hr⟩ := ih
    let y := u - geom (n+1) x
    have hy : p^(k+1) ∣ y := by
      obtain ⟨a, ha⟩ := hr
      exact ⟨-a, by dsimp [y]; grind⟩
    have hy' : p ∣ y := Int.dvd_trans (base_dvd_pow_succ p k) hy
    refine ⟨x+y, Int.dvd_add hx hy', ?_⟩
    have hd := geom_delta n k p x y hx hy
    have eq : geom (n+1) (x+y) - geom (n+1) x-y =
        geom (n+1) (x+y)-u := by dsimp [y]; omega
    rw [eq] at hd
    exact hd

-- Recombine a norm representative N0 modulo p with principal-unit lifting.
-- An explicit modular inverse is a witness; its existence follows from gcd=1.
theorem norm_lift_from_inverse (n k : Nat) (p u N0 inv : Int)
    (hi : p^(k+1) ∣ N0*inv-1) (hu : p ∣ inv*u-1) :
    ∃ x : Int, p ∣ x ∧ p^(k+1) ∣ N0*geom (n+1) x-u := by
  obtain ⟨x,hx,hg⟩ := principal_norm_surj n p (inv*u) hu k
  obtain ⟨a,ha⟩ := hg
  obtain ⟨b,hb⟩ := hi
  refine ⟨x,hx,⟨N0*a+u*b,?_⟩⟩
  grind

-- Congruence on input ring cardinalities transfers to any finite sum of
-- products of powers, including the complete homomorphism-count polynomial.
theorem mul_cong (m a b c d : Int) (h1 : m ∣ a-b) (h2 : m ∣ c-d) :
    m ∣ a*c-b*d := by
  obtain ⟨x,hx⟩ := h1
  obtain ⟨y,hy⟩ := h2
  exact ⟨x*c+b*y, by grind⟩

theorem pow_cong (m a b : Int) (k : Nat) (h : m ∣ a-b) :
    m ∣ a^k-b^k := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Int.pow_succ, Int.pow_succ]
    exact mul_cong _ _ _ _ _ ih h

def monomial (xs : List (Int × Nat)) : Int :=
    (xs.map (fun x => x.1^x.2)).prod

inductive Matched (m : Int) : List (Int × Nat) → List (Int × Nat) → Prop where
  | nil : Matched m [] []
  | cons {x y xs ys} : x.2=y.2 → m ∣ x.1-y.1 → Matched m xs ys →
      Matched m (x::xs) (y::ys)

theorem monomial_cong (m : Int) (xs ys : List (Int × Nat))
    (h : Matched m xs ys) :
    m ∣ monomial xs-monomial ys := by
  induction h with
  | nil => simp [monomial]
  | cons heq hd ht ih =>
    simp only [monomial, List.map_cons, List.prod_cons]
    rw [heq]
    exact mul_cong _ _ _ _ _ (pow_cong _ _ _ _ hd) ih

-- Weighted coefficients in the hom-count polynomial: the deviation
-- from 1 is divisible by the common epimorphism-count divisor.
theorem epi_divisibility (m : Int) (ts : List (Int × Int))
    (h : ∀ t ∈ ts, m ∣ t.1) :
    m ∣ (1+(ts.map (fun t => t.1*t.2)).sum)-1 := by
  induction ts with
  | nil => simp
  | cons t ts ih =>
    have ht := h t (by simp)
    have hh : ∀ u ∈ ts, m ∣ u.1 := fun u hu => h u (by simp [hu])
    have htail := ih hh
    simp only [List.map_cons, List.sum_cons]
    have eq : 1+(t.1*t.2+(ts.map (fun t => t.1*t.2)).sum)-1 =
        t.1*t.2+(1+(ts.map (fun t => t.1*t.2)).sum-1) := by omega
    rw [eq]
    exact Int.dvd_add (Int.dvd_mul_of_dvd_left ht) htail

-- Direct-product device for filling the higher principal congruence
-- class: if p^t divides b-1 one level deeper and a has exact deviation
-- t, then b*a^{-1} also has exact deviation t. The inverse hypothesis
-- is stated modulo p^(t+1); all divisibility is integer arithmetic.
theorem inverse_factor_exact (p a b c : Int) (t : Nat)
    (ha : p^t ∣ a-1) (ha' : ¬ p^(t+1) ∣ a-1)
    (hb : p^(t+1) ∣ b-1) (hac : p^(t+1) ∣ a*c-b) :
    p^t ∣ c-1 ∧ ¬ p^(t+1) ∣ c-1 := by
  have hd : p^t ∣ p^(t+1) := ⟨p, by rw [Int.pow_succ]⟩
  have h1 : p^t ∣ a*c-b := Int.dvd_trans hd hac
  have h2 : p^t ∣ b-1 := Int.dvd_trans hd hb
  have h3 : p^t ∣ (a-1)*c := Int.dvd_mul_of_dvd_left ha
  have hh : p^t ∣ c-1 := by
    have he : c-1 = (a*c-b)+(b-1)-(a-1)*c := by grind
    rw [he]
    exact Int.dvd_sub (Int.dvd_add h1 h2) h3
  refine ⟨hh,?_⟩
  intro hbad
  have h4 : p^(t+1) ∣ a*(c-1) := Int.dvd_mul_of_dvd_right hbad
  apply ha'
  have he : a-1 = (a*c-b)+(b-1)-a*(c-1) := by grind
  rw [he]
  exact Int.dvd_sub (Int.dvd_add hac hb) h4

-- A literal degree-two cyclotomic norm (zeta_3) and independently
-- chosen examples covering the nonsquare mod-5 obstruction to using
-- the rational degree-two augmentation module alone.
def norm3 (a b : Int) : Int := a*a-a*b+b*b

theorem norm3_mult (a b c d : Int) :
    norm3 (a*c-b*d) (a*d+b*c-b*d) = norm3 a b * norm3 c d := by
  simp [norm3]
  grind

theorem norm3_geometric (x : Int) : norm3 1 (-x) = geom 2 x := by
  simp [norm3, geom]
  grind

#print axioms geom_zero
#print axioms geom_cong
#print axioms geom_one_mod
#print axioms base_dvd_pow_succ
#print axioms geom_delta
#print axioms principal_norm_surj
#print axioms norm_lift_from_inverse
#print axioms mul_cong
#print axioms pow_cong
#print axioms monomial_cong
#print axioms epi_divisibility
#print axioms inverse_factor_exact
#print axioms norm3_mult
#print axioms norm3_geometric
end WangCyclotomic23
