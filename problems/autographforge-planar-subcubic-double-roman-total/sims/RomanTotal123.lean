import Std

namespace RomanTotal123

variable {V : Type}

def DR (adj : V → V → Prop) (f : V → Nat) : Prop :=
  (∀ v, f v ≤ 3) ∧
  (∀ v, f v = 0 →
    (∃ w, adj v w ∧ f w = 3) ∨
    (∃ p q, p ≠ q ∧ adj v p ∧ adj v q ∧ f p = 2 ∧ f q = 2)) ∧
  (∀ v, f v = 1 → ∃ w, adj v w ∧ 2 ≤ f w)

def Total (adj : V → V → Prop) (S : V → Prop) : Prop :=
  ∀ v, ∃ w, S w ∧ adj v w

-- Moving a unit from a 1 to an adjacent 2, or discarding it beside a 3,
-- preserves admissibility. The unchanged and promoted values are explicit.
theorem eliminateOne [DecidableEq V] (adj : V → V → Prop)
    (f : V → Nat) (hf : DR adj f) (v w : V) (hne : v ≠ w)
    (hv : f v = 1) (_hw : 2 ≤ f w) (hadj : adj v w) :
    DR adj (fun x => if x = v then 0 else if x = w then 3 else f x) := by
  let g := fun x => if x = v then 0 else if x = w then 3 else f x
  have gv : g v = 0 := by simp [g]
  have gw : g w = 3 := by simp [g, Ne.symm hne]
  have other : ∀ x, x ≠ v → x ≠ w → g x = f x := by
    intro x h1 h2
    simp [g, h1, h2]
  have keep3 : ∀ x, f x = 3 → g x = 3 := by
    intro x hx
    by_cases h : x = w
    · simpa [h] using gw
    · apply (other x ?_ h).trans hx
      intro h'
      subst x
      omega
  have keep2 : ∀ x, f x = 2 → g x = 2 ∨ g x = 3 := by
    intro x hx
    by_cases h : x = w
    · exact Or.inr (by simpa [h] using gw)
    · apply Or.inl
      apply (other x ?_ h).trans hx
      intro h'
      subst x
      omega
  change DR adj g
  refine ⟨?_, ?_, ?_⟩
  · intro x
    by_cases h1 : x = v
    · simp [h1, gv]
    · by_cases h2 : x = w
      · simp [h2, gw]
      · rw [other x h1 h2]
        exact hf.1 x
  · intro x hx
    by_cases h1 : x = v
    · subst x
      exact Or.inl ⟨w, hadj, gw⟩
    have h2 : x ≠ w := by
      intro hh
      subst x
      omega
    have hfx : f x = 0 := by rwa [other x h1 h2] at hx
    rcases hf.2.1 x hfx with ⟨u, hu, hfu⟩ | ⟨p,q,hpq,hp,hq,hfp,hfq⟩
    · exact Or.inl ⟨u, hu, keep3 u hfu⟩
    · rcases keep2 p hfp with hp2 | hp3
      · rcases keep2 q hfq with hq2 | hq3
        · exact Or.inr ⟨p,q,hpq,hp,hq,hp2,hq2⟩
        · exact Or.inl ⟨q,hq,hq3⟩
      · exact Or.inl ⟨p,hp,hp3⟩
  · intro x hx
    have h1 : x ≠ v := by
      intro hh
      subst x
      omega
    have h2 : x ≠ w := by
      intro hh
      subst x
      omega
    have hfx : f x = 1 := by rwa [other x h1 h2] at hx
    obtain ⟨u, hu, hfu⟩ := hf.2.2 x hfx
    have hfu' := hf.1 u
    have hh : f u = 2 ∨ f u = 3 := by omega
    rcases hh with hh | hh
    · rcases keep2 u hh with h | h <;> exact ⟨u,hu,by omega⟩
    · exact ⟨u,hu,by have := keep3 u hh; omega⟩

-- Local weight of the two changed vertices never increases.
theorem eliminateOneWeight (x : Nat) (h : 2 ≤ x) : 0+3 ≤ 1+x := by omega

-- Exact cover construction for a zero-free-of-3 witness-pair assignment.
-- I is the set of isolated 2-labels in the witness graph, C a vertex cover,
-- W the set of witnesses of an edge cover, and next arbitrary neighbors.
theorem witnessTotal (adj : V → V → Prop)
    (A B Z I C W : V → Prop) (p q next : V → V)
    (part : ∀ x, A x ∨ B x ∨ Z x)
    (pair : ∀ z, Z z → (¬ ∃ b, B b ∧ adj z b) →
      adj z (p z) ∧ adj z (q z) ∧ (C (p z) ∨ C (q z)))
    (edgeCover : ∀ a, A a → ¬ I a → ∃ z, W z ∧ adj a z)
    (neighbors : ∀ x, B x ∨ I x → adj x (next x)) :
    Total adj (fun v => B v ∨ C v ∨ W v ∨
      ∃ x, (B x ∨ I x) ∧ next x = v) := by
  intro v
  have hn : ∀ x, B x ∨ I x → ∃ u,
      (B u ∨ C u ∨ W u ∨ ∃ y, (B y ∨ I y) ∧ next y = u) ∧ adj x u := by
    intro x hx
    exact ⟨next x, Or.inr (Or.inr (Or.inr ⟨x,hx,rfl⟩)), neighbors x hx⟩
  rcases part v with ha | hb | hz
  · by_cases hi : I v
    · exact hn v (Or.inr hi)
    · obtain ⟨z,hw,haz⟩ := edgeCover v ha hi
      exact ⟨z, Or.inr (Or.inr (Or.inl hw)), haz⟩
  · exact hn v (Or.inl hb)
  · by_cases h : ∃ b, B b ∧ adj v b
    · obtain ⟨b,hb,hvb⟩ := h
      exact ⟨b,Or.inl hb,hvb⟩
    · obtain ⟨hp,hq,hc⟩ := pair v hz h
      rcases hc with hcp | hcq
      · exact ⟨p v,Or.inr (Or.inl hcp),hp⟩
      · exact ⟨q v,Or.inr (Or.inl hcq),hq⟩

-- Component bounds needed for a 4-colorable witness graph.
theorem fourColorEven (m a : Nat) (h : m ≤ 4*a) : m ≤ 6*a := by omega

theorem fourColorOdd (m a : Nat) (hm : m % 2 = 1) (h : m ≤ 4*a) :
    m+3 ≤ 6*a := by omega

theorem tutteBergeFour (n s o a v : Nat) (hc : n+3*o ≤ 6*a+s)
    (hTB : 2*v+o = n+s) : 2*n+s ≤ 3*(a+v) := by omega

theorem threeHalves (a b i n alpha nu k : Nat) (ha : a = i+n)
    (hcover : k+alpha+nu ≤ 2*b+i+2*n) (hmatch : 2*n ≤ 3*(alpha+nu)) :
    3*k ≤ 2*(2*a+3*b) := by omega

theorem universalFourThirds (a b i n alpha nu k : Nat) (ha : a = i+n)
    (hcover : k+alpha+nu ≤ 2*b+i+2*n) (hmatch : n ≤ 2*(alpha+nu)) :
    4*k ≤ 3*(2*a+3*b) := by omega

-- General odd t component bound: q=t or t+1, and m≤q*k.
-- Multiplication is handled by explicit monotonicity and distributivity.
theorem largeOddComponent (t k m : Nat) (ht : 3 ≤ t) (hk : 2 ≤ k)
    (hm : m ≤ (t+1)*k) : m+t ≤ 2*t*k := by
  have h1 : t ≤ (t-1)*2 := by omega
  have h2 : (t-1)*2 ≤ (t-1)*k := Nat.mul_le_mul_left _ hk
  have h3 : t ≤ (t-1)*k := Nat.le_trans h1 h2
  have ht1 : t-1+1 = t := by omega
  have h4 : (t-1)*k+k = t*k := by
    calc
      (t-1)*k+k = (t-1)*k+1*k := by simp
      _ = (t-1+1)*k := (Nat.add_mul _ _ _).symm
      _ = t*k := by rw [ht1]
  have h5 : (t+1)*k = t*k+k := by simp [Nat.add_mul]
  have h6 : 2*t*k = 2*(t*k) := Nat.mul_assoc 2 t k
  omega

theorem smallOddComponent (t k m : Nat) (hk : 1 ≤ k) (hm : m ≤ t) :
    m+t ≤ 2*t*k := by
  have h : 2*t*1 ≤ 2*t*k := Nat.mul_le_mul_left _ hk
  omega

theorem generalRatio (t a b i n alpha nu k : Nat) (ht : 3 ≤ t)
    (ha : a = i+n) (hcover : k+alpha+nu ≤ 2*b+i+2*n)
    (hmatch : (t+1)*n ≤ 2*t*(alpha+nu)) :
    4*t*k ≤ (3*t-1)*(2*a+3*b) := by
  have hL : 2*t*(k+alpha+nu) = 2*(t*k)+2*t*(alpha+nu) := by
    rw [show k+alpha+nu = k+(alpha+nu) by omega, Nat.mul_add, Nat.mul_assoc]
  have hR : 2*t*(2*b+i+2*n) = 4*(t*b)+2*(t*i)+4*(t*n) := by
    simp only [Nat.mul_add]
    rw [Nat.mul_assoc 2 t i]
    have hb : 2*t*(2*b) = 4*(t*b) := by change 2*t*(2*b) = (2*2)*(t*b); ac_rfl
    have hn : 2*t*(2*n) = 4*(t*n) := by change 2*t*(2*n) = (2*2)*(t*n); ac_rfl
    rw [hb, hn]
  have hscaled := Nat.mul_le_mul_left (2*t) hcover
  rw [hL, hR] at hscaled
  have hmatch' : t*n+n ≤ 2*t*(alpha+nu) := by
    simpa [Nat.add_mul] using hmatch
  have submul (x : Nat) : (3*t-1)*x+x = 3*(t*x) := by
    calc
      (3*t-1)*x+x = (3*t-1)*x+1*x := by simp
      _ = (3*t-1+1)*x := (Nat.add_mul _ _ _).symm
      _ = (3*t)*x := by congr 1; omega
      _ = 3*(t*x) := Nat.mul_assoc 3 t x
  have htI : i ≤ t*i := by simpa using Nat.mul_le_mul_right i (show 1 ≤ t by omega)
  have htB : 3*b ≤ t*b := Nat.mul_le_mul_right b ht
  have hn := submul n
  have hi := submul i
  have hb := submul b
  have goalR : (3*t-1)*(2*a+3*b) =
      2*((3*t-1)*i)+2*((3*t-1)*n)+3*((3*t-1)*b) := by
    rw [ha]
    simp only [Nat.mul_add]
    ac_rfl
  have goalL : 4*t*k = 2*(2*(t*k)) := by change (2*2)*t*k = 2*(2*(t*k)); ac_rfl
  rw [goalR, goalL]
  omega

end RomanTotal123
#print axioms RomanTotal123.eliminateOne
#print axioms RomanTotal123.eliminateOneWeight
#print axioms RomanTotal123.witnessTotal
#print axioms RomanTotal123.fourColorEven
#print axioms RomanTotal123.fourColorOdd
#print axioms RomanTotal123.tutteBergeFour
#print axioms RomanTotal123.threeHalves
#print axioms RomanTotal123.universalFourThirds
#print axioms RomanTotal123.largeOddComponent
#print axioms RomanTotal123.smallOddComponent
#print axioms RomanTotal123.generalRatio
