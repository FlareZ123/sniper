import Std

namespace NearCover70

abbrev Graph (V : Type) := V → V → Prop

def Indep {V : Type} (E : Graph V) (S : V → Prop) : Prop :=
  ∀ x y, S x → S y → ¬ E x y

def Witness {V : Type} (E : Graph V) (S : V → Prop) : Prop :=
  Indep E S ∧ ∀ x y, E x y → (∃ s, S s ∧ E x s) ∨ (∃ s, S s ∧ E y s)

def Adj {V : Type} (E : Graph V) (S : V → Prop) (x : V) := ∃ s, S s ∧ E x s

-- Construct the witness from a one-color selection X in the cover C.
-- Y supplies a neighbor for every active uncovered cover vertex.
theorem oneColorWitness {V : Type} {E : Graph V} {C X Y : V → Prop} {col : V → Bool} {b : Bool}
    (sym : ∀ a z, E a z → E z a)
    (bi : ∀ a z, E a z → col a ≠ col z)
    (cover : ∀ a z, E a z → C a ∨ C z)
    (noniso : ∀ a, C a → ∃ z, ¬ C z ∧ E a z)
    (hx : ∀ a, X a → C a ∧ col a = b)
    (hy : ∀ a, Y a → ¬ C a ∧ ¬ Adj E X a)
    (supply : ∀ a, C a → ¬ X a → ¬ Adj E X a →
       (∃ z, ¬ C z ∧ E a z ∧ ¬ Adj E X z) → Adj E Y a) :
    Witness E (fun a => X a ∨ Y a) := by
  classical
  have hblocked : ∀ a, C a → ¬ X a → ¬ Adj E X a → ¬ Adj E Y a →
      (col a = b ∧ ∀ z, ¬ C z → E a z → Adj E X z) := by
    intro a hc hxa hax hay
    have hb : ∀ z, ¬ C z → E a z → Adj E X z := by
      intro z hz he
      by_cases hn : Adj E X z
      · exact hn
      · exact False.elim (hay (supply a hc hxa hax ⟨z,hz,he,hn⟩))
    obtain ⟨z,hz,he⟩ := noniso a hc
    obtain ⟨x,hxx,hzx⟩ := hb z hz he
    have h1 := bi a z he
    have h2 := bi z x hzx
    have h3 := (hx x hxx).2
    constructor
    · cases hca : col a <;> cases hcz : col z <;> cases hcx : col x <;> simp_all
    · exact hb
  have hside : ∀ a, C a → ¬ Adj E (fun a => X a ∨ Y a) a →
      col a = b ∧ ∀ z, ¬ C z → E a z → Adj E X z := by
    intro a hc hnone
    have hax : ¬ Adj E X a := fun ⟨x,hxx,he⟩ => hnone ⟨x,Or.inl hxx,he⟩
    have hay : ¬ Adj E Y a := fun ⟨x,hyy,he⟩ => hnone ⟨x,Or.inr hyy,he⟩
    by_cases h : X a
    · exact ⟨(hx a h).2, fun z _ he => ⟨a,h,sym _ _ he⟩⟩
    · exact hblocked a hc h hax hay
  constructor
  · intro a z ha hz he
    rcases ha with ha | ha <;> rcases hz with hz | hz
    · exact (bi a z he) ((hx a ha).2.trans (hx z hz).2.symm)
    · exact (hy z hz).2 ⟨a,ha,sym _ _ he⟩
    · exact (hy a ha).2 ⟨z,hz,he⟩
    · exact (cover a z he).elim (hy a ha).1 (hy z hz).1
  · intro a z he
    by_cases hn : Adj E (fun a => X a ∨ Y a) a ∨ Adj E (fun a => X a ∨ Y a) z
    · exact hn
    exfalso
    have hna : ¬ Adj E (fun a => X a ∨ Y a) a := fun h => hn (Or.inl h)
    have hnz : ¬ Adj E (fun a => X a ∨ Y a) z := fun h => hn (Or.inr h)
    rcases cover a z he with ha | hz
    · have hsa := hside a ha hna
      by_cases hcz : C z
      · exact (bi a z he) (hsa.1.trans (hside z hcz hnz).1.symm)
      · obtain ⟨x,hxx,hzx⟩ := hsa.2 z hcz he
        exact hnz ⟨x,Or.inl hxx,hzx⟩
    · have hsz := hside z hz hnz
      by_cases hca : C a
      · exact (bi a z he) ((hside a hca hna).1.trans hsz.1.symm)
      · obtain ⟨x,hxx,hax⟩ := hsz.2 a hca (sym _ _ he)
        exact hna ⟨x,Or.inl hxx,hax⟩

-- Pairwise intersecting two-element subsets: if three edges form the
-- triangle, any edge intersecting all three must itself be a triangle edge.
def Meets {V : Type} (a b c d : V) : Prop := a=c ∨ a=d ∨ b=c ∨ b=d

theorem triangle_forces {V : Type} {a b c x y : V}
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) (hxy : x ≠ y)
    (h1 : Meets a b x y) (h2 : Meets a c x y) (h3 : Meets b c x y) :
    (x=a ∨ x=b ∨ x=c) ∧ (y=a ∨ y=b ∨ y=c) := by
  unfold Meets at *
  constructor <;> (rcases h1 with h|h|h|h <;> rcases h2 with i|i|i|i <;> rcases h3 with j|j|j|j <;> grind)

-- If the edges ab and ac share a, an edge meeting both and avoiding a
-- necessarily has endpoints b,c.
theorem avoid_hub {V : Type} {a b c x y : V}
    (hbc : b ≠ c) (hx : x ≠ a) (hy : y ≠ a)
    (h1 : Meets a b x y) (h2 : Meets a c x y) :
    (x=b ∧ y=c) ∨ (x=c ∧ y=b) := by
  unfold Meets at *
  grind

-- Any two nonnegative deficits with positive weights have zero weighted
-- sum only if both vanish. Integer scaling covers all rational weights.
theorem saturation (p n v d a b : Nat) (ha : 0 < a) (hb : 0 < b)
    (hv : v ≤ p) (hvd : v+d+1 ≤ n)
    (he : a*v+b*(v+d+1) = a*p+b*n) : v=p ∧ v+d+1=n := by
  have h1 : a*(p-v)+a*v=a*p := by rw [← Nat.mul_add]; congr 1; omega
  have h2 : b*(n-(v+d+1))+b*(v+d+1)=b*n := by rw [← Nat.mul_add]; congr 1; omega
  have hz1 : a*(p-v)=0 := by omega
  have hz2 : b*(n-(v+d+1))=0 := by omega
  rcases Nat.mul_eq_zero.mp hz1 with h|h <;> try omega
  rcases Nat.mul_eq_zero.mp hz2 with h|h <;> omega

theorem cover_saturation (n p v d beta : Nat) (hv : v=p) (hd : d+p+1=n)
    (h1 : v+1≤beta) (h2 : d+beta≤n) : beta=p+1 ∧ d+beta=n := by omega

#print axioms oneColorWitness
#print axioms triangle_forces
#print axioms avoid_hub
#print axioms saturation
#print axioms cover_saturation
end NearCover70
