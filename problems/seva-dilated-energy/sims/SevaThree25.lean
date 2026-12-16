import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0

abbrev Arc := Int × Int

def arcs : List Arc := [(0,4538),(15284,19670),(24692,25768)]
def m : Int := 30001

def ov (a b : Arc) (x : Int) : Int :=
  max 0 (min (2*a.2) (2*b.2+x) - max (2*a.1) (2*b.1+x))

def f2 (x : Int) : Int :=
  let t := x % (2*m)
  arcs.foldl (fun u a => u + arcs.foldl (fun v b => v + ov a b t + ov a b (t-2*m)) 0) 0

def endpoints : List Int := arcs.flatMap (fun a => [a.1,a.2])
def diffs : List Int := endpoints.flatMap (fun a => endpoints.map (fun b => (a-b)%m))
def ins (a : Int) : List Int → List Int
  | [] => [a]
  | b::bs => if a < b then a::b::bs else if a == b then b::bs else b::ins a bs

def sortDedup : List Int → List Int
  | [] => []
  | a::as => ins a (sortDedup as)

def breaks : List Int := sortDedup (0 :: (2*m) :: diffs.flatMap (fun d => [2*d,d,d+m]))

def vals : List (Int × Int × Int) := breaks.map (fun x => (x,f2 x,f2 (2*x)))

def contrib (a b : Int × Int × Int) : Int :=
  (b.1-a.1)*(2*a.2.1*a.2.2 + a.2.1*b.2.2 + b.2.1*a.2.2 + 2*b.2.1*b.2.2)

def total : Int := (vals.zip vals.tail).foldl (fun u ab => u + contrib ab.1 ab.2) 0


theorem exact_integral : total = 20650052359972 := by decide

theorem density_strict : 3 * (arcs.foldl (fun u a => u + a.2-a.1) 0) < m := by decide

theorem beats_previous_boundary : 20650052359972 * 5184000 > 48 * 10000^3 * 2230171 := by decide
#print axioms exact_integral
#print axioms density_strict
#print axioms beats_previous_boundary
