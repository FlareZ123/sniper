import Std

namespace TwistedDeuring142

-- A_n is the trace sequence of x^2-x+2 (A_0=2, A_1=1).
-- Modular curve / class-number inputs are mathematical prose, not Lean axioms.
def trace : Nat → Int
  | 0 => 2
  | 1 => 1
  | n+2 => trace (n+1) - 2*trace n

def powTable (n : Nat) : Int := (27 : Int) ^ (n % 16) % 64

theorem table_step (n : Nat) :
    powTable (n+2) = (powTable (n+1) - 2*powTable n) % 64 := by
  have h : n % 16 < 16 := Nat.mod_lt _ (by decide)
  have h1 : (n+1)%16 = (n%16+1)%16 := by omega
  have h2 : (n+2)%16 = (n%16+2)%16 := by omega
  unfold powTable
  rw [h1,h2]
  have hf : ∀ r : Fin 16, (27 : Int)^((r.val+2)%16)%64 =
      ((27 : Int)^((r.val+1)%16)%64-2*((27 : Int)^r.val%64))%64 := by decide
  exact hf ⟨n%16,h⟩

theorem trace_table_pair (n : Nat) :
    trace (n+6)%64 = powTable (n+6) ∧
    trace (n+7)%64 = powTable (n+7) := by
  induction n with
  | zero => decide
  | succ n ih =>
    constructor
    · exact ih.2
    · change trace (n+8)%64 = powTable (n+8)
      have hr : trace (n+8) = trace (n+7)-2*trace (n+6) := rfl
      have hs : powTable (n+8) = (powTable (n+7)-2*powTable (n+6))%64 := table_step (n+6)
      rw [hr,hs,← ih.1,← ih.2]
      omega

theorem trace_table (n : Nat) (hn : 6 ≤ n) : trace n % 64 = powTable n := by
  obtain ⟨k,hk⟩ : ∃ k : Nat, n = k+6 := ⟨n-6,by omega⟩
  rw [hk]
  exact (trace_table_pair k).1

def pureTwist (n : Nat) : Int := trace (3*n)-trace n

def mixedTwist (n : Nat) : Int := trace (15*n)-trace (5*n)-trace (3*n)+trace n

theorem pure_twist_mod32 (n : Nat) (hn : 6 ≤ n) (ho : n%2=1) :
    pureTwist n %32 = (72*(n:Int))%32 := by
  have h3 := trace_table (3*n) (by omega)
  have h0 := trace_table n hn
  have hr : (3*n)%16 = (3*(n%16))%16 := by omega
  have hr2 : (n%16)%2=1 := by omega
  unfold powTable at h3 h0
  rw [hr] at h3
  have hf : ∀ r : Fin 16, r.val%2=1 →
      (((27:Int)^((3*r.val)%16)%64)-((27:Int)^r.val%64))%32 = (72*(r.val:Int))%32 := by decide
  have hs := hf ⟨n%16,Nat.mod_lt _ (by decide)⟩ hr2
  change (((27:Int)^((3*(n%16))%16)%64)-((27:Int)^(n%16)%64))%32 =
      (72*((n%16:Nat):Int))%32 at hs
  unfold pureTwist
  omega

theorem mixed_twist_mod64 (n : Nat) (hn : 6 ≤ n) (ho : n%2=1) :
    mixedTwist n %64 = 32 := by
  have h15 := trace_table (15*n) (by omega)
  have h5 := trace_table (5*n) (by omega)
  have h3 := trace_table (3*n) (by omega)
  have h0 := trace_table n hn
  have r15 : (15*n)%16 = (15*(n%16))%16 := by omega
  have r5 : (5*n)%16 = (5*(n%16))%16 := by omega
  have r3 : (3*n)%16 = (3*(n%16))%16 := by omega
  have hr : (n%16)%2=1 := by omega
  unfold powTable at h15 h5 h3 h0
  rw [r15] at h15
  rw [r5] at h5
  rw [r3] at h3
  have hf : ∀ r : Fin 16, r.val%2=1 →
      (((27:Int)^((15*r.val)%16)%64)-((27:Int)^((5*r.val)%16)%64)-
       ((27:Int)^((3*r.val)%16)%64)+((27:Int)^r.val%64))%64 = 32 := by decide
  have hs := hf ⟨n%16,Nat.mod_lt _ (by decide)⟩ hr
  change (((27:Int)^((15*(n%16))%16)%64)-((27:Int)^((5*(n%16))%16)%64)-
      ((27:Int)^((3*(n%16))%16)%64)+((27:Int)^(n%16)%64))%64 = 32 at hs
  unfold mixedTwist
  omega

theorem odd_cancel8 (t x y : Int) (ht : t%2=1)
    (h : (t*x)%8=(t*y)%8) : x%8=y%8 := by
  rw [Int.mul_emod t x 8, Int.mul_emod t y 8] at h
  have ht' : t%8=1 ∨ t%8=3 ∨ t%8=5 ∨ t%8=7 := by omega
  rcases ht' with h1|h3|h5|h7
  · rw [h1] at h; omega
  · rw [h3] at h; omega
  · rw [h5] at h; omega
  · rw [h7] at h; omega

theorem sector_plus_mod8 (t W I M : Int) (ht : t%2=1)
    (hI : I%32=0) (hM : M%32=(24*t)%32)
    (hW : 4*(t*W)=I+M) : W%8=6 := by
  have h : (t*W)%8=(t*6)%8 := by omega
  have hh := odd_cancel8 t W 6 ht h
  omega

theorem sector_minus_mod8 (t W I M : Int) (ht : t%2=1)
    (hI : I%32=0) (hM : M%32=(24*t)%32)
    (hW : 4*(t*W)=I-M) : W%8=2 := by
  have h : (t*W)%8=(t*(-6))%8 := by omega
  have hh := odd_cancel8 t W (-6) ht h
  omega

theorem sector_mixed_mod8 (t W I M : Int) (ht : t%2=1)
    (hI : I%32=0) (hM : M%32=0)
    (hW : 4*(t*W)=I+M ∨ 4*(t*W)=I-M) : W%8=0 := by
  have h : (t*W)%8=(t*0)%8 := by rcases hW with h|h <;> omega
  have hh := odd_cancel8 t W 0 ht h
  omega

-- A133's sector relation is purely algebraic after supplying the class counts.
theorem four_sector_projection (a b c d I M : Int)
    (hI : a+b+c+d=I) (h3 : a+b-c-d=0) (h5 : a-b+c-d=0)
    (h15 : a-b-c+d=M) :
    4*a=I+M ∧ 4*b=I-M ∧ 4*c=I-M ∧ 4*d=I+M := by omega

theorem pow_two_mod64 (n : Nat) (hn : 6≤n) : (2:Int)^n%64=0 := by
  obtain ⟨k,hk⟩ : ∃ k : Nat, n=6+k := ⟨n-6,by omega⟩
  rw [hk,Int.pow_add,Int.mul_emod]
  simp

theorem pure_untwisted_mod64 (n : Nat) (hn : 6≤n) :
    ((2:Int)^(3*n)-(2:Int)^n)%64=0 := by
  have h3 := pow_two_mod64 (3*n) (by omega)
  have h0 := pow_two_mod64 n hn
  omega

theorem mixed_untwisted_mod64 (n : Nat) (hn : 6≤n) :
    ((2:Int)^(15*n)-(2:Int)^(5*n)-(2:Int)^(3*n)+(2:Int)^n)%64=0 := by
  have h15 := pow_two_mod64 (15*n) (by omega)
  have h5 := pow_two_mod64 (5*n) (by omega)
  have h3 := pow_two_mod64 (3*n) (by omega)
  have h0 := pow_two_mod64 n hn
  omega

-- The exact sector identities are hypotheses, rather than silently axiomatized.
theorem pure_ray_plus (n : Nat) (hn : 6≤n) (ho : n%2=1) (W : Int)
    (hW : 4*((3*(n:Int))*W)=(2:Int)^(3*n)-(2:Int)^n+pureTwist n) : W%8=6 := by
  apply sector_plus_mod8 (3*(n:Int)) W ((2:Int)^(3*n)-(2:Int)^n) (pureTwist n)
  · omega
  · have h := pure_untwisted_mod64 n hn; omega
  · have h := pure_twist_mod32 n hn ho; omega
  · exact hW

theorem pure_ray_minus (n : Nat) (hn : 6≤n) (ho : n%2=1) (W : Int)
    (hW : 4*((3*(n:Int))*W)=(2:Int)^(3*n)-(2:Int)^n-pureTwist n) : W%8=2 := by
  apply sector_minus_mod8 (3*(n:Int)) W ((2:Int)^(3*n)-(2:Int)^n) (pureTwist n)
  · omega
  · have h := pure_untwisted_mod64 n hn; omega
  · have h := pure_twist_mod32 n hn ho; omega
  · exact hW

theorem mixed_ray (n : Nat) (hn : 6≤n) (ho : n%2=1) (W : Int)
    (hW : 4*((15*(n:Int))*W)=(2:Int)^(15*n)-(2:Int)^(5*n)-(2:Int)^(3*n)+(2:Int)^n+mixedTwist n ∨
          4*((15*(n:Int))*W)=(2:Int)^(15*n)-(2:Int)^(5*n)-(2:Int)^(3*n)+(2:Int)^n-mixedTwist n) : W%8=0 := by
  apply sector_mixed_mod8 (15*(n:Int)) W ((2:Int)^(15*n)-(2:Int)^(5*n)-(2:Int)^(3*n)+(2:Int)^n) (mixedTwist n)
  · omega
  · have h := mixed_untwisted_mod64 n hn; omega
  · have h := mixed_twist_mod64 n hn ho; omega
  · exact hW

-- Cumulative class-number weights imply rank-zero parity (given genus theory).
theorem odd_trace_mod8 (n : Nat) (hn : 3≤n) (ho : n%2=1) :
    trace n % 8 = 3 := by
  by_cases hs : 6≤n
  · have hh := trace_table n hs
    unfold powTable at hh
    have h : (n%16)%2=1 := by omega
    have hf : ∀ r : Fin 16, r.val%2=1 → (27:Int)^r.val%64%8=3 := by decide
    have he := hf ⟨n%16,Nat.mod_lt _ (by decide)⟩ h
    change (27:Int)^(n%16)%64%8=3 at he
    omega
  · have h : n=3 ∨ n=5 := by omega
    rcases h with h|h <;> subst n <;> decide

theorem pow_two_mod8 (n : Nat) (hn : 3≤n) : (2:Int)^n%8=0 := by
  obtain ⟨k,hk⟩ : ∃ k : Nat, n=3+k := ⟨n-3,by omega⟩
  rw [hk,Int.pow_add,Int.mul_emod]
  simp

theorem cumulative_parity (n : Nat) (hn : 3≤n) (ho : n%2=1)
    (a b c d : Int)
    (ha : 4*a=(2:Int)^n-3+trace n)
    (hb : 4*b=(2:Int)^n-1-trace n)
    (hc : 4*c=(2:Int)^n-1-trace n)
    (hd : 4*d=(2:Int)^n+1+trace n) :
    a%2=0 ∧ b%2=1 ∧ c%2=1 ∧ d%2=1 := by
  have hq := pow_two_mod8 n hn
  have ht := odd_trace_mod8 n hn ho
  omega

#print axioms table_step
#print axioms trace_table_pair
#print axioms trace_table
#print axioms pure_twist_mod32
#print axioms mixed_twist_mod64
#print axioms odd_cancel8
#print axioms sector_plus_mod8
#print axioms sector_minus_mod8
#print axioms sector_mixed_mod8
#print axioms four_sector_projection
#print axioms pow_two_mod64
#print axioms pure_untwisted_mod64
#print axioms mixed_untwisted_mod64
#print axioms pure_ray_plus
#print axioms pure_ray_minus
#print axioms mixed_ray

#print axioms odd_trace_mod8
#print axioms pow_two_mod8
#print axioms cumulative_parity

end TwistedDeuring142
