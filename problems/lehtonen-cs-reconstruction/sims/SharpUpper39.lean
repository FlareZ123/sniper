import Std
namespace SharpUpper39

abbrev Point (n : Nat) := Fin n

def InPair {n : Nat} (x a b : Point n) : Prop := x = a ∨ x = b

def Disjoint {n : Nat} (a b c d : Point n) : Prop :=
  a ≠ b ∧ c ≠ d ∧ a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d

structure MarkSystem (n : Nat) where
  q : Point n → Point n → Point n
  comm : ∀ a b, q a b = q b a
  disjoint : ∀ a b c d, Disjoint a b c d →
    (InPair (q a b) c d ↔ InPair (q c d) a b)

theorem fresh {n : Nat} (xs : List (Point n)) (h : xs.length < n) :
    ∃ x : Point n, x ∉ xs := by
  classical
  apply Classical.byContradiction
  intro hex
  have hall : ∀ x : Point n, x ∈ xs := by
    intro x
    apply Classical.byContradiction
    intro hx
    exact hex ⟨x, hx⟩
  have hs : List.finRange n ⊆ xs := fun x _ => hall x
  have hn := (List.nodup_finRange n).length_le_of_subset hs
  rw [List.length_finRange] at hn
  omega

theorem five_fresh {n : Nat} (hn : 8 ≤ n) (a b c : Point n) :
    ∃ t1 t2 t3 t4 t5 : Point n,
      ([t1,t2,t3,t4,t5] : List (Point n)).Nodup ∧
      ∀ t ∈ [t1,t2,t3,t4,t5], t ≠ a ∧ t ≠ b ∧ t ≠ c := by
  obtain ⟨t1,h1⟩ := fresh [a,b,c] (by simp; omega)
  obtain ⟨t2,h2⟩ := fresh [t1,a,b,c] (by simp; omega)
  obtain ⟨t3,h3⟩ := fresh [t2,t1,a,b,c] (by simp; omega)
  obtain ⟨t4,h4⟩ := fresh [t3,t2,t1,a,b,c] (by simp; omega)
  obtain ⟨t5,h5⟩ := fresh [t4,t3,t2,t1,a,b,c] (by simp; omega)
  refine ⟨t1,t2,t3,t4,t5,?_,?_⟩
  · simp [List.nodup_cons] at *
    grind
  · simp at *
    grind

theorem majority {α : Type} (a b : α) (x1 x2 x3 x4 x5 : α)
    (h1 : x1=a ∨ x1=b) (h2 : x2=a ∨ x2=b)
    (h3 : x3=a ∨ x3=b) (h4 : x4=a ∨ x4=b) (h5 : x5=a ∨ x5=b) :
    (x1=x2 ∧ x2=x3) ∨ (x1=x2 ∧ x2=x4) ∨ (x1=x2 ∧ x2=x5) ∨
    (x1=x3 ∧ x3=x4) ∨ (x1=x3 ∧ x3=x5) ∨ (x1=x4 ∧ x4=x5) ∨
    (x2=x3 ∧ x3=x4) ∨ (x2=x3 ∧ x3=x5) ∨ (x2=x4 ∧ x4=x5) ∨
    (x3=x4 ∧ x4=x5) := by
  grind

/-- Two-sided stars forced by three disjoint neighbors having the same mark. -/
theorem first_star {n : Nat} (M : MarkSystem n)
    (a c t1 t2 t3 : Point n)
    (hac : a ≠ c)
    (ht1 : t1 ≠ a ∧ t1 ≠ c)
    (ht2 : t2 ≠ a ∧ t2 ≠ c)
    (ht3 : t3 ≠ a ∧ t3 ≠ c)
    (h12 : t1 ≠ t2) (h13 : t1 ≠ t3) (h23 : t2 ≠ t3)
    (hq1 : M.q c t1 = a) (hq2 : M.q c t2 = a) (hq3 : M.q c t3 = a) :
    ∀ x, x ≠ a → x ≠ c → M.q a x = c := by
  intro x hxa hxc
  have f : ∀ t, t ≠ a → t ≠ c → t ≠ x → M.q c t = a →
      InPair (M.q a x) c t := by
    intro t hta htc htx hq
    apply (M.disjoint a x c t (by unfold Disjoint; grind)).mpr
    simp [InPair,hq]
  unfold InPair at f
  grind

theorem reverse_star {n : Nat} (hn : 8 ≤ n) (M : MarkSystem n)
    (a c : Point n) (hac : a ≠ c)
    (hstar : ∀ x, x ≠ a → x ≠ c → M.q a x = c) :
    ∀ x, x ≠ a → x ≠ c → M.q c x = a := by
  intro x hxa hxc
  obtain ⟨t1,h1⟩ := fresh [a,c,x] (by simp; omega)
  obtain ⟨t2,h2⟩ := fresh [a,c,x,t1] (by simp; omega)
  simp at h1 h2
  have f : ∀ t, t ≠ a → t ≠ c → t ≠ x →
      InPair (M.q c x) a t := by
    intro t hta htc htx
    apply (M.disjoint c x a t (by unfold Disjoint; grind)).mpr
    simp [InPair,hstar t hta htc]
  have h01 := f t1 (by grind) (by grind) (by grind)
  have h02 := f t2 (by grind) (by grind) (by grind)
  unfold InPair at *
  grind

theorem off_star_good {n : Nat} (hn : 8 ≤ n) (M : MarkSystem n)
    (a c : Point n) (_hac : a ≠ c)
    (hstar : ∀ x, x ≠ a → x ≠ c → M.q a x = c)
    (hrev : ∀ x, x ≠ a → x ≠ c → M.q c x = a)
    (u v : Point n) (hd : Disjoint a c u v) :
    InPair (M.q u v) u v := by
  apply Classical.byContradiction
  intro hb
  unfold Disjoint at hd
  unfold InPair at hb
  have hqa : M.q u v ≠ a := by
    obtain ⟨x,hx⟩ := fresh [a,c,u,v] (by simp; omega)
    simp at hx
    have H := M.disjoint u v a x (by unfold Disjoint; grind)
    rw [hstar x (by grind) (by grind)] at H
    unfold InPair at H
    grind
  have hqc : M.q u v ≠ c := by
    obtain ⟨x,hx⟩ := fresh [a,c,u,v] (by simp; omega)
    simp at hx
    have H := M.disjoint u v c x (by unfold Disjoint; grind)
    rw [hrev x (by grind) (by grind)] at H
    unfold InPair at H
    grind
  have H := M.disjoint u v a (M.q u v) (by unfold Disjoint; grind)
  rw [hstar (M.q u v) hqa hqc] at H
  unfold InPair at H
  grind


/-- A bad mark with disjoint coherence forces the complete opposite-mark stars.
All points and all pairs are quantified, rather than a bounded enumeration. -/
theorem bad_forces_stars {n : Nat} (hn : 8 ≤ n) (M : MarkSystem n)
    (a b c : Point n) (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (hbad : M.q a b = c) :
    ∃ d : Point n, InPair d a b ∧ d ≠ c ∧
      (∀ x, x ≠ d → x ≠ c → M.q d x = c) ∧
      (∀ x, x ≠ d → x ≠ c → M.q c x = d) ∧
      (∀ u v, Disjoint d c u v → InPair (M.q u v) u v) := by
  obtain ⟨t1,t2,t3,t4,t5,hnd,ho⟩ := five_fresh hn a b c
  have hm : ∀ t ∈ [t1,t2,t3,t4,t5], InPair (M.q c t) a b := by
    intro t ht
    have H := ho t ht
    apply (M.disjoint a b c t (by unfold Disjoint; grind)).mp
    simp [InPair,hbad]
  have hbuild : ∀ t u v : Point n, t ∈ [t1,t2,t3,t4,t5] →
      u ∈ [t1,t2,t3,t4,t5] → v ∈ [t1,t2,t3,t4,t5] →
      t ≠ u → t ≠ v → u ≠ v →
      M.q c t = M.q c u → M.q c u = M.q c v →
      ∃ d : Point n, InPair d a b ∧ d ≠ c ∧
        (∀ x, x ≠ d → x ≠ c → M.q d x = c) ∧
        (∀ x, x ≠ d → x ≠ c → M.q c x = d) ∧
        (∀ y z, Disjoint d c y z → InPair (M.q y z) y z) := by
    intro t u v ht hu hv htu htv huv hqu hqv
    let d := M.q c t
    have hd : InPair d a b := hm t ht
    have hdc : d ≠ c := by unfold InPair at hd; grind
    have Ht := ho t ht
    have Hu := ho u hu
    have Hv := ho v hv
    have hstar := first_star M d c t u v hdc
      (by unfold InPair at hd; grind)
      (by unfold InPair at hd; grind)
      (by unfold InPair at hd; grind)
      htu htv huv rfl hqu.symm (by grind)
    have hrev := reverse_star hn M d c hdc hstar
    exact ⟨d,hd,hdc,hstar,hrev,fun y z H => off_star_good hn M d c hdc hstar hrev y z H⟩
  have H := majority a b (M.q c t1) (M.q c t2) (M.q c t3) (M.q c t4) (M.q c t5)
    (hm t1 (by simp)) (hm t2 (by simp)) (hm t3 (by simp)) (hm t4 (by simp)) (hm t5 (by simp))
  simp [List.nodup_cons] at hnd
  rcases H with H|H|H|H|H|H|H|H|H|H
  · exact hbuild t1 t2 t3 (by simp) (by simp) (by simp) (by grind) (by grind) (by grind) H.1 H.2
  · exact hbuild t1 t2 t4 (by simp) (by simp) (by simp) (by grind) (by grind) (by grind) H.1 H.2
  · exact hbuild t1 t2 t5 (by simp) (by simp) (by simp) (by grind) (by grind) (by grind) H.1 H.2
  · exact hbuild t1 t3 t4 (by simp) (by simp) (by simp) (by grind) (by grind) (by grind) H.1 H.2
  · exact hbuild t1 t3 t5 (by simp) (by simp) (by simp) (by grind) (by grind) (by grind) H.1 H.2
  · exact hbuild t1 t4 t5 (by simp) (by simp) (by simp) (by grind) (by grind) (by grind) H.1 H.2
  · exact hbuild t2 t3 t4 (by simp) (by simp) (by simp) (by grind) (by grind) (by grind) H.1 H.2
  · exact hbuild t2 t3 t5 (by simp) (by simp) (by simp) (by grind) (by grind) (by grind) H.1 H.2
  · exact hbuild t2 t4 t5 (by simp) (by simp) (by simp) (by grind) (by grind) (by grind) H.1 H.2
  · exact hbuild t3 t4 t5 (by simp) (by simp) (by simp) (by grind) (by grind) (by grind) H.1 H.2

/-- Literal point-level final obstruction for the second-last singleton case.
`before i j c t` means c precedes t in the ordinary order of the good chart ij.
The first implication is the shared-overlap necessary order; the second is
base two-singleton agreement with a bad mark. -/
theorem second_last_no_bad {n : Nat} (hn : 8 ≤ n) (M : MarkSystem n)
    (before : Point n → Point n → Point n → Point n → Prop)
    (sharedFirst : ∀ a c x y t : Point n,
      ([a,c,x,y,t] : List (Point n)).Nodup →
      M.q a x = c → InPair (M.q x y) x y → before x y c t)
    (baseAgreement : ∀ a c x y z t : Point n,
      ([a,c,x,y,z,t] : List (Point n)).Nodup →
      M.q a z = c → InPair (M.q x y) x y → ¬ before x y c t)
    (a b : Point n) (hab : a ≠ b) :
    InPair (M.q a b) a b := by
  apply Classical.byContradiction
  intro hbad
  let c := M.q a b
  have hac : a ≠ c := by unfold InPair at hbad; grind
  have hbc : b ≠ c := by unfold InPair at hbad; grind
  obtain ⟨d,_,hdc,hs,hr,hgood⟩ := bad_forces_stars hn M a b c hab hac hbc rfl
  obtain ⟨x,hx⟩ := fresh [d,c] (by simp; omega)
  obtain ⟨y,hy⟩ := fresh [d,c,x] (by simp; omega)
  obtain ⟨z,hz⟩ := fresh [d,c,x,y] (by simp; omega)
  obtain ⟨t,ht⟩ := fresh [d,c,x,y,z] (by simp; omega)
  simp at hx hy hz ht
  have hg := hgood x y (by unfold Disjoint; grind)
  have h1 := sharedFirst d c x y t (by simp [List.nodup_cons]; grind)
    (hs x (by grind) (by grind)) hg
  have h2 := baseAgreement d c x y z t (by simp [List.nodup_cons]; grind)
    (hs z (by grind) (by grind)) hg
  exact h2 h1


/-- Swap two elements, identity on all other elements. -/
def swap {α : Type} [DecidableEq α] (a b x : α) : α :=
  if x = a then b else if x = b then a else x

theorem swap_twice {α : Type} [DecidableEq α] (a b x : α) :
    swap a b (swap a b x) = x := by
  by_cases hab : a=b
  · subst b
    by_cases h : x = a <;> simp [swap,h]
  · by_cases hx : x=a
    · subst x
      simp [swap,Ne.symm hab]
    · by_cases hx' : x=b
      · subst x
        simp [swap,Ne.symm hab]
      · simp [swap,hx,hx']

theorem swap_inj {α : Type} [DecidableEq α] (a b : α) :
    Function.Injective (swap a b) := by
  intro x y he
  have H := congrArg (swap a b) he
  simpa only [swap_twice] using H

theorem swap_surj {α : Type} [DecidableEq α] (a b : α) :
    Function.Surjective (swap a b) := fun x => ⟨swap a b x, swap_twice a b x⟩

/-- Extend an arbitrary finite injective partial correspondence to a permutation.
This proves the injective block-labeling freedom used in the paper. -/
theorem extend_permutation {α : Type} [DecidableEq α] (xs ys : List α)
    (hx : xs.Nodup) (hy : ys.Nodup) (hl : xs.length = ys.length) :
    ∃ f : α → α, Function.Injective f ∧ Function.Surjective f ∧ xs.map f = ys := by
  induction xs generalizing ys with
  | nil =>
    cases ys with
    | nil => exact ⟨id,fun _ _ h => h,fun x => ⟨x,rfl⟩,rfl⟩
    | cons y ys => simp at hl
  | cons x xs ih =>
    cases ys with
    | nil => simp at hl
    | cons y ys =>
      simp only [List.nodup_cons] at hx hy
      simp only [List.length_cons, Nat.add_right_cancel_iff] at hl
      obtain ⟨f,hfi,hfs,hmap⟩ := ih ys hx.2 hy.2 hl
      let g := swap (f x) y ∘ f
      have hgi : Function.Injective g := fun a b h => hfi (swap_inj (f x) y h)
      have hgs : Function.Surjective g := by
        intro z
        obtain ⟨u,hu⟩ := swap_surj (f x) y z
        obtain ⟨v,hv⟩ := hfs u
        exact ⟨v,by simp [g,hv,hu]⟩
      have htail : xs.map g = xs.map f := by
        apply List.map_congr_left
        intro z hz
        have h1 : f z ≠ f x := by
          intro h
          have hzx := hfi h
          exact hx.1 (hzx ▸ hz)
        have h2 : f z ≠ y := by
          intro h
          apply hy.1
          rw [← hmap]
          exact List.mem_map.mpr ⟨z,hz,h⟩
        simp [g,swap,h1,h2]
      refine ⟨g,hgi,hgs,?_⟩
      simp [g,swap,htail,hmap]


/-- Two distinct slots can be assigned any two distinct labels by a bijection. -/
theorem two_slots {α : Type} [DecidableEq α] (i j a b : α)
    (hij : i ≠ j) (hab : a ≠ b) :
    ∃ f : α → α, Function.Injective f ∧ Function.Surjective f ∧ f i = a ∧ f j = b := by
  obtain ⟨f,hi,hs,hm⟩ := extend_permutation [i,j] [a,b]
    (by simp [List.nodup_cons,hij]) (by simp [List.nodup_cons,hab]) (by simp)
  simp at hm
  exact ⟨f,hi,hs,hm.1,hm.2⟩

theorem selected_slot_eq {α β : Type} [DecidableEq α] (V : α → β)
    (hnc : ∃ a b, V a ≠ V b) (i j : α)
    (he : ∀ f : α → α, Function.Injective f → Function.Surjective f → V (f i) = V (f j)) :
    i = j := by
  apply Classical.byContradiction
  intro hij
  obtain ⟨a,b,hn⟩ := hnc
  have hab : a ≠ b := by intro h; exact hn (congrArg V h)
  obtain ⟨f,hfi,hfs,hfa,hfb⟩ := two_slots i j a b hij hab
  exact hn (by simpa only [hfa,hfb] using he f hfi hfs)

/-- Exact ordered-pair coordinate independence, not merely a bounded test. -/
def FirstIndependent {α β : Type} (W : α → α → β) : Prop :=
  ∀ a b c, a ≠ b → c ≠ b → W a b = W c b

def SecondIndependent {α β : Type} (W : α → α → β) : Prop :=
  ∀ a b c, a ≠ b → a ≠ c → W a b = W a c

/-- If one first argument slot occurs only on the left, its value may be
changed arbitrarily while the other slots are fixed. At most five labels
are needed: the two alternatives, the fixed label, and two auxiliaries. -/
theorem missing_slot_first {k : Nat} (hk : 5 ≤ k) {β : Type}
    (W : Point k → Point k → β) (i j s t : Point k)
    (hij : i ≠ j) (hst : s ≠ t) (his : i ≠ s) (hit : i ≠ t)
    (he : ∀ f : Point k → Point k, Function.Injective f → Function.Surjective f →
      W (f i) (f j) = W (f s) (f t)) :
    FirstIndependent W := by
  intro a b c hab hcb
  obtain ⟨d,hd⟩ := fresh [a,b,c] (by simp; omega)
  obtain ⟨e,he'⟩ := fresh [a,b,c,d] (by simp; omega)
  simp at hd he'
  by_cases hjs : j = s
  · subst s
    obtain ⟨f,hfi,hfs,hf⟩ := extend_permutation [i,j,t] [a,b,d]
      (by simp [List.nodup_cons]; grind) (by simp [List.nodup_cons]; grind) (by simp)
    obtain ⟨g,hgi,hgs,hg⟩ := extend_permutation [i,j,t] [c,b,d]
      (by simp [List.nodup_cons]; grind) (by simp [List.nodup_cons]; grind) (by simp)
    simp at hf hg
    have Hf := he f hfi hfs
    have Hg := he g hgi hgs
    grind
  · by_cases hjt : j = t
    · subst t
      obtain ⟨f,hfi,hfs,hf⟩ := extend_permutation [i,j,s] [a,b,d]
        (by simp [List.nodup_cons]; grind) (by simp [List.nodup_cons]; grind) (by simp)
      obtain ⟨g,hgi,hgs,hg⟩ := extend_permutation [i,j,s] [c,b,d]
        (by simp [List.nodup_cons]; grind) (by simp [List.nodup_cons]; grind) (by simp)
      simp at hf hg
      have Hf := he f hfi hfs
      have Hg := he g hgi hgs
      grind
    · obtain ⟨f,hfi,hfs,hf⟩ := extend_permutation [i,j,s,t] [a,b,d,e]
        (by simp [List.nodup_cons]; grind) (by simp [List.nodup_cons]; grind) (by simp)
      obtain ⟨g,hgi,hgs,hg⟩ := extend_permutation [i,j,s,t] [c,b,d,e]
        (by simp [List.nodup_cons]; grind) (by simp [List.nodup_cons]; grind) (by simp)
      simp at hf hg
      have Hf := he f hfi hfs
      have Hg := he g hgi hgs
      grind

/-- Equality under every bijective block-labeling identifies unordered
argument pairs unless W is unary on the ordered-distinct-pair domain. -/
theorem distinct_pairs_nonessential {k : Nat} (hk : 5 ≤ k) {β : Type}
    (W : Point k → Point k → β) (i j s t : Point k)
    (hij : i ≠ j) (hst : s ≠ t)
    (hnot : ¬ ((i=s ∧ j=t) ∨ (i=t ∧ j=s)))
    (he : ∀ f : Point k → Point k, Function.Injective f → Function.Surjective f →
      W (f i) (f j) = W (f s) (f t)) :
    FirstIndependent W ∨ SecondIndependent W := by
  by_cases hi : i ≠ s ∧ i ≠ t
  · exact Or.inl (missing_slot_first hk W i j s t hij hst hi.1 hi.2 he)
  · have hj : j ≠ s ∧ j ≠ t := by grind
    let W' := fun a b => W b a
    have H := missing_slot_first hk W' j i t s (Ne.symm hij) (Ne.symm hst) hj.2 hj.1
      (by intro f hfi hfs; exact he f hfi hfs)
    exact Or.inr (by intro a b c hab hac; exact H b a c (Ne.symm hab) (Ne.symm hac))

#print axioms swap_twice
#print axioms extend_permutation
#print axioms selected_slot_eq
#print axioms missing_slot_first
#print axioms distinct_pairs_nonessential

#print axioms fresh
#print axioms five_fresh
#print axioms majority
#print axioms first_star
#print axioms reverse_star
#print axioms off_star_good
#print axioms bad_forces_stars
#print axioms second_last_no_bad

end SharpUpper39
