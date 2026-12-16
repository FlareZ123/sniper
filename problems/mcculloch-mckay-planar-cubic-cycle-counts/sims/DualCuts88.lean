import Std

/- The exact local parity bridge for cubic orientable maps. The face color is
   constant on sigma(alpha(d)); the boundary of any face cut is a union of
   2-regular components. The Jordan curve / connected-dual-sides argument
   selecting one component is mathematical, not asserted as a Lean theorem. -/
theorem faceCutLocal {D : Type} (alpha sigma : D -> D) (q : D -> Bool)
    (ha : forall d, alpha (alpha d) = d)
    (hs : forall d, sigma (sigma (sigma d)) = d)
    (hf : forall d, q (sigma (alpha d)) = q d) (d : D) :
    let b := fun x => q x != q (alpha x)
    let n := (if b d then 1 else 0) + (if b (sigma d) then 1 else 0) +
      (if b (sigma (sigma d)) then 1 else 0)
    (n = 0 \/ n = 2) /\ b (alpha d) = b d := by
  have h (x : D) : q (alpha x) = q (sigma x) := by
    have g := hf (alpha x)
    rw [ha] at g
    exact g.symm
  dsimp
  constructor
  · simp only [h, hs]
    cases q d <;> cases q (sigma d) <;> cases q (sigma (sigma d)) <;> decide
  · rw [ha]
    cases q d <;> cases q (alpha d) <;> decide

namespace DualCuts88
abbrev Map := List Nat

def sig (d : Nat) : Nat := d / 3 * 3 + (d + 1) % 3

def mate (a : Map) (d : Nat) : Nat := a[d]?.getD d

def phi (a : Map) (d : Nat) : Nat := sig (mate a d)

def orbit (a : Map) (d : Nat) : Nat -> List Nat
  | 0 => []
  | n+1 => d :: orbit a (phi a d) n

def rep (a : Map) (d : Nat) : Nat := (orbit a d a.length).foldl min d

def reps (a : Map) : List Nat := (List.range a.length).filter (fun d => rep a d == d)

def edges (a : Map) : List Nat := (List.range a.length).filter (fun d => d < mate a d)

def dual (a : Map) : List (Nat × Nat) := (edges a).map (fun d => (rep a d, rep a (mate a d)))

def adjacent (es : List (Nat × Nat)) (x y : Nat) : Bool :=
  es.any (fun e => (e.1 == x && e.2 == y) || (e.1 == y && e.2 == x))

def reach (es : List (Nat × Nat)) (s : List Nat) (r : List Nat) : Nat -> List Nat
  | 0 => r
  | k+1 => reach es s (s.filter (fun v => r.contains v || r.any (adjacent es v))) k

def conn (es : List (Nat × Nat)) (s : List Nat) : Bool :=
  !s.isEmpty && (reach es s [s.headD 0] s.length).length == s.length

def sub (s : List Nat) (mask : Nat) : List Nat :=
  (s.zipIdx).filterMap (fun (v,i) => if mask.testBit i then some v else none)

def bonds (a : Map) : List (List Nat) := Id.run do
  let rs := reps a
  let es := dual a
  let mut out := []
  for mask in List.range (2^rs.length) do
    if mask % 2 == 1 then
      let s := sub rs mask
      if conn es s && conn es (rs.filter (fun v => !s.contains v)) then
        out := s :: out
  return out

def cutContains (a : Map) (s : List Nat) (d : Nat) : Bool :=
  s.contains (rep a d) != s.contains (rep a (mate a d))

def counts (a : Map) : Nat × List Nat :=
  let bs := bonds a
  (bs.length, (edges a).map (fun d => (bs.filter (fun s => cutContains a s d)).length))

def valid (a : Map) : Bool :=
  a.length % 3 == 0 && (List.range a.length).all (fun d =>
    mate a d < a.length && mate a d != d && mate a (mate a d) == d &&
    mate a d / 3 != d / 3 && rep a d != rep a (mate a d) &&
    rep a (phi a d) == rep a d) && (reps a).length == a.length / 6 + 2

def tetra : Map := [3,6,9,0,11,7,1,5,10,2,8,4]
def prism : Map := [3,6,9,0,11,12,1,14,15,2,17,4,5,16,7,8,13,10]
def cube : Map := [3,6,9,0,12,15,1,17,18,2,20,13,4,11,21,5,23,7,8,22,10,14,19,16]

set_option maxRecDepth 10000
set_option maxHeartbeats 0

theorem tetra_data : valid tetra = true /\ counts tetra = (7,[4,4,4,4,4,4]) := by decide

theorem prism_data : valid prism = true /\ counts prism = (14,[7,8,7,7,8,7,7,8,7]) := by decide

theorem cube_data : valid cube = true /\ counts cube = (28,[14,14,14,14,14,14,14,14,14,14,14,14]) := by decide

#print axioms faceCutLocal
#print axioms tetra_data
#print axioms prism_data
#print axioms cube_data
end DualCuts88
