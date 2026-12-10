import Std

def C2 (n : Int) : Int := n * (n - 1) / 2
def C3 (n : Int) : Int := n * (n - 1) * (n - 2) / 6

def separator (a b c : Int) : Int :=
  -12*a - 16*b - 12*C2 c + 9*C3 c + 16*b*c - 4*b*C2 c +
  12*a*c - 6*a*b*c + 12*C2 a - 12*C2 a*c + 12*C2 a*b

theorem separator_nonpositive :
    ∀ a : Fin 3, ∀ b : Fin 2, ∀ c : Fin 5,
      separator (Int.ofNat a.val) (Int.ofNat b.val) (Int.ofNat c.val) ≤ 0 := by decide

def pairing (r : Rat) : Rat :=
  -24*15 -16*15 -72*(1+6*r) +64*7 +96*7 +12*7 +36*(3*r)
  -24*(2+r) -48*(2+r) -48*3 +12*(1+2*r)

theorem separator_pairing (r : Rat) : pairing r = 256 - 372*r := by
  simp [pairing]
  grind

theorem sharp_boundary : pairing (64/93) = 0 := by
  rw [separator_pairing]
  grind

-- For r=3, the cubic base tensor is all three single-factor cubes
-- plus the cubes of all three pair sums, coordinatewise.
theorem latent_three (a b c d e f g h i : Int) :
    a*d*g + b*e*h + c*f*i +
    (a+b)*(d+e)*(g+h) + (a+c)*(d+f)*(g+i) + (b+c)*(e+f)*(h+i) =
    (a*d+b*e+c*f)*(g+h+i) + (a*g+b*h+c*i)*(d+e+f) +
    (d*g+e*h+f*i)*(a+b+c) := by grind

-- r=4: the singles have coefficient zero.
theorem latent_four (a b c d e f g h i j k l : Int) :
    (a+b)*(e+f)*(i+j) + (a+c)*(e+g)*(i+k) + (a+d)*(e+h)*(i+l) +
    (b+c)*(f+g)*(j+k) + (b+d)*(f+h)*(j+l) + (c+d)*(g+h)*(k+l) =
    (a*e+b*f+c*g+d*h)*(i+j+k+l) + (a*i+b*j+c*k+d*l)*(e+f+g+h) +
    (e*i+f*j+g*k+h*l)*(a+b+c+d) := by grind

#print axioms separator_nonpositive
#print axioms separator_pairing
#print axioms sharp_boundary
#print axioms latent_three
#print axioms latent_four
