import Std

set_option autoImplicit false
namespace Overlap321Residual46

-- A source's last inverted nonsource is a strictly later position.
def Inv (L : Int → Prop) (last : Int → Int) (a b : Int) : Prop :=
  a < b ∧ L a ∧ ¬ L b ∧ b ≤ last a

def LtVal (L : Int → Prop) (last : Int → Int) (a b : Int) : Prop :=
  (a < b ∧ ¬ Inv L last a b) ∨ (b < a ∧ Inv L last b a)

theorem noTwoInversions (L : Int → Prop) (last : Int → Int) (a b c : Int) :
    ¬ (Inv L last a b ∧ Inv L last b c) := by
  intro ⟨hab,hbc⟩
  exact hab.2.2.1 hbc.2.1

theorem longInversion (L : Int → Prop) (last : Int → Int)
    (mono : ∀ a b, a < b → L a → L b → last a ≤ last b)
    (a b c : Int) (hab : a < b) (hbc : b < c)
    (hac : Inv L last a c) : Inv L last a b ∨ Inv L last b c := by
  by_cases hb : L b
  · right
    exact ⟨hbc,hb,hac.2.2.1,by have := mono a b hab hac.2.1 hb; have := hac.2.2.2; omega⟩
  · left
    exact ⟨hab,hac.2.1,hb,by have := hac.2.2.2; omega⟩

-- All cutoff comparisons form one transitive order, not merely locally
-- compatible orders; consequently the construction has no global 321.
theorem cutoffTransitive (L : Int → Prop) (last : Int → Int)
    (mono : ∀ a b, a < b → L a → L b → last a ≤ last b)
    (a b c : Int) (hab : LtVal L last a b) (hbc : LtVal L last b c) :
    LtVal L last a c := by
  rcases hab with ⟨hab,hnab⟩|⟨hba,hba'⟩
  · rcases hbc with ⟨hbc,hnbc⟩|⟨hcb,hcb'⟩
    · left
      refine ⟨by omega,?_⟩
      intro hac
      rcases longInversion L last mono a b c hab hbc hac with h|h
      · exact hnab h
      · exact hnbc h
    · by_cases hac : a < c
      · left
        refine ⟨hac,?_⟩
        intro hac'
        exact noTwoInversions L last a c b ⟨hac',hcb'⟩
      · by_cases hca : c < a
        · right
          refine ⟨hca,?_⟩
          exact (longInversion L last mono c a b hca hab hcb').resolve_right hnab
        · have e : a=c := by omega
          subst c
          exact False.elim (hnab hcb')
  · rcases hbc with ⟨hbc,hnbc⟩|⟨hcb,hcb'⟩
    · by_cases hac : a < c
      · left
        refine ⟨hac,?_⟩
        intro hac'
        exact noTwoInversions L last b a c ⟨hba',hac'⟩
      · by_cases hca : c < a
        · right
          refine ⟨hca,?_⟩
          exact (longInversion L last mono b c a hbc hca hba').resolve_left hnbc
        · have e : a=c := by omega
          subst c
          exact False.elim (hnbc hba')
    · exact False.elim (noTwoInversions L last c b a ⟨hcb',hba'⟩)

def Pending (L : Int → Prop) (last : Int → Int) (t a : Int) : Prop :=
  L a ∧ a ≤ t ∧ t < last a

theorem pendingBound (L : Int → Prop) (last : Int → Int) (s t a : Int)
    (bound : ∀ a, L a → last a ≤ a+s) (h : Pending L last t a) :
    t-s < a ∧ a ≤ t := by
  have := bound a h.1
  have := h.2.1
  have := h.2.2
  omega

theorem appendSource (L : Int → Prop) (last : Int → Int) (t a : Int)
    (active : ∀ a, L a → a < last a ∧ ¬ L (last a))
    (new : L (t+1)) :
    Pending L last (t+1) a ↔ Pending L last t a ∨ a=t+1 := by
  constructor
  · intro h
    by_cases hle : a ≤ t
    · exact Or.inl ⟨h.1,hle,by have := h.2.2; omega⟩
    · exact Or.inr (by have := h.2.1; omega)
  · intro h
    rcases h with hp|he
    · have hnot := (active a hp.1).2
      have hl : t+1 < last a := by
        by_cases he : last a=t+1
        · rw [he] at hnot
          exact False.elim (hnot new)
        · have := hp.2.2
          omega
      exact ⟨hp.1,by have := hp.2.1; omega,hl⟩
    · subst a
      exact ⟨new,by omega,(active (t+1) new).1⟩

theorem appendNonsource (L : Int → Prop) (last : Int → Int) (t a : Int)
    (new : ¬ L (t+1)) :
    Pending L last (t+1) a ↔ Pending L last t a ∧ t+1 < last a := by
  constructor
  · intro h
    have hle : a≤t := by
      by_cases he : a=t+1
      · rw [he] at h
        exact False.elim (new h.1)
      · have := h.2.1
        omega
    exact ⟨⟨h.1,hle,by have := h.2.2; omega⟩,h.2.2⟩
  · intro ⟨h,hl⟩
    exact ⟨h.1,by have := h.2.1; omega,hl⟩

theorem allPendingInvert (L : Int → Prop) (last : Int → Int) (t a : Int)
    (new : ¬ L (t+1)) : Inv L last a (t+1) ↔ Pending L last t a := by
  constructor
  · intro ⟨h₁,h₂,_,h₃⟩
    exact ⟨h₂,by omega,by omega⟩
  · intro ⟨h₁,h₂,h₃⟩
    exact ⟨by omega,h₁,new,by omega⟩

theorem closurePrefix (L : Int → Prop) (last : Int → Int) (t a b : Int)
    (mono : ∀ a b, a < b → L a → L b → last a ≤ last b)
    (hab : a < b) (ha : Pending L last t a) (hb : Pending L last t b)
    (close : last b=t+1) : last a=t+1 := by
  have := mono a b hab ha.1 hb.1
  have := ha.2.2
  omega

theorem deadlineClosure (L : Int → Prop) (last : Int → Int) (s t a : Int)
    (bound : ∀ a, L a → last a ≤ a+s)
    (h : Pending L last t a) (deadline : t+1=a+s) : last a=t+1 := by
  have := bound a h.1
  have := h.2.2
  omega

-- At horizon two, an adjacent nonsource/source pair is an inversion-graph cut.
theorem widthTwoCut (L : Int → Prop) (last : Int → Int) (t a b : Int)
    (bound : ∀ a, L a → last a ≤ a+2)
    (left : ¬ L t) (right : L (t+1)) (ha : a ≤ t) (hb : t+1 ≤ b) :
    ¬ Inv L last a b := by
  intro h
  have hab := h.1
  have hl := h.2.1
  have hr := h.2.2.1
  have hf := h.2.2.2
  have hbound := bound a hl
  have hlt : a<t := by
    by_cases he : a=t
    · rw [he] at hl
      exact False.elim (left hl)
    · omega
  have hgt : t+1<b := by
    by_cases he : b=t+1
    · rw [he] at hr
      exact False.elim (hr right)
    · omega
  omega

-- One positive shifted cutoff and a single-period bound force all the
-- required lower cutoffs; the q>=1 shift then restores active sources.
theorem shiftLower (h0 b0 hj bj r : Int)
    (positive : b0 < h0) (mono : h0 ≤ hj) (periodBound : bj ≤ b0+r) :
    bj+1-r ≤ hj := by omega

-- Literal mask transfer; R keeps a youngest suffix, L appends a source.
def row (s m : Nat) : List Nat :=
  if s=0 then [0] else
    let hi := 2^(s-1)
    let low := m%hi
    let rs := ((List.range s).map (fun k => 2*(low%(2^k)))).eraseDups
    if m<hi then (2*m+1)::rs else rs

def indices (s : Nat) (minor : Bool) : List Nat :=
  (List.range (2^s)).filter (fun i => !minor || i != 0)

def init (s start : Nat) : List Nat := (List.range (2^s)).map (fun i => if i=start then 1 else 0)

def step (s : Nat) (minor : Bool) (v : List Nat) : List Nat :=
  (List.range (2^s)).map fun j =>
    if minor && j==0 then 0 else
      (indices s minor).foldl (fun z i => z + v[i]! * (row s i).count j) 0

def paths (s start k : Nat) (minor : Bool) : List Nat :=
  Nat.rec (init s start) (fun _ v => step s minor v) k

def trace (s k : Nat) (minor : Bool) : Nat :=
  (indices s minor).foldl (fun z i => z+(paths s i k minor)[i]!) 0

-- Newton trace identities uniquely determine all coefficients of det(I-xP)
-- through the matrix dimension.  Trailing zero coefficients are explicit.
def detCheck (s : Nat) (minor : Bool) (a : List Int) : Bool :=
  let n := (indices s minor).length
  a.length==n+1 && a[0]! == 1 &&
  (List.range n).all fun k =>
    let j := k+1
    (j:Int)*a[j]! + (List.range j).foldl (fun z i => z+(trace s (i+1) minor:Int)*a[j-i-1]!) 0 == 0

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem smallDeterminants :
    detCheck 0 false [1,-1]=true ∧ detCheck 0 true [1]=true ∧
    detCheck 1 false [1,-1,-1]=true ∧ detCheck 1 true [1,0]=true ∧
    detCheck 2 false [1,-1,-1,-2,-1]=true ∧ detCheck 2 true [1,0,0,0]=true ∧
    detCheck 3 false [1,-1,-2,-1,-4,-4,-1,2,1]=true ∧
    detCheck 3 true [1,0,-1,0,0,0,0,0]=true := by decide

#print axioms noTwoInversions
#print axioms longInversion
#print axioms cutoffTransitive
#print axioms pendingBound
#print axioms appendSource
#print axioms appendNonsource
#print axioms allPendingInvert
#print axioms closurePrefix
#print axioms deadlineClosure
#print axioms widthTwoCut
#print axioms shiftLower
#print axioms smallDeterminants
end Overlap321Residual46
