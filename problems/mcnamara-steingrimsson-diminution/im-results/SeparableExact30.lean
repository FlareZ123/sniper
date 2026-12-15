import SeparableConverse30

namespace Diminution.Agent30

/-- The earlier fully proved theorem discharges the only named premise of
    the new induction. No additional mathematical axiom is introduced. -/
theorem separable_converse {p q : Pat} (hp : 0 < p.n) (hs : SepTree q)
    (hr : p.n+3 ≤ q.n) (hd : ¬ Connected p q) : Witness p q :=
  separable_tree_converse_of_diminution
    (fun hp hq hpR hqR hr hd => Diminution.diminution_forward hp hq hpR hqR hr hd)
    hp hs hr hd

/-- A position interval is convex in the order of the values if no external
position lies strictly between values at two internal positions. This is
exactly a consecutive value interval after standardization. -/
def ValueConvex (q : Word) (a l : Nat) : Prop :=
  ∀ i j k, i < q.n → a ≤ j → j < a+l → a ≤ k → k < a+l →
    q.value j < q.value i → q.value i < q.value k → a ≤ i ∧ i < a+l

theorem block_valueConvex {q : Word} {a l : Nat} (hb : Block q.pat a l) : ValueConvex q a l := by
  intro i j k hi hj hjn hk hkn hji hik
  by_cases ho : i < a ∨ a+l ≤ i
  · have hh := hb i j k hi ho hj hjn hk hkn
    have hij := hh.1.mpr hik
    change q.value i < q.value j at hij
    omega
  · omega

theorem block_flip_valueConvex {q : Word} {a l : Nat} (hb : Block (flip q.pat) a l) : ValueConvex q a l := by
  intro i j k hi hj hjn hk hkn hji hik
  by_cases ho : i < a ∨ a+l ≤ i
  · have hh := hb i j k hi ho hj hjn hk hkn
    have hki := hh.1.mp hji
    change q.value k < q.value i at hki
    omega
  · omega

/-- A deletion of exactly the indicated consecutive positions, with remaining
    values kept in their original order. -/
def WordDelete (q : Word) (a r : Nat) (h : a+r ≤ q.n) : Word where
  n := q.n-r
  value := fun i => q.value (delIdx a r i)
  distinct := fun i j hi hj he => by
    have hd := q.distinct (delIdx a r i) (delIdx a r j) (delIdx_bound h hi) (delIdx_bound h hj) he
    unfold delIdx at hd
    split at hd <;> split at hd <;> omega

@[simp] theorem wordDelete_pat (q : Word) (a r : Nat) (h : a+r ≤ q.n) :
    (WordDelete q a r h).pat = delRange q.pat a r := rfl

/-- Faithful word formulation of the original separable converse. The final
    predicate compares all pairs in the word with one duplicate copy removed;
    equality of pairwise comparisons is equality of standardized permutations.
    Rank at least three, source-style separability, and value convexity are
    explicit. Lower separability is automatic because p is a pattern of q. -/
theorem word_separable_converse {p q : Word} (hp : 0 < p.n) (hs : SepTree q.pat)
    (hr : p.n+3 ≤ q.n) (hd : ¬ WordConnected p q) :
    ∃ a r, 3 ≤ r ∧ a+r+r ≤ q.n ∧ r = q.n-p.n ∧
      ValueConvex q a (r+r) ∧ (PairBlock q.pat a r ∨ PairBlock (flip q.pat) a r) ∧
      ∃ h : a+r ≤ q.n, SamePat p.pat (WordDelete q a r h).pat := by
  have hw := separable_converse hp hs hr (fun hc => hd ((word_connected_iff p q).2 hc))
  obtain ⟨a,r,hr3,hb,hpair,hsame⟩ := hw
  have he : p.n = q.n-r := hsame.1
  change a+r+r ≤ q.n at hb
  refine ⟨a,r,hr3,hb,by omega,?_,hpair,by exact ⟨by omega,hsame⟩⟩
  rcases hpair with h | h
  · exact block_valueConvex h.1
  · exact block_flip_valueConvex h.1

/-- If the top is a standard permutation, the entire range between any two
    internal values is represented at internal positions. This is a literal
    value-interval formulation, not just a pattern of a consecutive subword. -/
theorem convex_standard_values {q : Word} {a l : Nat} (hc : ValueConvex q a l)
    (honto : ∀ t : Int, 0 ≤ t → t < Int.ofNat q.n → ∃ i, i < q.n ∧ q.value i=t)
    (hbound : ∀ i, i < q.n → 0 ≤ q.value i ∧ q.value i < Int.ofNat q.n)
    (ha : a+l ≤ q.n) {j k : Nat} (hj : a ≤ j) (hjn : j < a+l)
    (hk : a ≤ k) (hkn : k < a+l) {t : Int} (htj : q.value j ≤ t) (htk : t ≤ q.value k) :
    ∃ i, a ≤ i ∧ i < a+l ∧ q.value i=t := by
  by_cases hEqj : q.value j = t
  · exact ⟨j,hj,hjn,hEqj⟩
  by_cases hEqk : q.value k = t
  · exact ⟨k,hk,hkn,hEqk⟩
  have hjb := hbound j (by omega)
  have hkb := hbound k (by omega)
  obtain ⟨i,hi,he⟩ := honto t (by omega) (by omega)
  obtain ⟨hil,hir⟩ := hc i j k hi hj hjn hk hkn (by omega) (by omega)
  exact ⟨i,hil,hir,he⟩

#print axioms separable_converse
#print axioms word_separable_converse
#print axioms convex_standard_values
end Diminution.Agent30
