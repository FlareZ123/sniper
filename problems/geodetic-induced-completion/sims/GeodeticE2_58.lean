import Std
namespace GeodeticE2_58
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def k (t : Int) := 2*t+5
def K (t : Int) := 3*t+4
def h (t l : Int) := K t * k t + 1-l
def L (t : Int) := (t+2)*(2*t+3)
def fnum (t l : Int) := 3*K t*k t-K t-5*l

def arithmeticGate (t l : Int) : Bool :=
  decide (0 < l ∧ l < L t ∧ l % t = K t % t ∧
    (h t l*K t-k t*l) % (t*(t+1)) = 0 ∧
    fnum t l % (t+4) = 0 ∧
    0 ≤ fnum t l ∧ fnum t l ≤ (t+4)*(h t l-l-1))

def momentGate (t l : Int) : Bool :=
  let a := K t % t
  let b := a+t
  let m := k t*l
  let M := l*(k t-1+l)
  let H := h t l
  if t ≤ 4 then
    let z := a+2*t
    let zn := M-(a+b)*m+a*b*H
    let zd := (z-a)*(z-b)
    let nz := zn / zd
    let yn := m-a*H-(z-a)*nz
    decide (0 ≤ zn ∧ zn % zd = 0 ∧ 0 ≤ yn ∧ yn % t = 0 ∧ yn/t+nz ≤ H)
  else
    decide (M = (a+b)*m-a*b*H ∧ a*H ≤ m ∧ m ≤ b*H ∧ (m-a*H)%t = 0)

def candidates (t : Nat) : List Nat :=
  ((List.range ((L (Int.ofNat t)).toNat / t + 1)).map (fun q => q*t+(K (Int.ofNat t)).toNat%t)).filter (fun l => arithmeticGate (Int.ofNat t) (Int.ofNat l))

theorem candidates3 : candidates 3 = [16,37] := by decide
theorem candidates4 : candidates 4 = [16,56] := by decide
theorem candidates6 : candidates 6 = [22,64,106] := by decide
theorem candidates8 : candidates 8 = [28,100,172] := by decide
theorem candidates12 : candidates 12 = [352] := by decide
theorem candidates16 : candidates 16 = [52,324,596] := by decide
theorem candidates24 : candidates 24 = [1276] := by decide
theorem candidates48 : candidates 48 = [4852] := by decide

theorem allExcluded : ([3,4,6,8,12,16,24,48] : List Nat).all
    (fun t => (candidates t).all (fun l => !momentGate (Int.ofNat t) (Int.ofNat l))) = true := by decide

#print axioms candidates48
#print axioms allExcluded
end GeodeticE2_58
