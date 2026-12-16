import Std

/-! Geometry of outermost cut-covering edges in a noncrossing partial
matching, and exact mixed Ehrhart coefficient counterexample. -/
namespace SnakeMixed107

structure Edge where
  l : Nat
  r : Nat
  deriving DecidableEq, Repr

def Inside (e f : Edge) : Prop := f.l < e.l ∧ e.r < f.r

def Disjoint (e f : Edge) : Prop := e.r < f.l ∨ f.r < e.l

def Covers (e : Edge) (k : Nat) : Prop := e.l < k ∧ k < e.r

def Noncross (e f : Edge) : Prop := Disjoint e f ∨ Inside e f ∨ Inside f e

def Marked (cuts : List Nat) (e : Edge) : Prop := ∃ k ∈ cuts, Covers e k

def Outer (edges : List Edge) (cuts : List Nat) (e : Edge) : Prop :=
  e ∈ edges ∧ Marked cuts e ∧ ∀ f ∈ edges, Marked cuts f → ¬ Inside e f

theorem inside_trans {e f g : Edge} (h : Inside e f) (j : Inside f g) : Inside e g := by
  exact ⟨Nat.lt_trans j.1 h.1, Nat.lt_trans h.2 j.2⟩

theorem covers_up {e f : Edge} {k : Nat} (h : Covers e k) (j : Inside e f) : Covers f k := by
  exact ⟨Nat.lt_trans j.1 h.1, Nat.lt_trans h.2 j.2⟩

-- A finite collection has a maximal qualifying strict container of e,
-- or e itself is already maximal. No well-foundedness assumption on P.
theorem climb (edges : List Edge) (P : Edge → Prop) (e : Edge) :
    ∃ f, (f = e ∨ f ∈ edges) ∧ (f = e ∨ Inside e f) ∧ (f = e ∨ P f) ∧
      ∀ g ∈ edges, P g → ¬ Inside f g := by
  classical
  induction edges with
  | nil => exact ⟨e, Or.inl rfl, Or.inl rfl, Or.inl rfl, by simp⟩
  | cons a xs ih =>
    obtain ⟨f,hm,hc,hp,hmax⟩ := ih
    by_cases h : P a ∧ Inside f a
    · refine ⟨a,Or.inr (by simp), Or.inr ?_,Or.inr h.1,?_⟩
      · rcases hc with rfl | hc
        · exact h.2
        · exact inside_trans hc h.2
      · intro g hg hgP hgI
        rcases List.mem_cons.mp hg with rfl | hg
        · exact (Nat.lt_irrefl _) hgI.1
        · exact hmax g hg hgP (inside_trans h.2 hgI)
    · refine ⟨f,?_,hc,hp,?_⟩
      · rcases hm with heq | hm
        · exact Or.inl heq
        · exact Or.inr (by simp [hm])
      · intro g hg hgP hgI
        rcases List.mem_cons.mp hg with rfl | hg
        · exact h ⟨hgP,hgI⟩
        · exact hmax g hg hgP hgI

theorem outer_covers {edges : List Edge} {cuts : List Nat} {e : Edge} {k : Nat}
    (he : e ∈ edges) (hk : k ∈ cuts) (h : Covers e k) :
    ∃ f, Outer edges cuts f ∧ Covers f k := by
  obtain ⟨f,hm,hc,hp,hmax⟩ := climb edges (Marked cuts) e
  have hm' : f ∈ edges := by rcases hm with rfl | hm; exact he; exact hm
  have hc' : Covers f k := by rcases hc with rfl | hc; exact h; exact covers_up h hc
  exact ⟨f,⟨hm',⟨k,hk,hc'⟩,hmax⟩,hc'⟩

theorem outer_disjoint {edges : List Edge} {cuts : List Nat} {e f : Edge}
    (he : Outer edges cuts e) (hf : Outer edges cuts f) (hn : Noncross e f) :
    Disjoint e f := by
  rcases hn with hd | hi | hi
  · exact hd
  · exact False.elim (he.2.2 f hf.1 hf.2.1 hi)
  · exact False.elim (hf.2.2 e he.1 he.2.1 hi)

theorem no_straddle {edges : List Edge} {cuts : List Nat} {e f : Edge}
    (he : Outer edges cuts e) (hf : f ∈ edges) (hn : Noncross f e) :
    Disjoint f e ∨ Inside f e := by
  rcases hn with hd | hi | hi
  · exact Or.inl hd
  · exact Or.inr hi
  · obtain ⟨k,hk,hcov⟩ := he.2.1
    have hp : Marked cuts f := ⟨k,hk,covers_up hcov hi⟩
    exact False.elim (he.2.2 f hf hp hi)

theorem adjacent_cut_conflict {k : Nat} {e f : Edge}
    (he : e.r ≤ k) (hf : k ≤ f.l) (h1 : Covers e (k-1))
    (h2 : Covers f (k+1)) (h : 1 ≤ k) : e.r = f.l := by
  unfold Covers at *
  omega

theorem two_cuts_same_outer_if_near {c d : Nat} {e f : Edge}
    (hc : Covers e c) (hd : Covers f d) (hcd : c < d) (hgap : d ≤ c+2) :
    ¬ Disjoint e f := by
  unfold Covers Disjoint at *
  omega

theorem two_cuts_separate_if_far {c d : Nat} (h : c+3 ≤ d) (hc : 1 ≤ c) :
    Covers ⟨c-1,c+1⟩ c ∧ Covers ⟨d-1,d+1⟩ d ∧
      Disjoint ⟨c-1,c+1⟩ ⟨d-1,d+1⟩ := by
  unfold Covers Disjoint
  simp
  omega

-- The exact endpoint-cut example has original rank count 11, cuts 2,10.
-- Each matching covering both has outer edge (1,11), or distinct outer
-- edges (1,j),(i,11), with 3<=j<i<=9. The following finite arithmetic is
-- independent of any root approximation or floating point operation.
def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def choose (n k : Nat) : Nat := if k≤n then fact n / (fact k * fact (n-k)) else 0

def ladderGamma (r j : Nat) : Nat :=
  choose r (2*j) * (choose (2*j) j / (j+1))

def ladderH (r k : Nat) : Nat :=
  if k≤r then choose (r+1) k * choose (r+1) (k+1) / (r+1) else 0

def rangeSum (n : Nat) (f : Nat → Nat) : Nat := ((List.range n).map f).foldl (·+·) 0

def gammaCoeff (r k : Nat) : Nat :=
  (if 1≤k then ladderGamma (r-2) (k-1) else 0) +
  (if 2≤k then rangeSum r fun a => rangeSum r fun b => rangeSum r fun c =>
     if 1≤a ∧ 1≤c ∧ a+b+c=r-4 then
       rangeSum k fun i => rangeSum k fun j =>
         if i+j≤k-2 then ladderGamma a i * ladderGamma b j * ladderGamma c (k-2-i-j) else 0
     else 0 else 0)

-- Gamma coefficients via the all-order exact decomposition.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem gamma11 : (List.range 6).map (gammaCoeff 11) = [0,1,57,427,686,189] := by
  decide

def hFromGamma (r : Nat) (g : List Nat) (k : Nat) : Nat :=
  rangeSum g.length fun j => if j≤k then g[j]! * choose (r-2*j) (k-j) else 0

def h11 : List Nat := (List.range 12).map (hFromGamma 11 [0,1,57,427,686,189])

def signedLinearNumerator (N : Nat) (h : List Nat) : Int :=
  ((List.range h.length).map fun j => if 0<j ∧ j≤N then
    (if j%2=1 then (1:Int) else -1) * Int.ofNat (h[j]! * fact (N-j) * fact (j-1)) else 0).foldl (·+·) 0

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem negative11 : signedLinearNumerator 24 h11 = -584735569528061952000 := by decide

#print axioms inside_trans
#print axioms covers_up
#print axioms climb
#print axioms outer_covers
#print axioms outer_disjoint
#print axioms no_straddle
#print axioms adjacent_cut_conflict
#print axioms two_cuts_same_outer_if_near
#print axioms two_cuts_separate_if_far
#print axioms gamma11
#print axioms negative11

end SnakeMixed107
