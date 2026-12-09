import Std

namespace IndependentBipartiteAgent37

universe u
variable {α : Type u}

/-- Adjacent consecutive pairs of a vertex list are the matching edges. -/
inductive Pairing (ok : α → α → Prop) : List α → Prop where
  | nil : Pairing ok []
  | cons {x y : α} {l : List α} : ok x y → Pairing ok l → Pairing ok (x::y::l)

/-- With a nodup universe, this is a perfect matching using allowed edges. -/
def HasMatching (ok : α → α → Prop) (V : List α) : Prop :=
  ∃ L, L.Perm V ∧ Pairing ok L

/-- For odd universes, exactly one vertex is unmatched. -/
def HasNearMatching (ok : α → α → Prop) (V : List α) (canLeave : α → Prop) : Prop :=
  ∃ v L, (v::L).Perm V ∧ canLeave v ∧ Pairing ok L

theorem pairing_append {ok : α → α → Prop} {L M : List α}
    (hL : Pairing ok L) (hM : Pairing ok M) : Pairing ok (L++M) := by
  induction hL with
  | nil => simpa using hM
  | cons hxy _ ih => exact Pairing.cons hxy ih

theorem matching_append {ok : α → α → Prop} {V W : List α}
    (hV : HasMatching ok V) (hW : HasMatching ok W) : HasMatching ok (V++W) := by
  obtain ⟨L,hL,pL⟩ := hV
  obtain ⟨M,hM,pM⟩ := hW
  exact ⟨L++M,hL.append hM,pairing_append pL pM⟩

theorem matching_perm {ok : α → α → Prop} {V W : List α}
    (hV : HasMatching ok V) (hp : V.Perm W) : HasMatching ok W := by
  obtain ⟨L,hL,pL⟩ := hV
  exact ⟨L,hL.trans hp,pL⟩

theorem cross_matching (ok : α → α → Prop) (X Y : List α)
    (hlen : X.length=Y.length) (hcross : ∀ x ∈ X, ∀ y ∈ Y, ok x y) :
    HasMatching ok (X++Y) := by
  induction X generalizing Y with
  | nil =>
    have hy : Y=[] := by simpa using hlen.symm
    subst Y
    exact ⟨[],List.Perm.nil,Pairing.nil⟩
  | cons x X ih =>
    cases Y with
    | nil => simp at hlen
    | cons y Y =>
      have hlen' : X.length=Y.length := by simpa using hlen
      obtain ⟨L,hL,pL⟩ := ih Y hlen' (by
        intro a ha b hb
        exact hcross a (by simp [ha]) b (by simp [hb]))
      refine ⟨x::y::L, ?_, Pairing.cons (hcross x (by simp) y (by simp)) pL⟩
      exact List.Perm.cons x ((List.Perm.cons y hL).trans List.perm_middle.symm)

/-- Pair a list in its given order when all its distinct vertices are allowed. -/
theorem complete_pairing (ok : α → α → Prop) (L : List α)
    (hn : L.Nodup) (he : L.length%2=0)
    (hc : ∀ x ∈ L, ∀ y ∈ L, x≠y → ok x y) : Pairing ok L := by
  cases L with
  | nil => exact Pairing.nil
  | cons x L =>
    cases L with
    | nil => simp at he
    | cons y L =>
      have hxy : x≠y := by
        have hx := (List.nodup_cons.mp hn).1
        intro h
        apply hx
        simp [h]
      refine Pairing.cons (hc x (by simp) y (by simp) hxy) ?_
      apply complete_pairing ok L
      · exact (List.nodup_cons.mp (List.nodup_cons.mp hn).2).2
      · simp at he
        omega
      · intro a ha b hb hab
        exact hc a (by simp [ha]) b (by simp [hb]) hab
termination_by L.length

theorem complete_matching (ok : α → α → Prop) (L : List α)
    (hn : L.Nodup) (he : L.length%2=0)
    (hc : ∀ x ∈ L, ∀ y ∈ L, x≠y → ok x y) : HasMatching ok L :=
  ⟨L,List.Perm.refl _,complete_pairing ok L hn he hc⟩

theorem complete_near_matching (ok : α → α → Prop) (L : List α)
    (hn : L.Nodup) (he : L.length%2=1)
    (hc : ∀ x ∈ L, ∀ y ∈ L, x≠y → ok x y)
    (hl : ∀ x∈L, canLeave x) : HasNearMatching ok L canLeave := by
  cases L with
  | nil => simp at he
  | cons v L =>
    refine ⟨v,L,List.Perm.refl _,hl v (by simp),?_⟩
    apply complete_pairing ok L (List.nodup_cons.mp hn).2
    · simp at he
      omega
    · intro a ha b hb hab
      exact hc a (by simp [ha]) b (by simp [hb]) hab

/-- The matching edge relation of a paired list, including both orientations. -/
def PairEdge (L : List α) (x y : α) : Prop :=
  match L with
  | a::b::t => (x=a ∧ y=b) ∨ (x=b ∧ y=a) ∨ PairEdge t x y
  | _ => False

theorem edge_symm (L : List α) {x y : α} (h : PairEdge L x y) : PairEdge L y x := by
  cases L with
  | nil => exact False.elim h
  | cons a L =>
    cases L with
    | nil => exact False.elim h
    | cons b L =>
      change (x=a ∧ y=b) ∨ (x=b ∧ y=a) ∨ PairEdge L x y at h
      change (y=a ∧ x=b) ∨ (y=b ∧ x=a) ∨ PairEdge L y x
      rcases h with h|h|h
      · exact Or.inr (Or.inl ⟨h.2,h.1⟩)
      · exact Or.inl ⟨h.2,h.1⟩
      · exact Or.inr (Or.inr (edge_symm L h))
termination_by L.length

theorem edge_allowed {ok : α → α → Prop} (hs : ∀ x y, ok x y → ok y x)
    {L : List α} (hp : Pairing ok L) {x y : α} (he : PairEdge L x y) : ok x y := by
  induction hp with
  | nil => exact False.elim he
  | @cons a b L hab _ ih =>
    change (x=a ∧ y=b) ∨ (x=b ∧ y=a) ∨ PairEdge L x y at he
    rcases he with h|h|h
    · simpa [h.1,h.2] using hab
    · simpa [h.1,h.2] using hs a b hab
    · exact ih h

theorem vertex_partner {ok : α → α → Prop} {L : List α} (hp : Pairing ok L)
    {x : α} (hx : x∈L) : ∃ y, y∈L ∧ PairEdge L x y := by
  induction hp with
  | nil => simp at hx
  | @cons a b L hab _ ih =>
    simp only [List.mem_cons] at hx
    rcases hx with h|h|h
    · exact ⟨b,by simp,by simp [PairEdge,h]⟩
    · exact ⟨a,by simp,by simp [PairEdge,h]⟩
    · obtain ⟨y,hy,hy'⟩ := ih h
      exact ⟨y,by simp [hy],Or.inr (Or.inr hy')⟩

/-- Actual complement edges, with no D-D edge and every uncovered U endpoint
paired into D. D and U need not be side-homogeneous. -/
def Allowed (adj : α → α → Prop) (D U : List α) (x y : α) : Prop :=
  x≠y ∧ ¬adj x y ∧ ¬(x∈D ∧ y∈D) ∧ (x∈U → y∈D) ∧ (y∈U → x∈D)

def Indep (adj : α → α → Prop) (D : List α) : Prop :=
  ∀ x∈D, ∀ y∈D, ¬adj x y

def Dominates (adj : α → α → Prop) (D V : List α) : Prop :=
  ∀ x∈V, x∈D ∨ ∃ d, d∈D ∧ adj d x

def Augment (adj : α → α → Prop) (L : List α) (x y : α) : Prop :=
  adj x y ∨ PairEdge L x y

theorem allowed_symm {adj : α → α → Prop} {D U : List α}
    (hs : ∀ x y, adj x y → adj y x) (x y : α) :
    Allowed adj D U x y → Allowed adj D U y x := by
  rintro ⟨hne,hn,hi,hu,hv⟩
  exact ⟨Ne.symm hne,fun h => hn (hs _ _ h),fun h => hi ⟨h.2,h.1⟩,hv,hu⟩

theorem augmentation_sound {adj : α → α → Prop} {D U V L : List α}
    (hs : ∀ x y, adj x y → adj y x) (hi : Indep adj D)
    (hp : Pairing (Allowed adj D U) L)
    (hU : ∀ x∈U, x∈L)
    (hcov : ∀ x∈V, x∈U ∨ x∈D ∨ ∃ d, d∈D ∧ adj d x) :
    Indep (Augment adj L) D ∧ Dominates (Augment adj L) D V := by
  constructor
  · intro x hx y hy hxy
    rcases hxy with hxy|hxy
    · exact hi x hx y hy hxy
    · have h := edge_allowed (allowed_symm hs) hp hxy
      exact h.2.2.1 ⟨hx,hy⟩
  · intro x hx
    rcases hcov x hx with hu|hd|⟨d,hd,had⟩
    · obtain ⟨d,_,hed⟩ := vertex_partner hp (hU x hu)
      have h := edge_allowed (allowed_symm hs) hp hed
      exact Or.inr ⟨d,h.2.2.2.1 hu,Or.inr (edge_symm L hed)⟩
    · exact Or.inl hd
    · exact Or.inr ⟨d,hd,Or.inl had⟩

/-- Explicit cyclic derangement of every finite set of at least two centers. -/
def nextFin {s : Nat} (hs : 2≤s) (i : Fin s) : Fin s :=
  ⟨if i.val+1<s then i.val+1 else 0, by split <;> omega⟩

theorem nextFin_ne {s : Nat} (hs : 2≤s) (i : Fin s) : nextFin hs i ≠ i := by
  intro h
  have h' := congrArg Fin.val h
  simp [nextFin] at h'
  split at h' <;> omega

theorem nextFin_injective {s : Nat} (hs : 2≤s) {i j : Fin s}
    (h : nextFin hs i = nextFin hs j) : i=j := by
  have h' := congrArg Fin.val h
  simp [nextFin] at h'
  split at h' <;> split at h' <;> apply Fin.ext <;> omega

theorem private_derangement {ok : α → α → Prop} {s : Nat} (hs : 2≤s) (center priv : Fin s → α)
    (hpriv : ∀ i j, i≠j → ok (center i) (priv j))
    (hinj : ∀ i j, priv i=priv j → i=j) :
    ∃ f : Fin s → α, (∀ i, ok (center i) (f i)) ∧ (∀ i j, f i=f j → i=j) := by
  refine ⟨fun i => priv (nextFin hs i),?_,?_⟩
  · intro i
    exact hpriv i (nextFin hs i) (Ne.symm (nextFin_ne hs i))
  · intro i j h
    exact nextFin_injective hs (hinj _ _ h)

/-- The vertex permutation actually consumes each vertex exactly once. -/
theorem edge_mem (L : List α) {x y : α} (h : PairEdge L x y) : x∈L ∧ y∈L := by
  cases L with
  | nil => exact False.elim h
  | cons a L =>
    cases L with
    | nil => exact False.elim h
    | cons b L =>
      change (x=a ∧ y=b) ∨ (x=b ∧ y=a) ∨ PairEdge L x y at h
      rcases h with h|h|h
      · simp [h.1,h.2]
      · simp [h.1,h.2]
      · have h' := edge_mem L h
        simp [h'.1,h'.2]
termination_by L.length

theorem partner_unique (L : List α) (hn : L.Nodup) {x y z : α}
    (hy : PairEdge L x y) (hz : PairEdge L x z) : y=z := by
  cases L with
  | nil => exact False.elim hy
  | cons a L =>
    cases L with
    | nil => exact False.elim hy
    | cons b L =>
      have ha := (List.nodup_cons.mp hn).1
      have hb := (List.nodup_cons.mp (List.nodup_cons.mp hn).2).1
      have htail := (List.nodup_cons.mp (List.nodup_cons.mp hn).2).2
      have hab : a≠b := by intro h; exact ha (by simp [h])
      have hna : a∉L := fun h => ha (by simp [h])
      change (x=a ∧ y=b) ∨ (x=b ∧ y=a) ∨ PairEdge L x y at hy
      change (x=a ∧ z=b) ∨ (x=b ∧ z=a) ∨ PairEdge L x z at hz
      rcases hy with hy|hy|hy <;> rcases hz with hz|hz|hz
      · exact hy.2.trans hz.2.symm
      · exact False.elim (hab (hy.1.symm.trans hz.1))
      · exact False.elim (hna (hy.1 ▸ (edge_mem L hz).1))
      · exact False.elim (hab (hz.1.symm.trans hy.1))
      · exact hy.2.trans hz.2.symm
      · exact False.elim (hb (hy.1 ▸ (edge_mem L hz).1))
      · exact False.elim (hna (hz.1 ▸ (edge_mem L hy).1))
      · exact False.elim (hb (hz.1 ▸ (edge_mem L hy).1))
      · exact partner_unique L htail hy hz
termination_by L.length

/-- A semantic perfect matching plus independent domination, not just a count. -/
theorem perfect_augmentation {adj : α → α → Prop} {D U V : List α}
    (hn : V.Nodup) (hs : ∀ x y, adj x y → adj y x) (hi : Indep adj D)
    (hUV : ∀ x∈U, x∈V)
    (hcov : ∀ x∈V, x∈U ∨ x∈D ∨ ∃ d, d∈D ∧ adj d x)
    (hm : HasMatching (Allowed adj D U) V) :
    ∃ L, L.Perm V ∧ Pairing (Allowed adj D U) L ∧
      (∀ x∈V, ∃ y, y∈V ∧ x≠y ∧ ¬adj x y ∧ PairEdge L x y ∧
        ∀ z, PairEdge L x z → z=y) ∧
      Indep (Augment adj L) D ∧ Dominates (Augment adj L) D V := by
  obtain ⟨L,hp,hpair⟩ := hm
  have hL : L.Nodup := hp.symm.nodup hn
  refine ⟨L,hp,hpair,?_,?_⟩
  · intro x hx
    obtain ⟨y,hy,hed⟩ := vertex_partner hpair (hp.mem_iff.mpr hx)
    have h := edge_allowed (allowed_symm hs) hpair hed
    exact ⟨y,hp.mem_iff.mp hy,h.1,h.2.1,hed,fun z hz => partner_unique L hL hz hed⟩
  · exact augmentation_sound hs hi hpair (fun x hx => hp.mem_iff.mpr (hUV x hx)) hcov

/-- Literal residual matching for a prescribed same-side allocation. The
five input lists are disjoint by the nodup universe; all selected centers
are matched, every U is used, and residual cliques are paired internally. -/
theorem allocated_matching (ok : α → α → Prop) (DA DB U QA QB : List α) (i j : Nat)
    (hn : (DA++DB++U++QA++QB).Nodup)
    (hiD : i≤DA.length) (hjD : j≤DB.length)
    (hiQ : i≤QA.length) (hjQ : j≤QB.length)
    (hcount : DA.length+DB.length=U.length+i+j)
    (hpA : (QA.length-i)%2=0) (hpB : (QB.length-j)%2=0)
    (hDU : ∀ d∈DA++DB, ∀ u∈U, ok d u)
    (hA : ∀ d∈DA, ∀ q∈QA, ok d q)
    (hB : ∀ d∈DB, ∀ q∈QB, ok d q)
    (hQA : ∀ q∈QA, ∀ r∈QA, q≠r → ok q r)
    (hQB : ∀ q∈QB, ∀ r∈QB, q≠r → ok q r) :
    HasMatching ok (DA++DB++U++QA++QB) := by
  have hma := cross_matching ok (DA.take i) (QA.take i) (by
    simp [List.length_take, Nat.min_eq_left hiD, Nat.min_eq_left hiQ]) (by
    intro d hd q hq
    exact hA d (List.mem_of_mem_take hd) q (List.mem_of_mem_take hq))
  have hmb := cross_matching ok (DB.take j) (QB.take j) (by
    simp [List.length_take, Nat.min_eq_left hjD, Nat.min_eq_left hjQ]) (by
    intro d hd q hq
    exact hB d (List.mem_of_mem_take hd) q (List.mem_of_mem_take hq))
  have hmu := cross_matching ok (DA.drop i++DB.drop j) U (by
    simp only [List.length_append,List.length_drop]
    omega) (by
    intro d hd u hu
    rw [List.mem_append] at hd
    exact hDU d (List.mem_append.mpr (hd.elim (fun h => Or.inl (List.mem_of_mem_drop h))
      (fun h => Or.inr (List.mem_of_mem_drop h)))) u hu)
  have hnQA : QA.Nodup := (List.nodup_append.mp (List.nodup_append.mp hn).1).2.1
  have hnQB : QB.Nodup := (List.nodup_append.mp hn).2.1
  have hmrA := complete_matching ok (QA.drop i) ((List.drop_sublist i QA).nodup hnQA)
    (by simpa using hpA) (by
      intro q hq r hr hne
      exact hQA q (List.mem_of_mem_drop hq) r (List.mem_of_mem_drop hr) hne)
  have hmrB := complete_matching ok (QB.drop j) ((List.drop_sublist j QB).nodup hnQB)
    (by simpa using hpB) (by
      intro q hq r hr hne
      exact hQB q (List.mem_of_mem_drop hq) r (List.mem_of_mem_drop hr) hne)
  have hm := matching_append (matching_append (matching_append (matching_append hma hmb) hmu) hmrA) hmrB
  apply matching_perm hm
  let block : Nat → List α := fun k => match k with
    | 0 => DA.take i
    | 1 => DA.drop i
    | 2 => DB.take j
    | 3 => DB.drop j
    | 4 => U
    | 5 => QA.take i
    | 6 => QA.drop i
    | 7 => QB.take j
    | _ => QB.drop j
  have hindex : ([0,5,2,7,1,3,4,6,8] : List Nat).Perm [0,1,2,3,4,5,6,7,8] := by decide
  have hp := (hindex.map block).flatten
  -- First normalize the matching's concatenation, then reassemble take/drop.
  have hp' : (((((DA.take i++QA.take i)++(DB.take j++QB.take j))++
    ((DA.drop i++DB.drop j)++U))++QA.drop i)++QB.drop j).Perm
      ((DA.take i++DA.drop i)++(DB.take j++DB.drop j)++U++
        (QA.take i++QA.drop i)++(QB.take j++QB.drop j)) := by
    simpa only [List.map_cons,List.map_nil,List.flatten_cons,List.flatten_nil,block,List.append_nil,List.append_assoc] using hp
  simpa only [List.take_append_drop] using hp'

#print axioms cross_matching
#print axioms complete_near_matching
#print axioms augmentation_sound
#print axioms private_derangement
#print axioms perfect_augmentation
#print axioms allocated_matching

end IndependentBipartiteAgent37
