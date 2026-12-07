import Std
set_option autoImplicit false

namespace VNumber6
def bc (b : Bool) : Nat := if b then 1 else 0
def petalWeight (p : Bool × Bool) : Nat := bc p.1 + bc p.2
def petalValid (center : Bool) (p : Bool × Bool) : Prop :=
  (p.1 = true → p.2 = false) ∧
  (center = true → p.1 = false ∧ p.2 = false) ∧
  (center = false → p.1 = true ∨ p.2 = true)
def petalsWeight (ps : List (Bool × Bool)) : Nat :=
  (ps.map petalWeight).sum

theorem singlePetal (c : Bool) (p : Bool × Bool)
    (h : petalValid c p) : petalWeight p = 1 - bc c := by
  rcases p with ⟨u,v⟩
  cases c <;> cases u <;> cases v <;> simp_all [petalValid, petalWeight, bc]

theorem branchWeight (c : Bool) (ps : List (Bool × Bool))
    (h : ∀ p ∈ ps, petalValid c p) :
    petalsWeight ps = ps.length * (1 - bc c) := by
  induction ps with
  | nil => simp [petalsWeight]
  | cons p ps ih =>
    have hp := singlePetal c p (h p (by simp))
    have ht := ih (fun q hq => h q (by simp [hq]))
    simp only [petalsWeight, List.map_cons, List.sum_cons, List.length_cons] at *
    rw [hp, ht, Nat.add_mul]
    omega

theorem threeBranches (d : Nat) (hd : d ≥ 1)
    (a b c : Bool) (as bs cs : List (Bool × Bool))
    (ha : as.length = d) (hb : bs.length = d) (hc : cs.length = d)
    (h1 : ∀ p ∈ as, petalValid a p)
    (h2 : ∀ p ∈ bs, petalValid b p)
    (h3 : ∀ p ∈ cs, petalValid c p)
    (hcent : bc a + bc b + bc c ≤ 1) :
    bc a + petalsWeight as + bc b + petalsWeight bs + bc c + petalsWeight cs ≥ 2*d+1 := by
  rw [branchWeight a as h1, branchWeight b bs h2, branchWeight c cs h3, ha, hb, hc]
  cases a <;> cases b <;> cases c <;> simp [bc] at * <;> omega

inductive Center where | a | b | c deriving DecidableEq, Repr
inductive Vertex (d : Nat) where
  | central (t : Center)
  | leaf (t : Center) (i : Fin d) (s : Bool)
  deriving DecidableEq, Repr
abbrev Pairing (d : Nat) := Vertex d × Vertex d
def others : Center → Center × Center
  | .a => (.b,.c)
  | .b => (.a,.c)
  | .c => (.a,.b)
def edge {d : Nat} : Pairing d → Prop
  | (.central t, .central u) => t ≠ u
  | (.central t, .leaf u _ _) => t = u
  | (.leaf t _ _, .central u) => t = u
  | (.leaf t i s, .leaf u j r) => t = u ∧ i = j ∧ s ≠ r
def core {d : Nat} : Vertex d → Nat
  | .central _ => 1
  | .leaf _ _ _ => 0
def ind {d : Nat} (x y : Vertex d) : Nat := if x = y then 1 else 0
def deg {d : Nat} (e : Pairing d) (y : Vertex d) : Nat :=
  ind e.1 y + ind e.2 y
def witness {d : Nat} : Vertex d → Pairing d × Pairing d
  | .central t =>
    ((.central t,.central (others t).1), (.central t,.central (others t).2))
  | .leaf t i s =>
    ((.leaf t i s,.central t), (.central (others t).1,.central (others t).2))

theorem witnessEdges {d : Nat} (x : Vertex d) :
    edge (witness x).1 ∧ edge (witness x).2 := by
  cases x with
  | central t => cases t <;> simp [witness, edge, others]
  | leaf t i s => cases t <;> simp [witness, edge, others]

theorem witnessDegree {d : Nat} (x y : Vertex d) :
    deg (witness x).1 y + deg (witness x).2 y = core y + ind x y := by
  cases x with
  | central t =>
    cases y with
    | central u => cases t <;> cases u <;> simp [deg, witness, core, ind, others]
    | leaf u j r => cases t <;> simp [deg, witness, core, ind, others]
  | leaf t i s =>
    cases y with
    | central u => cases t <;> cases u <;> simp [deg, witness, core, ind, others]
    | leaf u j r => simp [deg, witness, core, ind, others]

theorem higherPowerDegree (k : Nat) (hk : k ≥ 2) :
    3+2*(k-2)=2*k-1 := by omega

#print axioms singlePetal
#print axioms branchWeight
#print axioms threeBranches
#print axioms witnessEdges
#print axioms witnessDegree
#print axioms higherPowerDegree
end VNumber6
