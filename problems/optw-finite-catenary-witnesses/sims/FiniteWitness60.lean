import Std

namespace FiniteWitness60

inductive Path {X : Type} (R : X → X → Prop) : X → X → Prop where
  | refl (a : X) : Path R a a
  | step {a b c : X} : R a b → Path R b c → Path R a c

namespace Path
variable {X : Type} {R S : X → X → Prop}

theorem append {a b c : X} (p : Path R a b) (q : Path R b c) : Path R a c := by
  induction p with
  | refl _ => exact q
  | step e _ ih => exact .step e (ih q)

theorem map {Y : Type} (f : X → Y) {T : Y → Y → Prop}
    (H : ∀ a b, R a b → T (f a) (f b)) {a b : X} (p : Path R a b) : Path T (f a) (f b) := by
  induction p with
  | refl a => exact .refl _
  | @step a b c e _ ih => exact .step (H a b e) ih

theorem invariant {Y : Type} (f : X → Y) (H : ∀ a b, R a b → f a = f b)
    {a b : X} (p : Path R a b) : f a = f b := by
  induction p with
  | refl a => rfl
  | step e _ ih => exact (H _ _ e).trans ih

theorem reverse (sym : ∀ a b, R a b → R b a) {a b : X} (p : Path R a b) : Path R b a := by
  induction p with
  | refl a => exact .refl _
  | step e _ ih => exact ih.append (.step (sym _ _ e) (.refl _))
end Path

def Joinable {X : Type} (R : X → X → Prop) (a b : X) : Prop :=
  ∃ c, Path R a c ∧ Path R b c

def Normal {X : Type} (R : X → X → Prop) (a : X) : Prop := ¬ ∃ b, R a b

/-- Each reduction strictly decreases a rank; a multi-step reduction does not increase it. -/
theorem rank_nonincrease {X : Type} {R : X → X → Prop} (rank : X → Nat)
    (dec : ∀ a b, R a b → rank b < rank a) {a b : X} (p : Path R a b) : rank b <= rank a := by
  induction p with
  | refl _ => exact Nat.le_refl _
  | @step a b c e p ih => have h := dec a b e; omega

/-- Newman lemma for an actual decreasing rank, not a bounded finite search.
    Graded lex has a natural rank on a fixed-dimensional exponent lattice:
    the number of smaller vectors, which is finite. -/
theorem newman {X : Type} (R : X → X → Prop) (rank : X → Nat)
    (dec : ∀ a b, R a b → rank b < rank a)
    (localJoin : ∀ a b c, R a b → R a c → Joinable R b c) :
    ∀ a b c, Path R a b → Path R a c → Joinable R b c := by
  have aux : ∀ n : Nat, ∀ a b c, rank a = n → Path R a b → Path R a c → Joinable R b c := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro a b c hn p q
      cases p with
      | refl => exact ⟨c,q,.refl _⟩
      | @step _ b' _ e p =>
        cases q with
        | refl => exact ⟨b,.refl _,.step e p⟩
        | @step _ c' _ f q =>
          obtain ⟨z,pz,qz⟩ := localJoin a b' c' e f
          have hb := dec a b' e
          have hc := dec a c' f
          have hz := rank_nonincrease rank dec pz
          obtain ⟨u,pu,zu⟩ := ih (rank b') (by omega) b' b z rfl p pz
          obtain ⟨v,qv,zv⟩ := ih (rank c') (by omega) c' c z rfl q qz
          obtain ⟨w,uw,vw⟩ := ih (rank z) (by omega) z u v rfl zu zv
          exact ⟨w,pu.append uw,qv.append vw⟩
  intro a b c p q
  exact aux (rank a) a b c rfl p q

theorem normalReach {X : Type} (R : X → X → Prop) (rank : X → Nat)
    (dec : ∀ a b, R a b → rank b < rank a) : ∀ a, ∃ b, Path R a b ∧ Normal R b := by
  have aux : ∀ n : Nat, ∀ a, rank a = n → ∃ b, Path R a b ∧ Normal R b := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro a hn
      by_cases h : Normal R a
      · exact ⟨a,.refl _,h⟩
      · have hb : ∃ b, R a b := by
          exact Classical.byContradiction h
        obtain ⟨b,e⟩ := hb
        have hd := dec a b e
        obtain ⟨c,p,hc⟩ := ih (rank b) (by omega) b rfl
        exact ⟨c,.step e p,hc⟩
  intro a
  exact aux (rank a) a rfl

theorem normalPath_eq {X : Type} {R : X → X → Prop} {a b : X}
    (h : Normal R a) (p : Path R a b) : a = b := by
  cases p with
  | refl => rfl
  | @step _ c _ e p => exact False.elim (h ⟨c,e⟩)

theorem uniqueNormal {X : Type} (R : X → X → Prop) (rank : X → Nat)
    (dec : ∀ a b, R a b → rank b < rank a)
    (localJoin : ∀ a b c, R a b → R a c → Joinable R b c)
    {a b c : X} (p : Path R a b) (q : Path R a c) (hb : Normal R b) (hc : Normal R c) : b = c := by
  obtain ⟨d,pd,qd⟩ := newman R rank dec localJoin a b c p q
  exact (normalPath_eq hb pd).trans (normalPath_eq hc qd).symm

/-- Undirected reachability for the reversible presentation. -/
def Sym {X : Type} (R : X → X → Prop) (a b : X) : Prop := R a b ∨ R b a

theorem nfCharacterization {X : Type} (R : X → X → Prop) (rank : X → Nat)
    (dec : ∀ a b, R a b → rank b < rank a)
    (localJoin : ∀ a b c, R a b → R a c → Joinable R b c)
    (nf : X → X) (reach : ∀ a, Path R a (nf a)) (term : ∀ a, Normal R (nf a))
    (a b : X) : Path (Sym R) a b ↔ nf a = nf b := by
  constructor
  · intro p
    apply p.invariant nf
    intro x y he
    cases he with
    | inl e => exact uniqueNormal R rank dec localJoin (reach x) (.step e (reach y)) (term x) (term y)
    | inr e => exact (uniqueNormal R rank dec localJoin (reach y) (.step e (reach x)) (term y) (term x)).symm
  · intro h
    have p : Path (Sym R) a (nf a) := Path.map (R := R) (T := Sym R) id (fun x y e => Or.inl e) (reach a)
    have q : Path (Sym R) b (nf b) := Path.map (R := R) (T := Sym R) id (fun x y e => Or.inl e) (reach b)
    rw [h] at p
    exact p.append (q.reverse (fun _ _ h => h.symm))

/-- Critical overlap identity in the exact exponent lattice. -/
abbrev Vec (r : Nat) := Fin r → Nat

def VLe {r : Nat} (a b : Vec r) : Prop := ∀ i, a i <= b i

def VAdd {r : Nat} (a b : Vec r) : Vec r := fun i => a i+b i

def VSub {r : Nat} (a b : Vec r) : Vec r := fun i => a i-b i

def VJoin {r : Nat} (a b : Vec r) : Vec r := fun i => max (a i) (b i)

theorem critical_overlap {r : Nat} (a b x u v : Vec r) (ha : VLe a x) (hb : VLe b x) :
    let m := VJoin a b
    let c := VSub x m
    VAdd m c = x ∧
      VAdd (VSub x a) u = VAdd (VAdd (VSub m a) u) c ∧
      VAdd (VSub x b) v = VAdd (VAdd (VSub m b) v) c := by
  dsimp
  refine ⟨?_,?_,?_⟩
  all_goals
    funext i
    have h1 := ha i
    have h2 := hb i
    simp only [VAdd,VSub,VJoin]
    omega

/-- Reducible-set difference detects failure of threshold connectivity.
    Small normal form identifies each threshold component; big normal form
    identifies the whole factorization fiber. Its normal forms must also be
    small normal forms (e.g. since a smaller threshold uses fewer moves). -/
theorem differenceDetects {X G : Type} (degree : X → G) (small big : X → X)
    (a : X) (smallDeg : ∀ x, degree (small x) = degree x)
    (bigDeg : ∀ x, degree (big x) = degree x)
    (smallIdem : ∀ x, small (small x) = small x)
    (bigFiber : ∀ x y, degree x = degree y → big x = big y)
    (bigSmall : ∀ x, small (big x) = big x) :
    (∃ x y, degree x = degree a ∧ degree y = degree a ∧ small x ≠ small y) ↔
    (∃ u, degree u = degree a ∧ small u = u ∧ big u ≠ u) := by
  constructor
  · rintro ⟨x,y,hx,hy,hneq⟩
    have hbx := bigFiber x a hx
    have hby := bigFiber y a hy
    by_cases h : small x = big a
    · refine ⟨small y, (smallDeg y).trans hy, smallIdem y,?_⟩
      have hb := bigFiber (small y) a ((smallDeg y).trans hy)
      rw [hb]
      intro he
      exact hneq (h.trans he)
    · refine ⟨small x, (smallDeg x).trans hx, smallIdem x,?_⟩
      have hb := bigFiber (small x) a ((smallDeg x).trans hx)
      rw [hb]
      exact Ne.symm h
  · rintro ⟨u,hu,hs,hb⟩
    refine ⟨u,big a,hu,bigDeg a,?_⟩
    rw [hs,bigSmall]
    have he := bigFiber u a hu
    rw [he] at hb
    exact Ne.symm hb

end FiniteWitness60

#print axioms FiniteWitness60.newman
#print axioms FiniteWitness60.normalReach
#print axioms FiniteWitness60.uniqueNormal
#print axioms FiniteWitness60.nfCharacterization
#print axioms FiniteWitness60.critical_overlap
#print axioms FiniteWitness60.differenceDetects
