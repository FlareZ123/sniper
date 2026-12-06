import Std

namespace PaletteWeightedTheta27

-- At an exceptional even row, the two possible signs differ by two mod four.
theorem sign_flip (a h : Nat) (hh : h ≥ 1) :
    (a + h + 1 + 2) % 4 = (a + (h - 1)) % 4 := by omega

theorem degree_period (d : Nat) : (d + 8) / 2 % 4 = d / 2 % 4 := by omega

def delta (g : Fin 2) (d : Nat) : Nat := if g.val = 1 ∨ d % 2 = 1 then 1 else 0

def upper (g : Fin 2) (d : Nat) (a : Fin 4) : Prop :=
  g.val = d % 2 ∧ ∃ D : Fin 4, D.val % 2 = g.val ∧
    (a.val + d / 2 + delta g d) % 4 = (D.val + 1) % 4

theorem upper_period (g : Fin 2) (d : Nat) (a : Fin 4) :
    upper g d a ↔ upper g (d % 8) a := by
  have h₁ : d % 2 = d % 8 % 2 := by omega
  have h₂ : delta g d = delta g (d % 8) := by unfold delta; rw [← h₁]
  unfold upper
  constructor <;> intro ⟨h, D, hd, he⟩ <;> refine ⟨?_, D, hd, ?_⟩ <;> omega

abbrev Pair4 := Fin 4 × Fin 4
abbrev Pair2 := Fin 2 × Fin 2
abbrev Rel (α β : Type) := α → β → Prop

def sub {α β : Type} (A B : Rel α β) := ∀ i j, A i j → B i j

def join (A : Rel Pair4 Pair4) (B : Rel Pair4 Pair2) : Rel Pair4 Pair4 :=
  fun r s => ∃ a : Pair4, ∃ b : Pair2,
    A r a ∧ B r b ∧ (a.1.val + b.1.val) % 4 = s.1.val ∧
    (a.2.val + b.2.val) % 4 = s.2.val

theorem join_mono {A A' : Rel Pair4 Pair4} {B B' : Rel Pair4 Pair2}
    (ha : sub A A') (hb : sub B B') : sub (join A B) (join A' B') := by
  intro r s h
  obtain ⟨a,b,h1,h2,h3,h4⟩ := h
  exact ⟨a,b,ha r a h1,hb r b h2,h3,h4⟩

abbrev State := Fin 2 × Fin 4

def terminal (W : Rel State State) : Rel Pair4 Pair2 :=
  fun r x => ∃ u : Fin 4, W (x.1,r.1) (x.2,u) ∧ u ≠ r.2

theorem terminal_mono {W W' : Rel State State} (h : sub W W') :
    sub (terminal W) (terminal W') := by
  intro r x hx
  obtain ⟨u,hu,hn⟩ := hx
  exact ⟨u,h _ _ hu,hn⟩

-- Direct edge contributes the same bit at the two terminals.
def direct : Rel Pair4 Pair2 := fun r x => r.1 ≠ r.2 ∧ x.1 = x.2

def thetaOffsets3 : Array Nat := #[1,2,2,2,2,2,0,0]
def thetaOffsets4 : Array Nat := #[1,3,3,3,3,3,3,3,1,1]
def edges (k : Nat) : List (Nat × Nat) := (List.range k).flatMap fun i =>
  [(0,2*i+2),(2*i+2,2*i+3),(2*i+3,1)]
def total (k : Nat) (off : Array Nat) (mask v : Nat) : Nat :=
  (off[v]! + ((edges k).zipIdx.foldl (fun s ((i,j),idx) =>
    if i = v ∨ j = v then s + (mask / 2^idx) % 2 else s) 0)) % 4

def proper (k : Nat) (off : Array Nat) (mask : Nat) : Bool :=
  (edges k).all fun (i,j) => total k off mask i != total k off mask j

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem frozen_three : (List.range 512).all (fun m => !proper 3 thetaOffsets3 m) = true := by decide

-- The 4096-assignment check is additionally replayed by C++.
#print axioms sign_flip
#print axioms degree_period
#print axioms upper_period
#print axioms join_mono
#print axioms terminal_mono
#print axioms frozen_three

end PaletteWeightedTheta27
