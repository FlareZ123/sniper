import W7RepairAgent110
import W7Cut105

namespace W7CutGame82

open Repair

/-- A bad local edge: its three colours are in the palette avoiding h,k,
    and neither of the two hub-world rules guesses the centre colour. -/
def pairBadEdge (g : Rule) (h k : Q) : Nat → Q → Q → Q → Prop :=
  fun i a x b =>
    a = h ∨ a = k ∨ x = h ∨ x = k ∨ b = h ∨ b = k ∨
    g (Fin.ofNat 7 i) h a b = x ∨ g (Fin.ofNat 7 i) k a b = x

theorem noPairHit (g : Rule) (h k : Q) (i : Nat) (a x b : Q)
    (hn : ¬ pairBadEdge g h k i a x b) :
    a ≠ h ∧ a ≠ k ∧ x ≠ h ∧ x ≠ k ∧ b ≠ h ∧ b ≠ k ∧
      g (Fin.ofNat 7 i) h a b ≠ x ∧ g (Fin.ofNat 7 i) k a b ≠ x := by
  simpa [pairBadEdge] using hn

theorem noBadEdge_of_noHit (g : Rule) (h k : Q) (i : Nat) (a x b : Q)
    (haH : a ≠ h) (haK : a ≠ k) (hxH : x ≠ h) (hxK : x ≠ k)
    (hbH : b ≠ h) (hbK : b ≠ k)
    (missH : g (Fin.ofNat 7 i) h a b ≠ x)
    (missK : g (Fin.ofNat 7 i) k a b ≠ x) :
    ¬ pairBadEdge g h k i a x b := by
  simp [pairBadEdge, haH, haK, hxH, hxK, hbH, hbK, missH, missK]

theorem fin7_elim {P : V → Prop} (h0 : P 0) (h1 : P 1) (h2 : P 2)
    (h3 : P 3) (h4 : P 4) (h5 : P 5) (h6 : P 6) : ∀ i, P i := by
  intro i
  have hi : i.val < 7 := i.isLt
  by_cases h0i : i.val = 0
  · have eq : i = 0 := Fin.ext h0i
    simpa [eq] using h0
  by_cases h1i : i.val = 1
  · have eq : i = 1 := Fin.ext h1i
    simpa [eq] using h1
  by_cases h2i : i.val = 2
  · have eq : i = 2 := Fin.ext h2i
    simpa [eq] using h2
  by_cases h3i : i.val = 3
  · have eq : i = 3 := Fin.ext h3i
    simpa [eq] using h3
  by_cases h4i : i.val = 4
  · have eq : i = 4 := Fin.ext h4i
    simpa [eq] using h4
  by_cases h5i : i.val = 5
  · have eq : i = 5 := Fin.ext h5i
    simpa [eq] using h5
  have h6i : i.val = 6 := by omega
  have eq : i = 6 := Fin.ext h6i
  simpa [eq] using h6

def tupleWord (a b c d e f z : Q) : Word := fun i =>
  Fin.cases a (fun i1 =>
    Fin.cases b (fun i2 =>
      Fin.cases c (fun i3 =>
        Fin.cases d (fun i4 =>
          Fin.cases e (fun i5 =>
            Fin.cases f (fun i6 =>
              Fin.cases z (fun i7 => Fin.elim0 i7) i6
            ) i5
          ) i4
        ) i3
      ) i2
    ) i1
  ) i

theorem noBadEdgeAt (g : Rule) (h k : Q) (w : Word)
    (hh : absent w h) (hk : absent w k)
    (hn : ∀ i, ¬ hit g w h i ∧ ¬ hit g w k i) (i : V) :
    ¬ pairBadEdge g h k i.val (w (Repair.prev i)) (w i) (w (Repair.next i)) := by
  have hi : Fin.ofNat 7 i.val = i := by
    apply Fin.ext
    simp
  apply noBadEdge_of_noHit g h k i.val (w (Repair.prev i)) (w i) (w (Repair.next i))
  · exact hh (Repair.prev i)
  · exact hk (Repair.prev i)
  · exact hh i
  · exact hk i
  · exact hh (Repair.next i)
  · exact hk (Repair.next i)
  · simpa [hit, hi] using (hn i).1
  · simpa [hit, hi] using (hn i).2

/-- A proper word missed in both hub worlds is exactly a seven-edge
    bad word in the pair graph. -/
theorem pairBadWord_of_unhit (g : Rule) (h k : Q) (w : Word)
    (hp : proper w) (hh : absent w h) (hk : absent w k)
    (hn : ∀ i, ¬ hit g w h i ∧ ¬ hit g w k i) :
    W7Cut105.BadWord (pairBadEdge g h k) := by
  let a := w 0
  let b := w 1
  let c := w 2
  let d := w 3
  let e := w 4
  let f := w 5
  let z := w 6
  have m0 := noBadEdgeAt g h k w hh hk hn 0
  have m1 := noBadEdgeAt g h k w hh hk hn 1
  have m2 := noBadEdgeAt g h k w hh hk hn 2
  have m3 := noBadEdgeAt g h k w hh hk hn 3
  have m4 := noBadEdgeAt g h k w hh hk hn 4
  have m5 := noBadEdgeAt g h k w hh hk hn 5
  have m6 := noBadEdgeAt g h k w hh hk hn 6
  have v3 : (3 : V).val = 3 := by decide
  have v4 : (4 : V).val = 4 := by decide
  have v5 : (5 : V).val = 5 := by decide
  have v6 : (6 : V).val = 6 := by decide
  refine ⟨a,b,c,d,e,f,z,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
  · simpa [a,z,Repair.next] using hp 6
  · simpa [a,b,Repair.next] using hp 0
  · simpa [b,c,Repair.next] using hp 1
  · simpa [c,d,Repair.next] using hp 2
  · simpa [d,e,Repair.next] using hp 3
  · simpa [e,f,Repair.next] using hp 4
  · simpa [f,z,Repair.next] using hp 5
  · simpa [a,b,z,Repair.prev,Repair.next] using m0
  · simpa [a,b,c,Repair.prev,Repair.next] using m1
  · simpa [b,c,d,Repair.prev,Repair.next] using m2
  · simpa [c,d,e,Repair.prev,Repair.next,v3] using m3
  · simpa [d,e,f,Repair.prev,Repair.next,v4] using m4
  · simpa [e,f,z,Repair.prev,Repair.next,v5] using m5
  · simpa [f,z,a,Repair.prev,Repair.next,v6] using m6

/-- Any rule satisfying PairCondition induces, for every absent-hub pair,
    the two reachability cuts of the seven-phase pair graph. -/
/-- The pairwise necessary condition used by the W7 reduction. -/
def PairCondition (g : Rule) : Prop :=
  ∀ w h k, proper w → absent w h → absent w k → h ≠ k →
    ∃ i, hit g w h i ∨ hit g w k i

theorem pair_condition_has_cuts (g : Rule) (hpair : PairCondition g) (h k : Q) (hne : h ≠ k) :
    ∃ P Q, W7Cut105.Cut (W7Cut105.Edge (pairBadEdge g h k)) P Q := by
  apply (W7Cut105.cut_iff_no_bad_word (H := pairBadEdge g h k)).2
  rintro ⟨a,b,c,d,e,f,z,p0,p1,p2,p3,p4,p5,p6,m0,m1,m2,m3,m4,m5,m6⟩
  let w : Word := tupleWord a b c d e f z
  have c0 := noPairHit g h k 0 z a b m0
  have c1 := noPairHit g h k 1 a b c m1
  have c2 := noPairHit g h k 2 b c d m2
  have c3 := noPairHit g h k 3 c d e m3
  have c4 := noPairHit g h k 4 d e f m4
  have c5 := noPairHit g h k 5 e f z m5
  have c6 := noPairHit g h k 6 f z a m6
  rcases c0 with ⟨zH,zK,aH,aK,bH,bK,miss0H,miss0K⟩
  rcases c1 with ⟨_,_,_,_,cH,cK,miss1H,miss1K⟩
  rcases c2 with ⟨_,_,_,_,dH,dK,miss2H,miss2K⟩
  rcases c3 with ⟨_,_,_,_,eH,eK,miss3H,miss3K⟩
  rcases c4 with ⟨_,_,_,_,fH,fK,miss4H,miss4K⟩
  rcases c5 with ⟨_,_,_,_,_,_,miss5H,miss5K⟩
  rcases c6 with ⟨_,_,_,_,_,_,miss6H,miss6K⟩
  have w0 : w 0 = a := by rfl
  have w1 : w 1 = b := by rfl
  have w2 : w 2 = c := by rfl
  have w3 : w 3 = d := by rfl
  have w4 : w 4 = e := by rfl
  have w5 : w 5 = f := by rfl
  have w6 : w 6 = z := by rfl
  have n0 : Repair.next (0 : V) = 1 := by rfl
  have n1 : Repair.next (1 : V) = 2 := by rfl
  have n2 : Repair.next (2 : V) = 3 := by rfl
  have n3 : Repair.next (3 : V) = 4 := by rfl
  have n4 : Repair.next (4 : V) = 5 := by rfl
  have n5 : Repair.next (5 : V) = 6 := by rfl
  have n6 : Repair.next (6 : V) = 0 := by rfl
  have r0 : Repair.prev (0 : V) = 6 := by rfl
  have r1 : Repair.prev (1 : V) = 0 := by rfl
  have r2 : Repair.prev (2 : V) = 1 := by rfl
  have r3 : Repair.prev (3 : V) = 2 := by rfl
  have r4 : Repair.prev (4 : V) = 3 := by rfl
  have r5 : Repair.prev (5 : V) = 4 := by rfl
  have r6 : Repair.prev (6 : V) = 5 := by rfl
  have hp : proper w := by
    intro i
    exact fin7_elim (P := fun i => w i ≠ w (Repair.next i))
      (by simpa [n0,w0,w1] using p1)
      (by simpa [n1,w1,w2] using p2)
      (by simpa [n2,w2,w3] using p3)
      (by simpa [n3,w3,w4] using p4)
      (by simpa [n4,w4,w5] using p5)
      (by simpa [n5,w5,w6] using p6)
      (by simpa [n6,w6,w0] using p0) i
  have hh : absent w h := by
    intro i
    exact fin7_elim (P := fun i => w i ≠ h)
      (by simpa [w0] using aH)
      (by simpa [w1] using bH)
      (by simpa [w2] using cH)
      (by simpa [w3] using dH)
      (by simpa [w4] using eH)
      (by simpa [w5] using fH)
      (by simpa [w6] using zH) i
  have hk : absent w k := by
    intro i
    exact fin7_elim (P := fun i => w i ≠ k)
      (by simpa [w0] using aK)
      (by simpa [w1] using bK)
      (by simpa [w2] using cK)
      (by simpa [w3] using dK)
      (by simpa [w4] using eK)
      (by simpa [w5] using fK)
      (by simpa [w6] using zK) i
  have noHits : ∀ i, ¬ hit g w h i ∧ ¬ hit g w k i := by
    intro i
    exact fin7_elim (P := fun i => ¬ hit g w h i ∧ ¬ hit g w k i)
      (by simpa [hit,r0,n0,w6,w1,w0] using ⟨miss0H,miss0K⟩)
      (by simpa [hit,r1,n1,w0,w2,w1] using ⟨miss1H,miss1K⟩)
      (by simpa [hit,r2,n2,w1,w3,w2] using ⟨miss2H,miss2K⟩)
      (by simpa [hit,r3,n3,w2,w4,w3] using ⟨miss3H,miss3K⟩)
      (by simpa [hit,r4,n4,w3,w5,w4] using ⟨miss4H,miss4K⟩)
      (by simpa [hit,r5,n5,w4,w6,w5] using ⟨miss5H,miss5K⟩)
      (by simpa [hit,r6,n6,w5,w0,w6] using ⟨miss6H,miss6K⟩) i
  obtain ⟨i, hi⟩ := hpair w h k hp hh hk hne
  rcases hi with hi | hi
  · exact (noHits i).1 hi
  · exact (noHits i).2 hi

/-- The abstract pair-cut criterion is exactly equivalent to PairCondition;
    this theorem does not identify the pairwise relaxation with full game wins. -/
theorem pair_condition_iff_all_pair_cuts (g : Rule) :
    PairCondition g ↔ ∀ h k, h ≠ k →
      ∃ P Q, W7Cut105.Cut (W7Cut105.Edge (pairBadEdge g h k)) P Q := by
  constructor
  · intro hpair h k hne
    exact pair_condition_has_cuts g hpair h k hne
  · intro hcuts
    intro w h k hp hh hk hne
    by_cases hhit : ∃ i, hit g w h i ∨ hit g w k i
    · exact hhit
    · have noHits : ∀ i, ¬ hit g w h i ∧ ¬ hit g w k i := by
        intro i
        constructor
        · intro hi
          exact hhit ⟨i, Or.inl hi⟩
        · intro hi
          exact hhit ⟨i, Or.inr hi⟩
      have bad := pairBadWord_of_unhit g h k w hp hh hk noHits
      obtain ⟨P,Q,hcut⟩ := hcuts h k hne
      have noBad := (W7Cut105.cut_iff_no_bad_word (H := pairBadEdge g h k)).1 ⟨P,Q,hcut⟩
      exact False.elim (noBad bad)

#print axioms pair_condition_iff_all_pair_cuts

end W7CutGame82
