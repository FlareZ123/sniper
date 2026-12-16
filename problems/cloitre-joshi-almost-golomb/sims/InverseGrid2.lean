import Lean
namespace InverseGrid2
set_option maxHeartbeats 0
set_option maxRecDepth 10000

def S (a : Int → Int) (p : Nat) (m : Int) : Int := ((List.range p).map (fun j : Nat => a (m-(j:Int)))).sum

def f (a : Int → Int) (R z : Rat) : Rat := (a ((R*z).floor):Rat)/R

def g (a : Int → Int) (p : Nat) (R y : Rat) : Rat := (a (((p:Rat)*R*y).floor):Rat)/R

def W (a : Int → Int) (p : Nat) (R z : Rat) : Rat := (((List.range p).map (fun j : Nat => f a R (z-(j:Rat)/R))).sum)/(p:Rat)

-- Floor thresholds without a nonnegative argument restriction.
theorem floor_cell (x : Rat) (m : Int) : x.floor=m ↔ (m:Rat)≤x ∧ x<((m+1:Int):Rat) := by
  constructor
  · intro h
    rw [← h]
    exact ⟨Rat.floor_le x,Rat.lt_floor_add_one x⟩
  · intro h
    have hl := Rat.le_floor_iff.mpr h.1
    have hu := Rat.floor_lt_iff.mpr h.2
    omega

theorem floor_shift (R z : Rat) (j : Int) (hR : R≠0) :
    (R*(z-(j:Rat)/R)).floor=(R*z).floor-j := by
  have h : R*(z-(j:Rat)/R)=R*z+((-j:Int):Rat) := by
    rw [Rat.sub_eq_add_neg,Rat.mul_add,Rat.mul_neg,Rat.mul_comm R ((j:Rat)/R),Rat.div_mul_cancel hR,Rat.intCast_neg]
  rw [h,Rat.floor_add_intCast]
  omega

theorem sum_cast_div (L : List Int) (R : Rat) :
    (L.map (fun x : Int => (x:Rat)/R)).sum=(L.sum:Rat)/R := by
  induction L with
  | nil => simp [Rat.div_def]
  | cons a L ih =>
    simp only [List.map_cons,List.sum_cons,ih,Rat.intCast_add]
    rw [Rat.div_def,Rat.div_def,Rat.div_def,Rat.add_mul]

theorem W_formula (a : Int → Int) (p : Nat) (R z : Rat) (hR : R≠0) :
    W a p R z = (S a p ((R*z).floor):Rat)/(R*(p:Rat)) := by
  unfold W f S
  have hmap : (List.range p).map (fun j : Nat => (a ((R*(z-(j:Rat)/R)).floor):Rat)/R) =
      (((List.range p).map (fun j : Nat => a ((R*z).floor-(j:Int)))).map (fun x : Int => (x:Rat)/R)) := by
    rw [List.map_map]
    apply List.map_congr_left
    intro j hj
    simp only [Function.comp_apply]
    have he := floor_shift R z (j:Int) hR
    simpa [Rat.intCast_natCast] using congrArg (fun n : Int => (a n:Rat)/R) he
  rw [hmap,sum_cast_div]
  simp only [Rat.div_def,Rat.inv_mul_rev]
  grind

-- The exact source run threshold supplies the two inverse equivalences.
theorem inverse_exact (a : Int → Int) (p : Nat) (R z y : Rat) (hp : 0<p) (hR : 0<R)
    (run : ∀ K m : Int, 3≤m → (S a p m≤K ↔ m≤a K))
    (hz : 3≤(R*z).floor) :
    W a p R z≤y ↔ z<g a p R y+1/R := by
  have hpR : 0<(p:Rat) := Rat.natCast_pos.mpr hp
  have hD : 0<R*(p:Rat) := Rat.mul_pos hR hpR
  rw [W_formula a p R z (by grind)]
  have h1 : (S a p (R*z).floor:Rat)/(R*(p:Rat))≤y ↔
      (S a p (R*z).floor:Rat)≤(p:Rat)*R*y := by
    constructor <;> intro hh
    · have h := Rat.mul_le_mul_of_nonneg_right hh (Rat.le_of_lt hD)
      rw [Rat.div_mul_cancel (by grind : R*(p:Rat)≠0)] at h
      grind
    · apply Rat.not_lt.mp
      intro hh2
      have h := (Rat.lt_div_iff hD).mp hh2
      grind
  rw [h1,← Rat.le_floor_iff,run _ _ hz]
  unfold g
  have h2 : (R*z).floor≤a ((↑p*R*y).floor) ↔ R*z<((a ((↑p*R*y).floor)+1:Int):Rat) := by
    rw [show (R*z).floor≤a ((↑p*R*y).floor) ↔ (R*z).floor<a ((↑p*R*y).floor)+1 by omega,Rat.floor_lt_iff]
  rw [h2]
  have h3 : (a ((↑p*R*y).floor):Rat)/R+1/R=((a ((↑p*R*y).floor)+1:Int):Rat)/R := by
    rw [Rat.intCast_add,Rat.intCast_one,Rat.div_def,Rat.div_def,Rat.div_def,Rat.add_mul]
  rw [h3,Rat.lt_div_iff hR,Rat.mul_comm R z]

-- Exact constancy of the scaled window on a full half-open grid cell.
theorem W_cell (a : Int → Int) (p : Nat) (R z : Rat) (m : Int) (hR : 0<R)
    (lo : (m:Rat)/R≤z) (hi : z<((m+1:Int):Rat)/R) : W a p R z=W a p R ((m:Rat)/R) := by
  have hR0 : R≠0 := by grind
  have hl := Rat.mul_le_mul_of_nonneg_right lo (Rat.le_of_lt hR)
  rw [Rat.div_mul_cancel hR0,Rat.mul_comm z R] at hl
  have hh := (Rat.lt_div_iff hR).mp hi
  rw [Rat.mul_comm z R] at hh
  have hf := (floor_cell (R*z) m).mpr ⟨hl,hh⟩
  have hf2 : (R*((m:Rat)/R)).floor=m := by rw [Rat.mul_comm R _,Rat.div_mul_cancel hR0,Rat.floor_intCast]
  rw [W_formula a p R z hR0,W_formula a p R _ hR0,hf,hf2]

#print axioms floor_cell
#print axioms floor_shift
#print axioms sum_cast_div
#print axioms W_formula
#print axioms inverse_exact
#print axioms W_cell
end InverseGrid2
