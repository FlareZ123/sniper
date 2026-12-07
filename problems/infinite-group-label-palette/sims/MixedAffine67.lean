import Std

namespace MixedAffine67

structure Vec where
  x : Int
  y : Int
  z : Int
  deriving DecidableEq, Repr

def cross (a b : Vec) : Vec :=
  ⟨a.y*b.z-a.z*b.y, a.z*b.x-a.x*b.z, a.x*b.y-a.y*b.x⟩
def dot (a b : Vec) : Int := a.x*b.x+a.y*b.y+a.z*b.z

def Common (g : Nat) (v : Vec) : Prop :=
  (↑g : Int) ∣ v.x ∧ (↑g : Int) ∣ v.y ∧ (↑g : Int) ∣ v.z

def gcd3 (v : Vec) : Nat := (v.x.gcd v.y).gcd v.z.natAbs

def Primitive (v : Vec) : Prop := ∀ g : Nat, Common g v → g = 1

def OddCoord (v : Vec) : Prop := v.x % 2 = 1 ∨ v.y % 2 = 1 ∨ v.z % 2 = 1

theorem common_gcd {g : Nat} {v : Vec} (h : Common g v) : g ∣ gcd3 v := by
  rcases h with ⟨hx,hy,hz⟩
  have hz' : g ∣ v.z.natAbs := by
    have H := Int.natAbs_dvd_natAbs.mpr hz
    exact H
  exact Nat.dvd_gcd (Int.dvd_gcd hx hy) hz'

theorem common_cross {g : Nat} {a v : Vec} (h : Common g v) : Common g (cross a v) := by
  rcases h with ⟨hx,hy,hz⟩
  exact ⟨Int.dvd_sub (Int.dvd_mul_of_dvd_right hz) (Int.dvd_mul_of_dvd_right hy),
    Int.dvd_sub (Int.dvd_mul_of_dvd_right hx) (Int.dvd_mul_of_dvd_right hz),
    Int.dvd_sub (Int.dvd_mul_of_dvd_right hy) (Int.dvd_mul_of_dvd_right hx)⟩

theorem common_dot {g : Nat} {a v : Vec} (h : Common g v) : g ∣ (dot a v).natAbs := by
  rcases h with ⟨hx,hy,hz⟩
  have H : (↑g : Int) ∣ dot a v :=
    Int.dvd_add (Int.dvd_add (Int.dvd_mul_of_dvd_right hx) (Int.dvd_mul_of_dvd_right hy)) (Int.dvd_mul_of_dvd_right hz)
  exact Int.natAbs_dvd_natAbs.mpr H

theorem pow2_divisor (g n : Nat) (h : g ∣ 2^n) : g = 1 ∨ 2 ∣ g := by
  induction n generalizing g with
  | zero => left; exact Nat.eq_one_of_dvd_one (by simpa using h)
  | succ n ih =>
    rw [Nat.pow_succ] at h
    obtain ⟨a,b,ha,hb,hab⟩ := Nat.dvd_mul.mp h
    have hb' : b = 1 ∨ b = 2 := by
      have H := Nat.le_of_dvd (by decide : 0 < 2) hb
      have H0 : b ≠ 0 := by intro hb0; simp [hb0] at hb
      omega
    rcases hb' with rfl | rfl
    · simpa [← hab] using ih a ha
    · right; exact ⟨a, by omega⟩

theorem odd_common_not_even {g : Nat} {v : Vec} (h : Common g v) (hv : OddCoord v) : ¬ 2 ∣ g := by
  intro hg
  have hg' : (2 : Int) ∣ (↑g : Int) := Int.natCast_dvd_natCast.mpr hg
  rcases h with ⟨hx,hy,hz⟩
  rcases hv with hx' | hy' | hz'
  · have H := Int.dvd_iff_emod_eq_zero.mp (Int.dvd_trans hg' hx); omega
  · have H := Int.dvd_iff_emod_eq_zero.mp (Int.dvd_trans hg' hy); omega
  · have H := Int.dvd_iff_emod_eq_zero.mp (Int.dvd_trans hg' hz); omega

def GoodInvariant (v : Vec) (z : Nat) : Prop := z = 1 ∨ (∃ n : Nat, z = 2^n) ∧ OddCoord v

theorem invariant_primitive {v : Vec} {z : Nat} (h : GoodInvariant v z)
    (H : ∀ g : Nat, Common g v → g ∣ z) : Primitive v := by
  intro g hg
  rcases h with heq | ⟨⟨n,heq⟩,ho⟩
  · exact Nat.eq_one_of_dvd_one (heq ▸ H g hg)
  · rcases pow2_divisor g n (heq ▸ H g hg) with h1 | h2
    · exact h1
    · exact False.elim (odd_common_not_even hg ho h2)

inductive Dir where
  | m0 | m1 | m2 | bal
  deriving DecidableEq, Repr

def direction : Dir → Vec
  | .m0 => ⟨0,1,1⟩
  | .m1 => ⟨1,0,1⟩
  | .m2 => ⟨1,1,0⟩
  | .bal => ⟨1,1,1⟩

def shift (v : Vec) (d : Dir) (k : Int) : Vec :=
  ⟨v.x+2*k*(direction d).x,v.y+2*k*(direction d).y,v.z+2*k*(direction d).z⟩

def projection (v : Vec) : Dir → Vec
  | .m0 => ⟨v.x,v.y-v.z,v.y%2⟩
  | .m1 => ⟨v.y,v.x-v.z,v.x%2⟩
  | .m2 => ⟨v.z,v.x-v.y,v.x%2⟩
  | .bal => ⟨v.x-v.z,v.y-v.z,v.z%2⟩

theorem cross_shift (v : Vec) (d : Dir) (k : Int) :
    cross (direction d) (shift v d k) = cross (direction d) v := by
  cases d <;> simp [cross,shift,direction] <;> (repeat' constructor) <;> omega

theorem dot_two_shifts (v : Vec) (d e : Dir) (k l : Int) :
    dot (cross (direction d) (direction e)) (shift (shift v d k) e l) =
      dot (cross (direction d) (direction e)) v := by
  cases d <;> cases e <;> simp [dot,cross,shift,direction] <;> omega

theorem odd_shift {v : Vec} (d : Dir) (k : Int) (h : OddCoord v) : OddCoord (shift v d k) := by
  cases d <;> simp [OddCoord,shift,direction] at * <;> omega

theorem projection_shift (v : Vec) (d : Dir) (k : Int) : projection (shift v d k) d = projection v d := by
  cases d <;> simp [projection,shift,direction] <;> (repeat' constructor) <;> omega

theorem projection_fiber (u v : Vec) (d : Dir) (h : projection u d = projection v d) :
    ∃ k : Int, u = shift v d k := by
  cases d <;> simp [projection] at h
  · refine ⟨(u.y-v.y)/2, ?_⟩; cases u; cases v; simp [shift,direction] at *; constructor <;> omega
  · refine ⟨(u.x-v.x)/2, ?_⟩; cases u; cases v; simp [shift,direction] at *; constructor <;> omega
  · refine ⟨(u.x-v.x)/2, ?_⟩; cases u; cases v; simp [shift,direction] at *; constructor <;> omega
  · refine ⟨(u.z-v.z)/2, ?_⟩; cases u; cases v; simp [shift,direction] at *; constructor <;> omega

theorem compatible_one_direction (v : Vec) (d : Dir) (k : Int)
    (h : GoodInvariant v (gcd3 (cross (direction d) v))) : Primitive (shift v d k) := by
  apply invariant_primitive (z := gcd3 (cross (direction d) v))
  · rcases h with h | ⟨h,ho⟩
    · exact Or.inl h
    · exact Or.inr ⟨h,odd_shift d k ho⟩
  · intro g hg
    have H := common_gcd (common_cross (a := direction d) hg)
    simpa [cross_shift] using H

theorem compatible_two_directions (v : Vec) (d e : Dir) (k l : Int)
    (h : GoodInvariant v (dot (cross (direction d) (direction e)) v).natAbs) :
    Primitive (shift (shift v d k) e l) := by
  apply invariant_primitive (z := (dot (cross (direction d) (direction e)) v).natAbs)
  · rcases h with h | ⟨h,ho⟩
    · exact Or.inl h
    · exact Or.inr ⟨h,odd_shift e l (odd_shift d k ho)⟩
  · intro g hg
    have H := common_dot (a := cross (direction d) (direction e)) hg
    simpa [dot_two_shifts] using H

#print axioms common_gcd
#print axioms common_cross
#print axioms common_dot
#print axioms pow2_divisor
#print axioms odd_common_not_even
#print axioms invariant_primitive
#print axioms cross_shift
#print axioms dot_two_shifts
#print axioms odd_shift
#print axioms projection_shift
#print axioms projection_fiber
#print axioms compatible_one_direction
#print axioms compatible_two_directions
end MixedAffine67
