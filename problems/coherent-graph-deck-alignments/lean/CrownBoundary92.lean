import Std
namespace CrownBoundary92

inductive V (d : Nat) where
  | a : Fin d → V d
  | l : Fin d → V d
  | c : Bool → V d
  deriving DecidableEq
inductive Card (d : Nat) where
  | low : Fin d → Bool → Card d
  | middle : Bool → Card d
  deriving DecidableEq

def H : V d → V d → Prop
  | .a i, .l j => i ≠ j
  | .l j, .a i => i ≠ j
  | .a _, .c _ => True
  | .c _, .a _ => True
  | _, _ => False

def O : Card d → V d → V d → Prop
  | k, .a i, .l j => i ≠ j ∧ ∃ t, k = .low j t
  | k, .l j, .a i => i ≠ j ∧ ∃ t, k = .low j t
  | k, .a i, .c t => k = .low i t ∨ k = .middle t
  | k, .c t, .a i => k = .low i t ∨ k = .middle t
  | _, _, _ => False

theorem twoBool (t : Bool) : t = false ∨ t = true := by cases t <;> simp

theorem exact_omissions (u v : V d) (h : H u v) : ∃ k k' : Card d, k ≠ k' ∧ ∀ z, O z u v ↔ z = k ∨ z = k' := by
  cases u <;> cases v <;> simp [H] at h
  case a.l i j =>
    refine ⟨.low j false,.low j true,by simp,?_⟩
    intro z; simp [O,h]
  case l.a j i =>
    refine ⟨.low j false,.low j true,by simp,?_⟩
    intro z; simp [O,h]
  case a.c i t => exact ⟨.low i t,.middle t,by simp,by intro z; rfl⟩
  case c.a t i => exact ⟨.low i t,.middle t,by simp,by intro z; rfl⟩

theorem no_nonedge_omission (k : Card d) (u v : V d) : O k u v → H u v := by
  cases u <;> cases v <;> simp [O,H] <;> intro h _ <;> exact h

abbrev W (d : Nat) := Bool × Option (Fin d)
def pad : W d := (false,none)
def crown (u v : W d) : Prop := u.1 ≠ v.1 ∧ u.2 ≠ v.2
def deletion (u v : W d) : Prop := u ≠ pad ∧ v ≠ pad ∧ crown u v

def phi : Card d → V d → W d
  | _, .a i => (false,some i)
  | .low i _, .l j => if j=i then pad else (true,some j)
  | .low i t, .c s => if s=t then (true,some i) else (true,none)
  | .middle _, .l j => (true,some j)
  | .middle t, .c s => if s=t then pad else (true,none)

theorem card_iso (k : Card d) (u v : V d) : (H u v ∧ ¬ O k u v) ↔ deletion (phi k u) (phi k v) := by
  cases k <;> cases u <;> cases v <;> simp [H,O,phi,deletion,crown,pad] <;> grind

theorem phi_injective (k : Card d) (u v : V d) : phi k u = phi k v → u=v := by
  cases k <;> cases u <;> cases v <;> simp [phi,pad] <;> try grind
  case low.c.c i t s r => cases t <;> cases s <;> cases r <;> simp
  case middle.c.c t s r => cases t <;> cases s <;> cases r <;> simp

theorem phi_surjective (k : Card d) (w : W d) : ∃ u, phi k u = w := by
  rcases w with ⟨s,o⟩
  cases k with
  | low i t =>
    cases s with
    | false =>
      cases o with
      | none => exact ⟨.l i,by simp [phi,pad]⟩
      | some j => exact ⟨.a j,by simp [phi]⟩
    | true =>
      cases o with
      | none => exact ⟨.c (!t),by cases t <;> simp [phi,pad]⟩
      | some j =>
        by_cases h : j=i
        · subst j; exact ⟨.c t,by simp [phi,pad]⟩
        · exact ⟨.l j,by simp [phi,pad,h]⟩
  | middle t =>
    cases s with
    | false =>
      cases o with
      | none => exact ⟨.c t,by simp [phi,pad]⟩
      | some j => exact ⟨.a j,by simp [phi]⟩
    | true =>
      cases o with
      | none => exact ⟨.c (!t),by cases t <;> simp [phi,pad]⟩
      | some j => exact ⟨.l j,by simp [phi]⟩

#print axioms exact_omissions
#print axioms no_nonedge_omission
#print axioms card_iso
#print axioms phi_injective
#print axioms phi_surjective
end CrownBoundary92
