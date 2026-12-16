import Std

namespace JenkinsSectors11

set_option maxHeartbeats 1000000

def rise (x : Int) : Nat → Int
  | 0 => 1
  | m+1 => rise x m * (x+(m : Int))

def sourceEq (t : Nat) (n k : Int) : Prop :=
  rise (n-(t : Int)+1) t * rise (k+1) t =
  rise (n-k-2*(t : Int)+1) (2*t)

theorem rise_front (x : Int) (m : Nat) :
    rise x (m+1) = x * rise (x+1) m := by
  induction m with
  | zero => simp [rise]
  | succ m ih =>
    rw [rise,ih,rise]
    grind

theorem rise_zero_iff (x : Int) (m : Nat) : rise x m = 0 ↔ x ≤ 0 ∧ 0 < x+(m : Int) := by
  induction m with
  | zero => simp [rise]
  | succ m ih =>
    rw [rise,Int.mul_eq_zero,ih]
    omega

theorem rise_pos (x : Int) (m : Nat) (hx : 0 < x) : 0 < rise x m := by
  induction m with
  | zero => simp [rise]
  | succ m ih =>
    rw [rise]
    exact Int.mul_pos ih (by omega)

theorem rise_reverse_abs (x : Int) (m : Nat) :
    (rise (-x-(m : Int)+1) m).natAbs = (rise x m).natAbs := by
  induction m generalizing x with
  | zero => rfl
  | succ m ih =>
    rw [rise_front, rise]
    rw [Int.natAbs_mul, Int.natAbs_mul]
    have he : -x-((m+1 : Nat):Int)+1+1 = -x-(m : Int)+1 := by omega
    rw [he, ih]
    have he' : -x-((m+1 : Nat):Int)+1 = -(x+(m:Int)) := by omega
    rw [he', Int.natAbs_neg, Nat.mul_comm]

theorem pair_compare (a b c : Int) (m : Nat) (hm : 0 < m)
    (ha : 1 ≤ a) (hb : 1 ≤ b) (hc : a+b-1 ≤ c) :
    rise a m * rise b m < rise c (2*m) := by
  induction m with
  | zero => omega
  | succ m ih =>
    have hposA := rise_pos a m (by omega)
    have hposB := rise_pos b m (by omega)
    have hposC := rise_pos c (2*m) (by omega)
    have hle : rise a m * rise b m ≤ rise c (2*m) := by
      by_cases h : m=0
      · simp [h,rise]
      · exact Int.le_of_lt (ih (by omega))
    let A := a+(m:Int)
    let B := b+(m:Int)
    let C := c+2*(m:Int)
    have hA : 1≤A := by dsimp [A]; omega
    have hB : 1≤B := by dsimp [B]; omega
    have hC : A+B-1≤C := by dsimp [A,B,C]; omega
    have hCA : A≤C := by omega
    have hCB : B<C+1 := by omega
    have h0 := Int.mul_le_mul_of_nonneg_right hCA (show 0≤B by omega)
    have h1 := Int.mul_lt_mul_of_pos_left hCB (show 0<C by omega)
    have hp : A*B < C*(C+1) := by omega
    have hAB : 0 < A*B := Int.mul_pos (by omega) (by omega)
    have hR : 0 < rise c (2*m) := hposC
    have h2 := Int.mul_le_mul_of_nonneg_right hle (Int.le_of_lt hAB)
    have h3 := Int.mul_lt_mul_of_pos_left hp hR
    have hleft : rise a (m+1) * rise b (m+1) = (rise a m * rise b m)*(A*B) := by
      rw [rise,rise]; dsimp [A,B]; grind
    have hs : 2*(m+1)=2*m+1+1 := by omega
    have hright : rise c (2*(m+1)) = rise c (2*m)*(C*(C+1)) := by
      rw [hs,rise,rise]; dsimp [C]; grind
    rw [hleft,hright]
    omega

-- Exact degenerate lattice locus for the literal source polynomial.
theorem degenerate_locus (t : Nat) (_ht : 0<t) (n k : Int)
    (h : 0≤n-k ∧ n-k<2*(t:Int)) :
    sourceEq t n k ↔ (0≤n ∧ n<(t:Int)) ∨ (-(t:Int)≤k ∧ k<0) := by
  unfold sourceEq
  have hz : rise (n-k-2*(t:Int)+1) (2*t)=0 := by
    apply (rise_zero_iff _ _).mpr
    omega
  rw [hz,Int.mul_eq_zero,rise_zero_iff,rise_zero_iff]
  omega

private theorem mixed_positive_impossible (t : Nat) (ht : 0<t) (n k : Int)
    (hn : (t:Int)≤n) (hk : k≤-(t:Int)-1) : ¬ sourceEq t n k := by
  intro h
  let a := n-(t:Int)+1
  let b := -k-(t:Int)
  let c := n-k-2*(t:Int)+1
  have ha : 1≤a := by dsimp [a]; omega
  have hb : 1≤b := by dsimp [b]; omega
  have hc : a+b-1≤c := by dsimp [a,b,c]; omega
  have he : -b-(t:Int)+1 = k+1 := by dsimp [b]; omega
  have hr := rise_reverse_abs b t
  rw [he] at hr
  have hh := congrArg Int.natAbs h
  change (rise a t * rise (k+1) t).natAbs = (rise c (2*t)).natAbs at hh
  rw [Int.natAbs_mul, hr] at hh
  have hpa := rise_pos a t (by omega)
  have hpb := rise_pos b t (by omega)
  have hpc := rise_pos c (2*t) (by omega)
  have hlt := pair_compare a b c t ht ha hb hc
  have hcast := congrArg Int.ofNat hh
  change (((rise a t).natAbs * (rise b t).natAbs : Nat) : Int) = ((rise c (2*t)).natAbs : Int) at hcast
  rw [Int.natCast_mul,Int.natAbs_of_nonneg (Int.le_of_lt hpa),
    Int.natAbs_of_nonneg (Int.le_of_lt hpb), Int.natAbs_of_nonneg (Int.le_of_lt hpc)] at hcast
  omega

private theorem mixed_negative_impossible (t : Nat) (ht : 0<t) (n k : Int)
    (hn : n<0) (hk : 0≤k) : ¬ sourceEq t n k := by
  intro h
  let a := -n
  let b := k+1
  let c := k-n
  have ha : 1≤a := by dsimp [a]; omega
  have hb : 1≤b := by dsimp [b]; omega
  have hc : a+b-1≤c := by dsimp [a,b,c]; omega
  have he : -a-(t:Int)+1 = n-(t:Int)+1 := by dsimp [a]; omega
  have he' : -c-((2*t : Nat):Int)+1 = n-k-2*(t:Int)+1 := by dsimp [c]; omega
  have hr := rise_reverse_abs a t
  rw [he] at hr
  have hr' := rise_reverse_abs c (2*t)
  rw [he'] at hr'
  have hh := congrArg Int.natAbs h
  change (rise (n-(t:Int)+1) t * rise b t).natAbs = (rise (n-k-2*(t:Int)+1) (2*t)).natAbs at hh
  rw [Int.natAbs_mul, hr,hr'] at hh
  have hpa := rise_pos a t (by omega)
  have hpb := rise_pos b t (by omega)
  have hpc := rise_pos c (2*t) (by omega)
  have hlt := pair_compare a b c t ht ha hb hc
  have hcast := congrArg Int.ofNat hh
  change (((rise a t).natAbs * (rise b t).natAbs : Nat) : Int) = ((rise c (2*t)).natAbs : Int) at hcast
  rw [Int.natCast_mul,Int.natAbs_of_nonneg (Int.le_of_lt hpa),
    Int.natAbs_of_nonneg (Int.le_of_lt hpb),Int.natAbs_of_nonneg (Int.le_of_lt hpc)] at hcast
  omega

/-- Every solution outside the consecutive zero-product strip has coordinates
in one of two same-sign sectors. This is the actual integer product, not a
natural-only restriction. -/
theorem nondegenerate_sectors (t : Nat) (ht : 0<t) (n k : Int)
    (hnz : n-k<0 ∨ 2*(t:Int)≤n-k) (h : sourceEq t n k) :
    ((t:Int)≤n ∧ 0≤k) ∨ (n<0 ∧ k≤-(t:Int)-1) := by
  have hr : rise (n-k-2*(t:Int)+1) (2*t) ≠ 0 := by
    intro hz
    have hz' := (rise_zero_iff _ _).mp hz
    omega
  have hl : rise (n-(t:Int)+1) t * rise (k+1) t ≠ 0 := by
    unfold sourceEq at h
    rw [h]
    exact hr
  have h1 : n<0 ∨ (t:Int)≤n := by
    by_cases hn : n<0
    · exact Or.inl hn
    · right
      by_cases hnt : (t:Int)≤n
      · exact hnt
      · have hz := (rise_zero_iff (n-(t:Int)+1) t).mpr (by omega)
        exact False.elim (hl (by rw [hz]; simp))
  have h2 : k≤-(t:Int)-1 ∨ 0≤k := by
    by_cases hk : k≤-(t:Int)-1
    · exact Or.inl hk
    · right
      by_cases hk0 : 0≤k
      · exact hk0
      · have hz := (rise_zero_iff (k+1) t).mpr (by omega)
        exact False.elim (hl (by rw [hz]; simp))
  rcases h1 with hn|hn <;> rcases h2 with hk|hk
  · exact Or.inr ⟨hn,hk⟩
  · exact False.elim (mixed_negative_impossible t ht n k hn hk h)
  · exact False.elim (mixed_positive_impossible t ht n k hn hk h)
  · exact Or.inl ⟨hn,hk⟩

-- Reflection preserves the literal equation. The products swap, with equal
-- sign factors; the right starting point remains unchanged.
theorem rise_reverse (x : Int) (m : Nat) :
    rise (-x-(m:Int)+1) m = (-1:Int)^m * rise x m := by
  induction m generalizing x with
  | zero => simp [rise]
  | succ m ih =>
    rw [rise_front,rise]
    have he : -x-((m+1 : Nat):Int)+1+1 = -x-(m:Int)+1 := by omega
    rw [he,ih]
    have he' : -x-((m+1 : Nat):Int)+1 = -(x+(m:Int)) := by omega
    rw [he',Int.pow_succ]
    grind

theorem source_reflection (t : Nat) (n k : Int) :
    sourceEq t n k ↔ sourceEq t (-k-1) (-n-1) := by
  unfold sourceEq
  have h1 : -k-1-(t:Int)+1 = -(k+1)-(t:Int)+1 := by omega
  have h2 : -n-1+1 = -(n-(t:Int)+1)-(t:Int)+1 := by omega
  have h3 : -k-1-(-n-1)-2*(t:Int)+1 = n-k-2*(t:Int)+1 := by omega
  rw [h1,h2,h3,rise_reverse,rise_reverse]
  have h4 : (-1:Int)^t * (-1:Int)^t=1 := by
    clear h1 h2 h3
    induction t with
    | zero => decide
    | succ t ih => rw [Int.pow_succ]; calc
      (-1:Int)^t * -1 * ((-1:Int)^t * -1) = (-1:Int)^t * (-1:Int)^t := by grind
      _ = 1 := ih
  have h5 : ((-1:Int)^t * rise (k+1) t) * ((-1:Int)^t * rise (n-(t:Int)+1) t)
      = rise (n-(t:Int)+1) t*rise (k+1) t := by
    calc
      _ = ((-1:Int)^t * (-1:Int)^t)*(rise (n-(t:Int)+1) t*rise (k+1) t) := by grind
      _ = _ := by rw [h4,Int.one_mul]
  rw [h5]

#print axioms rise_reverse_abs
#print axioms pair_compare
#print axioms degenerate_locus
#print axioms nondegenerate_sectors
#print axioms source_reflection
end JenkinsSectors11
