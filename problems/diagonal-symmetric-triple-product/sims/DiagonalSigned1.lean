import Lean

namespace DiagonalSigned1

structure Step where
  dep : Nat
  arr : Nat
  ds : Int
  asg : Int
  deriving DecidableEq

def D (v : Nat) (s : Step) : Int := if s.dep = v then s.ds else 0
def A (v : Nat) (s : Step) : Int := if s.arr = v then s.asg else 0
def B (v : Nat) (s : Step) : Int := D v s + A v s

def Link (s t : Step) : Prop := s.arr = t.dep ∧ s.asg = -t.ds

theorem opposite_at_vertex (v : Nat) (s t : Step) (h : Link s t) :
    A v s = - D v t := by
  rcases h with ⟨h1,h2⟩
  unfold A D
  rw [h1,h2]
  split <;> omega

-- A nonempty signed path remembers its first and last state.
inductive Path : Step → List Step → Step → Prop where
  | single (s : Step) : Path s [s] s
  | prepend {s t u : Step} {tail : List Step} :
      Link s t → Path t tail u → Path s (s :: tail) u

def net (v : Nat) : List Step → Int
  | [] => 0
  | s::ss => B v s + net v ss

theorem path_balance (v : Nat) {s t : Step} {ss : List Step} (p : Path s ss t) :
    net v ss = D v s + A v t := by
  induction p with
  | single s => simp [net,B]
  | @prepend s t u tail h p ih =>
    simp only [net,B,ih]
    have e := opposite_at_vertex v s t h
    omega

theorem cycle_balance (v : Nat) {s t : Step} {ss : List Step}
    (p : Path s ss t) (h : Link t s) : net v ss = 0 := by
  rw [path_balance v p, opposite_at_vertex v t s h]
  omega

theorem net_append (v : Nat) (ss tt : List Step) :
    net v (ss ++ tt) = net v ss + net v tt := by
  induction ss with
  | nil => simp [net]
  | cons s ss ih => simp only [List.cons_append,net,ih]; omega

theorem cycles_balance (v : Nat) (ws : List (List Step))
    (h : ∀ ss ∈ ws, net v ss = 0) : net v ws.flatten = 0 := by
  induction ws with
  | nil => simp [net]
  | cons w ws ih =>
    simp only [List.flatten_cons, net_append]
    rw [h w (by simp), ih (by intro ss hs; exact h ss (by simp [hs]))]
    omega

-- Sum of at most r walks of length at most 2r is at most 2r².
theorem sum_bound (r : Nat) (ws : List (List Step))
    (h : ∀ ss ∈ ws, ss.length ≤ 2*r) : ws.flatten.length ≤ ws.length * (2*r) := by
  induction ws with
  | nil => simp
  | cons w ws ih =>
    simp only [List.flatten_cons,List.length_append,List.length_cons]
    have hw := h w (by simp)
    have ht := ih (by intro ss hs; exact h ss (by simp [hs]))
    rw [Nat.add_mul]
    omega

theorem quadratic_bound (r : Nat) (ws : List (List Step))
    (hn : ws.length ≤ r) (h : ∀ ss ∈ ws, ss.length ≤ 2*r) :
    ws.flatten.length ≤ 2*r*r := by
  calc
    ws.flatten.length ≤ ws.length*(2*r) := sum_bound r ws h
    _ ≤ r*(2*r) := Nat.mul_le_mul_right _ hn
    _ = 2*r*r := by rw [Nat.mul_comm r (2*r)]

-- If every cycle length has multiplicity divisible by k, and each cycle
-- length is itself divisible by l, the total number of points is a
-- multiple of k*l.  We represent lengths by groups of k equal cycles.
def sumGroups (k l : Nat) (qs : List Nat) : Nat :=
  (qs.map (fun q => k*l*q)).sum

theorem uniform_divisibility (k l : Nat) (qs : List Nat) :
    k*l ∣ sumGroups k l qs := by
  refine ⟨qs.sum, ?_⟩
  induction qs with
  | nil => simp [sumGroups]
  | cons q qs ih =>
    simp only [sumGroups,List.map_cons,List.sum_cons] at *
    rw [ih,Nat.mul_add]

theorem cancel_uniform (k l m : Nat) (hk : k > 0) (qs : List Nat)
    (h : k*m = sumGroups k l qs) : l ∣ m := by
  rcases uniform_divisibility k l qs with ⟨a,ha⟩
  refine ⟨a, ?_⟩
  have he : k*m = k*(l*a) := by rw [h,ha,Nat.mul_assoc]
  exact Nat.eq_of_mul_eq_mul_left hk he

#print axioms opposite_at_vertex
#print axioms path_balance
#print axioms cycle_balance
#print axioms cycles_balance
#print axioms quadratic_bound
#print axioms uniform_divisibility
#print axioms cancel_uniform
end DiagonalSigned1
