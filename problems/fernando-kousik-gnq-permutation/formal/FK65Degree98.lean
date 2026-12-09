import Std
open Lean.Grind
namespace FK65Degree98
set_option maxHeartbeats 0
set_option maxRecDepth 10000

-- No nontrivial product of positive degrees 1 mod q can equal the degree of h.
theorem no_degree_factor (q a b : Nat) (hq : 4 ≤ q) (ha : 1 ≤ a) (hb : 1 ≤ b) :
    (1+q*a)*(1+q*b) ≠ 1+q*(q-1)^2 := by
  intro h
  have h1 : q*(a+b+q*a*b) = q*(q-1)^2 := by grind
  have hh : a+b+q*a*b=(q-1)^2 := Nat.eq_of_mul_eq_mul_left (by omega) h1
  have h2 : q*(a*b) ≤ (q-1)^2 := by grind
  have h3 : (q-1)^2 < q*(q-1) := by
    rw [Nat.pow_two]
    exact Nat.mul_lt_mul_of_pos_right (by omega) (by omega)
  have h4 : a*b < q-1 := Nat.lt_of_mul_lt_mul_left (Nat.lt_of_le_of_lt h2 h3)
  have h5 : a+b ≤ a*b+1 := by
    obtain ⟨a0, rfl⟩ := Nat.exists_eq_add_of_le ha
    obtain ⟨b0, rfl⟩ := Nat.exists_eq_add_of_le hb
    have he : (1+a0)*(1+b0)+1=(1+a0)+(1+b0)+a0*b0 := by grind
    omega
  have h6 : a+b < q := by omega
  have h7 : (a+b+q*a*b) % q = 1 := by
    rw [hh]
    have he : (q-1)^2 = q*(q-2)+1 := by
      obtain ⟨r, hr⟩ := Nat.exists_eq_add_of_le' (show 2≤q by omega)
      rw [hr,show r+2-1=r+1 by omega,Nat.add_sub_cancel]
      grind
    rw [he,Nat.add_comm,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt (by omega : 1<q)]
  have he : (a+b+q*a*b)%q=(a+b)%q := by
    rw [show q*a*b=q*(a*b) by grind,Nat.add_mul_mod_self_left]
  rw [he,Nat.mod_eq_of_lt h6] at h7
  omega

-- A strict genus bound used in the Hasse-Weil cutoff.
def R (q : Nat) := (q-1)^2
def d (q : Nat) := q*q*R q
def twiceGenusBound (q : Nat) := q*q*R q*(q*R q+2*q-5)+2

theorem bound (q : Nat) (hq : 4 ≤ q) : twiceGenusBound q < q^7 := by
  have hr : R q < q*(q-1) := by
    unfold R; rw [Nat.pow_two]
    exact Nat.mul_lt_mul_of_pos_right (by omega) (by omega)
  have he : q*(q-1)+q=q*q := by
    rw [Nat.mul_sub_left_distrib,Nat.mul_one]
    have hp : q≤q*q := by
      have := Nat.mul_le_mul_left q (show 1≤q by omega)
      simpa using this
    omega
  have hRle : R q < q*q := by omega
  have hr2 : R q+q≤q*q := by omega
  have hp := Nat.mul_le_mul_left q hr2
  have hp2 : q*R q+q*q≤q^3 := by
    rw [Nat.mul_add] at hp
    simpa [Nat.pow_succ,Nat.mul_assoc] using hp
  have hpos : 2*q≤q*q := Nat.mul_le_mul_right q (by omega)
  have hinner : q*R q+2*q-5 < q^3 := by
    have hpow : 0<q^3 := Nat.pow_pos (by omega)
    omega
  have hinnerle : q*R q+2*q-5 ≤ q^3-1 := by omega
  have hmul := Nat.mul_le_mul_left (q*q*R q) hinnerle
  have hmul2 := Nat.mul_le_mul_right (q^3-1) (show q*q*R q≤q^4 by
    have := Nat.mul_le_mul_left (q*q) (Nat.le_of_lt hRle)
    grind)
  have hlt : q^4*(q^3-1)+2 < q^7 := by
    have hp : q^4>2 := by
      have := Nat.pow_le_pow_left (show 2≤q by omega) 4
      omega
    have he : q^4*(q^3-1)+q^4=q^7 := by
      have hp3 : 1≤q^3 := Nat.pow_pos (by omega)
      have he := congrArg (fun a : Nat => q^4*a) (Nat.sub_add_cancel hp3)
      simpa [Nat.mul_add,Nat.mul_one,←Nat.pow_add] using he
    omega
  unfold twiceGenusBound
  omega

-- One trace constraint for even extension degrees.
def oneTraceBound (q : Nat) := q*R q*(q*R q+q-4)+2

theorem one_trace_bound (q : Nat) (hq : 4 ≤ q) : oneTraceBound q < q^6 := by
  have hr : R q < q*(q-1) := by
    unfold R; rw [Nat.pow_two]
    exact Nat.mul_lt_mul_of_pos_right (by omega) (by omega)
  have he : q*(q-1)+q=q*q := by
    rw [Nat.mul_sub_left_distrib,Nat.mul_one]
    have hp : q≤q*q := by
      have := Nat.mul_le_mul_left q (show 1≤q by omega)
      simpa using this
    omega
  have hr2 : R q+q≤q*q := by omega
  have hp := Nat.mul_le_mul_left q hr2
  have hp2 : q*R q+q*q≤q^3 := by
    rw [Nat.mul_add] at hp
    simpa [Nat.pow_succ,Nat.mul_assoc] using hp
  have hpos : q≤q*q := by
    have := Nat.mul_le_mul_left q (show 1≤q by omega)
    simpa using this
  have hpow : 0<q^3 := Nat.pow_pos (by omega)
  have ha : q*R q≤q^3-1 := by omega
  have hb : q*R q+q-4≤q^3-1 := by omega
  have hm := Nat.mul_le_mul ha hb
  have hbig : 3≤q^3 := by
    have := Nat.pow_le_pow_left (show 2≤q by omega) 3
    omega
  have hlt : (q^3-1)*(q^3-1)+2<q^6 := by
    have he : (q^3-1)*(q^3-1)+(q^3-1)+(q^3-1)+1=q^6 := by
      have h := Nat.sub_add_cancel (show 1≤q^3 by omega)
      calc
        _ = (q^3-1+1)*(q^3-1+1) := by grind
        _ = _ := by rw [h,←Nat.pow_add]
    omega
  unfold oneTraceBound
  omega

-- The expanded genus upper bounds, checked without truncated subtraction.
theorem double_genus_identity (q : Int) :
  let r := (q-1)^2
  (q*q*r-1)*(q*q*r-2)-q*q*r*(r-1)*q*(q-1)-q*q*r*(q-1)*(q-2)
     = q*q*r*(q*r+2*q-5)+2 := by grind

theorem single_genus_identity (q : Int) :
  let r := (q-1)^2
  q*((q*r-1)*(q*r-2)-r*(r-1)*q*(q-1)-r*(q-1)*(q-2)-2)+2*q*r*(q-1)+2
    = q*r*(q*r+q-4)+2 := by grind

#print axioms no_degree_factor
#print axioms bound
#print axioms one_trace_bound
#print axioms double_genus_identity
#print axioms single_genus_identity
end FK65Degree98
