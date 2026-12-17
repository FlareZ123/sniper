import TerminalBridge42

/-!
Agent 7: close the composition boundary between the arbitrary-position
family-B compression and the exact 12-prefix terminal certificate.

This theorem does not prove the finite terminal certificate. It states exactly
what that certificate must establish and composes it with the already kernel-
checked occurrence-preserving compression. Repeated values are permitted.
-/

namespace DavenportExact42

/-- A terminal exclusion certificate for every compressed family-B instance
rules out the original length-38 atom. The domain may be any finite or
infinite list of odd-coordinate pair sums; the external terminal theorem is
the only finite-search premise. -/
theorem familyB_terminal_no_atom
    (xs : List CRTVec)
    (fs : List (List CRTVec × CRTVec))
    (domain : List (Vec 5))
    (ha : atomCRT xs)
    (hlen : xs.length = 38)
    (hf12 : fs.length = 12)
    (hp : xs.Perm (fs.map Prod.fst).flatten)
    (hf : ∀ f ∈ fs, ValidFiber f)
    (hdomain : ∀ b : List CRTVec, b.length = 2 →
      (blockSumCRT b).2 ∈ domain)
    (hterminal : ∀ (ps ys : List CRTVec),
      atomCRT (ps ++ ys) →
      (∀ x ∈ ps, x.1 = (fun _ => 0)) →
      ys ≠ [] →
      ps.length = 13 →
      (∀ x ∈ ps, x.2 ∈ domain) →
      ∀ pref : List (Vec 5), pref.length = 12 →
        (∀ a ∈ pref, a ∈ domain) →
        ¬ SafeOddPrefix ps ys pref) :
    False := by
  obtain ⟨ps, hpslen, _hperm, hpair, hcompressed⟩ :=
    familyB_compression xs fs ha hlen hf12 hp hf
  have hys : fs.map Prod.snd ≠ [] := by
    intro he
    have hz : fs.length = 0 := by
      simpa using congrArg List.length he
    omega
  let pairs := ps.map blockSumCRT
  have hlenPairs : pairs.length = 13 := by simp [pairs, hpslen]
  have hbin : ∀ x ∈ pairs, x.1 = (fun _ => 0) := by
    intro x hx
    obtain ⟨b, hb, rfl⟩ := List.mem_map.mp hx
    exact (hpair b hb).2
  have hdom : ∀ x ∈ pairs, x.2 ∈ domain := by
    intro x hx
    obtain ⟨b, hb, rfl⟩ := List.mem_map.mp hx
    exact hdomain b (hpair b hb).1
  exact terminal_exclusion pairs (fs.map Prod.snd) domain
    hcompressed hbin hys hlenPairs hdom
    (hterminal pairs (fs.map Prod.snd) hcompressed hbin hys hlenPairs hdom)

#print axioms familyB_terminal_no_atom

end DavenportExact42
