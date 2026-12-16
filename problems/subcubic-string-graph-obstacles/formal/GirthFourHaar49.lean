import Std

/-! Arithmetic and literal quotient certificates for the girth-four Haar theorem.
    Sphere embeddings, face splitting and the counting bijections are proved in prose. -/
namespace GirthFourHaar49

inductive Shift where
  | z | b | c
  deriving DecidableEq, Repr

def label {A : Type} (z b c : A) : Shift → A
  | .z => z
  | .b => b
  | .c => c

def ShortRel {A : Type} (add : A → A → A) (z b c : A) : Prop :=
  add b b = z ∨ add c c = z ∨ add b b = add c c ∨
  add b b = c ∨ add c c = b ∨ add b c = z

/-- Cross-sums for coincident differences of distinct ordered pairs force an
    involution (first three alternatives) or an arithmetic progression. -/
theorem repeated_difference {A : Type} (add : A → A → A) (z b c : A)
    (comm : ∀ a d, add a d = add d a)
    (zero : ∀ a, add a z = a)
    (cancel : ∀ a d e, add a d = add a e → d = e)
    (hb : b ≠ z) (hc : c ≠ z) (hbc : b ≠ c)
    (i j k l : Shift) (hij : i ≠ j) (hkl : k ≠ l)
    (hpair : (i,j) ≠ (k,l))
    (heq : add (label z b c i) (label z b c l) =
           add (label z b c k) (label z b c j)) : ShortRel add z b c := by
  have zeroL (a : A) : add z a = a := by rw [comm, zero]
  have hz : z ≠ b := Ne.symm hb
  have hzc : z ≠ c := Ne.symm hc
  have hcb : c ≠ b := Ne.symm hbc
  have hcomm : add c b = add b c := comm c b
  have hcb0 : add b c ≠ b := by
    intro h
    exact hc (cancel b c z (h.trans (zero b).symm))
  have hbc0 : add b c ≠ c := by
    intro h
    exact hb (cancel c b z (hcomm.trans (h.trans (zero c).symm)))
  cases i <;> cases j <;> cases k <;> cases l
  all_goals
    first
    | contradiction
    | simp only [label, zero, zeroL, hcomm] at heq
      unfold ShortRel
      grind

/-- A nonempty partial matching of K2,2 determines its internal perfect
    extension: disjoint internal edges have the same swap bit. -/
theorem same_flip (a b c d : Bool) (ha : a ≠ c) (hb : b ≠ d) :
    Bool.xor a b = Bool.xor c d := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all

/-- Quotient of a square block under the perfect internal pairing, using the
    even endpoint to label its two contracted vertices. -/
def qOdd {I : Type} (flip : I → Bool) (i : I) (b : Bool) : I × Bool :=
  (i, Bool.xor b (flip i))

def edgeEO {I : Type} (next : I → I) (twist : I → Bool)
    (i : I) (a : Bool) (j : I) (b : Bool) : Prop :=
  i = j ∨ (next i = j ∧ b = Bool.xor a (twist i))

def quotientEO {I : Type} (next : I → I) (twist flip : I → Bool)
    (u v : I × Bool) : Prop :=
  ∃ (i j : I) (a b : Bool), edgeEO next twist i a j b ∧
    (i,a) = u ∧ qOdd flip j b = v ∧ u ≠ v

def railOrRung {I : Type} (next : I → I) (twist flip : I → Bool)
    (u v : I × Bool) : Prop :=
  (u.1 = v.1 ∧ u.2 ≠ v.2) ∨
  (next u.1 = v.1 ∧ v.2 = Bool.xor (Bool.xor u.2 (twist u.1)) (flip v.1))

/-- Exact edge relation of the quotient, before symmetrizing the directed
    even-to-odd witness.  This is valid for arbitrary layer types and switches. -/
theorem quotient_exact {I : Type} (next : I → I) (twist flip : I → Bool)
    (hn : ∀ i, next i ≠ i) (u v : I × Bool) :
    quotientEO next twist flip u v ↔ railOrRung next twist flip u v := by
  rcases u with ⟨i,a⟩
  rcases v with ⟨j,b⟩
  constructor
  · rintro ⟨p,q,s,t,he,hu,hv,hd⟩
    cases hu
    simp only [qOdd, Prod.mk.injEq] at hv
    rcases hv with ⟨rfl, ht⟩
    unfold edgeEO at he
    unfold railOrRung
    rcases he with h | ⟨h,hh⟩
    · left
      refine ⟨h, ?_⟩
      intro hab
      apply hd
      cases h
      cases hab
      rfl
    · right
      exact ⟨h, by rw [←ht, hh]⟩
  · intro h
    unfold railOrRung at h
    rcases h with ⟨h,hab⟩ | ⟨h,hb⟩
    · refine ⟨i,j,a,Bool.xor b (flip j), Or.inl h,rfl,?_,?_⟩
      · unfold qOdd
        congr 1
        cases b <;> cases flip j <;> rfl
      · intro hh
        exact hab (Prod.mk.inj hh).2
    · refine ⟨i,j,a,Bool.xor a (twist i),Or.inr ⟨h,rfl⟩,rfl,?_,?_⟩
      · unfold qOdd
        rw [←hb]
      · intro hh
        exact hn i (h.trans (Prod.mk.inj hh).1.symm)

/-- Bit composition around the ring. -/
def switches : List Bool → Bool → Bool
  | [], s => s
  | t::ts, s => switches ts (Bool.xor s t)

def parity : List Bool → Bool
  | [] => false
  | t::ts => Bool.xor t (parity ts)

theorem switches_parity (ts : List Bool) (s : Bool) :
    switches ts s = Bool.xor s (parity ts) := by
  induction ts generalizing s with
  | nil => cases s <;> rfl
  | cons t ts ih =>
    simp only [switches, parity, ih]
    cases s <;> cases t <;> cases parity ts <;> rfl

/-- Nonzero twist means the two rails are joined, not individually closed. -/
theorem closure_iff (ts : List Bool) (s : Bool) :
    switches ts s = s ↔ parity ts = false := by
  rw [switches_parity]
  cases s <;> cases parity ts <;> decide

/-- Three labels 0,2,4 are pairwise nonadjacent in any cycle of order at least 6. -/
def cycAdj (m i j : Nat) : Prop := (i+1)%m = j ∨ (j+1)%m = i

theorem three_rungs (m : Nat) (hm : 6 ≤ m) :
    ¬cycAdj m 0 2 ∧ ¬cycAdj m 0 4 ∧ ¬cycAdj m 2 4 := by
  unfold cycAdj
  have a : 1 % m = 1 := Nat.mod_eq_of_lt (by omega)
  have b : 3 % m = 3 := Nat.mod_eq_of_lt (by omega)
  have c : 5 % m = 5 := Nat.mod_eq_of_lt (by omega)
  simp [a,b,c]

/-- If the boundary between 0 and 1 is absent in a five-cycle conflict graph,
    the three labels 0,1,3 have no other conflicts. -/
theorem five_missing_boundary (R : Nat → Nat → Prop)
    (hsub : ∀ i j, R i j → cycAdj 5 i j)
    (h01 : ¬R 0 1) : ¬R 0 1 ∧ ¬R 0 3 ∧ ¬R 1 3 := by
  refine ⟨h01, ?_, ?_⟩
  · intro h
    exact (by unfold cycAdj; decide : ¬cycAdj 5 0 3) (hsub 0 3 h)
  · intro h
    exact (by unfold cycAdj; decide : ¬cycAdj 5 1 3) (hsub 1 3 h)

#print axioms repeated_difference
#print axioms same_flip
#print axioms quotient_exact
#print axioms switches_parity
#print axioms closure_iff
#print axioms three_rungs
#print axioms five_missing_boundary

end GirthFourHaar49
