import Lean

namespace AdditiveBooleanSpectrum43

def hEmpty : Int := 1
def hQ (a x : Int) : Int := 1 + a * x
def hR (b y : Int) : Int := 1 + b * y
def hQR (a b x y c z : Int) : Int := 1 + a * x + b * y + c * z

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

/-- The divisor-lattice chain 1 | 2 | 4, with independent image-order terms. -/
def hC1 : Int := 1
def hC2 (a x : Int) : Int := 1 + a * x
def hC4 (a x c z : Int) : Int := 1 + a * x + c * z
def deltaC2 (h1 h2 : Int) : Int := h2 - h1
def deltaC4 (h2 h4 : Int) : Int := h4 - h2

theorem delta_c2_exact (a x : Int) : deltaC2 hC1 (hC2 a x) = a * x := by
  dsimp [deltaC2, hC1, hC2]
  omega

theorem delta_c4_exact (a x c z : Int) : deltaC4 (hC2 a x) (hC4 a x c z) = c * z := by
  dsimp [deltaC4, hC2, hC4]
  omega

theorem reconstruct_c4 (h1 h2 h4 : Int) :
    h4 = h1 + deltaC2 h1 h2 + deltaC4 h2 h4 := by
  dsimp [deltaC2, deltaC4]
  omega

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

def homC2C4 : Fin 3 := 2
def homC4C4 : Fin 3 := 4
def additiveC2C4 : Fin 3 := homC2C4 - 1
def additiveC4C4 : Fin 3 := homC4C4 - homC2C4

example : additiveC2C4 = 1 := by decide
example : additiveC4C4 = 2 := by decide

end AdditiveBooleanSpectrum43

#print axioms AdditiveBooleanSpectrum43.delta_q_exact
#print axioms AdditiveBooleanSpectrum43.delta_qr_exact
#print axioms AdditiveBooleanSpectrum43.reconstruct_qr
#print axioms AdditiveBooleanSpectrum43.delta_c4_exact
