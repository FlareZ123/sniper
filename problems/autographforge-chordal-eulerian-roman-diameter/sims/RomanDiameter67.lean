import Std

namespace RomanDiameter67

abbrev V := Fin 10

def level (v : V) : Nat := [0,0,1,2,2,3,3,4,5,5][v.val]!
def adj (u v : V) : Bool := u != v && level u <= level v + 1 && level v <= level u + 1

def verts : List V := List.finRange 10
def degree (v : V) : Nat := (verts.filter (adj v)).length

theorem exact_degrees : verts.map degree = [2,2,4,4,4,4,4,4,2,2] := by decide

theorem eulerian_parity : forall v : V, degree v % 2 = 0 := by decide

theorem symmetric : forall u v : V, adj u v = adj v u := by decide

theorem loopless : forall v : V, adj v v = false := by decide

theorem perfect_elimination : forall u v w : V,
    u.val < v.val -> u.val < w.val -> v != w -> adj u v = true -> adj u w = true -> adj v w = true := by decide

theorem level_step : forall u v : V, adj u v = true -> level v <= level u + 1 := by decide

inductive Walk : V -> V -> Nat -> Prop where
  | nil (u : V) : Walk u u 0
  | cons {u v w : V} {n : Nat} : adj u v = true -> Walk v w n -> Walk u w (n+1)

theorem walk_span {u v : V} {n : Nat} (h : Walk u v n) : level v <= level u + n := by
  induction h with
  | nil u => omega
  | @cons u v w n ha hw ih =>
    have hs := level_step u v ha
    omega

theorem five_step_walk : Walk 0 8 5 := by
  exact Walk.cons (v := 2) (by decide) (Walk.cons (v := 3) (by decide) (Walk.cons (v := 5) (by decide) (Walk.cons (v := 7) (by decide) (Walk.cons (v := 8) (by decide) (Walk.nil 8)))))

theorem no_shorter_walk {n : Nat} (h : Walk 0 8 n) : 5 <= n := by
  have hs := walk_span h
  have h0 : level (0 : V) = 0 := by decide
  have h8 : level (8 : V) = 5 := by decide
  omega

def label (v : V) : Nat := if v.val = 2 || v.val = 7 then 2 else 0

theorem exact_weight : (verts.map label).sum = 4 := by decide

theorem roman_cover : forall v : V, label v = 0 ->
    exists u : V, label u = 2 /\ adj u v = true := by decide

theorem max_degree_four : forall v : V, degree v <= 4 := by decide

/-- Any RDF covers the order by its one-labels and the closed neighborhoods of two-labels. -/
theorem low_weight_exclusion (s1 s2 : Nat) (hc : 10 <= s1 + 5*s2) : 4 <= s1 + 2*s2 := by omega

/-- Odd clique blow-up of an even-degree vertex preserves even degree. -/
theorem odd_blowup_degree (d m : Nat) (hd : d % 2 = 0) (hm : m % 2 = 1) :
    (m*(d+1)-1) % 2 = 0 := by
  have hp : 0 < m := by omega
  have hprod : (m*(d+1)) % 2 = 1 := by simp [Nat.mul_mod, Nat.add_mod, hd, hm]
  omega

#print axioms exact_degrees
#print axioms eulerian_parity
#print axioms perfect_elimination
#print axioms no_shorter_walk
#print axioms exact_weight
#print axioms roman_cover
#print axioms low_weight_exclusion
#print axioms odd_blowup_degree

end RomanDiameter67
