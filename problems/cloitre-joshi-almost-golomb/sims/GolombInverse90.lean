import Std

namespace GolombInverse90

/-- The window sum in Cloitre--Joshi, with integer arguments and zero
extension supplied by the sequence. -/
def windowSum (p : Nat) (a : Int → Int) (m : Int) : Int :=
  ((List.range p).map (fun j : Nat => a (m - (j : Int)))).sum

/-- Source run-start theorem, restricted exactly to values m >= 3.
This deliberately does not assert the false rule for the first two runs. -/
def RunStart (p : Nat) (a : Int → Int) : Prop :=
  ∀ m n : Int, 3 ≤ m → (windowSum p a m ≤ n ↔ m ≤ a n)

/-- The input scale and output scale can be different. -/
def scaled (a : Int → Int) (input output z : Rat) : Rat :=
  (a ((input*z).floor) : Rat) / output

def avg (p : Nat) (t : Rat) (h : Rat → Rat) (z : Rat) : Rat :=
  ((List.range p).map (fun j : Nat => h (z-(j:Rat)/t))).sum / (p:Rat)

private theorem floor_shift (t z : Rat) (ht : 0 < t) (j : Nat) :
    (t*(z-(j:Rat)/t)).floor = (t*z).floor - (j:Int) := by
  have ht0 : t ≠ 0 := by grind
  have h : t*(z-(j:Rat)/t) = t*z + ((-(j:Int)):Rat) := by
    have he : t*((j:Rat)/t) = (j:Rat) := by
      rw [Rat.mul_comm, Rat.div_mul_cancel ht0]
    rw [Rat.sub_eq_add_neg, Rat.mul_add, Rat.mul_neg, he]
    rfl
  rw [h]
  have he := @Rat.floor_add_intCast (t*z) (-(j:Int))
  simp only [Rat.intCast_neg, Rat.intCast_natCast] at he
  change (t*z + -(j:Rat)).floor = (t*z).floor - (j:Int)
  rw [he]
  omega

private theorem sum_scale (a : Int → Int) (m : Int) (o : Rat) (l : List Nat) :
    (l.map (fun j : Nat => (a (m-(j:Int)):Rat)/o)).sum =
      ((l.map (fun j : Nat => a (m-(j:Int)))).sum : Rat)/o := by
  induction l with
  | nil => simp [Rat.div_def]
  | cons j l ih =>
    simp only [List.map_cons, List.sum_cons, Rat.intCast_add]
    rw [ih, Rat.div_def, Rat.div_def, Rat.div_def, Rat.add_mul]

/-- Exact averaging, with floor and integer j, not an interpolation. -/
theorem window_scaled (p : Nat) (a : Int → Int) (t o z : Rat)
    (ht : 0 < t) :
    avg p t (scaled a t o) z = (windowSum p a ((t*z).floor):Rat)/(o*(p:Rat)) := by
  unfold avg scaled windowSum
  have h : (List.range p).map (fun j : Nat => (a ((t*(z-(j:Rat)/t)).floor):Rat)/o) =
      (List.range p).map (fun j : Nat => (a ((t*z).floor-(j:Int)):Rat)/o) := by
    apply List.map_congr_left
    intro j _
    rw [floor_shift t z ht j]
  rw [h, sum_scale]
  simp only [Rat.div_def, Rat.inv_mul_rev, Rat.mul_assoc]
  rw [Rat.mul_comm o⁻¹ ((p:Rat)⁻¹)]

private theorem div_le_scale (b c y : Rat) (hc : 0 < c) :
    b/c ≤ y ↔ b ≤ c*y := by
  constructor
  · intro h
    have hh := Rat.mul_le_mul_of_nonneg_left h (Rat.le_of_lt hc)
    rw [Rat.div_def, ← Rat.mul_assoc, Rat.mul_comm c b, Rat.mul_assoc,
      Rat.mul_inv_cancel _ (by grind), Rat.mul_one] at hh
    exact hh
  · intro h
    by_cases hn : b/c ≤ y
    · exact hn
    · have hlt : y < b/c := by grind
      have hh := (Rat.lt_div_iff' hc).mp hlt
      grind

/-- A direct bridge from the actual source run-start theorem to the
scaled half-open threshold. The hypothesis m >= 3 is explicit. -/
theorem scaled_threshold (p : Nat) (a : Int → Int) (run : RunStart p a)
    (t o z y : Rat) (ht : 0 < t) (ho : 0 < o) (hp : 0 < p)
    (hm : 3 ≤ (t*z).floor) :
    avg p t (scaled a t o) z ≤ y ↔
      z < scaled a (o*(p:Rat)) t y + 1/t := by
  have hc : 0 < o*(p:Rat) := Rat.mul_pos ho (Rat.natCast_pos.mpr hp)
  rw [window_scaled p a t o z ht, div_le_scale _ _ _ hc, ← Rat.le_floor_iff]
  rw [run _ _ hm]
  have he : (t*z).floor ≤ a ((o*(p:Rat)*y).floor) ↔
      t*z < ((a ((o*(p:Rat)*y).floor)+1:Int):Rat) := by
    rw [← Rat.floor_lt_iff]
    omega
  rw [he]
  unfold scaled
  have hv : (a ((o*(p:Rat)*y).floor):Rat)/t + 1/t =
      ((a ((o*(p:Rat)*y).floor)+1:Int):Rat)/t := by
    rw [Rat.intCast_add, Rat.intCast_one]
    simp only [Rat.div_def, Rat.add_mul]
  rw [hv]
  exact (Rat.lt_div_iff' ht).symm

/-- The first inverse in A80 equation (3), with t = p^k. -/
theorem first_inverse (p : Nat) (a : Int → Int) (run : RunStart p a)
    (t z y : Rat) (ht : 0 < t) (hp : 0 < p) (hm : 3 ≤ (t*z).floor) :
    avg p t (scaled a t t) z ≤ y ↔
      z < scaled a (t*(p:Rat)) t y + 1/t :=
  scaled_threshold p a run t t z y ht ht hp hm

/-- The second inverse, on the finer grid p*t. -/
theorem second_inverse (p : Nat) (a : Int → Int) (run : RunStart p a)
    (t z x : Rat) (ht : 0 < t) (hp : 0 < p)
    (hm : 3 ≤ (t*(p:Rat)*z).floor) :
    avg p (t*(p:Rat)) (scaled a (t*(p:Rat)) t) z ≤ x ↔
      z < scaled a (t*(p:Rat)) (t*(p:Rat)) x + 1/(t*(p:Rat)) :=
  scaled_threshold p a run (t*(p:Rat)) t z x
    (Rat.mul_pos ht (Rat.natCast_pos.mpr hp)) ht hp hm

/-- At every rational point of the half-open cell indexed by integer m,
its scaled floor is exactly m. -/
theorem floor_cell (t z : Rat) (m : Int) (ht : 0 < t)
    (lo : (m:Rat)/t ≤ z) (hi : z < ((m+1:Int):Rat)/t) :
    (t*z).floor = m := by
  have hl := (div_le_scale _ _ _ ht).mp lo
  have hh := (Rat.lt_div_iff' ht).mp hi
  have h1 := Rat.le_floor_iff.mpr hl
  have h2 := Rat.floor_lt_iff.mpr hh
  omega

/-- The actual r-window is constant on the complete shifted cell, not
just its left endpoint. This is the reason no first-inversion grid loss
is necessary. -/
theorem avg_cell (p : Nat) (a : Int → Int) (t o z : Rat) (m : Int)
    (ht : 0 < t) (lo : (m:Rat)/t ≤ z) (hi : z < ((m+1:Int):Rat)/t) :
    avg p t (scaled a t o) z = (windowSum p a m:Rat)/(o*(p:Rat)) := by
  rw [window_scaled p a t o z ht, floor_cell t z m ht lo hi]

#print axioms floor_shift
#print axioms window_scaled
#print axioms scaled_threshold
#print axioms first_inverse
#print axioms second_inverse
#print axioms floor_cell
#print axioms avg_cell
end GolombInverse90
