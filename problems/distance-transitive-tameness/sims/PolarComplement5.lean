import Std

set_option warningAsError true
set_option maxHeartbeats 800000

namespace PolarComplement5

/-- A matching covers the two lists exactly once, up to permutation. -/
def Perfect {P : Type} (A B : List P) (E : P → P → Prop) : Prop :=
  ∃ M : List (P × P), (M.map Prod.fst).Perm A ∧
    (M.map Prod.snd).Perm B ∧ ∀ u v, (u,v) ∈ M → E u v

theorem perfect_nil {P : Type} {E : P → P → Prop} : Perfect [] [] E := by
  refine ⟨[], List.Perm.refl [], List.Perm.refl [], ?_⟩
  simp

theorem perfect_append {P : Type} {E : P → P → Prop} {A B C D : List P}
    (h : Perfect A B E) (g : Perfect C D E) : Perfect (A++C) (B++D) E := by
  obtain ⟨M, h1, h2, h3⟩ := h
  obtain ⟨N, g1, g2, g3⟩ := g
  refine ⟨M++N, ?_, ?_, ?_⟩
  · simpa only [List.map_append] using h1.append g1
  · simpa only [List.map_append] using h2.append g2
  · intro u v hm
    rcases List.mem_append.mp hm with hm|hm
    · exact h3 u v hm
    · exact g3 u v hm

theorem perfect_perm {P : Type} {E : P → P → Prop} {A B C D : List P}
    (h : Perfect A B E) (ha : A.Perm C) (hb : B.Perm D) : Perfect C D E := by
  obtain ⟨M,h1,h2,h3⟩ := h
  exact ⟨M,h1.trans ha,h2.trans hb,h3⟩

theorem perfect_complete {P : Type} {E : P → P → Prop} {A B : List P}
    (hlen : A.length = B.length) (h : ∀ u ∈ A, ∀ v ∈ B, E u v) : Perfect A B E := by
  refine ⟨A.zip B, ?_, ?_, ?_⟩
  · rw [List.map_fst_zip (by omega)]
  · rw [List.map_snd_zip (by omega)]
  · intro u v hm
    obtain ⟨ha,hb⟩ := List.of_mem_zip hm
    exact h u ha v hb

/-- The non-diagonal relation has a perfect matching on a nodup list of size
    zero or at least two. The proof uses disjoint 2- and 3-cycles. -/
theorem derange {P : Type} (A : List P) (hn : A.Nodup) (hs : A.length ≠ 1) :
    Perfect A A (fun u v => u ≠ v) := by
  match A with
  | [] => exact perfect_nil
  | [a] => simp at hs
  | [a,b] =>
    have hab : a ≠ b := by
      intro h; subst b; simp at hn
    refine ⟨[(a,b),(b,a)], List.Perm.refl _, ?_, ?_⟩
    · exact List.Perm.swap a b []
    · intro u v h
      simp only [List.mem_cons, List.mem_nil_iff, or_false] at h
      rcases h with h|h <;> cases h
      · exact hab
      · exact Ne.symm hab
  | [a,b,c] =>
    have hab : a ≠ b := by intro h; subst b; simp at hn
    have hbc : b ≠ c := by intro h; subst c; simp at hn
    have hca : c ≠ a := by intro h; subst c; simp at hn
    refine ⟨[(a,b),(b,c),(c,a)], List.Perm.refl _, ?_, ?_⟩
    · exact (List.Perm.cons b (List.Perm.swap a c [])).trans (List.Perm.swap a b [c])
    · intro u v h
      simp only [List.mem_cons, List.mem_nil_iff, or_false] at h
      rcases h with h|h|h <;> cases h
      · exact hab
      · exact hbc
      · exact hca
  | a::b::c::d::t =>
    have hab : ([a,b] : List P).Nodup := by
      have h := List.nodup_append.mp (show ([a,b]++c::d::t).Nodup from hn)
      exact h.1
    have htail : (c::d::t).Nodup := by
      have h := List.nodup_append.mp (show ([a,b]++c::d::t).Nodup from hn)
      exact h.2.1
    exact perfect_append (derange [a,b] hab (by simp))
      (derange (c::d::t) htail (by simp))
termination_by A.length

/-- A bipartite block whose forbidden graph is a bijection is perfectly
    matchable in the complementary relation, provided the block size is not 1. -/
theorem perfect_complement_bijection {P : Type} {A B : List P} {F : P → P → Prop}
    (hAn : A.Nodup) (hBn : B.Nodup) (hs : A.length ≠ 1)
    (hrow : ∀ a ∈ A, ∃ b ∈ B, F a b ∧ ∀ c ∈ B, F a c → c=b)
    (hcol : ∀ b ∈ B, ∃ a ∈ A, F a b ∧ ∀ c ∈ A, F c b → c=a) :
    Perfect A B (fun a b => ¬F a b) := by
  classical
  let f : P → P := fun a => if h : a ∈ A then Classical.choose (hrow a h) else a
  have hf (a : P) (ha : a ∈ A) : f a ∈ B ∧ F a (f a) ∧ ∀ c ∈ B, F a c → c=f a := by
    simpa only [f, dite_eq_left ha] using Classical.choose_spec (hrow a ha)
  have hinj (a c : P) (ha : a ∈ A) (hc : c ∈ A) (h : f a = f c) : a=c := by
    obtain ⟨u,hu,hFu,huniq⟩ := hcol (f a) (hf a ha).1
    have h1 := huniq a ha (hf a ha).2.1
    have h2 := huniq c hc (by rw [h]; exact (hf c hc).2.1)
    exact h1.trans h2.symm
  have hmap : (A.map f).Nodup := by
    apply List.nodup_iff_eq_of_getElem_eq.mpr
    intro i j hi hj heq
    have hi' : i < A.length := by simpa using hi
    have hj' : j < A.length := by simpa using hj
    have heq' : f A[i] = f A[j] := by simpa only [List.getElem_map] using heq
    exact hAn.eq_of_getElem_eq hi' hj' (hinj _ _ (List.getElem_mem hi') (List.getElem_mem hj') heq')
  have hp : (A.map f).Perm B := by
    apply (List.perm_ext_iff_of_nodup hmap hBn).mpr
    intro b
    constructor
    · intro hb
      obtain ⟨a,ha,hab⟩ := List.mem_map.mp hb
      rw [←hab]; exact (hf a ha).1
    · intro hb
      obtain ⟨a,ha,hFab,_⟩ := hcol b hb
      exact List.mem_map.mpr ⟨a,ha,((hf a ha).2.2 b hb hFab).symm⟩
  obtain ⟨M,hM1,hM2,hM3⟩ := derange A hAn hs
  let N := M.map (fun e => (e.1,f e.2))
  refine ⟨N, ?_, ?_, ?_⟩
  · simpa only [N, List.map_map, Function.comp_def] using hM1
  · have h := hM2.map f
    exact (by simpa only [N, List.map_map, Function.comp_def] using h : (N.map Prod.snd).Perm (A.map f)).trans hp
  · intro a b hn
    obtain ⟨e,he,hab⟩ := List.mem_map.mp hn
    cases e with
    | mk u v =>
      have ha : u ∈ A := hM1.mem_iff.mp (List.mem_map.mpr ⟨(u,v),he,rfl⟩)
      have hv : v ∈ A := hM2.mem_iff.mp (List.mem_map.mpr ⟨(u,v),he,rfl⟩)
      cases hab
      intro hF
      have hEq := (hf u ha).2.2 (f v) (hf v hv).1 hF
      exact hM3 u v he (hinj u v ha hv hEq.symm)

/-- Pair the blocks in order and concatenate their matchings. -/
theorem perfect_blocks {P I J : Type} {E : P → P → Prop}
    (I0 : List I) (J0 : List J) (A : I → List P) (B : J → List P)
    (hlen : I0.length = J0.length)
    (h : ∀ i ∈ I0, ∀ j ∈ J0, Perfect (A i) (B j) E) :
    Perfect (I0.flatMap A) (J0.flatMap B) E := by
  induction I0 generalizing J0 with
  | nil =>
    have hj : J0 = [] := List.eq_nil_of_length_eq_zero (by simpa using hlen.symm)
    subst J0
    exact perfect_nil
  | cons i is ih =>
    cases J0 with
    | nil => simp at hlen
    | cons j js =>
      simp only [List.flatMap_cons]
      apply perfect_append (h i (by simp) j (by simp))
      apply ih js (by simpa using hlen)
      intro i' hi j' hj
      exact h i' (by simp [hi]) j' (by simp [hj])

/-- A uniform flatMap has product cardinality. -/
theorem flat_length {P I : Type} (I0 : List I) (A : I → List P) (s : Nat)
    (h : ∀ i ∈ I0, (A i).length = s) : (I0.flatMap A).length = I0.length*s := by
  induction I0 with
  | nil => simp
  | cons i is ih =>
    rw [List.flatMap_cons, List.length_append, h i (by simp), ih (by intro j hj; exact h j (by simp [hj]))]
    simp [Nat.succ_mul, Nat.add_comm]

/-- Pairwise disjoint blocks of a nodup index list concatenate without duplicates. -/
theorem flat_nodup {P I : Type} (I0 : List I) (A : I → List P)
    (hn : I0.Nodup) (h : ∀ i ∈ I0, (A i).Nodup)
    (hd : ∀ i ∈ I0, ∀ j ∈ I0, i ≠ j → ∀ u ∈ A i, u ∉ A j) :
    (I0.flatMap A).Nodup := by
  induction I0 with
  | nil => simp
  | cons i is ih =>
    rw [List.flatMap_cons, List.nodup_append]
    have hn' := List.nodup_cons.mp hn
    refine ⟨h i (by simp), ih hn'.2 (by intro j hj; exact h j (by simp [hj])) ?_, ?_⟩
    · intro j hj k hk hjk u hu
      exact hd j (by simp [hj]) k (by simp [hk]) hjk u hu
    · intro u hu v hv huv
      subst v
      obtain ⟨j,hj,huj⟩ := List.mem_flatMap.mp hv
      have hij : i ≠ j := by intro he; subst j; exact hn'.1 hj
      exact hd i (by simp) j (by simp [hj]) hij u hu huj


/-- Finite partial linear space with uniform line size and the one-or-all axiom.
    Collinearity is reflexive (the complement is a simple graph). -/
structure Geometry (P L : Type) [DecidableEq P] where
  points : List P
  lines : List L
  pointsNodup : points.Nodup
  linesNodup : lines.Nodup
  allPoints : ∀ p : P, p ∈ points
  allLines : ∀ l : L, l ∈ lines
  col : P → P → Bool
  inc : P → L → Bool
  refl : ∀ p, col p p = true
  symm : ∀ p q, col p q = col q p
  linePair : ∀ p q l, inc p l = true → inc q l = true → col p q = true
  lineExists : ∀ p q, p ≠ q → col p q = true → ∃ l, inc p l = true ∧ inc q l = true
  lineUnique : ∀ p q l m, p ≠ q → inc p l = true → inc q l = true →
    inc p m = true → inc q m = true → l = m
  s : Nat
  thick : 2 ≤ s
  lineSize : ∀ l, (points.filter (fun p => inc p l)).length = s+1
  projection : ∀ p l, (∃ u, inc u l = true ∧ col p u = false) →
    ∃ c, inc c l = true ∧ col p c = true ∧ ∀ v, inc v l = true → col p v = true → v = c

namespace Geometry
variable {P L : Type} [DecidableEq P] (G : Geometry P L)

def exclusive (x y : P) : List P :=
  (G.points.filter (fun u => G.col y u && !G.col x u)).erase y

def linePoints (l : L) : List P := G.points.filter (fun u => G.inc u l)

def block (y : P) (l : L) : List P := (G.linePoints l).erase y

def badLines (x y : P) : List L :=
  G.lines.filter (fun l => G.inc y l && G.points.any (fun u => G.inc u l && !G.col x u))

theorem filterNodup {T : Type} {a : List T} (h : a.Nodup) (f : T → Bool) :
    (a.filter f).Nodup := h.sublist List.filter_sublist

theorem exclusiveNodup (x y : P) : (G.exclusive x y).Nodup :=
  (filterNodup G.pointsNodup _).erase y

theorem memExclusive (x y u : P) : u ∈ G.exclusive x y ↔
    u ≠ y ∧ G.col y u = true ∧ G.col x u = false := by
  rw [exclusive, List.Nodup.mem_erase_iff (filterNodup G.pointsNodup _)]
  simp [List.mem_filter, G.allPoints]

theorem memLinePoints (l : L) (u : P) : u ∈ G.linePoints l ↔ G.inc u l = true := by
  simp [linePoints, List.mem_filter, G.allPoints]

theorem lineNodup (l : L) : (G.linePoints l).Nodup := filterNodup G.pointsNodup _

theorem blockNodup (y : P) (l : L) : (G.block y l).Nodup := (G.lineNodup l).erase y

theorem memBlock (y u : P) (l : L) : u ∈ G.block y l ↔ u ≠ y ∧ G.inc u l = true := by
  rw [block, List.Nodup.mem_erase_iff (G.lineNodup l), G.memLinePoints]

theorem blockSize (y : P) (l : L) (hy : G.inc y l = true) : (G.block y l).length = G.s := by
  rw [block, List.length_erase_of_mem ((G.memLinePoints l y).mpr hy)]
  have h := G.lineSize l
  change (G.linePoints l).length = G.s+1 at h
  omega

theorem memBadLines (x y : P) (l : L) : l ∈ G.badLines x y ↔
    G.inc y l = true ∧ ∃ u, G.inc u l = true ∧ G.col x u = false := by
  simp [badLines, List.mem_filter, G.allLines, List.any_eq_true, G.allPoints]

theorem badProjection (x y : P) (l : L) (hxy : G.col x y = true)
    (hl : l ∈ G.badLines x y) :
    ∀ u, G.inc u l = true → G.col x u = true → u = y := by
  obtain ⟨hy,hp⟩ := (G.memBadLines x y l).mp hl
  obtain ⟨c,_,_,hu⟩ := G.projection x l hp
  intro u hui huc
  exact (hu u hui huc).trans (hu y hy hxy).symm

theorem badBlockExclusive (x y : P) (l : L) (hxy : G.col x y = true)
    (hl : l ∈ G.badLines x y) (u : P) (hu : u ∈ G.block y l) :
    u ∈ G.exclusive x y := by
  obtain ⟨hne,hui⟩ := (G.memBlock y u l).mp hu
  have hy := ((G.memBadLines x y l).mp hl).1
  apply (G.memExclusive x y u).mpr
  refine ⟨hne,G.linePair y u l hy hui,?_⟩
  apply Bool.eq_false_iff.mpr
  intro hc
  exact hne (G.badProjection x y l hxy hl u hui hc)

theorem badPartition (x y : P) (hxy : G.col x y = true) :
    ((G.badLines x y).flatMap (G.block y)).Perm (G.exclusive x y) := by
  have hn : (G.badLines x y).Nodup := filterNodup G.linesNodup _
  have hflat : ((G.badLines x y).flatMap (G.block y)).Nodup := by
    apply flat_nodup _ _ hn (by intro l _; exact G.blockNodup y l)
    intro l hl m hm hne u hu huv
    obtain ⟨hu1,hu2⟩ := (G.memBlock y u l).mp hu
    exact hne (G.lineUnique u y l m hu1 hu2 ((G.memBadLines x y l).mp hl).1
      ((G.memBlock y u m).mp huv).2 ((G.memBadLines x y m).mp hm).1)
  apply (List.perm_ext_iff_of_nodup hflat (G.exclusiveNodup x y)).mpr
  intro u
  constructor
  · intro hu
    obtain ⟨l,hl,hu⟩ := List.mem_flatMap.mp hu
    exact G.badBlockExclusive x y l hxy hl u hu
  · intro hu
    obtain ⟨hne,hy,hx⟩ := (G.memExclusive x y u).mp hu
    obtain ⟨l,hui,hyi⟩ := G.lineExists u y hne (by rwa [G.symm])
    exact List.mem_flatMap.mpr ⟨l,(G.memBadLines x y l).mpr ⟨hyi,u,hui,hx⟩,
      (G.memBlock y u l).mpr ⟨hne,hui⟩⟩

theorem badBlockMatching (x y : P) (hxy : G.col x y = true)
    (l m : L) (hl : l ∈ G.badLines x y) (hm : m ∈ G.badLines y x) :
    Perfect (G.block y l) (G.block x m) (fun u v => G.col u v = false) := by
  have hyx : G.col y x = true := by rwa [G.symm]
  have hxi := ((G.memBadLines y x m).mp hm).1
  have hyi := ((G.memBadLines x y l).mp hl).1
  have hsz := G.blockSize y l hyi
  have hrow : ∀ a ∈ G.block y l, ∃ b ∈ G.block x m, G.col a b = true ∧
      ∀ c ∈ G.block x m, G.col a c = true → c = b := by
    intro a ha
    have hax : G.col a x = false := by
      rw [G.symm]; exact ((G.memExclusive x y a).mp (G.badBlockExclusive x y l hxy hl a ha)).2.2
    obtain ⟨b,hbi,hab,hu⟩ := G.projection a m ⟨x,hxi,hax⟩
    have hbne : b ≠ x := by intro h; subst b; rw [hax] at hab; contradiction
    exact ⟨b,(G.memBlock x b m).mpr ⟨hbne,hbi⟩,hab,
      fun c hc => hu c ((G.memBlock x c m).mp hc).2⟩
  have hcol : ∀ b ∈ G.block x m, ∃ a ∈ G.block y l, G.col a b = true ∧
      ∀ c ∈ G.block y l, G.col c b = true → c = a := by
    intro b hb
    have hby : G.col b y = false := by
      rw [G.symm]; exact ((G.memExclusive y x b).mp (G.badBlockExclusive y x m hyx hm b hb)).2.2
    obtain ⟨a,hai,hba,hu⟩ := G.projection b l ⟨y,hyi,hby⟩
    have hane : a ≠ y := by intro h; subst a; rw [hby] at hba; contradiction
    refine ⟨a,(G.memBlock y a l).mpr ⟨hane,hai⟩,by rwa [G.symm],?_⟩
    intro c hc hcb
    exact hu c ((G.memBlock y c l).mp hc).2 (by rwa [G.symm])
  obtain ⟨M,h1,h2,h3⟩ := perfect_complement_bijection (G.blockNodup y l) (G.blockNodup x m)
      (show (G.block y l).length ≠ 1 by have ht := G.thick; omega) hrow hcol
  exact ⟨M,h1,h2,fun u v h => Bool.eq_false_iff.mpr (h3 u v h)⟩

theorem collinearMatching (x y : P) (hxy : G.col x y = true)
    (hlen : (G.exclusive x y).length = (G.exclusive y x).length) :
    Perfect (G.exclusive x y) (G.exclusive y x) (fun u v => G.col u v = false) := by
  have hyx : G.col y x = true := by rwa [G.symm]
  have p := G.badPartition x y hxy
  have q := G.badPartition y x hyx
  have h1 := flat_length (G.badLines x y) (G.block y) G.s
    (fun l hl => G.blockSize y l ((G.memBadLines x y l).mp hl).1)
  have h2 := flat_length (G.badLines y x) (G.block x) G.s
    (fun l hl => G.blockSize x l ((G.memBadLines y x l).mp hl).1)
  have hh : (G.badLines x y).length * G.s = (G.badLines y x).length * G.s :=
    h1.symm.trans (p.length_eq.trans (hlen.trans (q.length_eq.symm.trans h2)))
  have hl := Nat.mul_right_cancel (show 0 < G.s by have ht := G.thick; omega) hh
  exact perfect_perm (perfect_blocks _ _ _ _ hl (fun l hl m hm => G.badBlockMatching x y hxy l m hl hm)) p q


/-- The noncollinear case uses the common collinear points as block indices. -/
def common (x y : P) : List P := G.points.filter (fun c => G.col x c && G.col y c)

def pointedBlock (y c : P) : List P :=
  G.points.filter (fun u => (u != y) && (u != c) &&
    G.lines.any (fun l => G.inc y l && G.inc c l && G.inc u l))

theorem memCommon (x y c : P) : c ∈ G.common x y ↔
    G.col x c = true ∧ G.col y c = true := by
  simp [common, List.mem_filter, G.allPoints]

theorem memPointedBlock (y c u : P) : u ∈ G.pointedBlock y c ↔
    u ≠ y ∧ u ≠ c ∧ ∃ l, G.inc y l = true ∧ G.inc c l = true ∧ G.inc u l = true := by
  simp [pointedBlock, List.mem_filter, G.allPoints, List.any_eq_true, G.allLines,
    and_assoc]

theorem common_ne (x y c : P) (hxy : G.col x y = false) (hc : c ∈ G.common x y) :
    c ≠ x ∧ c ≠ y := by
  obtain ⟨hc1,hc2⟩ := (G.memCommon x y c).mp hc
  constructor
  · intro h; subst c; rw [G.symm y x,hxy] at hc2; contradiction
  · intro h; subst c; rw [hxy] at hc1; contradiction

theorem commonSwap (x y : P) : G.common x y = G.common y x := by
  unfold common
  apply List.filter_congr
  intro p _
  exact Bool.and_comm _ _

theorem pointedBlockNodup (y c : P) : (G.pointedBlock y c).Nodup :=
  filterNodup G.pointsNodup _

theorem pointedBlockSize (y c : P) (hcy : c ≠ y) (hyc : G.col y c = true) :
    (G.pointedBlock y c).length = G.s-1 := by
  obtain ⟨l,hci,hyi⟩ := G.lineExists c y hcy (by rwa [G.symm])
  have heq : (G.pointedBlock y c).Perm ((G.linePoints l).erase y |>.erase c) := by
    apply (List.perm_ext_iff_of_nodup (G.pointedBlockNodup y c)
      (((G.lineNodup l).erase y).erase c)).mpr
    intro u
    rw [G.memPointedBlock, List.Nodup.mem_erase_iff ((G.lineNodup l).erase y),
      List.Nodup.mem_erase_iff (G.lineNodup l), G.memLinePoints]
    constructor
    · rintro ⟨huy,huc,m,hym,hcm,hum⟩
      have hm := G.lineUnique c y m l hcy hcm hym hci hyi
      subst m
      exact ⟨huc,huy,hum⟩
    · rintro ⟨huc,huy,hui⟩
      exact ⟨huy,huc,l,hyi,hci,hui⟩
  have hc : c ∈ (G.linePoints l).erase y := by
    rw [List.Nodup.mem_erase_iff (G.lineNodup l), G.memLinePoints]
    exact ⟨hcy,hci⟩
  have hy : y ∈ G.linePoints l := (G.memLinePoints l y).mpr hyi
  rw [heq.length_eq, List.length_erase_of_mem hc, List.length_erase_of_mem hy]
  have h := G.lineSize l
  change (G.linePoints l).length = G.s+1 at h
  omega

theorem pointedBlockExclusive (x y c u : P) (hxy : G.col x y = false)
    (hc : c ∈ G.common x y) (hu : u ∈ G.pointedBlock y c) : u ∈ G.exclusive x y := by
  obtain ⟨hc1,hc2⟩ := (G.memCommon x y c).mp hc
  obtain ⟨huy,huc,l,hyi,hci,hui⟩ := (G.memPointedBlock y c u).mp hu
  obtain ⟨d,_,_,hp⟩ := G.projection x l ⟨y,hyi,hxy⟩
  apply (G.memExclusive x y u).mpr
  refine ⟨huy,G.linePair y u l hyi hui,?_⟩
  apply Bool.eq_false_iff.mpr
  intro hxu
  exact huc ((hp u hui hxu).trans (hp c hci hc1).symm)

theorem pointedPartition (x y : P) (hxy : G.col x y = false) :
    ((G.common x y).flatMap (G.pointedBlock y)).Perm (G.exclusive x y) := by
  have hn : (G.common x y).Nodup := filterNodup G.pointsNodup _
  have hflat : ((G.common x y).flatMap (G.pointedBlock y)).Nodup := by
    apply flat_nodup _ _ hn (by intro c _; exact G.pointedBlockNodup y c)
    intro c hc d hd hne u hu huv
    obtain ⟨huy,_,l,hyi,hci,hui⟩ := (G.memPointedBlock y c u).mp hu
    obtain ⟨_,_,m,hym,hdm,hum⟩ := (G.memPointedBlock y d u).mp huv
    have hl := G.lineUnique u y m l huy hum hym hui hyi
    subst m
    obtain ⟨e,_,_,he⟩ := G.projection x l ⟨y,hyi,hxy⟩
    exact hne ((he c hci ((G.memCommon x y c).mp hc).1).trans
      (he d hdm ((G.memCommon x y d).mp hd).1).symm)
  apply (List.perm_ext_iff_of_nodup hflat (G.exclusiveNodup x y)).mpr
  intro u
  constructor
  · intro hu
    obtain ⟨c,hc,hu⟩ := List.mem_flatMap.mp hu
    exact G.pointedBlockExclusive x y c u hxy hc hu
  · intro hu
    obtain ⟨huy,hyu,hxu⟩ := (G.memExclusive x y u).mp hu
    obtain ⟨l,hui,hyi⟩ := G.lineExists u y huy (by rwa [G.symm])
    obtain ⟨c,hci,hxc,_⟩ := G.projection x l ⟨y,hyi,hxy⟩
    have huc : u ≠ c := by intro h; subst c; rw [hxu] at hxc; contradiction
    exact List.mem_flatMap.mpr ⟨c,(G.memCommon x y c).mpr
      ⟨hxc,G.linePair y c l hyi hci⟩,(G.memPointedBlock y c u).mpr ⟨huy,huc,l,hyi,hci,hui⟩⟩

theorem pointedBlockMatching (x y c : P) (hxy : G.col x y = false) (hc : c ∈ G.common x y) :
    Perfect (G.pointedBlock y c) (G.pointedBlock x c) (fun u v => G.col u v = false) := by
  obtain ⟨hcx,hcy⟩ := G.common_ne x y c hxy hc
  obtain ⟨hc1,hc2⟩ := (G.memCommon x y c).mp hc
  apply perfect_complete ((G.pointedBlockSize y c hcy hc2).trans (G.pointedBlockSize x c hcx hc1).symm)
  intro u hu v hv
  have hux : G.col u x = false := by
    rw [G.symm]; exact ((G.memExclusive x y u).mp (G.pointedBlockExclusive x y c u hxy hc hu)).2.2
  obtain ⟨_,_,l,_,hci,hui⟩ := (G.memPointedBlock y c u).mp hu
  obtain ⟨_,hvc,m,hxi,hcm,hvm⟩ := (G.memPointedBlock x c v).mp hv
  have huc := G.linePair u c l hui hci
  obtain ⟨d,_,_,hd⟩ := G.projection u m ⟨x,hxi,hux⟩
  apply Bool.eq_false_iff.mpr
  intro huv
  exact hvc ((hd v hvm huv).trans (hd c hcm huc).symm)

theorem perfect_same_blocks {T I : Type} {E : T → T → Prop} (is : List I) (A B : I → List T)
    (h : ∀ i ∈ is, Perfect (A i) (B i) E) : Perfect (is.flatMap A) (is.flatMap B) E := by
  induction is with
  | nil => exact perfect_nil
  | cons i is ih =>
    exact perfect_append (h i (by simp)) (ih (fun j hj => h j (by simp [hj])))

theorem noncollinearMatching (x y : P) (hxy : G.col x y = false) :
    Perfect (G.exclusive x y) (G.exclusive y x) (fun u v => G.col u v = false) := by
  have hyx : G.col y x = false := by rwa [G.symm]
  have p := G.pointedPartition x y hxy
  have q := G.pointedPartition y x hyx
  rw [← G.commonSwap x y] at q
  exact perfect_perm (perfect_same_blocks _ _ _ (G.pointedBlockMatching x y · hxy)) p q

/-- The endpoint-exclusive sets are perfectly matched in the noncollinearity
    graph whenever their cardinalities agree. This is automatic in a regular graph. -/
theorem exclusiveMatching (x y : P) (hlen : (G.exclusive x y).length = (G.exclusive y x).length) :
    Perfect (G.exclusive x y) (G.exclusive y x) (fun u v => G.col u v = false) := by
  cases h : G.col x y
  · exact G.noncollinearMatching x y h
  · exact G.collinearMatching x y h hlen


def neighbors (x : P) : List P := G.points.filter (fun u => !G.col x u)

def commonNeighbors (x y : P) : List P := G.points.filter (fun u => !G.col x u && !G.col y u)

theorem filterPartition {T : Type} (a : List T) (p q : T → Bool) :
    (a.filter p).length = (a.filter (fun z => p z && q z)).length +
      (a.filter (fun z => p z && !q z)).length := by
  induction a with
  | nil => simp
  | cons u us ih =>
    cases hp : p u <;> cases hq : q u <;> simp [hp,hq,ih] <;> omega

theorem degreePartition (x y : P) : (G.neighbors x).length =
    (G.commonNeighbors x y).length + (G.exclusive x y).length +
      (if G.col x y then 0 else 1) := by
  let E := G.points.filter (fun u => G.col y u && !G.col x u)
  have he : (G.exclusive x y) = E.erase y := rfl
  have h := filterPartition G.points (fun u => !G.col x u) (fun u => !G.col y u)
  have hcomm : G.points.filter (fun u => !G.col x u && !(!G.col y u)) = E := by
    apply List.filter_congr
    intro u _
    cases hx : G.col x u <;> cases hy : G.col y u <;> rfl
  change (G.neighbors x).length = (G.commonNeighbors x y).length + _ at h
  rw [hcomm] at h
  rw [he]
  cases hc : G.col x y
  · have hy : y ∈ E := by simp [E,List.mem_filter,G.allPoints,G.refl,hc]
    have hp : 0 < E.length := by
      apply List.length_pos_iff.mpr
      intro hn; rw [hn] at hy; simp at hy
    rw [List.length_erase_of_mem hy]
    simp only [Bool.false_eq_true, ite_false]
    omega
  · have hy : y ∉ E := by simp [E,List.mem_filter,G.allPoints,G.refl,hc]
    rw [List.erase_of_not_mem hy]
    simp [h]

theorem commonNeighborsSwap (x y : P) : G.commonNeighbors x y = G.commonNeighbors y x := by
  unfold commonNeighbors
  apply List.filter_congr
  intro u _
  exact Bool.and_comm _ _

/-- The matching conclusion follows from equal endpoint degrees, not any
    stronger assumptions on the automorphism group. -/
theorem regularExclusiveMatching (x y : P) (h : (G.neighbors x).length = (G.neighbors y).length) :
    Perfect (G.exclusive x y) (G.exclusive y x) (fun u v => G.col u v = false) := by
  have hx := G.degreePartition x y
  have hy := G.degreePartition y x
  rw [← G.commonNeighborsSwap x y, ← G.symm x y] at hy
  exact G.exclusiveMatching x y (by omega)

end Geometry

#print axioms Geometry.collinearMatching
#print axioms Geometry.noncollinearMatching
#print axioms Geometry.regularExclusiveMatching
end PolarComplement5
