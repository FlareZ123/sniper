import Std
namespace Competing109

/-- The unique parity class making the three cube-root values constant in
one triangular cell, after the exact floor and residue reductions. -/
theorem constantParity (i j tau s a b : Nat) :
    let A := (a+i)%2
    let B := (b+j)%2
    let C := (a+b+s+i+j+tau)%2
    (A=B ∧ A=C) ↔
      a%2=(i+s+tau)%2 ∧ b%2=(j+s+tau)%2 := by
  dsimp
  omega

/-- Exact residue/floor reduction of the third member of a cube-root orbit. -/
theorem thirdParity (p x y z s i j tau fz : Nat)
    (hp:p%2=1) (hz:x+y+z=(s+1)*p)
    (hf:fz+i+j+tau+1=16*(s+1)) :
    (z+fz)%2=(x+y+s+i+j+tau)%2 := by
  have hsp : ((s+1)*p)%2=(s+1)%2 := by
    rw [Nat.mul_mod, hp, Nat.mul_one, Nat.mod_mod]
  omega

def Q (x y : Int) := x*x+x*y+y*y

theorem rotateNorm (x y : Int) : Q (-y) (x+y)=Q x y := by
  simp [Q, Int.mul_add, Int.mul_neg, Int.mul_comm]
  omega

theorem rotateDet (x y : Int) : x*(x+y)-y*(-y)=Q x y := by
  simp [Q,Int.mul_add,Int.mul_neg]

theorem rotateLinear (x y u v : Int) :
    Q (u*x-v*y) (u*y+v*(x+y)) = (u*u+u*v+v*v)*Q x y := by
  simp only [Q,Int.sub_mul,Int.mul_sub,Int.add_mul,Int.mul_add]
  grind [Int.mul_comm,Int.mul_assoc,Int.mul_left_comm]

theorem smallQuad (t : Int) (ht1 : -128≤t) (ht2:t≤128) :
    0<t*t+15*t+225 ∧ t*t+15*t+225≤18529 := by
  have h1 : 0 ≤ (2*t+15)*(2*t+15) := by
    by_cases h : 0 <= 2*t+15
    · exact Int.mul_nonneg h h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  have he : (2*t+15)*(2*t+15)=4*(t*t)+60*t+225 := by
    simp only [Int.add_mul,Int.mul_add]
    grind [Int.mul_assoc,Int.mul_comm,Int.mul_left_comm]
  rw [he] at h1
  have h2 : 0≤(128-t)*(128+t) := Int.mul_nonneg (by omega) (by omega)
  have he2 : (128-t)*(128+t)=16384-t*t := by
    simp only [Int.sub_mul,Int.mul_add]
    grind [Int.mul_comm]
  rw [he2] at h2
  omega

theorem nondiv (p t : Int) (hp : 18529<p) (ht1 : -128≤t) (ht2:t≤128) :
    ¬ p ∣ t*t+15*t+225 := by
  intro h
  obtain ⟨k,hk⟩:=h
  have hq:=smallQuad t ht1 ht2
  have hkpos:0<k := by
    by_cases h : 0 < k
    · exact h
    · have hh:p*k≤0:=Int.mul_nonpos_of_nonneg_of_nonpos (by omega) (by omega)
      omega
  have hle:p≤p*k:=by
    calc
      p=p*1:=by simp
      _≤p*k:=Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
  omega

#print axioms constantParity
#print axioms thirdParity
#print axioms rotateNorm
#print axioms rotateDet
#print axioms rotateLinear
#print axioms smallQuad
#print axioms nondiv
end Competing109
