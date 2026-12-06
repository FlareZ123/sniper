import Std

namespace Boundary38

/-- Connectivity of a set using walks whose vertices all lie in the set. -/
inductive ReachWithin {V : Type} (adj : V → V → Prop) (s : V → Prop) : V → V → Prop
  | refl (a : V) : s a → ReachWithin adj s a a
  | step {a b c : V} : s a → adj a b → ReachWithin adj s b c → ReachWithin adj s a c

theorem ReachWithin.mono {V : Type} {adj : V → V → Prop} {s t : V → Prop}
    (incl : ∀ a, s a → t a) {a b : V} (h : ReachWithin adj s a b) : ReachWithin adj t a b := by
  induction h with
  | refl a ha => exact .refl a (incl a ha)
  | step ha hab _ ih => exact .step (incl _ ha) hab ih

theorem ReachWithin.trans {V : Type} {adj : V → V → Prop} {s : V → Prop}
    {a b c : V} (h : ReachWithin adj s a b) (h' : ReachWithin adj s b c) : ReachWithin adj s a c := by
  induction h with
  | refl _ _ => exact h'
  | step ha hab _ ih => exact .step ha hab (ih h')

/-- The non-leaf core of a spanning tree has this attachment property. Any
set containing it stays connected, including the rooted-domination extension. -/
theorem preserveConnectivity {V : Type} (adj : V → V → Prop)
    (symm : ∀ a b, adj a b → adj b a) (core s : V → Prop)
    (incl : ∀ a, core a → s a)
    (conn : ∀ a b, core a → core b → ReachWithin adj core a b)
    (attach : ∀ a, s a → ¬ core a → ∃ b, core b ∧ adj a b)
    (a b : V) (ha : s a) (hb : s b) : ReachWithin adj s a b := by
  have atCore : ∀ x, s x → ∃ y, core y ∧ ReachWithin adj s x y ∧ ReachWithin adj s y x := by
    intro x hx
    by_cases h : core x
    · exact ⟨x, h, .refl x hx, .refl x hx⟩
    · obtain ⟨y, hy, hxy⟩ := attach x hx h
      exact ⟨y, hy, .step hx hxy (.refl y (incl y hy)), .step (incl y hy) (symm x y hxy) (.refl x hx)⟩
  obtain ⟨x, hx, hax, _⟩ := atCore a ha
  obtain ⟨y, hy, _, hyb⟩ := atCore b hb
  exact hax.trans ((ReachWithin.mono incl (conn x y hx hy)).trans hyb)

/-- Eight replicas and a root clique of order three eliminate all rounding and
exceptional finite orders in the 2/5 domination bound. -/
theorem replicationBound (l k d : Nat) (hl : 8*k ≤ d) (hd : 5*d ≤ 2*(8*l+3)) : 5*k ≤ 2*l := by omega

theorem leafTransfer (l k b n : Nat) (h1 : 5*k ≤ 2*l)
    (h2 : b+k=l) (h3 : 2*n+8 ≤ 5*l) : 6*n+24 ≤ 25*b := by omega

/-- Relative domination of a pentagon when only vertex 0 has a root neighbor.
The root is permanently selected and its contribution is encoded by v=0. -/
def cycleAdj (u v : Fin 5) : Bool := (u.val+1)%5 == v.val || (v.val+1)%5 == u.val

def dominates5 (mask : Nat) : Bool := (List.finRange 5).all fun v =>
  v.val == 0 || mask.testBit v.val || (List.finRange 5).any fun u => mask.testBit u.val && cycleAdj u v

def pop5 (mask : Nat) : Nat := ((List.finRange 5).filter fun v => mask.testBit v.val).length

theorem pentagonLower : ∀ m : Fin 32, dominates5 m.val = true → 2 ≤ pop5 m.val := by decide
theorem pentagonUpper : dominates5 10 = true ∧ pop5 10 = 2 := by decide

#print axioms preserveConnectivity
#print axioms replicationBound
#print axioms leafTransfer
#print axioms pentagonLower
#print axioms pentagonUpper

end Boundary38
