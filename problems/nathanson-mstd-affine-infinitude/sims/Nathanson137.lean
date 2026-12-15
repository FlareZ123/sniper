import Std

namespace Nathanson137

-- A finite set is represented by membership in a list; cardinality ignores repetitions.
def uniq [DecidableEq α] : List α → List α
  | [] => []
  | a :: l => if a ∈ uniq l then uniq l else a :: uniq l

@[simp] theorem mem_uniq [DecidableEq α] {a : α} {l : List α} :
    a ∈ uniq l ↔ a ∈ l := by
  induction l generalizing a with
  | nil => simp [uniq]
  | cons b l ih =>
    simp only [uniq]
    split <;> rename_i h
    · rw [ih] at h
      rw [ih, List.mem_cons]
      constructor
      · exact Or.inr
      · rintro (rfl | h') <;> assumption
    · simp [ih]

 theorem nodup_uniq [DecidableEq α] (l : List α) : (uniq l).Nodup := by
  induction l with
  | nil => simp [uniq]
  | cons a l ih =>
    simp only [uniq]
    split <;> rename_i h
    · exact ih
    · exact List.nodup_cons.mpr ⟨h, ih⟩

def card [DecidableEq α] (l : List α) : Nat := (uniq l).length

theorem card_eq_length [DecidableEq α] {l r : List α} (hr : r.Nodup)
    (h : ∀ a, a ∈ l ↔ a ∈ r) : card l = r.length := by
  apply Nat.le_antisymm
  · apply (nodup_uniq l).length_le_of_subset
    intro a ha
    exact (h a).mp (mem_uniq.mp ha)
  · apply hr.length_le_of_subset
    intro a ha
    exact mem_uniq.mpr ((h a).mpr ha)

theorem card_nodup [DecidableEq α] {l : List α} (h : l.Nodup) : card l = l.length :=
  card_eq_length h (fun _ => Iff.rfl)

theorem card_congr [DecidableEq α] {l r : List α} (h : ∀ a, a ∈ l ↔ a ∈ r) :
    card l = card r :=
  card_eq_length (nodup_uniq r) (fun a => (h a).trans mem_uniq.symm)

theorem nodup_map_on {l : List α} {f : α → β} (hl : l.Nodup)
    (hf : ∀ a ∈ l, ∀ b ∈ l, f a = f b → a = b) : (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    rw [List.nodup_cons] at hl
    simp only [List.map_cons, List.nodup_cons]
    constructor
    · intro h
      rcases List.mem_map.mp h with ⟨b,hb,he⟩
      have hab := hf b (List.mem_cons_of_mem _ hb) a (by simp) he
      exact hl.1 (hab ▸ hb)
    · exact ih hl.2 (fun a ha b hb => hf a (List.mem_cons_of_mem _ ha) b (List.mem_cons_of_mem _ hb))

theorem card_map_on [DecidableEq α] [DecidableEq β] {l : List α} {f : α → β}
    (hf : ∀ a ∈ l, ∀ b ∈ l, f a = f b → a = b) : card (l.map f) = card l := by
  have hn := nodup_map_on (nodup_uniq l) (fun a ha b hb => hf a (mem_uniq.mp ha) b (mem_uniq.mp hb))
  have h : ∀ x, x ∈ l.map f ↔ x ∈ (uniq l).map f := by
    intro x
    simp only [List.mem_map, mem_uniq]
  rw [card_eq_length hn h, List.length_map]
  rfl

abbrev Point := Int × Int

def addP (a b : Point) : Point := (a.1+b.1, a.2+b.2)
def subP (a b : Point) : Point := (a.1-b.1, a.2-b.2)
def pairs (f : α → α → β) (l : List α) : List β := l.flatMap (fun a => l.map (f a))

theorem mem_pairs {f : α → α → β} {l : List α} {x : β} :
    x ∈ pairs f l ↔ ∃ a ∈ l, ∃ b ∈ l, f a b = x := by
  simp [pairs, List.mem_flatMap, List.mem_map]

def project (M : Int) (p : Point) : Int := p.1 + M*p.2

theorem project_inj (M lo hi : Int) (hM : hi-lo < M) (a b : Point)
    (ha : lo ≤ a.1 ∧ a.1 ≤ hi) (hb : lo ≤ b.1 ∧ b.1 ≤ hi)
    (he : project M a = project M b) : a = b := by
  have hm : 0 < M := by omega
  have h1 : (a.1-lo + M*a.2) % M = (b.1-lo + M*b.2) % M := by
    congr 1
    unfold project at he
    omega
  rw [Int.add_mul_emod_self_left, Int.add_mul_emod_self_left,
    Int.emod_eq_of_lt (by omega : 0 ≤ a.1-lo) (by omega : a.1-lo < M),
    Int.emod_eq_of_lt (by omega : 0 ≤ b.1-lo) (by omega : b.1-lo < M)] at h1
  have h2 : a.1 = b.1 := by omega
  have h3 : M*a.2 = M*b.2 := by
    unfold project at he
    omega
  exact Prod.ext h2 (Int.eq_of_mul_eq_mul_left (by omega) h3)

theorem project_add (M : Int) (a b : Point) :
    project M (addP a b) = project M a + project M b := by
  simp only [project, addP, Int.mul_add]
  omega

theorem project_sub (M : Int) (a b : Point) :
    project M (subP a b) = project M a - project M b := by
  simp only [project, subP, Int.mul_sub]
  omega

theorem card_project (M lo hi : Int) (hM : hi-lo < M) (P : List Point)
    (hP : ∀ a ∈ P, lo ≤ a.1 ∧ a.1 ≤ hi) : card (P.map (project M)) = card P :=
  card_map_on (fun a ha b hb => project_inj M lo hi hM a b (hP a ha) (hP b hb))

def MSTD (A : List Int) : Prop := card (pairs (·-·) A) < card (pairs (·+·) A)

theorem project_mstd (M lo hi : Int) (hM : 2*(hi-lo) < M) (P : List Point)
    (hP : ∀ a ∈ P, lo ≤ a.1 ∧ a.1 ≤ hi)
    (he : card (pairs subP P) < card (pairs addP P)) : MSTD (P.map (project M)) := by
  have hs : ∀ x, x ∈ pairs (·+·) (P.map (project M)) ↔ x ∈ (pairs addP P).map (project M) := by
    intro x
    simp only [mem_pairs, List.mem_map]
    constructor
    · rintro ⟨a,⟨u,hu,rfl⟩,b,⟨v,hv,rfl⟩,rfl⟩
      exact ⟨addP u v,⟨u,hu,v,hv,rfl⟩,project_add M u v⟩
    · rintro ⟨p,⟨a,ha,b,hb,rfl⟩,rfl⟩
      exact ⟨project M a,⟨a,ha,rfl⟩,project M b,⟨b,hb,rfl⟩,(project_add M a b).symm⟩
  have hd : ∀ x, x ∈ pairs (·-·) (P.map (project M)) ↔ x ∈ (pairs subP P).map (project M) := by
    intro x
    simp only [mem_pairs, List.mem_map]
    constructor
    · rintro ⟨a,⟨u,hu,rfl⟩,b,⟨v,hv,rfl⟩,rfl⟩
      exact ⟨subP u v,⟨u,hu,v,hv,rfl⟩,project_sub M u v⟩
    · rintro ⟨p,⟨a,ha,b,hb,rfl⟩,rfl⟩
      exact ⟨project M a,⟨a,ha,rfl⟩,project M b,⟨b,hb,rfl⟩,(project_sub M a b).symm⟩
  have hsc := card_project M (2*lo) (2*hi) (by omega) (pairs addP P) (by
    intro p hp
    obtain ⟨a,ha,b,hb,rfl⟩ := mem_pairs.mp hp
    have := hP a ha; have := hP b hb
    simp [addP]; omega)
  have hdc := card_project M (lo-hi) (hi-lo) (by omega) (pairs subP P) (by
    intro p hp
    obtain ⟨a,ha,b,hb,rfl⟩ := mem_pairs.mp hp
    have := hP a ha; have := hP b hb
    simp [subP]; omega)
  unfold MSTD
  rw [card_congr hs, card_congr hd, hsc, hdc]
  exact he


-- Cross-multiplied form of affine equivalence. With distinct integer points,
-- real affine equivalence necessarily has rational slope and intercept.
def AffineEquiv (A B : List Int) : Prop :=
  ∃ a b c : Int, a ≠ 0 ∧ c ≠ 0 ∧
    (∀ x ∈ A, ∃ y ∈ B, c*y = a*x+b) ∧
    (∀ y ∈ B, ∃ x ∈ A, c*y = a*x+b)

def Adjacent (A : List Int) : Prop := ∃ x, x ∈ A ∧ x+1 ∈ A

def Span (A : List Int) (lo hi : Int) : Prop :=
  lo ∈ A ∧ hi ∈ A ∧ ∀ x ∈ A, lo ≤ x ∧ x ≤ hi

theorem affine_unit_slope {A B : List Int} {a b c : Int} (ha : a ≠ 0) (hc : c ≠ 0)
    (f : ∀ x ∈ A, ∃ y ∈ B, c*y = a*x+b)
    (g : ∀ y ∈ B, ∃ x ∈ A, c*y = a*x+b)
    (hA : Adjacent A) (hB : Adjacent B) : a = c ∨ a = -c := by
  obtain ⟨x,hx,hx1⟩ := hA
  obtain ⟨y,hy,hy1⟩ := hB
  obtain ⟨u,_,hu⟩ := f x hx
  obtain ⟨v,_,hv⟩ := f (x+1) hx1
  obtain ⟨s,_,hs⟩ := g y hy
  obtain ⟨t,_,ht⟩ := g (y+1) hy1
  have h1 : c*(v-u) = a := by
    rw [Int.mul_sub, Int.mul_add, Int.mul_one] at *
    omega
  have h2 : a*(t-s) = c := by
    rw [Int.mul_sub, Int.mul_add, Int.mul_one] at *
    omega
  have h3 := congrArg Int.natAbs h1
  have h4 := congrArg Int.natAbs h2
  rw [Int.natAbs_mul] at h3 h4
  have h5 : c.natAbs ≤ a.natAbs := by
    rw [← h3]; exact Nat.le_mul_of_pos_right _ (Int.natAbs_pos.mpr (by intro h; rw [h,Int.mul_zero] at h1; exact ha h1.symm))
  have h6 : a.natAbs ≤ c.natAbs := by
    rw [← h4]; exact Nat.le_mul_of_pos_right _ (Int.natAbs_pos.mpr (by intro h; rw [h,Int.mul_zero] at h2; exact hc h2.symm))
  exact Int.natAbs_eq_natAbs_iff.mp (Nat.le_antisymm h6 h5)

theorem affine_preserves_span {A B : List Int} {l h l' h' : Int}
    (e : AffineEquiv A B) (hA : Adjacent A) (hB : Adjacent B)
    (sA : Span A l h) (sB : Span B l' h') : h-l = h'-l' := by
  obtain ⟨a,b,c,ha,hc,f,g⟩ := e
  obtain ⟨u,hu,eu⟩ := f l sA.1
  obtain ⟨v,hv,ev⟩ := f h sA.2.1
  obtain ⟨s,hs,es⟩ := g l' sB.1
  obtain ⟨t,ht,et⟩ := g h' sB.2.1
  have h1 : c*(v-u) = a*(h-l) := by rw [Int.mul_sub,Int.mul_sub]; omega
  have h2 : c*(h'-l') = a*(t-s) := by rw [Int.mul_sub,Int.mul_sub]; omega
  have bu := sB.2.2 u hu
  have bv := sB.2.2 v hv
  have bs := sA.2.2 s hs
  have bt := sA.2.2 t ht
  rcases affine_unit_slope ha hc f g hA hB with he|he
  · rw [he] at h1 h2
    have := Int.eq_of_mul_eq_mul_left hc h1
    have := Int.eq_of_mul_eq_mul_left hc h2
    omega
  · rw [he, Int.neg_mul, ← Int.mul_neg] at h1 h2
    have := Int.eq_of_mul_eq_mul_left hc h1
    have := Int.eq_of_mul_eq_mul_left hc h2
    omega


-- Three independent small planar certificates.
def P11 : List Point := [(1,0),(1,1),(2,1),(0,2),(1,2),(2,3),(0,4),(2,5),(0,6),(1,6),(1,7)]
def P12 : List Point := [(0,0),(4,0),(-4,0),(-2,2),(2,-2),(5,0),(-5,0),(4,2),(-4,-2),(1,2),(-1,-2),(-1,0)]
def P13 : List Point := [(2,0),(3,0),(0,1),(1,1),(4,1),(0,2),(1,2),(4,2),(0,3),(3,3),(4,3),(1,4),(2,4)]

set_option maxRecDepth 10000 in
set_option maxHeartbeats 5000000 in
theorem small_counts :
  card P11 = 11 ∧ card (pairs addP P11) = 48 ∧ card (pairs subP P11) = 47 ∧
  card P12 = 12 ∧ card (pairs addP P12) = 58 ∧ card (pairs subP P12) = 57 ∧
  card P13 = 13 ∧ card (pairs addP P13) = 60 ∧ card (pairs subP P13) = 59 := by decide

-- A horizontal pair remains adjacent after projection.
theorem adjacent_project (P : List Point) (M x y : Int)
    (h : (x,y) ∈ P) (h' : (x+1,y) ∈ P) : Adjacent (P.map (project M)) := by
  refine ⟨project M (x,y),List.mem_map.mpr ⟨_,h,rfl⟩,List.mem_map.mpr ⟨_,h',?_⟩⟩
  unfold project; simp; omega

-- The exact endpoint data is checked for each fixed template.
theorem small11 (M : Int) (hM : 20 < M) :
    card (P11.map (project M)) = 11 ∧ MSTD (P11.map (project M)) ∧
    Adjacent (P11.map (project M)) ∧ Span (P11.map (project M)) (1) (1+7*M) := by
  have hb : ∀ a ∈ P11, 0 ≤ a.1 ∧ a.1 ≤ 2 := by
    intro a ha; simp [P11] at ha; rcases ha with h|h|h|h|h|h|h|h|h|h|h <;> subst a <;> decide
  refine ⟨(card_project M 0 2 (by omega) P11 hb).trans small_counts.1,
    project_mstd M 0 2 (by omega) P11 hb (by rw [small_counts.2.1,small_counts.2.2.1]; decide),
    adjacent_project P11 M 1 1 (by decide) (by decide), ?_⟩
  refine ⟨List.mem_map.mpr ⟨(1,0),by decide,by simp [project]⟩,
    List.mem_map.mpr ⟨(1,7),by decide,by simp [project,Int.mul_comm]⟩,?_⟩
  intro x hx
  obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hx
  simp [P11] at hp
  rcases hp with h|h|h|h|h|h|h|h|h|h|h <;> subst p <;> simp [project] <;> omega

theorem small12 (M : Int) (hM : 20 < M) :
    card (P12.map (project M)) = 12 ∧ MSTD (P12.map (project M)) ∧
    Adjacent (P12.map (project M)) ∧ Span (P12.map (project M)) (-4-2*M) (4+2*M) := by
  have hb : ∀ a ∈ P12, -5 ≤ a.1 ∧ a.1 ≤ 5 := by
    intro a ha; simp [P12] at ha; rcases ha with h|h|h|h|h|h|h|h|h|h|h|h <;> subst a <;> decide
  refine ⟨(card_project M (-5) 5 (by omega) P12 hb).trans small_counts.2.2.2.1,
    project_mstd M (-5) 5 (by omega) P12 hb (by rw [small_counts.2.2.2.2.1,small_counts.2.2.2.2.2.1]; decide),
    adjacent_project P12 M (-1) 0 (by decide) (by decide), ?_⟩
  refine ⟨List.mem_map.mpr ⟨(-4,-2),by decide,by simp [project,Int.mul_comm]; omega⟩,
    List.mem_map.mpr ⟨(4,2),by decide,by simp [project,Int.mul_comm]⟩,?_⟩
  intro x hx
  obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hx
  simp [P12] at hp
  rcases hp with h|h|h|h|h|h|h|h|h|h|h|h <;> subst p <;> simp [project] <;> omega

theorem small13 (M : Int) (hM : 20 < M) :
    card (P13.map (project M)) = 13 ∧ MSTD (P13.map (project M)) ∧
    Adjacent (P13.map (project M)) ∧ Span (P13.map (project M)) (2) (2+4*M) := by
  have hb : ∀ a ∈ P13, 0 ≤ a.1 ∧ a.1 ≤ 4 := by
    intro a ha; simp [P13] at ha; rcases ha with h|h|h|h|h|h|h|h|h|h|h|h|h <;> subst a <;> decide
  refine ⟨(card_project M 0 4 (by omega) P13 hb).trans small_counts.2.2.2.2.2.2.1,
    project_mstd M 0 4 (by omega) P13 hb (by rw [small_counts.2.2.2.2.2.2.2.1,small_counts.2.2.2.2.2.2.2.2]; decide),
    adjacent_project P13 M 2 0 (by decide) (by decide), ?_⟩
  refine ⟨List.mem_map.mpr ⟨(2,0),by decide,by simp [project]⟩,
    List.mem_map.mpr ⟨(2,4),by decide,by simp [project,Int.mul_comm]⟩,?_⟩
  intro x hx
  obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hx
  simp [P13] at hp
  rcases hp with h|h|h|h|h|h|h|h|h|h|h|h|h <;> subst p <;> simp [project] <;> omega

-- Literal countably infinite pairwise affinely inequivalent family.
def InfiniteMSTD (k : Nat) : Prop :=
  ∃ F : Nat → List Int, (∀ n, card (F n) = k ∧ MSTD (F n)) ∧
    ∀ i j, i ≠ j → ¬ AffineEquiv (F i) (F j)

theorem infinite11 : InfiniteMSTD 11 := by
  refine ⟨fun n => P11.map (project ((n:Int)+21)),?_,?_⟩
  · intro n; have h := small11 ((n:Int)+21) (by omega); exact ⟨h.1,h.2.1⟩
  · intro i j hij e
    have hi := small11 ((i:Int)+21) (by omega)
    have hj := small11 ((j:Int)+21) (by omega)
    have h := affine_preserves_span e hi.2.2.1 hj.2.2.1 hi.2.2.2 hj.2.2.2
    exact hij (by omega)

theorem infinite12 : InfiniteMSTD 12 := by
  refine ⟨fun n => P12.map (project ((n:Int)+21)),?_,?_⟩
  · intro n; have h := small12 ((n:Int)+21) (by omega); exact ⟨h.1,h.2.1⟩
  · intro i j hij e
    have hi := small12 ((i:Int)+21) (by omega)
    have hj := small12 ((j:Int)+21) (by omega)
    have h := affine_preserves_span e hi.2.2.1 hj.2.2.1 hi.2.2.2 hj.2.2.2
    exact hij (by omega)

theorem infinite13 : InfiniteMSTD 13 := by
  refine ⟨fun n => P13.map (project ((n:Int)+21)),?_,?_⟩
  · intro n; have h := small13 ((n:Int)+21) (by omega); exact ⟨h.1,h.2.1⟩
  · intro i j hij e
    have hi := small13 ((i:Int)+21) (by omega)
    have hj := small13 ((j:Int)+21) (by omega)
    have h := affine_preserves_span e hi.2.2.1 hj.2.2.1 hi.2.2.2 hj.2.2.2
    exact hij (by omega)


-- A horizontal row block, consecutive integer levels lo,...,lo+n-1.
def block (X : List Int) (lo : Int) (n : Nat) : List Point :=
  (List.range n).flatMap (fun (i : Nat) => X.map (fun x => (x,lo+(i:Int))))

theorem mem_block {X : List Int} {lo : Int} {n : Nat} {p : Point} :
    p ∈ block X lo n ↔ p.1 ∈ X ∧ lo ≤ p.2 ∧ p.2 < lo+(n:Int) := by
  rcases p with ⟨x,y⟩
  simp only [block,List.mem_flatMap,List.mem_range,List.mem_map,Prod.mk.injEq]
  constructor
  · rintro ⟨i,hi,z,hz,rfl,rfl⟩
    exact ⟨hz,by omega,by omega⟩
  · rintro ⟨hx,hlo,hhi⟩
    refine ⟨(y-lo).toNat,by omega,x,hx,rfl,?_⟩
    omega

theorem block_length (X : List Int) (lo : Int) (n : Nat) :
    (block X lo n).length = n*X.length := by
  simp [block,List.length_flatMap,List.map_const',List.sum_replicate_nat]

theorem block_nodup {X : List Int} (hX : X.Nodup) (lo : Int) (n : Nat) :
    (block X lo n).Nodup := by
  unfold block List.Nodup
  rw [List.pairwise_flatMap]
  constructor
  · intro a ha
    apply nodup_map_on hX
    intro x hx y hy he
    exact congrArg Prod.fst he
  · apply List.Pairwise.imp _ List.nodup_range
    intro a b hab x hx y hy he
    obtain ⟨u,hu,rfl⟩ := List.mem_map.mp hx
    obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hy
    have := congrArg Prod.snd he
    exact hab (by simp at this; omega)

-- Concatenating two separated blocks preserves distinctness.
theorem nodup_append_of_levels {A B : List Point} (hA : A.Nodup) (hB : B.Nodup)
    (m : Int) (ha : ∀ p ∈ A, p.2 < m) (hb : ∀ p ∈ B, m ≤ p.2) : (A++B).Nodup := by
  refine List.nodup_append.mpr ⟨hA,hB,?_⟩
  intro x hx y hy e
  have := ha x hx; have := hb y hy
  subst y; omega

def cross (f : Int → Int → Int) (X Y : List Int) : List Int :=
  X.flatMap (fun x => Y.map (f x))

theorem mem_cross {f : Int → Int → Int} {X Y : List Int} {z : Int} :
    z ∈ cross f X Y ↔ ∃ x ∈ X, ∃ y ∈ Y, f x y = z := by
  simp [cross,List.mem_flatMap,List.mem_map]

def layers (L H R : List Int) (n : Nat) : List Point :=
  block L 0 1 ++ block H 1 n ++ block R ((n:Int)+1) 1

theorem mem_layers {L H R : List Int} {n : Nat} {p : Point} :
    p ∈ layers L H R n ↔
    (p.1 ∈ L ∧ p.2 = 0) ∨ (p.1 ∈ H ∧ 1 ≤ p.2 ∧ p.2 ≤ (n:Int)) ∨
    (p.1 ∈ R ∧ p.2 = (n:Int)+1) := by
  simp only [layers,List.mem_append,mem_block]
  constructor
  · rintro ((⟨hx,hl,hh⟩|⟨hx,hl,hh⟩)|⟨hx,hl,hh⟩)
    · exact Or.inl ⟨hx,by omega⟩
    · exact Or.inr (Or.inl ⟨hx,hl,by omega⟩)
    · exact Or.inr (Or.inr ⟨hx,by omega⟩)
  · rintro (⟨hx,he⟩|⟨hx,hl,hh⟩|⟨hx,he⟩)
    · exact Or.inl (Or.inl ⟨hx,by omega,by omega⟩)
    · exact Or.inl (Or.inr ⟨hx,hl,by omega⟩)
    · exact Or.inr ⟨hx,by omega,by omega⟩

theorem layers_nodup {L H R : List Int} (hl : L.Nodup) (hh : H.Nodup) (hr : R.Nodup) (n : Nat) :
    (layers L H R n).Nodup := by
  have hlh : (block L 0 1 ++ block H 1 n).Nodup := by
    apply nodup_append_of_levels (block_nodup hl 0 1) (block_nodup hh 1 n) 1
    · intro p hp; have := (mem_block.mp hp).2.2; omega
    · intro p hp; exact (mem_block.mp hp).2.1
  unfold layers
  apply nodup_append_of_levels hlh (block_nodup hr ((n:Int)+1) 1) ((n:Int)+1)
  · intro p hp
    rcases List.mem_append.mp hp with h|h
    · have := (mem_block.mp h).2.2; omega
    · have := (mem_block.mp h).2.2; omega
  · intro p hp; exact (mem_block.mp hp).2.1

theorem layers_card {L H R : List Int} (hl : L.Nodup) (hh : H.Nodup) (hr : R.Nodup) (n : Nat) :
    card (layers L H R n) = L.length + n*H.length + R.length := by
  rw [card_nodup (layers_nodup hl hh hr n)]
  simp only [layers,List.length_append,block_length,Nat.one_mul]

-- The exact sum-layer set and difference-layer set.
def sumLayers (L H R : List Int) (n : Nat) : List Point :=
  block (uniq (cross (·+·) L L)) 0 1 ++
  block (uniq (cross (·+·) L H)) 1 1 ++
  block (uniq (cross (·+·) H H)) 2 (2*n-1) ++
  block (uniq (cross (·+·) H R)) (2*(n:Int)+1) 1 ++
  block (uniq (cross (·+·) R R)) (2*(n:Int)+2) 1

def diffLayers (L H R : List Int) (n : Nat) : List Point :=
  block (uniq (cross (·-·) L R)) (-((n:Int)+1)) 1 ++
  block (uniq (cross (·-·) L H ++ cross (·-·) H R)) (-(n:Int)) 1 ++
  block (uniq (cross (·-·) H H)) (1-(n:Int)) (2*n-1) ++
  block (uniq (cross (·-·) H L ++ cross (·-·) R H)) (n:Int) 1 ++
  block (uniq (cross (·-·) R L)) ((n:Int)+1) 1

theorem mem_sumLayers {L H R : List Int} {n : Nat} (hn : 1 ≤ n) {p : Point} :
  p ∈ sumLayers L H R n ↔
  (p.1 ∈ cross (·+·) L L ∧ p.2 = 0) ∨
  (p.1 ∈ cross (·+·) L H ∧ p.2 = 1) ∨
  (p.1 ∈ cross (·+·) H H ∧ 2 ≤ p.2 ∧ p.2 ≤ 2*(n:Int)) ∨
  (p.1 ∈ cross (·+·) H R ∧ p.2 = 2*(n:Int)+1) ∨
  (p.1 ∈ cross (·+·) R R ∧ p.2 = 2*(n:Int)+2) := by
  simp only [sumLayers,List.mem_append,mem_block,mem_uniq]
  constructor
  · rintro ((((⟨hx,hl,hh⟩|⟨hx,hl,hh⟩)|⟨hx,hl,hh⟩)|⟨hx,hl,hh⟩)|⟨hx,hl,hh⟩)
    · exact Or.inl ⟨hx,by omega⟩
    · exact Or.inr (Or.inl ⟨hx,by omega⟩)
    · exact Or.inr (Or.inr (Or.inl ⟨hx,hl,by omega⟩))
    · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨hx,by omega⟩)))
    · exact Or.inr (Or.inr (Or.inr (Or.inr ⟨hx,by omega⟩)))
  · rintro (⟨hx,he⟩|⟨hx,he⟩|⟨hx,hl,hh⟩|⟨hx,he⟩|⟨hx,he⟩)
    · exact Or.inl (Or.inl (Or.inl (Or.inl ⟨hx,by omega,by omega⟩)))
    · exact Or.inl (Or.inl (Or.inl (Or.inr ⟨hx,by omega,by omega⟩)))
    · exact Or.inl (Or.inl (Or.inr ⟨hx,hl,by omega⟩))
    · exact Or.inl (Or.inr ⟨hx,by omega,by omega⟩)
    · exact Or.inr ⟨hx,by omega,by omega⟩

theorem mem_diffLayers {L H R : List Int} {n : Nat} (hn : 1 ≤ n) {p : Point} :
  p ∈ diffLayers L H R n ↔
  (p.1 ∈ cross (·-·) L R ∧ p.2 = -((n:Int)+1)) ∨
  (p.1 ∈ cross (·-·) L H ++ cross (·-·) H R ∧ p.2 = -(n:Int)) ∨
  (p.1 ∈ cross (·-·) H H ∧ 1-(n:Int) ≤ p.2 ∧ p.2 ≤ (n:Int)-1) ∨
  (p.1 ∈ cross (·-·) H L ++ cross (·-·) R H ∧ p.2 = (n:Int)) ∨
  (p.1 ∈ cross (·-·) R L ∧ p.2 = (n:Int)+1) := by
  simp only [diffLayers,List.mem_append,mem_block,mem_uniq]
  constructor
  · rintro ((((⟨hx,hl,hh⟩|⟨hx,hl,hh⟩)|⟨hx,hl,hh⟩)|⟨hx,hl,hh⟩)|⟨hx,hl,hh⟩)
    · exact Or.inl ⟨hx,by omega⟩
    · exact Or.inr (Or.inl ⟨hx,by omega⟩)
    · exact Or.inr (Or.inr (Or.inl ⟨hx,hl,by omega⟩))
    · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨hx,by omega⟩)))
    · exact Or.inr (Or.inr (Or.inr (Or.inr ⟨hx,by omega⟩)))
  · rintro (⟨hx,he⟩|⟨hx,he⟩|⟨hx,hl,hh⟩|⟨hx,he⟩|⟨hx,he⟩)
    · exact Or.inl (Or.inl (Or.inl (Or.inl ⟨hx,by omega,by omega⟩)))
    · exact Or.inl (Or.inl (Or.inl (Or.inr ⟨hx,by omega,by omega⟩)))
    · exact Or.inl (Or.inl (Or.inr ⟨hx,hl,by omega⟩))
    · exact Or.inl (Or.inr ⟨hx,by omega,by omega⟩)
    · exact Or.inr ⟨hx,by omega,by omega⟩


theorem sum_mem_exact {L H R : List Int} {n : Nat} (hn : 1 ≤ n)
    (hl : L ⊆ H) (hr : R ⊆ H) (p : Point) :
    p ∈ pairs addP (layers L H R n) ↔ p ∈ sumLayers L H R n := by
  constructor
  · intro hp
    obtain ⟨a,ha,b,hb,rfl⟩ := mem_pairs.mp hp
    rw [mem_sumLayers hn]
    rcases mem_layers.mp ha with ⟨ax,ay⟩|⟨ax,ay,ay'⟩|⟨ax,ay⟩ <;>
      rcases mem_layers.mp hb with ⟨bx,byy⟩|⟨bx,byy,byy'⟩|⟨bx,byy⟩
    · exact Or.inl ⟨mem_cross.mpr ⟨a.1,ax,b.1,bx,rfl⟩,by simp [addP]; omega⟩
    · by_cases h : b.2 = 1
      · exact Or.inr (Or.inl ⟨mem_cross.mpr ⟨a.1,ax,b.1,bx,rfl⟩,by simp [addP]; omega⟩)
      · exact Or.inr (Or.inr (Or.inl ⟨mem_cross.mpr ⟨a.1,hl ax,b.1,bx,rfl⟩,by simp [addP]; omega,by simp [addP]; omega⟩))
    · exact Or.inr (Or.inr (Or.inl ⟨mem_cross.mpr ⟨a.1,hl ax,b.1,hr bx,rfl⟩,by simp [addP]; omega,by simp [addP]; omega⟩))
    · by_cases h : a.2 = 1
      · exact Or.inr (Or.inl ⟨mem_cross.mpr ⟨b.1,bx,a.1,ax,by simp [addP,Int.add_comm]⟩,by simp [addP]; omega⟩)
      · exact Or.inr (Or.inr (Or.inl ⟨mem_cross.mpr ⟨a.1,ax,b.1,hl bx,rfl⟩,by simp [addP]; omega,by simp [addP]; omega⟩))
    · exact Or.inr (Or.inr (Or.inl ⟨mem_cross.mpr ⟨a.1,ax,b.1,bx,rfl⟩,by simp [addP]; omega,by simp [addP]; omega⟩))
    · by_cases h : a.2 = (n:Int)
      · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨mem_cross.mpr ⟨a.1,ax,b.1,bx,rfl⟩,by simp [addP]; omega⟩)))
      · exact Or.inr (Or.inr (Or.inl ⟨mem_cross.mpr ⟨a.1,ax,b.1,hr bx,rfl⟩,by simp [addP]; omega,by simp [addP]; omega⟩))
    · exact Or.inr (Or.inr (Or.inl ⟨mem_cross.mpr ⟨a.1,hr ax,b.1,hl bx,rfl⟩,by simp [addP]; omega,by simp [addP]; omega⟩))
    · by_cases h : b.2 = (n:Int)
      · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨mem_cross.mpr ⟨b.1,bx,a.1,ax,by simp [addP,Int.add_comm]⟩,by simp [addP]; omega⟩)))
      · exact Or.inr (Or.inr (Or.inl ⟨mem_cross.mpr ⟨a.1,hr ax,b.1,bx,rfl⟩,by simp [addP]; omega,by simp [addP]; omega⟩))
    · exact Or.inr (Or.inr (Or.inr (Or.inr ⟨mem_cross.mpr ⟨a.1,ax,b.1,bx,rfl⟩,by simp [addP]; omega⟩)))
  · intro hp
    rw [mem_sumLayers hn] at hp
    apply mem_pairs.mpr
    rcases hp with ⟨hx,hy⟩|⟨hx,hy⟩|⟨hx,hy,hy'⟩|⟨hx,hy⟩|⟨hx,hy⟩ <;>
      obtain ⟨x,hx,y,hy0,he⟩ := mem_cross.mp hx
    · refine ⟨(x,0),mem_layers.mpr (Or.inl ⟨hx,rfl⟩),(y,0),mem_layers.mpr (Or.inl ⟨hy0,rfl⟩),?_⟩
      exact Prod.ext he (by simp [addP]; omega)
    · refine ⟨(x,0),mem_layers.mpr (Or.inl ⟨hx,rfl⟩),(y,1),mem_layers.mpr (Or.inr (Or.inl ⟨hy0,by omega,by omega⟩)),?_⟩
      exact Prod.ext he (by simp [addP]; omega)
    · let i : Int := if p.2 ≤ (n:Int)+1 then 1 else p.2-(n:Int)
      let j : Int := p.2-i
      have hij : 1 ≤ i ∧ i ≤ (n:Int) ∧ 1 ≤ j ∧ j ≤ (n:Int) := by dsimp [i,j]; split <;> omega
      refine ⟨(x,i),mem_layers.mpr (Or.inr (Or.inl ⟨hx,hij.1,hij.2.1⟩)),(y,j),mem_layers.mpr (Or.inr (Or.inl ⟨hy0,hij.2.2.1,hij.2.2.2⟩)),?_⟩
      exact Prod.ext he (by simp [addP,j]; omega)
    · refine ⟨(x,(n:Int)),mem_layers.mpr (Or.inr (Or.inl ⟨hx,by omega,by omega⟩)),(y,(n:Int)+1),mem_layers.mpr (Or.inr (Or.inr ⟨hy0,rfl⟩)),?_⟩
      exact Prod.ext he (by simp [addP]; omega)
    · refine ⟨(x,(n:Int)+1),mem_layers.mpr (Or.inr (Or.inr ⟨hx,rfl⟩)),(y,(n:Int)+1),mem_layers.mpr (Or.inr (Or.inr ⟨hy0,rfl⟩)),?_⟩
      exact Prod.ext he (by simp [addP]; omega)

theorem diff_mem_exact {L H R : List Int} {n : Nat} (hn : 1 ≤ n)
    (hl : L ⊆ H) (hr : R ⊆ H) (p : Point) :
    p ∈ pairs subP (layers L H R n) ↔ p ∈ diffLayers L H R n := by
  constructor
  · intro hp
    obtain ⟨a,ha,b,hb,rfl⟩ := mem_pairs.mp hp
    rw [mem_diffLayers hn]
    rcases mem_layers.mp ha with ⟨ax,ay⟩|⟨ax,ay,ay'⟩|⟨ax,ay⟩ <;>
      rcases mem_layers.mp hb with ⟨bx,byy⟩|⟨bx,byy,byy'⟩|⟨bx,byy⟩
    · exact Or.inr (Or.inr (Or.inl ⟨mem_cross.mpr ⟨a.1,hl ax,b.1,hl bx,rfl⟩,by simp [subP]; omega,by simp [subP]; omega⟩))
    · by_cases h : b.2 = (n:Int)
      · exact Or.inr (Or.inl ⟨List.mem_append.mpr (Or.inl (mem_cross.mpr ⟨a.1,ax,b.1,bx,rfl⟩)),by simp [subP]; omega⟩)
      · exact Or.inr (Or.inr (Or.inl ⟨mem_cross.mpr ⟨a.1,hl ax,b.1,bx,rfl⟩,by simp [subP]; omega,by simp [subP]; omega⟩))
    · exact Or.inl ⟨mem_cross.mpr ⟨a.1,ax,b.1,bx,rfl⟩,by simp [subP]; omega⟩
    · by_cases h : a.2 = (n:Int)
      · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨List.mem_append.mpr (Or.inl (mem_cross.mpr ⟨a.1,ax,b.1,bx,rfl⟩)),by simp [subP]; omega⟩)))
      · exact Or.inr (Or.inr (Or.inl ⟨mem_cross.mpr ⟨a.1,ax,b.1,hl bx,rfl⟩,by simp [subP]; omega,by simp [subP]; omega⟩))
    · exact Or.inr (Or.inr (Or.inl ⟨mem_cross.mpr ⟨a.1,ax,b.1,bx,rfl⟩,by simp [subP]; omega,by simp [subP]; omega⟩))
    · by_cases h : a.2 = 1
      · exact Or.inr (Or.inl ⟨List.mem_append.mpr (Or.inr (mem_cross.mpr ⟨a.1,ax,b.1,bx,rfl⟩)),by simp [subP]; omega⟩)
      · exact Or.inr (Or.inr (Or.inl ⟨mem_cross.mpr ⟨a.1,ax,b.1,hr bx,rfl⟩,by simp [subP]; omega,by simp [subP]; omega⟩))
    · exact Or.inr (Or.inr (Or.inr (Or.inr ⟨mem_cross.mpr ⟨a.1,ax,b.1,bx,rfl⟩,by simp [subP]; omega⟩)))
    · by_cases h : b.2 = 1
      · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨List.mem_append.mpr (Or.inr (mem_cross.mpr ⟨a.1,ax,b.1,bx,rfl⟩)),by simp [subP]; omega⟩)))
      · exact Or.inr (Or.inr (Or.inl ⟨mem_cross.mpr ⟨a.1,hr ax,b.1,bx,rfl⟩,by simp [subP]; omega,by simp [subP]; omega⟩))
    · exact Or.inr (Or.inr (Or.inl ⟨mem_cross.mpr ⟨a.1,hr ax,b.1,hr bx,rfl⟩,by simp [subP]; omega,by simp [subP]; omega⟩))
  · intro hp
    rw [mem_diffLayers hn] at hp
    apply mem_pairs.mpr
    rcases hp with ⟨hx,hy⟩|⟨hx,hy⟩|⟨hx,hy,hy'⟩|⟨hx,hy⟩|⟨hx,hy⟩
    · obtain ⟨x,hx,y,hy0,he⟩ := mem_cross.mp hx
      refine ⟨(x,0),mem_layers.mpr (Or.inl ⟨hx,rfl⟩),(y,(n:Int)+1),mem_layers.mpr (Or.inr (Or.inr ⟨hy0,rfl⟩)),?_⟩
      exact Prod.ext he (by simp [subP]; omega)
    · rcases List.mem_append.mp hx with hx|hx <;> obtain ⟨x,hx,y,hy0,he⟩ := mem_cross.mp hx
      · refine ⟨(x,0),mem_layers.mpr (Or.inl ⟨hx,rfl⟩),(y,(n:Int)),mem_layers.mpr (Or.inr (Or.inl ⟨hy0,by omega,by omega⟩)),?_⟩
        exact Prod.ext he (by simp [subP]; omega)
      · refine ⟨(x,1),mem_layers.mpr (Or.inr (Or.inl ⟨hx,by omega,by omega⟩)),(y,(n:Int)+1),mem_layers.mpr (Or.inr (Or.inr ⟨hy0,rfl⟩)),?_⟩
        exact Prod.ext he (by simp [subP]; omega)
    · obtain ⟨x,hx,y,hy0,he⟩ := mem_cross.mp hx
      let i : Int := if 0 ≤ p.2 then p.2+1 else 1
      let j : Int := i-p.2
      have hij : 1 ≤ i ∧ i ≤ (n:Int) ∧ 1 ≤ j ∧ j ≤ (n:Int) := by dsimp [i,j]; split <;> omega
      refine ⟨(x,i),mem_layers.mpr (Or.inr (Or.inl ⟨hx,hij.1,hij.2.1⟩)),(y,j),mem_layers.mpr (Or.inr (Or.inl ⟨hy0,hij.2.2.1,hij.2.2.2⟩)),?_⟩
      exact Prod.ext he (by simp [subP,j]; omega)
    · rcases List.mem_append.mp hx with hx|hx <;> obtain ⟨x,hx,y,hy0,he⟩ := mem_cross.mp hx
      · refine ⟨(x,(n:Int)),mem_layers.mpr (Or.inr (Or.inl ⟨hx,by omega,by omega⟩)),(y,0),mem_layers.mpr (Or.inl ⟨hy0,rfl⟩),?_⟩
        exact Prod.ext he (by simp [subP]; omega)
      · refine ⟨(x,(n:Int)+1),mem_layers.mpr (Or.inr (Or.inr ⟨hx,rfl⟩)),(y,1),mem_layers.mpr (Or.inr (Or.inl ⟨hy0,by omega,by omega⟩)),?_⟩
        exact Prod.ext he (by simp [subP]; omega)
    · obtain ⟨x,hx,y,hy0,he⟩ := mem_cross.mp hx
      refine ⟨(x,(n:Int)+1),mem_layers.mpr (Or.inr (Or.inr ⟨hx,rfl⟩)),(y,0),mem_layers.mpr (Or.inl ⟨hy0,rfl⟩),?_⟩
      exact Prod.ext he (by simp [subP]; omega)


-- A general five-block lemma isolates pairwise disjointness of rows.
theorem fiveBlocks_nodup (X0 X1 X2 X3 X4 : List Int) (y0 y1 y2 y3 y4 : Int) (n : Nat)
    (h01 : y0+1 ≤ y1) (h12 : y1+1 ≤ y2) (h23 : y2+(n:Int) ≤ y3) (h34 : y3+1 ≤ y4)
    (h0 : X0.Nodup) (h1 : X1.Nodup) (h2 : X2.Nodup) (h3 : X3.Nodup) (h4 : X4.Nodup) :
    (block X0 y0 1 ++ block X1 y1 1 ++ block X2 y2 n ++ block X3 y3 1 ++ block X4 y4 1).Nodup := by
  have p01 : (block X0 y0 1 ++ block X1 y1 1).Nodup := by
    apply nodup_append_of_levels (block_nodup h0 y0 1) (block_nodup h1 y1 1) y1
    · intro p hp; have := (mem_block.mp hp).2.2; omega
    · intro p hp; exact (mem_block.mp hp).2.1
  have p012 : (block X0 y0 1 ++ block X1 y1 1 ++ block X2 y2 n).Nodup := by
    apply nodup_append_of_levels p01 (block_nodup h2 y2 n) y2
    · intro p hp; rcases List.mem_append.mp hp with hp|hp <;> have := (mem_block.mp hp).2.2 <;> omega
    · intro p hp; exact (mem_block.mp hp).2.1
  have p0123 : (block X0 y0 1 ++ block X1 y1 1 ++ block X2 y2 n ++ block X3 y3 1).Nodup := by
    apply nodup_append_of_levels p012 (block_nodup h3 y3 1) y3
    · intro p hp; simp only [List.mem_append] at hp
      rcases hp with ((hp|hp)|hp) <;> have := (mem_block.mp hp).2.2 <;> omega
    · intro p hp; exact (mem_block.mp hp).2.1
  apply nodup_append_of_levels p0123 (block_nodup h4 y4 1) y4
  · intro p hp; simp only [List.mem_append] at hp
    rcases hp with (((hp|hp)|hp)|hp) <;> have := (mem_block.mp hp).2.2 <;> omega
  · intro p hp; exact (mem_block.mp hp).2.1

def fringeSum (L H R : List Int) : Nat :=
  card (cross (·+·) L L) + card (cross (·+·) L H) +
  card (cross (·+·) H R) + card (cross (·+·) R R)

def fringeDiff (L H R : List Int) : Nat :=
  card (cross (·-·) L R) + card (cross (·-·) L H ++ cross (·-·) H R) +
  card (cross (·-·) H L ++ cross (·-·) R H) + card (cross (·-·) R L)

theorem sum_card_exact {L H R : List Int} {n : Nat} (hn : 1 ≤ n) (hl : L ⊆ H) (hr : R ⊆ H) :
    card (pairs addP (layers L H R n)) = (2*n-1)*card (cross (·+·) H H) + fringeSum L H R := by
  have hs : (sumLayers L H R n).Nodup := by
    unfold sumLayers
    apply fiveBlocks_nodup <;> first | omega | exact nodup_uniq _
  rw [card_eq_length hs (sum_mem_exact hn hl hr)]
  simp only [sumLayers,List.length_append,block_length,Nat.one_mul,fringeSum,card]
  omega

theorem diff_card_exact {L H R : List Int} {n : Nat} (hn : 1 ≤ n) (hl : L ⊆ H) (hr : R ⊆ H) :
    card (pairs subP (layers L H R n)) = (2*n-1)*card (cross (·-·) H H) + fringeDiff L H R := by
  have hs : (diffLayers L H R n).Nodup := by
    unfold diffLayers
    apply fiveBlocks_nodup <;> first | omega | exact nodup_uniq _
  rw [card_eq_length hs (diff_mem_exact hn hl hr)]
  simp only [diffLayers,List.length_append,block_length,Nat.one_mul,fringeDiff,card]
  omega

def H : List Int := [0,2,3,4,7,11,12,14]

def fringe (q : Nat) : List Int × List Int :=
  match q with
  | 0 => ([0,2,3],[11,12,14])
  | 1 => ([11,12,14],[0,2,3,4])
  | 2 => ([0,2,3,7],[7,11,12,14])
  | 3 => ([7,11,12,14],[0,2,3,4,7])
  | 4 => ([0,2,3,7,11],[3,7,11,12,14])
  | 5 => ([3,7,11,12,14],[0,2,3,4,7,11])
  | 6 => ([0,2,3,7,11,12],[2,3,7,11,12,14])
  | _ => ([2,3,7,11,12,14],[0,2,3,4,7,11,12])

def endpoints (q : Nat) : Int × Int :=
  match q with
  | 0 => (0,14)
  | 1 => (11,4)
  | 2 => (0,14)
  | 3 => (7,7)
  | 4 => (0,14)
  | 5 => (3,11)
  | 6 => (0,14)
  | _ => (2,12)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 5000000 in
theorem H_counts : H.Nodup ∧ H.length = 8 ∧ card (cross (·+·) H H) = 26 ∧ card (cross (·-·) H H) = 25 := by decide

theorem fringe_cases (q : Nat) (hq : q < 8) : q=0 ∨ q=1 ∨ q=2 ∨ q=3 ∨ q=4 ∨ q=5 ∨ q=6 ∨ q=7 := by omega

set_option maxRecDepth 10000 in
set_option maxHeartbeats 5000000 in
theorem fringe_check (q : Nat) (hq : q < 8) :
    (fringe q).1.Nodup ∧ (fringe q).2.Nodup ∧
    (fringe q).1.length + (fringe q).2.length = q+6 ∧
    fringeDiff (fringe q).1 H (fringe q).2 ≤ fringeSum (fringe q).1 H (fringe q).2 ∧
    (endpoints q).1 ∈ (fringe q).1 ∧ (endpoints q).2 ∈ (fringe q).2 := by
  rcases fringe_cases q hq with h|h|h|h|h|h|h|h <;> subst q <;> decide

theorem fringe_subsets (q : Nat) (hq : q < 8) : (fringe q).1 ⊆ H ∧ (fringe q).2 ⊆ H := by
  rcases fringe_cases q hq with h|h|h|h|h|h|h|h <;> subst q <;>
    constructor <;> intro x hx <;> simp [fringe,H] at hx ⊢ <;> omega

theorem fringe_bounds (q : Nat) (hq : q < 8) :
  (∀ x ∈ (fringe q).1, (endpoints q).1 ≤ x) ∧
  (∀ x ∈ (fringe q).2, x ≤ (endpoints q).2) := by
  rcases fringe_cases q hq with h|h|h|h|h|h|h|h <;> subst q <;>
    constructor <;> intro x hx <;> simp [fringe,endpoints] at hx ⊢ <;> omega

theorem H_bounds (x : Int) (hx : x ∈ H) : 0 ≤ x ∧ x ≤ 14 := by
  simp [H] at hx; omega

theorem layers_H_bounds (q n : Nat) (hq : q < 8) :
    ∀ p ∈ layers (fringe q).1 H (fringe q).2 n, 0 ≤ p.1 ∧ p.1 ≤ 14 := by
  have h := fringe_subsets q hq
  intro p hp
  rcases mem_layers.mp hp with ⟨hx,_⟩|⟨hx,_,_⟩|⟨hx,_⟩
  · exact H_bounds _ (h.1 hx)
  · exact H_bounds _ hx
  · exact H_bounds _ (h.2 hx)

theorem layers_H_mstd (q n : Nat) (hq : q < 8) (hn : 1 ≤ n) :
    card (pairs subP (layers (fringe q).1 H (fringe q).2 n)) <
      card (pairs addP (layers (fringe q).1 H (fringe q).2 n)) := by
  have h := fringe_subsets q hq
  rw [sum_card_exact hn h.1 h.2, diff_card_exact hn h.1 h.2,H_counts.2.2.1,H_counts.2.2.2]
  have he := (fringe_check q hq).2.2.2.1
  omega


def family (q n : Nat) (M : Int) : List Int :=
  (layers (fringe q).1 H (fringe q).2 n).map (project M)

theorem family_properties (q n : Nat) (M : Int) (hq : q < 8) (hn : 1 ≤ n) (hM : 28 < M) :
  card (family q n M) = 8*n+q+6 ∧ MSTD (family q n M) ∧ Adjacent (family q n M) ∧
  Span (family q n M) (endpoints q).1 (M*((n:Int)+1)+(endpoints q).2) := by
  have hf := fringe_check q hq
  have hb := layers_H_bounds q n hq
  have fe := fringe_bounds q hq
  have lo := H_bounds _ ((fringe_subsets q hq).1 hf.2.2.2.2.1)
  have hi := H_bounds _ ((fringe_subsets q hq).2 hf.2.2.2.2.2)
  refine ⟨?_,?_,?_,?_⟩
  · unfold family
    rw [card_project M 0 14 (by omega) _ hb,layers_card hf.1 H_counts.1 hf.2.1 n,H_counts.2.1,Nat.mul_comm n 8]
    have := hf.2.2.1
    omega
  · exact project_mstd M 0 14 (by omega) _ hb (layers_H_mstd q n hq hn)
  · apply adjacent_project _ M 2 1
    · apply mem_layers.mpr; exact Or.inr (Or.inl ⟨by decide,by omega,by omega⟩)
    · apply mem_layers.mpr; exact Or.inr (Or.inl ⟨by decide,by omega,by omega⟩)
  · refine ⟨?_,?_,?_⟩
    · exact List.mem_map.mpr ⟨((endpoints q).1,0),mem_layers.mpr (Or.inl ⟨hf.2.2.2.2.1,rfl⟩),by simp [project]⟩
    · exact List.mem_map.mpr ⟨((endpoints q).2,(n:Int)+1),mem_layers.mpr (Or.inr (Or.inr ⟨hf.2.2.2.2.2,rfl⟩)),by simp [project,Int.add_comm]⟩
    · intro z hz
      obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hz
      have bx := hb p hp
      have muln : M ≤ M*((n:Int)+1) := by
        simpa using Int.mul_le_mul_of_nonneg_left (by omega : (1:Int) ≤ (n:Int)+1) (by omega : 0 ≤ M)
      rcases mem_layers.mp hp with ⟨hx,hy⟩|⟨hx,hy,hy'⟩|⟨hx,hy⟩
      · have := fe.1 _ hx
        simp [project,hy]; omega
      · have mlo := Int.mul_le_mul_of_nonneg_left hy (by omega : 0 ≤ M)
        rw [Int.mul_one] at mlo
        have mhi := Int.mul_le_mul_of_nonneg_left hy' (by omega : 0 ≤ M)
        simp only [project,Int.mul_add,Int.mul_one] at *
        omega
      · have := fe.2 _ hx
        simp only [project,hy]
        omega

theorem infinite_layer_family (q n : Nat) (hq : q < 8) (hn : 1 ≤ n) : InfiniteMSTD (8*n+q+6) := by
  refine ⟨fun i => family q n ((i:Int)+29),?_,?_⟩
  · intro i; have h := family_properties q n ((i:Int)+29) hq hn (by omega); exact ⟨h.1,h.2.1⟩
  · intro i j hij e
    have hi := family_properties q n ((i:Int)+29) hq hn (by omega)
    have hj := family_properties q n ((j:Int)+29) hq hn (by omega)
    have h := affine_preserves_span e hi.2.2.1 hj.2.2.1 hi.2.2.2 hj.2.2.2
    have he : ((i:Int)+29)*((n:Int)+1) = ((j:Int)+29)*((n:Int)+1) := by omega
    rw [Int.mul_comm ((i:Int)+29),Int.mul_comm ((j:Int)+29)] at he
    have hh := Int.eq_of_mul_eq_mul_left (by omega : (n:Int)+1 ≠ 0) he
    exact hij (by omega)

-- Nathanson's Problem 7, with the three new small-cardinality cases.
theorem nathanson_problem7 (k : Nat) (hk : 11 ≤ k) : InfiniteMSTD k := by
  by_cases h : k < 14
  · have hh : k=11 ∨ k=12 ∨ k=13 := by omega
    rcases hh with rfl|rfl|rfl
    · exact infinite11
    · exact infinite12
    · exact infinite13
  · let n := (k-6)/8
    let q := (k-6)%8
    have hn : 1 ≤ n := by dsimp [n]; omega
    have hq : q < 8 := by dsimp [q]; omega
    have he : k = 8*n+q+6 := by dsimp [n,q]; omega
    rw [he]
    exact infinite_layer_family q n hq hn

#print axioms project_inj
#print axioms project_mstd
#print axioms affine_preserves_span
#print axioms sum_card_exact
#print axioms diff_card_exact
#print axioms infinite11
#print axioms infinite12
#print axioms infinite13
#print axioms infinite_layer_family
#print axioms nathanson_problem7

end Nathanson137
