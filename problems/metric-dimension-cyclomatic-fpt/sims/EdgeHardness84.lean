import Std

namespace EdgeHardness84

theorem endpointRecovery (a b c d : Int)
    (hab : b = a + 1 ∨ a = b + 1)
    (hcd : d = c + 1 ∨ c = d + 1)
    (hmin : min a b = min c d) (hp : a % 2 = c % 2) : a = c ∧ b = d := by
  rcases hab with hab | hab <;> rcases hcd with hcd | hcd <;> omega

-- The near endpoint at a reference mark is canonical. In a bipartite graph
-- the parity hypothesis follows by comparing the reference and mark colors.
theorem orientedEdgeRecovery {V S : Type} (D : V → S → Int) (r : S)
    (resolves : ∀ x y, (∀ s, D x s = D y s) → x = y)
    (parity : ∀ x y, D x r = D y r → ∀ s, D x s % 2 = D y s % 2)
    (a b c d : V)
    (nearAB : D b r = D a r + 1) (nearCD : D d r = D c r + 1)
    (adjAB : ∀ s, D b s = D a s + 1 ∨ D a s = D b s + 1)
    (adjCD : ∀ s, D d s = D c s + 1 ∨ D c s = D d s + 1)
    (same : ∀ s, min (D a s) (D b s) = min (D c s) (D d s)) : a = c ∧ b = d := by
  have hr : D a r = D c r := by have h := same r; omega
  have h : ∀ s, D a s = D c s ∧ D b s = D d s := fun s =>
    endpointRecovery _ _ _ _ (adjAB s) (adjCD s) (same s) (parity a c hr s)
  exact ⟨resolves a c (fun s => (h s).1), resolves b d (fun s => (h s).2)⟩

-- If the profiles agree, two adjacent height values in both exposed intervals
-- give two edges with identical vectors of minimum endpoint distances.
theorem consecutiveExposure {S : Type} (P Q : S → Int) (p q L : Int)
    (hP : ∀ s, P s = Q s) (hpq : p ≤ q) (hl : q + 1 ≤ p + L) :
    ∃ i : Int, 0 ≤ i ∧ i + 1 ≤ L ∧
      (∀ s, p + i + P s = q + Q s ∧
        p + (i + 1) + P s = q + 1 + Q s) ∧
      (∀ s, min (p + i + P s) (p + (i + 1) + P s) =
        min (q + Q s) (q + 1 + Q s)) := by
  refine ⟨q - p, by omega, by omega, ?_, ?_⟩
  · intro s; have hs := hP s; omega
  · intro s; have hs := hP s; omega

def signA (w h : Int) : Int := max h (1 - w)
def signB (w h : Int) : Int := max 1 (h - w)

theorem negativeSignShadow (W w : Int) (hW : 2 ≤ W) (hw : -W < w ∧ w < 0) :
    let H := W + 2
    let q := H - w
    H < q ∧ q + 1 ≤ H + W ∧ signB w H = signA w q := by
  dsimp [signA, signB]; omega

theorem zeroSignConsecutive : signA 0 2 = signB 0 2 ∧ signA 0 3 = signB 0 3 := by decide

theorem shortSignDisjoint (w p q : Int) (hw : 2 ≤ w) (hp : 1 < p)
    (h : signA w p = signB w q) : p + 1 < q := by
  simp [signA, signB] at h; omega

theorem longSignNoHigher (w H q : Int) (hw : 0 < w) (hH : w + 1 < H)
    (h : signB w H = signA w q) : q < H := by
  simp [signA, signB] at h; omega

theorem signShortLongDistinct (w H p : Int) (hw : 0 < w) (hH : w + 1 < H)
    (hp : H < p) : signB w H ≠ signA w p := by
  simp [signA, signB]; omega

def qStem (wi wj h : Int) : Int × Int := (max 1 (h - wi), max 1 (h - wj))
def pLong (T d : Int) : Int × Int := (T + d, T)

theorem pairShadowIff (T d wi wj q : Int) (hT : 1 < T) (hd : 0 < d) :
    qStem wi wj q = pLong T d ↔ d = wj - wi ∧ q = T + wj := by
  simp only [qStem, pLong, Prod.mk.injEq]; omega

theorem pairConsecutive (W T d wi wj : Int) (hT : 1 < T) (hd : 0 < d)
    (hi : 0 < wi ∧ wi < W) (_hj : 0 < wj ∧ wj ≤ W) (hf : d = wj - wi) :
    T + d < T + wj ∧ T + wj + 1 ≤ T + d + W ∧
      qStem wi wj (T + wj) = pLong T d := by
  refine ⟨by omega, by omega, (pairShadowIff T d wi wj (T + wj) hT hd).2 ⟨hf, rfl⟩⟩

theorem qShortDisjointP (W T wi wj q height : Int) (hT : W + 1 < T)
    (hi : 0 < wi ∧ wi ≤ W) (hj : 0 < wj ∧ wj ≤ W) (hq : T < q)
    (h : max (qStem wi wj q).1 (qStem wi wj q).2 = height) : height < q := by
  simp [qStem] at h; omega

theorem qShortInjective (W T wi wj q q' : Int) (hT : W + 1 < T)
    (hi : 0 < wi ∧ wi ≤ W) (_hj : 0 < wj ∧ wj ≤ W) (hq : T < q)
    (h : qStem wi wj q = qStem wi wj q') : q = q' := by
  simp only [qStem, Prod.mk.injEq] at h; omega

theorem qArmExcluded (W T wi wj q U h : Int) (hT : W + 1 < T)
    (hi : 0 < wi ∧ wi ≤ W) (hj : 0 < wj ∧ wj ≤ W) (hq : T < q ∧ q < U) :
    qStem wi wj q ≠ (max 1 (h - wi), max 1 (U - wj)) ∧
    qStem wi wj q ≠ (max 1 (U - wi), max 1 (h - wj)) := by
  simp only [qStem, ne_eq, Prod.mk.injEq]; omega

theorem rankCount (k m : Nat) : 2*(k+1)+2*(k+1)+2*k+4*k+4*m = 10*k+4*m+4 := by omega

#print axioms endpointRecovery
#print axioms orientedEdgeRecovery
#print axioms consecutiveExposure
#print axioms negativeSignShadow
#print axioms zeroSignConsecutive
#print axioms shortSignDisjoint
#print axioms longSignNoHigher
#print axioms signShortLongDistinct
#print axioms pairShadowIff
#print axioms pairConsecutive
#print axioms qShortDisjointP
#print axioms qShortInjective
#print axioms qArmExcluded
#print axioms rankCount
end EdgeHardness84
