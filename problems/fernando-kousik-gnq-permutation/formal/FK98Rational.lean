import Std
open Lean.Grind
namespace FK98Rational
variable {F : Type} [Field F] [IsCharP F 2]
set_option maxHeartbeats 0
set_option maxRecDepth 10000

theorem cancel_right {a b d : F} (hd : d≠0) (h : a*d=b*d) : a=b := by
  have hh := congrArg (fun x => x*d⁻¹) h
  simpa [Semiring.mul_assoc, Field.mul_inv_cancel hd, Semiring.mul_one] using hh

theorem div_eq_of_cross {a b c d : F} (hb : b≠0) (hd : d≠0) (h : a*d=c*b) : a/b=c/d := by
  rw [Field.div_eq_mul_inv,Field.div_eq_mul_inv]
  have he := congrArg (fun x => x*b⁻¹*d⁻¹) h
  calc
    a*b⁻¹ = (a*d)*b⁻¹*d⁻¹ := by
      calc
        _ = (a*b⁻¹)*(d*d⁻¹) := by rw [Field.mul_inv_cancel hd,Semiring.mul_one]
        _ = _ := by grind
    _ = (c*b)*b⁻¹*d⁻¹ := he
    _ = c*d⁻¹ := by rw [Semiring.mul_assoc c b b⁻¹,Field.mul_inv_cancel hb,Semiring.mul_one]

def B (p r : F) : F := r+r/p+(p+1)/r
def t (p r : F) : F := B p r+B (p+1) (r+1)

theorem trace_factor (p r : F) (hp : p≠0) (hr : r≠0) (hp1 : p+1≠0) (hr1 : r+1≠0) :
    t p r * (p*r*(p+1)*(r+1)) = (p+r^2)*(p^2+r+1) := by
  unfold t B; grind

theorem B_factor (p r : F) (hp : p≠0) (hr : r≠0) :
    B p r * (p*r)=(p+r^2)*(p+1) := by
  unfold B; grind

theorem normalized (p r : F) (hp : p≠0) (hr : r≠0) (hp1 : p+1≠0) (hr1 : r+1≠0)
    (ha : p+r^2≠0) (hb : p^2+r+1≠0) :
    B p r / t p r = ((p+1)^2*(r+1))/(p^2+r+1) := by
  have h := trace_factor p r hp hr hp1 hr1
  have hB := B_factor p r hp hr
  have ht : t p r≠0 := by grind
  have h1 : B p r * (p^2+r+1) * (p*r*(p+1)*(r+1)) =
      t p r * ((p+1)^2*(r+1)) * (p*r*(p+1)*(r+1)) := by
    calc
      _ = (B p r * (p*r)) * ((p^2+r+1)*(p+1)*(r+1)) := by grind
      _ = (p+r^2)*(p+1)*((p^2+r+1)*(p+1)*(r+1)) := by rw [hB]
      _ = ((p+r^2)*(p^2+r+1))*((p+1)^2*(r+1)) := by grind
      _ = (t p r * (p*r*(p+1)*(r+1)))*((p+1)^2*(r+1)) := by rw [h]
      _ = _ := by grind
  have hk : p*r*(p+1)*(r+1)≠0 := by grind
  have h2 := cancel_right hk h1
  exact div_eq_of_cross ht hb (by rw [h2]; grind)

theorem norm_ratio (p r : F) (hp : p≠0) (hr : r≠0) (hp1 : p+1≠0) (hr1 : r+1≠0)
    (ha : p+r^2≠0) (hb : p^2+r+1≠0) :
    let P := B p r / t p r
    P/(P+1)=((p+1)/p)^2*((r+1)/r) := by
  dsimp; rw [normalized p r hp hr hp1 hr1 ha hb]
  let D := p^2+r+1
  let N := (p+1)^2*(r+1)
  change (N/D)/(N/D+1)=((p+1)/p)^2*((r+1)/r)
  have hN : N+D=p^2*r := by dsimp [N,D]; grind
  have hD : D≠0 := hb
  rw [Field.div_add hD,Semiring.mul_one,hN,Field.div_div_right]
  have hp2 : p^2*r≠0 := by grind
  have hpa : ((p+1)/p)*p=p+1 := Field.div_mul_cancel hp
  have hra : ((r+1)/r)*r=r+1 := Field.div_mul_cancel hr
  have hp3 : ((p+1)/p)^2*((r+1)/r)*(p^2*r)=N := by
    calc
      _ = (((p+1)/p)*p)^2*(((r+1)/r)*r) := by grind
      _ = N := by rw [hpa,hra]
  rw [Field.div_mul_cancel hD] -- inspect goal if needed
  apply cancel_right hp2
  rw [Field.div_mul_cancel hp2,hp3]

theorem order_five_factor (p r : F) (hp : p≠0) (hr : r≠0) (hp1 : p+1≠0) (hr1 : r+1≠0) :
    p^2+r+1=0 ↔ (p/(p+1))^2*(r/(r+1))=1 := by
  constructor <;> intro h <;> grind

theorem trace_zero_bound (q : Nat) (hq : 8≤q) : (q-1)*(q-4)<q*q := by
  have h1 : q-1<q := by omega
  have h2 : q-4≤q := by omega
  exact Nat.lt_of_le_of_lt (Nat.mul_le_mul_left (q-1) h2) (Nat.mul_lt_mul_of_pos_right h1 (by omega : 0<q))

#print axioms trace_factor
#print axioms B_factor
#print axioms normalized
#print axioms norm_ratio
#print axioms order_five_factor
#print axioms trace_zero_bound
end FK98Rational
