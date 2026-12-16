import Lean

namespace NormDefect89

-- The entries are (whether the prime divides the squarefree part, v_p(V)).
def factorWeight (x : Bool × Nat) : Nat :=
  if x.1 then 2*(x.2+1) else 2*x.2+1

def countR (l : List (Bool × Nat)) : Nat := (l.filter Prod.fst).length

def ramProd (l : List (Bool × Nat)) : Nat :=
  ((l.filter Prod.fst).map (fun x => x.2+1)).prod

def oddProd (l : List (Bool × Nat)) : Nat :=
  ((l.filter (fun x => !x.1)).map (fun x => 2*x.2+1)).prod

def weight (l : List (Bool × Nat)) : Nat := (l.map factorWeight).prod

theorem weight_decomp (l : List (Bool × Nat)) :
    weight l = 2^(countR l)*ramProd l*oddProd l := by
  induction l with
  | nil => decide
  | cons x xs ih =>
    rcases x with ⟨r,e⟩
    cases r <;>
      simp [weight, factorWeight, countR, ramProd, oddProd, Nat.pow_succ,
        List.prod_cons, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] at * <;>
      grind

theorem four_ramified_zero (l : List (Bool × Nat)) (h : 4 ≤ countR l) :
    weight l % 16 = 0 := by
  have he : countR l = 4+(countR l-4) := by omega
  rw [weight_decomp, he, Nat.pow_add]
  have h16 : 2^4 = 16 := by decide
  rw [h16, Nat.mul_assoc 16, Nat.mul_assoc 16]
  exact Nat.mul_mod_right 16 _

theorem oddProd_odd (l : List (Bool × Nat)) : oddProd l % 2 = 1 := by
  induction l with
  | nil => decide
  | cons x xs ih =>
    rcases x with ⟨r,e⟩
    cases r
    · simp [oddProd] at *
      rw [Nat.mul_mod, ih]
      omega
    · simpa [oddProd] using ih

theorem weight_append (l m : List (Bool × Nat)) :
    weight (l++m) = weight l * weight m := by
  simp [weight, List.prod_append]

def sign8 (e : Nat) : Nat := if e%2=0 then 1 else 7

def corr8 (e : Nat) : Nat := if e%4=1 ∨ e%4=2 then 5 else 1

theorem factor_unit8 (e : Nat) :
    (2*e+1)%8 = (sign8 e*corr8 e)%8 := by
  have h : e%4=0 ∨ e%4=1 ∨ e%4=2 ∨ e%4=3 := by omega
  rcases h with h | h | h | h <;>
    unfold sign8 corr8 <;> split <;> split <;> omega

theorem odd_square_weight_mod8 (es : List Nat) :
    (es.map (fun e => 2*e+1)).prod%8 =
      ((es.map sign8).prod*(es.map corr8).prod)%8 := by
  induction es with
  | nil => decide
  | cons e es ih =>
    simp only [List.map_cons,List.prod_cons]
    have he := factor_unit8 e
    have hr : sign8 e * (es.map sign8).prod * (corr8 e * (es.map corr8).prod) =
       (sign8 e*corr8 e)*((es.map sign8).prod*(es.map corr8).prod) := by
      simp [Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm]
    rw [hr, Nat.mul_mod (2*e+1), Nat.mul_mod (sign8 e*corr8 e), he, ih]

theorem one_prime_step (e a b : Int) (hb : b%2=1) :
    2*(e+1)*a*b - 2*(e+1)*a = 4*((e+1)*a*((b-1)/2)) := by
  have h : b=2*((b-1)/2)+1 := by omega
  grind

theorem eight_mul_mod16 (x : Int) : (8*x)%16 = if x%2=1 then 8 else 0 := by
  split <;> omega

theorem two_prime_step (e f a b : Int) (ha : a%2=1) (hb : b%2=1) :
    (4*(e+1)*(f+1)*a*b-4*(e+1)*(f+1)*a)%16 =
      if e%2=0 ∧ f%2=0 ∧ b%4=3 then 8 else 0 := by
  have h : b=2*((b-1)/2)+1 := by omega
  have he : 4*(e+1)*(f+1)*a*b-4*(e+1)*(f+1)*a =
      8*((e+1)*((f+1)*(a*((b-1)/2)))) := by grind
  rw [he,eight_mul_mod16]
  rw [Int.mul_emod (e+1), Int.mul_emod (f+1), Int.mul_emod a,ha]
  have h1 : (e+1)%2=if e%2=0 then 1 else 0 := by split <;> omega
  have h2 : (f+1)%2=if f%2=0 then 1 else 0 := by split <;> omega
  have h3 : ((b-1)/2)%2=if b%4=3 then 1 else 0 := by split <;> omega
  rw [h1,h2,h3]
  by_cases he' : e%2=0 <;> by_cases hf' : f%2=0 <;>
    by_cases hb' : b%4=3 <;> simp [he',hf',hb']

theorem three_prime_weight (e f g a : Int) (ha : a%2=1) :
    (8*(e+1)*(f+1)*(g+1)*a)%16 =
      if e%2=0 ∧ f%2=0 ∧ g%2=0 then 8 else 0 := by
  have he : 8*(e+1)*(f+1)*(g+1)*a = 8*((e+1)*((f+1)*((g+1)*a))) := by grind
  rw [he,eight_mul_mod16]
  rw [Int.mul_emod (e+1),Int.mul_emod (f+1),Int.mul_emod (g+1),ha]
  have h1 : (e+1)%2=if e%2=0 then 1 else 0 := by split <;> omega
  have h2 : (f+1)%2=if f%2=0 then 1 else 0 := by split <;> omega
  have h3 : (g+1)%2=if g%2=0 then 1 else 0 := by split <;> omega
  rw [h1,h2,h3]
  by_cases he' : e%2=0 <;> by_cases hf' : f%2=0 <;>
    by_cases hg' : g%2=0 <;> simp [he',hf',hg']

theorem three_prime_step (e f g a b : Int) (ha : a%2=1) (hb : b%2=1) :
    (8*(e+1)*(f+1)*(g+1)*a*b)%16 = (8*(e+1)*(f+1)*(g+1)*a)%16 := by
  have hab : (a*b)%2=1 := by rw [Int.mul_emod,ha,hb]; decide
  have he : 8*(e+1)*(f+1)*(g+1)*a*b = 8*(e+1)*(f+1)*(g+1)*(a*b) := by grind
  rw [he,three_prime_weight e f g (a*b) hab,three_prime_weight e f g a ha]

theorem new_split_norm (a b x y : Int) (h : (a*x*x-b*y*y)%2=0) :
    4*(((a*x*x-b*y*y)/2)^2+a*b*(x*y)^2) =
      (a*x*x+b*y*y)^2 := by
  have hd : 2*((a*x*x-b*y*y)/2)=a*x*x-b*y*y := by omega
  grind

theorem cube_imag_factor (d u v : Int) (h : d%3=0) :
    (3*u*u-d*v*v)*v = 3*v*(u*u-(d/3)*v*v) := by
  have hd : d=3*(d/3) := by omega
  grind

theorem cube_exception (d u v : Int) (_hd : d%3=0)
    (hu : u%3 ≠ 0) (hv : v%3 ≠ 0) :
    (u*u-(d/3)*v*v)%3=0 ↔ (d/3)%3=1 := by
  have hU : u*u%3=1 := by
    rw [Int.mul_emod]; have h : u%3=1 ∨ u%3=2 := by omega
    rcases h with h|h <;> rw [h] <;> decide
  have hV : v*v%3=1 := by
    rw [Int.mul_emod]; have h : v%3=1 ∨ v%3=2 := by omega
    rcases h with h|h <;> rw [h] <;> decide
  rw [Int.sub_emod, hU]
  have he : d/3*v*v=(d/3)*(v*v) := by grind
  rw [he,Int.mul_emod,hV]
  omega

def Period32From (S : Nat → Int) (N : Nat) : Prop :=
  ∀ n ≥ N, S (n+32)%16 = S n%16

theorem period32_iter (S : Nat → Int) (N n k : Nat)
    (hp : Period32From S N) (hn : N≤n) :
    S (n+32*k)%16=S n%16 := by
  induction k with
  | zero => simp
  | succ k ih =>
    have h := hp (n+32*k) (by omega)
    have he : n+32*(k+1)=n+32*k+32 := by omega
    rw [he,h,ih]

theorem period_doubling (S : Nat → Int) (N t : Nat)
    (hp : Period32From S N) (ht : t%32=0) (hN : N≤t+2) :
    S (2*t+2)%16=S (t+2)%16 := by
  have h := period32_iter S N (t+2) (t/32) hp hN
  have he : t+2+32*(t/32)=2*t+2 := by omega
  rw [he] at h
  exact h

theorem ray_doubling (S : Nat → Int) (N m s : Nat)
    (hp : Period32From S N) (hs : 5≤s) (hN : N≤m*2^s+2) :
    S (2*(m*2^s)+2)%16=S (m*2^s+2)%16 := by
  apply period_doubling S N (m*2^s) hp _ hN
  have he : s=5+(s-5) := by omega
  rw [he,Nat.pow_add]
  have h32 : 2^5=32 := by decide
  rw [h32, Nat.mul_left_comm m 32]
  exact Nat.mul_mod_right 32 _

-- Local multiplier-parity factors and the divisor Mobius transform.
def eInd (e j : Nat) : Int := if (e+j)%2=0 then 1 else 0

def delta (f : Nat → Int) (j : Nat) : Int :=
  if j=0 then f 0 else f j-f (j-1)

def excInd (c j : Nat) : Int :=
  if j=0 then 1 else if (c+j-1)%2=0 then 1 else 0

theorem generic_delta (e j : Nat) (hj : 0<j) :
    delta (eInd e) j % 2 = 1 := by
  unfold delta eInd
  simp only [ite_eq_right (Nat.ne_of_gt hj)]
  split <;> split <;> omega

theorem exception_delta1 (c : Nat) :
    delta (excInd c) 1 % 2 = if c%2=1 then 1 else 0 := by
  simp [delta,excInd]
  split <;> split <;> omega

theorem exception_deltaLater (c j : Nat) (hj : 2≤j) :
    delta (excInd c) j % 2 = 1 := by
  have hn : j ≠ 0 := by omega
  have hn1 : j-1 ≠ 0 := by omega
  simp only [delta,excInd,ite_eq_right hn,ite_eq_right hn1]
  split <;> split <;> omega

theorem delta_telescope (f : Nat → Int) (n : Nat) :
    ((List.range (n+1)).map (delta f)).sum = f n := by
  induction n with
  | zero => simp [delta]
  | succ n ih =>
    rw [List.range_succ, List.map_append, List.sum_append, ih]
    simp [delta] <;> omega

theorem triple_mobius (x0 x1 y0 y1 z0 z1 : Int) :
    x1*y1*z1-x0*y1*z1-x1*y0*z1-x1*y1*z0+x0*y0*z1+x0*y1*z0+x1*y0*z0-x0*y0*z0 =
      (x1-x0)*(y1-y0)*(z1-z0) := by grind

theorem triple_complement (p q t0 t1 : Int)
    (h : (p+q+8*(t1-t0))%16=0) :
    (p+q)%8=0 ∧ ((p+q)/8)%2=(t1-t0)%2 := by omega

#print axioms weight_decomp
#print axioms four_ramified_zero
#print axioms oddProd_odd
#print axioms weight_append
#print axioms factor_unit8
#print axioms odd_square_weight_mod8
#print axioms one_prime_step
#print axioms two_prime_step
#print axioms three_prime_weight
#print axioms three_prime_step
#print axioms new_split_norm
#print axioms cube_imag_factor
#print axioms cube_exception
#print axioms period32_iter
#print axioms period_doubling
#print axioms ray_doubling

#print axioms generic_delta
#print axioms exception_delta1
#print axioms exception_deltaLater
#print axioms delta_telescope
#print axioms triple_mobius
#print axioms triple_complement

end NormDefect89
