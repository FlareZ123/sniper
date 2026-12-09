import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace CubeComplement28
abbrev V := Fin 32

def adj (u v : V) : Bool := [1,2,4,8,16].contains (u.val ^^^ v.val)
def color (b : Nat) (u : V) : Bool := b.testBit u.val

def legal (b c : Nat) : Prop :=
  (∀ v : V, color b v = true → color c v = true) ∧
  (∀ v : V, color c v = true → color b v = true ∨
    ∃ u : V, color b u = true ∧ adj u v = true ∧ color b v = false ∧
      (∀ w : V, adj u w = true → color b w = false → w = v))

def fort (f : Nat) : Prop := ∀ u v : V,
  color f u = false → adj u v = true → color f v = true →
  ∃ w : V, adj u w = true ∧ color f w = true ∧ w ≠ v

def disjoint (b f : Nat) : Prop := ∀ v : V, color f v = true → color b v = false

def complete (b : Nat) : Prop := ∀ v : V, color b v = true

inductive schedule (b : Nat) : Nat → Nat → Prop where
  | zero : schedule b 0 b
  | succ {k c d} : schedule b k c → legal c d → schedule b (k+1) d

theorem fort_preserved {b c f : Nat} (hf : fort f) (hdis : disjoint b f) (hl : legal b c) : disjoint c f := by
  intro v hv
  cases hc : color c v with
  | false => rfl
  | true =>
    rcases hl.2 v hc with hb | ⟨u,hu,huv,_,huniq⟩
    · rw [hdis v hv] at hb; contradiction
    · have huf : color f u = false := by
        cases h : color f u with
        | false => rfl
        | true => rw [hdis u h] at hu; contradiction
      obtain ⟨w,haw,hfw,hn⟩ := hf u v huf huv hv
      exact False.elim (hn (huniq w haw (hdis w hfw)))

theorem schedule_preserved {b c f k : Nat} (hf : fort f) (hdis : disjoint b f) (hs : schedule b k c) : disjoint c f := by
  induction hs with
  | zero => exact hdis
  | succ _ hl ih => exact fort_preserved hf ih hl

def S : Nat := 0xf70ce225
def C : Nat := 0x08f31dda
def F : Nat := 0xe70ce225

def states : List Nat := [S,0xf76cf225,0xf77df225,0xf77ff335,0xfffff777,0xffffffff]

-- A finite certificate uses the full legal force condition, not a local count shortcut.
theorem success_steps : (∀ i : Fin 5, legal (states[i.val]!) (states[i.val+1]!)) := by
  unfold legal; decide

theorem seed_size : ((List.finRange 32).filter (color S)).length = 16 := by decide

theorem literal_complement : ∀ v : V, color C v = !(color S v) := by decide

theorem residual_is_fort : fort F := by unfold fort; decide

theorem residual_disjoint : disjoint C F := by unfold disjoint; decide

theorem fort_nonempty : color F ⟨0,by decide⟩ = true := by decide

theorem success : ∃ c, schedule S 5 c ∧ complete c := by
  refine ⟨0xffffffff,?_,?_⟩
  · exact .succ (.succ (.succ (.succ (.succ .zero (success_steps ⟨0,by decide⟩)) (success_steps ⟨1,by decide⟩)) (success_steps ⟨2,by decide⟩)) (success_steps ⟨3,by decide⟩)) (success_steps ⟨4,by decide⟩)
  · unfold complete; decide

theorem complement_fails : ∀ k c, schedule C k c → ¬ complete c := by
  intro k c hs hc
  have hd := schedule_preserved residual_is_fort residual_disjoint hs ⟨0,by decide⟩ fort_nonempty
  rw [hc _] at hd
  contradiction

theorem complement_counterexample :
    ((List.finRange 32).filter (color S)).length = 16 ∧
    (∀ v : V, color C v = !(color S v)) ∧
    (∃ c, schedule S 5 c ∧ complete c) ∧
    (∀ k c, schedule C k c → ¬ complete c) :=
  ⟨seed_size,literal_complement,success,complement_fails⟩

#print axioms complement_counterexample
end CubeComplement28
