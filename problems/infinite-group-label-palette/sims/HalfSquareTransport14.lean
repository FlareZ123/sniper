import Std

/-! A14 literal incidence transport and primitive profile core.
The graph matching/cycle theorem is analytic; these lemmas certify its local
edge-list updates and all marker arithmetic without finite search. -/

namespace HalfSquareTransport14

def aCount (a : Nat) (L : List (Nat × Nat)) : Nat :=
  L.countP fun e => e.1 == a

def bCount (b : Nat) (L : List (Nat × Nat)) : Nat :=
  L.countP fun e => e.2 == b

theorem transport_bCount (u v b x : Nat) (L : List (Nat × Nat)) :
    bCount x ((v,b)::L) = bCount x ((u,b)::L) := by
  simp [bCount, List.countP_cons]

theorem transport_aCounts (u v b : Nat) (L : List (Nat × Nat)) (h : u ≠ v) :
    aCount u ((u,b)::L) = aCount u ((v,b)::L) + 1 ∧
    aCount v ((v,b)::L) = aCount v ((u,b)::L) + 1 := by
  simp [aCount, h, Ne.symm h]

theorem transport_other (u v b x : Nat) (L : List (Nat × Nat))
    (hu : x ≠ u) (hv : x ≠ v) :
    aCount x ((v,b)::L) = aCount x ((u,b)::L) := by
  simp [aCount, Ne.symm hu, Ne.symm hv]

theorem transport_nodup (u v b : Nat) (L : List (Nat × Nat))
    (h : (u,b) ∉ L) (hn : ((v,b)::L).Nodup) :
    ((u,b)::L).Nodup := by
  exact List.nodup_cons.mpr ⟨h, (List.nodup_cons.mp hn).2⟩

theorem completion_counts (u v b : Nat) (L : List (Nat × Nat)) (h : u ≠ v) :
    aCount u ((u,b)::(v,b)::L) = aCount u L + 1 ∧
    aCount v ((u,b)::(v,b)::L) = aCount v L + 1 ∧
    bCount b ((u,b)::(v,b)::L) = bCount b L + 2 := by
  simp [aCount, bCount, h, Ne.symm h, Nat.add_assoc]

theorem completion_other_B (u v b x : Nat) (L : List (Nat × Nat)) (h : x ≠ b) :
    bCount x ((u,b)::(v,b)::L) = bCount x L := by
  simp [bCount, Ne.symm h]

theorem completion_other_A (u v b x : Nat) (L : List (Nat × Nat))
    (hu : x ≠ u) (hv : x ≠ v) :
    aCount x ((u,b)::(v,b)::L) = aCount x L := by
  simp [aCount, Ne.symm hu, Ne.symm hv]

theorem completion_nodup (u v b : Nat) (L : List (Nat × Nat)) (h : u ≠ v)
    (hu : (u,b) ∉ L) (hv : (v,b) ∉ L) (hn : L.Nodup) :
    ((u,b)::(v,b)::L).Nodup := by
  simp [List.nodup_cons, h, hu, hv, hn]

def Primitive (x y : Int) : Prop :=
  ∀ p : Int, 1 < p → ¬ (p ∣ x ∧ p ∣ y)

theorem unit_left (x y : Int) (h : x = 1 ∨ x = -1) : Primitive x y := by
  intro p hp hxy
  rcases hxy with ⟨hx,hy⟩
  have hunit : x.natAbs = 1 := by
    rcases h with rfl|rfl <;> decide
  have hn := Int.natAbs_dvd_natAbs.mpr hx
  rw [hunit] at hn
  have hle := Nat.le_of_dvd (by decide : 0 < (1:Nat)) hn
  omega

theorem primitive_swap (x y : Int) (h : Primitive x y) : Primitive y x := by
  intro p hp hh
  exact h p hp ⟨hh.2,hh.1⟩

theorem two_odd (k : Int) : Primitive (-2) (1-2*k) := by
  intro p hp h
  have hd : p ∣ 2 := by
    have := Int.dvd_neg.mpr h.1
    simpa using this
  have hn : p.natAbs ∣ (2 : Nat) := by
    have hh := Int.natAbs_dvd_natAbs.mpr hd
    simpa using hh
  have hle : p.natAbs ≤ 2 := Nat.le_of_dvd (by decide) hn
  have hp2 : p = 2 := by omega
  rw [hp2, Int.dvd_iff_emod_eq_zero] at h
  omega

theorem marker_profiles (a c b d : Int)
    (ha : (a=1 ∧ c=0) ∨ (a=0 ∧ c=1) ∨ (a=1 ∧ c=1))
    (hb : (b=0 ∧ d=0) ∨ (∃ k : Int, b=2 ∧ d=2*k) ∨
      (∃ k : Int, b=2*k ∧ d=2)) :
    Primitive (a-b) (c-d) := by
  rcases ha with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩ <;>
  rcases hb with ⟨rfl,rfl⟩|⟨k,rfl,rfl⟩|⟨k,rfl,rfl⟩
  · apply unit_left; omega
  · apply unit_left; omega
  · apply primitive_swap; exact two_odd k
  · apply primitive_swap; apply unit_left; omega
  · exact two_odd k
  · apply primitive_swap; apply unit_left; omega
  · apply unit_left; omega
  · apply unit_left; omega
  · apply primitive_swap; apply unit_left; omega

theorem star_profiles (b d : Int)
    (h : (b=0 ∧ d=0) ∨ (b=1 ∧ d=0) ∨ (b=0 ∧ d=1)) :
    Primitive (1-b) (1-d) := by
  rcases h with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · apply unit_left; omega
  · apply primitive_swap; apply unit_left; omega
  · apply unit_left; omega

#print axioms transport_bCount
#print axioms transport_aCounts
#print axioms transport_other
#print axioms transport_nodup
#print axioms completion_counts
#print axioms completion_other_B
#print axioms completion_other_A
#print axioms completion_nodup
#print axioms marker_profiles
#print axioms star_profiles
end HalfSquareTransport14
