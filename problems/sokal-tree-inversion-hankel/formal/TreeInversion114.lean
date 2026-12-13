import Std
namespace TreeInversion114

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

def rise (n : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => (n+k+1)*rise n k

theorem fac_pos (n : Nat) : 0 < fac n := by
  induction n with
  | zero => decide
  | succ n ih => exact Nat.mul_pos (Nat.succ_pos n) ih

theorem fac_add (n k : Nat) : fac (n+k)=fac n*rise n k := by
  induction k with
  | zero => simp [rise]
  | succ k ih =>
    rw [show n+(k+1)=n+k+1 by omega, fac, rise, ih]
    ac_rfl

theorem rise_mono (n m k : Nat) (h : n≤m) : rise n k≤rise m k := by
  induction k with
  | zero => simp [rise]
  | succ k ih => exact Nat.mul_le_mul (by omega) ih

theorem factorial_rectangle (n a b : Nat) : fac (n+a)*fac (n+b) ≤ fac n*fac (n+a+b) := by
  rw [fac_add n b, fac_add (n+a) b]
  calc
    fac (n+a)*(fac n*rise n b) = (fac n*fac (n+a))*rise n b := by ac_rfl
    _ ≤ (fac n*fac (n+a))*rise (n+a) b := Nat.mul_le_mul_left _ (rise_mono n (n+a) b (by omega))
    _ = fac n*(fac (n+a)*rise (n+a) b) := by ac_rfl

theorem factorial_minor (i j k l : Nat) (hi : i≤j) (hk : k≤l) :
    fac (i+l)*fac (j+k) ≤ fac (i+k)*fac (j+l) := by
  have h := factorial_rectangle (i+k) (j-i) (l-k)
  have h1 : i+k+(j-i)=j+k := by omega
  have h2 : i+k+(l-k)=i+l := by omega
  have h3 : i+k+(j-i)+(l-k)=j+l := by omega
  rw [h1,h2] at h
  rw [show j+k+(l-k)=j+l by omega] at h
  simpa [Nat.mul_comm] using h

/-- Coefficientwise comparison after positive factorial scaling.  Each x and y
    denotes a coefficient of a product of the original polynomials. -/
theorem scaled_minor (A B x y : Int) (hAB : B≤A) (hB : 0≤B) (hx : 0≤x) (hxy : y≤x) :
    0 ≤ A*x-B*y := by
  have h1 := Int.mul_nonneg (show 0≤A-B by omega) hx
  have h2 := Int.mul_nonneg hB (show 0≤x-y by omega)
  rw [Int.sub_mul] at h1
  rw [Int.mul_sub] at h2
  omega

theorem factorial_scaled_minor (i j k l : Nat) (hi : i≤j) (hk : k≤l) (x y : Int)
    (hx : 0≤x) (hxy : y≤x) :
    0 ≤ Int.ofNat (fac (i+k)*fac (j+l))*x-Int.ofNat (fac (i+l)*fac (j+k))*y := by
  apply scaled_minor
  · exact Int.ofNat_le.mpr (factorial_minor i j k l hi hk)
  · exact Int.natCast_nonneg _
  · exact hx
  · exact hxy

/-- The height constraint is independent of the number of upward jumps. -/
def walk : Nat → List Nat → Prop
  | _, [] => True
  | h, k::ks => h≤k+1 ∧ walk k ks

def finish : Nat → List Nat → Nat
  | h, [] => h
  | _, k::ks => finish k ks

theorem height_from_remaining (h : Nat) (ks : List Nat) (hw : walk h ks) :
    h ≤ finish h ks + ks.length := by
  induction ks generalizing h with
  | nil => simp [finish]
  | cons k ks ih =>
    have hp : h≤k+1 ∧ walk k ks := hw
    have hb := ih k hp.2
    simp [finish]
    omega

theorem excursion_bound (h : Nat) (ks : List Nat) (hw : walk h ks) (hf : finish h ks=0) :
    h ≤ ks.length := by
  have := height_from_remaining h ks hw
  omega

#print axioms fac_pos
#print axioms fac_add
#print axioms rise_mono
#print axioms factorial_rectangle
#print axioms factorial_minor
#print axioms scaled_minor
#print axioms factorial_scaled_minor
#print axioms height_from_remaining
#print axioms excursion_bound
end TreeInversion114
