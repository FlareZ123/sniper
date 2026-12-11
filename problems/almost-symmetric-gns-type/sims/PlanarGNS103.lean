import Std

/- A core-only formalization of exact pseudo-Frobenius classification for
   all four explicit gap profiles. Natural coordinates, no finite cutoff. -/
namespace PlanarGNS103

abbrev Gap := Nat → Nat → Prop

def Closed (g : Gap) : Prop :=
  ∀ x y u v : Nat, ¬ g x y → ¬ g u v → ¬ g (x+u) (y+v)

def MaxGap (g : Gap) (F H : Nat) : Prop :=
  g F H ∧ ∀ x y, g x y → x ≤ F ∧ y ≤ H

def Paired (g : Gap) (F H x y : Nat) : Prop :=
  g x y ∧ g (F-x) (H-y)

def PF (g : Gap) (x y : Nat) : Prop :=
  g x y ∧ ∀ u v, ¬ g u v → 0 < u+v → ¬ g (x+u) (y+v)

/-- The gap complement is additive; a greatest gap and exactly one
    paired gap imply the literal two-element pseudo-Frobenius predicate. -/
theorem pf_from_pair (g : Gap) (p q : Nat)
    (hc : Closed g) (hm : MaxGap g (2*p) (2*q))
    (hp : ∀ x y, Paired g (2*p) (2*q) x y ↔ x=p ∧ y=q)
    (x y : Nat) :
    PF g x y ↔ (x=2*p ∧ y=2*q) ∨ (x=p ∧ y=q) := by
  constructor
  · intro h
    have hb := hm.2 x y h.1
    by_cases he : x=2*p ∧ y=2*q
    · exact Or.inl he
    · right
      apply (hp x y).mp
      constructor
      · exact h.1
      · by_cases hn : g (2*p-x) (2*q-y)
        · exact hn
        · exfalso
          have hs : 0 < (2*p-x)+(2*q-y) := by omega
          have hbad := h.2 (2*p-x) (2*q-y) hn hs
          have ex : x+(2*p-x)=2*p := by omega
          have ey : y+(2*q-y)=2*q := by omega
          rw [ex,ey] at hbad
          exact hbad hm.1
  · intro h
    rcases h with ⟨hx,hy⟩ | ⟨hx,hy⟩
    · rw [hx,hy]
      refine ⟨hm.1, ?_⟩
      intro u v _ hs hbad
      have hb := hm.2 _ _ hbad
      omega
    · rw [hx,hy]
      have hpair := (hp p q).mpr ⟨rfl,rfl⟩
      refine ⟨hpair.1, ?_⟩
      intro u v hu hs hbad
      have hb := hm.2 _ _ hbad
      have hg : g (2*p-(p+u)) (2*q-(q+v)) := by
        by_cases hn : g (2*p-(p+u)) (2*q-(q+v))
        · exact hn
        · exfalso
          have hcl := hc (2*p-(p+u)) (2*q-(q+v)) u v hn hu
          have ex : 2*p-(p+u)+u=p := by omega
          have ey : 2*q-(q+v)+v=q := by omega
          rw [ex,ey] at hcl
          exact hcl hpair.1
      have he := (hp (p+u) (q+v)).mp ⟨hbad,hg⟩
      omega

def A (b : Nat) : Gap := fun x y =>
  (x=1 ∧ y<b) ∨ (x=2 ∧ y<2*b-1)

def C (c : Nat) : Gap := fun x y =>
  ((x=1 ∨ x=4) ∧ y<2*c-1) ∨ (x=2 ∧ y<c)

def B (a v : Nat) : Gap := fun x y =>
  y=0 ∧ ((x%3=1 ∧ x<3*a+1) ∨ (x%3=2 ∧ x<3*v+2))

theorem A_closed (b : Nat) (hb : 1 ≤ b) : Closed (A b) := by
  intro x y u v h1 h2 h3
  simp [A] at *
  omega

theorem A_max (b : Nat) (hb : 1 ≤ b) : MaxGap (A b) 2 (2*(b-1)) := by
  constructor
  · simp [A]; omega
  · intro x y hg
    simp [A] at hg
    omega

theorem A_pair (b : Nat) (hb : 1 ≤ b) (x y : Nat) :
    Paired (A b) 2 (2*(b-1)) x y ↔ x=1 ∧ y=b-1 := by
  simp [Paired,A]
  omega

theorem A_pf (b : Nat) (hb : 1 ≤ b) (x y : Nat) :
    PF (A b) x y ↔ (x=2 ∧ y=2*(b-1)) ∨ (x=1 ∧ y=b-1) := by
  exact pf_from_pair (A b) 1 (b-1) (A_closed b hb) (A_max b hb) (A_pair b hb) x y

theorem C_closed (c : Nat) (hc : 1 ≤ c) : Closed (C c) := by
  intro x y u v h1 h2 h3
  simp [C] at *
  omega

theorem C_max (c : Nat) (hc : 1 ≤ c) : MaxGap (C c) 4 (2*(c-1)) := by
  constructor
  · simp [C]; omega
  · intro x y hg
    simp [C] at hg
    omega

theorem C_pair (c : Nat) (hc : 1 ≤ c) (x y : Nat) :
    Paired (C c) 4 (2*(c-1)) x y ↔ x=2 ∧ y=c-1 := by
  simp [Paired,C]
  omega

theorem C_pf (c : Nat) (hc : 1 ≤ c) (x y : Nat) :
    PF (C c) x y ↔ (x=4 ∧ y=2*(c-1)) ∨ (x=2 ∧ y=c-1) := by
  exact pf_from_pair (C c) 2 (c-1) (C_closed c hc) (C_max c hc) (C_pair c hc) x y

/-- The exact multiplicity-three Apéry gap profile is additive precisely
    under the two Kunz inequalities (only the sufficient direction needed). -/
theorem B_closed (a v : Nat) (_ha : 1 ≤ a) (_hv : 1 ≤ v)
    (h1 : v ≤ 2*a) (h2 : a ≤ 2*v+1) : Closed (B a v) := by
  intro x y u w hx hu hsum
  simp [B] at *
  omega

theorem B1_max (v : Nat) (hv : 1 ≤ v) : MaxGap (B (2*v) v) (2*(3*v-1)) 0 := by
  constructor
  · simp [B]; omega
  · intro x y h
    simp [B] at h
    omega

theorem B1_pair (v : Nat) (hv : 1 ≤ v) (x y : Nat) :
    Paired (B (2*v) v) (2*(3*v-1)) 0 x y ↔ x=3*v-1 ∧ y=0 := by
  simp [Paired,B]
  omega

theorem B1_pf (v : Nat) (hv : 1 ≤ v) (x y : Nat) :
    PF (B (2*v) v) x y ↔ (x=2*(3*v-1) ∧ y=0) ∨ (x=3*v-1 ∧ y=0) := by
  exact pf_from_pair (B (2*v) v) (3*v-1) 0 (B_closed _ _ (by omega) hv (by omega) (by omega)) (B1_max v hv) (B1_pair v hv) x y

theorem B2_max (a : Nat) (ha : 1 ≤ a) : MaxGap (B a (2*a-1)) (2*(3*a-2)) 0 := by
  constructor
  · simp [B]; omega
  · intro x y h
    simp [B] at h
    omega

theorem B2_pair (a : Nat) (ha : 1 ≤ a) (x y : Nat) :
    Paired (B a (2*a-1)) (2*(3*a-2)) 0 x y ↔ x=3*a-2 ∧ y=0 := by
  simp [Paired,B]
  omega

theorem B2_pf (a : Nat) (ha : 1 ≤ a) (x y : Nat) :
    PF (B a (2*a-1)) x y ↔ (x=2*(3*a-2) ∧ y=0) ∨ (x=3*a-2 ∧ y=0) := by
  exact pf_from_pair (B a (2*a-1)) (3*a-2) 0 (B_closed _ _ ha (by omega) (by omega) (by omega)) (B2_max a ha) (B2_pair a ha) x y

/-- For a multiplicity-three numerical semigroup with both Apéry elements
    minimal, the pseudo-Frobenius numbers are the two maximal residue gaps.
    Pseudo-symmetry forces one to be twice the other. -/
theorem apery_pseudo_params (a v : Nat) (_ha : 1 ≤ a) (_hv : 1 ≤ v)
    (h : 3*a-2 = 2*(3*v-1) ∨ 3*v-1 = 2*(3*a-2)) :
    a=2*v ∨ v=2*a-1 := by omega

/- The literal six-generator additive monoid. This connects the closed
   gap predicates above to actual generators, not merely abstract sets. -/
inductive Generated (a v b c : Nat) : Nat → Nat → Prop where
  | zero : Generated a v b c 0 0
  | three : Generated a v b c 3 0
  | a1 : Generated a v b c a 0
  | a2 : Generated a v b c v 0
  | unit : Generated a v b c 0 1
  | mixed1 : Generated a v b c 1 b
  | mixed2 : Generated a v b c 2 c
  | add {x y u w : Nat} : Generated a v b c x y → Generated a v b c u w →
      Generated a v b c (x+u) (y+w)

abbrev G := Generated

theorem gen_multiple (a v b c k : Nat) : G a v b c (3*k) 0 := by
  induction k with
  | zero => exact Generated.zero
  | succ k ih =>
    have h := Generated.add ih (@Generated.three a v b c)
    have e : 3*(k+1)=3*k+3 := by omega
    rw [e]
    exact h

theorem gen_vertical (a v b c k : Nat) : G a v b c 0 k := by
  induction k with
  | zero => exact Generated.zero
  | succ k ih => exact Generated.add ih (@Generated.unit a v b c)

theorem gen_pad {a v b c x y h : Nat} (hg : G a v b c x h) (hh : h≤y) :
    G a v b c x y := by
  have t := Generated.add hg (gen_vertical a v b c (y-h))
  simp only [Nat.add_zero] at t
  have e : h+(y-h)=y := by omega
  rwa [e] at t

theorem gen_axial {a v b c x : Nat} (ha : a%3=1) (hv : v%3=2)
    (hx : x%3=0 ∨ (x%3=1 ∧ a≤x) ∨ (x%3=2 ∧ v≤x)) : G a v b c x 0 := by
  rcases hx with h | ⟨hr,hh⟩ | ⟨hr,hh⟩
  · have e : x=3*(x/3) := by omega
    rw [e]
    exact gen_multiple a v b c (x/3)
  · have h := Generated.add (@Generated.a1 a v b c) (gen_multiple a v b c ((x-a)/3))
    have e : a+3*((x-a)/3)=x := by omega
    rwa [e] at h
  · have h := Generated.add (@Generated.a2 a v b c) (gen_multiple a v b c ((x-v)/3))
    have e : v+3*((x-v)/3)=x := by omega
    rwa [e] at h

theorem gen_positive_height {a v x y : Nat} (hy : 1≤y) : G a v 1 1 x y := by
  have hr : x%3=0 ∨ x%3=1 ∨ x%3=2 := by omega
  rcases hr with h | h | h
  · apply gen_pad (h:=0) _ (by omega)
    have e : x=3*(x/3) := by omega
    rw [e]
    exact gen_multiple a v 1 1 (x/3)
  · apply gen_pad (h:=1) _ hy
    have t := Generated.add (@Generated.mixed1 a v 1 1) (gen_multiple a v 1 1 (x/3))
    have e : 1+3*(x/3)=x := by omega
    rwa [e] at t
  · apply gen_pad (h:=1) _ hy
    have t := Generated.add (@Generated.mixed2 a v 1 1) (gen_multiple a v 1 1 (x/3))
    have e : 2+3*(x/3)=x := by omega
    rwa [e] at t

theorem gen_in_complement {a v b c : Nat} {gap : Gap}
    (hc : Closed gap) (h0 : ¬gap 0 0) (h3 : ¬gap 3 0)
    (h1 : ¬gap a 0) (h2 : ¬gap v 0) (hu : ¬gap 0 1)
    (hb : ¬gap 1 b) (hcc : ¬gap 2 c) {x y : Nat} (h : G a v b c x y) : ¬gap x y := by
  induction h with
  | zero => exact h0
  | three => exact h3
  | a1 => exact h1
  | a2 => exact h2
  | unit => exact hu
  | mixed1 => exact hb
  | mixed2 => exact hcc
  | add h h' ih ih' => exact hc _ _ _ _ ih ih'

theorem A_generated (b : Nat) (hb : 1≤b) (x y : Nat) :
    G 4 5 b (2*b-1) x y ↔ ¬A b x y := by
  constructor
  · exact gen_in_complement (A_closed b hb)
      (by simp [A]) (by simp [A]) (by simp [A]) (by simp [A])
      (by simp [A]) (by simp [A]) (by simp [A])
  · intro hn
    simp [A] at hn
    by_cases h1 : x=1
    · subst x
      exact gen_pad Generated.mixed1 (by omega)
    by_cases h2 : x=2
    · subst x
      exact gen_pad Generated.mixed2 (by omega)
    apply gen_pad (h:=0) _ (by omega)
    exact gen_axial (by decide) (by decide) (by omega)

theorem C_generated (c : Nat) (hc : 1≤c) (x y : Nat) :
    G 7 5 (2*c-1) c x y ↔ ¬C c x y := by
  constructor
  · exact gen_in_complement (C_closed c hc)
      (by simp [C]) (by simp [C]) (by simp [C]) (by simp [C])
      (by simp [C]) (by simp [C]) (by simp [C])
  · intro hn
    simp [C] at hn
    by_cases h1 : x=1
    · subst x
      exact gen_pad Generated.mixed1 (by omega)
    by_cases h2 : x=2
    · subst x
      exact gen_pad Generated.mixed2 (by omega)
    by_cases h4 : x=4
    · subst x
      exact gen_pad (Generated.add Generated.three Generated.mixed1) (by omega)
    apply gen_pad (h:=0) _ (by omega)
    exact gen_axial (by decide) (by decide) (by omega)

theorem B_generated (a v : Nat) (ha : 1≤a) (hv : 1≤v)
    (h1 : v≤2*a) (h2 : a≤2*v+1) (x y : Nat) :
    G (3*a+1) (3*v+2) 1 1 x y ↔ ¬B a v x y := by
  constructor
  · exact gen_in_complement (B_closed a v ha hv h1 h2)
      (by simp [B]) (by simp [B]) (by simp [B]) (by simp [B])
      (by simp [B]) (by simp [B]) (by simp [B])
  · intro hn
    by_cases hy : y=0
    · subst y
      simp [B] at hn
      exact gen_axial (by omega) (by omega) (by omega)
    · exact gen_positive_height (by omega)

/- In a generated additive monoid, every atom occurs in the generating
   list. Prove the converse directly using the literal gap predicates. -/
def Atom (gap : Gap) (x y : Nat) : Prop :=
  ¬gap x y ∧ 0<x+y ∧ ∀ u w s t : Nat, ¬gap u w → ¬gap s t →
    u+s=x → w+t=y → u+w=0 ∨ s+t=0

def Listed (a v b c x y : Nat) : Prop :=
  (x=3 ∧ y=0) ∨ (x=a ∧ y=0) ∨ (x=v ∧ y=0) ∨
  (x=0 ∧ y=1) ∨ (x=1 ∧ y=b) ∨ (x=2 ∧ y=c)

theorem generated_atom_listed {a v b c : Nat} {gap : Gap}
    (hmem : ∀ x y, G a v b c x y ↔ ¬gap x y) {x y : Nat}
    (h : G a v b c x y) (ha : Atom gap x y) : Listed a v b c x y := by
  induction h with
  | zero => have h := ha.2.1; omega
  | three => simp [Listed]
  | a1 => simp [Listed]
  | a2 => simp [Listed]
  | unit => simp [Listed]
  | mixed1 => simp [Listed]
  | mixed2 => simp [Listed]
  | @add x y u w hg hg' ih ih' =>
    have t := ha.2.2 x y u w ((hmem x y).mp hg) ((hmem u w).mp hg') rfl rfl
    rcases t with h0 | h0
    · have e1 : x=0 := by omega
      have e2 : y=0 := by omega
      subst x; subst y
      simp only [Nat.zero_add] at ha ⊢
      exact ih' ha
    · have e1 : u=0 := by omega
      have e2 : w=0 := by omega
      subst u; subst w
      simp only [Nat.add_zero] at ha ⊢
      exact ih ha

theorem A_atoms (b : Nat) (hb : 1≤b) (x y : Nat) :
    Atom (A b) x y ↔ Listed 4 5 b (2*b-1) x y := by
  constructor
  · intro h
    exact generated_atom_listed (A_generated b hb) ((A_generated b hb x y).mpr h.1) h
  · intro hl
    simp [Listed] at hl
    refine ⟨?_,?_,?_⟩
    · simp [A]; omega
    · omega
    · intro u w s t hu hs hx hy
      simp [A] at hu hs
      omega

theorem C_atoms (c : Nat) (hc : 1≤c) (x y : Nat) :
    Atom (C c) x y ↔ Listed 7 5 (2*c-1) c x y := by
  constructor
  · intro h
    exact generated_atom_listed (C_generated c hc) ((C_generated c hc x y).mpr h.1) h
  · intro hl
    simp [Listed] at hl
    refine ⟨?_,?_,?_⟩
    · simp [C]; omega
    · omega
    · intro u w s t hu hs hx hy
      simp [C] at hu hs
      omega

theorem B_atoms (a v : Nat) (ha : 1≤a) (hv : 1≤v)
    (h1 : v<2*a) (h2 : a≤2*v) (x y : Nat) :
    Atom (B a v) x y ↔ Listed (3*a+1) (3*v+2) 1 1 x y := by
  constructor
  · intro h
    have m := B_generated a v ha hv (by omega) (by omega)
    exact generated_atom_listed m ((m x y).mpr h.1) h
  · intro hl
    simp [Listed] at hl
    refine ⟨?_,?_,?_⟩
    · simp [B]; omega
    · omega
    · intro u w s t hu hs hx hy
      simp [B] at hu hs
      omega

#print axioms A_generated
#print axioms C_generated
#print axioms B_generated
#print axioms generated_atom_listed
#print axioms A_atoms
#print axioms C_atoms
#print axioms B_atoms

#print axioms pf_from_pair
#print axioms A_closed
#print axioms A_max
#print axioms A_pair
#print axioms A_pf
#print axioms C_closed
#print axioms C_max
#print axioms C_pair
#print axioms C_pf
#print axioms B_closed
#print axioms B1_max
#print axioms B1_pair
#print axioms B1_pf
#print axioms B2_max
#print axioms B2_pair
#print axioms B2_pf
#print axioms apery_pseudo_params
end PlanarGNS103
