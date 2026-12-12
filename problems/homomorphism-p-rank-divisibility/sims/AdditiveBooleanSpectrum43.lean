import Lean

namespace AdditiveBooleanSpectrum43

/-- The four source coordinates for the Boolean lattice on two primes. -/
def hEmpty : Int := 1
def hQ (a x : Int) : Int := 1 + a * x
def hR (b y : Int) : Int := 1 + b * y
def hQR (a b x y c z : Int) : Int := 1 + a * x + b * y + c * z

/-- Additive Boolean/Mobius coordinates; no inverses are used. -/
def deltaQ (h0 hq : Int) : Int := hq - h0
def deltaR (h0 hr : Int) : Int := hr - h0
def deltaQR (h0 hq hr hqr : Int) : Int := hqr - hq - hr + h0

theorem delta_q_exact (a x : Int) : deltaQ hEmpty (hQ a x) = a * x := by
  dsimp [deltaQ, hEmpty, hQ]
  omega

theorem delta_r_exact (b y : Int) : deltaR hEmpty (hR b y) = b * y := by
  dsimp [deltaR, hEmpty, hR]
  omega

theorem delta_qr_exact (a b x y c z : Int) :
    deltaQR hEmpty (hQ a x) (hR b y) (hQR a b x y c z) = c * z := by
  dsimp [deltaQR, hEmpty, hQ, hR, hQR]
  omega

theorem reconstruct_qr (h0 hq hr hqr : Int) :
    hqr = h0 + deltaQ h0 hq + deltaR h0 hr + deltaQR h0 hq hr hqr := by
  dsimp [deltaQ, deltaR, deltaQR]
  omega

/-- D8 has six elements of order dividing 2, one of order dividing 7,
    and six of order dividing 14. These are the resulting residues mod 3. -/
def homC2D8 : Fin 3 := 6
def homC7D8 : Fin 3 := 1
def homC14D8 : Fin 3 := 6
def additiveQ : Fin 3 := homC2D8 - 1
def additiveR : Fin 3 := homC7D8 - 1
def additiveQR : Fin 3 := homC14D8 - homC2D8 - homC7D8 + 1

example : homC2D8 = 0 := by decide
example : homC7D8 = 1 := by decide
example : homC14D8 = 0 := by decide
example : additiveQ = 2 := by decide
example : additiveR = 0 := by decide
example : additiveQR = 0 := by decide
example : forall x : Fin 3, (0 : Fin 3) * x != 1 := by decide

end AdditiveBooleanSpectrum43

#print axioms AdditiveBooleanSpectrum43.delta_q_exact
#print axioms AdditiveBooleanSpectrum43.delta_qr_exact
#print axioms AdditiveBooleanSpectrum43.reconstruct_qr
