import Lean

/-! Finite strategy certificate for the subcubic cactus theorem.
Each move is existential in the edge and tag and universal in orientation.
The manuscript proves that the verified two-periodic transfer suffices for
cycles of every length and arbitrary cactus block trees. -/
namespace CactusGame41
abbrev Edge := Nat × Nat
abbrev State := Array Nat
abbrev Boundary := Nat × Nat
abbrev Good := List Boundary
abbrev Table := List (Boundary × Good)

def valid (s : State) (done : List Edge) : Bool :=
  done.all fun (u,v) => s[u]! != s[v]!

def addTag (s : State) (v t : Nat) : State :=
  s.set! v (s[v]! + t)

def play (fuel : Nat) (s : State) (todo done : List Edge)
    (finish : State → Bool) : Bool :=
  if !valid s done then false else
  match fuel with
  | 0 => todo.isEmpty && finish s
  | n+1 => if todo.isEmpty then finish s else
      todo.any fun e => [1,2,3].any fun t =>
        let rem := todo.erase e
        play n (addTag s e.1 t) rem (e :: done) finish &&
        play n (addTag s e.2 t) rem (e :: done) finish

def boundary : List Boundary :=
  ((List.range 10).flatMap fun p => (List.range 4).map fun a => (p,a)).filter
    fun (p,a) => p != a

def terminal (p a q b : Nat) : Bool :=
  play 3 #[p,a,b,q,0,0] [(1,2),(1,4),(2,5)] [(0,1),(2,3)] (fun _ => true)

def forward (p a : Nat) (good : Good) : Bool :=
  play 2 #[p,a,0,0] [(1,2),(1,3)] [(0,1)]
    (fun s => good.contains (s[1]!,s[2]!))

def initial : Table := boundary.map fun (q,b) =>
  ((q,b), boundary.filter fun (p,a) => terminal p a q b)

def transfer (tab : Table) : Table := tab.map fun (qb,good) =>
  (qb, boundary.filter fun (p,a) => forward p a good)

def tab1 := transfer initial
def tab2 := transfer tab1
def tab3 := transfer tab2
def tab4 := transfer tab3

def containsState (tab : Table) (q b p a : Nat) : Bool :=
  (tab.find? fun entry => entry.1 == (q,b)).any fun entry => entry.2.contains (p,a)

def root (p a : Nat) (tab : Table) : Bool :=
  play 2 #[p,a,0,0] [(1,2),(1,3)] [(0,1)]
    (fun s => containsState tab s[1]! s[3]! s[1]! s[2]!)

def extendedRoot (p a : Nat) (tab : Table) : Bool :=
  play 4 #[p,a,0,0,0,0] [(1,2),(1,3),(2,4),(2,5)] [(0,1)]
    (fun s => containsState tab s[1]! s[3]! s[2]! s[4]!)

def triangle (p a : Nat) : Bool :=
  play 5 #[p,a,0,0,0,0] [(1,2),(1,3),(2,3),(2,4),(3,5)] [(0,1)]
    (fun _ => true)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem transfer_period : tab2 = tab4 := by native_decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem transfer_inclusion : boundary.all (fun (q,b) => boundary.all fun (p,a) =>
    !containsState tab1 q b p a || containsState tab3 q b p a) = true := by native_decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_four : boundary.all (fun (p,a) => root p a tab1) = true := by native_decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_five : boundary.all (fun (p,a) => root p a tab2 || extendedRoot p a tab1) = true := by native_decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_six : boundary.all (fun (p,a) => root p a tab3 || extendedRoot p a tab2) = true := by native_decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_triangle : boundary.all (fun (p,a) => triangle p a) = true := by native_decide

theorem boundary_size : boundary.length = 36 := by decide

#print axioms transfer_period
#print axioms transfer_inclusion
#print axioms root_four
#print axioms root_five
#print axioms root_six
#print axioms root_triangle
#print axioms boundary_size
end CactusGame41
