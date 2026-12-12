import Std

namespace DyadicWindow11
set_option maxHeartbeats 1000000

-- All modular arithmetic is on the integer coefficient ring.
def ev (n : Nat) : Int := if n % 2 = 0 then 1 else 0
def od (n : Nat) : Int := 1 - ev n

def polynomial (n : Nat) : Int :=
  72*((n:Int)*(n:Int))+12*(n:Int)+20+2*ev n+
  16*(1+((n:Int)-1)*((n:Int)-1))*od n

-- Here X = [q^(2^n)]AB^2, Y = [q^(2^n)]A Sigma_1,
-- V = [q^(2^n)]B^3, H = [q^(2^n)]B Sigma_1,
-- T = [q^(2^n)]B^2, E and D are the elementary symmetric sums
-- of degree three and two. U = [q^(2^n)]AD.
-- The product and Newton identities are exact before reduction.
theorem combine128 (n : Nat) (M C W D U E X Y V H T z1 z2 : Int)
    (hM : (M-(2*ev n+4*((n:Int)+1)+8*C+16*D+32*U+64*E))%128=0)
    (hD : 2*D=T-z1+(n:Int)+1)
    (hT : (T-((n:Int)*(n:Int)+2*W))%16=0)
    (hW : W%2=0)
    (hX : (X-(((n:Int)-1)*((n:Int)-1)*od n+2*(n:Int)*ev n))%8=0)
    (hY : (Y-(4*ev n+7*od n))%8=0)
    (hU : 2*U=X-Y+C)
    (hV : (V-3*(n:Int)*ev n)%4=0)
    (hH : (H+od n)%4=0)
    (hz1 : (z1+1)%16=0)
    (hz2 : (z2-1)%4=0)
    (hE : 6*E=V-3*H+3*T+z2-3*z1+2*((n:Int)+1)) :
    (M-(24*C+16*W+polynomial n))%128=0 := by
  by_cases he : n%2=0
  · have hp : (n:Int)%2=0 := by omega
    have hs : ((n:Int)*(n:Int))%4=0 := by
      rw [Int.mul_emod]
      have hh : (n:Int)%4=0 ∨ (n:Int)%4=2 := by omega
      rcases hh with hh|hh <;> rw [hh] <;> decide
    simp [ev, od, polynomial, he] at hM hX hY hV hH ⊢
    omega
  · have ho : n%2=1 := by omega
    have hp : (n:Int)%2=1 := by omega
    have hs : ((n:Int)*(n:Int))%4=1 := by
      rw [Int.mul_emod]
      have hh : (n:Int)%4=1 ∨ (n:Int)%4=3 := by omega
      rcases hh with hh|hh <;> rw [hh] <;> decide
    simp [ev, od, polynomial, he] at hM hX hY hV hH ⊢
    omega

theorem polynomial_period32 (n : Nat) :
    (polynomial (n+32)-polynomial n)%128=0 := by
  have hp : (n+32)%2=n%2 := by omega
  by_cases he : n%2=0
  · have hq : (n+32)%2=0 := hp.trans he
    simp [polynomial,ev,od,he,hq]
    have h : 72*((n:Int)+32)*((n:Int)+32)+12*((n:Int)+32)+20+2-
        (72*(n:Int)*(n:Int)+12*(n:Int)+20+2)=128*(36*(n:Int)+579) := by grind
    have h' : 72*(((n:Int)+32)*((n:Int)+32))+12*((n:Int)+32)+20+2-
        (72*((n:Int)*(n:Int))+12*(n:Int)+20+2)=128*(36*(n:Int)+579) := by simpa only [Int.mul_assoc] using h
    rw [h']; omega
  · have hq : (n+32)%2≠0 := by omega
    simp [polynomial,ev,od,he,hq]
    have h : 72*(((n:Int)+32)*((n:Int)+32))+12*((n:Int)+32)+20+
        16*(1+((n:Int)+32-1)*((n:Int)+32-1))-
        (72*((n:Int)*(n:Int))+12*(n:Int)+20+16*(1+((n:Int)-1)*((n:Int)-1)))=
        128*(44*(n:Int)+699) := by grind
    rw [h]; omega

-- Window sums, keeping the indices natural and the values integer.
def win (r : Nat → Int) (n s : Nat) : Nat → Int
  | 0 => 0
  | k+1 => r n + win r (n+s) s k

def alt (r : Nat → Int) (n : Nat) : Nat → Int
  | 0 => 0
  | k+1 => r n - alt r (n+2) k

def F (r : Nat → Int) (n : Nat) : Int := alt r n 16 + r n - r (n+32)
def G (r : Nat → Int) (n : Nat) : Int := win r (2*n+2) 4 16

theorem alt_add_shift (r : Nat → Int) (n : Nat) :
    alt r n 16 + alt r (n+2) 16 = r n - r (n+32) := by
  simp [alt, Nat.add_assoc]
  omega

theorem F_add_shift (r : Nat → Int) (n : Nat) :
    F r n + F r (n+2) = 2*(r n-r (n+32)) + r (n+2)-r (n+34) := by
  unfold F
  have h := alt_add_shift r n
  simp [Nat.add_assoc] at *
  omega

theorem F_mod2 (r : Nat → Int) (n : Nat) :
    F r n % 2 = win r (n+2) 2 16 % 2 := by
  simp [F, alt, win, Nat.add_assoc]
  omega

theorem win_shift (r : Nat → Int) (n : Nat) :
    win r (n+4) 2 16 - win r (n+2) 2 16 = r (n+34)-r (n+2) := by
  simp [win, Nat.add_assoc]
  omega

theorem G_even_of_period32 (r : Nat → Int) (N n : Nat)
    (hn : N≤n) (hp : ∀ m ≥ N, (r (m+32)-r m)%2=0) : G r n % 2 = 0 := by
  unfold G
  have h0 := hp (2*n+2) (by omega)
  have h1 := hp (2*n+6) (by omega)
  have h2 := hp (2*n+10) (by omega)
  have h3 := hp (2*n+14) (by omega)
  have h4 := hp (2*n+18) (by omega)
  have h5 := hp (2*n+22) (by omega)
  have h6 := hp (2*n+26) (by omega)
  have h7 := hp (2*n+30) (by omega)
  simp [win, Nat.add_assoc] at *
  omega

def WindowCriterion (r : Nat → Int) : Prop :=
  ∃ N : Nat, ∀ n ≥ N, (F r n+2*G r n)%4=0

def PureRayCriterion (r : Nat → Int) : Prop :=
  ∃ N : Nat, ∀ n ≥ N, (r (n+32)-r n)%4=0 ∧ alt r n 16%4=0

-- Summing the exact primitive-count recurrences over 16 two-step shifts.
theorem C_delta32 (C P S r : Nat → Int) (n : Nat)
    (hn : 2≤n)
    (hs : ∀ j ≥ 2, S j = 2+4*r j)
    (hp : ∀ j, P (j+2)=P j+S (j+2))
    (hc : ∀ j, C (j+2)=C j-S (j+2)+2*S j+2*P j) :
    (C (n+32)-C n-4*F r n)%16=0 := by
  have hs0 := hs n (by omega)
  have hc0 := hc n
  have hp0 := hp n
  have hs1 := hs (n+2) (by omega)
  have hc1 := hc (n+2)
  have hp1 := hp (n+2)
  have hs2 := hs (n+4) (by omega)
  have hc2 := hc (n+4)
  have hp2 := hp (n+4)
  have hs3 := hs (n+6) (by omega)
  have hc3 := hc (n+6)
  have hp3 := hp (n+6)
  have hs4 := hs (n+8) (by omega)
  have hc4 := hc (n+8)
  have hp4 := hp (n+8)
  have hs5 := hs (n+10) (by omega)
  have hc5 := hc (n+10)
  have hp5 := hp (n+10)
  have hs6 := hs (n+12) (by omega)
  have hc6 := hc (n+12)
  have hp6 := hp (n+12)
  have hs7 := hs (n+14) (by omega)
  have hc7 := hc (n+14)
  have hp7 := hp (n+14)
  have hs8 := hs (n+16) (by omega)
  have hc8 := hc (n+16)
  have hp8 := hp (n+16)
  have hs9 := hs (n+18) (by omega)
  have hc9 := hc (n+18)
  have hp9 := hp (n+18)
  have hs10 := hs (n+20) (by omega)
  have hc10 := hc (n+20)
  have hp10 := hp (n+20)
  have hs11 := hs (n+22) (by omega)
  have hc11 := hc (n+22)
  have hp11 := hp (n+22)
  have hs12 := hs (n+24) (by omega)
  have hc12 := hc (n+24)
  have hp12 := hp (n+24)
  have hs13 := hs (n+26) (by omega)
  have hc13 := hc (n+26)
  have hp13 := hp (n+26)
  have hs14 := hs (n+28) (by omega)
  have hc14 := hc (n+28)
  have hp14 := hp (n+28)
  have hs15 := hs (n+30) (by omega)
  have hc15 := hc (n+30)
  have hs16 := hs (n+32) (by omega)
  simp [F, alt, Nat.add_assoc] at *
  omega

-- W is the even-ray convolution sum, adding one term whenever n grows by two.
theorem W_delta32 (W S r : Nat → Int) (n : Nat) (hn : 2≤n)
    (hs : ∀ j ≥ 2, S j = 2+4*r j)
    (hw : ∀ j ≥ 2, W (j+2)=W j+S (2*j+2)) :
    W (n+32)-W n=32+4*G r n := by
  have hw0 := hw n (by omega)
  have hs0 := hs (2*n+2) (by omega)
  have hw1 := hw (n+2) (by omega)
  have hs1 := hs (2*(n+2)+2) (by omega)
  have hw2 := hw (n+4) (by omega)
  have hs2 := hs (2*(n+4)+2) (by omega)
  have hw3 := hw (n+6) (by omega)
  have hs3 := hs (2*(n+6)+2) (by omega)
  have hw4 := hw (n+8) (by omega)
  have hs4 := hs (2*(n+8)+2) (by omega)
  have hw5 := hw (n+10) (by omega)
  have hs5 := hs (2*(n+10)+2) (by omega)
  have hw6 := hw (n+12) (by omega)
  have hs6 := hs (2*(n+12)+2) (by omega)
  have hw7 := hw (n+14) (by omega)
  have hs7 := hs (2*(n+14)+2) (by omega)
  have hw8 := hw (n+16) (by omega)
  have hs8 := hs (2*(n+16)+2) (by omega)
  have hw9 := hw (n+18) (by omega)
  have hs9 := hs (2*(n+18)+2) (by omega)
  have hw10 := hw (n+20) (by omega)
  have hs10 := hs (2*(n+20)+2) (by omega)
  have hw11 := hw (n+22) (by omega)
  have hs11 := hs (2*(n+22)+2) (by omega)
  have hw12 := hw (n+24) (by omega)
  have hs12 := hs (2*(n+24)+2) (by omega)
  have hw13 := hw (n+26) (by omega)
  have hs13 := hs (2*(n+26)+2) (by omega)
  have hw14 := hw (n+28) (by omega)
  have hs14 := hs (2*(n+28)+2) (by omega)
  have hw15 := hw (n+30) (by omega)
  have hs15 := hs (2*(n+30)+2) (by omega)
  simp [G, win, Nat.mul_add, Nat.add_assoc] at *
  omega

-- Full algebraic difference bridge from the coefficient reduction and the
-- literal dyadic count recurrences.  The remaining number-theory and
-- formal-series obligations are proved in the accompanying manuscript.
theorem difference128 (M C P S W r : Nat → Int)
    (hm : ∀ n ≥ 3, (M n-(24*C n+16*W n+polynomial n))%128=0)
    (hs : ∀ j ≥ 2, S j = 2+4*r j)
    (hp : ∀ j, P (j+2)=P j+S (j+2))
    (hc : ∀ j, C (j+2)=C j-S (j+2)+2*S j+2*P j)
    (hw : ∀ j ≥ 2, W (j+2)=W j+S (2*j+2)) :
    ∀ n ≥ 3, (M (n+32)-M n-96*(F r n+2*G r n))%128=0 := by
  intro n hn
  have h0 := hm n hn
  have h1 := hm (n+32) (by omega)
  have h2 := C_delta32 C P S r n (by omega) hs hp hc
  have h3 := W_delta32 W S r n (by omega) hs hw
  have h4 := polynomial_period32 n
  omega

-- The apparent cross-ray term is redundant in the eventual criterion.
theorem window_iff_pure_ray (r : Nat → Int) : WindowCriterion r ↔ PureRayCriterion r := by
  constructor
  · rintro ⟨N,h⟩
    have hF2 : ∀ n ≥ N, win r (n+2) 2 16%2=0 := by
      intro n hn
      have hh := h n hn
      have he := F_mod2 r n
      omega
    have hp2 : ∀ m ≥ N+2, (r (m+32)-r m)%2=0 := by
      intro m hm
      let n := m-2
      have hn : N≤n := by dsimp [n]; omega
      have he : n+2=m := by dsimp [n]; omega
      have he2 : n+34=m+32 := by dsimp [n]; omega
      have ha := hF2 n hn
      have hb := hF2 (n+2) (by omega)
      have hc := win_shift r n
      rw [he, he2] at hc
      have hd : n+2+2=n+4 := by omega
      rw [hd] at hb
      rw [he] at ha
      omega
    have hf4 : ∀ n ≥ N+2, F r n%4=0 := by
      intro n hn
      have hh := h n (by omega)
      have hg := G_even_of_period32 r (N+2) n hn hp2
      omega
    have hp4 : ∀ m ≥ N+4, (r (m+32)-r m)%4=0 := by
      intro m hm
      let n := m-2
      have hn : N+2≤n := by dsimp [n]; omega
      have he : n+2=m := by dsimp [n]; omega
      have he2 : n+34=m+32 := by dsimp [n]; omega
      have ha := hf4 n hn
      have hb := hf4 (n+2) (by omega)
      have hc := F_add_shift r n
      rw [he, he2] at hc
      rw [he] at hb
      have hh := hp2 n hn
      omega
    refine ⟨N+4, ?_⟩
    intro n hn
    have hp := hp4 n hn
    have hf := hf4 n (by omega)
    unfold F at hf
    exact ⟨hp, by omega⟩
  · rintro ⟨N,h⟩
    refine ⟨N, ?_⟩
    intro n hn
    have hp2 : ∀ m ≥ N, (r (m+32)-r m)%2=0 := by
      intro m hm
      have hh := (h m hm).1
      omega
    have hg := G_even_of_period32 r N n hn hp2
    have hh := h n hn
    unfold F
    omega

-- This is the literal eventual-mod-128 conclusion once the finite
-- coefficient reduction is connected to the arithmetic divisor sums.
theorem eventual128_iff_pure_ray (M r : Nat → Int)
    (h : ∀ n ≥ 3, (M (n+32)-M n-96*(F r n+2*G r n))%128=0) :
    (∃ N : Nat, ∀ n ≥ N, (M (n+32)-M n)%128=0) ↔ PureRayCriterion r := by
  rw [← window_iff_pure_ray]
  constructor
  · rintro ⟨N,hN⟩
    refine ⟨N+3, ?_⟩
    intro n hn
    have hh := h n (by omega)
    have hm := hN n (by omega)
    omega
  · rintro ⟨N,hN⟩
    refine ⟨N+3, ?_⟩
    intro n hn
    have hh := h n (by omega)
    have hm := hN n (by omega)
    omega

#print axioms C_delta32
#print axioms W_delta32
#print axioms difference128
#print axioms combine128
#print axioms polynomial_period32
#print axioms alt_add_shift
#print axioms F_mod2
#print axioms G_even_of_period32
#print axioms window_iff_pure_ray
#print axioms eventual128_iff_pure_ray
end DyadicWindow11
