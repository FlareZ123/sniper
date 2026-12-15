import Std
namespace NearbyCaps104

theorem nested_ratio_identity (r m d n z z0 E F : Int)
    (hE : E = r*(z*z-z0*z0)-6*d*n*n)
    (hF : F = r*z0*z0-(r+6*m)*n*n) :
    r*((r+6*m)*z*z-(r+6*m+6*d)*z0*z0) = (r+6*m)*E-6*d*F := by
  grind

theorem squareclass_gap_bound (d u v k : Nat) (hd : 0 < d)
    (hu : 0 < u) (huv : u < v)
    (he : d*v*v = d*u*u+6*k) : d*u*u < 9*k*k := by
  have hv : v-u+u=v := Nat.sub_add_cancel (Nat.le_of_lt huv)
  have hf : d*((v-u)*(v+u))=6*k := by grind
  have hp : 1 <= v-u := by omega
  have hm : v+u <= (v-u)*(v+u) := by
    simpa using Nat.mul_le_mul_right (v+u) hp
  have hdm := Nat.mul_le_mul_left d hm
  have hlt : 2*u < v+u := by omega
  have hdl : d*(2*u)<d*(v+u) := Nat.mul_lt_mul_of_pos_left hlt hd
  have hdu : 2*d*u < 6*k := by grind
  have hdu' : d*u < 3*k := by
    rw [Nat.mul_assoc] at hdu
    omega
  have hd1 : 1 <= d := hd
  have hu_le : u <= d*u := by simpa using Nat.mul_le_mul_right u hd1
  have h1 : d*u*u <= (d*u)*(d*u) := Nat.mul_le_mul_left (d*u) hu_le
  have h2a : (d*u)*(d*u) < (3*k)*(d*u) := Nat.mul_lt_mul_of_pos_right hdu' (Nat.mul_pos hd hu)
  have h2b : (3*k)*(d*u) <= (3*k)*(3*k) := Nat.mul_le_mul_left _ (Nat.le_of_lt hdu')
  have hh := Nat.lt_of_le_of_lt h1 (Nat.lt_of_lt_of_le h2a h2b)
  grind

theorem bennett_power_gate (N Delta : Nat) (h : 1000*Delta^12 <= N) :
    10^5*33^6*Delta^48 <= 17^5*N^4 := by
  have h4 : (1000*Delta^12)^4 <= N^4 := Nat.pow_le_pow_left h 4
  have he : (1000*Delta^12)^4 = 1000^4*Delta^48 := by
    rw [Nat.mul_pow, ← Nat.pow_mul]
  have hc : 10^5*33^6 <= 17^5*1000^4 := by decide
  calc
    10^5*33^6*Delta^48 <= (17^5*1000^4)*Delta^48 := Nat.mul_le_mul_right _ hc
    _ = 17^5*(1000*Delta^12)^4 := by rw [he, Nat.mul_assoc]
    _ <= 17^5*N^4 := Nat.mul_le_mul_left _ h4

theorem general_high_identity (k w z a E q j b : Int)
    (hE : E = 6*k*z*z-a*w*(2*z-w))
    (hq : q = a-3*k) (hj : j = (2*a-3*k)*w-6*k*z)
    (hb : b = 9*k*k*w-2*q*j) : w*b+j*j = 6*k*E := by
  grind

theorem general_high_congruence (k w q j b : Int)
    (hb : b = 9*k*k*w-2*q*j) : 2*j ∣ 9*k*k*w-b := by
  refine ⟨q, ?_⟩
  grind

theorem general_mean_scale (r k n z v g n0 z0 v0 : Int)
    (hn : n=g*n0) (hz : z=g*z0) (hv : v=g*v0) :
    r*(z*z-v*v)-6*k*n*n = g*g*(r*(z0*z0-v0*v0)-6*k*n0*n0) := by
  grind

theorem general_cap_scale (k m n z v g n0 z0 v0 : Int)
    (hn : n=g*n0) (hz : z=g*z0) (hv : v=g*v0) :
    k*(z*z-n*n)-m*(z*z-v*v) =
      g*g*(k*(z0*z0-n0*n0)-m*(z0*z0-v0*v0)) := by
  grind

theorem adjacent_critical (a k1 k2 z0 z w1 w2 : Int)
    (hz : z=z0-w1) (h1 : 6*k1*z0=(2*a-3*k1)*w1)
    (h2 : 6*k2*z=(2*(a-6*k1)-3*k2)*w2) :
    (2*a-9*k1)*w1*k2=(2*a-12*k1-3*k2)*w2*k1 := by
  have h3 : 6*k1*z=(2*a-9*k1)*w1 := by grind
  have h4 := congrArg (fun x : Int => x*k2) h3
  have h5 := congrArg (fun x : Int => x*k1) h2
  grind

#print axioms nested_ratio_identity
#print axioms squareclass_gap_bound
#print axioms bennett_power_gate
#print axioms general_high_identity
#print axioms general_high_congruence
#print axioms general_mean_scale
#print axioms general_cap_scale
#print axioms adjacent_critical
end NearbyCaps104
