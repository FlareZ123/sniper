import Std

def rep8 (a : Int) := 1+a+a^2+a^3+a^4+a^5+a^6+a^7
def off (a k : Int) := 1+a*(a-1)*k
def adj (a k : Int) := k*(a*k-1)
def mult (a k c : Int) := 1+(a-1)*(k-1+c*off a k)
def tail8 (q : Int) := 56+70*q+56*q^2+28*q^3+8*q^4+q^5
def p8 (q k c m : Int) :=
  (m+k^2)*(k-1+c)+8*c*k+q*((m+k^2)*c*k+8*c*k)+q^2*(m+k^2)*c*k

theorem rep8_expand (q : Int) : rep8 (q+1) = 8+28*q+q^2*tail8 q := by
  simp [rep8,tail8]
  grind

theorem mult_expand (q k c : Int) : mult (q+1) k c = 1+q*(k-1+c)+q^2*c*k+q^3*c*k := by
  simp [mult,off]
  grind

theorem first_m (q k c : Int)
    (he : rep8 (q+1) = adj (q+1) k * mult (q+1) k c) :
    q ∣ k^2-k-8 := by
  let u := k-1+c+q*c*k+q^2*c*k
  have hl : mult (q+1) k c = 1+q*u := by
    rw [mult_expand]; dsimp [u]; grind
  have hp : adj (q+1) k * mult (q+1) k c = k^2-k+q*(k^2+adj (q+1) k*u) := by
    rw [hl]; simp [adj]; grind
  refine ⟨28+q*tail8 q-k^2-adj (q+1) k*u, ?_⟩
  rw [rep8_expand,hp] at he
  grind

theorem pair_expand (q k c m : Int) (hm : k^2-k-8=q*m) :
    adj (q+1) k * mult (q+1) k c =
    8+q*(m+k^2+8*(k-1+c))+q^2*p8 q k c m := by
  have hd : adj (q+1) k = 8+q*(m+k^2) := by
    simp [adj]; grind
  rw [hd,mult_expand]
  simp [p8]
  grind

theorem second_j (q k c m : Int) (hq : q ≠ 0)
    (hm : k^2-k-8=q*m)
    (he : rep8 (q+1) = adj (q+1) k * mult (q+1) k c) :
    q ∣ m+9*k+8*c-28 := by
  rw [rep8_expand,pair_expand q k c m hm] at he
  have hz : q*(m+9*k+8*c-28-q*(tail8 q-p8 q k c m-m)) = 0 := by
    grind
  have hz' : m+9*k+8*c-28-q*(tail8 q-p8 q k c m-m)=0 := (Int.mul_eq_zero.mp hz).resolve_left hq
  refine ⟨tail8 q-p8 q k c m-m, ?_⟩
  omega

theorem mod_a_witness (a k c : Int)
    (he : rep8 a = adj a k * mult a k c) :
    a ∣ k*(k+c-2)-1 := by
  let u := k-1+c+(a-1)^2*c*k
  have hl : mult a k c = 2-k-c+a*u := by
    simp [mult,off,u]; grind
  have hr : rep8 a = 1+a*(1+a+a^2+a^3+a^4+a^5+a^6) := by
    simp [rep8]; grind
  have hp : adj a k * mult a k c = k*(k+c-2)+a*(k^2*(2-k-c)+adj a k*u) := by
    rw [hl]; simp [adj]; grind
  refine ⟨1+a+a^2+a^3+a^4+a^5+a^6-k^2*(2-k-c)-adj a k*u, ?_⟩
  rw [hr,hp] at he
  grind

theorem third_ell (a k c m j v : Int)
    (hm : k^2-k-8=(a-1)*m)
    (hj : m+9*k+8*c-28=(a-1)*j)
    (hv : k*(k+c-2)-1=a*v) :
    k*(m+j-11)-m+16 = a*(k*j-8*v-m) := by
  have hkj := congrArg (fun z : Int => k*z) hj
  grind

theorem p8_reduced (q k c m j : Int)
    (hm : k^2-k-8=q*m)
    (hj : m+9*k+8*c-28=q*j) :
    j+m+p8 q k c m =
    j+k*(m+8)+36*c-8*c^2+q*(m+c*j+m*(k-1+c)+(m+k^2)*c*k+8*c*k+q*(m+k^2)*c*k) := by
  simp [p8]
  have hmc := congrArg (fun z : Int => z*(k-1+c)) hm
  have hjc := congrArg (fun z : Int => c*z) hj
  grind

theorem fourth_h (q k c m j : Int)
    (hq : q ≠ 0)
    (hm : k^2-k-8=q*m)
    (hj : m+9*k+8*c-28=q*j)
    (he : rep8 (q+1) = adj (q+1) k * mult (q+1) k c) :
    q ∣ j+k*(m+8)+36*c-8*c^2-56 := by
  rw [rep8_expand,pair_expand q k c m hm] at he
  have hz : q^2*(tail8 q-(j+m+p8 q k c m))=0 := by grind
  have hq2 : q^2 ≠ 0 := by
    intro h
    have hz' : q*q=0 := by simpa [Int.pow_succ] using h
    rcases Int.mul_eq_zero.mp hz' with h0 | h0 <;> exact hq h0
  have ht : tail8 q = j+m+p8 q k c m := by
    have := (Int.mul_eq_zero.mp hz).resolve_left hq2
    omega
  rw [p8_reduced q k c m j hm hj] at ht
  refine ⟨70+56*q+28*q^2+8*q^3+q^4-(m+c*j+m*(k-1+c)+(m+k^2)*c*k+8*c*k+q*(m+k^2)*c*k), ?_⟩
  simp [tail8] at ht
  grind

theorem zero_j_reduction (a k c m ell h : Int)
    (hm : k^2-k-8=(a-1)*m)
    (hj : m+9*k+8*c-28=0)
    (hell : k*(m-11)-m+16=a*ell)
    (hh : k*(m+8)+36*c-8*c^2-56=(a-1)*h) :
    53*k+10*m-m^2-712-10*ell=(a-1)*(8*h+81*m+10*ell) := by
  have hj2 := congrArg (fun z : Int => z^2) hj
  grind

#print axioms rep8_expand
#print axioms first_m
#print axioms second_j
#print axioms mod_a_witness
#print axioms third_ell
#print axioms fourth_h
#print axioms zero_j_reduction
