import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace GridWellSplitting24

abbrev V := Nat × Nat

def grid (m n : Nat) : List V :=
  (List.range m).flatMap fun i => (List.range n).map fun j => (i,j)

theorem nodup_map_of_inj {α β : Type} (xs : List α) (f : α → β)
    (hn : xs.Nodup) (hi : ∀ a ∈ xs, ∀ b ∈ xs, f a = f b → a = b) :
    (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    obtain ⟨hx, hxs⟩ := List.nodup_cons.mp hn
    simp only [List.map_cons, List.nodup_cons]
    constructor
    · intro hm
      obtain ⟨y,hy,he⟩ := List.mem_map.mp hm
      exact hx (hi y (by simp [hy]) x (by simp) he ▸ hy)
    · exact ih hxs (fun a ha b hb => hi a (by simp [ha]) b (by simp [hb]))

theorem nodup_product_rows (rs cs : List Nat) (hr : rs.Nodup) (hc : cs.Nodup) :
    (rs.flatMap fun i => cs.map fun j => (i,j)).Nodup := by
  induction rs with
  | nil => simp
  | cons r rs ih =>
    obtain ⟨hn,hs⟩ := List.nodup_cons.mp hr
    rw [List.flatMap_cons, List.nodup_append]
    refine ⟨nodup_map_of_inj cs (fun j => (r,j)) hc (fun a _ b _ he => congrArg Prod.snd he), ih hs, ?_⟩
    intro a ha b hb he
    obtain ⟨j,hj,haj⟩ := List.mem_map.mp ha
    obtain ⟨i,hi,hb'⟩ := List.mem_flatMap.mp hb
    obtain ⟨k,hk,hbk⟩ := List.mem_map.mp hb'
    have eq : r = i := congrArg Prod.fst (haj.trans (he.trans hbk.symm))
    exact hn (eq.symm ▸ hi)

theorem grid_nodup (m n : Nat) : (grid m n).Nodup :=
  nodup_product_rows _ _ List.nodup_range List.nodup_range

theorem mem_grid (m n i j : Nat) : (i,j) ∈ grid m n ↔ i<m ∧ j<n := by
  simp [grid, List.mem_flatMap, List.mem_map, Prod.mk.injEq, List.mem_range]

theorem length_product_rows (rs cs : List Nat) :
    (rs.flatMap fun i => cs.map fun j => (i,j)).length = rs.length * cs.length := by
  induction rs with
  | nil => simp
  | cons r rs ih => simp [List.flatMap_cons, ih, Nat.add_mul, Nat.add_comm]

theorem grid_length (m n : Nat) : (grid m n).length = m*n := by
  unfold grid
  rw [length_product_rows, List.length_range, List.length_range]

theorem clean_row (S : List V) (m : Nat) (hs : S.length<m) :
    ∃ r<m, ∀ j, (r,j) ∉ S := by
  classical
  apply Classical.byContradiction
  intro hn
  have sub : List.range m ⊆ S.map Prod.fst := by
    intro r hr
    have h : ¬ ∀ j, (r,j) ∉ S := fun h => hn ⟨r,List.mem_range.mp hr,h⟩
    obtain ⟨j,hj⟩ := Classical.not_forall.mp h
    have hj' : (r,j) ∈ S := Classical.byContradiction hj
    exact List.mem_map.mpr ⟨(r,j),hj',rfl⟩
  have h := List.nodup_range.length_le_of_subset sub
  simp at h
  omega

theorem clean_col (S : List V) (n : Nat) (hs : S.length<n) :
    ∃ c<n, ∀ i, (i,c) ∉ S := by
  classical
  apply Classical.byContradiction
  intro hn
  have sub : List.range n ⊆ S.map Prod.snd := by
    intro c hc
    have h : ¬ ∀ i, (i,c) ∉ S := fun h => hn ⟨c,List.mem_range.mp hc,h⟩
    obtain ⟨i,hi⟩ := Classical.not_forall.mp h
    have hi' : (i,c) ∈ S := Classical.byContradiction hi
    exact List.mem_map.mpr ⟨(i,c),hi',rfl⟩
  have h := List.nodup_range.length_le_of_subset sub
  simp at h
  omega

-- A constant-on-edges labeling must be constant on an undeleted interval.
theorem interval_const (f : Nat → Nat) (a b : Nat) (hab : a≤b)
    (h : ∀ k, a≤k → k<b → f k=f (k+1)) : f a=f b := by
  induction b with
  | zero =>
    have ha : a=0 := by omega
    rw [ha]
  | succ b ih =>
    by_cases he : a=b+1
    · subst a; rfl
    · have hle : a≤b := by omega
      exact (ih hle (fun k hk hkb => h k hk (by omega))).trans (h b hle (by omega))

def Between (a b k : Nat) : Prop := (a<k ∧ k<b) ∨ (b<k ∧ k<a)

theorem blocker (f : Nat → Nat) (P : Nat → Prop) (a b : Nat)
    (he : ∀ k, min a b ≤ k → k < max a b → ¬P k → ¬P (k+1) → f k=f (k+1))
    (ha : ¬P a) (hb : ¬P b) (hd : f a ≠ f b) :
    ∃ k, Between a b k ∧ P k := by
  classical
  apply Classical.byContradiction
  intro hn
  have clear : ∀ k, min a b ≤ k → k≤max a b → ¬P k := by
    intro k hk hk' hp
    by_cases ea : k=a
    · subst k; exact ha hp
    by_cases eb : k=b
    · subst k; exact hb hp
    apply hn
    refine ⟨k,?_,hp⟩
    unfold Between
    omega
  by_cases hab : a≤b
  · apply hd
    apply interval_const f a b hab
    intro k hk hk'
    have ha' : min a b ≤ k := by omega
    have hb' : k<max a b := by omega
    exact he k ha' hb' (clear k ha' (by omega)) (clear (k+1) (by omega) (by omega))
  · apply hd
    symm
    apply interval_const f b a (by omega)
    intro k hk hk'
    have ha' : min a b ≤ k := by omega
    have hb' : k<max a b := by omega
    exact he k ha' hb' (clear k ha' (by omega)) (clear (k+1) (by omega) (by omega))

def EdgeConstant (m n : Nat) (S : List V) (f : V → Nat) : Prop :=
  (∀ i j, i<m → j+1<n → (i,j)∉S → (i,j+1)∉S → f (i,j)=f (i,j+1)) ∧
  (∀ i j, i+1<m → j<n → (i,j)∉S → (i+1,j)∉S → f (i,j)=f (i+1,j))

theorem cross_constant (m n : Nat) (S : List V) (f : V → Nat) (r c : Nat)
    (hr : r<m) (hc : c<n) (clearR : ∀ j, (r,j)∉S) (clearC : ∀ i, (i,c)∉S)
    (he : EdgeConstant m n S f) :
    (∀ i<m, f (i,c)=f (r,c)) ∧ (∀ j<n, f (r,j)=f (r,c)) := by
  have equalC : ∀ a b, a<m → b<m → a≤b → f (a,c)=f (b,c) := by
    intro a b ha hb hab
    apply interval_const (fun k => f (k,c)) a b hab
    intro k hk hk'
    exact he.2 k c (by omega) hc (clearC k) (clearC (k+1))
  have equalR : ∀ a b, a<n → b<n → a≤b → f (r,a)=f (r,b) := by
    intro a b ha hb hab
    apply interval_const (fun k => f (r,k)) a b hab
    intro k hk hk'
    exact he.1 r k hr (by omega) (clearR k) (clearR (k+1))
  constructor
  · intro i hi
    by_cases h : i≤r
    · exact equalC i r hi hr h
    · exact (equalC r i hr hi (by omega)).symm
  · intro j hj
    by_cases h : j≤c
    · exact equalR j c hj hc h
    · exact (equalR c j hc hj (by omega)).symm

theorem grid_blockers (m n : Nat) (S : List V) (f : V → Nat) (r c i j : Nat)
    (hr : r<m) (hc : c<n) (hi : i<m) (hj : j<n)
    (clearR : ∀ j, (r,j)∉S) (clearC : ∀ i, (i,c)∉S)
    (he : EdgeConstant m n S f) (hs : (i,j)∉S) (hd : f (i,j)≠f (r,c)) :
    ∃ a b, (i,a)∈S ∧ (b,j)∈S ∧ Between j c a ∧ Between i r b := by
  have cross := cross_constant m n S f r c hr hc clearR clearC he
  have h1 : f (i,j) ≠ f (i,c) := fun h => hd (h.trans (cross.1 i hi))
  have h2 : f (i,j) ≠ f (r,j) := fun h => hd (h.trans (cross.2 j hj))
  obtain ⟨a,ha,ha'⟩ := blocker (fun k => f (i,k)) (fun k => (i,k)∈S) j c
    (fun k hk hk' => he.1 i k hi (by omega)) hs (clearC i) h1
  obtain ⟨b,hb,hb'⟩ := blocker (fun k => f (k,j)) (fun k => (k,j)∈S) i r
    (fun k hk hk' => he.2 k j (by omega) hj) hs (clearR j) h2
  exact ⟨a,b,ha',hb',ha,hb⟩

def radial (r : Nat) (x : V) : Nat := (x.1-r)+(r-x.1)

theorem oriented_blockers (r i b a j : Nat) (h : Between i r b) :
    radial r (b,j)<radial r (i,a) := by
  unfold radial Between at *
  simp at *
  omega

-- Count all ordered pairs of distinct deleted vertices.
def pairs (S : List V) : List (V × V) :=
  S.flatMap fun u => (S.erase u).map fun v => (u,v)

theorem pair_mem (S : List V) (u v : V) (hu : u∈S) (hv : v∈S) (hne : u≠v) :
    (u,v)∈pairs S := by
  unfold pairs
  apply List.mem_flatMap.mpr
  refine ⟨u,hu,List.mem_map.mpr ⟨v,?_,rfl⟩⟩
  exact (List.mem_erase_of_ne (Ne.symm hne)).mpr hv

theorem sum_constant (xs : List V) (k : Nat) : (xs.map (fun _ => k)).sum=xs.length*k := by
  induction xs with
  | nil => simp
  | cons a xs ih => simp [ih, Nat.add_mul, Nat.add_comm]

theorem pair_length (S : List V) : (pairs S).length=S.length*(S.length-1) := by
  unfold pairs
  rw [List.length_flatMap]
  have h : List.map (fun u => ((S.erase u).map fun v => (u,v)).length) S =
      S.map (fun _ => S.length-1) := by
    apply List.map_congr_left
    intro u hu
    rw [List.length_map, List.length_erase_of_mem hu]
  rw [h,sum_constant]

-- Oriented blocker pairs encode each bad vertex via horizontal row and vertical column.
theorem double_injection (S T : List V) (r : Nat) (hn : T.Nodup)
    (existsPair : ∀ x∈T, ∃ u v, u∈S ∧ v∈S ∧ radial r v<radial r u ∧ x=(u.1,v.2)) :
    2*T.length≤S.length*(S.length-1) := by
  classical
  let choosePair : V → V × V := fun x =>
    if hx : x∈T then
      (Classical.choose (existsPair x hx), Classical.choose (Classical.choose_spec (existsPair x hx)))
    else ((0,0),(0,0))
  have spec : ∀ x∈T, (choosePair x).1∈S ∧ (choosePair x).2∈S ∧
      radial r (choosePair x).2<radial r (choosePair x).1 ∧
      x=((choosePair x).1.1,(choosePair x).2.2) := by
    intro x hx
    simp only [choosePair,dite_eq_left hx]
    exact Classical.choose_spec (Classical.choose_spec (existsPair x hx))
  let swapPair : V → V × V := fun x => ((choosePair x).2,(choosePair x).1)
  have inj : ∀ a∈T, ∀ b∈T, choosePair a=choosePair b → a=b := by
    intro a ha b hb h
    rw [(spec a ha).2.2.2, (spec b hb).2.2.2, h]
  have inj2 : ∀ a∈T, ∀ b∈T, swapPair a=swapPair b → a=b := by
    intro a ha b hb h
    apply inj a ha b hb
    have h1 := congrArg Prod.fst h
    have h2 := congrArg Prod.snd h
    exact Prod.ext h2 h1
  have hnodup : (T.map choosePair ++ T.map swapPair).Nodup := by
    rw [List.nodup_append]
    refine ⟨nodup_map_of_inj _ _ hn inj, nodup_map_of_inj _ _ hn inj2, ?_⟩
    intro a ha b hb he
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp ha
    obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hb
    have hx' := (spec x hx).2.2.1
    have hy' := (spec y hy).2.2.1
    have h1 := congrArg Prod.fst he
    have h2 := congrArg Prod.snd he
    change (choosePair x).1=(choosePair y).2 at h1
    change (choosePair x).2=(choosePair y).1 at h2
    rw [h1,h2] at hx'
    omega
  have sub : T.map choosePair ++ T.map swapPair ⊆ pairs S := by
    intro p hp
    rcases List.mem_append.mp hp with hp|hp
    · obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hp
      have hs := spec x hx
      exact pair_mem S _ _ hs.1 hs.2.1 (fun h => by
        have h' := hs.2.2.1
        change (choosePair x).1 = (choosePair x).2 at h
        rw [h] at h'
        omega)
    · obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hp
      have hs := spec x hx
      exact pair_mem S _ _ hs.2.1 hs.1 (fun h => by
        have h' := hs.2.2.1
        change (choosePair x).2 = (choosePair x).1 at h
        rw [h] at h'
        omega)
  have h := hnodup.length_le_of_subset sub
  simp only [List.length_append,List.length_map,pair_length] at h
  omega

def residual (m n : Nat) (S : List V) : List V := (grid m n).filter fun x => decide (x∉S)

def colorClass (R : List V) (f : V → Nat) (k : Nat) : List V := R.filter fun x => f x==k

def badClass (R : List V) (f : V → Nat) (k : Nat) : List V := R.filter fun x => !(f x == k)

theorem filter_partition {α : Type} (xs : List α) (p : α → Bool) :
    (xs.filter p).length+(xs.filter (fun x => !(p x))).length=xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih => cases h : p x <;> simp [h] <;> omega

theorem filter_nodup {α : Type} (xs : List α) (p : α → Bool) (hn : xs.Nodup) : (xs.filter p).Nodup :=
  List.Nodup.sublist List.filter_sublist hn

theorem residual_length (m n : Nat) (S : List V) (hs : S.Nodup) (hsub : S ⊆ grid m n) :
    (residual m n S).length=m*n-S.length := by
  let D := (grid m n).filter fun x => decide (x∈S)
  have hd : D.Nodup := filter_nodup _ _ (grid_nodup m n)
  have sub1 : S ⊆ D := fun x hx => List.mem_filter.mpr ⟨hsub hx, by simp [hx]⟩
  have sub2 : D ⊆ S := fun x hx => by
    have h := (List.mem_filter.mp hx).2
    simpa using h
  have h1 := hs.length_le_of_subset sub1
  have h2 := hd.length_le_of_subset sub2
  have part := filter_partition (grid m n) (fun x => decide (x∈S))
  have h : (grid m n).filter (fun x => !decide (x∈S)) = residual m n S := by
    unfold residual
    apply List.filter_congr
    intro x hx
    simp
  rw [h,grid_length] at part
  change D.length + (residual m n S).length=m*n at part
  omega

-- All assignments of labels constant on surviving grid edges have a class
-- strictly bigger than half the residual, provided fewer than min(m,n) deletions.
theorem giant_class (m n : Nat) (S : List V) (f : V → Nat)
    (hs : S.Nodup) (hsub : S ⊆ grid m n) (hm : S.length<m) (hn : S.length<n)
    (hnontriv : 2≤m*n) (he : EdgeConstant m n S f) :
    ∃ k, (m*n-S.length+1)/2 < (colorClass (residual m n S) f k).length := by
  obtain ⟨r,hr,hclearR⟩ := clean_row S m hm
  obtain ⟨c,hc,hclearC⟩ := clean_col S n hn
  let k := f (r,c)
  let R := residual m n S
  let T := badClass R f k
  have hnodup : T.Nodup := filter_nodup _ _ (filter_nodup _ _ (grid_nodup m n))
  have bp : ∀ x∈T, ∃ u v, u∈S ∧ v∈S ∧ radial r v<radial r u ∧ x=(u.1,v.2) := by
    intro x hx
    rcases x with ⟨i,j⟩
    have ht := List.mem_filter.mp hx
    have hR := List.mem_filter.mp ht.1
    have hgrid := (mem_grid m n i j).mp hR.1
    have hnot : (i,j)∉S := by simpa using hR.2
    have hdiff : f (i,j)≠f (r,c) := by simpa [k] using ht.2
    obtain ⟨a,b,ha,hb,hba,hbb⟩ := grid_blockers m n S f r c i j hr hc hgrid.1 hgrid.2 hclearR hclearC he hnot hdiff
    exact ⟨(i,a),(b,j),ha,hb,oriented_blockers r i b a j hbb,rfl⟩
  have cnt := double_injection S T r hnodup bp
  have hR := residual_length m n S hs hsub
  have p := filter_partition R (fun x => f x==k)
  change (colorClass R f k).length + T.length = R.length at p
  have arithmetic : S.length*(S.length-1)+2≤m*n-S.length := by
    cases hsz : S.length with
    | zero => simp; exact hnontriv
    | succ s =>
      have hmul := Nat.mul_le_mul (show s+2≤m by omega) (show s+2≤n by omega)
      have hmul2 : s*s + 4*s+4 ≤ m*n := by
        simp [Nat.mul_add, Nat.mul_comm] at hmul
        omega
      simp only [Nat.add_sub_cancel, Nat.add_mul, Nat.one_mul]
      omega
  have hlen : R.length=m*n-S.length := hR
  refine ⟨k,?_⟩
  change (m*n-S.length+1)/2 < (colorClass R f k).length
  omega

def dist (x y : V) : Nat := (x.1-y.1)+(y.1-x.1)+(x.2-y.2)+(y.2-x.2)
def schedule : List V := [(19,21),(19,11),(19,3),(7,21),(7,11),(7,3),(1,21),(1,11),(1,3)]
def cover27 : Bool := (grid 27 27).all fun v => (List.range 9).any fun t => dist v (schedule[t]!) ≤ 12-t

theorem cover_certificate : cover27 = true := by decide

theorem disproof27 (S : List V) (f : V → Nat) (hs : S.Nodup) (hsub : S ⊆ grid 27 27)
    (hsize : S.length≤26) (he : EdgeConstant 27 27 S f) :
    ∃ k, (729-S.length+1)/2 < (colorClass (residual 27 27 S) f k).length := by
  exact giant_class 27 27 S f hs hsub (by omega) (by omega) (by decide) he

#print axioms grid_nodup
#print axioms clean_row
#print axioms clean_col
#print axioms blocker
#print axioms cross_constant
#print axioms grid_blockers
#print axioms oriented_blockers
#print axioms double_injection
#print axioms residual_length
#print axioms giant_class
#print axioms cover_certificate
#print axioms disproof27
end GridWellSplitting24
