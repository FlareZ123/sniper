import Lean

namespace NormOrder111

def sqTrace (d u v : Int) : Int := (u*u-d*v*v)/2

def sqImag (u v : Int) : Int := u*v

theorem sq_norm (d u v : Int) (h : (u*u-d*v*v)%2=0) :
    4*(sqTrace d u v * sqTrace d u v + d * sqImag u v * sqImag u v) =
      (u*u+d*v*v)*(u*u+d*v*v) := by
  have hdiv : 2*sqTrace d u v = u*u-d*v*v := by
    unfold sqTrace
    omega
  unfold sqImag
  grind

theorem odd_square_mod8 (u : Int) (hu : u % 2 = 1) : u*u % 8 = 1 := by
  have h : u % 8 = 1 ∨ u % 8 = 3 ∨ u % 8 = 5 ∨ u % 8 = 7 := by omega
  rw [Int.mul_emod]
  rcases h with h | h | h | h <;> rw [h] <;> decide

theorem sq_odd (d u v : Int) (hd : d % 8 = 7)
    (hu : u % 2 = 1) (hv : v % 2 = 1) :
    sqTrace d u v % 2 = 1 ∧ sqImag u v % 2 = 1 := by
  have h1 := odd_square_mod8 u hu
  have h2 := odd_square_mod8 v hv
  have h3 : d*v*v % 8 = 7 := by
    rw [Int.mul_assoc, Int.mul_emod, hd, h2]
    decide
  have h4 : (u*u-d*v*v)%8=2 := by omega
  constructor
  · unfold sqTrace
    omega
  · unfold sqImag
    rw [Int.mul_emod, hu, hv]
    decide

theorem half_norm (p q x y : Int) (h : (p*x*x-q*y*y)%2=0) :
    4*(((p*x*x-q*y*y)/2)^2 + p*q*(x*y)^2) =
      (p*x*x+q*y*y)^2 := by
  have hdiv : 2*((p*x*x-q*y*y)/2) = p*x*x-q*y*y := by omega
  grind

theorem half_odd (a b : Int) (ha : a%2=1) (hb : b%2=1)
    (hs : (a+b)%4=0) : ((a-b)/2)%2=1 := by omega

theorem ramified_trace (p d u v : Int) (hpd : p ∣ d)
    (hn : ¬ p ∣ (u*u+d*v*v)) : ¬ p ∣ u := by
  intro hpu
  rcases hpd with ⟨c,hc⟩
  rcases hpu with ⟨b,hb⟩
  apply hn
  refine ⟨b*u+c*v*v, ?_⟩
  grind

theorem odd_order_no_new (h t : Int) (ho : h%2=1)
    (hh : h ∣ 2*t) : h ∣ t := by
  rcases hh with ⟨k,hk⟩
  have he : k%2=0 := by
    have he' : (h*k)%2=0 := by omega
    rw [Int.mul_emod,ho] at he'
    omega
  refine ⟨k/2, ?_⟩
  have h2 : k=2*(k/2) := by omega
  grind

theorem one_prime_step (e a b : Int) (ha : a = 1 ∨ a = -1)
    (hb : b = 1 ∨ b = -1) :
    (2*(e+1)*a*b - 2*(e+1)*a) % 8 =
      if e%2=0 ∧ b = -1 then 4 else 0 := by
  rcases ha with ha | ha <;> rcases hb with hb | hb <;>
    rw [ha,hb] <;> split <;> omega

theorem four_mul_mod8 (x : Int) : (4*x)%8=if x%2=1 then 4 else 0 := by
  split <;> omega

theorem two_prime_weight (e f a : Int) (ha : a%2=1) :
    (4*(e+1)*(f+1)*a)%8 = if e%2=0 ∧ f%2=0 then 4 else 0 := by
  have h0 : 4*(e+1)*(f+1)*a=4*((e+1)*((f+1)*a)) := by grind
  rw [h0, four_mul_mod8]
  have h1 : (e+1)%2=if e%2=0 then 1 else 0 := by split <;> omega
  have h2 : (f+1)%2=if f%2=0 then 1 else 0 := by split <;> omega
  have h : ((e+1)*((f+1)*a))%2=if e%2=0 ∧ f%2=0 then 1 else 0 := by
    rw [Int.mul_emod (e+1), Int.mul_emod (f+1), h1,h2,ha]
    by_cases he : e%2=0 <;> by_cases hf : f%2=0 <;> simp [he,hf]
  rw [h]
  split <;> simp_all

theorem sum_mod (l : List (Int × Int))
    (h : ∀ x ∈ l, x.1 % 8 = (4*x.2)%8) :
    (l.map Prod.fst).sum % 8 = (4*(l.map Prod.snd).sum)%8 := by
  induction l with
  | nil => decide
  | cons x xs ih =>
    have hx := h x (by simp)
    have hs : ∀ y ∈ xs, y.1%8=(4*y.2)%8 := by
      intro y hy
      exact h y (by simp [hy])
    have hrest := ih hs
    simp only [List.map_cons,List.sum_cons]
    rw [Int.mul_add, Int.add_emod x.1, Int.add_emod (4*x.2),hx,hrest]

def Period16From (S : Nat → Int) (N : Nat) : Prop :=
  ∀ n ≥ N, S (n+16)%8 = S n%8

theorem period16_iter (S : Nat → Int) (N n k : Nat)
    (hp : Period16From S N) (hn : N ≤ n) :
    S (n+16*k)%8=S n%8 := by
  induction k with
  | zero => simp
  | succ k ih =>
    have h := hp (n+16*k) (by omega)
    have he : n+16*(k+1)=n+16*k+16 := by omega
    rw [he,h,ih]

theorem power2_ge (s : Nat) : s ≤ 2^s := by
  induction s with
  | zero => decide
  | succ s ih =>
    rw [Nat.pow_succ]
    have h : 0 < 2^s := Nat.pow_pos (by decide : 0 < 2)
    omega

theorem period_power2_subsequence (S : Nat → Int) (N s : Nat)
    (hp : Period16From S N) (hs : 4 ≤ s) (hN : N ≤ s) :
    S (2+2^(s+1))%8=S (2+2^s)%8 := by
  have hbase : s = 4+(s-4) := by omega
  have hpow : 2^s = 16*2^(s-4) := by
    calc
      2^s = 2^(4+(s-4)) := congrArg (fun j : Nat => 2^j) hbase
      _ = 16*2^(s-4) := by rw [Nat.pow_add]
  have hge := power2_ge s
  have h := period16_iter S N (2+2^s) (2^(s-4)) hp (by omega)
  rw [Nat.pow_succ]
  have he : 2+2^s*2 = (2+2^s)+16*2^(s-4) := by omega
  rw [he,h]

#print axioms sq_norm
#print axioms odd_square_mod8
#print axioms sq_odd
#print axioms half_norm
#print axioms half_odd
#print axioms ramified_trace
#print axioms odd_order_no_new
#print axioms one_prime_step
#print axioms two_prime_weight
#print axioms sum_mod
#print axioms period16_iter
#print axioms period_power2_subsequence

end NormOrder111
