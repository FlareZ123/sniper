import Std

namespace TwoSidedReserve14

-- The two coverage windows used in the proof.  The final exponent
-- comparisons are literal linear identities; no numeric search is used.
theorem parameters (t : Nat) (ht : 4 <= t) :
    let h := 4*t; let g := 8*t; let M := 16*t; let K := 22*t
    h < g ∧ g < M ∧ M + h + 2*t = K ∧
    K + 10*t = 2*M ∧ K + 2*t = M+g ∧
    K + 2*t + 1 = M+2*h+1 ∧ 2 <= M-2 := by
  dsimp
  omega

theorem forwardCoverage (t j s : Nat) (_ht : 4 <= t) (hj : j <= 1)
    (hl : 16*t+4*t+1 <= s) (hu : s < 2*(16*t)+j) :
    let i := s-(16*t+j)
    2 <= i ∧ i < 16*t ∧ s = 16*t+j+i := by
  dsimp
  omega

theorem reverseCoverage (t s : Nat) (_ht : 4 <= t)
    (hl : 16*t+4*t+1 <= s) (hu : s <= 2*(16*t)) :
    let j := s-(16*t+1)
    2 <= j ∧ j < 16*t ∧ s = 16*t+1+j := by
  dsimp
  omega

theorem reverseFirstGap (t : Nat) (ht : 4 <= t) :
    2 <= 16*t-2 ∧ 16*t-2 < 16*t ∧ (16*t-2)+1=16*t-1 := by
  omega

-- Abstract exact Sardinas-Patterson closure.  If the only initial
-- residual is a fixed nonempty word r, and r is incomparable with all
-- source words, then all reachable residuals equal r.
inductive SP {A : Type} (C : List (List A)) : List A → Prop where
  | initial {u v z} : u ∈ C → v ∈ C → u ≠ v → v = u ++ z → SP C z
  | left {s c z} : SP C s → c ∈ C → s = c ++ z → SP C z
  | right {s c z} : SP C s → c ∈ C → c = s ++ z → SP C z

theorem singletonResidual {A : Type} (C : List (List A)) (r : List A)
    (hinit : ∀ u v z, u ∈ C → v ∈ C → u ≠ v → v = u ++ z → z = r)
    (hleft : ∀ c z, c ∈ C → r ≠ c ++ z)
    (hright : ∀ c z, c ∈ C → c ≠ r ++ z)
    {s : List A} (hs : SP C s) : s = r := by
  induction hs with
  | initial hu hv hne heq => exact hinit _ _ _ hu hv hne heq
  | left hp hc heq ih =>
    exact False.elim (hleft _ _ hc (ih.symm.trans heq))
  | right hp hc heq ih =>
    exact False.elim (hright _ _ hc (heq.trans (congrArg (fun x => x ++ _) ih)))

theorem noEmptyResidual {A : Type} (C : List (List A)) (r : List A)
    (hn : r ≠ [])
    (hinit : ∀ u v z, u ∈ C → v ∈ C → u ≠ v → v = u ++ z → z = r)
    (hleft : ∀ c z, c ∈ C → r ≠ c ++ z)
    (hright : ∀ c z, c ∈ C → c ≠ r ++ z) : ¬ SP C [] := by
  intro h
  exact hn (singletonResidual C r hinit hleft hright h).symm

#print axioms parameters
#print axioms forwardCoverage
#print axioms reverseCoverage
#print axioms reverseFirstGap
#print axioms singletonResidual
#print axioms noEmptyResidual

end TwoSidedReserve14
