import Std

namespace EvenSinkCritic

universe u
variable {V : Type u}

-- A finite directed walk specified by its successor function.
def walk (f : V → V) : Nat → V → V
  | 0, v => v
  | n+1, v => f (walk f n v)

theorem walk_add (f : V → V) (m n : Nat) (v : V) :
    walk f (m+n) v = walk f n (walk f m v) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change f (walk f (m+n) v) = f (walk f n (walk f m v))
    rw [ih]

theorem walk_first (f : V → V) (n : Nat) (v : V) :
    walk f (n+1) v = walk f n (f v) := by
  simpa [walk, Nat.one_add] using walk_add f 1 n v

def parityFlip (n : Nat) (b : Bool) : Bool :=
  if n % 2 = 0 then b else !b

theorem parityFlip_succ (n : Nat) (b : Bool) :
    parityFlip (n+1) b = !(parityFlip n b) := by
  unfold parityFlip
  by_cases h : n % 2 = 0
  · have h' : (n+1) % 2 ≠ 0 := by omega
    simp [h, h']
  · have h' : (n+1) % 2 = 0 := by omega
    simp [h, h']

theorem walk_closed (f : V → V) (P : V → Prop)
    (step : ∀ v, P v → P (f v)) (n : Nat) (v : V) (hv : P v) :
    P (walk f n v) := by
  induction n with
  | zero => exact hv
  | succ n ih => exact step _ ih

theorem walk_parity (f : V → V) (P : V → Prop) (col : V → Bool)
    (step : ∀ v, P v → P (f v))
    (flip : ∀ v, P v → col (f v) = !(col v))
    (n : Nat) (v : V) (hv : P v) :
    col (walk f n v) = parityFlip n (col v) := by
  induction n with
  | zero => simp [walk, parityFlip]
  | succ n ih =>
    rw [walk, flip _ (walk_closed f P step n v hv), ih, parityFlip_succ]

-- Pigeonhole lemma for an actual finite enumeration, no cardinality axiom.
theorem finite_repeat (f : V → V) (univ : List V)
    (cover : ∀ v : V, v ∈ univ) (v : V) :
    ∃ i j : Nat, i < j ∧ j ≤ univ.length ∧ walk f i v = walk f j v := by
  classical
  apply Classical.byContradiction
  intro h
  let xs := List.ofFn (fun i : Fin (univ.length+1) => walk f i.val v)
  have hl : xs.length = univ.length+1 := by simp [xs]
  have hn : xs.Nodup := by
    rw [List.nodup_iff_eq_of_getElem_eq]
    intro i j hi hj he
    simp only [xs, List.getElem_ofFn] at he
    have hi' : i ≤ univ.length := by omega
    have hj' : j ≤ univ.length := by omega
    apply Classical.byContradiction
    intro hne
    rcases Nat.lt_or_gt_of_ne hne with hij | hji
    · exact h ⟨i,j,hij,hj',he⟩
    · exact h ⟨j,i,hji,hi',he.symm⟩
  have hsub : xs ⊆ univ := by intro x _; exact cover x
  have := List.Nodup.length_le_of_subset hn hsub
  omega

-- A closed walk contains a simple closed walk of positive minimum length.
theorem least_nat_witness (P : Nat → Prop) (hex : ∃ n, P n) :
    ∃ n, P n ∧ ∀ m, P m → n ≤ m := by
  obtain ⟨b,hb⟩ := hex
  have aux : ∀ b : Nat, (∃ n, n ≤ b ∧ P n) →
      ∃ n, P n ∧ ∀ m, P m → n ≤ m := by
    intro b
    induction b with
    | zero =>
      rintro ⟨n,hn,hp⟩
      have : n = 0 := by omega
      subst n
      exact ⟨0,hp,fun _ _ => Nat.zero_le _⟩
    | succ b ih =>
      intro hbound
      by_cases hsmall : ∃ n, n ≤ b ∧ P n
      · exact ih hsmall
      · obtain ⟨n,hn,hp⟩ := hbound
        have he : n = b+1 := by
          apply Classical.byContradiction
          intro hne
          exact hsmall ⟨n,by omega,hp⟩
        exact ⟨n,hp,fun m hm => by
          apply Classical.byContradiction
          intro hlt
          exact hsmall ⟨m,by omega,hm⟩⟩
  exact aux b ⟨b,Nat.le_refl _,hb⟩

-- A binary splitting gives a genuine even directed simple cycle in every
-- nonempty closed set of constrained roots. Edges are represented by f.
theorem colored_closed_even_cycle (f : V → V) (univ : List V)
    (cover : ∀ v : V, v ∈ univ) (P : V → Prop) (col : V → Bool)
    (step : ∀ v, P v → P (f v))
    (flip : ∀ v, P v → col (f v) = !(col v))
    (v : V) (hv : P v) :
    ∃ a : V, P a ∧ ∃ k : Nat, 0 < k ∧ k % 2 = 0 ∧
      walk f k a = a ∧
      (∀ j, j < k → P (walk f j a)) ∧
      (∀ i j, i < k → j < k → walk f i a = walk f j a → i = j) := by
  obtain ⟨i,j,hij,_,he⟩ := finite_repeat f univ cover v
  let Q : Nat → Prop := fun k => 0 < k ∧ ∃ a, P a ∧ walk f k a = a
  have hQ : ∃ k, Q k := by
    refine ⟨j-i, by omega, walk f i v, walk_closed f P step i v hv, ?_⟩
    rw [← walk_add]
    have : i+(j-i)=j := by omega
    rw [this, ← he]
  obtain ⟨k,⟨hk,a,ha,hloop⟩,hmin⟩ := least_nat_witness Q hQ
  have hpar := walk_parity f P col step flip k a ha
  rw [hloop] at hpar
  have hev : k % 2 = 0 := by
    apply Classical.byContradiction
    intro hn
    simp [parityFlip, hn] at hpar
  refine ⟨a,ha,k,hk,hev,hloop,fun j _ => walk_closed f P step j a ha, ?_⟩
  intro i j hi hj he
  apply Classical.byContradiction
  intro hne
  have aux : ∀ i j : Nat, i < j → j < k →
      walk f i a = walk f j a → False := by
    intro i j hij hj he
    have hQ' : Q (j-i) := by
      refine ⟨by omega, walk f i a, walk_closed f P step i a ha, ?_⟩
      rw [← walk_add]
      have : i+(j-i)=j := by omega
      rw [this, ← he]
    have := hmin (j-i) hQ'
    omega
  rcases Nat.lt_or_gt_of_ne hne with hij | hji
  · exact aux i j hij hj he
  · exact aux j i hji hi he.symm

-- Reachability certificate for the converse. d=0 means an unconstrained
-- terminal or a vertex on a selected even cycle. Other successors reduce d.
def extensionColor (f : V → V) (d : V → Nat) (base : V → Bool) (v : V) : Bool :=
  parityFlip (d v) (base (walk f (d v) v))

theorem extension_step (f : V → V) (d : V → Nat) (base : V → Bool)
    (v : V) (hd : d v = d (f v)+1) :
    extensionColor f d base v = !(extensionColor f d base (f v)) := by
  unfold extensionColor
  rw [hd, walk_first, parityFlip_succ]

theorem extension_zero (f : V → V) (d : V → Nat) (base : V → Bool)
    (v : V) (hd : d v = 0) : extensionColor f d base v = base v := by
  simp [extensionColor, hd, walk, parityFlip]

-- An indexed family with injective roots is represented by the single
-- outgoing obligation E(v,.) for each assigned root. No assumption on
-- degrees of non-root incidences is made.
def Split (root : V → Prop) (E : V → V → Prop) (col : V → Bool) : Prop :=
  ∀ v, root v → ∃ w, E v w ∧ col w ≠ col v

theorem reachability_certificate_splits (root : V → Prop) (E : V → V → Prop)
    (f : V → V) (d : V → Nat) (base : V → Bool)
    (edge : ∀ v, root v → E v (f v))
    (descent : ∀ v, root v → d v ≠ 0 → d v = d (f v)+1)
    (zero : ∀ v, root v → d v = 0 → d (f v) = 0 ∧ base (f v) = !(base v)) :
    Split root E (extensionColor f d base) := by
  intro v hv
  refine ⟨f v,edge v hv,?_⟩
  by_cases h : d v = 0
  · obtain ⟨hnext,hbase⟩ := zero v hv h
    rw [extension_zero f d base v h, extension_zero f d base (f v) hnext, hbase]
    cases base v <;> decide
  · have hh := extension_step f d base v (descent v hv h)
    rw [hh]
    cases extensionColor f d base (f v) <;> decide

-- Conversely, every nonempty closed all-root subset contains an actual
-- even directed simple cycle (not merely an even closed walk).
theorem splitting_forces_even_cycle (root : V → Prop) (E : V → V → Prop)
    (univ : List V) (cover : ∀ v : V, v ∈ univ) (P : V → Prop)
    (allroot : ∀ v, P v → root v)
    (closed : ∀ v w, P v → E v w → P w)
    (v : V) (hv : P v) (col : V → Bool) (hs : Split root E col) :
    ∃ f : V → V, (∀ x, P x → E x (f x)) ∧
      ∃ a : V, P a ∧ ∃ k : Nat, 0 < k ∧ k % 2 = 0 ∧
      walk f k a = a ∧
      (∀ j, j < k → P (walk f j a)) ∧
      (∀ i j, i < k → j < k → walk f i a = walk f j a → i = j) := by
  classical
  let f : V → V := fun x => if h : P x then Classical.choose (hs x (allroot x h)) else x
  have hf : ∀ x, P x → E x (f x) ∧ col (f x) ≠ col x := by
    intro x hx
    simpa [f,hx] using Classical.choose_spec (hs x (allroot x hx))
  have step : ∀ x, P x → P (f x) := fun x hx => closed x _ hx (hf x hx).1
  have flip : ∀ x, P x → col (f x) = !(col x) := by
    intro x hx
    have hn := (hf x hx).2
    cases h₁ : col (f x) <;> cases h₂ : col x <;> simp_all
  exact ⟨f,fun x hx => (hf x hx).1,colored_closed_even_cycle f univ cover P col step flip v hv⟩

-- Exact finite graph criterion. A cycle witness includes distinct vertices
-- before the return, all in the given set, and actual directed edges.
def HasEvenCycle (E : V → V → Prop) (P : V → Prop) : Prop :=
  ∃ f : V → V, ∃ a : V, P a ∧ ∃ k : Nat, 0 < k ∧ k % 2 = 0 ∧
      walk f k a = a ∧
      (∀ j, j < k → P (walk f j a)) ∧
      (∀ j, j < k → E (walk f j a) (f (walk f j a))) ∧
      (∀ i j, i < k → j < k → walk f i a = walk f j a → i = j)

-- A partial coloring only needs opposite-colored witnesses among the
-- currently colored vertices. It can therefore be extended monotonically.
def PartialGood (root : V → Prop) (E : V → V → Prop)
    (P : V → Prop) (col : V → Bool) : Prop :=
  ∀ v, P v → root v → ∃ w, P w ∧ E v w ∧ col w ≠ col v

noncomputable def uncolored (univ : List V) (P : V → Prop) : List V := by
  classical
  exact univ.filter (fun v => !(decide (P v)))

theorem mem_uncolored (univ : List V) (P : V → Prop) (v : V) :
    v ∈ uncolored univ P ↔ v ∈ univ ∧ ¬ P v := by
  classical
  simp [uncolored]

theorem uncolored_nodup (univ : List V) (P : V → Prop) (hn : univ.Nodup) :
    (uncolored univ P).Nodup := by
  classical
  exact hn.filter _

theorem uncolored_decreases (univ : List V) (hn : univ.Nodup)
    (cover : ∀ v : V, v ∈ univ) (P Q : V → Prop)
    (incl : ∀ v, P v → Q v) (v : V) (hp : ¬ P v) (hq : Q v) :
    (uncolored univ Q).length < (uncolored univ P).length := by
  classical
  have hv : v ∈ uncolored univ P := (mem_uncolored univ P v).2 ⟨cover v,hp⟩
  have sub : uncolored univ Q ⊆ (uncolored univ P).erase v := by
    intro x hx
    obtain ⟨hu,hxq⟩ := (mem_uncolored univ Q x).1 hx
    have hxp : ¬ P x := fun h => hxq (incl x h)
    have hne : x ≠ v := by intro he; subst x; exact hxq hq
    exact (List.mem_erase_of_ne hne).2 ((mem_uncolored univ P x).2 ⟨hu,hxp⟩)
  have hl := List.Nodup.length_le_of_subset (uncolored_nodup univ Q hn) sub
  have he : ((uncolored univ P).erase v).length = (uncolored univ P).length - 1 := by
    rw [List.length_erase]; simp [hv]
  rw [he] at hl
  have hp0 : 0 < (uncolored univ P).length := List.length_pos_of_mem hv
  omega

theorem extend_one (root : V → Prop) (E : V → V → Prop)
    (P : V → Prop) (col : V → Bool) (good : PartialGood root E P col)
    (v : V) (hv : ¬ P v)
    (can : ¬ root v ∨ ∃ w, P w ∧ E v w) :
    ∃ Q : V → Prop, ∃ col' : V → Bool,
      (∀ x, P x → Q x) ∧ Q v ∧ PartialGood root E Q col' := by
  classical
  let Q : V → Prop := fun x => P x ∨ x = v
  have aux : ∀ b : Bool, (root v → ∃ w, P w ∧ E v w ∧ col w ≠ b) →
      PartialGood root E Q (fun x => if x = v then b else col x) := by
    intro b hb x hx hr
    rcases hx with hx | hx
    · obtain ⟨w,hw,he,hc⟩ := good x hx hr
      have hxne : x ≠ v := by intro h; subst x; exact hv hx
      have hwne : w ≠ v := by intro h; subst w; exact hv hw
      exact ⟨w,Or.inl hw,he,by simpa [hxne,hwne] using hc⟩
    · subst x
      obtain ⟨w,hw,he,hc⟩ := hb hr
      have hwne : w ≠ v := by intro h; subst w; exact hv hw
      exact ⟨w,Or.inl hw,he,by simpa [hwne] using hc⟩
  rcases can with hnr | ⟨w,hw,he⟩
  · exact ⟨Q,_,fun _ h => Or.inl h,Or.inr rfl,aux false (fun hr => False.elim (hnr hr))⟩
  · refine ⟨Q,_,fun _ h => Or.inl h,Or.inr rfl,aux (!(col w)) ?_⟩
    intro _
    exact ⟨w,hw,he,by cases col w <;> decide⟩

-- An even simple cycle entirely outside P can be added with alternating
-- colors; old colored vertices and all their witnesses are untouched.
theorem extend_cycle (root : V → Prop) (E : V → V → Prop)
    (P : V → Prop) (col : V → Bool) (good : PartialGood root E P col)
    (cyc : HasEvenCycle E (fun x => ¬ P x)) :
    ∃ Q : V → Prop, ∃ col' : V → Bool,
      (∀ x, P x → Q x) ∧ (∃ x, ¬ P x ∧ Q x) ∧ PartialGood root E Q col' := by
  classical
  obtain ⟨f,a,ha,k,hk,hev,hloop,hout,hedge,hinj⟩ := cyc
  let C : V → Prop := fun x => ∃ j : Nat, j < k ∧ walk f j a = x
  let Q : V → Prop := fun x => P x ∨ C x
  have hcnot : ∀ x, C x → ¬ P x := by
    intro x hx
    obtain ⟨j,hj,hxj⟩ := hx
    rw [← hxj]; exact hout j hj
  let col' : V → Bool := fun x => if h : C x then parityFlip (Classical.choose h) false else col x
  have cold : ∀ x, P x → col' x = col x := by
    intro x hx
    have hn : ¬ C x := fun hc => hcnot x hc hx
    simp [col',hn]
  have cnew : ∀ j, j < k → col' (walk f j a) = parityFlip j false := by
    intro j hj
    have hc : C (walk f j a) := ⟨j,hj,rfl⟩
    have hh := Classical.choose_spec hc
    have heq : Classical.choose hc = j := hinj _ _ hh.1 hj hh.2
    simp [col',hc,heq]
  refine ⟨Q,col',fun _ h => Or.inl h,⟨a,ha,Or.inr ⟨0,hk,rfl⟩⟩,?_⟩
  intro x hx hr
  rcases hx with hx | hx
  · obtain ⟨w,hw,he,hc⟩ := good x hx hr
    exact ⟨w,Or.inl hw,he,by rw [cold w hw,cold x hx]; exact hc⟩
  · obtain ⟨j,hj,hxj⟩ := hx
    subst x
    have hed := hedge j hj
    have hnext : f (walk f j a) = walk f (j+1) a := rfl
    by_cases hlt : j+1 < k
    · refine ⟨f (walk f j a),Or.inr ⟨j+1,hlt,hnext.symm⟩,hed,?_⟩
      rw [hnext,cnew _ hlt,cnew _ hj,parityFlip_succ]
      cases parityFlip j false <;> decide
    · have heq : j+1 = k := by omega
      have hret : f (walk f j a) = a := by rw [hnext,heq,hloop]
      refine ⟨f (walk f j a),Or.inr ⟨0,hk,hret.symm⟩,hed,?_⟩
      rw [hret,cnew j hj,← show walk f 0 a = a from rfl,cnew 0 hk]
      have hjodd : j % 2 ≠ 0 := by omega
      simp [parityFlip,hjodd]

-- The exact universal closed-set criterion, not merely a sufficient
-- certificate. Its graph hypothesis requires a simple even cycle in each
-- nonempty closed subset of assigned roots. A sink-SCC test is equivalent.
theorem even_closed_iff_split (univ : List V) (hn : univ.Nodup)
    (cover : ∀ v : V, v ∈ univ) (root : V → Prop) (E : V → V → Prop) :
    (∀ P : V → Prop, (∃ v, P v) → (∀ v, P v → root v) →
      (∀ v w, P v → E v w → P w) → HasEvenCycle E P) ↔
    ∃ col : V → Bool, Split root E col := by
  classical
  constructor
  · intro hyp
    let W : Nat → Prop := fun n => ∃ P : V → Prop, ∃ col : V → Bool,
      PartialGood root E P col ∧ (uncolored univ P).length = n
    have hw : ∃ n, W n := by
      refine ⟨_,(fun _ => False),(fun _ => false),?_,rfl⟩
      intro v hv; exact False.elim hv
    obtain ⟨n,⟨P,col,hgood,hlen⟩,hmin⟩ := least_nat_witness W hw
    have prohibit : ∀ Q : V → Prop, ∀ col' : V → Bool,
        (∀ x, P x → Q x) → (∃ x, ¬ P x ∧ Q x) →
        PartialGood root E Q col' → False := by
      intro Q col' hincl ⟨x,hx,hqx⟩ hg
      have hh := uncolored_decreases univ hn cover P Q hincl x hx hqx
      have hm := hmin _ ⟨Q,col',hg,rfl⟩
      omega
    have allp : ∀ v, P v := by
      intro v
      apply Classical.byContradiction
      intro hv
      have noextend : ∀ x, ¬ P x → root x ∧ ∀ w, E x w → ¬ P w := by
        intro x hx
        constructor
        · apply Classical.byContradiction
          intro hnr
          obtain ⟨Q,col',hi,hxq,hg⟩ := extend_one root E P col hgood x hx (Or.inl hnr)
          exact prohibit Q col' hi ⟨x,hx,hxq⟩ hg
        · intro w he hp
          obtain ⟨Q,col',hi,hxq,hg⟩ := extend_one root E P col hgood x hx (Or.inr ⟨w,hp,he⟩)
          exact prohibit Q col' hi ⟨x,hx,hxq⟩ hg
      have cyc := hyp (fun x => ¬ P x) ⟨v,hv⟩
        (fun x hx => (noextend x hx).1) (fun x w hx he => (noextend x hx).2 w he)
      obtain ⟨Q,col',hi,hx,hg⟩ := extend_cycle root E P col hgood cyc
      exact prohibit Q col' hi hx hg
    refine ⟨col,?_⟩
    intro v hv
    obtain ⟨w,_,he,hc⟩ := hgood v (allp v) hv
    exact ⟨w,he,hc⟩
  · rintro ⟨col,hs⟩ P ⟨v,hv⟩ hroot hclosed
    obtain ⟨f,hedge,a,ha,k,hk,hev,hloop,hout,hinj⟩ :=
      splitting_forces_even_cycle root E univ cover P hroot hclosed v hv col hs
    exact ⟨f,a,ha,k,hk,hev,hloop,hout,fun j hj => hedge _ (hout j hj),hinj⟩

#print axioms finite_repeat
#print axioms colored_closed_even_cycle
#print axioms reachability_certificate_splits
#print axioms splitting_forces_even_cycle
#print axioms extend_cycle
#print axioms even_closed_iff_split
end EvenSinkCritic
