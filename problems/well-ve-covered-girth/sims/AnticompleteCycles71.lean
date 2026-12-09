import Std

namespace AnticompleteCycles71

-- a_i = i, b_i = 7+i, x = 14, y = 15, optional w = 16.
def edges (opt : Bool) : List (Nat × Nat) :=
  [(0,1),(1,2),(2,3),(3,4),(4,5),(5,6),(6,0),
   (7,8),(8,9),(9,10),(10,11),(11,12),(12,13),(13,7),
   (4,11),(0,14),(10,14),(3,15),(7,15)] ++
   (if opt then [(0,16),(7,16)] else [])

def verts (opt : Bool) : List Nat := List.range (if opt then 17 else 16)
def adj (opt : Bool) (x y : Nat) : Bool :=
  (edges opt).any fun e => (e.1 == x && e.2 == y) || (e.1 == y && e.2 == x)
def cov (opt : Bool) (s : List Nat) (v : Nat) : Bool :=
  s.contains v || s.any (adj opt v)
def holes (opt : Bool) (s : List Nat) : List Nat :=
  (verts opt).filter (fun v => !cov opt s v)
def indep (opt : Bool) (s : List Nat) : Bool :=
  (edges opt).all fun e => !(s.contains e.1 && s.contains e.2)
def witness (opt : Bool) (s : List Nat) (u v : Nat) : Bool :=
  adj opt u v && !cov opt s u && !cov opt s v

def sStar : List Nat := [0,2,5,7,9,12]
def configs : List (List Nat × List Nat × Nat) :=
  [([0,2,7,11],[5,9],12),
   ([0,3,9,12],[5,7],2),
   ([0,4,7,9],[2,12],5),
   ([2,5,7,10],[0,12],9)]

def essentials : List (Nat × Nat × Nat) :=
  [(0,0,14),(2,2,3),(5,4,5),(7,7,15),(9,9,10),(12,11,12)]

theorem six_dominates : ∀ opt : Bool,
    indep opt sStar = true ∧ holes opt sStar = [] := by decide

theorem six_essential : ∀ opt : Bool,
    essentials.all (fun e => witness opt (sStar.filter (· != e.1)) e.2.1 e.2.2) = true := by decide

theorem four_max_configs : ∀ opt : Bool,
    configs.all (fun r => indep opt r.1 && holes opt r.1 == r.2.1 && indep opt r.2.1) = true := by decide

theorem four_forced_contacts :
    configs.all (fun r => sStar.filter (fun v => !(r.1 ++ r.2.1).contains v) == [r.2.2]) = true := by decide

def forcedA : List Nat := [2,5]
def forcedB : List Nat := [9,12]
-- A witness to the inactive private leaf for row r must avoid both forced
-- contact positions on the cycle opposite the row's single required contact.
theorem opposite_contacts_forbidden :
    configs.all (fun r =>
      (if r.2.2 < 7 then forcedB else forcedA).all (r.1 ++ r.2.1).contains) = true := by decide

theorem tight_configuration_contacts :
    (forcedA ++ forcedB).filter (fun v => !([0,3,9,12] : List Nat).contains v) = [2,5] ∧
    ([2,5] : List Nat).filter (fun v => ([5,7] : List Nat).contains v) = [5] := by decide

#print axioms six_dominates
#print axioms six_essential
#print axioms four_max_configs
#print axioms four_forced_contacts
#print axioms opposite_contacts_forbidden
#print axioms tight_configuration_contacts

end AnticompleteCycles71
