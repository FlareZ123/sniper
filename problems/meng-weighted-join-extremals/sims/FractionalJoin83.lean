import Std

namespace FractionalJoin83

/-- Three masses in the same class can preserve both squared norms at a
stationary point, using the common affine relation between squared entries. -/
theorem three_mass_moment (a b k x1 x2 x3 y1 y2 y3 : Rat)
    (hb : b ≠ 0)
    (h1 : a*x1+b*y1=k) (h2 : a*x2+b*y2=k) (h3 : a*x3+b*y3=k) :
    let d1 := x2-x3
    let d2 := x3-x1
    let d3 := x1-x2
    d1+d2+d3=0 ∧ d1*x1+d2*x2+d3*x3=0 ∧ d1*y1+d2*y2+d3*y3=0 := by
  dsimp
  constructor
  · grind
  constructor
  · grind
  · have h : b*((x2-x3)*y1+(x3-x1)*y2+(x1-x2)*y3)=0 := by grind
    grind

/-- Exact normalized two-Rayleigh rounding error after stationary cancellation. -/
theorem stationary_error (L Q R D E : Rat) (hD : 1+D ≠ 0) (hE : 1+E ≠ 0) :
    (L+Q)/(1+D)+(-L+R)/(1+E) =
      L*(E-D)/((1+D)*(1+E))+Q/(1+D)+R/(1+E) := by
  grind

/-- Unnormalised positive rational coronal arithmetic. z=p/q. -/
def coronal (p q code : Nat) : Nat → Option (Nat × Nat)
  | 0 => if p>0 then some (q,p) else none
  | n+1 => (coronal p q code n).bind fun (u,v) =>
      if (code / 2^n) % 2 = 1 then
        if p*v>q*u then some ((p+2*q)*u+q*v,p*v-q*u) else none
      else some (u*p+v*q,v*p)

def upper (code d num : Nat) : Bool :=
  match coronal num 100000 code 6 with
  | none => false
  | some (u,v) => decide (num>d*100000 ∧ v>0 ∧ 441*u*100000 ≤ 700*(num-d*100000)*v)

def row (p : Nat × Nat × Nat) : Bool :=
  upper p.1 0 p.2.1 && upper (63-p.1) 1 p.2.2 && decide (p.2.1+p.2.2 ≤ 950570)

def rows : List (Nat × Nat × Nat) := [
 (0, 210001, 676497), (1, 231667, 653568), (2, 257458, 632385), (3, 291926, 612232),
 (4, 283512, 613668), (5, 312568, 591860), (6, 342709, 572213), (7, 377076, 553899),
 (8, 308452, 598254), (9, 333086, 574863), (10, 359621, 553667), (11, 390599, 533751),
 (12, 386082, 535579), (13, 412826, 514008), (14, 440477, 495205), (15, 470920, 478087),
 (16, 331992, 586980), (17, 353146, 562278), (18, 376579, 539762), (19, 404468, 518438),
 (20, 400603, 520513), (21, 425223, 497149), (22, 451094, 476653), (23, 479884, 457829),
 (24, 424343, 505780), (25, 446086, 480532), (26, 469378, 458230), (27, 495649, 437549),
 (28, 493121, 440282), (29, 516649, 417710), (30, 541188, 399064), (31, 567889, 382681),
 (32, 354183, 580489), (33, 372599, 554958), (34, 393410, 531586), (35, 418544, 509324),
 (36, 415235, 511569), (37, 437875, 486974), (38, 462021, 465273), (39, 489174, 445187),
 (40, 437216, 496328), (41, 457526, 469579), (42, 479491, 445748), (43, 504436, 423388),
 (44, 502101, 426543), (45, 524643, 401748), (46, 548300, 381085), (47, 574157, 362714),
 (48, 458893, 487181), (49, 477145, 458913), (50, 497120, 433505), (51, 520001, 409362),
 (52, 517961, 413003), (53, 538919, 385768), (54, 561123, 362824), (55, 585559, 342120),
 (56, 539088, 399795), (57, 558227, 369950), (58, 578697, 344508), (59, 601386, 321168),
 (60, 599839, 326537), (61, 620700, 300498), (62, 642567, 281401), (63, 666197, 265871)]

set_option maxRecDepth 10000 in
set_option maxHeartbeats 2000000 in
theorem complete_code_census : rows.map (fun p => p.1) = List.range 64 ∧ rows.all row = true := by decide

/-- Fractional witness quotient Collatz inequalities, denominators cleared. -/
theorem witness_plus :
    let x0 : Nat := 52346132
    let x1 : Nat := 75752161
    let x2 : Nat := 82356980
    let x3 : Nat := 10000000
    x0>0 ∧ x1>0 ∧ x2>0 ∧ x3>0 ∧
    500*(630*x1+63*x2+189*x3) ≥ 523461*x0 ∧
    50000*(2*x0+8*x1+x2) ≥ 523461*x1 ∧
    100000*(x0+5*x1) ≥ 523461*x2 ∧
    100000*x0 ≥ 523461*x3 := by decide

/-- Complementary quotient, denominators cleared including negative diagonal. -/
theorem witness_minus :
    let x0 : Nat := 17398974
    let x1 : Nat := 11158847
    let x2 : Nat := 10000000
    let x3 : Nat := 20498231
    x0>0 ∧ x1>0 ∧ x2>0 ∧ x3>0 ∧
    500*(200*x0+630*x1+63*x2+189*x3) ≥ 431463*x0 ∧
    50000*(2*x0+3*x3) ≥ 431463*x1 ∧
    50000*(2*x0+3*x3) ≥ 481463*x2 ∧
    50000*(2*x0+10*x1+x2+x3) ≥ 431463*x3 := by decide

theorem strict_gap : (523461+431463-950570 : Nat)>4000 := by decide

#print axioms three_mass_moment
#print axioms stationary_error
#print axioms complete_code_census
#print axioms witness_plus
#print axioms witness_minus
#print axioms strict_gap
end FractionalJoin83
