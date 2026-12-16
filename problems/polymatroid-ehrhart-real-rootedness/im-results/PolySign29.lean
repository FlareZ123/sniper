import Std
open Lean.Grind
namespace PolySign29
set_option maxRecDepth 100000
set_option maxHeartbeats 0

abbrev P := List Int

def add : P → P → P
  | [],q => q
  | p,[] => p
  | a::p,b::q => (a+b)::add p q

def scale (a : Int) (p : P) : P := p.map (a*·)

def mul : P → P → P
  | [],_ => []
  | _,[] => []
  | [a],q => scale a q
  | a::b::p,q => add (scale a q) (0::mul (b::p) q)

def ev : P → Nat → Int → Int → Int
  | [],_,_,_ => 0
  | a::_,0,_,_ => a
  | a::p,n+1,s,t => a*t^(n+1)+s*ev p n s t

theorem add_len (p q : P) : (add p q).length ≤ max p.length q.length := by
  induction p generalizing q with
  | nil => simp [add]
  | cons a p ih =>
    cases q with
    | nil => simp [add]
    | cons b q =>
      simp only [add,List.length_cons]
      have h := ih q
      omega

theorem scale_len (a : Int) (p : P) : (scale a p).length = p.length := by simp [scale]

theorem mul_len (p q : P) : (mul p q).length ≤ p.length+q.length-1 := by
  induction p generalizing q with
  | nil => simp [mul]
  | cons a p ih =>
    cases q with
    | nil => simp [mul]
    | cons b q =>
      cases p with
      | nil => simp [mul,scale_len]
      | cons c p =>
        simp only [mul]
        have h := add_len (scale a (b::q)) (0::mul (c::p) (b::q))
        have hh := ih (b::q)
        simp only [scale_len,List.length_cons] at *
        omega

theorem ev_add (p q : P) (n : Nat) (s t : Int) :
    ev (add p q) n s t = ev p n s t + ev q n s t := by
  induction n generalizing p q with
  | zero => cases p <;> cases q <;> simp [add,ev]
  | succ n ih =>
    cases p <;> cases q <;> simp only [add,ev,Int.zero_add,Int.add_zero]
    rw [ih]; grind

theorem ev_scale (a : Int) (p : P) (n : Nat) (s t : Int) :
    ev (scale a p) n s t = a*ev p n s t := by
  induction n generalizing p with
  | zero => cases p <;> simp [scale,ev]
  | succ n ih =>
    cases p with
    | nil => simp [scale,ev]
    | cons b p =>
      change a*b*t^(n+1)+s*ev (scale a p) n s t = a*(b*t^(n+1)+s*ev p n s t)
      rw [ih]; grind

theorem ev_raise (p : P) (n : Nat) (s t : Int) (h : p.length ≤ n+1) :
    ev p (n+1) s t = t*ev p n s t := by
  induction n generalizing p with
  | zero =>
    cases p with
    | nil => simp [ev]
    | cons a p =>
      have hp : p=[] := by cases p <;> simp_all
      subst p
      simp [ev]; grind
  | succ n ih =>
    cases p with
    | nil => simp [ev]
    | cons a p =>
      simp only [ev]
      rw [ih p (by simp only [List.length_cons] at h; omega),Int.pow_succ]
      grind

theorem ev_raise_many (p : P) (n k : Nat) (s t : Int) (h : p.length ≤ n+1) :
    ev p (n+k) s t = t^k*ev p n s t := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.add_succ,ev_raise p (n+k) s t (by omega),ih,Int.pow_succ]
    grind

theorem ev_mul (p q : P) (n m : Nat) (s t : Int)
    (hp : p.length ≤ n+1) (hq : q.length ≤ m+1) :
    ev (mul p q) (n+m) s t = ev p n s t * ev q m s t := by
  induction n generalizing p with
  | zero =>
    cases p with
    | nil => simp [mul,ev]
    | cons a p =>
      have he : p=[] := by cases p <;> simp_all
      subst p
      cases q with
      | nil => simp [mul,ev]
      | cons b q => simp [mul,ev,ev_scale]
  | succ n ih =>
    cases p with
    | nil => simp [mul,ev]
    | cons a p =>
      have hp' : p.length ≤ n+1 := by simp only [List.length_cons] at hp; omega
      cases q with
      | nil => simp [mul,ev]
      | cons b q =>
        cases p with
        | nil =>
          have hnm : n+1+m=m+(n+1) := by omega
          rw [hnm]
          simp only [mul,ev_scale]
          change a*ev (b::q) (m+(n+1)) s t = (a*t^(n+1)+s*0)*ev (b::q) m s t
          rw [ev_raise_many _ m (n+1) s t hq]
          grind
        | cons c p =>
          have hnm : n+1+m = (n+m)+1 := by omega
          rw [hnm]
          simp only [mul,ev_add,ev_scale]
          change a*ev (b::q) (n+m+1) s t + (0*t^(n+m+1)+s*ev (mul (c::p) (b::q)) (n+m) s t) = (a*t^(n+1)+s*ev (c::p) n s t)*ev (b::q) m s t
          rw [ih (c::p) hp']
          have hnm' : n+m+1 = m+(n+1) := by omega
          rw [hnm',ev_raise_many _ m (n+1) s t hq]
          grind

def pow (p : P) : Nat → P
  | 0 => [1]
  | n+1 => mul (pow p n) p

theorem pow_len (p : P) (d k : Nat) (h : p.length ≤ d+1) : (pow p k).length ≤ d*k+1 := by
  induction k with
  | zero => simp [pow]
  | succ k ih =>
    have he := mul_len (pow p k) p
    simp only [pow,Nat.mul_succ]
    omega

theorem ev_pow (p : P) (d k : Nat) (s t : Int) (h : p.length ≤ d+1) :
    ev (pow p k) (d*k) s t = (ev p d s t)^k := by
  induction k with
  | zero => simp [pow,ev]
  | succ k ih =>
    simp only [pow,Nat.mul_succ]
    rw [ev_mul _ _ (d*k) d s t (pow_len p d k h) h,ih,Int.pow_succ]

theorem ev_nonpos (p : P) (n : Nat) (s t : Int) (hs : 0 ≤ s) (ht : 0 ≤ t)
    (h : ∀ a ∈ p, a ≤ 0) : ev p n s t ≤ 0 := by
  induction n generalizing p with
  | zero => cases p with
    | nil => simp [ev]
    | cons a p => exact h a (by simp)
  | succ n ih =>
    cases p with
    | nil => simp [ev]
    | cons a p =>
      simp only [ev]
      have ha := h a (by simp)
      have hp := ih p (fun a ha => h a (by simp [ha]))
      have hpow : 0 ≤ t^(n+1) := Int.pow_nonneg ht
      exact Int.add_nonpos (Int.mul_nonpos_of_nonpos_of_nonneg ha hpow) (Int.mul_nonpos_of_nonneg_of_nonpos hs hp)

-- If the initial coefficient is negative, the value is negative when t>0.
theorem ev_neg_left (a : Int) (p : P) (n : Nat) (s t : Int) (hs : 0 ≤ s) (ht : 0 < t)
    (ha : a < 0) (h : ∀ b ∈ p, b ≤ 0) : ev (a::p) n s t < 0 := by
  cases n with
  | zero => exact ha
  | succ n =>
    simp only [ev]
    have hpow : 0 < t^(n+1) := Int.pow_pos ht
    have hp := ev_nonpos p n s t hs (Int.le_of_lt ht) h
    have h1 := Int.mul_neg_of_neg_of_pos ha hpow
    have h2 := Int.mul_nonpos_of_nonneg_of_nonpos hs hp
    omega

end PolySign29
