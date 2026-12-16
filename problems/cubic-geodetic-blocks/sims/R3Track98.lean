import Std.Tactic

/-! Scalar and finite-word components of the R3 track reduction.
The graph-to-word and track-to-cycle correspondences are established in the
accompanying analytic manuscript, not asserted as Lean axioms. -/
namespace R3Track98

/-- A 2 by 2 matrix of unmarked r-windows around an (r-2)-path.
Each row/column contains at most one unmarked entry; a marked entry cannot
have both its row and its column incident to another unmarked entry. -/
theorem unmarkedPacking (a b c d : Nat)
    (hr0 : a+b ≤ 1) (hr1 : c+d ≤ 1)
    (hc0 : a+c ≤ 1) (hc1 : b+d ≤ 1)
    (h00 : a=0 → b+c ≤ 1) (h01 : b=0 → a+d ≤ 1) :
    a+b+c+d ≤ 1 := by
  omega

/-- The cyclic balance identity in one girth cycle, after taking both
orientations at the same vertex. h is the H1 indicator, and z is the
class-4 indicator for this cycle (0 or 1). -/
theorem localGirthBalance (h : Int → Nat) (r i : Int) (z : Nat)
    (hp : ∀ j, h (j + (2*r+1)) = h j) :
    (h i + h (i+r+1) + z) + (h (i-r+1) + h (i-2*r) + z) =
      (h i + h (i-r+1)) + (h (i+1) + h (i-r)) + 2*z := by
  have h1 : h (i-2*r) = h (i+1) := by
    have H := hp (i-2*r)
    have he : i-2*r+(2*r+1)=i+1 := by omega
    rw [he] at H
    exact H.symm
  have h2 : h (i-r) = h (i+r+1) := by
    have H := hp (i-r)
    have he : i-r+(2*r+1)=i+r+1 := by omega
    rw [he] at H
    exact H.symm
  rw [h1,h2]
  omega

/-- Q of F=2 in half-step coordinates: allowed triples are 011,101,110,010.
The no-mixed-mixed geodesic rule implies every zero has a zero at distance 2
on at least one side. The C4-free rule gives exactly one such neighbor. -/
structure Word (c : Int → Nat) : Prop where
  bit : ∀ i, c i ≤ 1
  no00 : ∀ i, 1 ≤ c i + c (i+1)
  no111 : ∀ i, c i + c (i+1) + c (i+2) ≤ 2
  zeroOneMate : ∀ i, c i = 0 → c (i-2) + c (i+2) = 1

/-- A pair of zeros at separation two forces the pattern 01011 and the
next pair five steps later. -/
theorem pairStep {c : Int → Nat} (w : Word c) (i : Int)
    (h0 : c i = 0) (h2 : c (i+2) = 0) :
    c (i+1)=1 ∧ c (i+3)=1 ∧ c (i+4)=1 ∧
    c (i+5)=0 ∧ c (i+7)=0 := by
  have b1 := w.bit (i+1)
  have b3 := w.bit (i+3)
  have b4 := w.bit (i+4)
  have b5 := w.bit (i+5)
  have b7 := w.bit (i+7)
  have H1 := w.no00 i
  have H3 := w.no00 (i+2)
  have H4 := w.zeroOneMate (i+2) h2
  have E40 : i+2-2=i := by omega
  have E44 : i+2+2=i+4 := by omega
  rw [E40,E44] at H4
  have H5 := w.no111 (i+3)
  have E54 : i+3+1=i+4 := by omega
  have E55 : i+3+2=i+5 := by omega
  rw [E54,E55] at H5
  have z5 : c (i+5)=0 := by
    have E33 : i+2+1=i+3 := by omega
    rw [E33] at H3
    omega
  have H7 := w.zeroOneMate (i+5) z5
  have E73 : i+5-2=i+3 := by omega
  have E77 : i+5+2=i+7 := by omega
  rw [E73,E77] at H7
  have E33 : i+2+1=i+3 := by omega
  rw [E33] at H3
  omega

/-- Every zero is either the first or the second member of a zero pair. -/
theorem zeroPair {c : Int → Nat} (w : Word c) (i : Int) (h : c i=0) :
    (c i=0 ∧ c (i+2)=0) ∨ (c (i-2)=0 ∧ c i=0) := by
  have H := w.zeroOneMate i h
  omega

/-- Forward periodic replication of a zero pair, with all five values. -/
theorem pairReplicate {c : Int → Nat} (w : Word c) (i : Int)
    (h0 : c i=0) (h2 : c (i+2)=0) (n : Nat) :
    c (i+5*(n:Int))=0 ∧ c (i+5*(n:Int)+1)=1 ∧
    c (i+5*(n:Int)+2)=0 ∧ c (i+5*(n:Int)+3)=1 ∧
    c (i+5*(n:Int)+4)=1 := by
  have hp : ∀ n : Nat, c (i+5*(n:Int))=0 ∧ c (i+5*(n:Int)+2)=0 := by
    intro n
    induction n with
    | zero => simpa using And.intro h0 h2
    | succ n ih =>
      have H := pairStep w (i+5*(n:Int)) ih.1 ih.2
      have E0 : i+5*((n+1:Nat):Int)=i+5*(n:Int)+5 := by omega
      have E2 : i+5*(n:Int)+5+2=i+5*(n:Int)+7 := by omega
      rw [E0,E2]
      exact ⟨H.2.2.2.1,H.2.2.2.2⟩
  have H := pairStep w (i+5*(n:Int)) (hp n).1 (hp n).2
  exact ⟨(hp n).1,H.1,(hp n).2,H.2.1,H.2.2.1⟩

/-- No positive cyclic period of such a word can fail to be a multiple
of five. No assumption of the desired period-five pattern is made. -/
theorem periodDivisible {c : Int → Nat} (w : Word c) (L i : Int)
    (hL : 0 < L) (hp : ∀ j, c (j+L)=c j)
    (h0 : c i=0) (h2 : c (i+2)=0) : L % 5 = 0 := by
  let n : Nat := (L/5).toNat
  have hdiv : 0 ≤ L/5 := by omega
  have hn : (n:Int)=L/5 := by simp [n, Int.toNat_of_nonneg hdiv]
  have hdecomp : L=5*(n:Int)+L%5 := by omega
  have hrem : 0 ≤ L%5 ∧ L%5 < 5 := by omega
  have H := pairReplicate w i h0 h2 n
  have P0 := hp i
  have P2 := hp (i+2)
  have z0 : c (i+L)=0 := P0.trans h0
  have z2 : c (i+2+L)=0 := P2.trans h2
  have hr : L%5=0 ∨ L%5=1 ∨ L%5=2 ∨ L%5=3 ∨ L%5=4 := by omega
  rcases hr with h | h | h | h | h
  · exact h
  · have E : i+L=i+5*(n:Int)+1 := by omega
    rw [E] at z0
    omega
  · have E : i+2+L=i+5*(n:Int)+4 := by omega
    rw [E] at z2
    omega
  · have E : i+L=i+5*(n:Int)+3 := by omega
    rw [E] at z0
    omega
  · have E : i+L=i+5*(n:Int)+4 := by omega
    rw [E] at z0
    omega

/-- Three angle counts are equal when the long-to-R3 bijections exchange
both choices of the other edge at a root. -/
theorem uniformAngles (a b c : Nat) (hab : a=b) (hac : a=c) :
    2*(a+b+c)=6*a ∧ 4*(a+b+c)=12*a := by omega

/-- If the R3 degree is f=a+p+2c4 and p is the track boundary count,
then the half-degree is the adjacency-minus-identity track count plus c4. -/
theorem localTrackEquation (q qa qb qc C F p : Nat)
    (hboundary : p + 4*q = 2*(qa+qb+qc))
    (hdegree : 2*F=2*q+p+2*C) :
    F+q=qa+qb+qc+C := by omega

/-- In the C4-free case, the two extra cycle incidences are exactly
bad-track and all-marked Q incidences. -/
theorem class4Balance (b v C : Nat) (h : 2*b+2*v=2*C) : C=b+v := by omega

/-- Arithmetic exclusion for the first two possible C4-free girths.
The bound is the unmarked packing bound q <= 2^(r-4).
The three residues are necessary from the g, g+2 and g+3 cycle counts. -/
def admissible (r q : Nat) : Bool :=
  let n := 6*2^r-2-12*q
  (3*n*(2^(r-2)-q))%(2*r+1)==0 &&
  (3*n*q)%(2*r+3)==0 &&
  (n*(9*2^(r-2)+24*q))%(2*r+4)==0

theorem excludeR6 : (List.range' 1 4).all (fun q => !admissible 6 q)=true := by decide

theorem excludeR11 : (List.range' 1 128).all (fun q => !admissible 11 q)=true := by decide

#print axioms unmarkedPacking
#print axioms localGirthBalance
#print axioms pairStep
#print axioms zeroPair
#print axioms pairReplicate
#print axioms periodDivisible
#print axioms uniformAngles
#print axioms localTrackEquation
#print axioms class4Balance
#print axioms excludeR6
#print axioms excludeR11
end R3Track98
