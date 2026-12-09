import Std

namespace IteratedTriangle78
open Lean.Grind

/-- The subgroup mI, expressed as actual scalar multiples, not a radical. -/
def Scaled {M : Type} [IntModule M] (m : Int) (I : M → Prop) (x : M) : Prop :=
  ∃ i, I i ∧ x = m • i

/-- Given C[m] ⊆ J and I ⊆ J, every m-killed element of C/mI has a
representative in J. This is the induction step on attached triangles. -/
theorem killed_lifts {M : Type} [IntModule M] (m : Int) (I J : M → Prop)
    (hIJ : ∀ i, I i → J i) (hker : ∀ x, m • x = 0 → J x)
    (hadd : ∀ x y, J x → J y → J (x+y))
    (x : M) (hx : Scaled m I (m • x)) : J x := by
  obtain ⟨i,hi,hei⟩ := hx
  have hz : m • (x-i) = 0 := by
    rw [IntModule.zsmul_sub, hei]
    grind
  have hj := hadd (x-i) i (hker _ hz) (hIJ i hi)
  have heq : x-i+i=x := by grind
  rwa [heq] at hj

/-- The kernel of C → m(C/mJ), x ↦ m x, is precisely J. -/
theorem full_kernel {M : Type} [IntModule M] (m : Int) (J : M → Prop)
    (hker : ∀ x, m • x = 0 → J x)
    (hadd : ∀ x y, J x → J y → J (x+y)) (x : M) :
    Scaled m J (m • x) ↔ J x := by
  constructor
  · exact killed_lifts m J J (fun _ h => h) hker hadd x
  · intro hx
    exact ⟨x,hx,rfl⟩

/-- Exact coset relation: multiplication into C/mJ identifies two representatives
if and only if their original difference belongs to J. Together with the image
being all m(C/mJ), this is the additive quotient isomorphism C/J ≅ m(C/mJ). -/
theorem multiplied_coset_eq {M : Type} [IntModule M] (m : Int) (J : M → Prop)
    (hker : ∀ x, m • x = 0 → J x)
    (hadd : ∀ x y, J x → J y → J (x+y)) (x y : M) :
    Scaled m J (m • x - m • y) ↔ J (x-y) := by
  rw [← IntModule.zsmul_sub]
  exact full_kernel m J hker hadd _

/-- If the invariant-factor list of R/mR consists of full m factors, then
GCD(D,m) is 1 or m, where D is the largest torsion invariant factor of R.
When both m and the lower exponent P are even, P | D/gcd(D,m) forces mP | D. -/
theorem even_product_lift (m P D : Nat) (hm : 2 ∣ m) (hP : 2 ∣ P)
    (hg : Nat.gcd D m = 1 ∨ Nat.gcd D m = m)
    (hlower : P ∣ D / Nat.gcd D m) : m*P ∣ D := by
  rcases hg with h | h
  · have hpD : P ∣ D := by simpa [h] using hlower
    have h2g : 2 ∣ Nat.gcd D m := Nat.dvd_gcd (Nat.dvd_trans hP hpD) hm
    rw [h] at h2g
    omega
  · rw [h] at hlower
    have hmD : m ∣ D := by
      rw [← h]
      exact Nat.gcd_dvd_left D m
    have hp := Nat.mul_dvd_mul_left m hlower
    rw [Nat.mul_comm m (D/m), Nat.div_mul_cancel hmD] at hp
    exact hp

/-- The order-m cyclic projection kills every scaled relation, so a split
order-m summand survives passage to C/mI. -/
theorem scaled_projection_zero {M N : Type} [IntModule M] [IntModule N]
    (m : Int) (I : M → Prop) (f : M → N)
    (hscale : ∀ x, f (m • x) = m • f x) (hkill : ∀ y : N, m • y=0)
    (x : M) (hx : Scaled m I x) : f x = 0 := by
  obtain ⟨i,hi,he⟩ := hx
  rw [he,hscale,hkill]

/-- Multiplication of exponents once the direct m-summand survives. -/
theorem product_lift (m P D : Nat) (hm : m ∣ D)
    (hlower : P ∣ D / Nat.gcd D m) : m*P ∣ D := by
  have h : Nat.gcd D m = m := Nat.gcd_eq_right_iff_dvd.mpr hm
  rw [h] at hlower
  have hp := Nat.mul_dvd_mul_left m hlower
  rw [Nat.mul_comm m (D/m), Nat.div_mul_cancel hm] at hp
  exact hp

/-- Exact number of triangle attachments in the depth-j cactus. -/
def attachmentCount : Nat → Nat
  | 0 => 0
  | j+1 => 3*attachmentCount j+3

theorem attachment_count_lower (j : Nat) : j+2 ≤ attachmentCount (j+1) := by
  induction j with
  | zero => decide
  | succ j ih =>
    rw [attachmentCount]
    omega

/-- Every intermediate degree in (TF)^L is available, not only its endpoints. -/
theorem bounded_sum (L M t : Nat) (h : t ≤ L*M) :
    ∃ ls : List Nat, ls.length = L ∧ ls.sum = t ∧ ∀ x ∈ ls, x ≤ M := by
  induction L generalizing t with
  | zero =>
    have ht : t=0 := by simpa using h
    subst t
    exact ⟨[],rfl,rfl,by simp⟩
  | succ L ih =>
    let a := min t M
    have ha : a≤M := Nat.min_le_right ..
    have hat : a≤t := Nat.min_le_left ..
    have ht : t-a ≤ L*M := by
      rw [Nat.succ_mul] at h
      unfold a
      omega
    obtain ⟨ls,hl,hs,hb⟩ := ih (t-a) ht
    refine ⟨a::ls,by simp [hl],by simp [hs]; omega,?_⟩
    intro x hx
    simp only [List.mem_cons] at hx
    rcases hx with rfl | hx
    · exact ha
    · exact hb x hx

theorem two_interval_sum (a b t : Nat) (h : t≤a+b) :
    ∃ x y : Nat, x≤a ∧ y≤b ∧ x+y=t := by
  refine ⟨min t a,t-min t a, Nat.min_le_right ..,?_,?_⟩ <;> omega

/-- The shift t needed to land at delta_j(m)-1 lies in the entire support
of the all-free attachment branch. -/
theorem available_shift (m L j : Nat) (hm : 4≤m) (hL : j+1≤L) :
    j+1 ≤ L*(m-2) ∧ L*(m-2)-(j+1) ≤ L*(2*m-5) := by
  have h1 := Nat.mul_le_mul_left L (show 1≤m-2 by omega)
  have h2 := Nat.mul_le_mul_left L (show m-2≤2*m-5 by omega)
  simp at h1
  omega

theorem shift_grade (m L j : Nat) (hm : 4≤m) (hL : j+1≤L) :
    (2*m-3)+(L*(m-2)-(j+1))+j=(L+2)*(m-2) := by
  have h := (available_shift m L j hm hL).1
  rw [Nat.add_mul]
  omega

/-- Number of vertices after one simultaneous triangle attachment. -/
theorem next_vertices (n a : Int) (h : n+1=2*a) : 3*n+1=2*(a+n) := by omega

/-- The exact grade recurrence, including the offset 1-j. Integer form
avoids truncated subtraction when j>1. -/
theorem next_grade (m n a j : Int) (h : n+1=2*a) :
    n*(m-2)+n+(a*(m-4)+1-j) = (a+n)*(m-2)+1-(j+1) := by
  rw [Int.add_mul, Int.mul_sub a m 4, Int.mul_sub a m 2]
  omega

/-- For H1, the 9-vertex triangle sun, the reduced-index exceptional factor
shifted by full support lies one grade below its ordinary exceptional grade. -/
theorem sun_separation (m : Nat) (hm : 6 ≤ m) :
    9+5*(m-4)+1=5*(m-2) := by omega

/-- Full nine-triangle attachment yields the 27-vertex cactus triple factor. -/
theorem triple_grade (m : Nat) (hm : 6 ≤ m) :
    9*(m-2)+9+5*(m-4)+1=14*(m-2) := by omega

theorem triple_cohomology (m : Nat) (hm : 6 ≤ m) :
    27*(m-1)-(9*(m-2)+9+5*(m-4))=13*m+2 := by omega

#print axioms killed_lifts
#print axioms full_kernel
#print axioms multiplied_coset_eq
#print axioms even_product_lift
#print axioms scaled_projection_zero
#print axioms product_lift
#print axioms attachment_count_lower
#print axioms bounded_sum
#print axioms two_interval_sum
#print axioms available_shift
#print axioms shift_grade
#print axioms next_vertices
#print axioms next_grade
#print axioms sun_separation
#print axioms triple_grade
#print axioms triple_cohomology
end IteratedTriangle78
