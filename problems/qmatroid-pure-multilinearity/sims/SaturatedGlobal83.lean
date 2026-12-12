import Std

namespace SaturatedGlobal83

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def nz : List Nat := (List.range 15).map (fun n => n+1)
def act (a h : Nat) : Nat :=
  (if h &&& 1 != 0 then a &&& 15 else 0) ^^^
  (if h &&& 2 != 0 then (a >>> 4) &&& 15 else 0) ^^^
  (if h &&& 4 != 0 then (a >>> 8) &&& 15 else 0) ^^^
  (if h &&& 8 != 0 then (a >>> 12) &&& 15 else 0)
def parity (n : Nat) : Nat :=
  ((n &&& 1) ^^^ ((n >>> 1) &&& 1) ^^^ ((n >>> 2) &&& 1) ^^^ ((n >>> 3) &&& 1))
def dot (a b : Nat) : Nat := parity (a &&& b)
def span3 (a b : Nat) : List Nat := [0,33825,a,a^^^33825,b,b^^^33825,b^^^a,b^^^a^^^33825]
def planes : List (Nat × Nat) := nz.flatMap fun a => nz.filterMap fun b =>
  if a < b && b < (a^^^b) then some (a,b) else none
def planeMask (a b : Nat) : Nat := (1 <<< a) ||| (1 <<< b) ||| (1 <<< (a^^^b))
def mask (s : List Nat) : Nat := s.foldl (fun x y => x ||| (1 <<< y)) 0

def pTable (k : List Nat) : List (Nat × Nat) := nz.map fun l =>
  (l,(nz.find? fun p => k.all fun m => dot l (act m p) == 0).getD 0)
def get (t : List (Nat × Nat)) (x : Nat) : Nat :=
  ((t.find? fun p => p.1 == x).getD (0,0)).2

def annMask (h v : Nat) : Nat := mask (nz.filter fun l => dot l h == 0 && dot l v == 0)

def graphExtensions (k : List Nat) (p : List (Nat × Nat)) (a b : Nat) : List (Nat × Nat × Nat) :=
  let W := k.map (fun m => act m a)
  let V := k.map (fun m => act m b)
  let e := (nz.find? fun h => !(W.contains h)).getD 0
  let wv := W.zip V
  let kc := (wv.filter fun t => t.1 != 0).map fun t => annMask t.1 t.2
  let alphas := nz.filter fun l => dot l a == 0 && dot l b == 0
  let U := [0,a,b,a^^^b]
  let cosets := alphas.map fun l => mask (nz.filter fun n => !(U.contains (get p n)) && dot l (get p n) == 0)
  (List.range 16).filterMap fun y =>
    let t := wv ++ (wv.map fun (h,v) => (h^^^e,v^^^y))
    if !(nz.all fun h => get t h != 0 && get t h != h) then none else
    let ext := (nz.filter fun h => !(W.contains h)).filterMap fun h =>
      let c := annMask h (get t h)
      if kc.contains c then none else some c
    if !(cosets.all fun c => ext.any fun x => x &&& c == x) then none else
    let d := get t 1 + 16 * get t 2 + 256 * get t 4 + 4096 * get t 8
    some (planeMask a b,d,mask W)

def survivors (a b : Nat) : List (Nat × Nat × Nat) :=
  let k := span3 a b
  let p := pTable k
  planes.flatMap fun (u,v) => graphExtensions k p u v

def expected : List (Nat × Nat × Nat) :=
  [(14,52626,52275),(14,40386,52275),(4368,59411,255),(4368,63507,255),(33824,19510,13107),(33824,19574,13107)]

theorem planes_count : planes.length = 35 := by decide
theorem type0_exact : (survivors 4698 9135).length = 6 ∧
  (survivors 4698 9135).all (fun t => expected.contains t) = true ∧
  expected.all (fun t => (survivors 4698 9135).contains t) = true := by decide
theorem type1_empty : survivors 4698 9149 = [] := by decide
theorem type2_empty : survivors 4698 9644 = [] := by decide
theorem type3_empty : survivors 4698 10141 = [] := by decide
theorem type4_empty : survivors 4698 10158 = [] := by decide
theorem type5_empty : survivors 4699 9189 = [] := by decide
theorem type6_empty : survivors 4699 9686 = [] := by decide

#print axioms planes_count
#print axioms type0_exact
#print axioms type1_empty
#print axioms type2_empty
#print axioms type3_empty
#print axioms type4_empty
#print axioms type5_empty
#print axioms type6_empty

end SaturatedGlobal83
