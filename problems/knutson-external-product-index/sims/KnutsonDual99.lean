import Std

/-! Independent Duro Q2.10 proof core: an integral dual certificate for the
first image lattice contracts the actual Kronecker system, with arbitrary
rectangular matrices (no full-rank or injectivity assumption). Smith normal
form over Z, or extension of a primitive-image functional over Q, supplies
the certificate in the handwritten proof. -/
set_option linter.unusedSimpArgs false
namespace KnutsonDual99

def sum {I : Type} (xs : List I) (f : I → Int) : Int := (xs.map f).sum

theorem sum_congr {I : Type} (xs : List I) {f g : I → Int}
    (h : ∀ i, f i = g i) : sum xs f = sum xs g := by
  induction xs with
  | nil => rfl
  | cons i xs ih =>
    change f i + sum xs f = g i + sum xs g
    rw [h i, ih]

theorem sum_add {I : Type} (xs : List I) (f g : I → Int) :
    sum xs (fun i => f i+g i)=sum xs f+sum xs g := by
  induction xs with
  | nil => simp [sum]
  | cons i xs ih =>
    change f i+g i+sum xs (fun i => f i+g i)=(f i+sum xs f)+(g i+sum xs g)
    rw [ih]
    omega

theorem sum_sub {I : Type} (xs : List I) (f g : I → Int) :
    sum xs (fun i => f i-g i)=sum xs f-sum xs g := by
  induction xs with
  | nil => simp [sum]
  | cons i xs ih =>
    change f i-g i+sum xs (fun i => f i-g i)=(f i+sum xs f)-(g i+sum xs g)
    rw [ih]
    omega

theorem sum_scale {I : Type} (xs : List I) (a : Int) (f : I → Int) :
    sum xs (fun i => a*f i)=a*sum xs f := by
  induction xs with
  | nil => simp [sum]
  | cons i xs ih =>
    change a*f i+sum xs (fun i => a*f i)=a*(f i+sum xs f)
    rw [ih, Int.mul_add]

theorem sum_swap {I J : Type} (xs : List I) (ys : List J) (f : I → J → Int) :
    sum xs (fun i => sum ys (fun j => f i j))=sum ys (fun j => sum xs (fun i => f i j)) := by
  induction xs with
  | nil =>
    change 0=sum ys (fun _ => 0)
    have h := sum_scale ys 0 (fun _ => (0:Int))
    simpa using h.symm
  | cons i xs ih =>
    change sum ys (fun j => f i j)+sum xs (fun i => sum ys (fun j => f i j)) =
      sum ys (fun j => f i j+sum xs (fun i => f i j))
    rw [ih, sum_add]

def applyMat {I J : Type} (js : List J) (A : I → J → Int) (u : J → Int) : I → Int :=
  fun i => sum js (fun j => A i j*u j)

def scale {I : Type} (n : Int) (r : I → Int) : I → Int := fun i => n*r i

def pure {I J : Type} (r : I → Int) (s : J → Int) : I → J → Int := fun i j => r i*s j

def applyTensor {I J P Q : Type} (ps : List P) (qs : List Q)
    (A : I → P → Int) (B : J → Q → Int) (z : P → Q → Int) : I → J → Int :=
  fun i j => sum ps (fun p => sum qs (fun q => A i p*B j q*z p q))

theorem apply_scale {I J : Type} (js : List J) (A : I → J → Int) (u : J → Int) (n : Int) :
    applyMat js A (scale n u) = scale n (applyMat js A u) := by
  funext i
  unfold applyMat scale
  rw [← sum_scale]
  apply sum_congr
  intro j
  simp [Int.mul_comm,Int.mul_assoc,Int.mul_left_comm]

theorem apply_sub {I J : Type} (js : List J) (A : I → J → Int) (u v : J → Int) :
    applyMat js A (fun j => u j-v j) = fun i => applyMat js A u i-applyMat js A v i := by
  funext i
  unfold applyMat
  rw [← sum_sub]
  apply sum_congr
  intro j
  exact Int.mul_sub _ _ _

-- Least positive feasible coefficient generates all the feasible coefficients.
theorem minimum_divides {I J : Type} (js : List J) (A : I → J → Int) (r : I → Int)
    (k : Int) (hk : 0<k) (u : J → Int) (hu : applyMat js A u=scale k r)
    (hmin : ∀ n : Int, 0<n → (∃ v, applyMat js A v=scale n r) → k≤n)
    (n : Int) (v : J → Int) (hv : applyMat js A v=scale n r) : k ∣ n := by
  let w : J → Int := fun j => v j-(n/k)*u j
  have hw : applyMat js A w=scale (n%k) r := by
    change applyMat js A (fun j => v j-scale (n/k) u j)=scale (n%k) r
    rw [apply_sub,apply_scale,hu,hv]
    funext i
    unfold scale
    rw [← Int.mul_assoc, ← Int.sub_mul]
    have he := Int.emod_add_ediv_mul n k
    congr 1
    omega
  have hnon := Int.emod_nonneg n (by omega : k≠0)
  have hlt := Int.emod_lt_of_pos n hk
  have hz : n%k=0 := by
    by_cases h : n%k=0
    · exact h
    · have hp : 0<n%k := by omega
      have hh := hmin (n%k) hp ⟨w,hw⟩
      omega
  exact Int.dvd_iff_emod_eq_zero.mpr hz

-- A genuine integer tensor solution, contracted against a scaled rational
-- functional on the first ambient lattice. The certificate is pA=d*k*a,
-- pr=d, with d nonzero. No restriction on the tensor preimage z.
theorem contract {I J P Q : Type} (is : List I) (ps : List P) (qs : List Q)
    (A : I → P → Int) (B : J → Q → Int) (r : I → Int) (s : J → Int)
    (p : I → Int) (a : P → Int) (d k n : Int) (hd : d≠0)
    (hA : ∀ j, sum is (fun i => p i*A i j)=d*k*a j)
    (hr : sum is (fun i => p i*r i)=d)
    (z : P → Q → Int) (hz : ∀ i j, applyTensor ps qs A B z i j=n*(r i*s j)) :
    ∃ w : Q → Int, ∀ j, k*applyMat qs B w j=n*s j := by
  let w : Q → Int := fun q => sum ps (fun j => a j*z j q)
  refine ⟨w,?_⟩
  intro j
  have hleft : sum is (fun i => p i*applyTensor ps qs A B z i j)=d*(k*applyMat qs B w j) := by
    unfold applyTensor applyMat
    have h1 : sum is (fun i => p i*sum ps (fun t => sum qs (fun q => A i t*B j q*z t q))) =
        sum is (fun i => sum ps (fun t => sum qs (fun q => (p i*A i t)*(B j q*z t q)))) := by
      apply sum_congr
      intro i
      rw [← sum_scale]
      apply sum_congr
      intro t
      rw [← sum_scale]
      apply sum_congr
      intro q
      simp [Int.mul_assoc]
    rw [h1,sum_swap is ps]
    have h2 : sum ps (fun t => sum is (fun i => sum qs (fun q => p i*A i t*(B j q*z t q)))) =
        sum ps (fun t => sum qs (fun q => (B j q*z t q)*sum is (fun i => p i*A i t))) := by
      apply sum_congr
      intro t
      rw [sum_swap is qs]
      apply sum_congr
      intro q
      rw [← sum_scale]
      apply sum_congr
      intro i
      simp [Int.mul_comm,Int.mul_assoc,Int.mul_left_comm]
    rw [h2]
    have h3 : sum ps (fun t => sum qs (fun q => B j q*z t q*sum is (fun i => p i*A i t))) =
        sum ps (fun t => sum qs (fun q => d*k*(B j q*(a t*z t q)))) := by
      apply sum_congr
      intro t
      apply sum_congr
      intro q
      rw [hA t]
      simp [Int.mul_comm,Int.mul_assoc,Int.mul_left_comm]
    rw [h3,sum_swap ps qs]
    rw [← Int.mul_assoc,← sum_scale]
    apply sum_congr
    intro q
    rw [← sum_scale]
    exact sum_scale ps (d*k) (fun t => B j q*(a t*z t q))
  have hright : sum is (fun i => p i*applyTensor ps qs A B z i j)=d*(n*s j) := by
    have h1 : sum is (fun i => p i*applyTensor ps qs A B z i j)=sum is (fun i => (n*s j)*(p i*r i)) := by
      apply sum_congr
      intro i
      rw [hz i j]
      simp [Int.mul_comm,Int.mul_assoc,Int.mul_left_comm]
    rw [h1,sum_scale,hr,Int.mul_comm]
  exact Int.eq_of_mul_eq_mul_left hd (hleft.symm.trans hright)

theorem pure_solution {I J P Q : Type} (ps : List P) (qs : List Q)
    (A : I → P → Int) (B : J → Q → Int) (u : P → Int) (v : Q → Int) (i : I) (j : J) :
    applyTensor ps qs A B (pure u v) i j=applyMat ps A u i*applyMat qs B v j := by
  unfold applyTensor applyMat pure
  have h : sum ps (fun p => sum qs (fun q => A i p*B j q*(u p*v q))) =
      sum ps (fun p => (A i p*u p)*sum qs (fun q => B j q*v q)) := by
    apply sum_congr
    intro p
    rw [← sum_scale]
    apply sum_congr
    intro q
    simp [Int.mul_comm,Int.mul_assoc,Int.mul_left_comm]
  rw [h,Int.mul_comm (sum ps _),← sum_scale]
  apply sum_congr
  intro p
  exact Int.mul_comm _ _

-- The literal matrix problem: every positive feasible coefficient for the
-- product is a multiple of k*l, and k*l is attained. Only the first factor
-- needs a dual certificate; the second needs its ordinary minimum and a
-- coordinate 1 (the trivial-character coordinate before any basis change).
theorem exact_product {I J P Q : Type} (is : List I) (ps : List P) (qs : List Q)
    (A : I → P → Int) (B : J → Q → Int) (r : I → Int) (s : J → Int)
    (p : I → Int) (a : P → Int) (d k l : Int) (hd : d≠0) (hk : 0<k) (hl : 0<l)
    (hA : ∀ j, sum is (fun i => p i*A i j)=d*k*a j)
    (hr : sum is (fun i => p i*r i)=d)
    (j0 : J) (hs : s j0=1)
    (u : P → Int) (v : Q → Int) (hu : applyMat ps A u=scale k r) (hv : applyMat qs B v=scale l s)
    (hmin : ∀ n : Int, 0<n → (∃ w, applyMat qs B w=scale n s) → l≤n) :
    (∃ z : P → Q → Int, ∀ i j, applyTensor ps qs A B z i j=(k*l)*(r i*s j)) ∧
    (∀ n : Int, (∃ z : P → Q → Int, ∀ i j, applyTensor ps qs A B z i j=n*(r i*s j)) → k*l ∣ n) := by
  constructor
  · refine ⟨pure u v,?_⟩
    intro i j
    rw [pure_solution,hu,hv]
    simp [scale,Int.mul_comm,Int.mul_assoc,Int.mul_left_comm]
  · intro n ⟨z,hz⟩
    obtain ⟨w,hw⟩ := contract is ps qs A B r s p a d k n hd hA hr z hz
    let c := applyMat qs B w j0
    have hc : k*c=n := by
      have hh := hw j0
      rw [hs,Int.mul_one] at hh
      exact hh
    have hws : applyMat qs B w=scale c s := by
      funext j
      unfold scale
      apply Int.eq_of_mul_eq_mul_left (a:=k) (by omega)
      rw [← Int.mul_assoc,hc]
      exact hw j
    obtain ⟨b,hb⟩ := minimum_divides qs B s l hl v hv hmin c w hws
    exact ⟨b,by rw [← hc,hb,Int.mul_assoc]⟩

#print axioms sum_swap
#print axioms minimum_divides
#print axioms contract
#print axioms pure_solution
#print axioms exact_product
end KnutsonDual99
