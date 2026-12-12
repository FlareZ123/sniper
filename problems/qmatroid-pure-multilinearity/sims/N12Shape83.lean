import Std
namespace N12Shape83
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def nz : List Nat := (List.range 15).map (fun n => n+1)
def act (a h : Nat) : Nat :=
  (if h &&& 1 != 0 then a &&& 15 else 0) ^^^
  (if h &&& 2 != 0 then (a >>> 4) &&& 15 else 0) ^^^
  (if h &&& 4 != 0 then (a >>> 8) &&& 15 else 0) ^^^
  (if h &&& 8 != 0 then (a >>> 12) &&& 15 else 0)
def parity (n : Nat) : Nat := (n &&& 1) ^^^ ((n >>> 1) &&& 1) ^^^ ((n >>> 2) &&& 1) ^^^ ((n >>> 3) &&& 1)
def dot (a b : Nat) : Nat := parity (a &&& b)
def mask (s : List Nat) : Nat := s.foldl (fun x y => x ||| (1 <<< y)) 0
def image (a : Nat) : Nat := mask ((List.range 8).map (act a))
def ann (s : Nat) : Nat := mask (nz.filter fun l => (List.range 16).all fun h => ((s >>> h) &&& 1 == 0) || dot l h == 0)
def plane (a b : Nat) : Nat := mask [0,a,b,a^^^b]
def span (b : List Nat) : List Nat := b.foldl (fun s a => s ++ s.map (fun x => x^^^a)) [0]
def D : Nat := 22594
def T : List Nat := [18,72,1546,2824]
def invPlane : List Nat := (List.range 16).filter fun h => act D (act D h) ^^^ act D h ^^^ h == 0
def rank2 : List Nat := (span T).filter fun t => (List.range 7).any fun j => t != 0 && act t (j+1) == 0
def rank3 : List Nat := (span T).filter fun t => (List.range 7).all fun j => act t (j+1) != 0
def rank2Car : List Nat := rank2.map image
def allowedCar : List Nat := (nz.filter fun h => !(invPlane.contains h)).map fun h => plane h (act D h)

theorem invariant_plane : invPlane = [0,7,9,14] ∧ (nz.all fun h => act D h != 0 && act D h != h) = true := by decide
theorem twelve_carriers : rank2Car.length = 12 ∧ rank2Car.eraseDups.length = 12 ∧
  rank2Car.all (fun e => allowedCar.contains e) = true ∧ allowedCar.all (fun e => rank2Car.contains e) = true := by decide
theorem rank_three_line : rank3 = [1560,2898,3402] ∧ 1560 ^^^ 2898 = 3402 ∧
  rank3.map (fun t => ann (image t)) = [64,8192,2048] ∧ ann (mask invPlane) = (64 ||| 8192 ||| 2048) := by decide

def reps : List (List Nat) := [[346,712,1047,2302],[346,712,1078,2271],[346,717,1042,2299],[346,717,1078,2271],[347,588,1171,2298],[347,713,1046,2302],[350,712,1047,2298],[350,713,1206,2299],[351,713,1043,2302],[351,717,1043,2299],[379,620,1174,2271],[379,713,1174,2302],[383,617,1171,2270],[383,717,1171,2299],[474,588,1202,2143],[506,620,1074,2271]]
def dot12 (a b : Nat) : Nat := (parity (a&&&b)) ^^^ parity ((a&&&b) >>> 4) ^^^ parity ((a&&&b) >>> 8)
def extValid (b : List Nat) : Bool :=
  (b.all fun v => T.all fun t => dot12 v t == 0) &&
  ((span b).eraseDups.length == 16) &&
  ((span b).all fun v => v == 0 || (List.range 7).all fun j => act v (j+1) != 0)
theorem all_extensions_valid : reps.all extValid = true := by decide

#print axioms invariant_plane
#print axioms twelve_carriers
#print axioms rank_three_line
#print axioms all_extensions_valid
end N12Shape83
