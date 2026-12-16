import Std
namespace PairedRankFree25

def F (m : Nat) : Nat := 1 + (m+1)^2/4

theorem threshold (m : Nat) : (m+1)^2 < 4*F m := by unfold F; omega

theorem floor_lower (m : Nat) : m^2+2*m+4 <= 4*F m := by
  have t := threshold m
  have hp : (m*m)%4=0 ∨ (m*m)%4=1 := by
    have h : m%2=0 ∨ m%2=1 := by omega
    let k := m/2
    rcases h with h|h
    · have he : m=2*k := by dsimp [k]; omega
      rw [he]
      have hh : (2*k)*(2*k)=4*(k*k) := by rw [Nat.mul_mul_mul_comm]
      omega
    · have he : m=2*k+1 := by dsimp [k]; omega
      rw [he]
      simp only [Nat.add_mul,Nat.mul_add,Nat.one_mul,Nat.mul_one]
      have hh : (2*k)*(2*k)=4*(k*k) := by rw [Nat.mul_mul_mul_comm]
      omega
  -- (m+1)^2 < 4F already gives m^2+2m+2; divisibility
  -- and parity give the required m^2+2m+4.
  unfold F
  have h : m%2=0 ∨ m%2=1 := by omega
  let k := m/2
  rcases h with h|h
  · have he : m=2*k := by dsimp [k]; omega
    rw [he]
    simp only [Nat.pow_two,Nat.add_mul,Nat.mul_add,Nat.one_mul,Nat.mul_one]
    have hh : (2*k)*(2*k)=4*(k*k) := by rw [Nat.mul_mul_mul_comm]
    omega
  · have he : m=2*k+1 := by dsimp [k]; omega
    rw [he]
    simp only [Nat.pow_two,Nat.add_mul,Nat.mul_add,Nat.one_mul,Nat.mul_one]
    have hh : (2*k)*(2*k)=4*(k*k) := by rw [Nat.mul_mul_mul_comm]
    omega

theorem origin_third (a h : Nat) (hf : F a < h) : a^2+8*a <= 9*h := by
  have t := threshold a
  by_cases ha : a >= 3
  · have hm : 3*a <= a*a := Nat.mul_le_mul_right a ha
    simp only [Nat.pow_two,Nat.add_mul,Nat.mul_add,Nat.one_mul,Nat.mul_one] at t ⊢
    omega
  · have ha' : a=0 ∨ a=1 ∨ a=2 := by omega
    rcases ha' with rfl|rfl|rfl <;> simp [F] at * <;> omega

theorem phase1_mass (a h c u : Nat) (hc : 4*a+12 <= 3*h) (hf : F a < h)
    (hc4 : 4 <= c) (hu : u <= a+c) :
    2*u^2 <= 6*h+2*c^2+3*h*c := by
  have t := origin_third a h hf
  have g : 4*(3*h-4*a) <= c*(3*h-4*a) := Nat.mul_le_mul_right _ hc4
  have he : 3*h-4*a+4*a=3*h := by omega
  have ee : c*(3*h-4*a)+4*(c*a)=3*h*c := by
    calc
      c*(3*h-4*a)+4*(c*a)=c*(3*h-4*a)+c*(4*a) := by simp [Nat.mul_left_comm]
      _=c*(3*h) := by rw [← Nat.mul_add,he]
      _=3*h*c := Nat.mul_comm _ _
  have he2 : a*c=c*a := Nat.mul_comm _ _
  have hs : u*u <= (a+c)*(a+c) := Nat.mul_le_mul hu hu
  simp only [Nat.pow_two,Nat.add_mul,Nat.mul_add] at t hs ⊢
  omega

theorem phase1_tail (m M z : Nat) (hm : 44<=m) (hM : F (m-1)<M)
    (hz : (m-4)^2 <= 3*z) : 2*F m <= M+z := by
  have hF : 4*F m <= (m+1)^2+4 := by unfold F; omega
  have t := threshold (m-1)
  have he : m-1+1=m := by omega
  rw [he] at t
  have hsq : 44*m <= m*m := Nat.mul_le_mul_right m hm
  have hde : m-4+4=m := by omega
  have hh : (m-4)*(m-4)+8*m=m*m+16 := by
    have h1 := congrArg (fun x : Nat => x*x) hde
    simp only [Nat.add_mul,Nat.mul_add] at h1
    have h2 : (m-4)*4=4*(m-4) := Nat.mul_comm _ _
    omega
  simp only [Nat.pow_two,Nat.add_mul,Nat.mul_add,Nat.one_mul,Nat.mul_one] at hF t hz
  omega

-- Convexity of two square slots under a total and a lower bound.
theorem two_slot (s t x y : Nat) (hst : t<=s) (hs : s<=x)
    (hc : s+t<=x+y) : s^2+t^2 <= x^2+y^2 := by
  by_cases ht : t<=y
  · have h1 := Nat.mul_le_mul hs hs
    have h2 := Nat.mul_le_mul ht ht
    simp only [Nat.pow_two]
    omega
  · have hd : s+(t-y)<=x := by omega
    have hh : y+(t-y)=t := by omega
    have h1 := Nat.mul_le_mul hd hd
    have h2 : y*(t-y)<=s*(t-y) := Nat.mul_le_mul_right _ (by omega)
    have h3 := congrArg (fun u : Nat => u*u) hh
    simp only [Nat.add_mul,Nat.mul_add] at h1 h3
    have e1 : (t-y)*s=s*(t-y) := Nat.mul_comm _ _
    have e2 : (t-y)*y=y*(t-y) := Nat.mul_comm _ _
    simp only [Nat.pow_two]
    omega

-- Multiplying by sixteen eliminates the half-integer slot s=(m-a)/2-1.
theorem first_slot (m a h x s : Nat) (hx : m=a+x) (hs : s+4=2*x)
    (hh : 2*a+4<=h) (hf : F a<h) : 4*m^2 <= 16*h+s^2+2*h*s+8*a := by
  have f := floor_lower a
  have hh1 := Nat.mul_le_mul_right s hh
  have hh2 := congrArg (fun u : Nat => u*u) hs
  have hh3 := congrArg (fun u : Nat => a*u) hs
  rw [hx]
  simp only [Nat.pow_two,Nat.add_mul,Nat.mul_add] at f hh1 hh2 hh3 ⊢
  have e1 : a*x=x*a := Nat.mul_comm _ _
  have e2 : a*4=4*a := Nat.mul_comm _ _
  have e3 : a*2=2*a := Nat.mul_comm _ _
  have e4 : s*4=4*s := Nat.mul_comm _ _
  have e5 : x*2=2*x := Nat.mul_comm _ _
  have e6 : (2*x)*(2*x)=4*(x*x) := by rw [Nat.mul_mul_mul_comm]
  have e7 : (2*a)*s=2*(a*s) := Nat.mul_assoc _ _ _
  have e8 : a*(2*x)=2*(a*x) := by rw [Nat.mul_left_comm]
  have e9 : (2*h)*s=2*(h*s) := Nat.mul_assoc _ _ _
  omega

-- t is the fourfold second slot.  The proof is division-free.
theorem second_slot (m a t h : Nat) (hm : 80<=m) (ha : 5*a<=3*m)
    (ht : 3*m<=4*(t+a)) (hh : 2*a+4<=h) :
    16*(27*m+8*a) <= 16*t^2+32*h*t := by
  -- The desired inequality is t^2+2ht-8a >= 27m.
  -- Multiply by 16 and use 4t >= 3m-4a.
  have h0 : 4*a<=3*m := by omega
  have h1 : 3*m-4*a<=4*t := by omega
  have hsq := Nat.mul_le_mul h1 h1
  have h2 := Nat.mul_le_mul_right (16*a+32) h1
  have h3 := Nat.mul_le_mul_right t hh
  have he : 3*m-4*a+4*a=3*m := by omega
  have he2 := congrArg (fun u : Nat => u*u) he
  have he3 := congrArg (fun u : Nat => a*u) he
  have ha2 := Nat.mul_le_mul_right a ha
  have ha3 := Nat.mul_le_mul_right m ha
  have hm2 := Nat.mul_le_mul_right m hm
  simp only [Nat.add_mul,Nat.mul_add,Nat.pow_two] at hsq h2 h3 he2 he3 ha2 ha3 hm2 ⊢
  have e1 : (4*t)*(4*t)=16*(t*t) := by rw [Nat.mul_mul_mul_comm]
  have e2 : (3*m)*(3*m)=9*(m*m) := by rw [Nat.mul_mul_mul_comm]
  have e3 : (4*a)*(4*a)=16*(a*a) := by rw [Nat.mul_mul_mul_comm]
  have e4 : (3*m-4*a)*(4*a)=4*((3*m-4*a)*a) := by simp [Nat.mul_left_comm]
  have e5 : (4*a)*(3*m-4*a)=4*((3*m-4*a)*a) := by simp [Nat.mul_comm,Nat.mul_left_comm,Nat.mul_assoc]
  have e6 : a*(3*m-4*a)=(3*m-4*a)*a := Nat.mul_comm _ _
  have e7 : (4*a)*(16*a)=64*(a*a) := by rw [Nat.mul_mul_mul_comm]
  have e8 : a*m=m*a := Nat.mul_comm _ _
  have e9 : (3*m)*a=3*(m*a) := Nat.mul_assoc _ _ _
  have e10 : (5*a)*a=5*(a*a) := Nat.mul_assoc _ _ _
  have e11 : (3*m)*m=3*(m*m) := Nat.mul_assoc _ _ _
  have e12 : (5*a)*m=5*(a*m) := Nat.mul_assoc _ _ _
  have e13 : (4*t)*(16*a)=64*(t*a) := by rw [Nat.mul_mul_mul_comm]
  have e14 : (3*m-4*a)*(16*a)=16*((3*m-4*a)*a) := by rw [Nat.mul_left_comm]
  have e15 : (2*a)*t=2*(a*t) := Nat.mul_assoc _ _ _
  have e16 : (32*h)*t=32*(h*t) := Nat.mul_assoc _ _ _
  have e17 : a*(3*m)=3*(a*m) := by rw [Nat.mul_left_comm]
  have e18 : a*(4*a)=4*(a*a) := by rw [Nat.mul_left_comm]
  have e19 : (4*t)*32=128*t := by omega
  have e20 : (4*t)*a=4*(t*a) := Nat.mul_assoc _ _ _
  have e21 : t*a=a*t := Nat.mul_comm _ _
  omega

#print axioms floor_lower
#print axioms origin_third
#print axioms phase1_mass
#print axioms phase1_tail
#print axioms two_slot
#print axioms first_slot
#print axioms second_slot
end PairedRankFree25
