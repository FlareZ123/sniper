import Std

namespace JetChordal

-- A finite induced cycle of length at least four, indexed by a natural prefix.
def Consecutive (n i j : Nat) : Prop :=
  i + 1 = j ∨ j + 1 = i ∨ (i = 0 ∧ j + 1 = n) ∨ (j = 0 ∧ i + 1 = n)

def Hole {V : Type} (E : V → V → Prop) : Prop :=
  ∃ (n : Nat) (f : Nat → V), 4 ≤ n ∧
    (∀ i j, i < n → j < n → f i = f j → i = j) ∧
    (∀ i j, i < n → j < n → i ≠ j → (E (f i) (f j) ↔ Consecutive n i j))

def CoChordal {V : Type} (E : V → V → Prop) : Prop := ¬ Hole (fun a b => ¬ E a b)

def Jet {V : Type} (E : V → V → Prop) (s : Nat) : (V × Fin (s+1)) → (V × Fin (s+1)) → Prop :=
  fun a b => E a.1 b.1 ∧ a.2.val + b.2.val ≤ s

def Multipartite {V : Type} (E : V → V → Prop) : Prop :=
  ∀ a b c, ¬ E a b → ¬ E b c → ¬ E a c

def DiamAtMostTwo {V : Type} (E : V → V → Prop) : Prop :=
  ∀ a b, a ≠ b → ¬ E a b → ∃ d, E a d ∧ E b d

def TwoK2 {V : Type} (E : V → V → Prop) : Prop :=
  ∃ a b c d, E a b ∧ E c d ∧ ¬ E a c ∧ ¬ E a d ∧ ¬ E b c ∧ ¬ E b d

-- Two disjoint edges with no crossing edges have a C4 in the complement.
theorem noTwoK2 {V : Type} {E : V → V → Prop}
    (sym : ∀ a b, E a b → E b a) (irr : ∀ a, ¬ E a a) (hc : CoChordal E) : ¬ TwoK2 E := by
  rintro ⟨a,b,c,d,hab,hcd,hac,had,hbc,hbd⟩
  have ab : a ≠ b := fun h => irr b (h ▸ hab)
  have cd : c ≠ d := fun h => irr d (h ▸ hcd)
  have ac : a ≠ c := fun h => hbc (h ▸ sym a b hab)
  have ad : a ≠ d := fun h => hbd (h ▸ sym a b hab)
  have bc : b ≠ c := fun h => hac (h ▸ hab)
  have bd : b ≠ d := fun h => had (h ▸ hab)
  have nba : E b a := sym a b hab
  have ndc : E d c := sym c d hcd
  have nca : ¬ E c a := fun h => hac (sym c a h)
  have nda : ¬ E d a := fun h => had (sym d a h)
  have ncb : ¬ E c b := fun h => hbc (sym c b h)
  have ndb : ¬ E d b := fun h => hbd (sym d b h)
  let f : Nat → V := fun i => match i with | 0 => a | 1 => c | 2 => b | _ => d
  apply hc
  refine ⟨4,f,by decide,?_,?_⟩
  · intro i j hi hj heq
    have hi' : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by omega
    have hj' : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 := by omega
    rcases hi' with rfl|rfl|rfl|rfl <;> rcases hj' with rfl|rfl|rfl|rfl <;> simp [f] at heq ⊢ <;> first | contradiction | exact False.elim (ab heq.symm) | exact False.elim (cd heq.symm) | exact False.elim (ac heq.symm) | exact False.elim (ad heq.symm) | exact False.elim (bc heq.symm) | exact False.elim (bd heq.symm)
  · intro i j hi hj hne
    have hi' : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by omega
    have hj' : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 := by omega
    rcases hi' with rfl|rfl|rfl|rfl <;> rcases hj' with rfl|rfl|rfl|rfl <;> simp_all [f, Consecutive]

theorem jet_sym {V : Type} {E : V → V → Prop} (sym : ∀ a b, E a b → E b a) (s : Nat) :
    ∀ a b, Jet E s a b → Jet E s b a := by
  intro a b h
  exact ⟨sym a.1 b.1 h.1, by have := h.2; omega⟩

theorem jet_irr {V : Type} {E : V → V → Prop} (irr : ∀ a, ¬ E a a) (s : Nat) :
    ∀ a, ¬ Jet E s a a := fun a h => irr a.1 h.1

-- The necessity direction needs only the exclusion of induced 2K2 in order s>=2.
theorem multipartite_of_noTwoK2 {V : Type} {E : V → V → Prop}
    (sym : ∀ a b, E a b → E b a) (_irr : ∀ a, ¬ E a a)
    (diam : DiamAtMostTwo E) (s : Nat) (hs : 2 ≤ s)
    (h : ¬ TwoK2 (Jet E s)) : Multipartite E := by
  intro a b c hab hbc hac
  have ab : a ≠ b := fun he => hbc (he ▸ hac)
  obtain ⟨d,had,hbd⟩ := diam a b ab hab
  have hba : ¬ E b a := fun e => hab (sym b a e)
  have hcb : ¬ E c b := fun e => hbc (sym c b e)
  let z : Fin (s+1) := ⟨0,by omega⟩
  let o : Fin (s+1) := ⟨1,by omega⟩
  let t : Fin (s+1) := ⟨s,by omega⟩
  apply h
  by_cases hdc : E d c
  · -- Paw: the edges a_1 c_1 and b_0 d_s survive; no crossing edges survive.
    refine ⟨(a,o),(c,o),(b,z),(d,t),?_,?_,?_,?_,?_,?_⟩
    · exact ⟨hac,by simpa [o] using hs⟩
    · exact ⟨hbd,by simp [z,t]⟩
    · exact fun e => hab e.1
    · intro e; have he := e.2; change 1+s ≤ s at he; omega
    · exact fun e => hcb e.1
    · intro e; have he := e.2; change 1+s ≤ s at he; omega
  · -- Induced P4: b_0 d_s and a_s c_0.
    refine ⟨(b,z),(d,t),(a,t),(c,z),?_,?_,?_,?_,?_,?_⟩
    · exact ⟨hbd,by simp [z,t]⟩
    · exact ⟨hac,by simp [z,t]⟩
    · exact fun e => hba e.1
    · exact fun e => hbc e.1
    · intro e; have he := e.2; change s+s ≤ s at he; omega
    · exact fun e => hdc e.1

-- Every nonempty finite prefix has an index of minimum natural value.
theorem exists_min_prefix (g : Nat → Nat) (n : Nat) (hn : 0 < n) :
    ∃ i, i < n ∧ ∀ j, j < n → g i ≤ g j := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h0 : n = 0
    · subst n
      refine ⟨0, by omega, ?_⟩
      intro j hj
      have : j = 0 := by omega
      subst j
      exact Nat.le_refl _
    · obtain ⟨i,hi,hm⟩ := ih (by omega)
      by_cases hg : g n ≤ g i
      · refine ⟨n,by omega,?_⟩
        intro j hj
        by_cases e : j = n
        · simp [e]
        · exact Nat.le_trans hg (hm j (by omega))
      · refine ⟨i,by omega,?_⟩
        intro j hj
        by_cases e : j = n
        · subst j; omega
        · exact hm j (by omega)

-- A cyclic index in a hole has two distinct nonconsecutive neighbors.
theorem cycle_neighbors (n i : Nat) (hn : 4 ≤ n) (hi : i < n) :
    ∃ j k, j < n ∧ k < n ∧ i ≠ j ∧ i ≠ k ∧ j ≠ k ∧
      Consecutive n i j ∧ Consecutive n i k ∧ ¬ Consecutive n j k := by
  by_cases hz : i = 0
  · subst i
    refine ⟨1,n-1,by omega,by omega,by omega,by omega,by omega,?_,?_,?_⟩ <;> simp [Consecutive] <;> omega
  · by_cases hl : i+1 = n
    · refine ⟨i-1,0,by omega,by omega,by omega,by omega,by omega,?_,?_,?_⟩ <;> simp [Consecutive] <;> omega
    · refine ⟨i-1,i+1,by omega,by omega,by omega,by omega,by omega,?_,?_,?_⟩ <;> simp [Consecutive] <;> omega

-- Increasing jet level is a perfect elimination order for the complement.
-- This local statement says that both later complement neighbors are adjacent.
theorem later_neighbors {V : Type} {E : V → V → Prop}
    (sym : ∀ a b, E a b → E b a) (mp : Multipartite E) (s : Nat)
    (x y z : V × Fin (s+1)) (hxy : x.2.val ≤ y.2.val) (hxz : x.2.val ≤ z.2.val)
    (hy : ¬ Jet E s x y) (hz : ¬ Jet E s x z) : ¬ Jet E s y z := by
  intro hyz
  have ay : E x.1 y.1 → s < x.2.val+y.2.val := by
    intro h; exact Nat.lt_of_not_ge (fun hn => hy ⟨h,hn⟩)
  have az : E x.1 z.1 → s < x.2.val+z.2.val := by
    intro h; exact Nat.lt_of_not_ge (fun hn => hz ⟨h,hn⟩)
  have ny : ¬ E x.1 y.1 := by
    intro h; have := ay h; have := hyz.2; omega
  have nz : ¬ E x.1 z.1 := by
    intro h; have := az h; have := hyz.2; omega
  have nyx : ¬ E y.1 x.1 := fun h => ny (sym y.1 x.1 h)
  exact mp y.1 x.1 z.1 nyx nz hyz.1

theorem multipartite_all_jets {V : Type} {E : V → V → Prop}
    (sym : ∀ a b, E a b → E b a) (mp : Multipartite E) (s : Nat) : CoChordal (Jet E s) := by
  rintro ⟨n,f,hn,hinj,hedge⟩
  obtain ⟨i,hi,hmin⟩ := exists_min_prefix (fun i => (f i).2.val) n (by omega)
  obtain ⟨j,k,hj,hk,hij,hik,hjk,hcij,hcik,hncjk⟩ := cycle_neighbors n i hn hi
  have h1 := (hedge i j hi hj hij).2 hcij
  have h2 := (hedge i k hi hk hik).2 hcik
  have h3 := later_neighbors sym mp s (f i) (f j) (f k) (hmin j hj) (hmin k hk) h1 h2
  exact hncjk ((hedge j k hj hk hjk).1 h3)

-- Exact main theorem: for diameter at most two, order two alone suffices.
theorem diameter_two_classification {V : Type} {E : V → V → Prop}
    (sym : ∀ a b, E a b → E b a) (irr : ∀ a, ¬ E a a) (diam : DiamAtMostTwo E) :
    (∀ s, CoChordal (Jet E s)) ↔ Multipartite E := by
  constructor
  · intro h
    exact multipartite_of_noTwoK2 sym irr diam 2 (by decide) (noTwoK2 (jet_sym sym 2) (jet_irr irr 2) (h 2))
  · exact multipartite_all_jets sym

theorem single_order_classification {V : Type} {E : V → V → Prop}
    (sym : ∀ a b, E a b → E b a) (irr : ∀ a, ¬ E a a) (diam : DiamAtMostTwo E)
    (s : Nat) (hs : 2 ≤ s) : CoChordal (Jet E s) ↔ Multipartite E := by
  constructor
  · intro h
    exact multipartite_of_noTwoK2 sym irr diam s hs (noTwoK2 (jet_sym sym s) (jet_irr irr s) h)
  · intro mp; exact multipartite_all_jets sym mp s

-- A negative answer to arbitrary delayed failure (all n>=2).
theorem no_delayed_failure {V : Type} {E : V → V → Prop}
    (sym : ∀ a b, E a b → E b a) (irr : ∀ a, ¬ E a a) (diam : DiamAtMostTwo E)
    (n : Nat) (hn : 2 ≤ n) (h : ∀ i, 1 ≤ i → i ≤ n → CoChordal (Jet E i)) :
    CoChordal (Jet E (n+1)) := by
  have mp := (single_order_classification sym irr diam 2 (by decide)).1 (h 2 (by decide) hn)
  exact multipartite_all_jets sym mp (n+1)

-- An arbitrary rank with clique later-neighborhoods certifies co-chordality.
theorem coChordal_of_rank {V : Type} {E : V → V → Prop} (r : V → Nat)
    (h : ∀ x y z, r x ≤ r y → r x ≤ r z → ¬ E x y → ¬ E x z → ¬ E y z) : CoChordal E := by
  rintro ⟨n,f,hn,hinj,hedge⟩
  obtain ⟨i,hi,hmin⟩ := exists_min_prefix (fun i => r (f i)) n (by omega)
  obtain ⟨j,k,hj,hk,hij,hik,hjk,hcij,hcik,hncjk⟩ := cycle_neighbors n i hn hi
  have h1 := (hedge i j hi hj hij).2 hcij
  have h2 := (hedge i k hi hk hik).2 hcik
  have h3 := h (f i) (f j) (f k) (hmin j hj) (hmin k hk) h1 h2
  exact hncjk ((hedge j k hj hk hjk).1 h3)

-- Paw: triangle 0,1,3 with pendant 2 adjacent only to 3.
def Paw (a b : Fin 4) : Prop :=
  (a.val = 3 ∧ b.val ≠ 3) ∨ (b.val = 3 ∧ a.val ≠ 3) ∨
  (a.val = 0 ∧ b.val = 1) ∨ (a.val = 1 ∧ b.val = 0)

instance (a b : Fin 4) : Decidable (Paw a b) := inferInstanceAs (Decidable (_ ∨ _ ∨ _ ∨ _))
instance {V : Type} {E : V → V → Prop} [DecidableRel E] (s : Nat)
    (a b : V × Fin (s+1)) : Decidable (Jet E s a b) := inferInstanceAs (Decidable (_ ∧ _))

def pawBaseRank (a : Fin 4) : Nat := if a.val = 3 then 0 else a.val + 1

def pawRank (a : Fin 4 × Fin 2) : Nat := if a.2.val = 0 then pawBaseRank a.1 else 4

theorem paw_symmetric : ∀ a b, Paw a b → Paw b a := by decide

theorem paw_irreflexive : ∀ a, ¬ Paw a a := by decide

theorem paw_diameter_two : DiamAtMostTwo Paw := by
  unfold DiamAtMostTwo
  decide

theorem paw_has_nonedge : ∃ a b : Fin 4, a ≠ b ∧ ¬ Paw a b := by decide

theorem paw_not_multipartite : ¬ Multipartite Paw := by
  unfold Multipartite
  decide

theorem paw_zero : CoChordal Paw := by
  apply coChordal_of_rank pawBaseRank
  decide

theorem paw_first : CoChordal (Jet Paw 1) := by
  apply coChordal_of_rank pawRank
  have cert : ∀ (a : Fin 4) (i : Fin 2) (b : Fin 4) (j : Fin 2) (c : Fin 4) (k : Fin 2),
      pawRank (a,i) ≤ pawRank (b,j) → pawRank (a,i) ≤ pawRank (c,k) →
      ¬ Jet Paw 1 (a,i) (b,j) → ¬ Jet Paw 1 (a,i) (c,k) → ¬ Jet Paw 1 (b,j) (c,k) := by decide
  intro x y z
  exact cert x.1 x.2 y.1 y.2 z.1 z.2

theorem paw_second : ¬ CoChordal (Jet Paw 2) := by
  intro h
  exact paw_not_multipartite ((single_order_classification paw_symmetric paw_irreflexive paw_diameter_two 2 (by decide)).1 h)

-- Exact answer to Problem 6.2, including the single positive n which works.
theorem exact_delay_classification (n : Nat) (hn : 1 ≤ n) :
    (∃ (V : Type) (E : V → V → Prop),
      (∀ a b, E a b → E b a) ∧ (∀ a, ¬ E a a) ∧
      DiamAtMostTwo E ∧ (∃ a b, a ≠ b ∧ ¬ E a b) ∧ CoChordal E ∧
      (∀ i, 1 ≤ i → i ≤ n → CoChordal (Jet E i)) ∧ ¬ CoChordal (Jet E (n+1))) ↔ n = 1 := by
  constructor
  · rintro ⟨V,E,sym,irr,diam,_,_,h,hfail⟩
    by_cases h2 : 2 ≤ n
    · exact False.elim (hfail (no_delayed_failure sym irr diam n h2 h))
    · omega
  · intro he
    subst n
    refine ⟨Fin 4,Paw,paw_symmetric,paw_irreflexive,paw_diameter_two,paw_has_nonedge,paw_zero,?_,paw_second⟩
    intro i hi hj
    have : i = 1 := by omega
    subst i
    exact paw_first

#print axioms diameter_two_classification
#print axioms single_order_classification
#print axioms no_delayed_failure
#print axioms paw_first
#print axioms exact_delay_classification
end JetChordal
