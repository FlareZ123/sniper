import Std
namespace M3Support103
/-! Finite path/cycle component census. Graph decomposition and profile
    recurrence are the analytic parts of the accompanying theorem. -/
abbrev Poly := List Nat

def add : Poly → Poly → Poly
  | [], q => q
  | p, [] => p
  | a::p, b::q => (a+b)::add p q

def mul : Poly → Poly → Poly
  | [], _ => []
  | a::p, q => add (q.map (a*·)) (0::mul p q)

def path : Nat → Poly
  | 0 => [1]
  | 1 => [1,1]
  | n+2 => add (path (n+1)) (0::path n)

def cycle (n : Nat) : Poly := add (path (n-1)) (0::path (n-3))

def types : List (Nat × Poly) :=
  (List.range 15).flatMap fun i =>
    let n := i+1
    if n < 3 then [(n,path n)] else [(n,path n),(n,cycle n)]

-- All nondecreasing multisets of component types of total order n;
-- fuel is at least n because every component has positive order.
def gen : Nat → Nat → List (Nat × Poly) → List Poly
  | 0, n, _ => if n=0 then [[1]] else []
  | fuel+1, n, ts => if n=0 then [[1]] else
      (ts.zipIdx).flatMap fun (ty,i) =>
        if ty.1 ≤ n then
          (gen fuel (n-ty.1) (ts.drop i)).map (mul ty.2)
        else []

def all15 : List Poly := gen 15 15 types

def count (p : Poly) (i : Nat) : Nat := p[i]?.getD 0

def relevant (p : Poly) : Bool :=
  count p 7 == 0 && 153 ≤ count p 6 && count p 6 ≤ 170

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem census_size : all15.length = 686 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem census_relevant : (all15.filter relevant).map (fun p => (count p 5,count p 6)) = [(459,162),(459,162)] := by decide

-- All candidates at orders 49 and 50 (including the heavy-set losses)
-- have these broad restrictions; the exact candidate list is unnecessary
-- for this finite component census.
def impossible (p : Poly) : Bool :=
  relevant p && 3*count p 6-9 ≤ count p 5 && count p 5 ≤ 3*count p 6-1

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_census_hit : (all15.filter impossible).isEmpty = true := by decide

-- Soundness of the weighted incidence test for a single profile.
theorem weighted_local (x y a l aa ll w z wa wl : Int)
  (ha : a ≤ aa) (hl : l ≤ ll) (hwa : 0 ≤ wa) (hwl : 0 ≤ wl) :
  w*x+z*y-wa*aa-wl*ll ≤ w*x+z*y-wa*a-wl*l := by
  have h1 := Int.mul_le_mul_of_nonneg_left ha hwa
  have h2 := Int.mul_le_mul_of_nonneg_left hl hwl
  omega

-- The exact fixed-weight inequality and the budget lower bound have
-- opposite signs, so a strict separation proves impossibility.
theorem weighted_global (sx sy sa sl q p R t v mx w z wa wl : Int)
  (hx : sx=5*q) (hy : sy=6*p) (ha : sa≤4*R) (hl : sl≤3*t)
  (hwa : 0≤wa) (hwl : 0≤wl)
  (hup : w*sx+z*sy-wa*sa-wl*sl≤v*mx)
  (hsep : v*mx < w*(5*q)+z*(6*p)-wa*(4*R)-wl*(3*t)) : False := by
  have h1 := Int.mul_le_mul_of_nonneg_left ha hwa
  have h2 := Int.mul_le_mul_of_nonneg_left hl hwl
  rw [hx,hy] at hup
  omega

-- If every K6 is in a heavy set of m vertices, the top clique bound
-- supplies m>=15; the incidence budget can force m<=15.
theorem heavy_count (m light hcost lcost t : Nat)
  (hm : 15 ≤ m) (hh : 0 < hcost) (hbudget : m*hcost+light*lcost ≤ 3*t)
  (h16 : 3*t < 16*hcost) : m=15 := by
  have hnot : ¬ 16 ≤ m := by
    intro h
    have H := Nat.mul_le_mul_right hcost h
    omega
  omega

#print axioms census_size
#print axioms census_relevant
#print axioms no_census_hit
#print axioms weighted_local
#print axioms weighted_global
#print axioms heavy_count
end M3Support103
