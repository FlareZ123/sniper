import Lean

namespace EqualDisplacementGlobal78

-- The exact integer factorial model; no truncated binomial division.
def fact : Nat → Nat
  | 0 => 1
  | n+1 => fact n * (n+1)

def rising (x : Nat) : Nat → Nat
  | 0 => 1
  | r+1 => rising x r * (x+r+1)

theorem fact_pos (n : Nat) : 0 < fact n := by
  induction n with
  | zero => decide
  | succ n ih => exact Nat.mul_pos ih (by omega)

theorem rising_pos (x r : Nat) : 0 < rising x r := by
  induction r with
  | zero => simp [rising]
  | succ r ih => exact Nat.mul_pos ih (by omega)

theorem fact_add (x r : Nat) : fact (x+r) = fact x * rising x r := by
  induction r with
  | zero => simp [rising]
  | succ r ih => simp only [Nat.add_succ, fact, rising]; grind

theorem rising_add (x r s : Nat) : rising x (r+s) = rising x r * rising (x+r) s := by
  induction s with
  | zero => simp [rising]
  | succ s ih => simp only [Nat.add_succ, rising]; grind

-- n = 2t+k+l; l is exactly n-k-2t. This is the cross-multiplied
-- equality C(n,k)=C(n-t,k+t)=C(n-t,l). All factorials are positive.
def binomialEq (t k l : Nat) : Prop :=
  fact (2*t+k+l) * fact (k+t) * fact l =
  fact (t+k+l) * fact k * fact (2*t+l)

-- Equivalence with the original 2t-product equation, all t,k,l >= 0.
theorem original_canceled (t k l : Nat) : binomialEq t k l ↔
    rising (t+k+l) t * rising k t = rising l (2*t) := by
  unfold binomialEq
  have h1 : fact (2*t+k+l) = fact (t+k+l) * rising (t+k+l) t := by
    have he : 2*t+k+l = (t+k+l)+t := by omega
    rw [he, fact_add]
  have h2 := fact_add k t
  have h3 : fact (2*t+l) = fact l * rising l (2*t) := by
    rw [show 2*t+l=l+2*t by omega, fact_add]
  rw [h1,h2,h3]
  constructor
  · intro h
    have hh : (fact (t+k+l)*fact k*fact l) * (rising (t+k+l) t*rising k t) =
      (fact (t+k+l)*fact k*fact l) * rising l (2*t) := by grind
    exact Nat.mul_left_cancel (Nat.mul_pos (Nat.mul_pos (fact_pos _) (fact_pos _)) (fact_pos _)) hh
  · intro h; grind

-- The reflected gap d=l-k. This is the exact uncancelled numerator
-- product used for the smooth-block obstruction.
theorem edge_canceled (t k d : Nat) : binomialEq t k (k+d) ↔
    rising k d * rising (2*t+k+d) k = rising (t+k) (k+d) := by
  unfold binomialEq
  have h1 : fact (2*t+k+(k+d)) = fact (2*t+k+d)*rising (2*t+k+d) k := by
    rw [show 2*t+k+(k+d)=(2*t+k+d)+k by omega, fact_add]
  have h2 : fact (t+k+(k+d)) = fact (t+k)*rising (t+k) (k+d) := by
    rw [fact_add]
  have h3 : fact (2*t+(k+d))=fact (2*t+k+d) := by congr 1; omega
  have h4 := fact_add k d
  rw [h1,h2,h3,h4,show k+t=t+k by omega]
  constructor
  · intro h
    have hh : (fact (2*t+k+d)*fact (t+k)*fact k) *
        (rising k d*rising (2*t+k+d) k) =
        (fact (2*t+k+d)*fact (t+k)*fact k) * rising (t+k) (k+d) := by grind
    exact Nat.mul_left_cancel (Nat.mul_pos (Nat.mul_pos (fact_pos _) (fact_pos _)) (fact_pos _)) hh
  · intro h; grind

-- Exact membership in a consecutive product.
theorem dvd_rising {p x r j : Nat} (hj : 1 ≤ j) (hjr : j ≤ r)
    (h : p ∣ x+j) : p ∣ rising x r := by
  induction r with
  | zero => omega
  | succ r ih =>
    rw [rising]
    by_cases hje : j=r+1
    · subst j
      exact Nat.dvd_trans h (Nat.dvd_mul_left _ _)
    · exact Nat.dvd_trans (ih (by omega)) (Nat.dvd_mul_right _ _)

-- A prime has Euclid's property; it is stated explicitly since core
-- Lean has no Nat.Prime. The theorem below uses no further prime facts.
theorem prime_dvd_rising {p x r : Nat} (hp : 1 < p)
    (euclid : ∀ a b : Nat, p ∣ a*b → p ∣ a ∨ p ∣ b)
    (h : p ∣ rising x r) : ∃ j : Nat, 1 ≤ j ∧ j ≤ r ∧ p ∣ x+j := by
  induction r with
  | zero =>
    simp [rising, Nat.dvd_one] at h
    omega
  | succ r ih =>
    rw [rising] at h
    rcases euclid _ _ h with h|h
    · obtain ⟨j,hj,hjr,hd⟩ := ih h
      exact ⟨j,hj,by omega,hd⟩
    · exact ⟨r+1,by omega,by omega,by simpa [Nat.add_assoc] using h⟩

-- Every uncancelled factor t+j with 2j>2k+d is (3k+d-1)-smooth.
-- This arithmetic statement is valid even before applying analytic
-- asymptotics. No bounded search or assumed solution of the original.
theorem edge_large_prime_obstruction (k d t j p : Nat)
    (hk : 0<k) (hd : 0<d) (hjlo : 2*k+d<2*j) (hjhi : j≤2*k+d)
    (hp : 3*k+d≤p)
    (euclid : ∀ a b : Nat, p ∣ a*b → p ∣ a ∨ p ∣ b)
    (hprod : rising k d * rising (2*t+k+d) k = rising (t+k) (k+d))
    (hdiv : p ∣ t+j) : False := by
  have hp1 : 1<p := by omega
  have hj : 1≤j-k := by omega
  have hjr : j-k≤k+d := by omega
  have hfactor : p ∣ (t+k)+(j-k) := by
    rw [show t+k+(j-k)=t+j by omega]
    exact hdiv
  have hright := dvd_rising hj hjr hfactor
  rw [← hprod] at hright
  rcases euclid _ _ hright with hconst|hother
  · obtain ⟨i,hi,hir,hpi⟩ := prime_dvd_rising hp1 euclid hconst
    have hle := Nat.le_of_dvd (show 0<k+i by omega) hpi
    omega
  · obtain ⟨i,hi,hir,hpi⟩ := prime_dvd_rising hp1 euclid hother
    have hdouble : p ∣ 2*(t+j) := Nat.dvd_trans hdiv (Nat.dvd_mul_left _ _)
    have hdiff := Nat.dvd_sub hdouble hpi
    have he : 2*(t+j)-(2*t+k+d+i)=2*j-(k+d+i) := by omega
    rw [he] at hdiff
    have hpos : 0<2*j-(k+d+i) := by omega
    have hle := Nat.le_of_dvd hpos hdiff
    omega

-- Monotonicity of positive consecutive products, including strictness
-- when the length is nonzero.
theorem rising_mono {x y : Nat} (h : x≤y) (r : Nat) : rising x r≤rising y r := by
  induction r with
  | zero => simp [rising]
  | succ r ih =>
    rw [rising,rising]
    exact Nat.le_trans (Nat.mul_le_mul_right _ ih) (Nat.mul_le_mul_left _ (by omega))

theorem rising_strict {x y r : Nat} (h : x<y) (hr : 0<r) : rising x r<rising y r := by
  obtain ⟨s, rfl⟩ : ∃ s, r=s+1 := ⟨r-1, by omega⟩
  rw [rising,rising]
  exact Nat.lt_of_le_of_lt (Nat.mul_le_mul_right _ (rising_mono (by omega : x≤y) s))
    (Nat.mul_lt_mul_of_pos_left (by omega) (rising_pos y s))

-- All positive-binomial solutions have l>k, hence the left lower
-- index k lies strictly to the left of the middle of row n.
theorem reflected_gap_pos (t k l : Nat) (ht : 0<t) (hk : 0<k)
    (h : binomialEq t k l) : k<l := by
  have he := (original_canceled t k l).mp h
  rw [show 2*t=t+t by omega, rising_add] at he
  apply Classical.byContradiction
  intro hn
  have hkl : l≤k := by omega
  have hl := rising_mono hkl t
  have hs : rising (l+t) t < rising (t+k+l) t := rising_strict (by omega) ht
  have hh : rising l t * rising (l+t) t < rising k t * rising (t+k+l) t :=
    Nat.lt_of_le_of_lt (Nat.mul_le_mul_right _ hl)
      (Nat.mul_lt_mul_of_pos_left hs (rising_pos k t))
  grind

theorem boundary_zero (t l : Nat) (ht : 0<t) : binomialEq t 0 l ↔ l=0 := by
  rw [original_canceled, show 2*t=t+t by omega, rising_add]
  simp only [Nat.add_zero]
  constructor
  · intro h
    have he : rising (l+t) t * rising 0 t = rising (l+t) t * rising l t := by grind
    have hcancel := Nat.mul_left_cancel (rising_pos (l+t) t) he
    apply Classical.byContradiction
    intro hn
    have hs : rising 0 t<rising l t := rising_strict (by omega) ht
    omega
  · intro h
    subst l
    simp
    grind

-- Compare each factor of the d-side ratio to a factor of the k-side
-- ratio. The cross difference is exactly t*(t+d)>0.
theorem ratio_product_le (k d t r : Nat) :
    rising k r * rising (2*t+k+d) r ≤ rising (t+k) r * rising (t+k+d) r := by
  induction r with
  | zero => simp [rising]
  | succ r ih =>
    rw [rising,rising,rising,rising]
    have hp : (k+r+1)*(2*t+k+d+r+1) ≤ (t+k+r+1)*(t+k+d+r+1) := by
      have he : (t+k+r+1)*(t+k+d+r+1) = (k+r+1)*(2*t+k+d+r+1)+t*(t+d) := by grind
      omega
    calc
      _ = (rising k r*rising (2*t+k+d) r)*((k+r+1)*(2*t+k+d+r+1)) := by grind
      _ ≤ (rising (t+k) r*rising (t+k+d) r)*((k+r+1)*(2*t+k+d+r+1)) := Nat.mul_le_mul_right _ ih
      _ ≤ (rising (t+k) r*rising (t+k+d) r)*((t+k+r+1)*(t+k+d+r+1)) := Nat.mul_le_mul_left _ hp
      _ = _ := by grind

theorem ratio_product_lt (k d t r : Nat) (ht : 0<t) (hr : 0<r) :
    rising k r * rising (2*t+k+d) r < rising (t+k) r * rising (t+k+d) r := by
  obtain ⟨s, rfl⟩ : ∃ s, r=s+1 := ⟨r-1, by omega⟩
  rw [rising,rising,rising,rising]
  have hp : (k+s+1)*(2*t+k+d+s+1) < (t+k+s+1)*(t+k+d+s+1) := by
    have he : (t+k+s+1)*(t+k+d+s+1) = (k+s+1)*(2*t+k+d+s+1)+t*(t+d) := by grind
    have hh := Nat.mul_pos ht (show 0<t+d by omega)
    omega
  calc
    _ = (rising k s*rising (2*t+k+d) s)*((k+s+1)*(2*t+k+d+s+1)) := by grind
    _ ≤ (rising (t+k) s*rising (t+k+d) s)*((k+s+1)*(2*t+k+d+s+1)) := Nat.mul_le_mul_right _ (ratio_product_le k d t s)
    _ < (rising (t+k) s*rising (t+k+d) s)*((t+k+s+1)*(t+k+d+s+1)) := Nat.mul_lt_mul_of_pos_left hp (Nat.mul_pos (rising_pos _ _) (rising_pos _ _))
    _ = _ := by grind

-- The exact equality forces 1<=d<k in the reflected model.
theorem reflected_gap_lt_k (t k d : Nat) (ht : 0<t) (hk : 0<k)
    (hprod : rising k d * rising (2*t+k+d) k = rising (t+k) (k+d)) : d<k := by
  apply Classical.byContradiction
  intro hn
  have hkd : k≤d := by omega
  have hsplit : d=k+(d-k) := by omega
  have hl : rising k d = rising k k*rising (k+k) (d-k) := by
    conv => lhs; rw [hsplit]
    rw [rising_add]
  have hr : rising (t+k) d = rising (t+k) k*rising (t+k+k) (d-k) := by
    conv => lhs; rw [hsplit]
    rw [rising_add]
  have he : rising (t+k) (k+d)=rising (t+k) d*rising (t+k+d) k := by
    rw [show k+d=d+k by omega,rising_add]
  have hcmp := ratio_product_lt k d t k ht hk
  have hmono : rising (k+k) (d-k) ≤ rising (t+k+k) (d-k) := rising_mono (by omega) _
  have hlt : (rising k k*rising (2*t+k+d) k)*rising (k+k) (d-k) <
      (rising (t+k) k*rising (t+k+d) k)*rising (t+k+k) (d-k) :=
    Nat.lt_of_lt_of_le (Nat.mul_lt_mul_of_pos_right hcmp (rising_pos _ _))
      (Nat.mul_le_mul_left _ hmono)
  have heq : (rising k k*rising (2*t+k+d) k)*rising (k+k) (d-k) =
      (rising (t+k) k*rising (t+k+d) k)*rising (t+k+k) (d-k) := by
    calc
      _ = rising k d * rising (2*t+k+d) k := by rw [hl]; ac_rfl
      _ = rising (t+k) (k+d) := hprod
      _ = _ := by rw [he,hr]; ac_rfl
  exact (Nat.ne_of_lt hlt) heq

-- A factorwise doubling bound yields an explicit t cap when k,d are
-- fixed. This is used to rule out bounded k along an infinite sequence.
theorem rising_double (k d t r : Nat) :
    rising (2*t+k+d) r ≤ 2^r * rising (t+k+d) r := by
  induction r with
  | zero => simp [rising]
  | succ r ih =>
    rw [rising,rising,Nat.pow_succ]
    have hf : 2*t+k+d+r+1 ≤ 2*(t+k+d+r+1) := by omega
    calc
      _ ≤ (2^r*rising (t+k+d) r)*(2*t+k+d+r+1) := Nat.mul_le_mul_right _ ih
      _ ≤ (2^r*rising (t+k+d) r)*(2*(t+k+d+r+1)) := Nat.mul_le_mul_left _ hf
      _ = _ := by grind

theorem reflected_t_bound (t k d : Nat) (hd : 0<d)
    (hprod : rising k d * rising (2*t+k+d) k = rising (t+k) (k+d)) :
    t+k+d ≤ 2^k*(k+d) := by
  have he : rising (t+k) (k+d)=rising (t+k) d*rising (t+k+d) k := by
    rw [show k+d=d+k by omega,rising_add]
  have h1 := Nat.mul_le_mul_left (rising k d) (rising_double k d t k)
  have h2 : rising (t+k) d*rising (t+k+d) k ≤
      (2^k*rising k d)*rising (t+k+d) k := by grind
  have h3 := Nat.le_of_mul_le_mul_right h2 (rising_pos _ _)
  obtain ⟨s, rfl⟩ : ∃ s, d=s+1 := ⟨d-1, by omega⟩
  rw [rising,rising] at h3
  have hmono : rising k s≤rising (t+k) s := rising_mono (by omega) s
  have h4 : rising k s*(t+k+s+1) ≤ 2^k*(rising k s*(k+s+1)) :=
    Nat.le_trans (Nat.mul_le_mul_right _ hmono) h3
  have h5 : rising k s*(t+k+s+1) ≤ rising k s*(2^k*(k+s+1)) := by grind
  have h6 := Nat.le_of_mul_le_mul_left h5 (rising_pos k s)
  omega

#print axioms fact_pos
#print axioms rising_pos
#print axioms fact_add
#print axioms rising_add
#print axioms original_canceled
#print axioms edge_canceled
#print axioms dvd_rising
#print axioms prime_dvd_rising
#print axioms edge_large_prime_obstruction
#print axioms rising_mono
#print axioms rising_strict
#print axioms reflected_gap_pos
#print axioms boundary_zero
#print axioms ratio_product_le
#print axioms ratio_product_lt
#print axioms reflected_gap_lt_k
#print axioms rising_double
#print axioms reflected_t_bound

end EqualDisplacementGlobal78
