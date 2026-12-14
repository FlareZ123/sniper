import Std

namespace PeripheralFour36

/- Even and Odd mean actual length-two and length-three terminals.
   A mark of the correct parity need not be an actual terminal. -/
def Contact {R M : Type} (Even Odd : R → M → Prop)
    (Edge : M → M → Prop) (x y : R) : Prop :=
  (∃ a, Even x a ∧ Odd y a) ∨
  (∃ a, Odd x a ∧ Even y a) ∨
  (∃ a b, Even x a ∧ Even y b ∧ Edge a b)

theorem no_even_no_contact {R M : Type} (Even Odd : R → M → Prop)
    (Edge : M → M → Prop) (x y : R)
    (hx : ∀ a, ¬ Even x a) (hy : ∀ a, ¬ Even y a) :
    ¬ Contact Even Odd Edge x y := by
  intro h
  rcases h with ⟨a, ha, _⟩ | ⟨a, _, ha⟩ | ⟨a,b,ha,_,_⟩
  · exact hx a ha
  · exact hy a ha
  · exact hx a ha

theorem sole_even_collision {R M : Type} (Even Odd : R → M → Prop)
    (Edge : M → M → Prop) (x y : R) (a : M)
    (hx : Even x a) (hy : Even y a)
    (uniqueX : ∀ b, Even x b → b = a)
    (uniqueY : ∀ b, Even y b → b = a)
    (parityX : ∀ b, Even x b → ¬ Odd x b)
    (parityY : ∀ b, Even y b → ¬ Odd y b)
    (noLoop : ¬ Edge a a) :
    ¬ Contact Even Odd Edge x y := by
  intro h
  rcases h with ⟨b, heb, hob⟩ | ⟨b, hob, heb⟩ | ⟨b,c,heb,hec,hbc⟩
  · have hb := uniqueX b heb
    subst b
    exact parityY a hy hob
  · have hb := uniqueY b heb
    subst b
    exact parityX a hx hob
  · have hb := uniqueX b heb
    have hc := uniqueY c hec
    subst b
    subst c
    exact noLoop hbc

def Restricted {R M : Type} (P : R → M → Prop) (C : M → Prop) : R → M → Prop :=
  fun x a => P x a ∧ C a

theorem restricted_sole_even_collision {R M : Type}
    (Even Odd : R → M → Prop) (Edge : M → M → Prop) (C : M → Prop)
    (x y : R) (a : M)
    (haC : C a) (hx : Even x a) (hy : Even y a)
    (uniqueX : ∀ b, Even x b → C b → b = a)
    (uniqueY : ∀ b, Even y b → C b → b = a)
    (parityX : ∀ b, Even x b → ¬ Odd x b)
    (parityY : ∀ b, Even y b → ¬ Odd y b)
    (noLoop : ¬ Edge a a) :
    ¬ Contact (Restricted Even C) (Restricted Odd C) Edge x y := by
  apply sole_even_collision (Restricted Even C) (Restricted Odd C) Edge x y a
  · exact ⟨hx,haC⟩
  · exact ⟨hy,haC⟩
  · intro b hb
    exact uniqueX b hb.1 hb.2
  · intro b hb
    exact uniqueY b hb.1 hb.2
  · intro b hb ho
    exact parityX b hb.1 ho.1
  · intro b hb ho
    exact parityY b hb.1 ho.1
  · exact noLoop

theorem different_even_marks {R M : Type} (Even Odd : R → M → Prop)
    (Edge : M → M → Prop) (x y : R) (a b : M)
    (hx : Even x a) (hy : Even y b)
    (uniqueX : ∀ c, Even x c → c = a)
    (uniqueY : ∀ c, Even y c → c = b)
    (parityX : ∀ c, Even x c → ¬ Odd x c)
    (parityY : ∀ c, Even y c → ¬ Odd y c)
    (noLoop : ∀ c, ¬ Edge c c)
    (h : Contact Even Odd Edge x y) : a ≠ b := by
  intro hab
  subst b
  exact sole_even_collision Even Odd Edge x y a hx hy uniqueX uniqueY
    parityX parityY (noLoop a) h

theorem marked_edge_forced {R M : Type} (Even Odd : R → M → Prop)
    (Edge : M → M → Prop) (x y : R) (a b : M)
    (uniqueX : ∀ c, Even x c → c = a)
    (uniqueY : ∀ c, Even y c → c = b)
    (notOddY : ¬ Odd y a) (notOddX : ¬ Odd x b)
    (h : Contact Even Odd Edge x y) : Edge a b := by
  rcases h with ⟨c, hc, ho⟩ | ⟨c, ho, hc⟩ | ⟨c,d,hc,hd,hcd⟩
  · have he := uniqueX c hc
    subst c
    exact False.elim (notOddY ho)
  · have he := uniqueY c hc
    subst c
    exact False.elim (notOddX ho)
  · have hc' := uniqueX c hc
    have hd' := uniqueY d hd
    subst c
    subst d
    exact hcd

theorem no_even_forces_shared {R M : Type} (Even Odd : R → M → Prop)
    (Edge : M → M → Prop) (x y : R) (a : M)
    (hx : ∀ b, ¬ Even x b)
    (uniqueY : ∀ b, Even y b → b = a)
    (h : Contact Even Odd Edge x y) : Odd x a := by
  rcases h with ⟨b,hb,_⟩ | ⟨b,hob,heb⟩ | ⟨b,c,hb,_,_⟩
  · exact False.elim (hx b hb)
  · have hb := uniqueY b heb
    subst b
    exact hob
  · exact False.elim (hx b hb)

theorem normal_count_positive (E N D : Nat) (positive : 0 < E)
    (doublePayment : 1 ≤ D → N+D ≤ E+2)
    (cliquePayment : D=0 → 3 ≤ N → N*(N-2) ≤ E) :
    N ≤ E+1 := by
  by_cases hd : D=0
  · by_cases hn : 3 ≤ N
    · have hp := cliquePayment hd hn
      have hfactor : 1 ≤ N-2 := by omega
      have hmul := Nat.mul_le_mul_left N hfactor
      simp only [Nat.mul_one] at hmul
      omega
    · omega
  · have hd' : 1 ≤ D := by omega
    have hp := doublePayment hd'
    omega

theorem rank_one_anchor_count (N v q E : Nat)
    (distinctMarks : N+2 ≤ v)
    (groupCost : v ≤ q+2)
    (includedCost : q ≤ E) : N ≤ E := by omega

theorem attachment_four (U rank r0 w0 N E : Nat)
    (allocation : r0+U ≤ rank+w0+N)
    (anchorBound : w0+N ≤ r0+E+4) :
    U ≤ rank+E+4 := by omega

theorem far_bound_four (f rb rho S U p beta rm E : Nat)
    (payment : f+p+beta+rm+rb ≤ rho+S)
    (discarded : S ≤ U+p)
    (incidence : U ≤ beta+rm+E+4) :
    f+rb ≤ rho+E+4 := by omega

theorem exact_excess_four (f rho S U p beta rm E J : Nat)
    (payment : f+p+beta+rm ≤ rho+S)
    (discarded : S ≤ U+p)
    (incidence : U ≤ beta+rm+E+4)
    (negative : rho+J+E ≤ f)
    (lowerExclusion : 4 ≤ J) :
    J=4 ∧ f=rho+E+4 ∧ S=U+p ∧ U=beta+rm+E+4 ∧
      f+p+beta+rm=rho+S := by omega

/- Literal sharp abstract contact model. Marks 0,1,2,3 mean a,b,c,d.
   Representatives 0,1,2,3,4 mean r0,r1,s,t0,t1.
   Only cross-piece contacts are asserted, not a C6-saturated graph. -/
def exampleEven (r : Fin 5) (m : Fin 4) : Prop :=
  (r.val=0 ∧ m.val=1) ∨
  (r.val=1 ∧ m.val=2) ∨
  (r.val=2 ∧ m.val=0) ∨
  (r.val=3 ∧ (m.val=1 ∨ m.val=2)) ∨
  (r.val=4 ∧ m.val=3)

def exampleOdd (r : Fin 5) (m : Fin 4) : Prop :=
  (r.val=0 ∧ m.val=2) ∨
  (r.val=1 ∧ (m.val=0 ∨ m.val=1)) ∨
  (r.val=3 ∧ m.val=3) ∨
  (r.val=4 ∧ (m.val=0 ∨ m.val=1 ∨ m.val=2))

def exampleEdge (a b : Fin 4) : Prop :=
  (a.val=0 ∧ b.val=1) ∨ (a.val=1 ∧ b.val=0)

def examplePiece (r : Fin 5) : Nat :=
  if r.val<2 then 0 else if r.val=2 then 1 else 2

def exampleGroup (m : Fin 4) : Nat :=
  if m.val<2 then 0 else m.val-1

instance (r : Fin 5) (m : Fin 4) : Decidable (exampleEven r m) :=
  inferInstanceAs (Decidable ((r.val=0 ∧ m.val=1) ∨
  (r.val=1 ∧ m.val=2) ∨ (r.val=2 ∧ m.val=0) ∨
  (r.val=3 ∧ (m.val=1 ∨ m.val=2)) ∨ (r.val=4 ∧ m.val=3)))

instance (r : Fin 5) (m : Fin 4) : Decidable (exampleOdd r m) :=
  inferInstanceAs (Decidable ((r.val=0 ∧ m.val=2) ∨
  (r.val=1 ∧ (m.val=0 ∨ m.val=1)) ∨ (r.val=3 ∧ m.val=3) ∨
  (r.val=4 ∧ (m.val=0 ∨ m.val=1 ∨ m.val=2))))

instance (a b : Fin 4) : Decidable (exampleEdge a b) :=
  inferInstanceAs (Decidable ((a.val=0 ∧ b.val=1) ∨ (a.val=1 ∧ b.val=0)))

instance (r s : Fin 5) : Decidable (Contact exampleEven exampleOdd exampleEdge r s) :=
  inferInstanceAs (Decidable (
    (∃ a, exampleEven r a ∧ exampleOdd s a) ∨
    (∃ a, exampleOdd r a ∧ exampleEven s a) ∨
    (∃ a b, exampleEven r a ∧ exampleEven s b ∧ exampleEdge a b)))

theorem example_parities_disjoint :
    ∀ r m, exampleEven r m → ¬ exampleOdd r m := by decide

theorem example_no_loops : ∀ a, ¬ exampleEdge a a := by decide

theorem example_group_unique_even : ∀ r a b,
    exampleEven r a → exampleEven r b → exampleGroup a=exampleGroup b → a=b := by decide

theorem example_every_rep_has_even : ∀ r, ∃ a, exampleEven r a := by decide

theorem example_all_cross_contacts : ∀ r s,
    examplePiece r ≠ examplePiece s → Contact exampleEven exampleOdd exampleEdge r s := by decide

theorem example_exceptional_old_signature :
    ∀ a : Fin 4, a.val<3 → ¬ exampleEven (4 : Fin 5) a := by decide

end PeripheralFour36

#print axioms PeripheralFour36.no_even_no_contact
#print axioms PeripheralFour36.sole_even_collision
#print axioms PeripheralFour36.restricted_sole_even_collision
#print axioms PeripheralFour36.different_even_marks
#print axioms PeripheralFour36.marked_edge_forced
#print axioms PeripheralFour36.no_even_forces_shared
#print axioms PeripheralFour36.normal_count_positive
#print axioms PeripheralFour36.rank_one_anchor_count
#print axioms PeripheralFour36.attachment_four
#print axioms PeripheralFour36.far_bound_four
#print axioms PeripheralFour36.exact_excess_four
#print axioms PeripheralFour36.example_parities_disjoint
#print axioms PeripheralFour36.example_no_loops
#print axioms PeripheralFour36.example_group_unique_even
#print axioms PeripheralFour36.example_every_rep_has_even
#print axioms PeripheralFour36.example_all_cross_contacts
#print axioms PeripheralFour36.example_exceptional_old_signature


namespace PeripheralThreeTransfer36

/- Final arithmetic transfer, separated from graph/terminal hypotheses.
   cost is E_in, the sum of full marked-group costs included by selected
   far-containing L-bipartite connectors, rather than global E_M. -/
theorem selected_far_bound (f rb rho S U p beta rm cost penalty : Nat)
    (rankPayment : f+p+beta+rm+rb+penalty ≤ rho+S)
    (discarded : S ≤ U+p)
    (incidence : U ≤ beta+rm+cost+3+penalty) :
    f+rb ≤ rho+cost+3 := by omega

theorem mixed_negative_remainder (fL fNonL rb rho cost E J : Nat)
    (selected : fL+rb ≤ rho+cost+3)
    (negative : rho+J+E ≤ fL+fNonL)
    (localCost : cost ≤ E) :
    J+(E-cost)+rb ≤ fNonL+3 := by omega

theorem empty_selection_remainder (fNonL rb rho E J : Nat)
    (rankBound : rb ≤ rho)
    (negative : rho+J+E ≤ fNonL) :
    J+E+rb ≤ fNonL := by omega

theorem all_l_bipartite_exclusion (f rho cost E J : Nat)
    (selected : f ≤ rho+cost+3)
    (localCost : cost ≤ E)
    (priorExcess : 4 ≤ J) :
    ¬ (rho+J+E ≤ f) := by omega

/- These are the only abstract additive-four equality branches remaining
   when all included marked costs are zero, after the anchor reductions. -/
theorem zero_cost_equality_cases (U beta r0 N e : Nat)
    (equality : U=beta+4)
    (allocation : r0+U ≤ beta+2+N+e)
    (normals : N ≤ 2) (exceptional : e ≤ 1)
    (excluded : ¬ (r0=0 ∧ N=2 ∧ e=1)) :
    (r0=0 ∧ N=2 ∧ e=0) ∨
    (r0=0 ∧ N=1 ∧ e=1) ∨
    (r0=1 ∧ N=2 ∧ e=1) := by omega

theorem equality_erased_by_extra_rank (U beta r0 N e : Nat)
    (allocation : r0+U+1 ≤ beta+2+N+e)
    (normals : N ≤ 2) (exceptional : e ≤ 1)
    (excluded : ¬ (r0=0 ∧ N=2 ∧ e=1)) :
    U ≤ beta+3 := by omega

theorem charged_group_rank_payment (t rankAdded localRank : Nat)
    (positive : 1 ≤ t)
    (attachments : localRank+2*t ≤ rankAdded+1) :
    localRank+t ≤ rankAdded := by omega

end PeripheralThreeTransfer36

#print axioms PeripheralThreeTransfer36.selected_far_bound
#print axioms PeripheralThreeTransfer36.mixed_negative_remainder
#print axioms PeripheralThreeTransfer36.empty_selection_remainder
#print axioms PeripheralThreeTransfer36.all_l_bipartite_exclusion
#print axioms PeripheralThreeTransfer36.zero_cost_equality_cases
#print axioms PeripheralThreeTransfer36.equality_erased_by_extra_rank
#print axioms PeripheralThreeTransfer36.charged_group_rank_payment


/-!
Actual-terminal escape lemma for a helper that splits the endpoints of a
zero-cost marked edge. The graph-to-terminal and old-group hypotheses are
explicit. No finiteness assumption and no graph enumeration is used here.
-/

namespace HelperEscape36

variable {M G : Type}

def ContactAt (group : M → G) (qEven qOdd tEven tOdd : Bool → M → Prop)
    (edge : M → M → Prop) (s : Bool) (h : G) : Prop :=
  (∃ m, group m = h ∧ qEven s m ∧ tOdd s m) ∨
  (∃ m, group m = h ∧ tEven s m ∧ qOdd s m) ∨
  (∃ m n, group m = h ∧ group n = h ∧
    qEven s m ∧ tEven s n ∧ edge m n)

def Touch (group : M → G) (tEven tOdd : Bool → M → Prop)
    (s : Bool) (h : G) : Prop :=
  ∃ m, group m = h ∧ (tEven s m ∨ tOdd s m)

def EvenAt (group : M → G) (tEven : Bool → M → Prop)
    (s : Bool) (h : G) : Prop :=
  ∃ m, group m = h ∧ tEven s m

def Incidence (group : M → G) (color : M → Bool) (port : M → Prop)
    (e : G × Bool) : Prop :=
  ∃ m, group m = e.1 ∧ port m ∧ color m = e.2

theorem split_endpoint_no_contact
    (group : M → G) (color : M → Bool)
    (qEven qOdd tEven tOdd : Bool → M → Prop)
    (edge : M → M → Prop) (g : G) (endpoint : Bool → M)
    (hpair : ∀ m, group m = g → m = endpoint false ∨ m = endpoint true)
    (hc : ∀ s, color (endpoint s) = s)
    (hqe : ∀ s m, qEven s m → color m = s)
    (hqo : ∀ s m, qOdd s m → color m ≠ s)
    (hte : ∀ s m, group m = g → tEven s m → m = endpoint s)
    (hto : ∀ s m, group m = g → ¬ tOdd s m)
    (hloop : ∀ m, ¬ edge m m) :
    ∀ s, ¬ ContactAt group qEven qOdd tEven tOdd edge s g := by
  intro s h
  rcases h with h | h | h
  · rcases h with ⟨m, hm, _, ho⟩
    exact hto s m hm ho
  · rcases h with ⟨m, hm, he, ho⟩
    have em := hte s m hm he
    have cm : color m = s := by rw [em]; exact hc s
    exact hqo s m ho cm
  · rcases h with ⟨m, n, hm, hn, hme, hne, hmn⟩
    have en := hte s n hn hne
    have cm := hqe s m hme
    have em : m = endpoint s := by
      rcases hpair m hm with em | em
      · cases s with
        | false => exact em
        | true =>
          have hf : color m = false := by rw [em]; exact hc false
          have hbad : false = true := hf.symm.trans cm
          cases hbad
      · cases s with
        | false =>
          have ht : color m = true := by rw [em]; exact hc true
          have hbad : true = false := ht.symm.trans cm
          cases hbad
        | true => exact em
    have mn : m = n := em.trans en.symm
    subst n
    exact hloop m hmn

theorem contact_gives_incidence
    (group : M → G) (color : M → Bool) (port : M → Prop)
    (qEven qOdd tEven tOdd : Bool → M → Prop)
    (edge : M → M → Prop)
    (hqe : ∀ s m, qEven s m → color m = s)
    (hpe : ∀ s m, qEven s m → port m)
    (hpo : ∀ s m, qOdd s m → port m)
    (s : Bool) (h : G)
    (hc : ContactAt group qEven qOdd tEven tOdd edge s h) :
    Touch group tEven tOdd s h ∧
      ∃ b, Incidence group color port (h,b) ∧
        (b ≠ s → EvenAt group tEven s h) := by
  rcases hc with hc | hc | hc
  · rcases hc with ⟨m, hm, hme, hmo⟩
    refine ⟨⟨m, hm, Or.inr hmo⟩, s, ?_, ?_⟩
    · exact ⟨m, hm, hpe s m hme, hqe s m hme⟩
    · intro hbad
      exact False.elim (hbad rfl)
  · rcases hc with ⟨m, hm, hme, hmo⟩
    refine ⟨⟨m, hm, Or.inl hme⟩, color m, ?_, ?_⟩
    · exact ⟨m, hm, hpo s m hmo, rfl⟩
    · intro _
      exact ⟨m, hm, hme⟩
  · rcases hc with ⟨m, n, hm, hn, hme, hne, _⟩
    refine ⟨⟨n, hn, Or.inl hne⟩, s, ?_, ?_⟩
    · exact ⟨m, hm, hpe s m hme, hqe s m hme⟩
    · intro hbad
      exact False.elim (hbad rfl)

theorem two_distinct_escape_incidences
    (group : M → G) (color : M → Bool) (port : M → Prop)
    (qEven qOdd tEven tOdd : Bool → M → Prop)
    (edge : M → M → Prop) (g : G)
    (hqe : ∀ s m, qEven s m → color m = s)
    (hpe : ∀ s m, qEven s m → port m)
    (hpo : ∀ s m, qOdd s m → port m)
    (hno : ∀ s, ¬ ContactAt group qEven qOdd tEven tOdd edge s g)
    (hcommon : ∀ h, h ≠ g →
      Touch group tEven tOdd false h → Touch group tEven tOdd true h →
      ¬ EvenAt group tEven false h ∧ ¬ EvenAt group tEven true h)
    (hcontacts : ∀ s, ∃ h, ContactAt group qEven qOdd tEven tOdd edge s h) :
    ∃ e₀ e₁ : G × Bool,
      Incidence group color port e₀ ∧ Incidence group color port e₁ ∧
      e₀.1 ≠ g ∧ e₁.1 ≠ g ∧ e₀ ≠ e₁ := by
  rcases hcontacts false with ⟨h, hx⟩
  rcases hcontacts true with ⟨k, hy⟩
  have hg : h ≠ g := by
    intro he
    subst h
    exact hno false hx
  have kg : k ≠ g := by
    intro he
    subst k
    exact hno true hy
  rcases contact_gives_incidence group color port qEven qOdd tEven tOdd edge
      hqe hpe hpo false h hx with ⟨tx, b, ib, eb⟩
  rcases contact_gives_incidence group color port qEven qOdd tEven tOdd edge
      hqe hpe hpo true k hy with ⟨ty, c, ic, ec⟩
  refine ⟨(h,b), (k,c), ib, ic, hg, kg, ?_⟩
  intro he
  have hk : h = k := congrArg Prod.fst he
  have bc : b = c := congrArg Prod.snd he
  subst k
  subst c
  have hc := hcommon h hg tx ty
  cases b with
  | false => exact hc.2 (ec (by decide))
  | true => exact hc.1 (eb (by decide))

theorem escapes_distinct_from_split_edges
    (g : G) (e₀ e₁ : G × Bool)
    (h₀ : e₀.1 ≠ g) (h₁ : e₁.1 ≠ g) (h01 : e₀ ≠ e₁) :
    (g,false) ≠ (g,true) ∧
    e₀ ≠ (g,false) ∧ e₀ ≠ (g,true) ∧
    e₁ ≠ (g,false) ∧ e₁ ≠ (g,true) ∧ e₀ ≠ e₁ := by
  refine ⟨?_, ?_, ?_, ?_, ?_, h01⟩
  · intro h
    have hb : false = true := congrArg Prod.snd h
    cases hb
  · intro h
    exact h₀ (congrArg Prod.fst h)
  · intro h
    exact h₀ (congrArg Prod.fst h)
  · intro h
    exact h₁ (congrArg Prod.fst h)
  · intro h
    exact h₁ (congrArg Prod.fst h)

#print axioms split_endpoint_no_contact
#print axioms contact_gives_incidence
#print axioms two_distinct_escape_incidences
#print axioms escapes_distinct_from_split_edges

end HelperEscape36
