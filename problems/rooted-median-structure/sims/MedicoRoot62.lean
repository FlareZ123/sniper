import Std

namespace MedicoRoot62

def bmaj (a b c : Bool) : Bool := (a && b) || (a && c) || (b && c)

theorem bmaj_identity (r s t a b : Bool) :
    bmaj (bmaj r s t) a b = bmaj r (bmaj s a b) (bmaj t a b) := by
  cases r <;> cases s <;> cases t <;> cases a <;> cases b <;> rfl

theorem bmaj_pair (a b c d e f : Bool) :
    (bmaj a b c = a ∧ bmaj d e f = d) ∨
    (bmaj a b c = b ∧ bmaj d e f = e) ∨
    (bmaj a b c = c ∧ bmaj d e f = f) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> decide

def med {ι : Type} (r s t : ι → Bool) : ι → Bool :=
  fun i => bmaj (r i) (s i) (t i)

def Root {ι : Type} (F : (ι → Bool) → Prop) (r : ι → Bool) : Prop :=
  F r ∧ ∀ a b, F a → F b → F (med r a b)

theorem roots_majority_closed {ι : Type} {F : (ι → Bool) → Prop}
    {r s t : ι → Bool} (hr : Root F r) (hs : Root F s) (ht : Root F t) :
    Root F (med r s t) := by
  constructor
  · exact hr.2 s t hs.1 ht.1
  · intro a b ha hb
    have he : med (med r s t) a b = med r (med s a b) (med t a b) := by
      funext i
      exact bmaj_identity (r i) (s i) (t i) (a i) (b i)
    rw [he]
    exact hr.2 _ _ (hs.2 a b ha hb) (ht.2 a b ha hb)

def Clause {ι : Type} (i j : ι) (u v : Bool) (x : ι → Bool) : Prop :=
  ¬ (x i = u ∧ x j = v)

theorem clause_majority_closed {ι : Type} {i j : ι} {u v : Bool}
    {a b c : ι → Bool} (ha : Clause i j u v a)
    (hb : Clause i j u v b) (hc : Clause i j u v c) :
    Clause i j u v (med a b c) := by
  intro h
  have p := bmaj_pair (a i) (b i) (c i) (a j) (b j) (c j)
  change bmaj (a i) (b i) (c i) = u ∧ bmaj (a j) (b j) (c j) = v at h
  rcases p with p | p | p
  · exact ha ⟨p.1.symm.trans h.1, p.2.symm.trans h.2⟩
  · exact hb ⟨p.1.symm.trans h.1, p.2.symm.trans h.2⟩
  · exact hc ⟨p.1.symm.trans h.1, p.2.symm.trans h.2⟩

-- Decimal labels for the five-dimensional cube.  The 13-vertex witness
-- consists of Q3 minus label 5, plus copies of the paths 0-1-3 and 0-4-6.
def gadget : List Nat := [0,1,2,3,4,6,7,8,9,11,16,20,22]
def nmaj (a b c : Nat) : Nat := (a &&& b) ||| (a &&& c) ||| (b &&& c)
def hdist (a b : Nat) : Nat :=
  ((List.range 5).filter (fun i => a.testBit i != b.testBit i)).length

def rootTest (r : Nat) : Bool :=
  gadget.all fun a => gadget.all fun b => gadget.contains (nmaj r a b)

theorem gadget_bounds : gadget.all (fun a => a < 32) = true := by decide

theorem gadget_nodup : gadget.Nodup := by decide

theorem gadget_root_exact : gadget.filter rootTest = [0] := by decide

theorem gadget_meet_closed :
    gadget.all (fun a => gadget.all (fun b => gadget.contains (a &&& b))) = true := by decide

-- Local geodesic criterion implies actual isometry by induction on Hamming distance.
theorem gadget_geodesic_step :
    gadget.all (fun a => gadget.all (fun b =>
      a == b || gadget.any (fun c => hdist a c == 1 && hdist c b + 1 == hdist a b))) = true := by
  decide

#print axioms bmaj_identity
#print axioms bmaj_pair
#print axioms roots_majority_closed
#print axioms clause_majority_closed
#print axioms gadget_bounds
#print axioms gadget_nodup
#print axioms gadget_root_exact
#print axioms gadget_meet_closed
#print axioms gadget_geodesic_step
end MedicoRoot62
