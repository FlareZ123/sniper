import Std

namespace Pivot106

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

def es : List Nat → Nat → Nat
  | [], 0 => 1
  | [], _+1 => 0
  | _::_, 0 => 1
  | x::xs, k+1 => es xs (k+1) + x * es xs k

theorem binomial_first (a x : Nat) (k : Nat) :
    a^(k+1) + (k+1)*x*a^k ≤ (a+x)^(k+1) := by
  induction k with
  | zero => simp [Nat.pow_succ]
  | succ k ih =>
    rw [Nat.pow_succ (a+x) (k+1)]
    have h := Nat.mul_le_mul_right (a+x) ih
    calc
      a^(k+1+1) + (k+1+1)*x*a^(k+1)
          = (a^(k+1) + (k+1)*x*a^k)*a + a^(k+1)*x := by
              simp only [Nat.pow_succ, Nat.add_mul]
              ac_rfl
      _ ≤ (a^(k+1) + (k+1)*x*a^k)*(a+x) := by
        rw [Nat.mul_add]
        exact Nat.add_le_add_left (Nat.mul_le_mul_right x (Nat.le_add_right _ _)) _
      _ ≤ (a+x)^(k+1)*(a+x) := h

theorem es_bound (ws : List Nat) (k : Nat) : fac k * es ws k ≤ ws.sum^k := by
  induction ws generalizing k with
  | nil => cases k <;> simp [fac, es]
  | cons x xs ih =>
    cases k with
    | zero => simp [fac, es]
    | succ k =>
      simp only [es, List.sum_cons]
      calc
        fac (k+1) * (es xs (k+1) + x * es xs k)
            = fac (k+1) * es xs (k+1) + (k+1)*x*(fac k*es xs k) := by
              rw [Nat.mul_add]
              congr 1
              simp only [fac]
              ac_rfl
        _ ≤ xs.sum^(k+1) + (k+1)*x*xs.sum^k :=
          Nat.add_le_add (ih (k+1)) (Nat.mul_le_mul_left _ (ih k))
        _ ≤ (xs.sum+x)^(k+1) := binomial_first _ _ _
        _ = (x+xs.sum)^(k+1) := by rw [Nat.add_comm xs.sum x]

#print axioms binomial_first
#print axioms es_bound
end Pivot106

namespace MatroidBundle106

/-- The four closure laws used below hold for spans over every field and for
    matroid closure more generally. They are explicit hypotheses, not axioms. -/
structure Closure (V : Type) where
  cl : (V → Prop) → V → Prop
  ext : ∀ {S v}, S v → cl S v
  mono : ∀ {S T : V → Prop}, (∀ x, S x → T x) → ∀ {v}, cl S v → cl T v
  trans : ∀ {S T : V → Prop}, (∀ x, S x → cl T x) → ∀ {v}, cl S v → cl T v
  exchange : ∀ {S : V → Prop} {x y : V},
    cl (fun v => S v ∨ v = y) x → ¬ cl S x → cl (fun v => S v ∨ v = x) y

def Other {I V : Type} (a : I → V) (i : I) (v : V) : Prop :=
  ∃ j, j ≠ i ∧ a j = v

def Indep {I V : Type} (c : Closure V) (a : I → V) : Prop :=
  ∀ i, ¬ c.cl (Other a i) (a i)

def repl {I V : Type} [DecidableEq I] (a : I → V) (i : I) (v : V) : I → V :=
  fun j => if j = i then v else a j

/-- Replacing one independent representative by anything outside the span of
    the other representatives preserves independence, in arbitrary closure. -/
theorem replace_indep {I V : Type} [DecidableEq I] (c : Closure V)
    (a : I → V) (h : Indep c a) (i : I) (v : V)
    (hv : ¬ c.cl (Other a i) v) : Indep c (repl a i v) := by
  intro j hj
  by_cases hji : j = i
  · subst j
    apply hv
    have hh : c.cl (Other (repl a i v) i) v := by simpa [repl] using hj
    exact c.mono (fun x hx => by
      obtain ⟨k,hki,hkx⟩ := hx
      exact ⟨k,hki,by simpa [repl,hki] using hkx⟩) hh
  · let S : V → Prop := fun x => ∃ k, k ≠ i ∧ k ≠ j ∧ a k = x
    have hnot : ¬ c.cl S (a j) := by
      intro hs
      exact h j (c.mono (fun x hx => by
        obtain ⟨k,_,hkj,hkx⟩ := hx
        exact ⟨k,hkj,hkx⟩) hs)
    have hcl : c.cl (fun x => S x ∨ x = v) (a j) := by
      have hh : c.cl (Other (repl a i v) j) (a j) := by simpa [repl,hji] using hj
      apply c.mono (T := fun x => S x ∨ x = v) _ hh
      intro x hx
      obtain ⟨k,hkj,hkx⟩ := hx
      by_cases hki : k = i
      · subst k
        exact Or.inr (by simpa [repl] using hkx.symm)
      · exact Or.inl ⟨k,hki,hkj,by simpa [repl,hki] using hkx⟩
    have hx := c.exchange hcl hnot
    apply hv
    apply c.mono _ hx
    intro x hxx
    rcases hxx with hs | he
    · obtain ⟨k,hki,_,hkx⟩ := hs
      exact ⟨k,hki,hkx⟩
    · exact ⟨j,hji,he.symm⟩

/-- Choose one representative in each candidate set. The only assumption is
    that each current independent vector lies in the closure of its candidates.
    Replacing one at a time gives a simultaneous independent transversal. -/
theorem select_indep {I V : Type} [DecidableEq I] (c : Closure V)
    (todo : List I) (hn : todo.Nodup) (C : I → V → Prop)
    (a : I → V) (ha : Indep c a)
    (hc : ∀ i ∈ todo, c.cl (C i) (a i)) :
    ∃ b : I → V, Indep c b ∧ (∀ i ∈ todo, C i (b i)) ∧
      (∀ i, i ∉ todo → b i = a i) := by
  induction todo generalizing a with
  | nil => exact ⟨a,ha,by simp,by simp⟩
  | cons i todo ih =>
    have hi := (List.nodup_cons.mp hn).1
    have ht := (List.nodup_cons.mp hn).2
    have hex : ∃ v, C i v ∧ ¬ c.cl (Other a i) v := by
      classical
      by_cases h : ∃ v, C i v ∧ ¬ c.cl (Other a i) v
      · exact h
      · exfalso
        apply ha i
        apply c.trans _ (hc i (by simp))
        intro x hx
        by_cases hxcl : c.cl (Other a i) x
        · exact hxcl
        · exact False.elim (h ⟨x,hx,hxcl⟩)
    obtain ⟨v,hv,hvout⟩ := hex
    let a' := repl a i v
    have ha' : Indep c a' := replace_indep c a ha i v hvout
    have hc' : ∀ j ∈ todo, c.cl (C j) (a' j) := by
      intro j hj
      have hji : j ≠ i := fun e => hi (e ▸ hj)
      simpa [a',repl,hji] using hc j (by simp [hj])
    obtain ⟨b,hb,hbc,hrest⟩ := ih ht a' ha' hc'
    refine ⟨b,hb,?_,?_⟩
    · intro j hj
      rcases List.mem_cons.mp hj with he | hj
      · subst j
        rw [hrest i hi]
        simpa [a',repl] using hv
      · exact hbc j hj
    · intro j hj
      have hj' : j ∉ todo := fun hm => hj (by simp [hm])
      have hji : j ≠ i := fun he => hj (by simp [he])
      rw [hrest j hj']
      simp [a',repl,hji]

/-- Independent representatives cannot be equal, since closure is extensive. -/
theorem indep_distinct {I V : Type} (c : Closure V) (a : I → V)
    (h : Indep c a) {i j : I} (hne : i ≠ j) : a i ≠ a j := by
  intro he
  exact h i (c.ext ⟨j,Ne.symm hne,he.symm⟩)

/-- Optional witness rows (e.g. exchanged virtual edges) need not receive a
    real edge. Every required row still has its own distinct assigned witness. -/
theorem partial_bundle_owners {E I : Type} (D : E → Prop) (C : I → E → Prop)
    (required : I → Prop) (w : {i // required i} → E)
    (hinj : ∀ i j, w i = w j → i = j)
    (hw : ∀ i, D (w i) ∧ C i.val (w i))
    (hcover : ∀ e, D e → ∃ i, C i e) :
    ∃ owner : (e : E) → D e → I,
      (∀ e h, C (owner e h) e) ∧
      (∀ i, owner (w i) (hw i).1 = i.val) := by
  classical
  let owner : (e : E) → D e → I := fun e he =>
    if h : ∃ i, w i = e then (Classical.choose h).val else Classical.choose (hcover e he)
  refine ⟨owner,?_,?_⟩
  · intro e he
    by_cases h : ∃ i, w i = e
    · have hEq := Classical.choose_spec h
      have hC := (hw (Classical.choose h)).2
      rw [hEq] at hC
      change C (if h : ∃ i, w i = e then (Classical.choose h).val else Classical.choose (hcover e he)) e
      rw [dite_eq_left h]
      exact hC
    · change C (if h : ∃ i, w i = e then (Classical.choose h).val else Classical.choose (hcover e he)) e
      rw [dite_eq_right h]
      exact Classical.choose_spec (hcover e he)
  · intro i
    have h : ∃ j, w j = w i := ⟨i,rfl⟩
    have he := hinj (Classical.choose h) i (Classical.choose_spec h)
    change (if h : ∃ j, w j = w i then (Classical.choose h).val else Classical.choose (hcover (w i) (hw i).1)) = i.val
    rw [dite_eq_left h,he]

/-- The residual and the bundles uniquely determine the removed-set encoding. -/
theorem encoding_inj {S E I : Type} (edges : S → E → Prop)
    (he : ∀ s t, (∀ e, edges s e ↔ edges t e) → s = t)
    (res : S → E → Prop) (bundle : S → I → E → Prop)
    (h : ∀ s e, edges s e ↔ res s e ∨ ∃ i, bundle s i e)
    {s t : S} (hr : res s = res t) (hb : bundle s = bundle t) : s = t := by
  apply he
  intro e
  rw [h s e,h t e,hr,hb]

#print axioms replace_indep
#print axioms select_indep
#print axioms indep_distinct
#print axioms partial_bundle_owners
#print axioms encoding_inj
end MatroidBundle106
