import CoverNormalize19
import Compression42
open Lean.Grind

/-! Partition the literal normalized occurrence list by its actual binary
fibers. Any chosen occurrence can remain the singleton in its odd fiber.
All rearrangements are List.Perm; pairing never collapses equal labels. -/
namespace DavenportCompression19
open DavenportCover19 DavenportTags19 DavenportLiteral19 DavenportNormalize19 DavenportShapes19 DavenportExact42 DavenportCoefficient117

-- A generic finite-key partition with no distinct-value condition on xs.
def fiberOf {α β : Type} [DecidableEq β] (key : α → β) (xs : List α) (b : β) : List α :=
  xs.filter (fun x => decide (key x=b))

theorem filter_fiber_other {α β : Type} [DecidableEq β] (key : α → β) (xs : List α) (a b : β) (hne : b≠a) :
    fiberOf key (xs.filter (fun x => !decide (key x=a))) b = fiberOf key xs b := by
  unfold fiberOf
  rw [List.filter_filter]
  apply List.filter_congr
  intro x hx
  by_cases h : key x=b
  · have h' : key x≠a := fun he => hne (h.symm.trans he)
    simp [h,hne]
  · simp [h]

theorem partition_by_keys {α β : Type} [DecidableEq β] (key : α → β) (keys : List β)
    (hn : keys.Nodup) (xs : List α) (hs : ∀ x ∈ xs, key x∈keys) :
    xs.Perm ((keys.map (fiberOf key xs)).flatten) := by
  induction keys generalizing xs with
  | nil =>
    cases xs with
    | nil => exact List.Perm.nil
    | cons a xs => have h := hs a List.mem_cons_self; simp at h
  | cons a keys ih =>
    obtain ⟨hnot,hn'⟩ := List.nodup_cons.mp hn
    let rest := xs.filter (fun x => !decide (key x=a))
    have hr : ∀ x ∈ rest, key x∈keys := by
      intro x hx
      obtain ⟨hx',hne⟩ := List.mem_filter.mp hx
      have hm := hs x hx'
      have hn' : key x≠a := by simpa using hne
      exact (List.mem_cons.mp hm).resolve_left hn'
    have hp := ih hn' rest hr
    have he : keys.map (fiberOf key rest) = keys.map (fiberOf key xs) := by
      apply List.map_congr_left
      intro b hb
      exact filter_fiber_other key xs a b (fun h => hnot (h ▸ hb))
    rw [he] at hp
    have hsplit : xs.Perm (fiberOf key xs a ++ rest) := (List.filter_append_perm (fun x => decide (key x=a)) xs).symm
    exact hsplit.trans (hp.append_left _)

def fiber (xs : List CRTVec) (b : B) : List CRTVec := fiberOf (fun x => encodeBin x.1) xs b

theorem fiber_len (xs : List CRTVec) (b : B) : (fiber xs b).length=countB b (xs.map encodeEntry) := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    rw [List.map_cons,countB_cons]
    unfold fiber fiberOf at ih ⊢
    simp only [List.filter_cons,encodeEntry]
    by_cases h : encodeBin a.1=b
    · simp [h,ih]
    · simp [h,ih]

theorem fiber_mem (xs : List CRTVec) (b : B) (x : CRTVec) :
    x∈fiber xs b ↔ x∈xs ∧ encodeBin x.1=b := by simp [fiber,fiberOf,List.mem_filter]

theorem fiber_bin (xs : List CRTVec) (b : B) (x : CRTVec) (h : x∈fiber xs b) : x.1=decodeBin b := by
  have he := (fiber_mem xs b x).mp h
  rw [←he.2,decode_encode]

def keys (lo : Nat) : List B := (List.range (16-lo)).map (fun i => BitVec.ofNat 4 (lo+i))

theorem keys8_ok : (keys 8).Nodup ∧ ∀ b : B, b∈keys 8 ↔ 8≤b.toNat := by decide
theorem keys4_ok : (keys 4).Nodup ∧ ∀ b : B, b∈keys 4 ↔ 4≤b.toNat := by decide

theorem keys_ok (lo : Nat) (hlo : lo=4 ∨ lo=8) :
    (keys lo).Nodup ∧ ∀ b : B, b∈keys lo ↔ lo≤b.toNat := by
  rcases hlo with rfl|rfl
  · exact keys4_ok
  · exact keys8_ok

theorem keys_length (lo : Nat) : (keys lo).length=16-lo := by simp [keys]

theorem canonical_fiber_odd (lo : Nat) (hlo : lo=4 ∨ lo=8) (xs : List CRTVec) (hc : Canonical lo xs)
    (b : B) (hb : b∈keys lo) : (fiber xs b).length%2=1 := by
  have h := (keys_ok lo hlo).2 b |>.mp hb
  have hc' := hc b
  have hn : ¬ b.toNat<lo := by omega
  rw [fiber_len]
  simpa only [hn,ite_false] using hc'

theorem canonical_partition (lo : Nat) (hlo : lo=4 ∨ lo=8) (xs : List CRTVec) (hc : Canonical lo xs) :
    xs.Perm (((keys lo).map (fiber xs)).flatten) := by
  apply partition_by_keys _ _ (keys_ok lo hlo).1
  intro x hx
  apply ((keys_ok lo hlo).2 _).mpr
  apply Classical.byContradiction
  intro hn
  have hlt : (encodeBin x.1).toNat<lo := by omega
  have hc' := hc (encodeBin x.1)
  have hz : countB (encodeBin x.1) (xs.map encodeEntry)=0 := by simpa only [hlt,ite_true] using hc'
  have hl := fiber_len xs (encodeBin x.1)
  rw [hz] at hl
  have he := List.length_eq_zero_iff.mp hl
  have hm := (fiber_mem xs (encodeBin x.1) x).mpr ⟨hx,rfl⟩
  rw [he] at hm
  simp at hm

def canonicalSingletons (lo : Nat) (ys : B → V) : List CRTVec :=
  (keys lo).map (fun b => (decodeBin b,ys b))

theorem chosen_fiber_labels (lo : Nat) (hlo : lo=4 ∨ lo=8) (xs : List CRTVec) (hc : Canonical lo xs) :
    ∃ ys : B → V, ∀ b ∈ keys lo, (decodeBin b,ys b)∈fiber xs b := by
  classical
  let choose (b : B) : CRTVec := (fiber xs b).headD (decodeBin b,zeroV)
  refine ⟨fun b => (choose b).2,?_⟩
  intro b hb
  have ho := canonical_fiber_odd lo hlo xs hc b hb
  have hn : fiber xs b≠[] := by intro h; rw [h] at ho; contradiction
  have hm : choose b∈fiber xs b := by
    unfold choose
    generalize he : fiber xs b = fs at hn ⊢
    cases fs with
    | nil => contradiction
    | cons a fs => simp
  have he := fiber_bin xs b (choose b) hm
  have hh : (decodeBin b,(choose b).2)=choose b := by apply Prod.ext; exact he.symm; rfl
  rw [hh]
  exact hm

-- Every valid choice of one actual singleton per fiber admits pair blocks;
-- the compressed list is still an atom, and pair count is forced exactly.
theorem compress_canonical_chosen (lo : Nat) (hlo : lo=4 ∨ lo=8) (xs : List CRTVec)
    (hc : Canonical lo xs) (ha : atomCRT xs) (hl : xs.length=38) (ys : B → V)
    (hchoose : ∀ b ∈ keys lo, (decodeBin b,ys b)∈fiber xs b) :
    ∃ ps : List (List CRTVec), 2*ps.length+(16-lo)=38 ∧
      xs.Perm (ps.flatten++canonicalSingletons lo ys) ∧
      (∀ q ∈ ps, q.length=2 ∧ (blockSumCRT q).1=fun _ => 0) ∧
      atomCRT (ps.map blockSumCRT++canonicalSingletons lo ys) := by
  let fs := (keys lo).map (fun b => (fiber xs b,(decodeBin b,ys b)))
  have hvalid : ∀ f ∈ fs, ValidFiber f := by
    intro f hf
    obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hf
    exact ⟨hchoose b hb,canonical_fiber_odd lo hlo xs hc b hb,fun x hx => fiber_bin xs b x hx⟩
  have hfst : fs.map Prod.fst=(keys lo).map (fiber xs) := by simp [fs,List.map_map,Function.comp_def]
  have hsnd : fs.map Prod.snd=canonicalSingletons lo ys := by simp [fs,canonicalSingletons,List.map_map,Function.comp_def]
  have hp := canonical_partition lo hlo xs hc
  rw [←hfst] at hp
  obtain ⟨ps,hperm,hpair,hcount⟩ := chosen_fibers_pairing fs hvalid
  have hlen := hp.length_eq
  have hfs : fs.length=16-lo := by simp [fs,keys_length]
  rw [hfs,←hlen,hl] at hcount
  rw [hsnd] at hperm
  have hpp := (hp.trans hperm).trans List.perm_append_comm
  refine ⟨ps,hcount,hpp,hpair,?_⟩
  let blocks := ps++(canonicalSingletons lo ys).map (fun x => [x])
  have hblocks : xs.Perm blocks.flatten := by simp only [blocks,List.flatten_append,flatten_singletons]; exact hpp
  have hn : ∀ q ∈ blocks, q≠[] := by
    intro q hq
    simp only [blocks,List.mem_append,List.mem_map] at hq
    rcases hq with hq|⟨a,_,rfl⟩
    · have h := (hpair q hq).1
      intro he; simp [he] at h
    · simp
  have hatom := compression_of_perm xs blocks hblocks ha hn
  simpa only [blocks,List.map_append,map_singletons] using hatom

theorem compress_canonical (lo : Nat) (hlo : lo=4 ∨ lo=8) (xs : List CRTVec)
    (hc : Canonical lo xs) (ha : atomCRT xs) (hl : xs.length=38) :
    ∃ ys : B → V, ∃ ps : List (List CRTVec), 2*ps.length+(16-lo)=38 ∧
      xs.Perm (ps.flatten++canonicalSingletons lo ys) ∧
      (∀ q ∈ ps, q.length=2 ∧ (blockSumCRT q).1=fun _ => 0) ∧
      atomCRT (ps.map blockSumCRT++canonicalSingletons lo ys) := by
  obtain ⟨ys,hy⟩ := chosen_fiber_labels lo hlo xs hc
  exact ⟨ys,compress_canonical_chosen lo hlo xs hc ha hl ys hy⟩

#print axioms partition_by_keys
#print axioms canonical_partition
#print axioms compress_canonical_chosen
#print axioms compress_canonical
end DavenportCompression19
