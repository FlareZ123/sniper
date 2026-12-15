import CoverCompression19
import BinaryCoverKernel48
open Lean.Grind

/-! Discharge the sole finite support premise from the existing 32,768-mask
certificate. This is a definitional adapter, not a new mask census. -/
namespace DavenportClassification19
open DavenportCover19 DavenportTags19 DavenportMask19 DavenportShapes19 DavenportLiteral19 DavenportNormalize19 DavenportCompression19 DavenportExact42 DavenportCoefficient117

private theorem witness_from_check (s t : Nat)
    (h : DavenportKernel48.coverBy DavenportKernel48.bitWeight s t=true) : CoverWitness s t := by
  obtain ⟨g,_,hg⟩ := DavenportKernel48.coverWitness s t h
  exact ⟨g,hg⟩

private theorem A_from_check (s : Nat) (h : DavenportKernel48.excABy DavenportKernel48.bitWeight s=true) :
    bitWeight s=7 ∧ ∃ r ∈ rowMasks.drop 1, s &&& r=s := by
  simp only [DavenportKernel48.excABy,Bool.and_eq_true] at h
  obtain ⟨hw,ha⟩ := h
  obtain ⟨r,hr,he⟩ := List.any_eq_true.mp ha
  exact ⟨beq_iff_eq.mp hw,r,hr,beq_iff_eq.mp he⟩

private theorem B_from_check (s : Nat) (h : DavenportKernel48.excBBy DavenportKernel48.bitWeight s=true) :
    bitWeight s=11 ∧ ∃ p ∈ planes, s &&& p=0 := by
  simp only [DavenportKernel48.excBBy,Bool.and_eq_true] at h
  obtain ⟨hw,hb⟩ := h
  obtain ⟨p,hp,he⟩ := List.any_eq_true.mp hb
  exact ⟨beq_iff_eq.mp hw,p,hp,beq_iff_eq.mp he⟩

theorem oracle_from_certificate (cert : ∀ s : Nat, s<32768 →
    (DavenportKernel48.coverBy DavenportKernel48.bitWeight s 4 ||
      ((DavenportKernel48.excABy DavenportKernel48.bitWeight s || DavenportKernel48.excBBy DavenportKernel48.bitWeight s) &&
        DavenportKernel48.coverBy DavenportKernel48.bitWeight s 5))=true) : CoverageOracle := by
  intro s hs
  have h := cert s hs
  simp only [Bool.or_eq_true,Bool.and_eq_true] at h
  rcases h with h4|h5
  · exact Or.inl (witness_from_check s 4 h4)
  · obtain ⟨he,hc⟩ := h5
    refine Or.inr ⟨?_,witness_from_check s 5 hc⟩
    rcases he with hA|hB
    · exact Or.inl (A_from_check s hA)
    · exact Or.inr (B_from_check s hB)

-- A compact end-of-upstream statement: the literal length-38 atom admits a
-- binary isomorphism and a compression into exactly the canonical family.
theorem atom38_compressed_of_oracle (oracle : CoverageOracle) (xs : List CRTVec) (hl : xs.length=38) (ha : atomCRT xs) :
    ∃ (m lo : Nat) (ys : B → V) (ps : List (List CRTVec)), IsIso m ∧ (lo=4 ∨ lo=8) ∧
      Canonical lo (xs.map (normalize m)) ∧ 2*ps.length+(16-lo)=38 ∧
      (xs.map (normalize m)).Perm (ps.flatten++canonicalSingletons lo ys) ∧
      (∀ q ∈ ps, q.length=2 ∧ (blockSumCRT q).1=fun _ => 0) ∧
      atomCRT (ps.map blockSumCRT++canonicalSingletons lo ys) := by
  obtain ⟨m,hm,hatom,hlen,hcases⟩ := atom38_canonical oracle xs hl ha
  rcases hcases with hA|hB
  · obtain ⟨ys,ps,hp,hperm,hpair,hca⟩ := compress_canonical 8 (Or.inr rfl) _ hA hatom hlen
    exact ⟨m,8,ys,ps,hm,Or.inr rfl,hA,hp,hperm,hpair,hca⟩
  · obtain ⟨ys,ps,hp,hperm,hpair,hca⟩ := compress_canonical 4 (Or.inl rfl) _ hB hatom hlen
    exact ⟨m,4,ys,ps,hm,Or.inl rfl,hB,hp,hperm,hpair,hca⟩

theorem finiteOracle : CoverageOracle := oracle_from_certificate DavenportKernel48.exactCover

theorem atom38_compressed (xs : List CRTVec) (hl : xs.length=38) (ha : atomCRT xs) :
    ∃ (m lo : Nat) (ys : B → V) (ps : List (List CRTVec)), IsIso m ∧ (lo=4 ∨ lo=8) ∧
      Canonical lo (xs.map (normalize m)) ∧ 2*ps.length+(16-lo)=38 ∧
      (xs.map (normalize m)).Perm (ps.flatten++canonicalSingletons lo ys) ∧
      (∀ q ∈ ps, q.length=2 ∧ (blockSumCRT q).1=fun _ => 0) ∧
      atomCRT (ps.map blockSumCRT++canonicalSingletons lo ys) :=
  atom38_compressed_of_oracle finiteOracle xs hl ha

#print axioms oracle_from_certificate
#print axioms atom38_compressed_of_oracle
#print axioms finiteOracle
#print axioms atom38_compressed
end DavenportClassification19
