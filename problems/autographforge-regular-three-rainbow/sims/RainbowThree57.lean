import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 2000000

namespace RainbowThree57
abbrev V := Fin 20
abbrev S := Fin 18

def vertices : List V := List.finRange 20

def adj (u v : V) : Bool :=
  if u.val < 18 then
    if v.val < 18 then [1,2,3,8,10,15,16,17].contains ((v.val+18-u.val)%18)
    else v.val == 18+u.val%2
  else if v.val < 18 then u.val == 18+v.val%2
  else false

def nbr (v : V) : List V := vertices.filter (adj v)
def closed (v : V) : List V := v :: nbr v

def HasNbr (R : List V) (v : V) : Prop := ∃ u : V, u ∈ R ∧ adj u v = true
instance (R : List V) (v : V) : Decidable (HasNbr R v) := inferInstanceAs (Decidable (∃ u : V, u ∈ R ∧ adj u v = true))

def Disj (R B : List V) : Prop := ∀ v : V, v ∈ R → v ∉ B

def Rainbow3 (R B C : List V) : Prop :=
  Disj R B ∧ Disj R C ∧ Disj B C ∧
  ∀ v : V, v ∈ R ∨ v ∈ B ∨ v ∈ C ∨ (HasNbr R v ∧ HasNbr B v ∧ HasNbr C v)

def Dom (D : List V) : Prop := ∀ v : V, v ∈ D ∨ HasNbr D v

def Roman (A B : List V) : Prop := Disj A B ∧ ∀ v : V, v ∈ A ∨ v ∈ B ∨ HasNbr A v

def Restrained (D : List V) : Prop := Dom D ∧ ∀ v : V, v ∉ D → ∃ u : V, u ∉ D ∧ adj u v = true

-- Double Roman: A=3, B=2, C=1, unlisted vertices=0.
def DoubleRoman (A B C : List V) : Prop := Disj A B ∧ Disj A C ∧ Disj B C ∧
  (∀ v : V, v ∈ C → HasNbr A v ∨ HasNbr B v) ∧
  (∀ v : V, v ∈ A ∨ v ∈ B ∨ v ∈ C ∨ HasNbr A v ∨
    ∃ x y : V, x ≠ y ∧ x ∈ B ∧ y ∈ B ∧ adj x v = true ∧ adj y v = true)

theorem adj_symm : ∀ u v : V, adj u v = adj v u := by decide

theorem adj_loopless : ∀ v : V, adj v v = false := by decide

theorem degree_nine : ∀ v : V, (nbr v).length = 9 := by decide

theorem vertex_count : vertices.length = 20 := by decide

theorem vertices_nodup : vertices.Nodup := List.nodup_finRange 20

theorem mem_nbr {u v : V} : v ∈ nbr u ↔ adj u v = true := by
  simp [nbr, vertices, List.mem_finRange]

def path (v : V) : List V := if v.val < 18 then
  (List.range (v.val+1)).map fun i => ⟨i%20, Nat.mod_lt _ (by decide)⟩
  else if v.val == 18 then [0,18] else [0,1,19]

def walk : List V → Bool
  | u :: v :: t => adj u v && walk (v :: t)
  | _ => true

theorem connected_paths : ∀ v : V, (path v).head? = some 0 ∧ (path v).getLast? = some v ∧ walk (path v) = true := by decide

theorem centers : Dom [18,19] ∧ Roman [18,19] [] ∧ Restrained [18,19] ∧ DoubleRoman [18,19] [] [] := by
  have hd : Dom [18,19] := by unfold Dom; decide
  have hdis : Disj [18,19] [] := by intro v hv; simp
  have hres : ∀ v:V, v∈[18,19] ∨ ∃ u:V, u∉([18,19]:List V) ∧ adj u v=true := by decide
  refine ⟨hd,⟨hdis,?_⟩,⟨hd,?_⟩,⟨hdis,hdis,?_,?_,?_⟩⟩
  · intro v; rcases hd v with h|h; exact Or.inl h; exact Or.inr (Or.inr h)
  · intro v hv; exact (hres v).resolve_left hv
  · intro v hv; simp at hv
  · intro v hv; simp at hv
  · intro v; rcases hd v with h|h; exact Or.inl h; exact Or.inr (Or.inr (Or.inr (Or.inl h)))

theorem closed_flat_len (R : List V) : (R.flatMap closed).length = 10*R.length := by
  induction R with
  | nil => simp
  | cons a t ih =>
    rw [List.flatMap_cons, List.length_append, ih]
    simp only [closed, List.length_cons, degree_nine]
    omega

theorem cover_red (R B C : List V) (h : Rainbow3 R B C) : vertices ⊆ R.flatMap closed ++ B ++ C := by
  intro v _
  rcases h.2.2.2 v with hr|hb|hc|⟨⟨u,hu,huv⟩,_,_⟩
  · exact List.mem_append_left _ (List.mem_append_left _ (List.mem_flatMap.mpr ⟨v,hr,by simp [closed]⟩))
  · exact List.mem_append_left _ (List.mem_append_right _ hb)
  · exact List.mem_append_right _ hc
  · exact List.mem_append_left _ (List.mem_append_left _ (List.mem_flatMap.mpr ⟨u,hu,by simp [closed,mem_nbr,huv]⟩))

theorem red_at_least_two {R B C : List V} (h : Rainbow3 R B C)
    (small : R.length+B.length+C.length ≤ 7) : 2 ≤ R.length := by
  have cap := vertices_nodup.length_le_of_subset (cover_red R B C h)
  simp only [vertex_count, List.length_append, closed_flat_len] at cap
  omega

theorem disj_symm {R B : List V} (h : Disj R B) : Disj B R := fun v hv hu => h v hu hv

theorem swap_rb {R B C : List V} (h : Rainbow3 R B C) : Rainbow3 B R C := by
  refine ⟨disj_symm h.1,h.2.2.1,h.2.1,?_⟩
  intro v
  rcases h.2.2.2 v with hr|hb|hc|⟨hr,hb,hc⟩
  · exact Or.inr (Or.inl hr)
  · exact Or.inl hb
  · exact Or.inr (Or.inr (Or.inl hc))
  · exact Or.inr (Or.inr (Or.inr ⟨hb,hr,hc⟩))

theorem swap_bc {R B C : List V} (h : Rainbow3 R B C) : Rainbow3 R C B := by
  refine ⟨h.2.1,h.1,disj_symm h.2.2.1,?_⟩
  intro v
  rcases h.2.2.2 v with hr|hb|hc|⟨hr,hb,hc⟩
  · exact Or.inl hr
  · exact Or.inr (Or.inr (Or.inl hb))
  · exact Or.inr (Or.inl hc)
  · exact Or.inr (Or.inr (Or.inr ⟨hr,hc,hb⟩))

theorem two_list {l : List V} (h : l.length = 2) : ∃ a b : V, l = [a,b] := by
  cases l with
  | nil => simp at h
  | cons a t =>
    cases t with
    | nil => simp at h
    | cons b s =>
      have hs : s.length = 0 := by simp only [List.length_cons] at h; omega
      have := List.eq_nil_of_length_eq_zero hs
      subst s
      exact ⟨a,b,rfl⟩

theorem pair_distinct {a b : V} {B C : List V} (h : Rainbow3 [a,b] B C)
    (small : B.length+C.length ≤ 5) : a ≠ b := by
  intro he
  subst b
  have sub : vertices ⊆ closed a ++ B ++ C := by
    intro v _
    rcases h.2.2.2 v with hr|hb|hc|⟨⟨u,hu,huv⟩,_,_⟩
    · have he : v=a := by simpa using hr
      subst v
      exact List.mem_append_left _ (List.mem_append_left _ (by simp [closed]))
    · exact List.mem_append_left _ (List.mem_append_right _ hb)
    · exact List.mem_append_right _ hc
    · have he : u=a := by simpa using hu
      subst u
      exact List.mem_append_left _ (List.mem_append_left _ (by simp [closed,mem_nbr,huv]))
  have cap := vertices_nodup.length_le_of_subset sub
  simp only [vertex_count, List.length_append, closed, List.length_cons, degree_nine] at cap
  omega

theorem swap_red_pair {a b : V} {B C : List V} (h : Rainbow3 [a,b] B C) : Rainbow3 [b,a] B C := by
  have m : ∀ v:V, v∈[b,a] ↔ v∈[a,b] := by intro v; simp [or_comm]
  have nh : ∀ v:V, HasNbr [b,a] v ↔ HasNbr [a,b] v := by intro v; simp [HasNbr,m]
  simpa only [Rainbow3,Disj,m,nh] using h

-- Rotations of the 18-residue cycle also interchange the two centers.
def rot (s : S) (v : V) : V := ⟨if v.val<18 then (v.val+18-s.val)%18 else 18+(v.val-18+s.val)%2, by split <;> omega⟩
def invRot (s : S) (v : V) : V := ⟨if v.val<18 then (v.val+s.val)%18 else 18+(v.val-18+s.val)%2, by split <;> omega⟩

theorem rot_adj : ∀ (s:S) (u v:V), adj (rot s u) (rot s v) = adj u v := by decide

theorem rot_inv : ∀ (s:S) (v:V), rot s (invRot s v) = v := by decide

theorem inv_rot : ∀ (s:S) (v:V), invRot s (rot s v) = v := by decide

theorem rot_inj (s:S) {u v:V} (h : rot s u = rot s v) : u=v := by
  have := congrArg (invRot s) h
  simpa [inv_rot] using this

theorem rot_self : ∀ (s:S), rot s ⟨s.val,by omega⟩ = 0 := by decide

theorem map_disj (s:S) {R B : List V} (h : Disj R B) : Disj (R.map (rot s)) (B.map (rot s)) := by
  intro v hv hu
  obtain ⟨a,ha,hae⟩ := List.mem_map.mp hv
  obtain ⟨b,hb,hbe⟩ := List.mem_map.mp hu
  have he := rot_inj s (hae.trans hbe.symm)
  subst b
  exact h a ha hb

theorem map_nbr (s:S) {R : List V} {v:V} (h : HasNbr R v) : HasNbr (R.map (rot s)) (rot s v) := by
  obtain ⟨u,hu,hv⟩ := h
  exact ⟨rot s u,List.mem_map.mpr ⟨u,hu,rfl⟩,by simpa only [rot_adj] using hv⟩

theorem map_rainbow (s:S) {R B C : List V} (h : Rainbow3 R B C) : Rainbow3 (R.map (rot s)) (B.map (rot s)) (C.map (rot s)) := by
  refine ⟨map_disj s h.1,map_disj s h.2.1,map_disj s h.2.2.1,?_⟩
  intro v
  have hh := h.2.2.2 (invRot s v)
  rcases hh with hr|hb|hc|⟨hr,hb,hc⟩
  · exact Or.inl (List.mem_map.mpr ⟨_,hr,rot_inv s v⟩)
  · exact Or.inr (Or.inl (List.mem_map.mpr ⟨_,hb,rot_inv s v⟩))
  · exact Or.inr (Or.inr (Or.inl (List.mem_map.mpr ⟨_,hc,rot_inv s v⟩)))
  · exact Or.inr (Or.inr (Or.inr (by simpa only [rot_inv] using And.intro (map_nbr s hr) (And.intro (map_nbr s hb) (map_nbr s hc)))))

-- Fast masks and their explicit correspondence to the literal graph.
def cm (v : V) : Nat :=
  match v.val with
  | 0 => 492815 | 1 => 723487 | 2 => 398399 | 3 => 534655 | 4 => 282878
  | 5 => 565756 | 6 => 345080 | 7 => 690160 | 8 => 331745 | 9 => 663490
  | 10 => 278405 | 11 => 556810 | 12 => 327188 | 13 => 654376 | 14 => 522320
  | 15 => 782497 | 16 => 516419 | 17 => 770695 | 18 => 349525 | _ => 699050

def sm (v : V) : Nat := 2^v.val

def full : Nat := 1048575

theorem cm_bits : ∀ u v : V, (cm u).testBit v.val = (decide (u=v) || adj u v) := by decide

theorem cm_bound : ∀ u : V, cm u < 2^20 := by decide

theorem full_bits : ∀ v : V, full.testBit v.val = true := by decide

theorem sm_bits (u v : V) : (sm u).testBit v.val = decide (u=v) := by
  simp [sm, Nat.testBit_two_pow, Fin.ext_iff]

theorem sm_bound (u : V) : sm u < 2^20 := Nat.pow_lt_pow_right (by decide) u.isLt

def unionMask (f : V → Nat) : List V → Nat
  | [] => 0
  | v::l => f v ||| unionMask f l

theorem unionMask_bound (f : V → Nat) (hf : ∀ v, f v < 2^20) (l:List V) : unionMask f l < 2^20 := by
  induction l with
  | nil => simp [unionMask]
  | cons v l ih => exact Nat.or_lt_two_pow (hf v) ih

theorem unionMask_bits (f : V → Nat) (l:List V) (i:Nat) : (unionMask f l).testBit i = true ↔ ∃ u ∈ l, (f u).testBit i = true := by
  induction l with
  | nil => simp [unionMask]
  | cons v l ih =>
    rw [unionMask,Nat.testBit_or,Bool.or_eq_true,ih]
    constructor
    · intro h
      rcases h with hv|⟨u,hu,hb⟩
      · exact ⟨v,by simp,hv⟩
      · exact ⟨u,by simp [hu],hb⟩
    · intro h
      obtain ⟨u,hu,hb⟩ := h
      rcases List.mem_cons.mp hu with he|he
      · subst u; exact Or.inl hb
      · exact Or.inr ⟨u,he,hb⟩

def coverMask (T L : List V) : Nat := unionMask sm T ||| unionMask cm L

theorem cover_full (T L:List V) (h : ∀ v:V, v∈T ∨ HasNbr L v) : coverMask T L = full := by
  apply Nat.eq_of_testBit_eq
  intro i
  by_cases hi : i<20
  · let v : V := ⟨i,hi⟩
    change (coverMask T L).testBit v.val = full.testBit v.val
    rw [full_bits]
    simp only [coverMask,Nat.testBit_or,Bool.or_eq_true,unionMask_bits,sm_bits,cm_bits]
    rcases h v with hv|⟨u,hu,huv⟩
    · exact Or.inl ⟨v,hv,by simp⟩
    · exact Or.inr ⟨u,hu,by simp [huv]⟩
  · have hp : 2^20 ≤ 2^i := Nat.pow_le_pow_right (by decide) (by omega)
    unfold coverMask
    rw [Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le (Nat.or_lt_two_pow (unionMask_bound sm sm_bound T) (unionMask_bound cm cm_bound L)) hp),
      Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le (by decide : full < 2^20) hp)]

def missing (b:V) : List V := vertices.filter fun v => !((cm 0 ||| cm b).testBit v.val)

theorem missing_nodup (b:V) : (missing b).Nodup := vertices_nodup.filter _

theorem missing_min : ∀ b:V, 4 ≤ (missing b).length := by decide

theorem missing_covered {b x y : V} {C:List V} (h : Rainbow3 [0,b] [x,y] C) : missing b ⊆ [x,y]++C := by
  intro v hv
  have hm := (List.mem_filter.mp hv).2
  simp only [Bool.not_eq_true',Nat.testBit_or,Bool.or_eq_false_iff,cm_bits] at hm
  rcases h.2.2.2 v with hr|hb|hc|⟨⟨u,hu,huv⟩,_,_⟩
  · simp only [List.mem_cons,List.mem_nil_iff,or_false] at hr
    rcases hr with he|he
    · subst v; simp at hm
    · subst v; simp at hm
  · exact List.mem_append_left _ hb
  · exact List.mem_append_right _ hc
  · simp only [List.mem_cons,List.mem_nil_iff,or_false] at hu
    rcases hu with he|he
    · subst u; simp [huv] at hm
    · subst u; simp [huv] at hm

-- A list of at most five vertices containing a nodup list of at least four
-- is contained in the latter plus at most one extra vertex.
theorem one_extra (M T : List V) (nd:M.Nodup) (hsub:M⊆T)
    (lo:4≤M.length) (hi:T.length≤5) : ∃ w ∈ T, T⊆w::M ∧ (M.length=5 → w∈M) := by
  by_cases ex : ∃ w∈T, w∉M
  · obtain ⟨w,hw,hn⟩ := ex
    refine ⟨w,hw,?_,?_⟩
    · intro z hz
      by_cases ze : z=w
      · simp [ze]
      · by_cases zm : z∈M
        · simp [zm]
        · exfalso
          have nd' : (w::z::M).Nodup := by simp [List.nodup_cons,nd,hn,zm,Ne.symm ze]
          have sub' : w::z::M ⊆ T := by
            intro u hu
            simp only [List.mem_cons] at hu
            rcases hu with he|he|he
            · simpa [he] using hw
            · simpa [he] using hz
            · exact hsub he
          have cap := nd'.length_le_of_subset sub'
          simp only [List.length_cons] at cap
          omega
    · intro he
      have nd' : (w::M).Nodup := List.nodup_cons.mpr ⟨hn,nd⟩
      have sub' : w::M⊆T := by
        intro u hu
        rcases List.mem_cons.mp hu with hu|hu
        · simpa [hu] using hw
        · exact hsub hu
      have cap := nd'.length_le_of_subset sub'
      simp only [List.length_cons] at cap
      omega
  · have hs : T⊆M := by
      intro w hw
      by_cases hn : w∈M
      · exact hn
      · exact False.elim (ex ⟨w,hw,hn⟩)
    cases M with
    | nil => simp at lo
    | cons w t =>
      have hw : w∈T := hsub (by simp)
      refine ⟨w,hw,?_,by simp⟩
      intro v hv
      exact List.mem_cons_of_mem _ (hs hv)

def allowed (b w:V) : List V := w::missing b

def rest (b w x y:V) : List V := (allowed b w).filter fun v => (v != x) && (v != y)

def test (b w x y:V) : Bool :=
  (x != y) && (coverMask (0::b::allowed b w) [x,y] == full) &&
  (coverMask (0::b::allowed b w) (rest b w x y) == full)

def bad (b w:V) : Bool :=
  if (missing b).length ≤ 5 ∧ w ≠ 0 ∧ w ≠ b ∧ ((missing b).length=5 → w∈missing b) then
    (allowed b w).any fun x => (allowed b w).any fun y => test b w x y
  else false

theorem no_bad : ∀ b w : V, bad b w = false := by decide

theorem normalized_impossible {b x y:V} {C:List V} (h:Rainbow3 [0,b] [x,y] C) (small:C.length≤3) : False := by
  let M := missing b
  let T := [x,y]++C
  have hsub : M⊆T := missing_covered h
  have lo : 4≤M.length := missing_min b
  have hi : T.length≤5 := by simp [T]; omega
  have ml := (missing_nodup b).length_le_of_subset hsub
  obtain ⟨w,hw,hT,hw5⟩ := one_extra M T (missing_nodup b) hsub lo hi
  have hw0 : w≠0 := by
    intro he
    subst w
    rcases List.mem_append.mp hw with hh|hh
    · exact h.1 0 (by simp) hh
    · exact h.2.1 0 (by simp) hh
  have hwb : w≠b := by
    intro he
    subst w
    rcases List.mem_append.mp hw with hh|hh
    · exact h.1 b (by simp) hh
    · exact h.2.1 b (by simp) hh
  have hxy : x≠y := pair_distinct (swap_rb h) (by simp; omega)
  have hx : x∈allowed b w := hT (by simp [T])
  have hy : y∈allowed b w := hT (by simp [T])
  have hc : C ⊆ rest b w x y := by
    intro v hv
    apply List.mem_filter.mpr
    refine ⟨hT (List.mem_append_right _ hv),?_⟩
    have hxv : v≠x := fun he => h.2.2.1 v (by simp [he]) hv
    have hyv : v≠y := fun he => h.2.2.1 v (by simp [he]) hv
    simp [hxv,hyv]
  have allmem : ∀ v:V, v∈[0,b] ∨ v∈[x,y] ∨ v∈C → v∈0::b::allowed b w := by
    intro v hv
    rcases hv with hv|hv|hv
    · simp only [List.mem_cons,List.mem_nil_iff,or_false] at hv
      rcases hv with hv|hv <;> simp [hv]
    · exact List.mem_cons_of_mem _ (List.mem_cons_of_mem _ (hT (List.mem_append_left _ hv)))
    · exact List.mem_cons_of_mem _ (List.mem_cons_of_mem _ (hT (List.mem_append_right _ hv)))
  have cb : coverMask (0::b::allowed b w) [x,y] = full := by
    apply cover_full
    intro v
    rcases h.2.2.2 v with hr|hb|hc0|⟨_,hb,_⟩
    · exact Or.inl (allmem v (Or.inl hr))
    · exact Or.inl (allmem v (Or.inr (Or.inl hb)))
    · exact Or.inl (allmem v (Or.inr (Or.inr hc0)))
    · exact Or.inr hb
  have cc : coverMask (0::b::allowed b w) (rest b w x y) = full := by
    apply cover_full
    intro v
    rcases h.2.2.2 v with hr|hb|hc0|⟨_,_,⟨u,hu,huv⟩⟩
    · exact Or.inl (allmem v (Or.inl hr))
    · exact Or.inl (allmem v (Or.inr (Or.inl hb)))
    · exact Or.inl (allmem v (Or.inr (Or.inr hc0)))
    · exact Or.inr ⟨u,hc hu,huv⟩
  have ht : test b w x y = true := by simp [test,hxy,cb,cc]
  have hcondition : (missing b).length ≤ 5 ∧ w ≠ 0 ∧ w ≠ b ∧ ((missing b).length=5 → w∈missing b) := ⟨Nat.le_trans ml hi,hw0,hwb,hw5⟩
  have hbad : bad b w = true := by
    rw [bad, ite_eq_left hcondition]
    apply List.any_eq_true.mpr
    refine ⟨x,hx,?_⟩
    exact List.any_eq_true.mpr ⟨y,hy,ht⟩
  rw [no_bad b w] at hbad
  contradiction

theorem residue_impossible {a b x y:V} {C:List V} (ha:a.val<18) (h:Rainbow3 [a,b] [x,y] C) (small:C.length≤3) : False := by
  let s : S := ⟨a.val,ha⟩
  have h0 : rot s a = 0 := rot_self s
  have h' := map_rainbow s h
  simp only [List.map_cons,List.map_nil,h0] at h'
  exact normalized_impossible h' (by simpa using small)

theorem two_pairs_impossible {a b x y:V} {C:List V} (h:Rainbow3 [a,b] [x,y] C) (small:C.length≤3) : False := by
  by_cases ha : a.val<18
  · exact residue_impossible ha h small
  · by_cases hb : b.val<18
    · exact residue_impossible hb (swap_red_pair h) small
    · by_cases hx : x.val<18
      · exact residue_impossible hx (swap_rb h) small
      · by_cases hy : y.val<18
        · exact residue_impossible hy (swap_red_pair (swap_rb h)) small
        · have hab : a≠b := pair_distinct h (by simp; omega)
          have hax : a≠x := fun he => h.1 a (by simp) (by simp [he])
          have hbx : b≠x := fun he => h.1 b (by simp) (by simp [he])
          have hab' : a.val≠b.val := fun he => hab (Fin.ext he)
          have hax' : a.val≠x.val := fun he => hax (Fin.ext he)
          have hbx' : b.val≠x.val := fun he => hbx (Fin.ext he)
          have ha' := a.isLt
          have hb' := b.isLt
          have hx' := x.isLt
          omega

theorem two_pair_lists {R B C : List V} (h:Rainbow3 R B C) (hr:R.length=2) (hb:B.length=2) (hc:C.length≤3) : False := by
  obtain ⟨a,b,he⟩ := two_list hr
  obtain ⟨x,y,hf⟩ := two_list hb
  subst R B
  exact two_pairs_impossible h hc

theorem rainbow_lower (R B C : List V) (h:Rainbow3 R B C) : 8≤R.length+B.length+C.length := by
  by_cases ht : 8≤R.length+B.length+C.length
  · exact ht
  · exfalso
    have hs : R.length+B.length+C.length≤7 := by omega
    have hr := red_at_least_two h hs
    have hb := red_at_least_two (swap_rb h) (by omega)
    have hc := red_at_least_two (swap_rb (swap_bc h)) (by omega)
    have cases' : (R.length=2 ∧ B.length=2) ∨ (R.length=2 ∧ C.length=2) ∨ (B.length=2 ∧ C.length=2) := by omega
    rcases cases' with ⟨hr,hb⟩|⟨hr,hc⟩|⟨hb,hc⟩
    · exact two_pair_lists h hr hb (by omega)
    · exact two_pair_lists (swap_bc h) hr hc (by omega)
    · exact two_pair_lists (swap_bc (swap_rb h)) hb hc (by omega)

theorem rainbow_exact : Rainbow3 [12,15] [3,8,14] [1,6,13] ∧ ∀ R B C : List V, Rainbow3 R B C → 8≤R.length+B.length+C.length  := by
  refine ⟨⟨?_,?_,?_,?_⟩,rainbow_lower⟩
  · intro v hv; simp at hv; rcases hv with h|h <;> subst v <;> decide
  · intro v hv; simp at hv; rcases hv with h|h <;> subst v <;> decide
  · intro v hv; simp at hv; rcases hv with h|h|h <;> subst v <;> decide
  · decide

theorem literal_disproof : Roman [18,19] [] ∧ Restrained [18,19] ∧ DoubleRoman [18,19] [] [] ∧ (∀ R B C : List V, Rainbow3 R B C → 6<R.length+B.length+C.length) :=
  ⟨centers.2.1,centers.2.2.1,centers.2.2.2,fun R B C h => by have := rainbow_lower R B C h; omega⟩

#print axioms adj_symm
#print axioms adj_loopless
#print axioms degree_nine
#print axioms connected_paths
#print axioms centers
#print axioms rot_adj
#print axioms map_rainbow
#print axioms cover_full
#print axioms one_extra
#print axioms no_bad
#print axioms normalized_impossible
#print axioms rainbow_exact
#print axioms literal_disproof
end RainbowThree57
