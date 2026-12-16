import KingGrid110

set_option linter.unusedSimpArgs false
namespace KingGrid110

def colCount (s : List Point) (a : Int) : Nat := (s.map Prod.fst).count a

theorem colCount_append (s t : List Point) (a : Int) : colCount (s++t) a=colCount s a+colCount t a := by
  simp [colCount,List.count_append]

theorem colCount_zero {s : List Point} {a : Int} (h : ∀ p ∈ s, p.1≠a) : colCount s a=0 := by
  apply List.count_eq_zero.mpr
  intro he
  obtain ⟨p,hp,hpa⟩ := List.mem_map.mp he
  exact h p hp hpa

theorem colCount_pos {s : List Point} {a : Int} (h : 0<colCount s a) : ∃ p ∈ s, p.1=a :=
  List.mem_map.mp (List.count_pos_iff.mp h)

theorem shell_count {s : List Point} {x y r : Int} (hy : 0≤y ∧ y≤3) (hr : 4≤r)
    (hs : ∀ a ∈ s, 0≤a.2 ∧ a.2≤3) : (profile s (x,y)).count r=colCount s (x-r)+colCount s (x+r) := by
  induction s with
  | nil => simp [profile,colCount]
  | cons a t ih =>
    have hb := hs a (by simp)
    have hrest := ih (by intro a ha; exact hs a (by simp [ha]))
    have eq1 : distance (x,y) a=r ↔ a.1=x-r ∨ a.1=x+r := by
      simp [distance,absI] at *
      omega
    simp only [profile,List.map_cons,List.count_cons,colCount] at *
    rw [hrest]
    simp only [beq_iff_eq,eq1]
    by_cases h : a.1=x-r <;> by_cases h' : a.1=x+r <;> simp [h,h',show x-r≠x+r by omega,show x+r≠x-r by omega] at * <;> omega

def farthest (A B x : Int) : Int := max (absI (x-A)) (absI (x-B))

theorem farthest_ge {A B x : Int} (h : 8≤B-A) : 4≤farthest A B x := by
  simp [farthest,absI]; omega

theorem farthest_bound {A B x y : Int} {s : List Point} (hspan : 8≤B-A)
    (hy : 0≤y ∧ y≤3) (hs : ∀ a ∈ s, A≤a.1 ∧ a.1≤B ∧ 0≤a.2 ∧ a.2≤3) :
    ∀ r ∈ profile s (x,y), r≤farthest A B x := by
  intro r hr
  obtain ⟨a,ha,he⟩ := List.mem_map.mp hr
  have hb := hs a ha
  have hge := farthest_ge (x:=x) hspan
  rw [← he]
  simp [distance,absI,farthest] at *
  omega

theorem farthest_mem {A B x y : Int} {s : List Point} (hspan : 8≤B-A)
    (hy : 0≤y ∧ y≤3) (hs : ∀ a ∈ s, A≤a.1 ∧ a.1≤B ∧ 0≤a.2 ∧ a.2≤3)
    (ha : 0<colCount s A) (hb : 0<colCount s B) : farthest A B x ∈ profile s (x,y) := by
  have hg := farthest_ge (x:=x) hspan
  by_cases h : absI (x-A)≤absI (x-B)
  · obtain ⟨p,hp,hc⟩ := colCount_pos hb
    apply List.mem_map.mpr
    refine ⟨p,hp,?_⟩
    have hp' := hs p hp
    simp [distance,absI,farthest] at *
    omega
  · obtain ⟨p,hp,hc⟩ := colCount_pos ha
    apply List.mem_map.mpr
    refine ⟨p,hp,?_⟩
    have hp' := hs p hp
    simp [distance,absI,farthest] at *
    omega

-- A generic shell criterion gives global separation of all different columns.
theorem shell_separates {A B : Int} {s : List Point} (hspan : 8≤B-A)
    (hs : ∀ a ∈ s, A≤a.1 ∧ a.1≤B ∧ 0≤a.2 ∧ a.2≤3)
    (hA : colCount s A=1) (hB : colCount s B=1) (hdiff : colCount s (A+1)≠colCount s (B-1))
    {x X y Y : Int} (hy : 0≤y ∧ y≤3) (hY : 0≤Y ∧ Y≤3) (hx : x<X) :
    ¬ (profile s (x,y)).Perm (profile s (X,Y)) := by
  intro hperm
  have ha : 0<colCount s A := by omega
  have hb : 0<colCount s B := by omega
  have hm1 := farthest_mem hspan hy hs ha hb (x:=x)
  have hm2 := farthest_mem hspan hY hs ha hb (x:=X)
  have h1 := farthest_bound hspan hy hs _ (hperm.mem_iff.mpr hm2)
  have h2 := farthest_bound hspan hY hs _ (hperm.mem_iff.mp hm1)
  have hr : farthest A B x = farthest A B X := by omega
  have hgeom : X=A+B-x ∧ farthest A B x=B-x ∧ 5≤B-x := by
    simp [farthest,absI] at *
    omega
  let r := B-x-1
  have hr4 : 4≤r := by dsimp [r]; omega
  have hsrow : ∀ a ∈ s, 0≤a.2 ∧ a.2≤3 := fun a ha => (hs a ha).2.2
  have hsh1 := shell_count (s:=s) (x:=x) hy hr4 hsrow
  have hsh2 := shell_count (s:=s) (x:=X) hY hr4 hsrow
  have hc := hperm.count_eq r
  rw [hsh1,hsh2] at hc
  have ha1 : x+r=B-1 := by dsimp [r]; omega
  have ha2 : X-r=A+1 := by dsimp [r]; omega
  rw [ha1,ha2] at hc
  have hleft : x-r≤A := by dsimp [r]; omega
  have hright : B≤X+r := by dsimp [r]; omega
  have he : colCount s (x-r)=colCount s (X+r) := by
    by_cases he' : x-r=A
    · have h' : X+r=B := by dsimp [r] at *; omega
      rw [he',h',hA,hB]
    · have hlt : x-r<A := by omega
      have hgt : B<X+r := by dsimp [r] at *; omega
      rw [colCount_zero (by intro p hp; have hh := hs p hp; omega),
          colCount_zero (by intro p hp; have hh := hs p hp; omega)]
  omega

theorem shell_global {A B : Int} {s : List Point} (hspan : 8≤B-A)
    (hs : ∀ a ∈ s, A≤a.1 ∧ a.1≤B ∧ 0≤a.2 ∧ a.2≤3)
    (hA : colCount s A=1) (hB : colCount s B=1) (hdiff : colCount s (A+1)≠colCount s (B-1))
    (hloc : locallyResolves B 3 s) : resolves B 3 s := by
  intro p q hp hq hne hperm
  rcases p with ⟨x,y⟩
  rcases q with ⟨X,Y⟩
  by_cases he : x=X
  · subst X
    apply hloc x y Y hp hq _ hperm
    intro h; subst Y; exact hne rfl
  · by_cases hx : x<X
    · exact shell_separates hspan hs hA hB hdiff ⟨hp.2.2.1,hp.2.2.2⟩ ⟨hq.2.2.1,hq.2.2.2⟩ hx hperm
    · exact shell_separates hspan hs hA hB hdiff ⟨hq.2.2.1,hq.2.2.2⟩ ⟨hp.2.2.1,hp.2.2.2⟩ (by omega) hperm.symm

-- A locally separating subset suffices when every omitted mark is blind.
def localAt (s : List Point) (x : Int) : Prop :=
  ∀ y z : Int, 0≤y → y≤3 → 0≤z → z≤3 → y≠z → ¬ (profile s (x,y)).Perm (profile s (x,z))

theorem local_subset {s t : List Point} {B x : Int} (hs : s.Nodup) (ht : t.Nodup)
    (hsub : ∀ a ∈ t, a ∈ s) (hbox : ∀ a ∈ s, box B 3 a) (hx : 0≤x ∧ x≤B)
    (hblind : ∀ a ∈ s, a ∉ t → 3≤absI (x-a.1)) (h : localAt t x) : localAt s x := by
  let r := s.filter (fun a => !t.contains a)
  have hnd : (t++r).Nodup := by
    apply List.nodup_append.mpr
    refine ⟨ht,List.Pairwise.filter _ hs,?_⟩
    intro a ha b hb he
    subst b
    have hb' := (List.mem_filter.mp hb).2
    simp at hb'
    exact hb' ha
  have hperm : (t++r).Perm s := by
    apply (List.perm_ext_iff_of_nodup hnd hs).mpr
    intro a
    simp only [r,List.mem_append,List.mem_filter]
    by_cases ha : a ∈ t
    · simp [ha,hsub a ha]
    · simp [ha]
  intro y z hy hy' hz hz' hne hc
  have hyb : box B 3 (x,y) := ⟨hx.1,hx.2,hy,hy'⟩
  have hzb : box B 3 (x,z) := ⟨hx.1,hx.2,hz,hz'⟩
  have hb : profile r (x,y)=profile r (x,z) := by
    apply row_blind hyb hzb
    intro a ha
    have hh := List.mem_filter.mp ha
    have hn : a ∉ t := by simpa using hh.2
    exact ⟨hbox a hh.1,hblind a hh.1 hn⟩
  have hcol := perm_collision hperm hc
  simp only [profile,List.map_append] at hcol hb
  rw [hb] at hcol
  exact h y z hy hy' hz hz' hne ((List.perm_append_right_iff _).mp hcol)

def translate (c : Int) (a : Point) : Point := (a.1+c,a.2)

theorem translate_profile (s : List Point) (x y c : Int) :
    profile (s.map (translate c)) (x+c,y)=profile s (x,y) := by
  simp only [profile,List.map_map]
  apply List.map_inj_left.mpr
  intro a ha
  exact translate_distance x y a.1 a.2 c

theorem translate_local {s : List Point} {x : Int} (h : localAt s x) (c : Int) :
    localAt (s.map (translate c)) (x+c) := by
  intro y z hy hy' hz hz' hne hc
  rw [translate_profile,translate_profile] at hc
  exact h y z hy hy' hz hz' hne hc

-- Literal small window tests, using actual multiset equality.
def localTest (s : List Point) (x : Int) : Bool :=
  (List.range 4).all fun y => (List.range 4).all fun z =>
    y=z || !(profile s (x,y)).isPerm (profile s (x,z))

theorem localTest_sound {s : List Point} {x : Int} (h : localTest s x=true) : localAt s x := by
  intro y z hy hy' hz hz' hne hc
  have h1 := List.all_eq_true.mp h y.toNat (List.mem_range.mpr (by omega))
  have h2 := List.all_eq_true.mp h1 z.toNat (List.mem_range.mpr (by omega))
  have hne' : y.toNat≠z.toNat := by omega
  simp [hne',Int.toNat_of_nonneg hy,Int.toNat_of_nonneg hz,List.isPerm_iff] at h2
  have hh := List.isPerm_iff.mpr hc
  rw [h2] at hh
  contradiction

-- Alternating-extreme singleton core with arbitrary phase and endpoints.
def altRow (phase j : Nat) : Int := if (phase+j)%2=0 then 0 else 3

def coreMark (phase j : Nat) : Point := (3*(j:Int),altRow phase j)

def core (phase lo hi : Nat) : List Point := (List.range' lo (hi+1-lo)).map (coreMark phase)

theorem altRow_cases (phase j : Nat) : altRow phase j=0 ∨ altRow phase j=3 := by
  unfold altRow
  split <;> omega

theorem altRow_next (phase j : Nat) : altRow phase (j+1)=3-altRow phase j := by
  unfold altRow
  split <;> split <;> omega

theorem mem_core {phase lo hi : Nat} {a : Point} :
    a ∈ core phase lo hi ↔ ∃ j, lo≤j ∧ j≤hi ∧ a=coreMark phase j := by
  simp only [core,List.mem_map,List.mem_range']
  constructor
  · rintro ⟨j,⟨i,hi',he⟩,ha⟩
    refine ⟨j,by omega,by omega,ha.symm⟩
  · rintro ⟨j,hlo,hhi,ha⟩
    exact ⟨j,⟨j-lo,by omega,by omega⟩,ha.symm⟩

theorem core_length {phase lo hi : Nat} : (core phase lo hi).length=hi+1-lo := by simp [core]

theorem core_cols_nodup (phase lo hi : Nat) : ((core phase lo hi).map Prod.fst).Nodup := by
  simp only [core,List.map_map,List.nodup_iff_pairwise_ne,List.pairwise_map]
  apply List.Pairwise.imp _ (List.nodup_range' (s:=lo) (n:=hi+1-lo))
  intro a b hab he
  simp [Function.comp_def,coreMark] at he
  omega

theorem core_nodup (phase lo hi : Nat) : (core phase lo hi).Nodup := by
  simp only [core,List.nodup_iff_pairwise_ne,List.pairwise_map]
  apply List.Pairwise.imp _ (List.nodup_range' (s:=lo) (n:=hi+1-lo))
  intro a b hab he
  have hh := congrArg Prod.fst he
  simp [coreMark] at hh
  omega

theorem core_box {B : Int} {phase lo hi : Nat} (hB : 3*(hi:Int)≤B) {a : Point} (ha : a ∈ core phase lo hi) : box B 3 a := by
  obtain ⟨j,hlo,hhi,rfl⟩ := mem_core.mp ha
  have hrow := altRow_cases phase j
  simp [box,coreMark]
  omega

theorem core_count (phase lo hi : Nat) (a : Int) : colCount (core phase lo hi) a =
    if 3*(lo:Int)≤a ∧ a≤3*(hi:Int) ∧ a%3=0 then 1 else 0 := by
  have he : a ∈ (core phase lo hi).map Prod.fst ↔ 3*(lo:Int)≤a ∧ a≤3*(hi:Int) ∧ a%3=0 := by
    constructor
    · intro h
      obtain ⟨p,hp,ha⟩ := List.mem_map.mp h
      obtain ⟨j,hlo,hhi,rfl⟩ := mem_core.mp hp
      simp [coreMark] at ha
      omega
    · intro h
      let j := (a/3).toNat
      have hj : (j:Int)=a/3 := by dsimp [j]; exact Int.toNat_of_nonneg (by omega)
      apply List.mem_map.mpr
      exact ⟨coreMark phase j,mem_core.mpr ⟨j,by omega,by omega,rfl⟩,by simp [coreMark]; omega⟩
  unfold colCount
  rw [(core_cols_nodup phase lo hi).count]
  simp [he]

theorem singleton_extreme {a : Int} (ha : a=0 ∨ a=3) : localAt [(0,a)] 0 := by
  rcases ha with rfl | rfl
  · exact localTest_sound (by decide)
  · exact localTest_sound (by decide)

theorem two_alternating {a d : Int} (ha : a=0 ∨ a=3) (hd : d=1 ∨ d=2) :
    localAt [(0,a),(3,3-a)] d := by
  rcases ha with rfl | rfl <;> rcases hd with rfl | rfl <;> exact localTest_sound (by decide)

theorem core_local {B x : Int} {phase lo hi : Nat} {s : List Point}
    (hx : 0≤x ∧ x≤B) (hcorex : 3*(lo:Int)≤x ∧ x≤3*(hi:Int))
    (hs : s.Nodup) (hbox : ∀ a ∈ s, box B 3 a)
    (hsub : ∀ a ∈ core phase lo hi, a∈s)
    (hout : ∀ a ∈ s, a∉core phase lo hi → 3≤absI (x-a.1)) : localAt s x := by
  let j := (x/3).toNat
  have hj : (j:Int)=x/3 := by dsimp [j]; exact Int.toNat_of_nonneg (by omega)
  have hjbounds : lo≤j ∧ j≤hi := by omega
  let c : Int := 3*(j:Int)
  have hc : c≤x ∧ x≤c+2 := by dsimp [c]; omega
  have hmark : coreMark phase j ∈ core phase lo hi := mem_core.mpr ⟨j,hjbounds.1,hjbounds.2,rfl⟩
  by_cases he : x=c
  · refine local_subset (t:=[coreMark phase j]) hs (by simp) ?_ hbox hx ?_ ?_
    · intro a ha
      simp at ha
      subst a
      exact hsub _ hmark
    · intro a ha hn
      by_cases hc' : a ∈ core phase lo hi
      · obtain ⟨k,hk,hk',rfl⟩ := mem_core.mp hc'
        have hne : k≠j := by intro e; subst k; simp at hn
        simp [coreMark,absI,c] at *
        omega
      · exact hout a ha hc'
    · have hloc := translate_local (singleton_extreme (altRow_cases phase j)) c
      simpa [translate,coreMark,c,he] using hloc
  · have hj1 : j+1≤hi := by dsimp [c] at *; omega
    have hmark2 : coreMark phase (j+1)∈core phase lo hi := mem_core.mpr ⟨j+1,by omega,hj1,rfl⟩
    refine local_subset (t:=[coreMark phase j,coreMark phase (j+1)]) hs ?_ ?_ hbox hx ?_ ?_
    · simp [coreMark]
      omega
    · intro a ha
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at ha
      rcases ha with rfl | rfl
      · exact hsub _ hmark
      · exact hsub _ hmark2
    · intro a ha hn
      by_cases hc' : a ∈ core phase lo hi
      · obtain ⟨k,hk,hk',rfl⟩ := mem_core.mp hc'
        have hne1 : k≠j := by intro e; subst k; simp at hn
        have hne2 : k≠j+1 := by intro e; subst k; simp at hn
        simp [coreMark,absI,c] at *
        omega
      · exact hout a ha hc'
    · have hd : x-c=1 ∨ x-c=2 := by omega
      have hloc := translate_local (two_alternating (altRow_cases phase j) hd) c
      have h1 : 3+c=3*((j+1:Nat):Int) := by dsimp [c]; omega
      have h2 : x-c+c=x := by omega
      rw [h2] at hloc
      simpa [translate,coreMark,c,h1,altRow_next] using hloc

-- Prefix construction for B=3k.
def prefixExtra : List Point := [(1,0),(2,0),(2,3)]

def prefixMarks (k : Nat) : List Point := prefixExtra ++ core 1 1 k

theorem prefix_nodup (k : Nat) : (prefixMarks k).Nodup := by
  apply List.nodup_append.mpr
  refine ⟨by decide,core_nodup 1 1 k,?_⟩
  intro a ha b hb he
  subst b
  obtain ⟨j,hj,hj',hj''⟩ := mem_core.mp hb
  simp [prefixExtra] at ha
  rcases ha with rfl | rfl | rfl <;> simp [coreMark] at hj'' <;> omega

theorem prefix_box {k : Nat} (hk : 3≤k) : ∀ a ∈ prefixMarks k, box (3*(k:Int)) 3 a := by
  intro a ha
  simp only [prefixMarks,List.mem_append] at ha
  rcases ha with h | h
  · simp [prefixExtra] at h
    rcases h with rfl | rfl | rfl <;> simp [box] <;> omega
  · exact core_box (by omega) h

theorem prefix_counts {k : Nat} (hk : 3≤k) :
    colCount (prefixMarks k) 1=1 ∧ colCount (prefixMarks k) (3*(k:Int))=1 ∧
    colCount (prefixMarks k) 2=2 ∧ colCount (prefixMarks k) (3*(k:Int)-1)=0 := by
  have one (a : Int) : colCount (prefixMarks k) a=colCount prefixExtra a+colCount (core 1 1 k) a := colCount_append _ _ _
  have hh (a : Int) := core_count 1 1 k a
  refine ⟨?_,?_,?_,?_⟩
  · rw [one,hh]; simp [show ¬(3*(1:Nat) ≤ (1:Int)) by decide, colCount,prefixExtra]
  · rw [one,hh]
    have he : 3*(k:Int)≠1 ∧ 3*(k:Int)≠2 := by omega
    simp [prefixExtra,colCount,List.count_cons,beq_iff_eq,he,show (1:Int)≠3*(k:Int) by omega,show (2:Int)≠3*(k:Int) by omega,show 3≤3*(k:Int) by omega]
  · rw [one,hh]; simp [colCount,prefixExtra]
  · rw [one,hh]
    have he : ¬(3≤3*(k:Int)-1 ∧ 3*(k:Int)-1≤3*(k:Int) ∧ (3*(k:Int)-1)%3=0) := by omega
    simp [he,prefixExtra,colCount,List.count_cons,beq_iff_eq,show (1:Int)≠3*(k:Int)-1 by omega,show (2:Int)≠3*(k:Int)-1 by omega]

def prefixWindow : List Point := [(1,0),(2,0),(2,3),(3,0),(6,3)]

theorem prefixWindow_good {x : Int} (hx : 0≤x ∧ x≤4) : localAt prefixWindow x := by
  have he : x=0 ∨ x=1 ∨ x=2 ∨ x=3 ∨ x=4 := by omega
  rcases he with rfl | rfl | rfl | rfl | rfl <;> exact localTest_sound (by decide)

theorem prefix_local {k : Nat} (hk : 3≤k) : locallyResolves (3*(k:Int)) 3 (prefixMarks k) := by
  intro x y z hy hz hne hperm
  have hx : 0≤x ∧ x≤3*(k:Int) := ⟨hy.1,hy.2.1⟩
  have hloc : localAt (prefixMarks k) x := by
    by_cases h : x≤4
    · apply local_subset (t:=prefixWindow) (prefix_nodup k) (by decide) _ (prefix_box hk) hx _ (prefixWindow_good ⟨hx.1,h⟩)
      · intro a ha
        simp [prefixWindow] at ha
        rcases ha with rfl | rfl | rfl | rfl | rfl
        · simp [prefixMarks,prefixExtra]
        · simp [prefixMarks,prefixExtra]
        · simp [prefixMarks,prefixExtra]
        · apply List.mem_append.mpr; right
          exact mem_core.mpr ⟨1,by omega,by omega,by decide⟩
        · apply List.mem_append.mpr; right
          exact mem_core.mpr ⟨2,by omega,by omega,by decide⟩
      · intro a ha hn
        have hm := List.mem_append.mp ha
        rcases hm with he | he
        · exfalso; apply hn
          simp [prefixExtra] at he
          rcases he with rfl | rfl | rfl <;> simp [prefixWindow]
        · obtain ⟨j,hj,hj',rfl⟩ := mem_core.mp he
          have hj3 : 3≤j := by
            by_cases h1 : j=1
            · subst j; simp [prefixWindow,coreMark,altRow] at hn
            · by_cases h2 : j=2
              · subst j; simp [prefixWindow,coreMark,altRow] at hn
              · omega
          simp [absI,coreMark]
          omega
    · apply core_local (phase:=1) (lo:=1) (hi:=k) hx (by omega) (prefix_nodup k) (prefix_box hk)
      · intro a ha; exact List.mem_append.mpr (Or.inr ha)
      · intro a ha hn
        have hm := List.mem_append.mp ha
        rcases hm with he | he
        · simp [prefixExtra] at he
          rcases he with rfl | rfl | rfl <;> simp [absI] <;> omega
        · exact False.elim (hn he)
  exact hloc y z hy.2.2.1 hy.2.2.2 hz.2.2.1 hz.2.2.2 hne hperm

theorem prefix_resolves {k : Nat} (hk : 3≤k) : resolves (3*(k:Int)) 3 (prefixMarks k) := by
  have h := prefix_counts hk
  apply shell_global (A:=1) (by omega) _ h.1 h.2.1 (by change colCount (prefixMarks k) 2≠colCount (prefixMarks k) (3*(k:Int)-1); rw [h.2.2.1,h.2.2.2]; decide) (prefix_local hk)
  intro a ha
  have hb := prefix_box hk a ha
  refine ⟨?_,hb.2⟩
  rcases List.mem_append.mp ha with he | he
  · simp [prefixExtra] at he
    rcases he with rfl | rfl | rfl <;> decide
  · obtain ⟨j,hj,hj',rfl⟩ := mem_core.mp he
    simp [coreMark]; omega

-- Unified suffix construction for B=3k+r, r=1,2.
def suffixExtra (k r : Nat) : List Point :=
  [(3*(k:Int)+1,if altRow 0 k=0 then 0 else 1)] ++
  (if r=2 then [(3*(k:Int)+2,0)] else [])

def suffixMarks (k r : Nat) : List Point := core 0 0 k ++ suffixExtra k r

theorem suffixExtra_mem {k r : Nat} {a : Point} (ha : a ∈ suffixExtra k r) :
    a=(3*(k:Int)+1,if altRow 0 k=0 then 0 else 1) ∨ (r=2 ∧ a=(3*(k:Int)+2,0)) := by
  by_cases he : r=2 <;> simpa [suffixExtra,he] using ha

theorem suffixExtra_nodup (k r : Nat) : (suffixExtra k r).Nodup := by
  by_cases he : r=2
  · simp [suffixExtra,he]
  · simp [suffixExtra,he]

theorem suffix_nodup (k r : Nat) : (suffixMarks k r).Nodup := by
  apply List.nodup_append.mpr
  refine ⟨core_nodup 0 0 k,suffixExtra_nodup k r,?_⟩
  intro a ha b hb he
  subst b
  obtain ⟨j,hj,hj',hj''⟩ := mem_core.mp ha
  rcases suffixExtra_mem hb with h | ⟨hr,h⟩ <;> rw [h] at hj'' <;> simp [coreMark] at hj'' <;> omega

theorem suffix_box {k r : Nat} (hr : r=1 ∨ r=2) : ∀ a ∈ suffixMarks k r, box (3*(k:Int)+(r:Int)) 3 a := by
  intro a ha
  rcases List.mem_append.mp ha with h | h
  · exact core_box (by omega) h
  · rcases suffixExtra_mem h with rfl | ⟨h,rfl⟩
    · simp [box]
      split <;> omega
    · simp [box]; omega

theorem suffix_count_extra (k r : Nat) (a : Int) : colCount (suffixExtra k r) a =
    (if 3*(k:Int)+1=a then 1 else 0)+(if r=2 ∧ 3*(k:Int)+2=a then 1 else 0) := by
  by_cases hr : r=2 <;> simp [suffixExtra,colCount,List.count_cons,beq_iff_eq,hr]
  omega

theorem suffix_counts {k r : Nat} (hk : 2≤k) (hr : r=1 ∨ r=2) :
    colCount (suffixMarks k r) 0=1 ∧ colCount (suffixMarks k r) (3*(k:Int)+(r:Int))=1 ∧
    colCount (suffixMarks k r) 1=0 ∧ colCount (suffixMarks k r) (3*(k:Int)+(r:Int)-1)=1 := by
  have hcount (a : Int) : colCount (suffixMarks k r) a =
    (if 0≤a ∧ a≤3*(k:Int) ∧ a%3=0 then 1 else 0)+
    ((if 3*(k:Int)+1=a then 1 else 0)+(if r=2 ∧ 3*(k:Int)+2=a then 1 else 0)) := by
    rw [suffixMarks,colCount_append,core_count,suffix_count_extra]
    simp
  refine ⟨?_,?_,?_,?_⟩ <;> rw [hcount]
  · simp [show 0≤3*(k:Int) by omega,show 3*(k:Int)+1≠0 by omega,show 3*(k:Int)+2≠0 by omega]
  · rcases hr with rfl | rfl <;> simp [show (3*(k:Int)+(1:Nat))>3*(k:Int) by omega,show (3*(k:Int)+(2:Nat))>3*(k:Int) by omega,show 3*(k:Int)+2≠3*(k:Int)+1 by omega,show 3*(k:Int)+1≠3*(k:Int)+2 by omega] <;> split <;> omega
  · simp [show 3*(k:Int)+1≠1 by omega,show 3*(k:Int)+2≠1 by omega]
  · rcases hr with rfl | rfl
    · have h1 : 3*(k:Int)+(1:Nat)-1=3*(k:Int) := by omega
      rw [h1]
      simp [show 0≤3*(k:Int) by omega,show 3*(k:Int)+1≠3*(k:Int) by omega]
    · have h1 : 3*(k:Int)+(2:Nat)-1=3*(k:Int)+1 := by omega
      rw [h1]
      simp [show ¬(3*(k:Int)+1≤3*(k:Int)) by omega,show 3*(k:Int)+2≠3*(k:Int)+1 by omega]

def suffixWindow (a : Int) (r : Nat) : List Point :=
    [(-3,3-a),(0,a),(1,if a=0 then 0 else 1)] ++ (if r=2 then [(2,0)] else [])

theorem suffixWindow_good {a x : Int} {r : Nat} (ha : a=0 ∨ a=3) (hr : r=1 ∨ r=2)
    (hx : -1≤x ∧ x≤(r:Int)) : localAt (suffixWindow a r) x := by
  rcases ha with rfl | rfl <;> rcases hr with rfl | rfl
  · have hh : x=-1 ∨ x=0 ∨ x=1 := by omega
    rcases hh with rfl | rfl | rfl <;> exact localTest_sound (by decide)
  · have hh : x=-1 ∨ x=0 ∨ x=1 ∨ x=2 := by omega
    rcases hh with rfl | rfl | rfl | rfl <;> exact localTest_sound (by decide)
  · have hh : x=-1 ∨ x=0 ∨ x=1 := by omega
    rcases hh with rfl | rfl | rfl <;> exact localTest_sound (by decide)
  · have hh : x=-1 ∨ x=0 ∨ x=1 ∨ x=2 := by omega
    rcases hh with rfl | rfl | rfl | rfl <;> exact localTest_sound (by decide)

def suffixWindowActual (k r : Nat) : List Point :=
  [coreMark 0 (k-1),coreMark 0 k] ++ suffixExtra k r

theorem suffixWindow_eq {k r : Nat} (hk : 1≤k) : suffixWindowActual k r =
    (suffixWindow (altRow 0 k) r).map (translate (3*(k:Int))) := by
  have hidx : k-1+1=k := by omega
  have hrow := altRow_next 0 (k-1)
  rw [hidx] at hrow
  have hrow' : altRow 0 (k-1)=3-altRow 0 k := by omega
  have hcol : 3*((k-1:Nat):Int) = -3+3*(k:Int) := by omega
  by_cases hr : r=2 <;> simp [suffixWindowActual,suffixExtra,suffixWindow,translate,coreMark,hrow',hcol,hr] <;> omega

theorem suffixWindow_nodup {k r : Nat} (hk : 1≤k) : (suffixWindowActual k r).Nodup := by
  apply List.nodup_append.mpr
  refine ⟨?_,suffixExtra_nodup k r,?_⟩
  · simp [coreMark]
    omega
  · intro a ha b hb he
    subst b
    simp at ha
    rcases suffixExtra_mem hb with hh | ⟨hr,hh⟩ <;> rw [hh] at ha <;> simp [coreMark] at ha <;> omega

theorem suffix_local {k r : Nat} (hk : 2≤k) (hr : r=1 ∨ r=2) : locallyResolves (3*(k:Int)+(r:Int)) 3 (suffixMarks k r) := by
  intro x y z hy hz hne hperm
  have hx : 0≤x ∧ x≤3*(k:Int)+(r:Int) := ⟨hy.1,hy.2.1⟩
  have hloc : localAt (suffixMarks k r) x := by
    by_cases h : x≤3*(k:Int)-2
    · apply core_local (phase:=0) (lo:=0) (hi:=k) hx (by omega) (suffix_nodup k r) (suffix_box hr)
      · intro a ha; exact List.mem_append.mpr (Or.inl ha)
      · intro a ha hn
        rcases List.mem_append.mp ha with he | he
        · exact False.elim (hn he)
        · rcases suffixExtra_mem he with rfl | ⟨hr',rfl⟩ <;> simp [absI] <;> omega
    · refine local_subset (t:=suffixWindowActual k r) (suffix_nodup k r) (suffixWindow_nodup (by omega)) ?_ (suffix_box hr) hx ?_ ?_
      · intro a ha
        rcases List.mem_append.mp ha with he | he
        · simp at he
          rcases he with rfl | rfl
          · exact List.mem_append.mpr (Or.inl (mem_core.mpr ⟨k-1,by omega,by omega,rfl⟩))
          · exact List.mem_append.mpr (Or.inl (mem_core.mpr ⟨k,by omega,by omega,rfl⟩))
        · exact List.mem_append.mpr (Or.inr he)
      · intro a ha hn
        rcases List.mem_append.mp ha with he | he
        · obtain ⟨j,hj,hj',rfl⟩ := mem_core.mp he
          have hj2 : j+2≤k := by
            by_cases h1 : j=k
            · subst j; simp [suffixWindowActual] at hn
            · by_cases h2 : j=k-1
              · subst j; simp [suffixWindowActual] at hn
              · omega
          simp [coreMark,absI]; omega
        · exact False.elim (hn (List.mem_append.mpr (Or.inr he)))
      · have hh := suffixWindow_good (altRow_cases 0 k) hr (x:=x-3*(k:Int)) (by omega)
        have ht := translate_local hh (3*(k:Int))
        have he : x-3*(k:Int)+3*(k:Int)=x := by omega
        rw [he,← suffixWindow_eq (by omega)] at ht
        exact ht
  exact hloc y z hy.2.2.1 hy.2.2.2 hz.2.2.1 hz.2.2.2 hne hperm

theorem suffix_resolves {k r : Nat} (hk : 2≤k) (hr : r=1 ∨ r=2) (hB : 8≤3*(k:Int)+(r:Int)) :
    resolves (3*(k:Int)+(r:Int)) 3 (suffixMarks k r) := by
  have h := suffix_counts hk hr
  apply shell_global (A:=0) (by omega) _ h.1 h.2.1 (by change colCount (suffixMarks k r) 1≠_; rw [h.2.2.1,h.2.2.2]; decide) (suffix_local hk hr)
  exact suffix_box hr

theorem height_four_upper {B : Int} (hB : 8≤B) : ∃ s : List Point, s.Nodup ∧
    (∀ a ∈ s, box B 3 a) ∧ resolves B 3 s ∧ (s.length:Int)=heightFourFormula B := by
  let k := (B/3).toNat
  let r := (B%3).toNat
  have hk : (k:Int)=B/3 := by dsimp [k]; exact Int.toNat_of_nonneg (by omega)
  have hr : (r:Int)=B%3 := by dsimp [r]; exact Int.toNat_of_nonneg (by omega)
  have hB' : B=3*(k:Int)+(r:Int) := by omega
  have hr' : r=0 ∨ r=1 ∨ r=2 := by omega
  by_cases he : r=0
  · have hk3 : 3≤k := by omega
    have hb0 : B=3*(k:Int) := by omega
    refine ⟨prefixMarks k,prefix_nodup k,?_,?_,?_⟩
    · rw [hb0]; exact prefix_box hk3
    · rw [hb0]; exact prefix_resolves hk3
    · simp [prefixMarks,prefixExtra,core_length,heightFourFormula]
      omega
  · have hpos : r=1 ∨ r=2 := by omega
    have hk2 : 2≤k := by omega
    refine ⟨suffixMarks k r,suffix_nodup k r,?_,?_,?_⟩
    · rw [hB']; exact suffix_box hpos
    · rw [hB']; exact suffix_resolves hk2 hpos (by omega)
    · simp [suffixMarks,suffixExtra,core_length,heightFourFormula]
      rcases hpos with h1 | h2
      · simp [h1] at *; omega
      · simp [h2] at *; omega

theorem height_four_exact_large {B : Int} (hB : 8≤B) :
    (∃ s : List Point, s.Nodup ∧ (∀ a ∈ s, box B 3 a) ∧
      resolves B 3 s ∧ (s.length:Int)=heightFourFormula B) ∧
    (∀ s : List Point, s.Nodup → (∀ a ∈ s, box B 3 a) →
      resolves B 3 s → heightFourFormula B ≤ (s.length:Int)) :=
  ⟨height_four_upper hB, fun _ hs hb hr => height_four_lower hB hs hb hr⟩

#print axioms height_four_exact_large
#print axioms shell_global
#print axioms prefix_resolves
#print axioms suffix_resolves
#print axioms height_four_upper

end KingGrid110
