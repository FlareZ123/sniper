import Lean
import Std

namespace SeriesParallelCancellation16

structure Sig where
  C : Int
  A : Int
  B : Int
  deriving DecidableEq, Repr, Inhabited, BEq, Hashable, ReflBEq, LawfulBEq

def edge : Sig := ⟨0,1,1⟩
def parallel (x y : Sig) : Sig := ⟨x.C*y.C, x.A*y.A, x.B*y.B⟩
def series (m s : Int) (x y : Sig) : Sig :=
  ⟨x.C*y.C+(m-1)*x.A*y.A+s*m*x.B*y.B,
   x.C*y.A+x.A*y.C+(m-2)*x.A*y.A+s*m*x.B*y.B,
   (x.C+(m-1)*x.A)*y.B+s*x.B*(y.C+(m-1)*y.A)⟩
def U (m : Int) (x : Sig) : Int := x.C+(m-1)*x.A
def V (m : Int) (x : Sig) : Int := m*x.B
def W (x : Sig) : Int := x.C-x.A
def root (m eta : Int) (x : Sig) : Int := 2*m*(U m x + eta*V m x)

theorem series_U (m s : Int) (x y : Sig) : U m (series m s x y) = U m x * U m y + s*V m x*V m y := by
  cases x; cases y; simp [U,V,series]; grind

theorem series_V (m s : Int) (x y : Sig) : V m (series m s x y) = U m x * V m y + s*V m x*U m y := by
  cases x; cases y; simp [U,V,series]; grind

theorem series_W (m s : Int) (x y : Sig) : W (series m s x y) = W x * W y := by
  cases x; cases y; simp [W,series]; grind

theorem series_root (m s eta : Int) (x y : Sig) (he : eta*eta = 1) :
    U m (series m s x y) + eta*V m (series m s x y) =
      (U m x + eta*s*V m x) * (U m y + eta*V m y) := by
  rw [series_U,series_V]; grind

inductive Expr where
  | edge
  | par (x y : Expr)
  | ser (neg : Bool) (x y : Expr)
  deriving Repr

def eval (m : Int) : Expr → Sig
  | .edge => edge
  | .par x y => parallel (eval m x) (eval m y)
  | .ser neg x y => series m (if neg then -1 else 1) (eval m x) (eval m y)

def e : Expr := .edge
def tplus (x y : Expr) : Expr := .par e (.ser false x y)
def tminus (x y : Expr) : Expr := .par e (.ser true x y)
def a : Expr := .par e (.ser true e (.ser false e e))
def b : Expr := tminus e a
def c : Expr := tplus e b
def d : Expr := tplus e c

def q : Expr := tminus e e
def r : Expr := tplus e q
def l : Expr := tplus q r
def mm : Expr := tminus e l
def o : Expr := .par e (.ser false e (.ser false e mm))

theorem six_zero : root 3 (-1) (eval 3 d) = 0 := by decide
theorem six_nontrivial : (eval 3 d).A ≠ 0 ∧ (eval 3 d).B ≠ 0 := by decide
theorem eight_zero : root 4 (-1) (eval 4 o) = 0 := by decide
theorem eight_nontrivial : (eval 4 o).A ≠ 0 ∧ (eval 4 o).B ≠ 0 := by decide

theorem six_family (m : Int) : root m (-1) (eval m d) = -16*m*(m-3)*(m-1)^2 := by
  simp [root,U,V,eval,d,c,b,a,e,tplus,tminus,series,parallel,edge]; grind

theorem eight_family (m : Int) : root m (-1) (eval m o) = 16*m*(m-4)*(m-1)^2*(2*m-3) := by
  simp [root,U,V,eval,o,mm,l,r,q,e,tplus,tminus,series,parallel,edge]; grind

-- These alternate witnesses have all interior vertices marked and just one
-- unmarked terminal, which gives sharp even-order all-marked leaf extensions.
def square : Expr := .par e (.ser false e (.ser true e e))
def sharp6 : Expr := .par e (.par (.ser false e q) (.ser true e square))
def sharp8 : Expr := .par e (.par (.ser true square e) (.ser true q r))

theorem sharp6_family (m : Int) : root m 1 (eval m sharp6) = -16*m*(m-3)*(m-1)^2 := by
  simp [root,U,V,eval,sharp6,square,q,e,tplus,tminus,series,parallel,edge]; grind

theorem sharp8_family (m : Int) : root m (-1) (eval m sharp8) = 16*m*(m-4)*(m-1)^2*(2*m-3) := by
  simp [root,U,V,eval,sharp8,square,q,r,e,tplus,tminus,series,parallel,edge]; grind

theorem constant_ratio (m : Int) :
    let x := eval m (tminus e square)
    x.A = -3*x.B := by
  simp [eval,square,e,tminus,series,parallel,edge]; grind

def good (m : Int) (x : Sig) : Bool := decide ((m-1)*x.A+x.C ≠ m*x.B ∧ (m-1)*x.A+x.C ≠ -(m*x.B))
def dedup (xs : List Sig) : List Sig := (Std.HashSet.ofList xs).toList

theorem mem_dedup (x : Sig) (xs : List Sig) : x ∈ dedup xs ↔ x ∈ xs := by
  simp [dedup]

structure Layer where
  branches : List Sig
  nonedge : List Sig
  adj : List Sig
  deriving Inhabited

def Layer.all (l : Layer) : List Sig := l.nonedge ++ l.adj

def get (ls : List Layer) (k : Nat) : Layer := ls[k]?.getD default

def step (m : Int) (k : Nat) (ls : List Layer) : Layer :=
  let b := dedup <| (List.range k).flatMap fun i =>
    (get ls i).all.flatMap fun x => (get ls (k-1-i)).all.flatMap fun y =>
      [series m 1 x y, series m (-1) x y]
  let n := dedup <| b ++ (List.range (k-1)).flatMap fun ii =>
    let i := ii+1
    (get ls i).branches.flatMap fun x => (get ls (k-i)).nonedge.map fun y => parallel x y
  ⟨b,n,dedup (n.map (parallel edge))⟩

def build (m : Int) : Nat → List Layer
  | 0 => [⟨[],[],[edge]⟩]
  | k+1 => let ls := build m k; ls ++ [step m (k+1) ls]

def lookup (m : Int) (k : Nat) : Layer := get (build m k) k

def goodThrough (m : Int) (k : Nat) : Bool := (build m k).all fun l => l.adj.all (good m)


theorem build_length (m : Int) (k : Nat) : (build m k).length = k+1 := by
  induction k with
  | zero => rfl
  | succ k ih => simp [build,ih]

theorem get_append_left (ls rs : List Layer) (i : Nat) (hi : i < ls.length) :
    get (ls ++ rs) i = get ls i := by
  simp [get,List.getElem?_append_left hi]

theorem get_append_last (ls : List Layer) (x : Layer) :
    get (ls ++ [x]) ls.length = x := by
  simp [get]

theorem lookup_succ (m : Int) (k : Nat) :
    lookup m (k+1) = step m (k+1) (build m k) := by
  unfold lookup
  rw [build]
  simpa only [build_length] using get_append_last (build m k) (step m (k+1) (build m k))

theorem get_build (m : Int) (k i : Nat) (hi : i ≤ k) :
    get (build m k) i = lookup m i := by
  induction k with
  | zero =>
    have h : i = 0 := by omega
    subst i
    rfl
  | succ k ih =>
    by_cases h : i = k+1
    · subst i; rfl
    · rw [build,get_append_left]
      · exact ih (by omega)
      · rw [build_length]; omega

inductive Kind where
  | branch | nonedge | adj | any

def states (m : Int) (k : Nat) : Kind → List Sig
  | .branch => (lookup m k).branches
  | .nonedge => (lookup m k).nonedge
  | .adj => (lookup m k).adj
  | .any => (lookup m k).all

inductive Deriv (m : Int) : Kind → Nat → Sig → Prop where
  | base : Deriv m .adj 0 edge
  | ser (i j : Nat) (x y : Sig) (s : Int) :
      (s = 1 ∨ s = -1) → Deriv m .any i x → Deriv m .any j y →
      Deriv m .branch (i+j+1) (series m s x y)
  | single (k : Nat) (x : Sig) : 0 < k → Deriv m .branch k x → Deriv m .nonedge k x
  | multi (i j : Nat) (x y : Sig) : 0 < i → 0 < j →
      Deriv m .branch i x → Deriv m .nonedge j y →
      Deriv m .nonedge (i+j) (parallel x y)
  | addEdge (k : Nat) (x : Sig) : 0 < k → Deriv m .nonedge k x →
      Deriv m .adj k (parallel edge x)
  | anyAdj (k : Nat) (x : Sig) : Deriv m .adj k x → Deriv m .any k x
  | anyNonedge (k : Nat) (x : Sig) : Deriv m .nonedge k x → Deriv m .any k x

theorem branch_mem (m : Int) (i j : Nat) (x y : Sig) (s : Int)
    (hs : s = 1 ∨ s = -1) (hx : x ∈ states m i .any) (hy : y ∈ states m j .any) :
    series m s x y ∈ states m (i+j+1) .branch := by
  simp only [states,lookup_succ,step,mem_dedup,List.mem_flatMap]
  refine ⟨i, List.mem_range.mpr (by omega),x,?_,y,?_,?_⟩
  · rw [get_build m (i+j) i (by omega)]; exact hx
  · have eq : i+j+1-1-i=j := by omega
    rw [eq,get_build m (i+j) j (by omega)]; exact hy
  · rcases hs with rfl|rfl <;> simp

theorem single_mem (m : Int) (k : Nat) (x : Sig) (hk : 0 < k)
    (hx : x ∈ states m k .branch) : x ∈ states m k .nonedge := by
  cases k with
  | zero => omega
  | succ k =>
    simp only [states,lookup_succ,step,mem_dedup,List.mem_append] at *
    exact Or.inl hx

theorem multi_mem (m : Int) (i j : Nat) (x y : Sig) (hi : 0 < i) (hj : 0 < j)
    (hx : x ∈ states m i .branch) (hy : y ∈ states m j .nonedge) :
    parallel x y ∈ states m (i+j) .nonedge := by
  have eq : i+j=(i+j-1)+1 := by omega
  rw [eq]
  simp only [states,lookup_succ,step,mem_dedup,List.mem_append,List.mem_flatMap,List.mem_map]
  refine Or.inr ⟨i-1,List.mem_range.mpr (by omega),x,?_,y,?_,rfl⟩
  · have e : i-1+1=i := by omega
    rw [e,get_build m (i+j-1) i (by omega)]; exact hx
  · have e : i+j-1+1-(i-1+1)=j := by omega
    rw [e,get_build m (i+j-1) j (by omega)]; exact hy

theorem addEdge_mem (m : Int) (k : Nat) (x : Sig) (hk : 0 < k)
    (hx : x ∈ states m k .nonedge) : parallel edge x ∈ states m k .adj := by
  cases k with
  | zero => omega
  | succ k =>
    simp only [states,lookup_succ,step,mem_dedup,List.mem_map] at *
    exact ⟨x,hx,rfl⟩

theorem deriv_mem (m : Int) (kind : Kind) (k : Nat) (x : Sig)
    (h : Deriv m kind k x) : x ∈ states m k kind := by
  induction h with
  | base => simp [states,lookup,build,get]
  | ser i j x y s hs hx hy ihx ihy => exact branch_mem m i j x y s hs ihx ihy
  | single k x hk hx ih => exact single_mem m k x hk ih
  | multi i j x y hi hj hx hy ihx ihy => exact multi_mem m i j x y hi hj ihx ihy
  | addEdge k x hk hx ih => exact addEdge_mem m k x hk ih
  | anyAdj k x hx ih => exact List.mem_append.mpr (Or.inr ih)
  | anyNonedge k x hx ih => exact List.mem_append.mpr (Or.inl ih)

theorem goodThrough_sound (m : Int) (K k : Nat) (x : Sig) (hk : k ≤ K)
    (h : Deriv m .adj k x) (hg : goodThrough m K = true) :
    (m-1)*x.A+x.C ≠ m*x.B ∧ (m-1)*x.A+x.C ≠ -(m*x.B) := by
  have hm := deriv_mem m .adj k x h
  have H : lookup m k ∈ build m K := by
    have Hk : k < (build m K).length := by rw [build_length]; omega
    have eq : (build m K)[k]? = some (lookup m k) := by
      have he := get_build m K k hk
      simp [get,List.getElem?_eq_getElem Hk] at he ⊢
      exact he
    exact List.mem_of_getElem? eq
  have g : (lookup m k).adj.all (good m) = true := List.all_eq_true.mp hg _ H
  have gg : good m x = true := List.all_eq_true.mp g _ hm
  exact of_decide_eq_true gg

#eval (build 3 4).map fun l => (l.branches.length,l.nonedge.length,l.adj.length)
#eval (build 4 6).map fun l => (l.branches.length,l.nonedge.length,l.adj.length)
#eval goodThrough 3 4
#eval goodThrough 4 6
#print axioms sharp6_family
#print axioms sharp8_family
#print axioms constant_ratio
#print axioms deriv_mem
#print axioms goodThrough_sound

#print axioms series_U
#print axioms series_V
#print axioms series_W
#print axioms series_root
#print axioms six_zero
#print axioms six_nontrivial
#print axioms eight_zero
#print axioms eight_nontrivial
#print axioms six_family
#print axioms eight_family

end SeriesParallelCancellation16
