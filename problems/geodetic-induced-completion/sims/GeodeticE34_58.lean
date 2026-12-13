import Std
namespace GeodeticE34_58
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def b (e t : Int) := e*(e+t)
def k (e t : Int) := b e t+1
def K (e t : Int) := b e t+t
def n (e t : Int) := K e t*k e t+1
def h (e t l : Int) := n e t-l
def L (e t : Int) := (t+e)*(e*(t+e-1)+1)
def fnum (e t l : Int) := (e+1)*K e t*k e t-K e t-(2*e+1)*l
def f (e t l : Int) := fnum e t l/(t+2*e)
def S1 (e t l : Int) := (h e t l*K e t-k e t*l)/t
def S2 (e t l : Int) := (h e t l*(K e t)^2-2*K e t*k e t*l+l*(b e t+l))/(t*t)
def m (e t l : Int) := S1 e t l/(t+1)
def m1 (e t l : Int) := k e t*l
def m2 (e t l : Int) := l*(b e t+l)
def levelMin (e t : Int) := K e t % t
def levelMax (e t : Int) := K e t-2*t

def uniformGate (e t : Int) : Bool :=
  decide (3 ≤ t ∧ (e^4*(e^2-1)) % t = 0 ∧
    t*t*(e-1) ≤ e*(e+1)*t+e^3)

def arithmeticGate (e t l : Int) : Bool :=
  decide (0 < l ∧ l < L e t ∧ l % t = K e t % t ∧
    (h e t l*K e t-k e t*l) % (t*(t+1)) = 0 ∧
    fnum e t l % (t+2*e) = 0 ∧
    0 ≤ fnum e t l ∧ fnum e t l ≤ (t+2*e)*(h e t l-l-1) ∧
    f e t l+l+1 ≤ m e t l)

def aggregateGate (e t l : Int) : Bool :=
  let U := S1 e t l
  let V := S2 e t l
  decide ((t+1)*(t*((t+1)*(k e t-2)+1)*V +
      ((t+1)*(K e t-l)-t*t*(k e t-2))*U-t*(K e t-l)*h e t l) ≤ t*U*U)

def localGate (e t l c : Int) : Bool :=
  let d := K e t-c
  let r := d/t
  let d2 := (k e t-2)*d+K e t-l
  let M := m e t l-r-d2/t
  let cd2 := l*(b e t-c)+(t-d)*c
  let Q := ((K e t-t)*d2-cd2)/t
  let W := t*Q-c*d2
  decide (0 ≤ d2 ∧ d2 % t = 0 ∧ 0 ≤ cd2 ∧ cd2 ≤ levelMax e t*d2 ∧
    ((K e t-t)*d2-cd2)%t = 0 ∧ 0 ≤ M ∧ 0 ≤ Q ∧ Q ≤ r*M ∧
    0 ≤ W ∧ W ≤ (r-1)*Q) &&
  (List.range r.toNat).all (fun j => decide (2*(Int.ofNat j)*Q-(Int.ofNat j)*(Int.ofNat j+1)*M ≤ W))

def levels (e t l : Int) : List Int :=
  ((List.range (((levelMax e t-levelMin e t)/t).toNat+1)).map
    (fun j => levelMin e t+t*Int.ofNat j)).filter (localGate e t l)

def adjacentPairs : List Int → List (Int × Int)
  | [] => []
  | [_] => []
  | x :: y :: xs => (x,y) :: adjacentPairs (y::xs)

def momentGate (e t l : Int) : Bool :=
  let a := levelMin e t
  let H := h e t l
  let U := m1 e t l
  let V := m2 e t l
  let lev := levels e t l
  match lev.head?, lev.getLast? with
  | some lo, some hi => decide (lo*H ≤ U ∧ U ≤ hi*H ∧
      V ≤ (lo+hi)*U-lo*hi*H ∧ (U-a*H)%t = 0 ∧
      (V-2*a*U+a*a*H)%(t*t) = 0 ∧
      ((V-2*a*U+a*a*H)/(t*t)-(U-a*H)/t)%2=0) &&
      (adjacentPairs lev).all (fun (x,y) => decide ((x+y)*U-x*y*H ≤ V))
  | _, _ => false

def candidates (e : Nat) : List (Int × Int) :=
  (((List.range (2*e+2)).map Int.ofNat).filter (uniformGate (Int.ofNat e))).flatMap
  (fun t =>
    let E := Int.ofNat e
    let ls := (List.range ((L E t/t).toNat+1)).map (fun q => Int.ofNat q*t+K E t%t)
    (ls.filter (fun l => arithmeticGate E t l && aggregateGate E t l && momentGate E t l)).map (fun l => (t,l)))

theorem e3NonSimp : candidates 3 = [(3,45),(3,54),(3,63),(3,72),(4,105)] := by decide
theorem e4NonSimp : candidates 4 = [(4,116),(4,136),(4,156)] := by decide
theorem e3_l72_levels : levels 3 3 72 = [0,3,6,9,12] := by decide
theorem e3_t4_levels : levels 3 4 105 = [1,5,9,13] := by decide

def regGate (e t : Int) : Bool :=
  decide (3 ≤ t ∧ K e t%t=0 ∧ n e t*K e t%(t*(t+1))=0 ∧
    ((e+1)*K e t*k e t-K e t)%(t+2*e)=0 ∧ t*t ≤ e*t+e*e)
def constGate (e t : Int) : Bool :=
  let c := t+e
  let d := e*(c-1)
  let H := k e t*(d+1)
  decide (3 ≤ t ∧ d%t=0 ∧ H*d%(t*(t+1))=0 ∧ e*H%(t+2*e)=0 ∧
    ((t=e*(e-1) ∧ e ≤ 3) ∨ (t<e*(e-1) ∧ t*t ≤ (e-1)*t+e*(e-1))))
def coverGate (e t : Int) : Bool :=
  decide (3 ≤ t ∧ (K e t-1)%t=0 ∧ K e t*b e t*(K e t-1)%(t*(t+1))=0 ∧
    (e+1)*K e t*(b e t-1)%(t+2*e)=0 ∧ t*t ≤ e*t+e*e-1)
def tdGate (e t : Int) : Bool :=
  decide (3 ≤ t ∧ (b e t-1)%t=0 ∧ (b e t)^2*(b e t-1)%(t*(t+1))=0 ∧
    (b e t-1)*e*e*(e+t+1)%(t+2*e)=0 ∧ t*t ≤ (e-1)*t+e*e-1)
def simpGate (e t : Int) : Bool :=
  decide (3 ≤ t ∧ b e t%t=0 ∧ t+1 ≤ b e t/t ∧
    (b e t)^2*(b e t/t-1)%(t+1)=0 ∧
    (b e t-t)*((e+1)*b e t-e)%(t+2*e)=0)

def smallTypes (e : Nat) : List (List Int) :=
  let ts := (List.range (2*e+2)).map Int.ofNat
  [regGate,constGate,coverGate,tdGate,simpGate].map (fun f => ts.filter (f (Int.ofNat e)))
theorem e3Types : smallTypes 3 = [[3],[6],[4],[4],[3]] := by decide
theorem e4Types : smallTypes 4 = [[],[],[],[],[]] := by decide

#print axioms e3NonSimp
#print axioms e4NonSimp
#print axioms e3_l72_levels
#print axioms e3_t4_levels
#print axioms e3Types
#print axioms e4Types
end GeodeticE34_58
