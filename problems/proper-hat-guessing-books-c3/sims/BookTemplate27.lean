import BookNearThreshold27

/-! Literal recursive ordinary obstruction templates. All cardinalities are
list cardinalities, with explicit duplicate-freeness and membership bridges.
The outer extra label is on the first coordinate, equivalent to the paper's
last-coordinate convention by reversal. -/
namespace BookTemplate27
open BookNearThreshold27
set_option maxHeartbeats 0
set_option maxRecDepth 10000

def cube (d b : Nat) : Tuples := products (List.replicate d (List.range b))

def template : Nat → Tuples
  | 0 => []
  | 1 => []
  | 2 => cube 2 3
  | n+3 => cube (n+3) (n+3) ++ (template (n+2)).map (List.cons (n+3))

def T : Nat → Nat
  | 0 => 1
  | n+1 => T n + (n+1)^(n+1)

@[simp] theorem cube_mem_succ (d b : Nat) (t : Tuple) :
    t∈cube (d+1) b ↔ ∃ x<b, ∃ u∈cube d b, t=x::u := by
  simp [cube,List.replicate_succ]

theorem cube_nodup (d b : Nat) : (cube d b).Nodup := by
  apply nodup_products
  intro p hp
  have h : p=List.range b := List.eq_of_mem_replicate hp
  subst p
  exact List.nodup_range

theorem cube_length (d b : Nat) : (cube d b).length=b^d := by
  unfold cube
  rw [length_products_uniform b _ (by
    intro p hp
    rw [List.eq_of_mem_replicate hp,List.length_range])]
  simp

theorem cube_mono (d a b : Nat) (h : a≤b) : cube d a⊆cube d b := by
  induction d with
  | zero => simp [cube,products]
  | succ d ih =>
    intro t ht
    obtain ⟨x,hx,u,hu,rfl⟩ := (cube_mem_succ d a t).mp ht
    exact (cube_mem_succ d b _).mpr ⟨x,by omega,u,ih hu,rfl⟩

theorem template_subset (k : Nat) : template k⊆cube k (k+1) := by
  match k with
  | 0 => simp [template]
  | 1 => simp [template]
  | 2 => simp [template]
  | n+3 =>
    intro x hx
    rw [template] at hx
    rcases List.mem_append.mp hx with hx|hx
    · exact cube_mono _ _ _ (by omega) hx
    · obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hx
      exact (cube_mem_succ (n+2) (n+4) _).mpr
        ⟨n+3,by omega,y,cube_mono _ _ _ (by omega) (template_subset (n+2) hy),rfl⟩
termination_by k

theorem cube_frontFresh (d b z : Nat) (hz : b≤z) : frontFresh z (cube (d+1) b) := by
  intro t ht
  obtain ⟨x,hx,u,hu,rfl⟩ := (cube_mem_succ d b t).mp ht
  exact ⟨x,u,rfl,by omega⟩

theorem template_nodup (k : Nat) : (template k).Nodup := by
  match k with
  | 0 => simp [template]
  | 1 => simp [template]
  | 2 => exact cube_nodup _ _
  | n+3 =>
    rw [template,List.nodup_append]
    refine ⟨cube_nodup _ _,nodup_map_inj (template_nodup (n+2)) _ (by intro a b he;exact (List.cons.inj he).2),?_⟩
    intro a ha b hb he
    obtain ⟨x,hx,u,hu,rfl⟩ := (cube_mem_succ (n+2) (n+3) a).mp ha
    obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hb
    have h := (List.cons.inj he).1
    omega
termination_by k

theorem template_card (k : Nat) (hk : 2≤k) : (template k).length=T k+3 := by
  match k with
  | 0 => omega
  | 1 => omega
  | 2 => decide
  | n+3 =>
    rw [template,List.length_append,List.length_map,cube_length,template_card (n+2) (by omega)]
    change (n+3)^(n+3)+(T (n+2)+3) = T (n+2)+(n+3)^(n+3)+3
    omega
termination_by k

theorem project_zero_cube_contains (d b : Nat) (hb : 0<b) : cube d b⊆project 0 (cube (d+1) b) := by
  intro y hy
  exact mem_project.mpr ⟨0::y,(cube_mem_succ d b _).mpr ⟨0,hb,y,hy,rfl⟩,rfl⟩

theorem square_projSum (k : Nat) (hk : 0<k) : projSum k (cube k k)=k^k := by
  apply near_cube_projSum (List.replicate k (List.range k)) (cube k k) k hk
  · simp
  · intro p hp; rw [List.eq_of_mem_replicate hp,List.length_range]
  · intro p hp; rw [List.eq_of_mem_replicate hp]; exact List.nodup_range
  · exact cube_nodup _ _
  · exact List.Subset.refl _
  · rw [cube_length]; omega

theorem template_projSum (k : Nat) (hk : 2≤k) : projSum k (template k)=T k := by
  match k with
  | 0 => omega
  | 1 => omega
  | 2 => decide
  | n+3 =>
    rw [template,append_face_projSum (n+2) (n+3) (cube (n+3) (n+3)) (template (n+2))]
    · rw [square_projSum _ (by omega),template_projSum (n+2) (by omega)]
      change (n+3)^(n+3)+T (n+2)=T (n+2)+(n+3)^(n+3)
      omega
    · exact cube_frontFresh (n+2) (n+3) (n+3) (by omega)
    · intro t ht
      exact project_zero_cube_contains (n+2) (n+3) (by omega) (template_subset (n+2) ht)
termination_by k

/-- A projected slot has q distinct actual lifts in R. -/
def HasLifts (R : Tuples) (i : Nat) (y : Tuple) (q : Nat) : Prop :=
  ∃ L : Tuples, L.Nodup ∧ q≤L.length ∧ L⊆R ∧ ∀ x∈L, del i x=y

theorem HasLifts.mono {R S : Tuples} {i : Nat} {y : Tuple} {q : Nat}
    (h : HasLifts R i y q) (hs : R⊆S) : HasLifts S i y q := by
  obtain ⟨L,hnd,hl,hsub,hdel⟩ := h
  exact ⟨L,hnd,hl,fun _ hx => hs (hsub hx),hdel⟩

theorem HasLifts.cons {R S : Tuples} {i : Nat} {y : Tuple} {q z : Nat}
    (h : HasLifts R i y q) (hs : (R.map (List.cons z))⊆S) : HasLifts S (i+1) (z::y) q := by
  obtain ⟨L,hnd,hl,hsub,hdel⟩ := h
  refine ⟨L.map (List.cons z),nodup_map_inj hnd _ (by intro a b he;exact (List.cons.inj he).2),by simpa using hl,?_,?_⟩
  · intro a ha
    obtain ⟨b,hb,rfl⟩ := List.mem_map.mp ha
    exact hs (List.mem_map.mpr ⟨b,hsub hb,rfl⟩)
  · intro a ha
    obtain ⟨b,hb,rfl⟩ := List.mem_map.mp ha
    simp [del,hdel b hb]

theorem cube_lifts (d b i : Nat) (y : Tuple) (hi : i<d)
    (hy : y∈project i (cube d b)) : HasLifts (cube d b) i y b := by
  induction d generalizing i y with
  | zero => omega
  | succ d ih =>
    obtain ⟨x,hx,he⟩ := mem_project.mp hy
    obtain ⟨a,ha,u,hu,rfl⟩ := (cube_mem_succ d b x).mp hx
    cases i with
    | zero =>
      change u=y at he
      subst y
      refine ⟨(List.range b).map (fun c => c::u),nodup_map_inj List.nodup_range _ (by intro a b he;exact (List.cons.inj he).1),by simp,?_,?_⟩
      · intro t ht
        obtain ⟨c,hc,rfl⟩ := List.mem_map.mp ht
        exact (cube_mem_succ d b _).mpr ⟨c,List.mem_range.mp hc,u,hu,rfl⟩
      · intro t ht
        obtain ⟨c,hc,rfl⟩ := List.mem_map.mp ht
        rfl
    | succ i =>
      change a::del i u=y at he
      subst y
      have hl := ih i (del i u) (by omega) (mem_project.mpr ⟨u,hu,rfl⟩)
      apply HasLifts.cons hl
      intro t ht
      obtain ⟨v,hv,rfl⟩ := List.mem_map.mp ht
      exact (cube_mem_succ d b _).mpr ⟨a,ha,v,hv,rfl⟩

theorem HasLifts.weaken {R : Tuples} {i : Nat} {y : Tuple} {q q' : Nat}
    (h : HasLifts R i y q) (hq : q'≤q) : HasLifts R i y q' := by
  obtain ⟨L,hnd,hl,hsub,hdel⟩ := h
  exact ⟨L,hnd,Nat.le_trans hq hl,hsub,hdel⟩

/-- Every occupied labeled deletion fiber of the template has at least three
actual lifts. This is the combinatorial reason two holes preserve every slot. -/
theorem template_lifts (k i : Nat) (y : Tuple) (hk : 2≤k) (hi : i<k)
    (hy : y∈project i (template k)) : HasLifts (template k) i y 3 := by
  match k with
  | 0 => omega
  | 1 => omega
  | 2 => exact cube_lifts 2 3 i y hi hy
  | n+3 =>
    have hp : cube (n+3) (n+3)⊆template (n+3) := by
      intro t ht; exact List.mem_append.mpr (Or.inl ht)
    obtain ⟨t,ht,he⟩ := mem_project.mp hy
    rw [template] at ht
    rcases List.mem_append.mp ht with ht|ht
    · have h := cube_lifts (n+3) (n+3) i y hi (mem_project.mpr ⟨t,ht,he⟩)
      exact HasLifts.mono (HasLifts.weaken h (by omega)) hp
    · obtain ⟨u,hu,rfl⟩ := List.mem_map.mp ht
      cases i with
      | zero =>
        change u=y at he
        subst y
        have hy' := project_zero_cube_contains (n+2) (n+3) (by omega) (template_subset (n+2) hu)
        have h := cube_lifts (n+3) (n+3) 0 u (by omega) hy'
        exact HasLifts.mono (HasLifts.weaken h (by omega)) hp
      | succ i =>
        change (n+3)::del i u=y at he
        subst y
        have h := template_lifts (n+2) i (del i u) (by omega) (by omega) (mem_project.mpr ⟨u,hu,rfl⟩)
        apply HasLifts.cons h
        intro t ht; exact List.mem_append.mpr (Or.inr ht)
termination_by k

/-- General counting bridge: fewer than q deletions cannot erase a slot with
q distinct lifts. This does not assume product structure. -/
theorem slot_survives {R P : Tuples} {i q : Nat} {y : Tuple}
    (h : HasLifts R i y q) (hnd : P.Nodup) (hsub : P⊆R)
    (hsize : R.length<P.length+q) : y∈project i P := by
  obtain ⟨L,hL,hcard,hls,hdel⟩ := h
  apply Classical.byContradiction
  intro hn
  have hdis : ∀ a∈P,∀ b∈L,a≠b := by
    intro a ha b hb he
    subst b
    exact hn (mem_project.mpr ⟨a,ha,hdel a hb⟩)
  have hap := List.nodup_append.mpr ⟨hnd,hL,hdis⟩
  have hs : P++L⊆R := by
    intro x hx
    exact (List.mem_append.mp hx).elim (fun h => hsub h) (fun h => hls h)
  have hc := hap.length_le_of_subset hs
  simp at hc
  omega

theorem template_projection_preserved (k i : Nat) (P : Tuples)
    (hk : 2≤k) (hi : i<k) (hnd : P.Nodup) (hsub : P⊆template k)
    (hsize : (template k).length<P.length+3) :
    (project i P).length=(project i (template k)).length := by
  apply length_equal_of_mutual_subset (project_nodup _ _) (project_nodup _ _)
  · exact projection_subset hsub i
  · intro y hy
    exact slot_survives (template_lifts k i y hk hi hy) hnd hsub hsize

/-- Every actual template subset with at most two missing tuples has exactly
T_k occupied labeled slots and therefore the claimed positive deficiency. -/
theorem template_threshold (k t : Nat) (P : Tuples) (hk : 2≤k)
    (ht : 1≤t ∧ t≤3) (hnd : P.Nodup) (hsub : P⊆template k)
    (hcard : P.length=T k+t) : projSum k P=T k := by
  have hsize : (template k).length<P.length+3 := by rw [template_card k hk,hcard]; omega
  have hm : (List.range k).map (fun i => (project i P).length) =
      (List.range k).map (fun i => (project i (template k)).length) := by
    apply List.map_congr_left
    intro i hi
    exact template_projection_preserved k i P hk (List.mem_range.mp hi) hnd hsub hsize
  unfold projSum
  rw [hm,←projSum,template_projSum k hk]


def fiberList (R : Tuples) (i : Nat) (y : Tuple) : Tuples := R.filter (fun x => del i x == y)
def fiberCount (R : Tuples) (i : Nat) (y : Tuple) : Nat := (fiberList R i y).length

@[simp] theorem mem_fiberList {R : Tuples} {i : Nat} {y x : Tuple} :
    x∈fiberList R i y ↔ x∈R ∧ del i x=y := by
  simp [fiberList]

theorem fiber_ge_of_lifts {R : Tuples} {i q : Nat} {y : Tuple}
    (h : HasLifts R i y q) : q≤fiberCount R i y := by
  obtain ⟨L,hnd,hl,hs,hd⟩ := h
  have hsub : L⊆fiberList R i y := by
    intro x hx
    exact mem_fiberList.mpr ⟨hs hx,hd x hx⟩
  exact Nat.le_trans hl (hnd.length_le_of_subset hsub)

theorem fiberCount_pos {R : Tuples} {i : Nat} {y : Tuple} : 0<fiberCount R i y ↔ y∈project i R := by
  unfold fiberCount
  rw [List.length_pos_iff_exists_mem,mem_project]
  simp

theorem fiberCount_template_ge (k i : Nat) (y : Tuple) (hk : 2≤k) (hi : i<k)
    (hy : y∈project i (template k)) : 3≤fiberCount (template k) i y :=
  fiber_ge_of_lifts (template_lifts k i y hk hi hy)

theorem fiberCount_perm {R S : Tuples} (h : R.Perm S) (i : Nat) (y : Tuple) :
    fiberCount R i y=fiberCount S i y :=
  (h.filter (fun x => del i x == y)).length_eq

theorem fiberCount_append_two (R : Tuples) (u v : Tuple) (i : Nat) (y : Tuple) :
    fiberCount (R++[u,v]) i y = fiberCount R i y +
      (if del i u=y then 1 else 0) + (if del i v=y then 1 else 0) := by
  by_cases hu : del i u=y <;> by_cases hv : del i v=y <;>
    simp [fiberCount,fiberList,hu,hv,List.filter_append,Nat.add_assoc]

def HasSingleton (k : Nat) (P : Tuples) : Prop := ∃ i<k, ∃ y, fiberCount P i y=1

def ForbiddenPair (k : Nat) (u v : Tuple) : Prop :=
  ∃ i<k, del i u=del i v ∧ fiberCount (template k) i (del i u)=3

/-- The forbidden pair criterion for two literal holes. Permutation of a
Nodup template with P ++ [u,v] certifies that these are exactly its holes. -/
theorem template_two_holes_singleton_iff (k : Nat) (P : Tuples) (u v : Tuple)
    (hk : 2≤k) (hperm : (template k).Perm (P++[u,v])) :
    HasSingleton k P ↔ ForbiddenPair k u v := by
  constructor
  · rintro ⟨i,hi,y,hs⟩
    have hp : y∈project i P := fiberCount_pos.mp (by omega)
    have hsub : P⊆template k := by
      intro x hx
      exact hperm.mem_iff.mpr (List.mem_append.mpr (Or.inl hx))
    have hmin := fiberCount_template_ge k i y hk hi (projection_subset hsub i hp)
    have h := (fiberCount_perm hperm i y).trans (fiberCount_append_two P u v i y)
    rw [hs] at h
    by_cases hu : del i u=y <;> by_cases hv : del i v=y <;> simp [hu,hv] at h
    · exact ⟨i,hi,hu.trans hv.symm,by rw [hu]; omega⟩
    · omega
    · omega
    · omega
  · rintro ⟨i,hi,he,hthree⟩
    have h := (fiberCount_perm hperm i (del i u)).trans (fiberCount_append_two P u v i (del i u))
    rw [hthree] at h
    simp [←he] at h
    exact ⟨i,hi,del i u,by omega⟩

theorem lifts_of_fiberCount {R : Tuples} {i q : Nat} {y : Tuple}
    (hnd : R.Nodup) (h : q≤fiberCount R i y) : HasLifts R i y q := by
  refine ⟨fiberList R i y,List.Nodup.sublist List.filter_sublist hnd,h,?_,?_⟩
  · intro x hx; exact (mem_fiberList.mp hx).1
  · intro x hx; exact (mem_fiberList.mp hx).2

theorem sum_le_of_mem_le (xs : List Nat) (f g : Nat→Nat)
    (h : ∀ i∈xs,f i≤g i) : (xs.map f).sum≤(xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have h1 := h a (by simp)
    have h2 := ih (by intro i hi;exact h i (by simp [hi]))
    simp; omega

theorem sum_lt_of_mem_lt (xs : List Nat) (f g : Nat→Nat)
    (h : ∀ i∈xs,f i≤g i) (j : Nat) (hj : j∈xs) (hlt : f j<g j) :
    (xs.map f).sum<(xs.map g).sum := by
  induction xs with
  | nil => simp at hj
  | cons a xs ih =>
    have h1 := h a (by simp)
    have hrest : ∀ i∈xs,f i≤g i := by intro i hi;exact h i (by simp [hi])
    rcases List.mem_cons.mp hj with he|hm
    · subst j
      have hs := sum_le_of_mem_le xs f g hrest
      simp;omega
    · have hs := ih hrest hm
      simp;omega

theorem projSum_lt_of_lost_slot {P R : Tuples} {k i : Nat} {y : Tuple}
    (hsub : R⊆P) (hi : i<k) (hy : y∈project i P) (hn : y∉project i R) :
    projSum k R<projSum k P := by
  unfold projSum
  apply sum_lt_of_mem_lt _ _ _ (by
    intro j hj
    exact (project_nodup j R).length_le_of_subset (projection_subset hsub j)) i (List.mem_range.mpr hi)
  have hnd : (y::project i R).Nodup := List.nodup_cons.mpr ⟨hn,project_nodup _ _⟩
  have hs : y::project i R⊆project i P := by
    intro x hx
    rcases List.mem_cons.mp hx with he|hm
    · subst x;exact hy
    · exact projection_subset hsub i hm
  have hc := hnd.length_le_of_subset hs
  simp at hc
  omega

/-- Inclusion-minimality, formulated on actual finite sets represented by
Nodup lists. Subsets with the same cardinality are the same finite set. -/
def MinimalAt (k t : Nat) (P : Tuples) : Prop :=
  P.Nodup ∧ projSum k P+t≤P.length ∧
  ∀ R : Tuples, R.Nodup → R⊆P → R.length<P.length → R.length<projSum k R+t

/-- At the next cardinality above an ordinary minimum obstruction, the only
possible proper obstruction is a one-tuple deletion. The prior ordinary
threshold lower bound is stated explicitly as hsmall, not axiomatized. -/
theorem next_minimal_iff_no_singleton (k : Nat) (P : Tuples)
    (hnd : P.Nodup) (hcard : P.length=T k+1) (hproj : projSum k P=T k)
    (hsmall : ∀ R : Tuples,R.Nodup → R⊆P → R.length<T k → R.length≤projSum k R) :
    MinimalAt k 1 P ↔ ¬HasSingleton k P := by
  constructor
  · intro hmin hs
    obtain ⟨i,hi,y,hf⟩ := hs
    obtain ⟨a,ha⟩ := List.length_eq_one_iff.mp hf
    have ham : a∈fiberList P i y := by rw [ha];simp
    have hmem := (mem_fiberList.mp ham).1
    have hdel := (mem_fiberList.mp ham).2
    let R := P.erase a
    have hrnd : R.Nodup := hnd.erase a
    have hsub : R⊆P := List.erase_subset
    have hrc : R.length=T k := by simp [R,List.length_erase_of_mem hmem,hcard]
    have hnot : y∉project i R := by
      intro hy
      obtain ⟨b,hb,hbdel⟩ := mem_project.mp hy
      have hbf : b∈fiberList P i y := mem_fiberList.mpr ⟨hsub hb,hbdel⟩
      rw [ha] at hbf
      have he : b=a := by simpa using hbf
      subst b
      exact hnd.not_mem_erase hb
    have hlt := projSum_lt_of_lost_slot hsub hi (mem_project.mpr ⟨a,hmem,hdel⟩) hnot
    have hmin' := hmin.2.2 R hrnd hsub (by omega)
    omega
  · intro hn
    refine ⟨hnd,by omega,?_⟩
    intro R hrnd hsub hlt
    by_cases hsmall' : R.length<T k
    · have hh := hsmall R hrnd hsub hsmall';omega
    · have hrc : R.length=T k := by omega
      have hsize : P.length<R.length+2 := by omega
      have hpres : ∀ i∈List.range k,(project i R).length=(project i P).length := by
        intro i hi
        apply length_equal_of_mutual_subset (project_nodup _ _) (project_nodup _ _)
        · exact projection_subset hsub i
        · intro y hy
          have hp : 0<fiberCount P i y := fiberCount_pos.mpr hy
          have hneq : fiberCount P i y≠1 := by
            intro he
            exact hn ⟨i,List.mem_range.mp hi,y,he⟩
          exact slot_survives (lifts_of_fiberCount hnd (by omega : 2≤fiberCount P i y)) hrnd hsub hsize
      have hsum : projSum k R=projSum k P := by
        unfold projSum
        rw [show (List.range k).map (fun i => (project i R).length) =
          (List.range k).map (fun i => (project i P).length) from List.map_congr_left hpres]
      omega

/-- Complete kernel-checked converse at t=1, conditional only on the explicit
prior ordinary threshold bound. The two missing tuples are actual elements
of the recursive finite template, not abstract sizes. -/
theorem template_two_holes_minimal_iff (k : Nat) (P : Tuples) (u v : Tuple)
    (hk : 2≤k) (hperm : (template k).Perm (P++[u,v]))
    (hsmall : ∀ R : Tuples,R.Nodup → R⊆P → R.length<T k → R.length≤projSum k R) :
    MinimalAt k 1 P ↔ ¬ForbiddenPair k u v := by
  have hnd : P.Nodup := (List.nodup_append.mp (hperm.nodup_iff.mp (template_nodup k))).1
  have hsub : P⊆template k := by
    intro x hx;exact hperm.mem_iff.mpr (List.mem_append.mpr (Or.inl hx))
  have hc := hperm.length_eq
  rw [template_card k hk] at hc
  simp at hc
  have hcard : P.length=T k+1 := by omega
  have hproj := template_threshold k 1 P hk (by omega) hnd hsub hcard
  rw [next_minimal_iff_no_singleton k P hnd hcard hproj hsmall,template_two_holes_singleton_iff k P u v hk hperm]

#print axioms template_card
#print axioms template_nodup
#print axioms template_projSum
#print axioms template_lifts
#print axioms template_threshold
#print axioms template_two_holes_singleton_iff
#print axioms next_minimal_iff_no_singleton
#print axioms template_two_holes_minimal_iff
end BookTemplate27
