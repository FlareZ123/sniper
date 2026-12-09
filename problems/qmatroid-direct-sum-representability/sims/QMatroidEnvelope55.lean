import Std
namespace QMatroidEnvelope55

/- The algebraic core of the component-envelope and field evaluation tests.
   Span is the finite linear-combination closure of the actual generators;
   the only hypotheses on the pairing are the displayed bilinearity laws.
   No algebraic-geometry or q-matroid library is assumed here. -/
inductive Span {K V : Type} [Zero V] [Add V] [SMul K V]
    (S : V → Prop) : V → Prop where
  | gen {v} : S v → Span S v
  | zero : Span S 0
  | add {v w} : Span S v → Span S w → Span S (v + w)
  | smul (a : K) {v} : Span S v → Span S (a • v)

 theorem annihilate_span {K V : Type} [Lean.Grind.CommRing K]
    [Zero V] [Add V] [SMul K V] {S : V → Prop} (f : V → K)
    (hzero : f 0 = 0) (hadd : ∀ x y, f (x+y)=f x+f y)
    (hsmul : ∀ (a : K) x, f (a • x) = a * f x)
    (hgen : ∀ x, S x → f x = 0) {v : V} (hv : Span (K:=K) S v) : f v = 0 := by
  induction hv with
  | gen h => exact hgen _ h
  | zero => exact hzero
  | add _ _ h1 h2 => rw [hadd, h1, h2]; grind
  | smul a _ h => rw [hsmul, h]; grind

 theorem bilinear_nonzero_on_generators {K V W : Type} [Lean.Grind.CommRing K]
    [Zero V] [Add V] [SMul K V] [Zero W] [Add W] [SMul K W]
    (S : V → Prop) (T : W → Prop) (f : V → W → K)
    (hzL : ∀ y, f 0 y = 0)
    (haL : ∀ x x' y, f (x+x') y = f x y + f x' y)
    (hsL : ∀ (a : K) x y, f (a • x) y = a * f x y)
    (hzR : ∀ x, f x 0 = 0)
    (haR : ∀ x y y', f x (y+y') = f x y + f x y')
    (hsR : ∀ (a : K) x y, f x (a • y) = a * f x y) :
    (∃ x y, Span (K:=K) S x ∧ Span (K:=K) T y ∧ f x y ≠ 0) ↔
    (∃ x y, S x ∧ T y ∧ f x y ≠ 0) := by
  constructor
  · rintro ⟨x,y,hx,hy,hxy⟩
    classical
    apply Classical.byContradiction
    intro hn
    have hz : ∀ u v, S u → T v → f u v = 0 := by
      intro u v hu hv
      apply Classical.byContradiction
      intro h
      exact hn ⟨u,v,hu,hv,h⟩
    apply hxy
    apply annihilate_span (fun u => f u y) (hzL y)
      (fun a b => haL a b y) (fun a b => hsL a b y) _ hx
    intro u hu
    exact annihilate_span (f u) (hzR u) (haR u) (fun a v => hsR a u v)
      (fun v hv => hz u v hu hv) hy
  · rintro ⟨x,y,hx,hy,hxy⟩
    exact ⟨x,y,Span.gen hx,Span.gen hy,hxy⟩

/- Finite simultaneous nonvanishing on a nonempty irreducible locus.
   IsOpen, its closure under binary intersections, and the nonempty
   intersection property are explicitly given, not assumed as axioms. -/
 theorem simultaneous {X I : Type} (IsOpen : (X → Prop) → Prop)
    (hU : IsOpen (fun _ => True)) (hX : ∃ _ : X, True)
    (hI : ∀ U V : X → Prop, IsOpen U → IsOpen V → IsOpen (fun x => U x ∧ V x))
    (hirr : ∀ U V : X → Prop, IsOpen U → IsOpen V →
       (∃ x, U x) → (∃ x, V x) → ∃ x, U x ∧ V x)
    (good : I → X → Prop) (l : List I)
    (hopen : ∀ i, i ∈ l → IsOpen (good i))
    (hnonempty : ∀ i, i ∈ l → ∃ x, good i x) :
    ∃ x, ∀ i, i ∈ l → good i x := by
  have h : IsOpen (fun x => ∀ i, i ∈ l → good i x) ∧
      (∃ x, ∀ i, i ∈ l → good i x) := by
    induction l with
    | nil =>
      have heq : (fun x => ∀ i, i ∈ ([] : List I) → good i x) = (fun _ : X => True) := by
        funext x; simp
      rw [heq]; exact ⟨hU,hX⟩
    | cons i l ih =>
      obtain ⟨ho,he⟩ := ih (fun j hj => hopen j (List.mem_cons_of_mem _ hj))
        (fun j hj => hnonempty j (List.mem_cons_of_mem _ hj))
      have heq : (fun x => ∀ j, j ∈ i::l → good j x) =
          (fun x => good i x ∧ ∀ j, j ∈ l → good j x) := by
        funext x; apply propext; constructor
        · intro h; exact ⟨h i (by simp),fun j hj => h j (List.mem_cons_of_mem _ hj)⟩
        · rintro ⟨h1,h2⟩ j hj
          rcases List.mem_cons.mp hj with heq|hm
          · subst j; exact h1
          · exact h2 j hm
      rw [heq]
      have hi := hopen i (by simp)
      exact ⟨hI _ _ hi ho, hirr _ _ hi ho (hnonempty i (by simp)) he⟩
  exact h.2

/- Rank bookkeeping for additive-nullity contraction.  These are the
   exact dimension identities from the quotient exact sequence, with
   integers to avoid truncated subtraction. -/
 theorem quotient_cost (rSum dSum dUnion dL rUnion : Int)
    (hL : dL = dSum - dUnion)
    (hNullity : dUnion - rUnion ≥ dSum - rSum) :
    rSum - dL ≥ rUnion := by omega

 theorem quotient_term (rSum dX dL dW dIntersect dLJ dWJ : Int)
    (hX : dX = dL + dW) (hI : dIntersect = dLJ + dWJ) :
    rSum + dX - dIntersect - dL = (rSum-dLJ)+dW-dWJ := by omega

 theorem rank_comparison {I : Type} (r rTop dW : Int)
    (rSum dSum dUnion dLJ rUnion dWJ : I → Int)
    (hL : ∀ j, dLJ j = dSum j - dUnion j)
    (hNull : ∀ j, dUnion j-rUnion j ≥ dSum j-rSum j)
    (hBound : ∀ j, r ≤ rUnion j+dW-dWJ j)
    (hTop : r ≤ rTop)
    (hWitness : r = rTop ∨ ∃ j, r = (rSum j-dLJ j)+dW-dWJ j) :
    (r ≤ rTop ∧ ∀ j, r ≤ (rSum j-dLJ j)+dW-dWJ j) ∧
    (∀ x : Int, x ≤ rTop → (∀ j, x ≤ (rSum j-dLJ j)+dW-dWJ j) → x ≤ r) := by
  constructor
  · refine ⟨hTop,?_⟩
    intro j
    have hc := quotient_cost (rSum j) (dSum j) (dUnion j) (dLJ j) (rUnion j) (hL j) (hNull j)
    have hb := hBound j
    omega
  · intro x hx hxx
    rcases hWitness with h|⟨j,h⟩
    · omega
    · have h2 := hxx j
      omega

#print axioms annihilate_span
#print axioms bilinear_nonzero_on_generators
#print axioms simultaneous
#print axioms quotient_cost
#print axioms quotient_term
#print axioms rank_comparison
end QMatroidEnvelope55
