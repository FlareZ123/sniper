import Std
namespace MSTDReserve62

def holesL : List Nat := [2,4,5,6,9,13,14,16]
def holesR : List Nat := [3,5,6,10,13,14,15,17]
def L : List Nat := (List.range 32).filter fun x => !holesL.contains x
def R : List Nat := (List.range 32).filter fun x => !holesR.contains x
def sums (a b : List Nat) : List Nat := (a.flatMap fun i => b.map (i+·)).eraseDups
def missing (k : Nat) (a b : List Nat) : List Nat := (List.range k).filter fun i => !(sums a b).contains i
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem fringe : missing 32 L L = [5] ∧ missing 32 R R = [] ∧ missing 32 L R = [6] := by decide

theorem sumPartnerBounds (m N s x : Nat) (hm : 18<=m) (hs : 4*m<=s) (hN : s<=N)
    (hx : m<=x) (hx' : x<2*m) : 17<s-x ∧ s-x+17<N ∧ x<4*m := by omega

theorem diffPartnerBounds (m N d x : Nat) (hm : 18<=m) (hd : 0<d) (hN : d+4*m<=N)
    (hx : m<=x) (hx' : x<2*m) : 17<x+d ∧ x+d+17<N ∧ x<4*m := by omega

theorem twoFringesDisjoint (m n : Nat) (h : 8*m<=n) (x : Nat) (hx : x<4*m) : x<n-4*m := by omega

theorem noWrapCodegree (n u v : Nat) (_hn : 0<n) (hu : u<n) (hv : v<n) (h : u%n=v%n) : u=v := by
  simpa [Nat.mod_eq_of_lt hu,Nat.mod_eq_of_lt hv] using h

theorem excessOne (N : Int) : (2*N+1-1) - (2*N+1-2) = 1 := by omega

#print axioms fringe
#print axioms sumPartnerBounds
#print axioms diffPartnerBounds
#print axioms twoFringesDisjoint
#print axioms noWrapCodegree
#print axioms excessOne
end MSTDReserve62
