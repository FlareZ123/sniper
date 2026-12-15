import Lean.Elab.Tactic.Omega

/-- Two integers of the same parity cannot have product congruent to 2 mod 4. -/
theorem same_parity_prod_not_two (u v : Int)
    (hs : (u + v) % 2 = 0) (hp : (u * v) % 4 = 2) : False := by
  have hu0 : 0 ≤ u % 4 := Int.emod_nonneg u (by decide)
  have hu1 : u % 4 < 4 := Int.emod_lt u (by decide)
  have hv0 : 0 ≤ v % 4 := Int.emod_nonneg v (by decide)
  have hv1 : v % 4 < 4 := Int.emod_lt v (by decide)
  have hu : u % 4 = 0 ∨ u % 4 = 1 ∨ u % 4 = 2 ∨ u % 4 = 3 := by omega
  have hv : v % 4 = 0 ∨ v % 4 = 1 ∨ v % 4 = 2 ∨ v % 4 = 3 := by omega
  have hmul := Int.mul_emod u v 4
  rw [hp] at hmul
  rcases hu with hu | hu | hu | hu <;>
  rcases hv with hv | hv | hv | hv <;>
  rw [hu, hv] at hmul <;>
  simp at hmul <;>
  omega

/-- An odd factor is invertible modulo four: if h and w are odd and zh=2w,
then z is 2 modulo four. -/
theorem odd_factor_two_mod_four (z h w : Int)
    (hh : h % 4 = 1) (hw : w % 2 = 1) (heq : z * h = 2 * w) : z % 4 = 2 := by
  have hm := Int.mul_emod z h 4
  rw [hh] at hm
  have hz : (z * h) % 4 = (2 * w) % 4 := by rw [heq]
  rw [hz] at hm
  have hw4 : (2 * w) % 4 = 2 := by omega
  rw [hw4] at hm
  omega

/-- Vieta obstruction for the ordinary-distance four-block quotient.
A,B,C,D are half the four block sizes; only B,C,D need be odd. -/
theorem no_four_block_vieta_when_bcd_two_mod_four
    (A B C D u v s t : Int)
    (hB : B % 2 = 1) (hC : C % 2 = 1) (hD : D % 2 = 1)
    (h2 : 4*(u*v) + 4*((u+v)*(s+t+1)) + (2*s+1)*(2*t+1) =
      1 + 4*(A*B) + 4*(A*D) + 4*(C*D) - 4*A - 4*B - 4*C - 4*D - 8*(B*C))
    (h3 : 2*((u+v)*((2*s+1)*(2*t+1))) + 4*((u*v)*(2*s+2*t+2)) =
      -(16*(A*B*C) + 4*(A*B) + 4*(A*D) + 8*(B*C*D) - 8*(B*C) - 2*B + 4*(C*D) - 2*D))
    (h4 : 4*((u*v)*((2*s+1)*(2*t+1))) = 8*(B*C*D*(1-2*A))) : False := by
  have q2mod :
      (1 + 4*(A*B) + 4*(A*D) + 4*(C*D) - 4*A - 4*B - 4*C - 4*D - 8*(B*C)) % 4 = 1 := by omega
  have hOddProd : ((2*s+1)*(2*t+1)) % 4 = 1 := by omega
  have q3mod :
      (16*(A*B*C) + 4*(A*B) + 4*(A*D) + 8*(B*C*D) - 8*(B*C) - 2*B + 4*(C*D) - 2*D) % 4 = 0 := by omega
  have q3negmod :
      (-(16*(A*B*C) + 4*(A*B) + 4*(A*D) + 8*(B*C*D) - 8*(B*C) - 2*B + 4*(C*D) - 2*D)) % 4 = 0 := by omega
  have h3div :
      (2*((u+v)*((2*s+1)*(2*t+1))) + 4*((u*v)*(2*s+2*t+2))) % 4 = 0 := by rw [h3]; exact q3negmod
  have hsecond : (4*((u*v)*(2*s+2*t+2))) % 4 = 0 := by
    have hm := Int.mul_emod 4 ((u*v)*(2*s+2*t+2)) 4
    omega
  have hadd := Int.add_emod (2*((u+v)*((2*s+1)*(2*t+1))))
    (4*((u*v)*(2*s+2*t+2))) 4
  have hfirst : (2*((u+v)*((2*s+1)*(2*t+1)))) % 4 = 0 := by
    rw [h3div, hsecond] at hadd
    omega
  have hSumEven : (u+v) % 2 = 0 := by
    have hm := Int.mul_emod (2*(u+v)) ((2*s+1)*(2*t+1)) 4
    have hfirst' : (2*(u+v)*((2*s+1)*(2*t+1))) % 4 = 0 := by
      simpa [Int.mul_assoc] using hfirst
    rw [hOddProd, hfirst'] at hm
    omega
  have hW : (B*C*D*(1-2*A)) % 2 = 1 := by
    have hBC : (B*C) % 2 = 1 := by
      have hm := Int.mul_emod B C 2
      rw [hB, hC] at hm
      omega
    have hBCD : (B*C*D) % 2 = 1 := by
      have hm := Int.mul_emod (B*C) D 2
      rw [hBC, hD] at hm
      omega
    have hA : (1-2*A) % 2 = 1 := by omega
    have hm := Int.mul_emod (B*C*D) (1-2*A) 2
    rw [hBCD, hA] at hm
    omega
  have hDiv : (u*v)*((2*s+1)*(2*t+1)) = 2*(B*C*D*(1-2*A)) := by
    have h4' : 4*((u*v)*((2*s+1)*(2*t+1))) = 8*(B*C*D*(1-2*A)) := by
      simpa [Int.mul_assoc] using h4
    omega
  have hProd : (u*v) % 4 = 2 :=
    odd_factor_two_mod_four (u*v) ((2*s+1)*(2*t+1)) (B*C*D*(1-2*A)) hOddProd hW hDiv
  exact same_parity_prod_not_two u v hSumEven hProd

#print axioms no_four_block_vieta_when_bcd_two_mod_four
