import Std

namespace GohRigidityDirector

-- Structural consequences of equality in the hole-count injection.
def Extra (H : Nat → Prop) (b r z : Nat) : Prop :=
  H z ∧ ¬ (b < z ∧ z < b+r)

theorem no_chain (P : Nat → Prop) (D : Nat)
    (bounded : ∀ z, P z → z < D) (step : ∀ z, P z → P (z+1)) :
    ∀ z, ¬ P z := by
  intro z hz
  have all : ∀ k, P (z+k) := by
    intro k
    induction k with
    | zero => simpa using hz
    | succ k ih => simpa [Nat.add_assoc] using step (z+k) ih
  have bad := bounded (z+D) (all D)
  omega

theorem no_extra (H : Nat → Prop) (D b r : Nat)
    (hb : ¬ H b) (bound : ∀ z, H z → z<D)
    (step : ∀ z, Extra H b r z → H (z+1)) :
    ∀ z, ¬ Extra H b r z := by
  apply no_chain (Extra H b r) D
  · intro z hz; exact bound z hz.1
  · intro z hz
    refine ⟨step z hz, ?_⟩
    intro hh
    by_cases h : z=b
    · exact hb (h ▸ hz.1)
    · exact hz.2 (by omega)

theorem next_B_except_gap (B C H : Nat → Prop) (D b r : Nat)
    (hr : 2≤r) (hbc : C (b+r)) (hbound : ∀ x, B x → x<D)
    (cover : ∀ x, x≤D → B x ∨ C x ∨ H x)
    (sep : ∀ x y, B x → C y → x+r≤y ∨ y+r≤x)
    (sat : ∀ z, Extra H b r z → r≤z ∧ C (z-r)) :
    ∀ x, B x → x≠b → B (x+1) := by
  intro x hx hxb
  have hxD := hbound x hx
  rcases cover (x+1) (by omega) with hb | hc | hh
  · exact hb
  · have hs := sep x (x+1) hx hc; omega
  · by_cases hg : b<x+1 ∧ x+1<b+r
    · have hs := sep x (b+r) hx hbc; omega
    · obtain ⟨hz,hc⟩ := sat (x+1) ⟨hh,hg⟩
      have hs := sep x (x+1-r) hx hc; omega

theorem next_B_interval (B : Nat → Prop) (D a b : Nat)
    (ha : B a) (amin : ∀ x, B x → a≤x)
    (bounded : ∀ x, B x → x<D)
    (next : ∀ x, B x → x≠b → B (x+1)) :
    ∀ x, B x ↔ a≤x ∧ x≤b := by
  have upper : ∀ x, B x → x≤b := by
    intro x hx
    by_cases h : x≤b
    · exact h
    · have no := no_chain (fun z => B z ∧ b<z) D
        (fun z hz => bounded z hz.1)
        (fun z hz => ⟨next z hz.1 (by omega),by omega⟩)
      exact False.elim (no x ⟨hx,by omega⟩)
  have all : ∀ k, a+k≤b → B (a+k) := by
    intro k
    induction k with
    | zero => intro _; simpa using ha
    | succ k ih =>
      intro hk
      have hp := ih (by omega)
      simpa [Nat.add_assoc] using next (a+k) hp (by omega)
  intro x
  constructor
  · intro hx; exact ⟨amin x hx,upper x hx⟩
  · intro hx
    have h := all (x-a) (by omega)
    rw [show a+(x-a)=x by omega] at h
    exact h

-- Counting distinct holes forced by the rightmost neighbor at distance one.
-- bs lists B\{b}, where b is the least B point. hs lists the holes.
theorem many_holes (D b : Nat) (bs hs : List Nat)
    (nodup : bs.Nodup) (bound : ∀ x ∈ bs, b<x ∧ x≤D)
    (holes : ∀ x ∈ bs, D+b+1-x ∈ hs) :
    bs.length ≤ hs.length := by
  let f := fun x : Nat => D+b+1-x
  have mapNodup : (bs.map f).Nodup := by
    unfold List.Nodup
    rw [List.pairwise_map]
    apply List.Pairwise.imp_of_mem _ nodup
    intro x y hx hy hne hEq
    have hx' := bound x hx
    have hy' := bound y hy
    dsimp [f] at hEq
    apply hne; omega
  have incl : bs.map f ⊆ hs := by
    intro z hz
    rcases List.mem_map.mp hz with ⟨x,hx,rfl⟩
    exact holes x hx
  simpa using mapNodup.length_le_of_subset incl

#print axioms no_chain
#print axioms no_extra
#print axioms next_B_except_gap
#print axioms next_B_interval
#print axioms many_holes

end GohRigidityDirector
