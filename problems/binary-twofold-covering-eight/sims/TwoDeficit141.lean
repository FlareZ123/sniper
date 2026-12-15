import Std.Tactic

namespace TwoDeficit141

-- The layer degree-sum identity with 30 selected quotient points.
theorem layer_interval (m L d : Nat) (hd : d ≤ 2) (hm : m ≤ 30)
    (h : 7*m + 2*(30-m) + d = 128+L) :
    14 ≤ m ∧ 5*m + d = 68+L := by omega

theorem fourteen_saturation (L d r T : Nat)
    (hd : d ≤ 2) (hL : 70+d = 68+L)
    (hr : r ≤ L) (hT : T ≤ 2*r+L+d) (hw : 14 ≤ T) :
    d = 2 ∧ L = 4 ∧ r = 4 := by omega

theorem fifteen_support (L d r T : Nat)
    (hd : d ≤ 2) (hL : 75+d = 68+L)
    (hr : r ≤ L) (hT : T ≤ 2*r+L+d) (hw : 15 ≤ T)
    (hp : 15%4 = (7*(r+d))%4) : r+d = 5 ∨ r+d = 9 := by omega

-- Folded nine-cube on 8-bit representatives. The period is 3=e0+e1.
-- Each orbit has one representative with v.toNat % 4 < 2; its layer
-- is v.toNat % 4. All checks use the nine original adjacency offsets.
abbrev V := BitVec 8
def gs : List V := [1,2,4,8,16,32,64,128,255]
def hit (s v : V) : Bool := gs.contains (s ^^^ v)
def full (s v : V) : Bool := hit s v && hit s (v ^^^ 3)
def norm (v : V) : V := if v.toNat % 4 < 2 then v else v ^^^ 3
def candidates (z : V) : List V := ((gs ++ gs.map (z ^^^ ·)).map norm).eraseDups
def repaired (z v : V) : Bool := (hit 0 v || hit z v) && (hit 0 (v ^^^ 3) || hit z (v ^^^ 3))
def repairList (z : V) (b : Nat) : List V := (candidates z).filter (fun v => v.toNat % 4 == b && repaired z v)
def countRepair (z : V) (b : Nat) : Nat := (repairList z b).length

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem geometry_check : ∀ z : Fin 256, z.val ≠ 0 → z.val ≠ 3 →
    countRepair (BitVec.ofNat 8 z.val) 0 ≤ 2 ∧ countRepair (BitVec.ofNat 8 z.val) 1 ≤ 2 := by decide

theorem xorCancel (z v : V) : z ^^^ (z ^^^ v) = v := by rw [← BitVec.xor_assoc, BitVec.xor_self, BitVec.zero_xor]

theorem repaired_mem (z v : V) (hn : v.toNat % 4 < 2) (h : repaired z v = true) : v ∈ candidates z := by
  have h' := (Bool.and_eq_true _ _).mp h
  have hh := (Bool.or_eq_true _ _).mp h'.1
  have hv : v ∈ gs ++ gs.map (z ^^^ ·) := by
    apply List.mem_append.mpr
    rcases hh with h0 | hz
    · left
      simpa [hit] using List.contains_iff_mem.mp h0
    · right
      apply List.mem_map.mpr
      exact ⟨z ^^^ v, List.contains_iff_mem.mp hz, xorCancel z v⟩
  unfold candidates
  apply List.mem_eraseDups.mpr
  exact List.mem_map.mpr ⟨v,hv,by simp [norm,hn]⟩

theorem repair_subset (z : V) (b : Nat) (hb : b < 2) (ds : List V)
    (hd : ∀ v ∈ ds, v.toNat % 4 = b ∧ repaired z v = true) : ds ⊆ repairList z b := by
  intro v hv
  rcases hd v hv with ⟨h0,h1⟩
  have hn : v.toNat % 4 < 2 := by omega
  exact List.mem_filter.mpr ⟨repaired_mem z v hn h1,by simp [h0,h1]⟩

theorem repaired_bound (z : V) (hz0 : z.toNat ≠ 0) (hz3 : z.toNat ≠ 3)
    (b : Nat) (hb : b < 2) (ds : List V) (hn : ds.Nodup)
    (hd : ∀ v ∈ ds, v.toNat % 4 = b ∧ repaired z v = true) : ds.length ≤ 2 := by
  have hz : z.toNat < 256 := z.isLt
  have hc := geometry_check ⟨z.toNat,hz⟩ hz0 hz3
  change countRepair (BitVec.ofNat 8 z.toNat) 0 ≤ 2 ∧ countRepair (BitVec.ofNat 8 z.toNat) 1 ≤ 2 at hc
  rw [BitVec.ofNat_toNat] at hc
  have hsub := hn.length_le_of_subset (repair_subset z b hb ds hd)
  have hcount : countRepair z b ≤ 2 := by
    have hb' : b=0 ∨ b=1 := by omega
    rcases hb' with rfl | rfl
    · exact hc.1
    · exact hc.2
  exact Nat.le_trans hsub hcount

theorem full_translate (s v : V) : full s v = full 0 (s ^^^ v) := by
  simp [full,hit,BitVec.xor_assoc]

set_option maxRecDepth 10000 in
theorem full_zero : ∀ v : V, full 0 v = true ↔ v=1 ∨ v=2 := by decide

theorem no_double_repair (z v : V) (hz0 : z ≠ 0) (hz3 : z ≠ 3) :
    ¬ (full 0 v = true ∧ full z v = true) := by
  rintro ⟨ha,hb⟩
  rw [full_translate] at hb
  have hv := (full_zero v).mp ha
  have hw := (full_zero (z ^^^ v)).mp hb
  have h : z = (z ^^^ v) ^^^ v := by rw [BitVec.xor_assoc,BitVec.xor_self,BitVec.xor_zero]
  rcases hv with rfl | rfl <;> rcases hw with hw | hw <;> rw [hw] at h
  · exact hz0 h
  · exact hz3 h
  · exact hz3 h
  · exact hz0 h

#print axioms layer_interval
#print axioms fourteen_saturation
#print axioms fifteen_support
#print axioms geometry_check
#print axioms repaired_mem
#print axioms repaired_bound
#print axioms no_double_repair
end TwoDeficit141
