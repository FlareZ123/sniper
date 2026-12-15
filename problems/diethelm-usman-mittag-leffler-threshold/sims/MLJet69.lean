import MLPoly69
import CDHSlope69
namespace MLJet69
open MLPoly69 CDH69
set_option maxHeartbeats 0
set_option maxRecDepth 10000

structure J where
  v : Int
  w : Int
  u : Int
  b : Int
  scale : Int

def step (m r s a : Int) (j : J) : J :=
  ⟨a*s*j.scale+m*j.v, r*j.v+m*j.w, r*j.w+m*j.u,
    iabs (r*j.u)+(iabs m+iabs r)*j.b, s*j.scale⟩

def jet (p : List Int) (m r s : Int) : J := p.reverse.foldl (fun j a => step m r s a j) ⟨0,0,0,0,1⟩

theorem jet_cons (a : Int) (p : List Int) (m r s : Int) :
  jet (a::p) m r s = step m r s a (jet p m r s) := by
  simp [jet,List.reverse_cons,List.foldl_append]

theorem scale_correct (p : List Int) (m r s : Int) : (jet p m r s).scale = s^p.length := by
  induction p with
  | nil => simp [jet]
  | cons a p ih => rw [jet_cons]; simp [step,ih,Int.pow_succ,Int.mul_comm]

theorem iabs_nonneg (a : Int) : 0 ≤ iabs a := by unfold iabs; split <;> omega

theorem jet_bound_nonneg (p : List Int) (m r s : Int) : 0 ≤ (jet p m r s).b := by
  induction p with
  | nil => simp [jet]
  | cons a p ih =>
    rw [jet_cons]; simp only [step]
    have h := iabs_nonneg (r*(jet p m r s).u)
    have h2 := Int.mul_nonneg (Int.add_nonneg (iabs_nonneg m) (iabs_nonneg r)) ih
    omega

theorem rat_abs_int (a : Int) : -(iabs a : Rat) ≤ (a : Rat) ∧ (a : Rat) ≤ (iabs a : Rat) := by
  have h := iabs_bounds a
  exact ⟨by rw [← Rat.intCast_neg]; exact Rat.intCast_le_intCast.mpr h.1, Rat.intCast_le_intCast.mpr h.2⟩

theorem symprod (a b M B : Rat) (ha : -M ≤ a ∧ a ≤ M) (hb : -B ≤ b ∧ b ≤ B)
    (hM : 0 ≤ M) (_hB : 0 ≤ B) : -(M*B) ≤ a*b ∧ a*b ≤ M*B := by
  rcases mul_interval (-M) a M b ha.1 ha.2 with h|h
  · have hb1 := Rat.mul_le_mul_of_nonneg_left hb.1 hM
    have hb2 := Rat.mul_le_mul_of_nonneg_left hb.2 hM
    grind
  · have hb1 := Rat.mul_le_mul_of_nonneg_left hb.1 hM
    have hb2 := Rat.mul_le_mul_of_nonneg_left hb.2 hM
    grind

def val (j : J) (z : Rat) : Rat := (j.v : Rat)+(j.w : Rat)*z+(j.u : Rat)*z*z

theorem jet_sound (p : List Int) (m r s : Int) (z : Rat) (hz : -1 ≤ z) (hz' : z ≤ 1) (hs : (s : Rat) ≠ 0) :
  let j := jet p m r s;
  let e := (s : Rat)^p.length * eval p (((m : Rat)+(r : Rat)*z)/(s : Rat)) - val j z;
  -(j.b : Rat) ≤ e ∧ e ≤ (j.b : Rat) := by
  induction p with
  | nil => simp [jet,eval,val] <;> grind
  | cons a p ih =>
    dsimp at ih ⊢
    rw [jet_cons]
    simp only [step,val,eval,Rat.intCast_add,Rat.intCast_mul,Rat.pow_succ]
    rw [scale_correct]
    simp only [Rat.intCast_pow]
    have hdiv := Rat.div_mul_cancel (a := (m : Rat)+(r : Rat)*z) hs
    let j := jet p m r s
    let e := (s : Rat)^p.length*eval p (((m : Rat)+(r : Rat)*z)/(s : Rat)) - val j z;
    have hE : -(j.b : Rat) ≤ e ∧ e ≤ (j.b : Rat) := ih
    have h1 := rat_abs_int m
    have h2 := rat_abs_int r
    have hr := mul_unit_bound z (r : Rat) (iabs r : Rat) hz hz' h2.1 h2.2
    have hb0 : (0 : Rat) ≤ (j.b : Rat) := Rat.intCast_le_intCast.mpr (jet_bound_nonneg p m r s)
    have hm0 : (0 : Rat) ≤ (iabs m : Rat) := Rat.intCast_le_intCast.mpr (iabs_nonneg m)
    have hr0 : (0 : Rat) ≤ (iabs r : Rat) := Rat.intCast_le_intCast.mpr (iabs_nonneg r)
    have hh : -((iabs m : Rat)+(iabs r : Rat)) ≤ (m : Rat)+(r : Rat)*z ∧ (m : Rat)+(r : Rat)*z ≤ (iabs m : Rat)+(iabs r : Rat) := by grind
    have hprod := symprod ((m : Rat)+(r : Rat)*z) e ((iabs m : Rat)+(iabs r : Rat)) (j.b : Rat) hh hE (by grind) hb0
    have hu := rat_abs_int (r*j.u)
    have hz1 := mul_unit_bound z ((r*j.u : Int) : Rat) (iabs (r*j.u) : Rat) hz hz' hu.1 hu.2
    have hz2 := mul_unit_bound z (z*((r*j.u : Int) : Rat)) (iabs (r*j.u) : Rat) hz hz' hz1.1 hz1.2
    have hz3 := mul_unit_bound z (z*(z*((r*j.u : Int) : Rat))) (iabs (r*j.u) : Rat) hz hz' hz2.1 hz2.2
    simp only [Rat.intCast_mul] at hz3
    have eq1 : (s : Rat)^p.length*(s : Rat)*
        ((a : Rat)+(((m : Rat)+(r : Rat)*z)/(s : Rat))*eval p (((m : Rat)+(r : Rat)*z)/(s : Rat))) =
        (a : Rat)*(s : Rat)*(s : Rat)^p.length+((m : Rat)+(r : Rat)*z)*((s : Rat)^p.length*eval p (((m : Rat)+(r : Rat)*z)/(s : Rat))) := by
      calc
        _ = (a : Rat)*(s : Rat)*(s : Rat)^p.length+
          ((((m : Rat)+(r : Rat)*z)/(s : Rat))*(s : Rat))*((s : Rat)^p.length*eval p (((m : Rat)+(r : Rat)*z)/(s : Rat))) := by grind
        _ = _ := by rw [hdiv]
    rw [eq1]
    dsimp [e,j,val] at hprod
    dsimp [j] at hz3
    have heq : ((m : Rat)+(r : Rat)*z)*((s : Rat)^p.length*eval p (((m : Rat)+(r : Rat)*z)/(s : Rat))) -
      ((m : Rat)*(j.v : Rat)+((r : Rat)*(j.v : Rat)+(m : Rat)*(j.w : Rat))*z+((r : Rat)*(j.w : Rat)+(m : Rat)*(j.u : Rat))*z*z) =
      ((m : Rat)+(r : Rat)*z)*e + z*(z*(z*((r : Rat)*(j.u : Rat)))) := by
      dsimp [e,val]; grind
    dsimp [e,j,val] at heq
    grind

def lowerJet (j : J) : Int := j.v - iabs j.w + min 0 j.u - j.b

theorem lowerJet_sound (p : List Int) (m r s : Int) (z : Rat) (hz : -1 ≤ z) (hz' : z ≤ 1) (hs : (s : Rat) ≠ 0) :
  (lowerJet (jet p m r s) : Rat) ≤ (s : Rat)^p.length*eval p (((m : Rat)+(r : Rat)*z)/(s : Rat)) := by
  have h := (jet_sound p m r s z hz hz' hs).1
  let j := jet p m r s
  have hw := rat_abs_int j.w
  have hw1 := mul_unit_bound z (j.w : Rat) (iabs j.w : Rat) hz hz' hw.1 hw.2
  have hz0 : 0 ≤ z*z := by
    rcases (Rat.le_total : (0 : Rat) ≤ z ∨ z ≤ 0) with h0|h0
    · exact Rat.mul_nonneg h0 h0
    · have h1 : 0 ≤ -z := by grind
      have hm := Rat.mul_nonneg h1 h1
      grind
  have hz2 : z*z ≤ 1 := (mul_unit_bound z z 1 hz hz' hz hz').2
  have hu : (min 0 j.u : Int) = if j.u ≤ 0 then j.u else 0 := by split <;> omega
  change (lowerJet j : Rat) ≤ _
  unfold lowerJet
  rw [hu]
  simp only [Rat.intCast_add,Rat.intCast_sub]
  dsimp [val] at h
  by_cases hu0 : j.u ≤ 0
  · simp [hu0]
    have huc : (j.u : Rat) ≤ 0 := Rat.intCast_le_intCast.mpr hu0
    have hmu := Rat.mul_le_mul_of_nonneg_left hz2 (by grind : 0 ≤ -(j.u : Rat))
    dsimp [j] at hw1 hmu
    grind
  · simp [hu0]
    have hucI : 0 ≤ j.u := by omega
    have huc : 0 ≤ (j.u : Rat) := Rat.intCast_le_intCast.mpr hucI
    have hmu := Rat.mul_nonneg huc hz0
    dsimp [j] at hw1 hmu
    grind

theorem positive_leaf (p : List Int) (m r s : Int) (hs : 0 < s) (hr : 0 < r)
    (hc : 0 < lowerJet (jet p m r s)) (x : Rat)
    (hx : ((m-r : Int) : Rat)/(s : Rat) ≤ x)
    (hx' : x ≤ ((m+r : Int) : Rat)/(s : Rat)) : 0 < eval p x := by
  have hs0 : (0 : Rat) < (s : Rat) := Rat.intCast_lt_intCast.mpr hs
  have hr0 : (0 : Rat) < (r : Rat) := Rat.intCast_lt_intCast.mpr hr
  have hsne : (s : Rat) ≠ 0 := by grind
  have hrne : (r : Rat) ≠ 0 := by grind
  let z := ((s : Rat)*x-(m : Rat))/(r : Rat)
  have hl := Rat.mul_le_mul_of_nonneg_right hx (Rat.le_of_lt hs0)
  have hu := Rat.mul_le_mul_of_nonneg_right hx' (Rat.le_of_lt hs0)
  rw [Rat.div_mul_cancel hsne] at hl hu
  simp only [Rat.intCast_sub,Rat.intCast_add] at hl hu
  have hzdiv := Rat.div_mul_cancel (a := (s : Rat)*x-(m : Rat)) hrne
  have hz : -1 ≤ z := by
    apply Rat.le_of_mul_le_mul_right (c := (r : Rat)) _ hr0
    dsimp [z]; rw [hzdiv]; grind
  have hz' : z ≤ 1 := by
    apply Rat.le_of_mul_le_mul_right (c := (r : Rat)) _ hr0
    dsimp [z]; rw [hzdiv]; grind
  have he : (((m : Rat)+(r : Rat)*z)/(s : Rat)) = x := by
    have heq : (((m : Rat)+(r : Rat)*z)/(s : Rat))*(s : Rat) = x*(s : Rat) := by
      rw [Rat.div_mul_cancel hsne]
      dsimp [z]
      grind
    have hle := Rat.le_of_mul_le_mul_right (c := (s : Rat)) (a := (((m : Rat)+(r : Rat)*z)/(s : Rat))) (b := x) (by rw [heq]; exact Rat.le_refl) hs0
    have hge := Rat.le_of_mul_le_mul_right (c := (s : Rat)) (a := x) (b := (((m : Rat)+(r : Rat)*z)/(s : Rat))) (by rw [heq]; exact Rat.le_refl) hs0
    grind
  have hh := lowerJet_sound p m r s z hz hz' hsne
  rw [he] at hh
  have hp : (0 : Rat) < (lowerJet (jet p m r s) : Rat) := Rat.intCast_lt_intCast.mpr hc
  have hpow : 0 < (s : Rat)^p.length := Rat.pow_pos hs0
  exact Rat.lt_of_mul_lt_mul_left (c := (s : Rat)^p.length) (a := 0) (b := eval p x) (by rw [Rat.mul_zero]; exact lt_le hp hh) (Rat.le_of_lt hpow)

#print axioms jet_sound
#print axioms positive_leaf
end MLJet69
