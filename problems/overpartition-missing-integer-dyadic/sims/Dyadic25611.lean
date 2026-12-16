import Std

namespace Dyadic25611
set_option maxHeartbeats 2000000

-- The two linear combinations of the unsigned sigma_1 sums diagonalize
-- the 2-step recurrence on each fixed positive odd ray.
theorem diagonalize (U J u j f : Int)
    (hu : U=6*u+5*j+f) (hj : J=2*u+3*j+f) :
    U+J=8*(u+j)+2*f ∧ 2*U-5*J=2*u-5*j-3*f := by omega

theorem diagonal_closed (H K : Nat → Int) (a : Int)
    (hH : ∀ m, H (m+1)=8*H m+a*4^(m+1))
    (hK : ∀ m, K (m+1)=K m-6*a*4^m) :
    ∀ m, H m=8^m*(H 0+a)-a*4^m ∧ K m=K 0+2*a-2*a*4^m := by
  intro m
  induction m with
  | zero => simp
  | succ m ih =>
    rw [hH, hK, ih.1, ih.2]
    simp only [Int.pow_succ]
    constructor <;> grind

theorem sigma_ray_closed (H K Y : Nat → Int) (a : Int)
    (hH : ∀ m, H (m+1)=8*H m+a*4^(m+1))
    (hK : ∀ m, K (m+1)=K m-6*a*4^m)
    (hY : ∀ m, 7*Y (m+1)=12*H m+K m-14*a*4^m) :
    ∀ m, 7*Y (m+1)=12*8^m*(H 0+a)+K 0+2*a-7*a*4^(m+1) := by
  intro m
  have h := diagonal_closed H K a hH hK m
  rw [hY, h.1, h.2, Int.pow_succ]
  grind

def ev (n : Nat) : Int := if n%2=0 then 1 else 0
def od (n : Nat) : Int := 1-ev n
def pol (n : Nat) : Int :=
  40*(n:Int)*(n:Int)+172*(n:Int)+212+66*ev n+80*od n+
  128*((n+1)/4:Nat)+192*od n*((n-1)/2:Nat)*((n-1)/2:Nat)

-- X=[q^N]AB^2, V=[q^N]B^3; U=[q^N]AB^3, VZ=[q^N]AB Sigma_1.
-- The hypotheses are exact expansions B=T+2J, A=T-2O, after the
-- impossible three-square terms vanish. The four-square terms cancel.
theorem convolution_cancellation (X V U VZ t2j q otj oj2 j3 : Int)
    (hx : X=4*t2j+4*q-8*otj-8*oj2)
    (hv : V=6*t2j+12*q+8*j3)
    (ho : oj2%2=0)
    (huv : (U+VZ-2*t2j)%4=0) :
    (208*X+96*V+64*U+64*VZ-128*otj-192*q)%256=0 := by omega

-- Exact Newton identities first; no division in a nonunit residue ring.
theorem newton256 (M A B C D AD E AE T z1 z2 X Y V H U VZ AZ2 : Int)
    (hm : (M-(2*A+4*B+8*C+16*D+32*AD+64*E+128*AE))%256=0)
    (hd : 2*D=T-z1+B) (had : 2*AD=X-Y+C)
    (he : 6*E=V-3*H+3*T+z2-3*z1+2*B)
    (hae : 6*AE=U-3*VZ+3*X+AZ2-3*Y+2*C) :
    (M-(2*A+204*B+152*C+40*T-40*z1+208*X-208*Y+
      96*V-32*H+96*z2+64*U+64*VZ+64*AZ2))%256=0 := by omega

-- All named symbols denote actual finite coefficient counts in the manuscript.
theorem combine256 (n : Nat) (M C W L Dstar z1 z2 X Y V H U VZ AZ2 T t2j q otj oj2 j3 ell z : Int)
    (hm : (M-(2*ev n+204*((n:Int)+1)+152*C+40*T-40*z1+208*X-208*Y+
      96*V-32*H+96*z2+64*U+64*VZ+64*AZ2))%256=0)
    (hx : X=4*t2j+4*q-8*otj-8*oj2)
    (hv : V=6*t2j+12*q+8*j3)
    (ho : oj2%2=0) (huv : (U+VZ-2*t2j)%4=0)
    (ht : (T-((n:Int)*(n:Int)+2*W+16*((n+1)/4:Nat)))%32=0)
    (hh : (H+5*(n:Int)+L+2*Dstar)%8=0)
    (hy : (Y-(12*ev n+7*od n))%16=0)
    (hz1 : (z1+1)%32=0) (hz2 : (z2-5)%8=0)
    (haz2 : (AZ2-(n:Int))%4=0)
    (hq : (q-(od n*((n-1)/2:Nat)*((n-1)/2:Nat)+2*ell))%4=0)
    (hz : (2*z-Dstar-2*otj-2*ell)%4=0) :
    (M-(152*C+80*W+32*L+pol n+128*z))%256=0 := by
  have hc := convolution_cancellation X V U VZ t2j q otj oj2 j3 hx hv ho huv
  have heo : ev n+od n=1 := by unfold od; omega
  unfold pol
  simp only [Int.mul_assoc] at *
  omega

-- A weighted forward sum; coefficient a decreases by 2 per step.
def weight (r : Nat → Int) (n : Nat) (a : Int) : Nat → Int
  | 0 => 0
  | k+1 => a*r n+weight r (n+2) (a-2) k

def win (r : Nat → Int) (n s : Nat) : Nat → Int
  | 0 => 0
  | k+1 => r n+win r (n+s) s k

def F (r : Nat → Int) (n : Nat) : Int :=
  2*r n+weight r (n+2) (-1) 31-r (n+64)
def G (r : Nat → Int) (n : Nat) : Int := win r (2*n+2) 4 32

-- A direct exact formula for the summed primitive-count recurrence.
def csum (S : Nat → Int) (n : Nat) : Nat → Int
  | 0 => 0
  | k+1 => S (n+2)+csum S (n+2) k

def wsum (S : Nat → Int) (n : Nat) (a : Int) : Nat → Int
  | 0 => 0
  | k+1 => a*S n+wsum S (n+2) (a-2) k

theorem P_shift (P S : Nat → Int) (n k : Nat)
    (hp : ∀ j, P (j+2)=P j+S (j+2)) :
    P (n+2*k)=P n+csum S n k := by
  induction k generalizing n with
  | zero => simp [csum]
  | succ k ih =>
    have he : n+2*(k+1)=n+2+2*k := by omega
    rw [he, ih (n+2), hp]
    simp [csum]
    omega

theorem C_shift (C P S : Nat → Int) (n k : Nat)
    (hp : ∀ j, P (j+2)=P j+S (j+2))
    (hc : ∀ j, C (j+2)=C j-S (j+2)+2*S j+2*P j) :
    C (n+2*(k+1))-C n =
      2*S n-S (n+2*(k+1))+2*((k:Int)+1)*P n+
      wsum S (n+2) (2*(k:Int)+1) k := by
  induction k generalizing n with
  | zero => simp [wsum, hc]; omega
  | succ k ih =>
    have he : n+2*(k+1+1)=n+2+2*(k+1) := by omega
    have h := ih (n+2)
    rw [he]
    rw [hc n, hp n] at h
    simp only [wsum]
    have hcast : ((k+1:Nat):Int)=(k:Int)+1 := by omega
    rw [hcast]
    rw [show 2*((k:Int)+1)+1-2=2*(k:Int)+1 by omega]
    grind

theorem C_delta64 (C P S r : Nat → Int) (n : Nat) (hn : 2≤n)
    (hs : ∀ j ≥ 2, S j = 2+4*r j)
    (hp : ∀ j, P (j+2)=P j+S (j+2))
    (hc : ∀ j, C (j+2)=C j-S (j+2)+2*S j+2*P j) :
    (C (n+64)-C n-4*F r n)%32=0 := by
  have h := C_shift C P S n 31 hp hc
  simp (disch := omega) [wsum,hs,Nat.add_assoc] at h
  simp [F,weight,Nat.add_assoc]
  omega

theorem W_shift (W S : Nat → Int) (n k : Nat) (hn : 2≤n)
    (hw : ∀ j ≥ 2, W (j+2)=W j+S (2*j+2)) :
    W (n+2*k)-W n=win S (2*n+2) 4 k := by
  induction k generalizing n with
  | zero => simp [win]
  | succ k ih =>
    have he : n+2*(k+1)=n+2+2*k := by omega
    have h := ih (n+2) (by omega)
    have he2 : 2*(n+2)+2=2*n+2+4 := by omega
    rw [he2, hw n hn] at h
    rw [he]
    simp [win]
    omega

theorem W_delta64 (W S r : Nat → Int) (n : Nat) (hn : 2≤n)
    (hs : ∀ j ≥ 2, S j = 2+4*r j)
    (hw : ∀ j ≥ 2, W (j+2)=W j+S (2*j+2)) :
    W (n+64)-W n=64+4*G r n := by
  have h := W_shift W S n 32 hn hw
  simp (disch := omega) [win,hs,Nat.add_assoc] at h
  simp [G,win,Nat.add_assoc]
  omega

-- The triangular convolution is redundant modulo eight.  The proof
-- uses the exact two-step recurrence for the difference and the bases.
theorem triangular_redundant (L W : Nat → Int)
    (h2 : (L 2-W 2)%8=0) (h3 : (L 3-W 3)%8=4)
    (hd : ∀ n ≥ 2, (L (n+2)-W (n+2)-(L n-W n)-4*(n:Int))%8=0) :
    ∀ n ≥ 2, (L n-W n)%8=if n%4=3 then 4 else 0 := by
  intro n hn
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : n=2
    · subst n; simpa using h2
    by_cases h' : n=3
    · subst n; simpa using h3
    have hn' : 2≤n-2 := by omega
    have h0 := ih (n-2) (by omega) hn'
    have h1 := hd (n-2) hn'
    have hn2 : n-2+2=n := by omega
    rw [hn2] at h1
    split at h0 <;> split <;> omega

-- Period64 of the explicit scalar polynomial.
theorem pol_period64 (n : Nat) : (pol (n+64)-pol n)%256=0 := by
  by_cases hn : n=0
  · subst n; decide
  have hpar : (n+64)%2=n%2 := by omega
  have h4 : (n+64+1)/4=(n+1)/4+16 := by omega
  have h2 : (n+64-1)/2=(n-1)/2+32 := by omega
  by_cases he : n%2=0
  · have h : pol (n+64)-pol n=256*(20*(n:Int)+683+8) := by
      unfold pol od ev
      rw [hpar,h4,h2]
      simp [he]
      grind
    rw [h]; omega
  · let r : Int := ((n-1)/2:Nat)
    have h : pol (n+64)-pol n=256*(20*(n:Int)+48*r+1451+8) := by
      unfold pol od ev
      rw [hpar,h4,h2]
      simp [he,r]
      grind
    rw [h]; omega

-- Abstract modular combination of the exact 64-shift identities.
theorem difference256 (M M' C C' W W' L L' p p' z z' f g : Int)
    (hm : (M-(152*C+80*W+32*L+p+128*z))%256=0)
    (hm' : (M'-(152*C'+80*W'+32*L'+p'+128*z'))%256=0)
    (hc : (C'-C-4*f)%32=0)
    (hw : (W'-W-4*g)%16=0)
    (hl : (L'-L-4*g)%8=0)
    (hp : (p'-p)%256=0) :
    ((M'-M)%256=0 ↔ (f+2*g+4*(z'-z))%8=0) := by omega

theorem literal_shift_criterion (M C P S W L r z : Nat → Int)
    (hm : ∀ n ≥ 4, (M n-(152*C n+80*W n+32*L n+pol n+128*z n))%256=0)
    (hs : ∀ j ≥ 2, S j = 2+4*r j)
    (hp : ∀ j, P (j+2)=P j+S (j+2))
    (hc : ∀ j, C (j+2)=C j-S (j+2)+2*S j+2*P j)
    (hw : ∀ j ≥ 2, W (j+2)=W j+S (2*j+2))
    (h2 : (L 2-W 2)%8=0) (h3 : (L 3-W 3)%8=4)
    (hd : ∀ n ≥ 2, (L (n+2)-W (n+2)-(L n-W n)-4*(n:Int))%8=0) :
    ∀ n ≥ 4, (M (n+64)-M n)%256=0 ↔
      (F r n+2*G r n+4*(z (n+64)-z n))%8=0 := by
  intro n hn
  have ht := triangular_redundant L W h2 h3 hd
  have ht0 := ht n (by omega)
  have ht1 := ht (n+64) (by omega)
  have he : (n+64)%4=n%4 := by omega
  rw [he] at ht1
  have hW := W_delta64 W S r n (by omega) hs hw
  apply difference256 (M n) (M (n+64)) (C n) (C (n+64))
    (W n) (W (n+64)) (L n) (L (n+64)) (pol n) (pol (n+64))
    (z n) (z (n+64)) (F r n) (G r n) (hm n hn) (hm (n+64) (by omega))
    (C_delta64 C P S r n (by omega) hs hp hc) (by omega) (by omega) (pol_period64 n)

#print axioms diagonalize
#print axioms diagonal_closed
#print axioms sigma_ray_closed
#print axioms convolution_cancellation
#print axioms newton256
#print axioms combine256
#print axioms P_shift
#print axioms C_shift
#print axioms C_delta64
#print axioms W_shift
#print axioms W_delta64
#print axioms triangular_redundant
#print axioms pol_period64
#print axioms difference256
#print axioms literal_shift_criterion
end Dyadic25611
