import Std

namespace HodgeCoinvariant117
set_option maxHeartbeats 0

-- Integer lifts of vectors modulo m; n+3 coordinates give two distinct
-- nonfirst coordinates. The analytic SL stabilizer uses dimension >=4.
abbrev Vec (n : Nat) := Fin (n+3) → Int

def zero {n : Nat} : Vec n := fun _ => 0
def add {n : Nat} (v w : Vec n) : Vec n := fun i => v i + w i
def sub {n : Nat} (v w : Vec n) : Vec n := fun i => v i - w i
def scale {n : Nat} (c : Int) (v : Vec n) : Vec n := fun i => c * v i
def basis {n : Nat} (i : Fin (n+3)) (c : Int) : Vec n := fun j => if j=i then c else 0

def trans {n : Nat} (i j : Fin (n+3)) (c : Int) (v : Vec n) : Vec n :=
  fun k => if k=i then v k + c*v j else v k

-- false: elementary point-stabilizer transvections, j != 0.
-- true: elementary covector-stabilizer transvections, i != 0.
-- Include the mZ^d lattice in the integer lifted relations.
def gen {n : Nat} (side : Bool) (m : Int) (u : Vec n) : Prop :=
  (∃ (i j : Fin (n+3)) (c : Int) (v : Vec n),
    i≠j ∧ (if side then i≠0 else j≠0) ∧ u=sub (trans i j c v) v) ∨
  (∃ v : Vec n, u=scale m v)

inductive Span {n : Nat} (P : Vec n → Prop) : Vec n → Prop where
  | zero : Span P zero
  | ofGen {v} : P v → Span P v
  | add {v w} : Span P v → Span P w → Span P (add v w)

theorem trans_difference {n : Nat} (i j : Fin (n+3)) (c : Int) (v : Vec n) :
    sub (trans i j c v) v = basis i (c*v j) := by
  funext k
  by_cases hk : k=i <;> simp [sub,trans,basis,hk] <;> omega

theorem point_fixed {n : Nat} (i j : Fin (n+3)) (c : Int) (hj : j≠0) :
    trans i j c (basis 0 1 : Vec n) = basis 0 1 := by
  funext k
  by_cases hk : k=i <;> simp [trans,basis,hk,hj]

theorem covector_fixed {n : Nat} (i j : Fin (n+3)) (c : Int) (v : Vec n) (hi : i≠0) :
    trans i j c v 0 = v 0 := by
  simp [trans,Ne.symm hi]

theorem basis_gen {n : Nat} (side : Bool) (m c : Int) (i j : Fin (n+3))
    (hij : i≠j) (hside : if side then i≠0 else j≠0) : gen side m (basis i c) := by
  left
  refine ⟨i,j,c,basis j 1,hij,hside,?_⟩
  rw [trans_difference]
  simp [basis]

def sumBasis {n : Nat} (v : Vec n) (l : List (Fin (n+3))) : Vec n :=
  fun k => (l.map (fun i => basis i (v i) k)).sum

theorem sumBasis_cons {n : Nat} (v : Vec n) (a : Fin (n+3)) (l : List (Fin (n+3))) :
    sumBasis v (a::l) = add (basis a (v a)) (sumBasis v l) := by
  funext k
  simp [sumBasis,add]

theorem sumBasis_nil {n : Nat} (v : Vec n) : sumBasis v [] = zero := by
  rfl

-- Exact coordinatewise finite basis decomposition, not an enumeration.
theorem sumBasis_coord {n : Nat} (v : Vec n) (l : List (Fin (n+3)))
    (h : l.Nodup) (k : Fin (n+3)) :
    sumBasis v l k = if k ∈ l then v k else 0 := by
  induction l with
  | nil => simp [sumBasis]
  | cons a l ih =>
    rw [List.nodup_cons] at h
    rw [sumBasis_cons]
    unfold add basis
    rw [ih h.2]
    by_cases e : k=a
    · subst a
      simp [h.1]
    · simp [e]

theorem sumBasis_full {n : Nat} (v : Vec n) : sumBasis v (List.finRange (n+3)) = v := by
  funext k
  rw [sumBasis_coord v _ (List.nodup_finRange _) k]
  simp [List.mem_finRange]

theorem span_of_basis {n : Nat} (P : Vec n → Prop) (v : Vec n)
    (h : ∀ i, Span P (basis i (v i))) : Span P v := by
  have aux : ∀ l : List (Fin (n+3)), Span P (sumBasis v l) := by
    intro l
    induction l with
    | nil => rw [sumBasis_nil]; exact Span.zero
    | cons a l ih => rw [sumBasis_cons]; exact Span.add (h a) ih
  rw [← sumBasis_full v]
  exact aux _

-- All point-stabilizer differences generate the entire integral lift lattice.
theorem point_span_all {n : Nat} (m : Int) (v : Vec n) : Span (gen false m) v := by
  apply span_of_basis
  intro i
  let j1 : Fin (n+3) := ⟨1,by omega⟩
  let j2 : Fin (n+3) := ⟨2,by omega⟩
  have h12 : j1 ≠ j2 := by
    intro eq
    have := congrArg Fin.val eq
    simp [j1,j2] at this
  have h10 : j1 ≠ 0 := by
    intro eq
    have := congrArg Fin.val eq
    simp [j1] at this
  have h20 : j2 ≠ 0 := by
    intro eq
    have := congrArg Fin.val eq
    simp [j2] at this
  by_cases h : i=j1
  · subst i
    apply Span.ofGen
    exact basis_gen false m _ j1 j2 h12 h20
  · apply Span.ofGen
    exact basis_gen false m _ i j1 h h10

-- Conversely the covector-stabilizer preserves the first coordinate modulo m.
theorem covector_span_dvd {n : Nat} (m : Int) (v : Vec n)
    (h : Span (gen true m) v) : m ∣ v 0 := by
  induction h with
  | zero => exact ⟨0, by simp [zero]⟩
  | @ofGen v h =>
    rcases h with ⟨i,j,c,w,hij,hs,eq⟩ | ⟨w,eq⟩
    · have hi : i≠0 := hs
      rw [eq]
      unfold sub
      rw [covector_fixed i j c w hi,Int.sub_self]
      exact ⟨0, by simp⟩
    · exact ⟨w 0, by rw [eq]; rfl⟩
  | @add v w hv hw ihv ihw =>
    rcases ihv with ⟨a,ha⟩
    rcases ihw with ⟨b,hb⟩
    exact ⟨a+b, by simp [add,ha,hb,Int.mul_add]⟩

-- Exact converse: all vectors whose first coordinate vanishes modulo m
-- lie in the covector-stabilizer difference lattice plus mZ^d.
theorem covector_span_of_dvd {n : Nat} (m : Int) (v : Vec n)
    (h : m ∣ v 0) : Span (gen true m) v := by
  apply span_of_basis
  intro i
  by_cases hi : i=0
  · subst i
    rcases h with ⟨c,hc⟩
    apply Span.ofGen
    right
    refine ⟨basis 0 c,?_⟩
    funext k
    by_cases hk : k=0 <;> simp [basis,scale,hk,hc]
  · apply Span.ofGen
    exact basis_gen true m _ i 0 hi hi

theorem covector_span_exact {n : Nat} (m : Int) (v : Vec n) :
    Span (gen true m) v ↔ m ∣ v 0 :=
  ⟨covector_span_dvd m v,covector_span_of_dvd m v⟩

-- Equality of classes is exactly first-coordinate congruence, so the
-- covector coinvariant quotient is Z/mZ. The point quotient is trivial.
theorem covector_congruence {n : Nat} (m : Int) (v w : Vec n) :
    Span (gen true m) (sub v w) ↔ m ∣ v 0 - w 0 :=
  covector_span_exact m (sub v w)

theorem point_congruence {n : Nat} (m : Int) (v w : Vec n) :
    Span (gen false m) (sub v w) := point_span_all m (sub v w)

#print axioms trans_difference
#print axioms point_fixed
#print axioms covector_fixed
#print axioms basis_gen
#print axioms sumBasis_coord
#print axioms sumBasis_full
#print axioms span_of_basis
#print axioms point_span_all
#print axioms covector_span_dvd
#print axioms covector_span_of_dvd
#print axioms covector_span_exact
#print axioms covector_congruence
#print axioms point_congruence

end HodgeCoinvariant117
