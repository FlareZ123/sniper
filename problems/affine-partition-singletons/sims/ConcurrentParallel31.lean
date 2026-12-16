import Std

/-! Exact arithmetic of the last concurrent AP family. The Python certificate
exhaustively classifies dirty crossings. These kernel checks independently
verify the non-singleton triple profile arithmetic and empty-plane witness. -/
namespace ConcurrentParallel31
set_option maxHeartbeats 0
set_option maxRecDepth 100000
abbrev Point := Nat × Nat × Nat

def triples : List (Nat × List Nat × List Nat) := [
 (0,[0,3,14],[4,6,11,13]),
 (1,[0,3,14],[4,6,11,13]),
 (2,[0,6,11],[5,8,9,12]),
 (3,[0,8,9],[1,5,12,16]),
 (4,[0,5,12],[1,7,10,16]),
 (5,[0,2,15],[3,4,13,14]),
 (6,[0,1,16],[2,7,10,15]),
 (7,[0,4,13],[6,8,9,11]),
 (8,[0,7,10],[2,3,14,15]),
 (9,[0,7,10],[2,3,14,15]),
 (10,[0,4,13],[6,8,9,11]),
 (11,[0,1,16],[2,7,10,15]),
 (12,[0,2,15],[3,4,13,14]),
 (13,[0,5,12],[1,7,10,16]),
 (14,[0,8,9],[1,5,12,16]),
 (15,[0,6,11],[5,8,9,12]),
 (16,[0,3,14],[4,6,11,13])]

def pts (r : Nat × List Nat × List Nat) : List Point :=
 let (t,H,P) := r
 let f := fun s => if t==0 then s^8%17 else (s^9+t*s^8)%17
 ((List.range 16).map (fun i => (i+1,f (i+1),1))) ++
 (P.map (fun a => (0,a,1))) ++ (H.map (fun a => (0,a,16)))

def moment (ps : List Point) (j k : Nat) : Nat :=
 ps.foldl (fun acc (s,z,c) => (acc+c*(z^j%17)*(s^k%17))%17) 0

def high (ps : List Point) : List Nat :=
 (List.range 7).map (fun j => (17-moment ps (j+1) (7-j))%17)

def tripleOK (r : Nat × List Nat × List Nat) : Bool :=
 let (t,H,P) := r
 H.length==3 && H.eraseDups.length==3 && H.all (fun a => !(P.contains a)) &&
 (List.range 8).all (fun j => (List.range (8-j)).all (fun k => moment (pts r) j k == 0)) &&
 high (pts r)==(if t==0 then [0,0,0,0,0,0,0] else [1,0,1,0,1,0,1])

theorem triple_profiles : triples.all tripleOK = true := by decide

def positiveMu : List (Nat × Nat) :=
 [(2,0),(3,3),(4,7),(5,6),(6,5),(7,0),(8,3),(9,14),(10,0),(11,12),
  (12,11),(13,10),(14,14),(15,0),(16,7),(16,12),(0,11),(0,6),(1,5),(1,10)]

def mu : List Point := (positiveMu.map (fun (u,v) => (u,v,1))) ++
 [(16,0,16),(0,0,16),(1,0,16)]

theorem degree_ten : moment mu 1 9 = 13 := by decide

def squares := (List.range 16).map (fun i => (i+1)^2%17)

theorem nonsquare_heights : positiveMu.all (fun (_,v) => v==0 || !(squares.contains v)) = true := by decide
theorem product_heights : squares.all (fun x => positiveMu.all (fun (_,v) => (x*v)%17 != 1)) = true := by decide
theorem ordinary_heights : (List.range 17).all (fun s => (17*32-(9*s)%17-(8*(s^9%17))%17)%17 != 1) = true := by decide
theorem seventh_roots : ∀ c : Fin 17, ((List.range 16).map (fun i=>i+1)).countP (fun n => n^7%17==c.val) < 7 := by decide

#print axioms triple_profiles
#print axioms degree_ten
#print axioms nonsquare_heights
#print axioms product_heights
#print axioms ordinary_heights
#print axioms seventh_roots
end ConcurrentParallel31
