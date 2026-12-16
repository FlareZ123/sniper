import Std

namespace ST27Core106

/-- Vertices are the integers 0,...,26. Field coordinates are their base-three
    digits in F_3[t]/(t^3-t-1). The finite proofs below do not assume field axioms. -/
def vertices := List.range 27

def digit (x i : Nat) : Nat := (x / 3^i) % 3

def pack (a b c : Nat) : Nat := a%3 + 3*(b%3) + 9*(c%3)

def sub27 (x y : Nat) : Nat :=
  pack (digit x 0 + 3 - digit y 0) (digit x 1 + 3 - digit y 1)
    (digit x 2 + 3 - digit y 2)

def mul27 (x y : Nat) : Nat :=
  let a := digit x 0; let b := digit x 1; let c := digit x 2
  let d := digit y 0; let e := digit y 1; let f := digit y 2
  let c3 := b*f+c*e; let c4 := c*f
  pack (a*d+c3) (a*e+b*d+c3+c4) (a*f+b*e+c*d+c4)

def squareMask : Nat := 38910522

def square (x : Nat) : Bool := x < 27 && squareMask.testBit x

def arc (x y : Nat) : Bool := square (sub27 y x)

def invSq : Nat → Nat
  | 1 => 1 | 3 => 11 | 4 => 15 | 5 => 12 | 9 => 22 | 11 => 3
  | 12 => 5 | 13 => 20 | 15 => 4 | 16 => 25 | 20 => 13 | 22 => 9
  | 25 => 16 | _ => 0

/-- Check the actual nonzero square predicate, rather than assuming a mask. -/
theorem squares_correct : vertices.all (fun x =>
    square x == vertices.any (fun y => (y != 0) && (mul27 y y == x))) = true := by decide

def within (C : List Nat) : Prop := ∀ x ∈ C, x < 27

def Valid (C : List Nat) : Prop := C.length = 5 ∧ C.Nodup ∧ within C

/-- Replace the unique guard at v by a guard at u. The theorem below enforces
    distinct occupied vertices, so this is exactly one move, not m-eternal play. -/
def move (C : List Nat) (v u : Nat) : List Nat :=
  C.map (fun x => if x = v then u else x)

/-- Survive every adaptive attack sequence of at most h future attacks.
    Only unoccupied vertices can be attacked. A response must use a directed
    arc from one guard to the attacked vertex; there is no other movement. -/
def Win : Nat → List Nat → Prop
  | 0, _ => True
  | h+1, C => ∀ u : Nat, u < 27 → u ∉ C →
      ∃ v, v ∈ C ∧ arc v u = true ∧ Win h (move C v u)

theorem move_mem (C : List Nat) (v u x : Nat) (hv : v ∈ C) :
    x ∈ move C v u ↔ x = u ∨ (x ≠ v ∧ x ∈ C) := by
  constructor
  · intro hx
    obtain ⟨y, hy, he⟩ := List.mem_map.mp hx
    by_cases h : y = v
    · left; simpa [h] using he.symm
    · right; simp [h] at he; subst y; exact ⟨h,hy⟩
  · intro hx
    rcases hx with h | ⟨hne,hx⟩
    · exact List.mem_map.mpr ⟨v,hv,by simp [h]⟩
    · exact List.mem_map.mpr ⟨x,hx,by simp [hne]⟩

theorem move_within (C : List Nat) (v u : Nat) (hC : within C) (hu : u < 27) :
    within (move C v u) := by
  intro x hx
  obtain ⟨y,hy,he⟩ := List.mem_map.mp hx
  by_cases h : y = v
  · simp [h] at he; omega
  · simp [h] at he; subst y; exact hC x hy

theorem move_valid (C : List Nat) (v u : Nat) (hC : Valid C)
    (hu : u < 27) (hfree : u ∉ C) : Valid (move C v u) := by
  refine ⟨by simpa [move] using hC.1, ?_, move_within C v u hC.2.2 hu⟩
  rw [List.nodup_iff_pairwise_ne, move, List.pairwise_map]
  apply (List.nodup_iff_pairwise_ne.mp hC.2.1).imp_of_mem
  intro x y hx hy hne
  by_cases h1 : x = v <;> by_cases h2 : y = v
  · omega
  · simp [h1,h2]; intro he; exact hfree (he ▸ hy)
  · simp [h1,h2]; intro he; exact hfree (he ▸ hx)
  · simp [h1,h2,hne]

/-- Order of the guard slots has no semantic significance. -/
theorem win_same_set (h : Nat) (C D : List Nat)
    (he : ∀ x, x ∈ C ↔ x ∈ D) (hw : Win h C) : Win h D := by
  induction h generalizing C D with
  | zero => trivial
  | succ h ih =>
    intro u hu hfree
    have hfreeC : u ∉ C := fun hm => hfree ((he u).mp hm)
    obtain ⟨v,hv,ha,hwin⟩ := hw u hu hfreeC
    have hvD := (he v).mp hv
    refine ⟨v,hvD,ha,ih (move C v u) (move D v u) ?_ hwin⟩
    intro x
    rw [move_mem C v u x hv,move_mem D v u x hvD,he x]

structure Auto (f : Nat → Nat) : Prop where
  within : ∀ x, x < 27 → f x < 27
  inj : ∀ x y, x < 27 → y < 27 → f x = f y → x = y
  onto : ∀ y, y < 27 → ∃ x, x < 27 ∧ f x = y
  arcs : ∀ x y, x < 27 → y < 27 → arc (f x) (f y) = arc x y

def autoCheck (f : Nat → Nat) : Bool :=
  vertices.all (fun x => f x < 27) &&
  vertices.all (fun x => vertices.all (fun y =>
    ((f x == f y) == (x == y)) && (arc (f x) (f y) == arc x y))) &&
  vertices.all (fun y => vertices.any (fun x => f x == y))

theorem autoCheck_sound (f : Nat → Nat) (h : autoCheck f = true) : Auto f := by
  simp only [autoCheck, Bool.and_eq_true] at h
  have hw := List.all_eq_true.mp h.1.1
  have hi := List.all_eq_true.mp h.1.2
  have ho := List.all_eq_true.mp h.2
  constructor
  · intro x hx
    exact of_decide_eq_true (hw x (List.mem_range.mpr hx))
  · intro x y hx hy he
    have hh := List.all_eq_true.mp (hi x (List.mem_range.mpr hx)) y (List.mem_range.mpr hy)
    simp [he] at hh
    exact hh.1
  · intro y hy
    obtain ⟨x,hx,hxy⟩ := List.any_eq_true.mp (ho y (List.mem_range.mpr hy))
    exact ⟨x,List.mem_range.mp hx,by simpa using hxy⟩
  · intro x y hx hy
    have hh := List.all_eq_true.mp (hi x (List.mem_range.mpr hx)) y (List.mem_range.mpr hy)
    simp only [Bool.and_eq_true] at hh
    exact beq_iff_eq.mp hh.2

theorem auto_comp (f g : Nat → Nat) (hf : Auto f) (hg : Auto g) : Auto (fun x => f (g x)) := by
  constructor
  · intro x hx; exact hf.within _ (hg.within _ hx)
  · intro x y hx hy h; exact hg.inj _ _ hx hy (hf.inj _ _ (hg.within _ hx) (hg.within _ hy) h)
  · intro y hy
    obtain ⟨z,hz,hzy⟩ := hf.onto y hy
    obtain ⟨x,hx,hxz⟩ := hg.onto z hz
    exact ⟨x,hx,by rw [hxz,hzy]⟩
  · intro x y hx hy
    rw [hf.arcs _ _ (hg.within _ hx) (hg.within _ hy), hg.arcs _ _ hx hy]

theorem map_within (C : List Nat) (f : Nat → Nat) (hC : within C) (hf : Auto f) :
    within (C.map f) := by
  intro x hx
  obtain ⟨y,hy,he⟩ := List.mem_map.mp hx
  rw [← he]
  exact hf.within y (hC y hy)

theorem map_nodup (C : List Nat) (f : Nat → Nat) (hC : within C) (hn : C.Nodup)
    (hf : Auto f) : (C.map f).Nodup := by
  rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
  apply (List.nodup_iff_pairwise_ne.mp hn).imp_of_mem
  intro x y hx hy hne he
  exact hne (hf.inj x y (hC x hx) (hC y hy) he)

theorem map_move (C : List Nat) (f : Nat → Nat) (v u : Nat)
    (hf : Auto f) (hC : within C) (hv : v < 27) :
    (move C v u).map f = move (C.map f) (f v) (f u) := by
  induction C with
  | nil => rfl
  | cons x C ih =>
    have hx := hC x (by simp)
    have ht : within C := by intro a ha; exact hC a (by simp [ha])
    simp only [move,List.map_cons]
    have htail := ih ht
    simp only [move] at htail
    rw [htail]
    by_cases he : x = v
    · simp [he]
    · have hfe : f x ≠ f v := fun h => he (hf.inj x v hx hv h)
      simp [he,hfe]

/-- A graph automorphism transports the finite-horizon winning strategy. -/
theorem win_map (h : Nat) (C : List Nat) (f : Nat → Nat)
    (hC : within C) (hf : Auto f) (hw : Win h C) : Win h (C.map f) := by
  induction h generalizing C with
  | zero => trivial
  | succ h ih =>
    intro y hy hfree
    obtain ⟨u,hu,hey⟩ := hf.onto y hy
    have hfreeC : u ∉ C := fun hm => hfree (List.mem_map.mpr ⟨u,hm,hey⟩)
    obtain ⟨v,hv,hav,hwin⟩ := hw u hu hfreeC
    have hvr := hC v hv
    refine ⟨f v,List.mem_map.mpr ⟨v,hv,rfl⟩,?_ ,?_⟩
    · rw [← hey,hf.arcs _ _ hvr hu,hav]
    · have hh := ih (move C v u) (move_within C v u hC hu) hwin
      rw [map_move C f v u hf hC hvr,hey] at hh
      exact hh

/-- The complete tournament predicate is checked on every ordered vertex pair. -/
def tournamentCheck : Bool := vertices.all fun x => vertices.all fun y =>
  if x = y then !arc x y else (arc x y != arc y x)

theorem tournament_cert : tournamentCheck = true := by decide

theorem arc_or_reverse (x y : Nat) (hx : x < 27) (hy : y < 27) (hne : x ≠ y)
    (h : arc x y = false) : arc y x = true := by
  have hh := List.all_eq_true.mp (List.all_eq_true.mp tournament_cert x (List.mem_range.mpr hx)) y (List.mem_range.mpr hy)
  simpa [hne,h] using hh

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem translate_cert : vertices.all (fun a => autoCheck (fun z => sub27 z a)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem scale_cert : vertices.all (fun a => if square a then autoCheck (mul27 a) else true) = true := by decide

theorem translate_auto (a : Nat) (ha : a < 27) : Auto (fun z => sub27 z a) :=
  autoCheck_sound _ (List.all_eq_true.mp translate_cert a (List.mem_range.mpr ha))

theorem scale_auto (a : Nat) (ha : a < 27) (hs : square a = true) : Auto (mul27 a) := by
  apply autoCheck_sound
  have h := List.all_eq_true.mp scale_cert a (List.mem_range.mpr ha)
  simpa [hs] using h

def normArc (x y z : Nat) : Nat := mul27 (invSq (sub27 y x)) (sub27 z x)

/-- The scaling inverse is a square and the two selected arc endpoints map
    to 0 and 1. This is checked for every actual directed arc. -/
def normArcCheck : Bool := vertices.all fun x => vertices.all fun y =>
  if arc x y then
    (invSq (sub27 y x) < 27) && square (invSq (sub27 y x)) &&
      (normArc x y x == 0) && (normArc x y y == 1)
  else true

theorem normArc_cert : normArcCheck = true := by decide

theorem normArc_facts (x y : Nat) (hx : x < 27) (hy : y < 27) (ha : arc x y = true) :
    Auto (normArc x y) ∧ normArc x y x = 0 ∧ normArc x y y = 1 := by
  have h := List.all_eq_true.mp (List.all_eq_true.mp normArc_cert x (List.mem_range.mpr hx)) y (List.mem_range.mpr hy)
  simp [ha, Bool.and_eq_true] at h
  have hk : invSq (sub27 y x) < 27 := h.1.1.1
  have hs : square (invSq (sub27 y x)) = true := h.1.1.2
  refine ⟨?_, ?_, ?_⟩
  · exact auto_comp (mul27 (invSq (sub27 y x))) (fun z => sub27 z x) (scale_auto _ hk hs) (translate_auto _ hx)
  · exact h.1.2
  · exact h.2

def normVertex (x y z : Nat) : Nat := if arc x y then normArc x y z else normArc y x z

theorem normVertex_facts (x y : Nat) (hx : x < 27) (hy : y < 27) (hne : x ≠ y) :
    Auto (normVertex x y) ∧
      ((normVertex x y x = 0 ∧ normVertex x y y = 1) ∨
       (normVertex x y x = 1 ∧ normVertex x y y = 0)) := by
  cases h : arc x y with
  | true =>
    obtain ⟨ha,h0,h1⟩ := normArc_facts x y hx hy h
    have he : normVertex x y = normArc x y := by funext z; simp [normVertex,h]
    rw [he]
    exact ⟨ha,Or.inl ⟨h0,h1⟩⟩
  | false =>
    obtain ⟨ha,h0,h1⟩ := normArc_facts y x hy hx (arc_or_reverse x y hx hy hne h)
    have he : normVertex x y = normArc y x := by funext z; simp [normVertex,h]
    rw [he]
    exact ⟨ha,Or.inr ⟨h1,h0⟩⟩

def sort3 (a b c : Nat) : List Nat :=
  if a ≤ b then
    if b ≤ c then [a,b,c]
    else if a ≤ c then [a,c,b] else [c,a,b]
  else
    if a ≤ c then [b,a,c]
    else if b ≤ c then [b,c,a] else [c,b,a]

theorem sort3_perm (a b c : Nat) : (sort3 a b c).Perm [a,b,c] := by
  unfold sort3
  split
  · split
    · exact List.Perm.refl _
    · split
      · exact (List.Perm.swap b c []).cons a
      · exact (List.Perm.swap a c [b]).trans ((List.Perm.swap b c []).cons a)
  · split
    · exact (List.Perm.swap a b [c])
    · split
      · exact ((List.Perm.swap a c []).cons b).trans (List.Perm.swap a b [c])
      · exact (List.Perm.swap b c [a]).trans (((List.Perm.swap a c []).cons b).trans (List.Perm.swap a b [c]))

theorem sort3_sorted (a b c : Nat) :
    List.Pairwise (fun a b : Nat => decide (a ≤ b) = true) (sort3 a b c) := by
  unfold sort3
  split
  · split
    · simp [List.pairwise_cons]; omega
    · split <;> simp [List.pairwise_cons] <;> omega
  · split
    · simp [List.pairwise_cons]; omega
    · split <;> simp [List.pairwise_cons] <;> omega

/-- Sort only the three remaining labels. The chosen pair is the arc between
    the first two occupied labels, oriented whichever way the tournament gives. -/
def normalize : List Nat → List Nat
  | [x,y,a,b,c] =>
    let f := normVertex x y
    0 :: 1 :: sort3 (f a) (f b) (f c)
  | _ => []

def SortedNorm (C : List Nat) : Prop :=
  ∃ a b c, C = [0,1,a,b,c] ∧ 2 ≤ a ∧ a < b ∧ b < c ∧ c < 27

theorem sorted_norm_valid (C : List Nat) (h : SortedNorm C) : Valid C := by
  obtain ⟨a,b,c,rfl,ha,hab,hbc,hc⟩ := h
  refine ⟨rfl,?_,?_⟩
  · simp [List.nodup_cons]; omega
  · intro x hx
    simp at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl <;> omega

/-- Every length-five list has the literal five-slot representation. -/
theorem five_list (C : List Nat) (h : C.length = 5) :
    ∃ x y a b c, C = [x,y,a,b,c] := by
  cases C with
  | nil => simp at h
  | cons x C =>
    cases C with
    | nil => simp at h
    | cons y C =>
      cases C with
      | nil => simp at h
      | cons a C =>
        cases C with
        | nil => simp at h
        | cons b C =>
          cases C with
          | nil => simp at h
          | cons c C =>
            cases C with
            | nil => exact ⟨x,y,a,b,c,rfl⟩
            | cons d C => simp at h

/-- Three-element sorting returns a triple; no element is introduced or lost. -/
theorem three_list (C : List Nat) (h : C.length = 3) :
    ∃ a b c, C = [a,b,c] := by
  cases C with
  | nil => simp at h
  | cons a C =>
    cases C with
    | nil => simp at h
    | cons b C =>
      cases C with
      | nil => simp at h
      | cons c C =>
        cases C with
        | nil => exact ⟨a,b,c,rfl⟩
        | cons d C => simp at h

/-- The concrete normalization is an automorphism followed by a permutation
    of the guard slots; its output has 0,1 and three increasing other labels. -/
theorem normalize_perm (C : List Nat) (hC : Valid C) :
    ∃ f : Nat → Nat, Auto f ∧ (normalize C).Perm (C.map f) ∧ SortedNorm (normalize C) := by
  obtain ⟨x,y,a,b,c,rfl⟩ := five_list C hC.1
  have hx := hC.2.2 x (by simp)
  have hy := hC.2.2 y (by simp)
  have hne : x ≠ y := by
    have h := (List.nodup_cons.mp hC.2.1).1
    intro he; exact h (by simp [he])
  let f := normVertex x y
  obtain ⟨hf,he⟩ := normVertex_facts x y hx hy hne
  let rest := [f a,f b,f c]
  let sorted := sort3 (f a) (f b) (f c)
  have hp : sorted.Perm rest := sort3_perm _ _ _
  have hperm : (0::1::sorted).Perm ([x,y,a,b,c].map f) := by
    have hh := (hp.cons 1).cons 0
    change (0::1::sorted).Perm (f x::f y::rest)
    rcases he with ⟨h0,h1⟩ | ⟨h1,h0⟩
    · change f x = 0 at h0; change f y = 1 at h1
      rw [h0,h1]; exact hh
    · change f x = 1 at h1; change f y = 0 at h0
      rw [h1,h0]; exact hh.trans (List.Perm.swap 1 0 rest)
  have hn := hperm.nodup_iff.mpr (map_nodup _ _ hC.2.2 hC.2.1 hf)
  have hb : within (0::1::sorted) := by
    intro v hv
    exact map_within _ _ hC.2.2 hf v (hperm.mem_iff.mp hv)
  have hs : sorted.length = 3 := hp.length_eq
  obtain ⟨i,j,k,hijk⟩ := three_list sorted hs
  have hsorted : List.Pairwise (fun a b : Nat => decide (a ≤ b) = true) sorted :=
    sort3_sorted _ _ _
  rw [hijk] at hn hb hsorted
  have hij : i ≤ j := of_decide_eq_true ((List.pairwise_cons.mp hsorted).1 j (by simp))
  have hjk : j ≤ k := of_decide_eq_true ((List.pairwise_cons.mp (List.pairwise_cons.mp hsorted).2).1 k (by simp))
  have hki := hb k (by simp)
  simp [List.nodup_cons] at hn
  refine ⟨f,hf,?_,?_⟩
  · exact hperm
  · change SortedNorm (0::1::sorted)
    rw [hijk]
    exact ⟨i,j,k,rfl,by omega,by omega,by omega,hki⟩

theorem win_normalized (h : Nat) (C : List Nat) (hC : Valid C) (hw : Win h C) :
    Win h (normalize C) := by
  obtain ⟨f,hf,hp,_⟩ := normalize_perm C hC
  exact win_same_set h _ _ (fun x => hp.mem_iff.symm) (win_map h C f hC.2.2 hf hw)

theorem normalize_sorted (C : List Nat) (hC : Valid C) : SortedNorm (normalize C) :=
  (normalize_perm C hC).choose_spec.2.2

def certRow : Nat → Nat
  | 4 => 70
  | 5 => 1221446
  | 6 => 2307849067448
  | 7 => 198458766441548176562
  | 8 => 21280566849196535679461632645558
  | 9 => 27224218666833177246750813754925835848192806
  | 10 => 43978374555070266445784681943706815797795217710772493095847
  | 11 => 3960962062310401599057942900121298890078304168339503560122907477863012275240
  | 12 => 34974046248883423953377022372803712534669635733608660936803103137021949715561076352614698685222
  | 13 => 40662419402560162806446669502657021685598767845095726978260455317609464573417259760083592461729150505691182142985127
  | 14 => 6610639723505405028945791175430383607090490997523995578438529655548270757660470235065862326210031788389280867368018338939724419321257645096
  | 15 => 13539693833028602620728012641525657655242088381250314410212308906261622216727917167821480733974551185716523951498655335986336617780063040306435653050933070374458279
  | 16 => 31450182737676894452476736502886069681864733321717094057835856764937227631507471783445845393608577818442585007721282930811322405771576210909225671380266286239339960316520016690303091795399720
  | 17 => 98932019339552978977733803366964934270819033665537194117425967033306936237572484513624236620302766695946667452313983164412976010136573364272862841852962572857134050443248283149672266925534651185679555550022096888673997606
  | 18 => 476150402537406045701255829714761602394864466034783239976573917504064855165505416739495660691284386712154881676766112182772058344238658334736446914447813255609967550588185524530962252279027680908940015813112291803158527478350407317027371333541257683782
  | 19 => 7247928018980664177645541972849154323399690644106986434490294629915534651046650064083349396634929652925515713111643260747319179638813679388980879829263122995473572886974652989761970895015205360766923831614710454980849896506909489478503922653948943849828413311614951127754274137214165938
  | 20 => 4781678316439138109993386968889955918654063554339152577124262839806983217881250091338875988701422504019200488949173320665824564739295484060412187834658382780395350188005247215728794756879266507456636351330412414790413908881830187184939207766238273761788276385763713511306666164616829881862311850254296224485529838414076360
  | 21 => 1135552706237895620517569637075586488604862781063307196861317058690471305698475646707567205004102432724239624429525579312331356381584428792760132098509773517697626463362060199678214827317405871082569754301073423598862952292223831763531349987234623526966899496472308617604410302348152612439438569262656652224823115435888252661740487395073742978550513579665693638
  | 22 => 3576631696206002646912943835828809471376539848782033323821147495525577058747577718208046877462381491945182443484584622805721605874759540240394157253568553840581701544888077687825659114770968861579366816382647086975623177221320558994149437861761064404773234080107409876132106122277115813725030340408832565961517351088490315875979764378601444568766389836818786821395479212928376225287303474656230613959
  | 23 => 4887436977581435834487342993644382930857841047796527170917364033910457144730662795876179608381531013274435777478678888321345349593329127886682632906700212343474255989199404461467109813872361298402479217745717222165779128074980131316635620268736544023806999824987260224565474530799889463340524576839971595909984284779419694499272550630496403599935608322468270033374092556124004723532762229041402881944923639965313548251242031605698858230850614
  | 24 => 3157207684958294876582616680730158444267725963243329004095068027762268078885190780209419768743808249571946058416564172902361179551637862855646611143310875337796818941121959053835767295214382981430561826864834975272101509523842200695255135089499409201516358531382811818946693899234644288624995593596313056450558299354784409597255644136071946636245232628798971546054380391123564390056126826201476812013628417453117677966616113832047267879372232634599046483370985363504322553634272662627400
  | 25 => 44882533016209712082949428107043539496909854204742068856609839748889674562758394560088706406684665955176652212547048834032894067424279266974726602928201899288871417707782893410864789441256733665254889342433204363446943694920832383568200818385252183499111137967336170813362617863407796222077249855506538764125060060200066254033295117746310877599220868605575306259744307426654786356058883008703026771526458834986363763800861328529496082187968280684415959520327595533106214641467879548468672732109835043015752638111681348054069553799992
  | 26 => 64821763232295861047786878208039003091832462820769954930605284443867683919934806889385342291319070725801175127024336863011351135932159688062784786537840725755151892235498590475085818831757192860316998378621137208653555463374704503670168091181637510533677045485003871466385788773578676507726312076261364855140128990322388122265439433460777649778126500825744381772547447819282825305428050314987817403012269188973010979557275984890714367397182577516738934258340991514085925785443038763055985475351549796793411296983458716430039047496606995648975113783649806482845041523649138140486855
  | _ => 0

/-- The row indexed by c stores choose(c-2,2) seven-bit entries, one for
    each 2 <= a < b < c. The low five bits encode the attacking vertex;
    the next two bits encode the losing horizon minus one. -/
def tripleIndex (a b : Nat) : Nat := (a-2)+(b-2)*(b-3)/2

def entry (a b c : Nat) : Nat := (certRow c >>> (7*tripleIndex a b)) % 128

def tableEntry : List Nat → Nat
  | [0,1,a,b,c] => entry a b c
  | _ => 0

def tableRank (C : List Nat) : Nat := tableEntry C / 32 + 1

def tableAttack (C : List Nat) : Nat := tableEntry C % 32

def rank (C : List Nat) : Nat := tableRank (normalize C)

def checkState (a b c : Nat) : Bool :=
  let C := [0,1,a,b,c]
  let u := tableAttack C
  let r := tableRank C
  (u < 27) && !C.contains u && (r ≤ 3) &&
  C.all (fun v => !arc v u || rank (move C v u) < r)

def rowCheck (c : Nat) : Bool := (List.range c).all fun b =>
  (List.range b).all fun a => if 2 ≤ a then checkState a b c else true

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem row_cert_0 : rowCheck 0 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem row_cert_1 : rowCheck 1 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem row_cert_2 : rowCheck 2 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem row_cert_3 : rowCheck 3 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem row_cert_4 : rowCheck 4 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem row_cert_5 : rowCheck 5 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem row_cert_6 : rowCheck 6 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem row_cert_7 : rowCheck 7 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem row_cert_8 : rowCheck 8 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem row_cert_9 : rowCheck 9 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem row_cert_10 : rowCheck 10 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem row_cert_11 : rowCheck 11 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem row_cert_12 : rowCheck 12 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem row_cert_13 : rowCheck 13 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem row_cert_14 : rowCheck 14 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem row_cert_15 : rowCheck 15 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem row_cert_16 : rowCheck 16 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem row_cert_17 : rowCheck 17 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem row_cert_18 : rowCheck 18 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem row_cert_19 : rowCheck 19 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem row_cert_20 : rowCheck 20 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem row_cert_21 : rowCheck 21 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem row_cert_22 : rowCheck 22 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem row_cert_23 : rowCheck 23 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem row_cert_24 : rowCheck 24 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem row_cert_25 : rowCheck 25 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem row_cert_26 : rowCheck 26 = true := by decide

theorem all_rows_cert : vertices.all rowCheck = true := by
  change ([0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26] : List Nat).all rowCheck = true
  simp only [List.all_cons, List.all_nil, row_cert_0, row_cert_1, row_cert_2, row_cert_3, row_cert_4, row_cert_5, row_cert_6, row_cert_7, row_cert_8, row_cert_9, row_cert_10, row_cert_11, row_cert_12, row_cert_13, row_cert_14, row_cert_15, row_cert_16, row_cert_17, row_cert_18, row_cert_19, row_cert_20, row_cert_21, row_cert_22, row_cert_23, row_cert_24, row_cert_25, row_cert_26, Bool.true_and]

theorem checkState_sound (a b c : Nat) (ha : 2 ≤ a) (hab : a < b)
    (hbc : b < c) (hc : c < 27) : checkState a b c = true := by
  have h1 := List.all_eq_true.mp all_rows_cert c (List.mem_range.mpr hc)
  have h2 := List.all_eq_true.mp h1 b (List.mem_range.mpr hbc)
  have h3 := List.all_eq_true.mp h2 a (List.mem_range.mpr hab)
  simpa [ha] using h3

/-- The certificate explicitly supplies a legal attack from every normalized
    placement, and *every* legal one-guard response has smaller losing rank
    after normalization. -/
theorem certified_attack (C : List Nat) (hn : SortedNorm C) :
    tableAttack C < 27 ∧ tableAttack C ∉ C ∧ tableRank C ≤ 3 ∧
    ∀ v ∈ C, arc v (tableAttack C) = true →
      rank (move C v (tableAttack C)) < tableRank C := by
  obtain ⟨a,b,c,rfl,ha,hab,hbc,hc⟩ := hn
  have h := checkState_sound a b c ha hab hbc hc
  simp only [checkState, Bool.and_eq_true, decide_eq_true_eq] at h
  have hfree : tableAttack [0,1,a,b,c] ∉ [0,1,a,b,c] := by
    intro hm
    have hh := List.contains_iff_mem.mpr hm
    rw [hh] at h
    simp at h
  refine ⟨h.1.1.1,hfree,h.1.2,?_⟩
  intro v hv hav
  have hh := List.all_eq_true.mp h.2 v hv
  simpa [hav] using hh

theorem rank_positive (C : List Nat) : 0 < rank C := by
  unfold rank tableRank; omega

theorem rank_le_three (C : List Nat) (hC : Valid C) : rank C ≤ 3 :=
  (certified_attack _ (normalize_sorted C hC)).2.2.1

/-- Rank induction is sound for the literal game, not a heuristic search.
    We normalize by a proved automorphism, apply the certificate attack,
    and induct on the strictly smaller rank of every legal successor. -/
theorem lose_by_rank (h : Nat) (C : List Nat) (hC : Valid C)
    (hr : rank C ≤ h) : ¬ Win h C := by
  induction h generalizing C with
  | zero => have hp := rank_positive C; omega
  | succ h ih =>
    intro hw
    have hn := normalize_sorted C hC
    have ca := certified_attack _ hn
    have hw' := win_normalized (h+1) C hC hw
    obtain ⟨v,hv,hav,hnext⟩ := hw' _ ca.1 ca.2.1
    have hvalid := move_valid (normalize C) v (tableAttack (normalize C))
      (sorted_norm_valid _ hn) ca.1 ca.2.1
    have hl := ca.2.2.2 v hv hav
    change tableRank (normalize C) ≤ h+1 at hr
    exact ih _ hvalid (by omega) hnext

/-- All 80,730 distinct five-guard placements (in arbitrary order) lose
    within three attacks in the actual 27-vertex quadratic-residue tournament. -/
theorem st27_five_guards_lose (C : List Nat) (hC : Valid C) : ¬ Win 3 C :=
  lose_by_rank 3 C hC (rank_le_three C hC)

/-- The stable-family definition of an eternal strategy. This is equivalent
    to the usual game on a finite state space; only necessity is needed. -/
def Eternal (C : List Nat) : Prop := ∃ S : List Nat → Prop, S C ∧
  (∀ D, S D → Valid D) ∧
  (∀ D, S D → ∀ u, u < 27 → u ∉ D →
    ∃ v, v ∈ D ∧ arc v u = true ∧ S (move D v u))

theorem eternal_survives (h : Nat) (C : List Nat) (he : Eternal C) : Win h C := by
  obtain ⟨S,hs,hvalid,hclosed⟩ := he
  induction h generalizing C with
  | zero => trivial
  | succ h ih =>
    intro u hu hfree
    obtain ⟨v,hv,ha,hnext⟩ := hclosed C hs u hu hfree
    exact ⟨v,hv,ha,ih _ hnext⟩

theorem st27_no_eternal_five_guards (C : List Nat) : ¬ Eternal C := by
  intro he
  obtain ⟨S,hs,hvalid,hclosed⟩ := he
  exact st27_five_guards_lose C (hvalid C hs) (eternal_survives 3 C ⟨S,hs,hvalid,hclosed⟩)

/-- Search for a linearly ordered transitive tournament: first choose its
    source and recurse inside its out-neighborhood. -/
def hasTT : Nat → List Nat → Bool
  | 0, _ => true
  | n+1, S => S.any fun x => hasTT n (S.filter fun y => arc x y)

theorem hasTT_complete (T S : List Nat) (hsub : ∀ x ∈ T, x ∈ S)
    (htrans : T.Pairwise (fun x y => arc x y = true)) : hasTT T.length S = true := by
  induction T generalizing S with
  | nil => rfl
  | cons x T ih =>
    have hp := List.pairwise_cons.mp htrans
    apply List.any_eq_true.mpr
    refine ⟨x,hsub x (by simp),?_⟩
    apply ih _ _ hp.2
    intro y hy
    exact List.mem_filter.mpr ⟨hsub y (by simp [hy]),hp.1 y hy⟩

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem tt6_cert : hasTT 6 vertices = false := by decide

theorem st27_no_transitive_six (T : List Nat) (hlen : T.length = 6)
    (hwithin : within T) : ¬ T.Pairwise (fun x y => arc x y = true) := by
  intro ht
  have h := hasTT_complete T vertices (fun x hx => List.mem_range.mpr (hwithin x hx)) ht
  rw [hlen,tt6_cert] at h
  contradiction

theorem st27_transitive_five : [0,1,3,4,16].Pairwise (fun x y => arc x y = true) := by decide

#print axioms squares_correct
#print axioms tournament_cert
#print axioms translate_cert
#print axioms scale_cert
#print axioms normArc_cert
#print axioms normalize_perm
#print axioms all_rows_cert
#print axioms st27_five_guards_lose
#print axioms st27_no_eternal_five_guards
#print axioms tt6_cert
#print axioms st27_no_transitive_six
#print axioms st27_transitive_five

end ST27Core106
