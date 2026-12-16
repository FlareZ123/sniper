import Std

/- Exact polynomial arithmetic for the shared-endpoint cavity certificate.
   Coefficients are in ascending order. The analytic cavity proof is in the
   companion manuscript; these are finite coefficient signs only. -/
namespace TriangleFree4_112
abbrev P := List Int

def padd : P → P → P
  | [], b => b
  | a, [] => a
  | a :: as, b :: bs => (a+b) :: padd as bs

def pscale (c : Int) (a : P) : P := a.map (c * ·)

def psub (a b : P) : P := padd a (pscale (-1) b)

def pmul : P → P → P
  | [], _ => []
  | a :: as, b => padd (pscale a b) (0 :: pmul as b)

structure RP where
  num : P
  den : P

def radd (a b : RP) : RP :=
  ⟨padd (pmul a.num b.den) (pmul b.num a.den), pmul a.den b.den⟩
def rsub (a b : RP) : RP :=
  ⟨psub (pmul a.num b.den) (pmul b.num a.den), pmul a.den b.den⟩
def scale (c : Int) (a : RP) : RP := ⟨pscale c a.num, a.den⟩
def divide3 (a : RP) : RP := ⟨a.num, pscale 3 a.den⟩
def ztimes (a : RP) : RP := ⟨0 :: a.num, a.den⟩
def inv1plus (a : RP) : RP := ⟨a.den, padd a.den a.num⟩

def U6 : RP := ⟨[1,3], [1,4]⟩
def L (k : Int) : RP := inv1plus (ztimes (scale k U6))
def good : RP := inv1plus (ztimes (scale 3 (L 3)))
def bad (r : Nat) : RP :=
  inv1plus (ztimes (radd (scale (Int.ofNat r - 1) (L 2))
    (scale (3 - Int.ofNat r) (L 3))))
def S (r : Nat) : RP := divide3 (radd (scale 9 good)
  (scale (5 * Int.ofNat r) (rsub (bad r) good)))
def U2 (r : Nat) : RP := inv1plus (ztimes (scale 3 (inv1plus (ztimes (S r)))))
def U0 (r : Nat) : RP := inv1plus (ztimes (scale 4 (inv1plus (ztimes (scale 3 (U2 r))))))
def q5 : RP := ⟨[1,6,3],[1,10,15]⟩

def coeffNonneg (p : P) : Bool := p.all (fun a => decide (0 ≤ a))
def coeffStrict (p : P) : Bool := coeffNonneg p && p.any (fun a => decide (0 < a))
def denPositive (a : RP) : Bool := coeffNonneg a.den && decide (0 < a.den.headD 0)
def cross (a b : RP) : P := (rsub a b).num

def certificate (r : Nat) : Bool :=
  denPositive U6 && denPositive (L 2) && denPositive (L 3) &&
  denPositive good && denPositive (bad r) && denPositive (S r) &&
  coeffNonneg (S r).num && denPositive (U2 r) && denPositive (U0 r) &&
  denPositive q5 && coeffStrict (cross (bad r) good) && coeffStrict (cross q5 (U0 r))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 10000000 in
 theorem multiplicity_one : certificate 1 = true := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 10000000 in
 theorem multiplicity_two : certificate 2 = true := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 10000000 in
 theorem multiplicity_three : certificate 3 = true := by decide
#print axioms multiplicity_one
#print axioms multiplicity_two
#print axioms multiplicity_three
end TriangleFree4_112
