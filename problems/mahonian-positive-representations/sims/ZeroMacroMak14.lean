import Std

namespace ZeroMacroMak14

theorem oppositeSumsZero (h l c : Int)
    (q1 : 9*h + l + 6*c = 0)
    (q2 : 4*h + 4*l + 8*c = 0)
    (q3 : h + 9*l + 6*c = 0) : h = 0 ∧ l = 0 ∧ c = 0 := by
  omega

def bit (b : Bool) : Int := if b then 1 else 0
def orient (asc : Bool) : Int := if asc then 1 else -1
def pair (u v asc : Bool) (h l c : Int) : Int :=
  if u && v then h * orient asc
  else if !u && !v then l * orient asc
  else c * (bit v - bit u)

theorem pairDecompose (u v asc : Bool) (h l c : Int)
    (mixed : u ≠ v → asc = v) :
    pair u v asc h l c = l * orient asc +
      (if u && v then (h-l) * orient asc else 0) +
      (c-l) * (bit v - bit u) := by
  cases u <;> cases v <;> cases asc <;> simp_all [pair,orient,bit] <;> omega

def crossSum (u : Bool) : List Bool → Int
  | [] => 0
  | v :: vs => bit v - bit u + crossSum v vs

def lastBit (u : Bool) : List Bool → Bool
  | [] => u
  | v :: vs => lastBit v vs

theorem telescope (u : Bool) (vs : List Bool) :
    crossSum u vs = bit (lastBit u vs) - bit u := by
  induction vs generalizing u with
  | nil => simp [crossSum,lastBit]
  | cons v vs ih => simp only [crossSum,lastBit,ih]; omega

def gaugeSum (f : Bool → Int) (u : Bool) : List Bool → Int
  | [] => 0
  | v :: vs => f v - f u + gaugeSum f v vs

theorem gaugeTelescope (f : Bool → Int) (u : Bool) (vs : List Bool) :
    f u + gaugeSum f u vs - f (lastBit u vs) = 0 := by
  induction vs generalizing u with
  | nil => simp [gaugeSum,lastBit]
  | cons v vs ih => simp only [gaugeSum,lastBit]; have h := ih v; omega

def A0 : Array (Array Int) := #[
  #[0,0,0,0,1,0,2,-2], #[0,0,0,1,0,0,0,-1],
  #[0,0,1,0,0,0,0,0], #[1,0,0,0,1,0,1,0],
  #[0,0,1,0,0,1,1,0], #[0,1,0,0,1,0,0,0],
  #[1,0,0,1,0,1,0,0], #[0,1,0,0,1,1,0,-1]]
def A1 : Array (Array Int) := #[
  #[0,0,0,0,1,0,0,0], #[0,0,0,1,0,0,0,0],
  #[0,0,1,0,0,0,-2,0], #[1,0,0,0,1,0,0,0],
  #[0,0,1,0,0,1,-1,0], #[0,1,0,0,1,0,0,2],
  #[1,0,0,1,0,1,0,0], #[0,1,0,0,1,1,0,1]]
def I0 : Array (Array Int) := #[
  #[2,-3,2,-2,-2,1,3,-1], #[3,-4,2,-4,-2,3,4,-2],
  #[0,0,1,0,0,0,0,0], #[-1,2,-1,1,1,0,-1,0],
  #[-3,4,-2,4,2,-2,-4,2], #[-1,1,-1,1,1,-1,-1,1],
  #[1,-1,0,-1,0,1,1,-1], #[-1,1,-1,1,1,0,-1,0]]
def I1 : Array (Array Int) := #[
  #[-1,0,0,1,0,0,0,0], #[-3,2,0,2,0,-1,-2,2],
  #[-2,2,-1,2,2,0,-2,0], #[0,1,0,0,0,0,0,0],
  #[1,0,0,0,0,0,0,0], #[1,-1,0,-1,0,0,1,0],
  #[-1,1,-1,1,1,0,-1,0], #[1,-1,0,-1,0,1,1,-1]]
def mulEntry (a b : Array (Array Int)) (i j : Nat) : Int :=
  (List.range 8).foldl (fun s k => s + a[i]![k]! * b[k]![j]!) 0
set_option maxRecDepth 8192 in
theorem inverse0 : ∀ i j : Fin 8,
    mulEntry I0 A0 i.val j.val = if i = j then 1 else 0 := by decide
set_option maxRecDepth 8192 in
theorem inverse1 : ∀ i j : Fin 8,
    mulEntry I1 A1 i.val j.val = if i = j then 1 else 0 := by decide

theorem macroDivisibility (G b k : Int) (hb : b = 12*k)
    (h : G + 2*b = 0) : ∃ t : Int, G = 24*t := by
  exact ⟨-k, by omega⟩

end ZeroMacroMak14
#print axioms ZeroMacroMak14.oppositeSumsZero
#print axioms ZeroMacroMak14.pairDecompose
#print axioms ZeroMacroMak14.telescope
#print axioms ZeroMacroMak14.gaugeTelescope
#print axioms ZeroMacroMak14.inverse0
#print axioms ZeroMacroMak14.inverse1
#print axioms ZeroMacroMak14.macroDivisibility
