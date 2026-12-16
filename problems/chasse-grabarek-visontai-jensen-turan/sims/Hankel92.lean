import Std

namespace Hankel92

abbrev Part := List Nat
abbrev Expansion := List (Part × Int)

-- All partitions of n with parts <= cap; the fuel is decreased each step.
def partsAux : Nat → Nat → Nat → List Part
  | 0, n, _ => if n == 0 then [[]] else []
  | fuel+1, n, cap =>
    if n == 0 then [[]]
    else (List.range (min n cap)).flatMap fun k =>
      (partsAux fuel (n-(k+1)) (k+1)).map ((k+1) :: ·)

def parts (n cap : Nat) : List Part := partsAux n n cap

-- Choose q distinct labeled rows, decrementing each chosen row by one.
-- Rows of equal size are still different rows, and multiplicities are retained.
def takeRows : List Nat → Nat → List (List Nat)
  | [], q => if q == 0 then [[]] else []
  | r::rs, q =>
    (takeRows rs q).map (r::·) ++
    (if q == 0 || r == 0 then [] else (takeRows rs (q-1)).map ((r-1)::·))

-- Coefficient of a fixed monomial of exponent profile lam in prod e_{ks}.
def elemCoef : Part → Part → Nat
  | ks, [] => if ks.all (· == 0) then 1 else 0
  | ks, q::qs => ((takeRows ks q).map fun rs => elemCoef rs qs).sum

def coefficient (e : Expansion) (lam : Part) : Int :=
  (e.map fun (ks,v) => v * Int.ofNat (elemCoef ks lam)).sum

def ec3 : Expansion := [([2,4],-48),([3,3],36),([1,1,4],24),([1,2,3],-24),([2,2,2],8)]
def ec2 : Expansion := [([2,5],-240),([3,4],144),([1,2,4],-48),([1,3,3],-36),([1,1,5],120),([2,2,3],24)]
def ec1 : Expansion := [([3,5],-720),([1,2,5],240),([1,3,4],-144),([4,4],576),([2,2,4],-96),([2,3,3],72)]
def ec0 : Expansion := [([1,3,5],-720),([1,4,4],576),([2,2,5],480),([2,3,4],-576),([3,3,3],216)]

def h3 : Expansion := [([3,3],8),([2,2,2],12)]
def h2 : Expansion := [([3,3,1],24),([3,2,2],12),([2,2,2,1],36)]
def h1 : Expansion := [([3,3,2],72),([3,3,1,1],48),([3,2,2,1],24),([2,2,2,2],288),([2,2,2,1,1],72)]
def h0 : Expansion := [([3,3,3],216),([3,3,2,1],72),([3,3,1,1,1],48),([3,2,2,2],144),([3,2,2,1,1],24),([2,2,2,2,1],288),([2,2,2,1,1,1],72)]

def monoCoef (e : Expansion) (lam : Part) : Int :=
  (e.filterMap fun (mu,v) => if mu == lam then some v else none).sum

def agrees (n : Nat) (e m : Expansion) : Bool :=
  (parts n 3).all fun lam => coefficient e lam == monoCoef m lam

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem h3_expansion : agrees 6 ec3 h3 = true := by decide

theorem h2_expansion : agrees 7 ec2 h2 = true := by decide

theorem h1_expansion : agrees 8 ec1 h1 = true := by decide

theorem h0_expansion : agrees 9 ec0 h0 = true := by decide

-- Coefficient in m_mu m_nu. At a given coordinate choose the two
-- exponents u,v (including zero), with u+v=q. Positive choices consume
-- one occurrence from the corresponding multiset, but equal choices
-- are NOT separately counted (a monomial symmetric polynomial has
-- coefficient 1 for every distinct monomial).
def monomialProdCoef : Part → Part → Part → Nat
  | mu, nu, [] => if mu.isEmpty && nu.isEmpty then 1 else 0
  | mu, nu, q::qs =>
    if mu.length > (q::qs).length || nu.length > (q::qs).length ||
       mu.length + nu.length < (q::qs).length then 0
    else ((List.range (q+1)).map fun u =>
      let v := q-u
      if (u == 0 || mu.contains u) && (v == 0 || nu.contains v) then
        monomialProdCoef (if u == 0 then mu else mu.erase u)
          (if v == 0 then nu else nu.erase v) qs
      else 0).sum

def prodCoeff (e f : Expansion) (lam : Part) : Int :=
  (e.map fun (mu,v) => (f.map fun (nu,w) =>
    v*w*Int.ofNat (monomialProdCoef mu nu lam)).sum).sum

def deltaCoeff (lam : Part) : Int := prodCoeff h2 h1 lam - prodCoeff h3 h0 lam

def deltaTable : List Int := (parts 15 6).map deltaCoeff

theorem delta_nonnegative : deltaTable.all (· >= 0) = true := by decide

theorem delta_counts : deltaTable.length = 110 ∧ (deltaTable.filter (· > 0)).length = 60 := by decide

theorem delta_strict : deltaCoeff [6,5,4] = 2592 := by decide

-- Quartic in z=1/x, multiplied by a positive constant.
def qa : Int := 1848100000000
def qb : Int := 10319524000000
def qc : Int := 47828476860000
def qd : Int := 162694281072400
def qe : Int := 300220570264081

theorem quartic_routh : qb*qc-qa*qd = 192891813990312200000000000 ∧
  qb*qc*qd-qa*qd^2-qb^2*qe = -588866769587645244371773376000000000000 := by decide

#print axioms h3_expansion
#print axioms h2_expansion
#print axioms h1_expansion
#print axioms h0_expansion
#print axioms delta_nonnegative
#print axioms delta_counts
#print axioms delta_strict
#print axioms quartic_routh
end Hankel92
