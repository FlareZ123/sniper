import Std

namespace CloitreSquare95

def isum (f : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => isum f n + f n

theorem residueStep (z s i : Int) (hs : 0 < s) (hi : 0 ≤ i) (his : i < s) :
    (z-i)/s = z/s - (if z%s < i then 1 else 0) := by
  have hu := Int.emod_nonneg z (by omega : s ≠ 0)
  have hus := Int.emod_lt_of_pos z hs
  have he := ((Int.ediv_emod_unique hs).mp (And.intro rfl rfl : z/s = z/s ∧ z%s = z%s)).1
  split
  next h =>
    have he' : (z-i)%s = z%s-i+s ∧ (z-i)/s = z/s-1 := by
      have hh : (z-i)/s = z/s-1 ∧ (z-i)%s = z%s-i+s := by
        apply (Int.ediv_emod_unique hs).mpr
        constructor
        · rw [Int.mul_sub, Int.mul_one]
          omega
        · omega
      exact ⟨hh.2,hh.1⟩
    exact he'.2
  next h =>
    have hh : (z-i)/s = z/s ∧ (z-i)%s = z%s-i := by
      apply (Int.ediv_emod_unique hs).mpr
      omega
    simp only [Int.sub_zero]
    exact hh.1

theorem prefixWindow (z : Int) (s k : Nat) (hs : 0 < s) (hk : k ≤ s) :
    isum (fun i => (z-(i:Int))/(s:Int)) k = (k:Int)*(z/(s:Int)) - max 0 ((k:Int)-z%(s:Int)-1) := by
  induction k with
  | zero =>
      have hn := Int.emod_nonneg z (by omega : (s:Int) ≠ 0)
      simp only [isum, Int.natCast_zero, Int.zero_mul, Int.zero_sub]
      have hh : max 0 (- (z % (s:Int)) - 1) = 0 := Int.max_eq_left (by omega)
      rw [hh]
      rfl
  | succ k ih =>
      rw [isum, ih (by omega), residueStep z (s:Int) (k:Int) (by omega) (by omega) (by omega)]
      rw [Int.natCast_succ, Int.add_mul, Int.one_mul]
      by_cases h : z%(s:Int) < (k:Int)
      · rw [if_pos h, Int.max_eq_right (by omega : 0 ≤ (k:Int)-z%(s:Int)-1), Int.max_eq_right (by omega : 0 ≤ (k:Int)+1-z%(s:Int)-1)]
        omega
      · rw [if_neg h, Int.max_eq_left (by omega : (k:Int)-z%(s:Int)-1 ≤ 0), Int.max_eq_left (by omega : (k:Int)+1-z%(s:Int)-1 ≤ 0)]
        omega

theorem residueWindow (z : Int) (s : Nat) (hs : 0 < s) :
    isum (fun i => (z-(i:Int))/(s:Int)) s = z-(s:Int)+1 := by
  rw [prefixWindow z s s hs (Nat.le_refl s)]
  have hh := Int.emod_lt_of_pos z (by omega : 0 < (s:Int))
  rw [Int.max_eq_right (by omega : 0 ≤ (s:Int)-z%(s:Int)-1)]
  have he := ((Int.ediv_emod_unique (by omega : 0 < (s:Int))).mp (And.intro rfl rfl : z/(s:Int)=z/(s:Int) ∧ z%(s:Int)=z%(s:Int))).1
  omega

theorem isumCongr {f g : Nat → Int} (h : ∀ i, f i = g i) (k : Nat) : isum f k = isum g k := by
  induction k with
  | zero => rfl
  | succ k ih => rw [isum,isum,ih,h]

theorem affineSumDouble (z s : Int) (k : Nat) :
    2 * isum (fun a => z - (a:Int)*s) k = 2*(k:Int)*z - s*(k:Int)*((k:Int)-1) := by
  induction k with
  | zero => simp [isum]
  | succ k ih =>
      rw [isum, Int.mul_add, ih, Int.natCast_succ]
      grind

theorem squareBlockDouble (z : Int) (s : Nat) (hs : 0 < s) :
    2 * isum (fun a => isum (fun b => (z-(a:Int)*(s:Int)-(b:Int))/(s:Int)) s) s =
      (s:Int)*(2*z-((s:Int)-1)*((s:Int)+2)) := by
  have hh : ∀ a : Nat, isum (fun b => (z-(a:Int)*(s:Int)-(b:Int))/(s:Int)) s = z-(s:Int)+1-(a:Int)*(s:Int) := by
    intro a
    rw [residueWindow _ _ hs]
    omega
  rw [isumCongr hh, affineSumDouble]
  grind

theorem isumShift (f : Nat → Int) (n m : Nat) :
    isum f (n+m) = isum f n + isum (fun i => f (n+i)) m := by
  induction m with
  | zero => simp [isum]
  | succ m ih =>
      rw [Nat.add_succ,isum,ih,isum]
      omega

theorem isumBlocks (f : Nat → Int) (s k : Nat) :
    isum f (k*s) = isum (fun a => isum (fun b => f (a*s+b)) s) k := by
  induction k with
  | zero => simp [isum]
  | succ k ih =>
      rw [Nat.succ_mul, isumShift, ih,isum]

theorem squareWindowDouble (z : Int) (s : Nat) (hs : 0 < s) :
    2 * isum (fun j => (z-(j:Int))/(s:Int)) (s*s) =
      (s:Int)*(2*z-((s:Int)-1)*((s:Int)+2)) := by
  rw [isumBlocks]
  have he : ∀ a : Nat, isum (fun b => (z-((a*s+b:Nat):Int))/(s:Int)) s =
      isum (fun b => (z-(a:Int)*(s:Int)-(b:Int))/(s:Int)) s := by
    intro a
    apply isumCongr
    intro b
    simp only [Int.natCast_add,Int.natCast_mul]
    congr 1 <;> omega
  rw [isumCongr he, squareBlockDouble _ _ hs]

theorem squareWindow (z C : Int) (s : Nat) (hs : 0 < s)
    (hC : 2*C=((s:Int)-1)*((s:Int)+2)) :
    isum (fun j => (z-(j:Int))/(s:Int)) (s*s) = (s:Int)*(z-C) := by
  have hw := squareWindowDouble z s hs
  rw [← hC] at hw
  have hh : (s:Int)*(2*z-2*C)=2*((s:Int)*(z-C)) := by grind
  rw [hh] at hw
  omega

theorem squareDefect (n h C : Int) (s : Nat) (hs : 0 < s)
    (hC : 2*C=((s:Int)-1)*((s:Int)+2)) :
    (isum (fun j => (n+h-(j:Int))/(s:Int)) (s*s) + h)/(s:Int) =
    n + (h-C+h/(s:Int)) := by
  rw [squareWindow _ C s hs hC]
  have he : (s:Int)*(n+h-C)+h = (n+h-C)*(s:Int)+h := by grind
  rw [he, Int.mul_add_ediv_right _ _ (by omega : (s:Int) ≠ 0)]
  omega

-- The arithmetic condition defining a zero square defect has one solution for odd s, none for even s.
theorem evenNoZero (v h : Int) (hv : 1 ≤ v) :
    h+h/(2*v) ≠ v*(2*v+1)-1 := by
  intro he
  have hs : 0 < 2*v := by omega
  have hu := Int.emod_nonneg h (by omega : 2*v ≠ 0)
  have hus := Int.emod_lt_of_pos h hs
  have hd := ((Int.ediv_emod_unique hs).mp (And.intro rfl rfl : h/(2*v)=h/(2*v) ∧ h%(2*v)=h%(2*v))).1
  let q := h/(2*v)
  change h+q = v*(2*v+1)-1 at he
  change h%(2*v)+(2*v)*q=h at hd
  have he' : h%(2*v)+(2*v+1)*q = (2*v+1)*(v-1)+2*v := by grind
  have hr : h%(2*v) = 2*v := by
    have hb : 0 < 2*v+1 := by omega
    have hdiv1 : (h%(2*v)+(2*v+1)*q)%(2*v+1)=h%(2*v) := by
      exact ((Int.ediv_emod_unique (q:=q) (r:=h%(2*v)) hb).mpr ⟨by omega,hu,by omega⟩).2
    have hdiv2 : ((2*v+1)*(v-1)+2*v)%(2*v+1)=2*v := by
      exact ((Int.ediv_emod_unique (q:=v-1) (r:=2*v) hb).mpr ⟨by omega,by omega,by omega⟩).2
    rw [← hdiv1,he',hdiv2]
  omega

theorem oddUniqueZero (v h : Int) (hv : 1 ≤ v) :
    h+h/(2*v+1) = v*(2*v+2)+v ↔ h=2*v*(v+1) := by
  have hs : 0 < 2*v+1 := by omega
  have hu := Int.emod_nonneg h (by omega : 2*v+1 ≠ 0)
  have hus := Int.emod_lt_of_pos h hs
  have hd := ((Int.ediv_emod_unique hs).mp (And.intro rfl rfl : h/(2*v+1)=h/(2*v+1) ∧ h%(2*v+1)=h%(2*v+1))).1
  constructor
  · intro he
    let q := h/(2*v+1)
    let u := h%(2*v+1)
    change h+q = v*(2*v+2)+v at he
    change u+(2*v+1)*q=h at hd
    have he' : u+(2*v+2)*q = v+(2*v+2)*v := by grind
    have hb : 0 < 2*v+2 := by omega
    have hu' : 0 ≤ u := hu
    have hus' : u < 2*v+1 := hus
    have hdiv1 : (u+(2*v+2)*q)/(2*v+2)=q ∧ (u+(2*v+2)*q)%(2*v+2)=u :=
      (Int.ediv_emod_unique hb).mpr ⟨by omega,hu',by omega⟩
    have hdiv2 : (v+(2*v+2)*v)/(2*v+2)=v ∧ (v+(2*v+2)*v)%(2*v+2)=v :=
      (Int.ediv_emod_unique hb).mpr ⟨by omega,by omega,by omega⟩
    rw [he'] at hdiv1
    have hq : q=v := hdiv1.1.symm.trans hdiv2.1
    have hr : u=v := hdiv1.2.symm.trans hdiv2.2
    rw [hq,hr] at hd
    grind
  · intro he
    rw [he]
    have hz : (2*v*(v+1))/(2*v+1)=v := by
      exact ((Int.ediv_emod_unique (q:=v) (r:=v) hs).mpr ⟨by grind,by omega,by omega⟩).1
    rw [hz]
    grind

#print axioms residueStep
#print axioms prefixWindow
#print axioms residueWindow
#print axioms squareBlockDouble
#print axioms squareWindowDouble
#print axioms squareWindow
#print axioms squareDefect
#print axioms evenNoZero
#print axioms oddUniqueZero
end CloitreSquare95
