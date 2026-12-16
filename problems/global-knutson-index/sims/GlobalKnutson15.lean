import Std

/-! Core of the global/Burnside Knutson index comparison. All coordinate
ranks and multiplier integers are arbitrary. B is the integer coordinate
lattice of the Burnside ring; C is the global ring. The mark value type A
can be complex, and smul is integer scaling in A. The analytic manuscript
justifies every hypothesis via equivariant bundles and fixed-point marks. -/
namespace GlobalKnutson15

def scale {J : Type} (n : Int) (r : J → Int) : J → Int := fun j => n * r j

theorem lower_factor {J C : Type} (r : J → Int) (j0 : J) (hr : r j0 = 1)
    (d n : Int) (hd : 0 < d) (D : C → J → Int)
    (Bmul : (J → Int) → J → Int) (Gmul : C → C) (rG : Int → C)
    (hD : ∀ y, D (Gmul y) = scale d (Bmul (D y)))
    (hR : ∀ q, D (rG q) = scale q r)
    (y : C) (hy : Gmul y = rG n) :
    ∃ q : Int, n = d*q ∧ Bmul (D y) = scale q r := by
  have he : scale d (Bmul (D y)) = scale n r := by
    rw [← hD, hy, hR]
  have h0 := congrFun he j0
  change d * Bmul (D y) j0 = n * r j0 at h0
  rw [hr, Int.mul_one] at h0
  refine ⟨Bmul (D y) j0, h0.symm, ?_⟩
  funext j
  have hj := congrFun he j
  change d * Bmul (D y) j = n * r j at hj
  change Bmul (D y) j = Bmul (D y) j0 * r j
  apply Int.eq_of_mul_eq_mul_left (a := d) (by omega)
  rw [hj, ← Int.mul_assoc, h0]

-- Fixed-point character marks imply the converse by lifting a virtual
-- Burnside set with trivial fibers. The mark type need not be integral.
theorem upper_lift {I T J C A : Type} [DecidableEq I]
    (i0 : I) (sub : T → I) (zero : A) (emb : Int → A)
    (smul : Int → A → A)
    (hzero : ∀ a, smul 0 a = zero)
    (hsmzero : ∀ n, smul n zero = zero)
    (hsmemb : ∀ m n, smul m (emb n) = emb (m*n))
    (N d q : Int) (r : J → Int) (Bmul : (J → Int) → J → Int)
    (Gmul : C → C) (rG : Int → C) (lift : (J → Int) → C)
    (Bm : (J → Int) → I → Int) (Gm : C → T → A)
    (inj : Function.Injective Gm) (xb : I → Int) (xg : T → A)
    (hBmul : ∀ b i, Bm (Bmul b) i = xb i * Bm b i)
    (hGmul : ∀ b t, Gm (Gmul (lift b)) t = smul (Bm b (sub t)) (xg t))
    (hBR : ∀ n i, Bm (scale n r) i = if i = i0 then n*N else 0)
    (hGR : ∀ n t, Gm (rG n) t = if sub t = i0 then emb (n*N) else zero)
    (hsupport : ∀ t, xb (sub t) = 0 → xg t = zero)
    (hidentity : ∀ t, sub t = i0 → xg t = emb (d*xb i0))
    (b : J → Int) (hb : Bmul b = scale q r) :
    Gmul (lift b) = rG (d*q) := by
  apply inj
  funext t
  rw [hGmul, hGR]
  have he := hBmul b (sub t)
  rw [hb, hBR] at he
  by_cases ht : sub t = i0
  · simp only [ht, ite_eq_left] at he
    rw [ite_eq_left ht, hidentity t ht, hsmemb, ht]
    have he' : Bm b i0 * (d*xb i0) = d*(q*N) := by
      calc
        Bm b i0 * (d*xb i0) = d*(xb i0 * Bm b i0) := by
          simp [Int.mul_comm, Int.mul_left_comm]
        _ = d*(q*N) := by rw [he]
    rw [he', Int.mul_assoc]
  · rw [ite_eq_right ht] at he ⊢
    rcases Int.mul_eq_zero.mp he.symm with hz | hz
    · rw [hsupport t hz, hsmzero]
    · rw [hz, hzero]

-- Exact feasible multiplier comparison. The hypotheses here are the
-- consequences of the forgetful map and the trivial-fiber lift respectively.
theorem exact_multiplier {J C : Type} (r : J → Int) (j0 : J) (hr : r j0 = 1)
    (d k n : Int) (hd : 0 < d) (D : C → J → Int)
    (Bmul : (J → Int) → J → Int) (Gmul : C → C) (rG : Int → C)
    (hD : ∀ y, D (Gmul y) = scale d (Bmul (D y)))
    (hR : ∀ q, D (rG q) = scale q r)
    (hB : ∀ q, (∃ b, Bmul b = scale q r) ↔ k ∣ q)
    (lift : (J → Int) → C)
    (hLift : ∀ q b, Bmul b = scale q r → Gmul (lift b) = rG (d*q)) :
    (∃ y, Gmul y = rG n) ↔ d*k ∣ n := by
  constructor
  · rintro ⟨y,hy⟩
    obtain ⟨q,hq,hb⟩ := lower_factor r j0 hr d n hd D Bmul Gmul rG hD hR y hy
    obtain ⟨a,ha⟩ := (hB q).mp ⟨D y,hb⟩
    exact ⟨a, by rw [hq,ha,Int.mul_assoc]⟩
  · rintro ⟨a,ha⟩
    obtain ⟨b,hb⟩ := (hB (k*a)).mpr ⟨a,rfl⟩
    exact ⟨lift b, by rw [hLift (k*a) b hb,ha,Int.mul_assoc]⟩

-- Universal arithmetic obstruction for all virtual sets: the free-orbit
-- coefficient of each basis product is divisible by p.
theorem sum_dvd (p : Int) (xs : List Int) (h : ∀ x, x ∈ xs → p ∣ x) :
    p ∣ xs.sum := by
  induction xs with
  | nil => exact Int.dvd_zero p
  | cons x xs ih =>
    rw [List.sum_cons]
    exact Int.dvd_add (h x (by simp)) (ih (fun t ht => h t (by simp [ht])))

theorem free_coefficient_obstruction (p : Int) {I : Type} (is : List I)
    (a c : I → Int) (h : ∀ i, i ∈ is → p ∣ c i) :
    p ∣ (is.map fun i => a i * c i).sum := by
  apply sum_dvd
  intro v hv
  obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hv
  obtain ⟨k,hk⟩ := h i hi
  exact ⟨a i*k, by rw [hk]; simp [Int.mul_comm, Int.mul_left_comm]⟩

-- Exact S3 certificates. Marks in columns 1, C2, C3, S3; and ordinary
-- characters in columns identity, transpositions, 3-cycles.
def burnside (i j : Fin 4) : Int := ([[6,0,0,0],[3,1,0,0],[2,0,2,0],[1,1,1,1]] : List (List Int)).getD i.val [] |>.getD j.val 0

def burnsideInverse (i : Fin 4) : Fin 4 := Fin.ofNat 4 ([3,2,1,0].getD i.val 0)

theorem burnside_s3 : ∀ i j : Fin 4,
    burnside i j * burnside (burnsideInverse i) j = burnside 0 j := by decide

def character (i j : Fin 3) : Int := ([[1,1,1],[1,-1,1],[2,0,-1]] : List (List Int)).getD i.val [] |>.getD j.val 0

def charInverse (i j : Fin 3) : Int := ([[6,0,0],[6,0,0],[3,1,0]] : List (List Int)).getD i.val [] |>.getD j.val 0

theorem character_s3 : ∀ i j : Fin 3,
    character i j * charInverse i j = ([6,0,0] : List Int).getD j.val 0 := by decide

-- All 8 rows of the global mark table, as justified by the S3 subgroup
-- and character data. The row with the standard two-dimensional G-module
-- is the final row. Each other row has index 1 by the displayed witness.
def global (i j : Fin 8) : Int :=
    ([[6,0,0,0,0,0,0,0],
      [3,1,1,0,0,0,0,0], [3,1,-1,0,0,0,0,0],
      [2,0,0,2,2,0,0,0], [2,0,0,2,-1,0,0,0],
      [1,1,1,1,1,1,1,1], [1,1,-1,1,1,1,-1,1],
      [2,2,0,2,-1,2,0,-1]] : List (List Int)).getD i.val [] |>.getD j.val 0

def globalInverse (i : Fin 8) : Fin 8 := Fin.ofNat 8 ([5,3,3,1,1,0,0,0].getD i.val 0)

def targetFactor (i : Fin 8) : Int := if i.val = 7 then 2 else 1

theorem global_s3_upper : ∀ i j : Fin 8,
    global i j * global (globalInverse i) j = targetFactor i * global 0 j := by decide

-- Any virtual bundle has integer weighted-fiber Burnside coordinates a,b,c,d.
-- Thus this lower bound is over arbitrary integer coefficients, not a search.
theorem s3_standard_obstruction (a b c d n : Int)
    (h0 : 2*(6*a+3*b+2*c+d)=6*n) (h1 : 2*(b+d)=0)
    (h3 : 2*(2*c+d)=0) (h5 : 2*d=0) : 2 ∣ n := by omega

#print axioms lower_factor
#print axioms upper_lift
#print axioms exact_multiplier
#print axioms free_coefficient_obstruction
#print axioms burnside_s3
#print axioms character_s3
#print axioms global_s3_upper
#print axioms s3_standard_obstruction
end GlobalKnutson15
