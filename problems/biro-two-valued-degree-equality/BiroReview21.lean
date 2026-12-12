import Std
namespace BiroReview21

-- The first scalar obstruction is a complete finite-field statement,
-- not merely a check of the candidate c3 obtained by hand.
theorem p23_no_scaled_square (c s : Fin 23) (hc : c ≠ 0)
    (h1 : 2*11*c+20*20=5*s)
    (h2 : 4*20*c=10*s) (h3 : 3*c*c=10*s) : False := by
  exact (by decide : ∀ c s : Fin 23, c ≠ 0 →
    2*11*c+20*20=5*s → 4*20*c=10*s → 3*c*c=10*s → False) c s hc h1 h2 h3

-- Every Abel coefficient is forced (the variables are arbitrary field
-- residues). The equations below are the literal first six convolution
-- equations of 16*w*w'+35*w+18*(Y-1)=0, plus the initial value.
theorem p41_abel_forced (a b c d e f g : Fin 41)
    (h0 : 7*a+1=0)
    (h1 : 16*a*b+35*a=18)
    (h2 : 16*(2*a*c+b*b)+35*b+18=0)
    (h3 : 16*(3*a*d+3*b*c)+35*c=0)
    (h4 : 16*(4*a*e+4*b*d+2*c*c)+35*d=0)
    (h5 : 16*(5*a*f+5*b*e+5*c*d)+35*e=0)
    (h6 : 16*(6*a*g+6*b*f+6*c*e+3*d*d)+35*f=0) :
    a=35 ∧ b=13 ∧ c=30 ∧ d=8 ∧ e=29 ∧ f=8 ∧ g=7 := by
  have ha := (by decide : ∀ a : Fin 41, 7*a+1=0 → a=35) a h0
  subst a
  have hb := (by decide : ∀ b : Fin 41, 16*35*b+35*35=18 → b=13) b h1
  subst b
  have hc := (by decide : ∀ c : Fin 41, 16*(2*35*c+13*13)+35*13+18=0 → c=30) c h2
  subst c
  have hd := (by decide : ∀ d : Fin 41, 16*(3*35*d+3*13*30)+35*30=0 → d=8) d h3
  subst d
  have he := (by decide : ∀ e : Fin 41, 16*(4*35*e+4*13*8+2*30*30)+35*8=0 → e=29) e h4
  subst e
  have hf := (by decide : ∀ f : Fin 41, 16*(5*35*f+5*13*29+5*30*8)+35*29=0 → f=8) f h5
  subst f
  have hg := (by decide : ∀ g : Fin 41, 16*(6*35*g+6*13*8+6*30*29+3*8*8)+35*8=0 → g=7) g h6
  subst g
  decide

theorem p41_abel_impossible (a b c d e f : Fin 41)
    (h0 : 7*a+1=0)
    (h1 : 16*a*b+35*a=18)
    (h2 : 16*(2*a*c+b*b)+35*b+18=0)
    (h3 : 16*(3*a*d+3*b*c)+35*c=0)
    (h4 : 16*(4*a*e+4*b*d+2*c*c)+35*d=0)
    (h5 : 16*(5*a*f+5*b*e+5*c*d)+35*e=0)
    (h6 : 16*(6*a*0+6*b*f+6*c*e+3*d*d)+35*f=0) : False := by
  have h := (p41_abel_forced a b c d e f 0 h0 h1 h2 h3 h4 h5 h6).2.2.2.2.2.2
  omega

-- Literal reduced indicator polynomial of degree 14 on F_19^*.
-- The highest coefficient is nonzero and no normalization is implicit.
def witnessCoeffs : List (Fin 19) := [11,0,8,0,15,0,17,0,16,0,8,0,17,0,4]
def evalPoly (a : Fin 19) : List (Fin 19) → Fin 19
  | [] => 0
  | b::l => b + a*evalPoly a l
def witness (a : Fin 19) : Fin 19 := evalPoly a witnessCoeffs

theorem witness_degree : witnessCoeffs.length=15 ∧ witnessCoeffs.getLast?=some 4 ∧ (4 : Fin 19)≠0 := by decide

theorem witness_fiber (a : Fin 19) (ha : a≠0) :
    witness a = (if a*a=1 ∨ a*a=9 ∨ a*a=17 ∨ a*a=11 then 1 else 0) := by
  exact (by decide : ∀ a : Fin 19, a≠0 → witness a = (if a*a=1 ∨ a*a=9 ∨ a*a=17 ∨ a*a=11 then 1 else 0)) a ha

theorem witness_two_values : (∀ a : Fin 19, a≠0 → witness a=0 ∨ witness a=1) ∧ witness 1=1 ∧ witness 2=0 := by decide

-- The exact prime norm inequality implies a simpler order bound for any
-- exponent denominator; this is its cleared-denominator power form.
-- N is the absolute integer norm, t the reduced order, phi the degree,
-- s the number of distinct embeddings vanishing mod p.
theorem norm_order_bound (p t phi s N : Nat) (hdvd : p^s ∣ N)
    (hN : 0<N) (hA : N^2*(4*phi)^phi≤(t^2)^phi) :
    p^(2*s)*(4*phi)^phi≤t^(2*phi) := by
  have hdiv : p^s≤N := Nat.le_of_dvd hN hdvd
  have hh : p^s*p^s≤N*N := Nat.mul_le_mul hdiv hdiv
  have hm := Nat.mul_le_mul_right ((4*phi)^phi) hh
  rw [← Nat.pow_add,← Nat.pow_two N] at hm
  rw [← Nat.pow_mul] at hA
  have hs : s+s=2*s := by omega
  rw [hs] at hm
  exact Nat.le_trans hm hA

#print axioms witness_degree
#print axioms witness_fiber
#print axioms witness_two_values
#print axioms norm_order_bound
#print axioms p23_no_scaled_square
#print axioms p41_abel_forced
#print axioms p41_abel_impossible
end BiroReview21
