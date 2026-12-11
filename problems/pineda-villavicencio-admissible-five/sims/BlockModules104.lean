import Std

namespace BlockModules104

/-- A row-module in the induced domain T. The argument x is the splitter. -/
def IsModuleOn {V : Type} (adj : V → V → Bool) (T S : V → Prop) : Prop :=
  ∀ x, T x → ¬ S x → ∀ y z, S y → S z → adj x y = adj x z

def PrimeOn {V : Type} (adj : V → V → Bool) (T : V → Prop) : Prop :=
  ∀ S : V → Prop, (∀ x, S x → T x) →
    (∃ a b, S a ∧ S b ∧ a ≠ b) → (∃ w, T w ∧ ¬ S w) →
    ¬ IsModuleOn adj T S

/-- Each vertex has both an in-neighbor and an in-nonneighbor inside its block. -/
def NoUniform {V : Type} (adj : V → V → Bool) (T : V → Prop) : Prop :=
  ∀ v, T v → ∃ x y, T x ∧ T y ∧ x ≠ v ∧ y ≠ v ∧ adj x v ≠ adj y v

/-- Any global module meeting a prime block properly has only one block vertex. -/
theorem singleton_intersection {V : Type} (adj : V → V → Bool) (T S : V → Prop)
    (hprime : PrimeOn adj T) (hmod : IsModuleOn adj (fun _ => True) S)
    (v : V) (hvT : T v) (hvS : S v) (missing : ∃ w, T w ∧ ¬ S w) :
    ∀ x, T x → S x → x = v := by
  classical
  intro x hxT hxS
  by_cases h : x = v
  · exact h
  · have hm : IsModuleOn adj T (fun z => T z ∧ S z) := by
      intro y hyT hny a b ha hb
      exact hmod y True.intro (fun hs => hny ⟨hyT,hs⟩) a b ha.2 hb.2
    have hmiss : ∃ w, T w ∧ ¬ (T w ∧ S w) := by
      obtain ⟨w, hw, hn⟩ := missing
      exact ⟨w, hw, fun hh => hn hh.2⟩
    exact False.elim (hprime (fun z => T z ∧ S z) (fun _ hs => hs.1)
      ⟨x,v,⟨hxT,hxS⟩,⟨hvT,hvS⟩,h⟩ hmiss hm)

/-- A module cannot straddle a prime nonuniform block properly and contain
    any outside vertex with uniform adjacency from that block. -/
theorem no_partial_with_uniform {V : Type} (adj : V → V → Bool) (T S : V → Prop)
    (hprime : PrimeOn adj T) (hnu : NoUniform adj T)
    (hmod : IsModuleOn adj (fun _ => True) S)
    (v z : V) (hvT : T v) (hvS : S v) (hzS : S z)
    (missing : ∃ w, T w ∧ ¬ S w) (c : Bool)
    (unif : ∀ x, T x → adj x z = c) : False := by
  obtain ⟨x,y,hxT,hyT,hxv,hyv,hneq⟩ := hnu v hvT
  have hsing := singleton_intersection adj T S hprime hmod v hvT hvS missing
  have hx : ¬ S x := fun hs => hxv (hsing x hxT hs)
  have hy : ¬ S y := fun hs => hyv (hsing y hyT hs)
  have h1 := (hmod x True.intro hx v z hvS hzS).trans (unif x hxT)
  have h2 := (hmod y True.intro hy v z hvS hzS).trans (unif y hyT)
  exact hneq (h1.trans h2.symm)

/-- If the external designated splitter is outside a module it cannot contain
    the two vertices that the splitter distinguishes. -/
theorem no_full_with_splitter_outside {V : Type} (adj : V → V → Bool) (S : V → Prop)
    (hmod : IsModuleOn adj (fun _ => True) S) (r a b : V)
    (hr : ¬ S r) (ha : S a) (hb : S b) (hs : adj r a ≠ adj r b) : False :=
  hs (hmod r True.intro hr a b ha hb)

/-- Symmetric or directed: an excluded block distinguishing a member r from
    a uniform outside member z prevents their coexistence in a module. -/
theorem no_excluded_block {V : Type} (adj : V → V → Bool) (S : V → Prop)
    (hmod : IsModuleOn adj (fun _ => True) S) (r z a b : V)
    (hr : S r) (hz : S z) (ha : ¬ S a) (hb : ¬ S b)
    (hs : adj a r ≠ adj b r) (hu : adj a z = adj b z) : False := by
  have h1 := hmod a True.intro ha r z hr hz
  have h2 := hmod b True.intro hb r z hr hz
  exact hs (h1.trans (hu.trans h2.symm))

#print axioms singleton_intersection
#print axioms no_partial_with_uniform
#print axioms no_full_with_splitter_outside
#print axioms no_excluded_block
end BlockModules104
