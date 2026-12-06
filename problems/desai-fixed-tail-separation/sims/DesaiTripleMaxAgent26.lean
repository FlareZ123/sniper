import Std

namespace DesaiTripleMaxAgent26

set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option Elab.async false

-- All numbers are natural integers. The analytic integration correspondence
-- of halfBeta and the determinant bound is proved in the accompanying note.
def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def halfBeta (n F : Nat) : Array Nat :=
  (List.range n).foldl (fun a h =>
    a.push (((h+1)*a.getD h 0-F)/(n-h)))
    #[(2^(n+1)-1)*F/(n+1)]

def moments (N : Nat) : Array Nat × Array Nat :=
  let F := fact (N+3)
  (halfBeta N F, halfBeta (N+2) F)

def determinant (N L : Nat) (A B : Array Nat) : Nat × Array Nat :=
  let a := fun h => A.getD h 0
  let b := fun h => B.getD (h+1) 0
  let D := a L * b (L+1) - b L * a (L+1)
  let H := (List.range (N+1)).foldl (fun arr h =>
    arr.push (if L+2≤h ∧ h+L≤N then b h*a (L+1)-a h*b (L+1) else 0)) #[]
  (D,H)

-- The singletons and their complements are exactly the six proper nonempty
-- indexed subsets of a triple. first=0 selects alpha positive terms, first=1 beta.
def partWeight (N L first : Nat) (H : Array Nat) (l : Nat) : Nat :=
  (if (l-L)%2=first then H.getD l 0 else 0) +
  (if (N-l-L+1)%2=first then H.getD (N-l) 0 else 0)

def score (N L first : Nat) (H : Array Nat) (a b c : Nat) : Nat :=
  partWeight N L first H a + partWeight N L first H b + partWeight N L first H c

def mult (L b c : Nat) : Nat := 1 + (if b=L then 1 else 0) + (if c=L then 1 else 0)

def maxRange (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => max (f n) (maxRange f n)

theorem le_maxRange (f : Nat → Nat) (n i : Nat) (hi : i<n) : f i≤maxRange f n := by
  induction n with
  | zero => omega
  | succ n ih =>
    simp only [maxRange]
    by_cases h : i=n
    · subst i; exact Nat.le_max_left _ _
    · exact Nat.le_trans (ih (by omega)) (Nat.le_max_right _ _)

def maxBeta (N L p : Nat) (H : Array Nat) : Nat :=
  maxRange (fun l => if L+1≤l ∧ l+2*(L+1)≤N ∧ l%2=p
                     then partWeight N L 1 H l else 0) (N+1)

theorem part_le_maxBeta (N L l : Nat) (H : Array Nat)
    (hl : L+1≤l) (hh : l+2*(L+1)≤N) :
    partWeight N L 1 H l ≤ maxBeta N L (l%2) H := by
  unfold maxBeta
  have h := le_maxRange (fun x => if L+1≤x ∧ x+2*(L+1)≤N ∧ x%2=l%2
                    then partWeight N L 1 H x else 0) (N+1) l (by omega)
  simpa [hl,hh] using h

def parityBound (N E O : Nat) : Nat :=
  if N%2=0 then max (3*E) (E+2*O) else max (3*O) (2*E+O)

theorem parity_score_bound (a b c N E O A B C : Nat)
    (h : a+b+c=N)
    (ha : A ≤ if a%2=0 then E else O)
    (hb : B ≤ if b%2=0 then E else O)
    (hc : C ≤ if c%2=0 then E else O) :
    A+B+C ≤ parityBound N E O := by
  have h1 := Nat.le_max_left (3*E) (E+2*O)
  have h2 := Nat.le_max_right (3*E) (E+2*O)
  have h3 := Nat.le_max_left (3*O) (2*E+O)
  have h4 := Nat.le_max_right (3*O) (2*E+O)
  unfold parityBound
  split <;> split at ha <;> split at hb <;> split at hc <;> omega

theorem beta_bound (N L a b c : Nat) (H : Array Nat)
    (ha : L+1≤a) (hb : L+1≤b) (hc : L+1≤c) (hs : a+b+c=N) :
    score N L 1 H a b c ≤ parityBound N (maxBeta N L 0 H) (maxBeta N L 1 H) := by
  apply parity_score_bound a b c N _ _ _ _ _ hs
  all_goals
    first
    | have h := part_le_maxBeta N L a H ha (by omega)
      rcases Nat.mod_two_eq_zero_or_one a with h0|h1
      · simpa [h0] using h
      · simpa [h1] using h
    | have h := part_le_maxBeta N L b H hb (by omega)
      rcases Nat.mod_two_eq_zero_or_one b with h0|h1
      · simpa [h0] using h
      · simpa [h1] using h
    | have h := part_le_maxBeta N L c H hc (by omega)
      rcases Nat.mod_two_eq_zero_or_one c with h0|h1
      · simpa [h0] using h
      · simpa [h1] using h

def checkDet (N L D : Nat) (H : Array Nat) : Bool :=
  let P := parityBound N (maxBeta N L 0 H) (maxBeta N L 1 H)
  decide (0<D) && (List.range (N+1)).all (fun b =>
    if L≤b ∧ L+2*b≤N then
      let c := N-L-b
      decide (score N L 0 H L b c + P < mult L b c * D)
    else true)

theorem checkDet_sound (N L D b c x y z : Nat) (H : Array Nat)
    (h : checkDet N L D H = true)
    (hb : L≤b) (hbc : b≤c) (hs : L+b+c=N)
    (hx : L+1≤x) (hy : L+1≤y) (hz : L+1≤z) (ht : x+y+z=N) :
    score N L 0 H L b c + score N L 1 H x y z < mult L b c * D := by
  unfold checkDet at h
  have hh := (Bool.and_eq_true_iff.mp h).2
  have hrow := List.all_eq_true.mp hh b (List.mem_range.mpr (by omega))
  have hrow' : L≤b ∧ L+2*b≤N := ⟨hb,by omega⟩
  rw [ite_eq_left hrow'] at hrow
  have hc : N-L-b=c := by omega
  rw [hc] at hrow
  have hlt := of_decide_eq_true hrow
  have hbeta := beta_bound N L x y z H hx hy hz ht
  omega

def checkParam (N L : Nat) (A B : Array Nat) : Bool :=
  let (D,H) := determinant N L A B
  checkDet N L D H

def checkN (N : Nat) : Bool :=
  let (A,B) := moments N
  (List.range 50).all fun L =>
    if 2≤L ∧ 3*L+4≤N ∧ N<6*L+10 then checkParam N L A B else true

-- A small independent kernel arithmetic check, and the complete finite
-- region checked by Lean's compiled decision procedure. The latter uses
-- compiler trust (see its axiom report), not a kernel-only numerical proof.
theorem row10 : checkN 10 = true := by decide +kernel

def allRows : Bool := (List.range 304).all checkN

theorem allRows_pass : allRows = true := by native_decide

theorem finite_triples (N L b c x y z : Nat)
    (hL : 2≤L) (hL' : L<50) (hN : 3*L+4≤N) (hN' : N<6*L+10)
    (hb : L≤b) (hbc : b≤c) (hs : L+b+c=N)
    (hx : L+1≤x) (hy : L+1≤y) (hz : L+1≤z) (ht : x+y+z=N) :
    let (A,B) := moments N
    let (D,H) := determinant N L A B
    score N L 0 H L b c + score N L 1 H x y z < mult L b c * D := by
  have hn : N<304 := by omega
  have hrow := List.all_eq_true.mp allRows_pass N (List.mem_range.mpr hn)
  unfold checkN at hrow
  have hparam := List.all_eq_true.mp hrow L (List.mem_range.mpr hL')
  rw [ite_eq_left (show 2≤L ∧ 3*L+4≤N ∧ N<6*L+10 from ⟨hL,hN,hN'⟩)] at hparam
  unfold checkParam at hparam
  exact checkDet_sound N L _ b c x y z _ hparam hb hbc hs hx hy hz ht

#print axioms row10
#print axioms allRows_pass
#print axioms finite_triples

#print axioms le_maxRange
#print axioms part_le_maxBeta
#print axioms parity_score_bound
#print axioms beta_bound
#print axioms checkDet_sound

end DesaiTripleMaxAgent26
