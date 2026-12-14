import Std
set_option maxRecDepth 10000

def pat22 (x y z : Fin 3) : Bool := (x == 0) && (y == 0) && (z == 0)
def pat21 (x y z : Fin 3) : Bool :=
  ((x == 0) && (y == 1) && (z == 1)) ||
  ((x == 1) && (y == 0) && (z == 1)) ||
  ((x == 1) && (y == 1) && (z == 0))
def pat20 (x y z : Fin 3) : Bool :=
  ((x == 0) && (y == 2) && (z == 2)) ||
  ((x == 2) && (y == 0) && (z == 2)) ||
  ((x == 2) && (y == 2) && (z == 0))

def typeOf (x y z : Fin 3) : Option (Fin 3) :=
  if pat22 x y z then some 0 else
  if pat21 x y z then some 1 else
  if pat20 x y z then some 2 else none

def shape (t0 t1 t2 t3 : Fin 3) : Bool :=
  ((t0 == t1) && (t1 == t2) && (t2 == t3)) ||
  ((t0 == 0) && (t1 == t2) && (t2 == t3)) ||
  ((t1 == 0) && (t0 == t2) && (t2 == t3)) ||
  ((t2 == 0) && (t0 == t1) && (t1 == t3)) ||
  ((t3 == 0) && (t0 == t1) && (t1 == t2))

structure Edges where
  a : Fin 3
  b : Fin 3
  c : Fin 3
  d : Fin 3
  e : Fin 3
  f : Fin 3
  deriving DecidableEq

def types (s : Edges) : Option (Fin 3 × Fin 3 × Fin 3 × Fin 3) := do
  let t0 <- typeOf s.a s.b s.c
  let t1 <- typeOf s.a s.d s.e
  let t2 <- typeOf s.b s.d s.f
  let t3 <- typeOf s.c s.e s.f
  pure (t0,t1,t2,t3)

def valid (s : Edges) : Bool := (types s).isSome
def shaped (s : Edges) : Bool :=
  match types s with
  | none => true
  | some (t0,t1,t2,t3) => shape t0 t1 t2 t3

def vals : List (Fin 3) := [0,1,2]
def allEdges : List Edges :=
  vals.flatMap fun a => vals.flatMap fun b => vals.flatMap fun c =>
  vals.flatMap fun d => vals.flatMap fun e =>
  vals.map fun f => {a:=a,b:=b,c:=c,d:=d,e:=e,f:=f}

theorem equality_skeleton_types :
  allEdges.all (fun s => !(valid s) || shaped s) = true := by decide

theorem labeled_skeleton_count :
  (allEdges.filter valid).length = 15 := by decide

#print axioms equality_skeleton_types
#print axioms labeled_skeleton_count


theorem degree_two_ports_zero (r0 r1 r2 : Nat)
    (h0 : 2 * r0 >= r0 + r1 + r2)
    (h1 : 2 * r1 >= r0 + r1 + r2)
    (h2 : 2 * r2 >= r0 + r1 + r2) :
    r0 + r1 + r2 = 0 := by
  omega

#print axioms degree_two_ports_zero


theorem local_port_sum_bound (d r0 r1 r2 : Nat)
    (h0 : d + 2 * r0 >= r0 + r1 + r2 + 2)
    (h1 : d + 2 * r1 >= r0 + r1 + r2 + 2)
    (h2 : d + 2 * r2 >= r0 + r1 + r2 + 2) :
    r0 + r1 + r2 + 6 <= 3 * d := by
  omega

#print axioms local_port_sum_bound
