import Std
namespace NBEvenCap14FourCut139

def w0 : Rat := 2 / 15
def cut (k : Nat) : Rat :=
  168 / (26 * ((k : Rat) / 2) * (14 - (k : Rat) / 2) - 14)

def cutTriangle (k x y : Nat) : Bool :=
  let aa := 13 - (x : Rat)
  let bb := (y : Rat)
  let hh := 12 + (k : Rat) - 2 * (x : Rat)
  let den := 195 * hh - 14 * (aa ^ 2 + bb ^ 2) - 2 * aa * bb
  decide (0 < den ∧ cut k <= (26 * hh - (aa + bb) ^ 2) / den)

-- Exact three-node Rayleigh inequalities, including the previously omitted K=4 case.
theorem cut_floors :
    ([4, 6, 8, 10, 12] : List Nat).all
      (fun k => (List.range k).all
        (fun x => (List.range (k - x)).all (fun y => cutTriangle k x y))) = true := by
  decide +kernel

def e (k : Nat) : Rat := cut k - w0
def d4 : Rat := e 4 - e 6
def W4 : Rat := 2 / 4 - 2 / 6
def a4 : Rat := W4 - d4
def rho4 : Rat := a4 / 15
def ca4 : Rat := (a4 - rho4) / 10
def ck4 : Rat := 13 * a4 / 330
def f (m : Nat) : Rat := (m : Rat) * (15 - (m : Rat))

theorem four_cut_coefficients :
    0 < d4 ∧ 0 < a4 ∧ a4 <= 4 * d4 ∧ 0 <= ck4 ∧ ck4 <= ca4 := by
  decide +kernel

def massEndpoint (m : Nat) : Bool :=
  decide (a4 - d4 / 2 * (f m - 4) <= rho4 * (m : Rat))
def slopeEndpoint (m : Nat) : Bool :=
  decide ((a4 - rho4 * (m : Rat)) / (f m - 4) <= ck4)

theorem four_cut_mass_endpoints :
    (List.range 13).all (fun i => massEndpoint (i + 2)) = true := by
  decide +kernel

theorem four_cut_slope_endpoints :
    (List.range 13).all (fun i => slopeEndpoint (i + 2)) = true := by
  decide +kernel

def singletonEndpoint (b : Nat) : Bool :=
  decide (a4 - d4 / 2 * ((b : Rat) - 4) <= rho4 + ca4 * (14 - (b : Rat)))

theorem four_cut_singleton_endpoints :
    (List.range 6).all (fun i => singletonEndpoint (4 + 2 * i)) = true := by
  decide +kernel

#print axioms cut_floors
#print axioms four_cut_coefficients
#print axioms four_cut_mass_endpoints
#print axioms four_cut_slope_endpoints
#print axioms four_cut_singleton_endpoints

end NBEvenCap14FourCut139
