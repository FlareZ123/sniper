import PuncturePair132
import CodeTerminal2

/-! Literal canonical CRT compression to an arbitrary certified quotient terminal.
No upper bound on the alphabet size and no distinctness assumption. -/
namespace DavenportQuotientBridge2
open DavenportExact42 DavenportCover19 DavenportLiteral19 DavenportNormalize19 DavenportCompression19
open DavenportCoefficient117 DavenportCharacter117 DavenportAtomCubic117 DavenportLiteralCoefficient117
open DavenportPunctureBridge132 DavenportPunctureCodes132 DavenportPuncturePair132 DavenportCountTerminal132
open DavenportCodeTerminal2

theorem canonical_quotient_exclusion (xs : List CRTVec) (ys : B→V)
    (hc : Canonical 4 xs) (ha : atomCRT xs) (hl : xs.length=38)
    (hchoose : ∀ b∈keys 4,(decodeBin b,ys b)∈fiber xs b)
    (ds : Domains) (D F : Codes) (S : Nat)
    (hend : ∀ i z,(decodeBin (key i),z)∈fiber xs (key i)→z∈ds i)
    (hD : ∀ i a b,a∈ds i→b∈ds i→encodeV (addV a b)∈D ++ (0::S::F))
    (hbad : ∀ a∈0::S::F,a∈badCodes (fun i=>ys (key i)))
    (hS : encodeV (negativeOddSum (singletonList (fun i=>ys (key i))))=S)
    (hFbound : ∀ a∈F,a<625) (hS0 : S≠0) (hSF : S∉F)
    (hexclude : ∀ q : List Quotient96.V, q.length=13 →
      (∀ x∈q,x∈D.map Mask96.decode) → Quotient96.total q=Mask96.decode S →
      Quotient96.FullGood (fun x=>x∈F.map Mask96.decode) q → False) : False := by
  obtain ⟨blocks,hcount,hperm,hpair,hatom⟩ := compress_canonical_chosen 4 (Or.inl rfl) xs hc ha hl ys hchoose
  let ps := blocks.map blockSumCRT
  let yy : Fin 12→V := fun i=>ys (key i)
  rw [singletons_eq] at hatom
  have hp : ∀ x∈ps,x.1=fun _=>0 := by
    intro x hx
    obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hx
    exact (hpair q hq).2
  have hlen : ps.length=13 := by simp [ps]; omega
  have hy : singletonList yy≠[] := by
    intro h
    have H := congrArg List.length h
    simp [singletonList,idxs] at H
  apply filtered_to_quotient (pairCodes ps) D F S (by simpa [pairCodes] using hlen)
  · intro a ha'
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp ha'
    obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hx
    apply pair_in_alphabet xs hc q (hpair q hq).1 (hpair q hq).2 _ ds _ hend hD
    intro x hx
    apply hperm.mem_iff.mpr
    exact List.mem_append_left _ (List.mem_flatten.mpr ⟨q,hq,hx⟩)
  · intro a ha'
    obtain ⟨x,_,rfl⟩ := List.mem_map.mp ha'
    exact encodeV_lt x.2
  · exact hFbound
  · rw [sumCode_pairCodes,(singleton_total ps _ hatom hp).2,←negativeOddSum_eq]
    exact hS
  · exact safe_pair_codes ps yy hatom hp hy _ hbad
  · exact hS0
  · exact hSF
  · exact hexclude

#print axioms canonical_quotient_exclusion
end DavenportQuotientBridge2
