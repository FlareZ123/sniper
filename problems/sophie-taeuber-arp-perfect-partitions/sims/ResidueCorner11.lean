import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace ResidueCorner11

def mass (x y c p : Int) : Int := 2*x*y-c*c-p*p

def sideBits (x y c p : Int) : List Int :=
  [(x-p)%2,(y-c)%2,c%2,(x-c)%2,(y-p)%2,p%2]

def cleanBits (b : List Int) : Prop :=
  b = [0,1,0,1,0,1] ∨ b = [1,0,1,0,1,0]

def twoEvenBits (b : List Int) : Prop :=
  b = [0,1,1,0,1,1] ∨ b = [1,0,1,1,0,1] ∨ b = [1,1,0,1,1,0]

def allOddBits (b : List Int) : Prop := b = [1,1,1,1,1,1]

instance (b : List Int) : Decidable (cleanBits b) := by unfold cleanBits; infer_instance
instance (b : List Int) : Decidable (twoEvenBits b) := by unfold twoEvenBits; infer_instance
instance (b : List Int) : Decidable (allOddBits b) := by unfold allOddBits; infer_instance

private theorem mass_mod8 (x y c p : Int) :
    mass x y c p % 8 = mass (x%8) (y%8) (c%8) (p%8) % 8 := by
  simp only [mass, Int.sub_emod, Int.mul_emod, Int.emod_emod]

private theorem side_mod8 (x y c p : Int) :
    sideBits x y c p = sideBits (x%8) (y%8) (c%8) (p%8) := by
  have h (z : Int) : z % 8 % 2 = z % 2 := Int.emod_emod_of_dvd z (by decide)
  simp only [sideBits, Int.sub_emod, h, Int.emod_emod]

private def res8 (z : Int) : Fin 8 := ⟨(z%8).toNat, by
  have h0 := Int.emod_nonneg z (by decide : (8:Int) ≠ 0)
  have h1 := Int.emod_lt_of_pos z (by decide : (0:Int) < 8)
  omega⟩

private theorem res8_cast (z : Int) : ((res8 z).val : Int) = z%8 := by
  exact Int.toNat_of_nonneg (Int.emod_nonneg z (by decide))

private theorem finite_table : ∀ x y c p : Fin 8,
    let k := mass x.val y.val c.val p.val % 8
    let b := sideBits x.val y.val c.val p.val
    ((k=1 ∨ k=5) → cleanBits b) ∧
    (k=2 → twoEvenBits b) ∧
    (k=6 → twoEvenBits b ∨ allOddBits b) := by decide

theorem residue_slots (x y c p : Int) :
    let k := mass x y c p % 8
    let b := sideBits x y c p
    ((k=1 ∨ k=5) → cleanBits b) ∧
    (k=2 → twoEvenBits b) ∧
    (k=6 → twoEvenBits b ∨ allOddBits b) := by
  have h := finite_table (res8 x) (res8 y) (res8 c) (res8 p)
  simp only [res8_cast] at h
  rw [← mass_mod8, ← side_mod8] at h
  exact h

theorem triple_count (a b c : Nat) (ha:a≤1) (hb:b≤1) (hc:c≤1)
    (hab : 1≤a+b) (hbc : 1≤b+c) (hca : 1≤c+a) :
    a*b+b*c+c*a = 1 + 2*(a*b*c) := by
  have aa : a=0 ∨ a=1 := by omega
  have bb : b=0 ∨ b=1 := by omega
  have cc : c=0 ∨ c=1 := by omega
  rcases aa with rfl|rfl <;> rcases bb with rfl|rfl <;> rcases cc with rfl|rfl <;> simp_all <;> omega

theorem corner_balance (r t s F P Z O M_b M_p E : Int)
    (euler : 2*r=F+P+2)
    (oddCorners : 2*t+4*s=F+2*Z+O+(6-M_p))
    (boundary : P=O+M_b)
    (evenEnds : 2*E=M_b+M_p) :
    r-t+Z=E-2+2*s := by omega

theorem scarce_clean (r t s Z E S : Int)
    (balance : r-t+Z=E-2+2*s) (hE : E≤S+6) :
    r-t+Z≤S+4+2*s := by omega

theorem area_remainder (n r t A : Int)
    (area : 6*n*n=(r-t)*A+t*(A+1)) :
    r-t=r*(A+1)-6*n*n := by
  simp only [Int.mul_add, Int.sub_mul, Int.mul_one] at area ⊢
  omega

#print axioms residue_slots
#print axioms triple_count
#print axioms corner_balance
#print axioms scarce_clean
#print axioms area_remainder

end ResidueCorner11
