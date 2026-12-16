import Std.Tactic

namespace PrimePowerSquarePrime17

def layers : List (Nat × Nat) := [(0,0),(1,0),(2,0),(0,1),(1,1),(2,1)]
def compatibleConflict (a b : Nat × Nat) : Bool := a.1+b.1>=2 && a.2+b.2>=1
def conflictTable : List (List Nat) := layers.map fun a =>
 (List.range 6).filter fun j => compatibleConflict a layers[j]!
theorem layer_table : conflictTable = [[5],[4,5],[3,4,5],[2,5],[1,2,4,5],[0,1,2,3,4,5]] := by decide

theorem low_pair (h i j : Nat) (hi : 2*i<h) (hj : 2*j<h) : i+j<h := by omega
theorem allowed_prefix (h i j : Int) : i+j<h ↔ i≤h-j-1 := by omega
theorem clique_prefix (h j a b : Int) (hj : h≤2*j) (ha : a≤h-j-1) (hb : b≤h-j-1) : a+b<h := by omega

def S : Nat → Nat
 | 0 => 1
 | H+1 => S H + 2^H*(2*H*H+6*H+6)
theorem small_S : [S 1,S 2,S 3,S 4]=[7,35,139,475] := by decide

theorem square_lower (H : Nat) (hh : H≥4) : H*H≥3*H+3 := by
 have h : 4*H≤H*H := Nat.mul_le_mul_right H hh
 omega

theorem increment_ratio (H : Nat) (hh : H≥4) :
 2*(2*(H*H)+6*H+6)≤3*(2*(H*H)+2*H+2) := by
 have h := square_lower H hh
 omega

theorem totient_ratio_base (p : Nat) (hp : p≥2) : 4*(p-1)≤p*p := by
 by_cases h : p≥4
 · have hh : 4*p≤p*p := Nat.mul_le_mul_right p h
   omega
 · have h' : p=2 ∨ p=3 := by omega
   rcases h' with h' | h' <;> subst p <;> decide

theorem mass_from_radical (B N X : Nat) (_hx : X≥1) (hb : 8*B≤35*X) (hn : 55*X≤2*N+2) : 6*B≤N := by omega

theorem shift_margin (Bp Bm D : Nat) (h : Bm≤Bp) (hd : 3*(Bp+Bm)≤D) : 2*(Bp+2*Bm)≤D := by omega

theorem high_margin (A K : Nat) (h : 12*A≤5*K) : 12*A+4*(K+1)≤9*(K+1) := by omega

theorem low_margin_constant : 21*11 < 10*24 := by decide

def rowBound (h : Nat) : Nat :=
 let L:=(h+1)/2
 ((List.range (L+1)).flatMap fun f => (List.range (L+1)).map fun e =>
   let m:=h+1-f-max f e
   if f==0 && e==0 then m+1
   else if f==0 || e==0 then 1+2*m
   else 2*(1+2*m)).foldl (·+·) 0 - 1

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem row_bound_finite : (List.range 41).all (fun i =>
 let h:=i+3; rowBound h≤(h+3)^3) = true := by decide

theorem cutoff_base : (12*44+9)*(3*(44+3)^3)^2 ≤ 12*2^(44-2) := by decide

theorem cutoff_ratio : 5*17^6 < 8*16^6 := by decide

theorem linear_growth (h : Nat) (hh : h≥44) : 4*(12*h+21)≤5*(12*h+9) := by omega

theorem cubic_growth (h : Nat) (hh : h≥44) : 16*(h+4)≤17*(h+3) := by omega

#print axioms layer_table
#print axioms low_pair
#print axioms allowed_prefix
#print axioms clique_prefix
#print axioms small_S
#print axioms square_lower
#print axioms increment_ratio
#print axioms totient_ratio_base
#print axioms mass_from_radical
#print axioms shift_margin
#print axioms high_margin
#print axioms low_margin_constant
#print axioms row_bound_finite
#print axioms cutoff_base
#print axioms cutoff_ratio
#print axioms linear_growth
#print axioms cubic_growth
end PrimePowerSquarePrime17
