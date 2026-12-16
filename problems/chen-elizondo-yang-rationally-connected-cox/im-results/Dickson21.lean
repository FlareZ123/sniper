import Std

namespace Dickson21

-- N^d represented by nested products so the dimension induction is definitional.
abbrev V : Nat → Type
  | 0 => Unit
  | d+1 => Nat × V d

def le : (d : Nat) → V d → V d → Prop
  | 0, _, _ => True
  | d+1, x, y => x.1 ≤ y.1 ∧ le d x.2 y.2

def Up (d : Nat) (S : V d → Prop) : Prop :=
  ∀ x y, le d x y → S x → S y

def HasBasis (d : Nat) (S : V d → Prop) : Prop :=
  ∃ bs : List (V d), (∀ b ∈ bs, S b) ∧
    ∀ x, S x → ∃ b ∈ bs, le d b x

theorem le_refl : ∀ d (x : V d), le d x x := by
  intro d
  induction d with
  | zero => intro x; exact True.intro
  | succ d ih => intro x; exact ⟨Nat.le_refl _, ih x.2⟩

theorem le_trans : ∀ d (x y z : V d), le d x y → le d y z → le d x z := by
  intro d
  induction d with
  | zero => intro x y z _ _; exact True.intro
  | succ d ih => intro x y z hxy hyz; exact ⟨Nat.le_trans hxy.1 hyz.1, ih _ _ _ hxy.2 hyz.2⟩

private theorem le_sum_of_mem (l : List Nat) (a : Nat) (h : a ∈ l) : a ≤ l.sum := by
  induction l with
  | nil => simp at h
  | cons b l ih =>
    simp only [List.mem_cons] at h
    simp only [List.sum_cons]
    rcases h with rfl | h
    · omega
    · have h' := ih h; omega

-- Dickson's lemma, with no external combinatorics dependency. We prove directly
-- that every upward-closed set is a finite union of principal orthants.
theorem finite_basis (d : Nat) (S : V d → Prop) (hup : Up d S) : HasBasis d S := by
  classical
  induction d with
  | zero =>
    by_cases h : S ()
    · refine ⟨[()], ?_, ?_⟩
      · intro b hb
        have he : b = () := Subsingleton.elim _ _
        exact he ▸ h
      · intro x hx
        exact ⟨(), by simp, True.intro⟩
    · refine ⟨[], by simp, ?_⟩
      intro x hx
      have he : x = () := Subsingleton.elim _ _
      exact False.elim (h (he ▸ hx))
  | succ d ih =>
    let proj : V d → Prop := fun v => ∃ k : Nat, S (k,v)
    have hp : Up d proj := by
      intro x y hxy hx
      obtain ⟨k,hk⟩ := hx
      exact ⟨k,hup (k,x) (k,y) ⟨Nat.le_refl k,hxy⟩ hk⟩
    obtain ⟨bs,hmem,hcov⟩ := ih proj hp
    let first : V d → Nat := fun b => if h : proj b then Classical.choose h else 0
    have hf : ∀ b ∈ bs, S (first b,b) := by
      intro b hb
      have h := hmem b hb
      simp only [first, dite_eq_left h]
      exact Classical.choose_spec h
    let M : Nat := (bs.map first).sum
    have hM : ∀ b ∈ bs, first b ≤ M := by
      intro b hb
      apply le_sum_of_mem
      exact List.mem_map.mpr ⟨b,hb,rfl⟩
    let slice : Nat → V d → Prop := fun k b => S (k,b)
    have hs : ∀ k, Up d (slice k) := by
      intro k x y hxy hx
      exact hup (k,x) (k,y) ⟨Nat.le_refl k,hxy⟩ hx
    let sl : Nat → List (V d) := fun k => Classical.choose (ih (slice k) (hs k))
    have hsl : ∀ k, (∀ b ∈ sl k, S (k,b)) ∧ ∀ x, S (k,x) → ∃ b ∈ sl k, le d b x := by
      intro k
      exact Classical.choose_spec (ih (slice k) (hs k))
    let L : List (V (d+1)) := (List.range (M+1)).flatMap (fun k => (sl k).map (fun b => (k,b)))
    refine ⟨L,?_,?_⟩
    · intro a ha
      obtain ⟨k,hk,ha⟩ := List.mem_flatMap.mp ha
      obtain ⟨b,hb,rfl⟩ := List.mem_map.mp ha
      exact (hsl k).1 b hb
    · intro x hx
      let k := min x.1 M
      have hkm : k ≤ M := Nat.min_le_right _ _
      have hkx : k ≤ x.1 := Nat.min_le_left _ _
      have hsk : S (k,x.2) := by
        by_cases h : x.1 ≤ M
        · have e : k=x.1 := Nat.min_eq_left h
          rw [e]
          exact hx
        · have e : k=M := Nat.min_eq_right (by omega)
          have hpr : proj x.2 := ⟨x.1,hx⟩
          obtain ⟨b,hb,hbx⟩ := hcov x.2 hpr
          exact hup (first b,b) (k,x.2) ⟨by rw [e]; exact hM b hb,hbx⟩ (hf b hb)
      obtain ⟨b,hb,hbx⟩ := (hsl k).2 x.2 hsk
      refine ⟨(k,b),?_,⟨hkx,hbx⟩⟩
      exact List.mem_flatMap.mpr ⟨k,List.mem_range.mpr (by omega),List.mem_map.mpr ⟨b,hb,rfl⟩⟩

theorem union_orthants (d : Nat) (S : V d → Prop) (hup : Up d S) :
    ∃ bs : List (V d), ∀ x, S x ↔ ∃ b ∈ bs, le d b x := by
  obtain ⟨bs,hmem,hcov⟩ := finite_basis d S hup
  refine ⟨bs,fun x => ⟨hcov x,?_⟩⟩
  intro hx
  obtain ⟨b,hb,hbx⟩ := hx
  exact hup b x hbx (hmem b hb)

#print axioms finite_basis
#print axioms union_orthants
end Dickson21
