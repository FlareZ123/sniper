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

lemma noPairHit (g : Rule) (h k : Q) (i : Nat) (a x b : Q)
    (hn : ¬ pairBadEdge g h k i a x b) :
    a ≠ h ∧ a ≠ k ∧ x ≠ h ∧ x ≠ k ∧ b ≠ h ∧ b ≠ k ∧
      g (Fin.ofNat 7 i) h a b ≠ x ∧ g (Fin.ofNat 7 i) k a b ≠ x := by
  simpa [pairBadEdge] using hn

def tupleWord (a b c d e f z : Q) : Word :=
  fun i =>
    match i.val with
    | 0 => a
    | 1 => b
    | 2 => c
    | 3 => d
    | 4 => e
    | 5 => f
    | _ => z

/-- Any winning seven-rim rule induces, for every absent-hub pair,
    the two reachability cuts of the seven-phase pair graph. -/
theorem winning_pair_has_cuts (g : Rule) (hw : Wins g) (h k : Q) (hne : h ≠ k) :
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
  have hp : proper w := by
    intro i
    fin_cases i <;> simp [w, tupleWord, Repair.next] <;> assumption
  have hh : absent w h := by
    intro i
    fin_cases i <;> simp [w, tupleWord] <;> assumption
  have hk : absent w k := by
    intro i
    fin_cases i <;> simp [w, tupleWord] <;> assumption
  have noHits : ∀ i, ¬ hit g w h i ∧ ¬ hit g w k i := by
    intro i
    fin_cases i <;>
      simp [hit, w, tupleWord, Repair.prev, Repair.next] <;> assumption
  obtain ⟨i, hi⟩ := (pairCriterion g).mp hw w h k hp hh hk hne
  rcases hi with hi | hi
  · exact (noHits i).1 hi
  · exact (noHits i).2 hi

#print axioms winning_pair_has_cuts

end W7CutGame82
