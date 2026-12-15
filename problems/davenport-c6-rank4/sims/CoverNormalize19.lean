import CoverLiteral19
open Lean.Grind

/-! Explicit rank-four binary linear changes of basis.  Only the 15/35
normalizing matrices are checked; transport of arbitrary occurrence lists
and preservation of atom minimality are symbolic. -/
namespace DavenportNormalize19
open DavenportCover19 DavenportTags19 DavenportLiteral19 DavenportShapes19 DavenportExact42 DavenportCoefficient117

def packB (a b c d : Bool) : B := BitVec.ofNat 4 ((if a then 1 else 0)+(if b then 2 else 0)+(if c then 4 else 0)+(if d then 8 else 0))
def matRow (m : Nat) (i : Nat) : B := BitVec.ofNat 4 (m >>> (4*i))
def linMap (m : Nat) (b : B) : B := packB (dot (matRow m 0) b) (dot (matRow m 1) b) (dot (matRow m 2) b) (dot (matRow m 3) b)

theorem packB_xor : ∀ a b c d e f g h : Bool,
    packB (a^^e) (b^^f) (c^^g) (d^^h)=packB a b c d ^^^ packB e f g h := by decide

theorem linMap_xor (m : Nat) (a b : B) : linMap m (a ^^^ b)=linMap m a ^^^ linMap m b := by
  unfold linMap
  rw [dot_xor_right,dot_xor_right,dot_xor_right,dot_xor_right,packB_xor]

theorem linMap_zero (m : Nat) : linMap m 0=0 := by
  unfold linMap
  simp only [dot_zero]
  decide

def IsIso (m : Nat) : Prop := (∀ b : B, linMap m b=0 → b=0) ∧ (∀ b : B, ∃ a : B, linMap m a=b)

theorem linMap_inj (m : Nat) (hm : IsIso m) (a b : B) (h : linMap m a=linMap m b) : a=b := by
  have hz : linMap m (a ^^^ b)=0 := by rw [linMap_xor,h]; exact BitVec.xor_self
  exact BitVec.xor_eq_zero_iff.mp (hm.1 _ hz)

def matA (a : B) : Nat := [0,6210,10305,14402,18465,22594,26689,30786,33825,38978,43073,47170,51233,55362,59457,63554][a.toNat]!
def matBTable : List (Nat × Nat) := [(7,33825),(25,33345),(42,33090),(52,34593),(76,33601),(82,34081),(97,34337),(385,17025),(642,16770),(772,46113),(1156,17281),(1282,37921),(1537,42017),(2184,8580),(2320,53825),(2592,57666),(3136,54081),(4240,21121),(4360,37441),(4672,46369),(5152,38689),(6145,49729),(8352,24962),(8512,46625),(8712,41282),(9232,42785),(10242,49474),(12292,46881),(16576,21377),(16672,38433),(16912,42273),(17416,37697),(18436,49985),(20482,38177),(24577,42529)]
def matB (p : Nat) : Nat := ((matBTable.find? fun x => x.1==p).getD (0,0)).2

theorem matA_iso : ∀ a : B, a≠0 → IsIso (matA a) := by unfold IsIso; decide
theorem matA_support : ∀ a b : B, a≠0 → ((linMap (matA a) b).toNat≥8 ↔ dot a b=true) := by decide

theorem matB_iso : ∀ p ∈ planes, IsIso (matB p) := by unfold IsIso; decide
theorem matB_support : ∀ p ∈ planes, ∀ b : B, (linMap (matB p) b).toNat<4 ↔ b=0 ∨ p.testBit (b.toNat-1)=true := by decide

def normalize (m : Nat) (v : CRTVec) : CRTVec := (decodeBin (linMap m (encodeBin v.1)),v.2)

theorem normalize_bin (m : Nat) (v : CRTVec) : encodeBin (normalize m v).1=linMap m (encodeBin v.1) := encode_decode _

theorem normalize_sumB (m : Nat) (xs : List CRTVec) :
    sumB ((xs.map (normalize m)).map encodeEntry)=linMap m (sumB (xs.map encodeEntry)) := by
  induction xs with
  | nil => simp only [List.map_nil,sumB,linMap_zero]
  | cons a xs ih =>
    simp only [List.map_cons,sumB,encodeEntry,ih,normalize_bin,linMap_xor]

theorem normalize_sumY (m : Nat) (xs : List CRTVec) :
    sumY ((xs.map (normalize m)).map encodeEntry)=sumY (xs.map encodeEntry) := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp only [List.map_cons,sumY,encodeEntry,normalize,ih]

theorem normalize_zero (m : Nat) (hm : IsIso m) (xs : List CRTVec) :
    zeroSumCRT (xs.map (normalize m)) ↔ zeroSumCRT xs := by
  rw [←encoded_zero_iff,←encoded_zero_iff,normalize_sumB,normalize_sumY]
  have he : linMap m (sumB (xs.map encodeEntry))=0 ↔ sumB (xs.map encodeEntry)=0 :=
    ⟨hm.1 _,fun h => h ▸ linMap_zero m⟩
  rw [he]

theorem normalize_atom (m : Nat) (hm : IsIso m) (xs : List CRTVec) (ha : atomCRT xs) :
    atomCRT (xs.map (normalize m)) := by
  refine ⟨?_,(normalize_zero m hm xs).mpr ha.2.1,?_⟩
  · intro hn; exact ha.1 (List.map_eq_nil_iff.mp hn)
  · intro ys hy hn hz
    obtain ⟨us,hu,rfl⟩ := List.sublist_map_iff.mp hy
    have he := ha.2.2 us hu (fun h => hn (by simp [h])) ((normalize_zero m hm us).mp hz)
    rw [he]

theorem normalize_count (m : Nat) (hm : IsIso m) (b : B) (xs : List CRTVec) :
    countB (linMap m b) ((xs.map (normalize m)).map encodeEntry)=countB b (xs.map encodeEntry) := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [List.map_cons,countB_cons,encodeEntry,normalize_bin,ih]
    have he : linMap m (encodeBin a.1)=linMap m b ↔ encodeBin a.1=b :=
      ⟨linMap_inj m hm _ _,congrArg (linMap m)⟩
    by_cases h : encodeBin a.1=b
    · have h' := he.mpr h
      simp only [h,h',ite_true]
    · have h' : ¬ linMap m (encodeBin a.1)=linMap m b := fun he' => h (he.mp he')
      simp only [h,h',ite_false]

def Canonical (lo : Nat) (xs : List CRTVec) : Prop :=
  ∀ v : B, if v.toNat<lo then countB v (xs.map encodeEntry)=0 else countB v (xs.map encodeEntry)%2=1

theorem canonicalA (xs : List CRTVec) (hA : AtomFamilyA (xs.map encodeEntry)) :
    ∃ m : Nat, IsIso m ∧ Canonical 8 (xs.map (normalize m)) := by
  obtain ⟨a,ha,hA⟩ := hA
  have hm := matA_iso a ha
  refine ⟨matA a,hm,?_⟩
  intro v
  obtain ⟨b,rfl⟩ := hm.2 v
  rw [normalize_count _ hm]
  have hs := matA_support a b ha
  specialize hA b
  cases hdot : dot a b with
  | false =>
    have hlt : (linMap (matA a) b).toNat<8 := by
      apply Classical.byContradiction
      intro hn
      have hh := hs.mp (by omega)
      rw [hdot] at hh; contradiction
    simpa [hlt,hdot] using hA
  | true =>
    have hn : ¬ (linMap (matA a) b).toNat<8 := by have hh := hs.mpr hdot; omega
    simpa [hn,hdot] using hA

theorem canonicalB (xs : List CRTVec) (hB : AtomFamilyB (xs.map encodeEntry)) :
    ∃ m : Nat, IsIso m ∧ Canonical 4 (xs.map (normalize m)) := by
  obtain ⟨p,hp,hB⟩ := hB
  have hm := matB_iso p hp
  refine ⟨matB p,hm,?_⟩
  intro v
  obtain ⟨b,rfl⟩ := hm.2 v
  rw [normalize_count _ hm]
  have he := matB_support p hp b
  by_cases h : (linMap (matB p) b).toNat<4
  · simpa only [h,ite_true,he.mp h] using hB b
  · have h' : ¬ (b=0 ∨ p.testBit (b.toNat-1)=true) := fun hp' => h (he.mpr hp')
    simpa only [h,ite_false,h'] using hB b

theorem atom38_canonical (oracle : CoverageOracle) (xs : List CRTVec) (hl : xs.length=38) (ha : atomCRT xs) :
    ∃ m : Nat, IsIso m ∧ atomCRT (xs.map (normalize m)) ∧ (xs.map (normalize m)).length=38 ∧
      (Canonical 8 (xs.map (normalize m)) ∨ Canonical 4 (xs.map (normalize m))) := by
  rcases atom38_classify oracle xs hl ha with hA|hB
  · obtain ⟨m,hm,hc⟩ := canonicalA xs hA
    exact ⟨m,hm,normalize_atom m hm xs ha,by simp [hl],Or.inl hc⟩
  · obtain ⟨m,hm,hc⟩ := canonicalB xs hB
    exact ⟨m,hm,normalize_atom m hm xs ha,by simp [hl],Or.inr hc⟩

#print axioms matA_iso
#print axioms matB_iso
#print axioms normalize_atom
#print axioms atom38_canonical
end DavenportNormalize19
