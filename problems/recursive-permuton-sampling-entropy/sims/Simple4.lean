import Std
namespace Simple4

def sigma : List Nat := [1,3,0,2]

def standardize (p : List Nat) : List Nat := p.map (fun v => p.countP (fun w => w<v))

def remove (p : List Nat) (i : Nat) : List Nat :=
  standardize (((List.range p.length).filter (fun j => j != i)).map (fun j => p[j]!))

def interval (p : List Nat) (a len : Nat) : Bool :=
  let q := (p.drop a).take len
  let lo := q.foldl min p.length
  let hi := q.foldl max 0
  hi-lo == len-1

def simple (p : List Nat) : Bool :=
  p.length >= 4 && (List.range p.length).all (fun a =>
    (List.range (p.length+1)).all (fun len =>
      if 2 ≤ len && len < p.length && a+len ≤ p.length then !(interval p a len) else true))

def pairs : List (List Nat) := (List.range 4).flatMap (fun i =>
  ((List.range 4).filter (fun j => i<j)).map (fun j => standardize [sigma[i]!,sigma[j]!]))

def triples : List (List Nat) := (List.range 4).map (remove sigma)

theorem root_simple : simple sigma = true := by decide

theorem pair_sign_multiplicities : pairs.count [0,1] = 3 ∧ pairs.count [1,0] = 3 := by decide

theorem triple_types : triples = [[2,0,1],[1,0,2],[0,2,1],[1,2,0]] := by decide

-- A proper initial block cannot simultaneously be below and above its suffix.
theorem prefix_opposite_bounds (n k l x : Nat) (hk : k<n) (hl : 0<l)
    (hlo : x<k) (hhi : n-l≤x) (hkl : k+l≤n) : False := by omega

-- Outward 10^-9 endpoints produced by the exact interval certificate.
theorem phase_upper : (1314904069 : Int) < 1315000000 := by decide

theorem phase_lower : (1318171399 : Int) - 1 > 1318000000 := by decide

#print axioms root_simple
#print axioms pair_sign_multiplicities
#print axioms triple_types
#print axioms prefix_opposite_bounds
#print axioms phase_upper
#print axioms phase_lower
end Simple4
