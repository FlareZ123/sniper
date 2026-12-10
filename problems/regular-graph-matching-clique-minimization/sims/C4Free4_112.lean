import Std

/- Exact polynomial arithmetic for the no-four-cycle cavity certificate.
   Coefficients are in ascending order. The analytic cavity proof is in the
   companion manuscript; these are finite coefficient signs only. -/
namespace C4Free4_112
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

def divide (c : Int) (a : RP) : RP := ⟨a.num, pscale c a.den⟩
def rmul (a b : RP) : RP := ⟨pmul a.num b.num, pmul a.den b.den⟩
def const (c : Int) : RP := ⟨[c],[1]⟩
def F (m : Int) (T : RP) : RP :=
  inv1plus (ztimes (scale m (inv1plus (ztimes (divide m T)))))
def U1 : RP := ⟨[1,3],[1,4]⟩
def Ug : RP := ⟨[1,3],[1,5]⟩
def a : RP := ⟨[0,1,3],[1,9,20]⟩
def b : RP := ⟨[0,0,2],[1,9,20]⟩
def D2 : RP :=
  let L := inv1plus (ztimes (radd (const 2) (scale 3 Ug)))
  ztimes (ztimes (rmul L L))
def A0 : RP := F 3 (scale 9 Ug)
def B0 : RP := F 2 (scale 6 Ug)
def At : RP := F 3 (radd (scale 7 Ug) (scale 2 U1))
def V (e : Int) : RP := F 3 (radd (radd (scale (5-e) A0) (scale 4 B0))
  (rmul D2 (radd (scale (14+2*e) a) (scale 2 b))))
def X (e : Int) : RP := F 3 (radd (radd (scale (4-e) A0) (scale 5 B0))
  (rmul D2 (scale (10+2*e) a)))
def Vt : RP := F 2 (scale 3 (radd At B0))
def Vt1 : RP := F 2 (radd (scale 2 At) (scale 4 B0))
def Lb : RP := inv1plus (ztimes (radd (scale 2 (V 0)) Vt))
def Lg : RP := inv1plus (ztimes (radd (scale 2 (V 1)) Vt))
def Wb : RP := inv1plus (ztimes (scale 4 Lb))
def Wg : RP := inv1plus (ztimes (scale 4 Lg))
def N : RP := inv1plus (ztimes (scale 3 (X 0)))
def Lt : RP := inv1plus (ztimes (radd (scale 2 (V 0)) Vt1))
def W1 : RP := inv1plus (ztimes (radd (scale 2 N) (scale 2 Lt)))
def W0 : RP := inv1plus (ztimes (scale 4 N))
def q5 : RP := ⟨[1,6,3],[1,10,15]⟩
def coeffNonneg (p : P) : Bool := p.all (fun a => decide (0 ≤ a))
def coeffStrict (p : P) : Bool := coeffNonneg p && p.any (fun a => decide (0 < a))
def denPositive (a : RP) : Bool := coeffNonneg a.den && decide (0 < a.den.headD 0)
def cross (a b : RP) : P := (rsub a b).num
def equal (u v : RP) : Bool := (cross u v).all (fun n => decide (n = 0))
def gt (u v : RP) : Bool := denPositive u && denPositive v && coeffStrict (cross u v)
def compensated : RP := radd (rsub (scale 2 q5) (scale 2 W1)) Wg

set_option maxRecDepth 10000
set_option maxHeartbeats 0

theorem increments : equal a (rsub U1 Ug) = true ∧
    equal b (radd (rsub (const 1) (scale 2 U1)) Ug) = true := by decide

theorem local_baseline : gt B0 A0 = true ∧ gt B0 At = true := by decide

theorem path_comparisons : gt (V 0) (V 1) = true ∧ gt (X 0) (X 1) = true := by decide

theorem no_triangle : gt q5 W0 = true := by decide

theorem two_triangles_good : gt q5 Wg = true := by decide

theorem compensation : gt compensated Wb = true := by decide

#print axioms increments
#print axioms local_baseline
#print axioms path_comparisons
#print axioms no_triangle
#print axioms two_triangles_good
#print axioms compensation
end C4Free4_112
