import C7Core110

/-! Simultaneous endpoint-graph pruning for the literal fixed-center C7 game.
The graph computations below are finite and the soundness lemmas do not
assume that arc-consistency is sufficient. -/
namespace C7Endpoint110
open C7Core110
set_option maxHeartbeats 3000000
abbrev Rel := C → C → Bool
abbrev Row := C → C
abbrev G := Nat

def packList (f : Fin n → Bool) : List (Fin n) → Nat
  | [] => 0
  | i::xs => (if f i then 2^i.val else 0) ||| packList f xs
def pack (n : Nat) (f : Fin n → Bool) : Nat := packList f (List.finRange n)

private theorem packList_bit (f : Fin n → Bool) (xs : List (Fin n)) (k : Nat) :
    (packList f xs).testBit k = xs.any (fun i => (i.val == k) && f i) := by
  induction xs with
  | nil => simp [packList]
  | cons i xs ih =>
    simp only [packList,Nat.testBit_or,List.any_cons,ih]
    cases h:f i <;> by_cases he : i.val=k <;> simp [h,Nat.testBit_two_pow,he]

theorem pack_bit (f : Fin n → Bool) (k : Fin n) : (pack n f).testBit k.val = f k := by
  rw [pack,packList_bit]
  cases h:f k with
  | true =>
    apply List.any_eq_true.mpr
    exact ⟨k,List.mem_finRange _,by simp [h]⟩
  | false =>
    apply Bool.eq_false_iff.mpr
    intro hx
    obtain ⟨i,_,hi⟩ := List.any_eq_true.mp hx
    simp only [Bool.and_eq_true,beq_iff_eq] at hi
    have he : i=k := Fin.ext hi.1
    subst i; simp [h] at hi

theorem pack_lt (f : Fin n → Bool) : pack n f < 2^n := by
  apply Nat.lt_of_not_ge
  intro h
  obtain ⟨i,hi,hb⟩ := Nat.exists_ge_and_testBit_of_ge_two_pow (x:=pack n f) h
  rw [pack,packList_bit] at hb
  obtain ⟨j,_,hj⟩ := List.any_eq_true.mp hb
  simp only [Bool.and_eq_true,beq_iff_eq] at hj
  have := j.isLt
  omega

def subB (a b : Nat) : Bool := (a &&& b)==a

theorem sub_bits {a b : Nat} : subB a b=true ↔ ∀ i, a.testBit i=true → b.testBit i=true := by
  constructor
  · intro h i hi
    have he : a &&& b=a := beq_iff_eq.mp h
    have ht := congrArg (fun x : Nat => x.testBit i) he
    simp [Nat.testBit_and,hi] at ht
    exact ht
  · intro h; apply beq_iff_eq.mpr; apply Nat.eq_of_testBit_eq
    intro i; simp only [Nat.testBit_and]
    cases hi:a.testBit i
    · simp [hi]
    · simp [hi,h i hi]

private theorem sub_refl (a : Nat) : subB a a=true := sub_bits.mpr (fun _ h => h)
private theorem sub_trans {a b c : Nat} (h : subB a b=true) (j : subB b c=true) : subB a c=true := sub_bits.mpr (fun i hi => sub_bits.mp j i (sub_bits.mp h i hi))

def minimal (xs : List Nat) : List Nat := xs.filter (fun a => !(xs.any (fun b => (b<a) && subB b a)))

theorem minimal_below {xs : List Nat} {s : Nat} (hs : s∈xs) : ∃ t∈minimal xs, subB t s=true := by
  let ys := xs.filter (fun t => subB t s)
  have hm : s∈ys := List.mem_filter.mpr ⟨hs,sub_refl s⟩
  have hn : ys≠[] := by intro he; simp [he] at hm
  let t := ys.min hn
  have ht : t∈ys := List.min_mem hn
  have ht' := List.mem_filter.mp ht
  refine ⟨t,List.mem_filter.mpr ⟨ht'.1,?_⟩,ht'.2⟩
  rw [Bool.not_eq_true']
  apply Bool.eq_false_iff.mpr
  intro hh
  obtain ⟨u,hu,h⟩ := List.any_eq_true.mp hh
  simp only [Bool.and_eq_true,decide_eq_true_eq] at h
  have hsub : subB u s=true := sub_trans h.2 ht'.2
  have hu' : u∈ys := List.mem_filter.mpr ⟨hu,hsub⟩
  have hle : t≤u := List.min_le_of_mem hu'
  omega

def edgePairs : List (C×C) := [(0,1),(0,2),(0,3),(0,4),(1,2),(1,3),(1,4),(2,3),(2,4),(3,4)]
def edgePair (k : Fin 10) : C×C := edgePairs.get ⟨k.val,by simpa [edgePairs] using k.isLt⟩
private theorem edge_ne (k : Fin 10) : (edgePair k).1≠(edgePair k).2 := by decide +revert

def graph (R : Rel) : G := pack 10 (fun k => (List.finRange 5).any (fun u => R u (edgePair k).1 && R u (edgePair k).2))

theorem graph_bit {R : Rel} {k : Fin 10} : (graph R).testBit k.val=true ↔ ∃ u, R u (edgePair k).1=true ∧ R u (edgePair k).2=true := by
  rw [graph,pack_bit]
  constructor
  · intro h; obtain ⟨u,_,hu⟩ := List.any_eq_true.mp h
    simp only [Bool.and_eq_true] at hu
    exact ⟨u,hu⟩
  · rintro ⟨u,hu,hv⟩; exact List.any_eq_true.mpr ⟨u,List.mem_finRange _,by simp [hu,hv]⟩

-- Interior rules have two observed colors. Keep the actual next color in the rule.
def advance (R : Rel) (f : C → C → C) : Rel := fun b c => (b != c) && (List.finRange 5).any (fun u => R u b && (f u c != b))

theorem advance_iff {R : Rel} {f : C→C→C} {b c : C} : advance R f b c=true ↔ b≠c ∧ ∃ u, R u b=true ∧ f u c≠b := by
  unfold advance
  simp only [Bool.and_eq_true,bne_iff_ne]
  constructor
  · rintro ⟨hbc,h⟩; obtain ⟨u,_,hu⟩ := List.any_eq_true.mp h
    simp only [Bool.and_eq_true,bne_iff_ne] at hu
    exact ⟨hbc,u,hu.1,hu.2⟩
  · rintro ⟨hbc,u,hu,hf⟩; refine ⟨hbc,List.any_eq_true.mpr ⟨u,List.mem_finRange _,?_⟩⟩; simp [hu,hf]

def col (R : Rel) (c : C) : Nat := pack 5 (fun b => R b c)
def validCol (g : G) (c : C) (s : Nat) : Bool :=
  !s.testBit c.val && (List.finRange 10).all (fun k =>
    !(g.testBit k.val && ((edgePair k).1 != c) && ((edgePair k).2 != c) &&
      !s.testBit (edgePair k).1.val && !s.testBit (edgePair k).2.val))
def colOpts (g : G) (c : C) : List Nat := minimal ((List.range 32).filter (validCol g c))

theorem advance_col_valid (R : Rel) (f : C→C→C) (g : G) (hg : subB g (graph R)=true) (c : C) : validCol g c (col (advance R f) c)=true := by
  unfold validCol
  simp only [Bool.and_eq_true]
  constructor
  · simp [col,pack_bit,advance]
  · apply List.all_eq_true.mpr; intro k _
    rw [Bool.not_eq_true']
    apply Bool.eq_false_iff.mpr; intro hh
    simp only [Bool.and_eq_true,bne_iff_ne,Bool.not_eq_true'] at hh
    rcases hh with ⟨⟨⟨⟨hbit,hbc⟩,hdc⟩,hb⟩,hd⟩
    obtain ⟨u,hu,hv⟩ := graph_bit.mp (sub_bits.mp hg k.val hbit)
    have hb' : advance R f (edgePair k).1 c=false := by simpa [col,pack_bit] using hb
    have hd' : advance R f (edgePair k).2 c=false := by simpa [col,pack_bit] using hd
    have h1 : f u c=(edgePair k).1 := by
      apply Classical.byContradiction; intro hn
      have := advance_iff.mpr ⟨hbc,u,hu,hn⟩; simp_all
    have h2 : f u c=(edgePair k).2 := by
      apply Classical.byContradiction; intro hn
      have := advance_iff.mpr ⟨hdc,u,hv,hn⟩; simp_all
    exact edge_ne k (h1.symm.trans h2)

def mkCols (s0 s1 s2 s3 s4 : Nat) (c : C) : Nat := if c=0 then s0 else if c=1 then s1 else if c=2 then s2 else if c=3 then s3 else s4
private theorem fin5cases (c : C) : c=0 ∨ c=1 ∨ c=2 ∨ c=3 ∨ c=4 := by decide +revert
private theorem mkCols_eq (s : C→Nat) : mkCols (s 0) (s 1) (s 2) (s 3) (s 4)=s := by
  funext c; rcases fin5cases c with h|h|h|h|h <;> subst c <;> simp [mkCols]
def relationOfCols (s : C→Nat) : Rel := fun u c => (s c).testBit u.val
def nextGraphs (g : G) : List G :=
  ((colOpts g 0).flatMap fun a => (colOpts g 1).flatMap fun b =>
   (colOpts g 2).flatMap fun c => (colOpts g 3).flatMap fun d =>
   (colOpts g 4).map fun e => graph (relationOfCols (mkCols a b c d e))).eraseDups

def compat (g h : G) : Bool := (g &&& h)==0

theorem compat_iff {g h : G} : compat g h=true ↔ ∀ i, g.testBit i=true → h.testBit i=false := by
  constructor
  · intro he i hi
    have h' : g &&& h=0 := beq_iff_eq.mp he
    have hh := congrArg (fun x : Nat => x.testBit i) h'
    simpa [Nat.testBit_and,hi] using hh
  · intro he; apply beq_iff_eq.mpr; apply Nat.eq_of_testBit_eq
    intro i; simp only [Nat.testBit_and,Nat.zero_testBit]
    cases hi:g.testBit i
    · simp [hi]
    · simp [hi,he i hi]

def K1 (g h : G) : Bool := (nextGraphs g).any (fun t => compat t h)

theorem graph_mono {R S : Rel} (h : ∀ u c, R u c=true → S u c=true) : subB (graph R) (graph S)=true := by
  apply sub_bits.mpr; intro i hi
  have hi' : i<10 := by
    apply Nat.lt_of_not_ge; intro hge
    have hh : graph R < 2^i := Nat.lt_of_lt_of_le (pack_lt _) (Nat.pow_le_pow_right (by decide : 0<2) hge)
    have := Nat.testBit_lt_two_pow hh; simp_all
  let k : Fin 10 := ⟨i,hi'⟩
  obtain ⟨u,hu,hv⟩ := graph_bit.mp (show (graph R).testBit k.val=true from hi)
  exact graph_bit.mpr ⟨u,h _ _ hu,h _ _ hv⟩

theorem K1_sound_of_actual (R S : Rel) (f : C→C→C) (g h : G)
    (hg : subB g (graph R)=true) (hh : subB h (graph S)=true)
    (hc : compat (graph (advance R f)) (graph S)=true) : K1 g h=true := by
  classical
  have hs : ∀ c : C, ∃ t∈colOpts g c, subB t (col (advance R f) c)=true := by
    intro c; apply minimal_below
    exact List.mem_filter.mpr ⟨List.mem_range.mpr (pack_lt _),advance_col_valid R f g hg c⟩
  let s : C→Nat := fun c => Classical.choose (hs c)
  have hsm : ∀ c, s c∈colOpts g c := fun c => (Classical.choose_spec (hs c)).1
  have hss : ∀ c, subB (s c) (col (advance R f) c)=true := fun c => (Classical.choose_spec (hs c)).2
  have hm : graph (relationOfCols s) ∈ nextGraphs g := by
    unfold nextGraphs; apply List.mem_eraseDups.mpr
    apply List.mem_flatMap.mpr; refine ⟨s 0,hsm 0,?_⟩
    apply List.mem_flatMap.mpr; refine ⟨s 1,hsm 1,?_⟩
    apply List.mem_flatMap.mpr; refine ⟨s 2,hsm 2,?_⟩
    apply List.mem_flatMap.mpr; refine ⟨s 3,hsm 3,?_⟩
    apply List.mem_map.mpr; exact ⟨s 4,hsm 4,by rw [mkCols_eq]⟩
  have hmono : subB (graph (relationOfCols s)) (graph (advance R f))=true := by
    apply graph_mono; intro u c hu
    have ht := sub_bits.mp (hss c) u.val hu
    simpa [col,pack_bit] using ht
  apply List.any_eq_true.mpr; refine ⟨_,hm,?_⟩
  apply compat_iff.mpr; intro i hi
  have hf := compat_iff.mp hc i (sub_bits.mp hmono i hi)
  cases hv:h.testBit i
  · rfl
  · have := sub_bits.mp hh i hv; simp_all

-- Literal fixed-center path semantics. The left endpoint is vertex 6.
def leftRel (f : Rule 5) (a : C) : Rel := fun u b => decide (u≠a ∧ u≠b ∧ f 6 u 0≠a ∧ f 5 b a≠u)
def rightRel (f : Rule 5) (c : C) : Rel := fun v d => decide (v≠c ∧ v≠d ∧ f 1 0 v≠c ∧ f 2 c d≠v)
private theorem vertex_cases (i : Vertex) : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 ∨ i=6 := by decide +revert

theorem middle_forced (f : Rule 5) (hw : WinsOn [0] f) (a c u b v d : C)
    (ha : a≠0) (hc : c≠0) (hm : f 0 a c≠0) (hp : leftRel f a u b=true) (hs : rightRel f c v d=true)
    (hbd : b≠d) (h4 : f 4 d u≠b) : f 3 v b=d := by
  simp only [leftRel,decide_eq_true_eq] at hp
  simp only [rightRel,decide_eq_true_eq] at hs
  let w := mkWorld 0 c v d b u a
  have hproper : Proper w := by
    intro i; rcases vertex_cases i with hi|hi|hi|hi|hi|hi|hi <;> subst i <;> simp [w,mkWorld,next]
    · exact Ne.symm hc
    · exact Ne.symm hs.1
    · exact hs.2.1
    · exact Ne.symm hbd
    · exact Ne.symm hp.2.1
    · exact hp.1
    · exact ha
  obtain ⟨i,hi⟩ := hw w hproper (by simp [w,mkWorld])
  rcases vertex_cases i with he|he|he|he|he|he|he <;> subst i <;> simp [w,mkWorld,next,prev] at hi
  · exact False.elim (hm hi)
  · exact False.elim (hs.2.2.1 hi)
  · exact False.elim (hs.2.2.2 hi)
  · exact hi
  · exact False.elim (h4 hi)
  · exact False.elim (hp.2.2.2 hi)
  · exact False.elim (hp.2.2.1 hi)

theorem path_compat (f : Rule 5) (hw : WinsOn [0] f) (a c : C)
    (ha : a≠0) (hc : c≠0) (hm : f 0 a c≠0) :
    compat (graph (advance (leftRel f a) (fun u d => f 4 d u))) (graph (rightRel f c))=true := by
  apply compat_iff.mpr; intro i hi
  have hi' : i<10 := by
    apply Nat.lt_of_not_ge; intro hge
    have hh : graph (advance (leftRel f a) (fun u d => f 4 d u)) < 2^i := Nat.lt_of_lt_of_le (pack_lt _) (Nat.pow_le_pow_right (by decide : 0<2) hge)
    have := Nat.testBit_lt_two_pow hh; simp_all
  let k : Fin 10 := ⟨i,hi'⟩
  cases hs:(graph (rightRel f c)).testBit i
  · rfl
  · obtain ⟨b,hb1,hb2⟩ := graph_bit.mp (show (graph (advance (leftRel f a) (fun u d => f 4 d u))).testBit k.val=true from hi)
    obtain ⟨v,hv1,hv2⟩ := graph_bit.mp (show (graph (rightRel f c)).testBit k.val=true from hs)
    obtain ⟨hbd1,u1,hu1,hf1⟩ := advance_iff.mp hb1
    obtain ⟨hbd2,u2,hu2,hf2⟩ := advance_iff.mp hb2
    have h1 := middle_forced f hw a c u1 b v (edgePair k).1 ha hc hm hu1 hv1 hbd1 hf1
    have h2 := middle_forced f hw a c u2 b v (edgePair k).2 ha hc hm hu2 hv2 hbd2 hf2
    exact False.elim (edge_ne k (h1.symm.trans h2))

-- Domain construction; a single row is shared over all opposite endpoints.
def mkRow (a b c d e : C) (x : C) : C := if x=0 then a else if x=1 then b else if x=2 then c else if x=3 then d else e
private theorem mkRow_eq (r : Row) : mkRow (r 0) (r 1) (r 2) (r 3) (r 4)=r := by
  funext x; rcases fin5cases x with h|h|h|h|h <;> subst x <;> simp [mkRow]
def rowList : List Row := (List.finRange 5).flatMap fun a => (List.finRange 5).flatMap fun b => (List.finRange 5).flatMap fun c => (List.finRange 5).flatMap fun d => (List.finRange 5).map fun e => mkRow a b c d e
def rowLegal (a : C) (r : Row) : Bool := (List.finRange 5).all (fun x => (r x != a) && (r x != x))
def legalRows (a : C) : List Row := rowList.filter (rowLegal a)

theorem row_mem (r : Row) (a : C) (h : ∀ x, r x≠a ∧ r x≠x) : r∈legalRows a := by
  apply List.mem_filter.mpr; constructor
  · unfold rowList
    apply List.mem_flatMap.mpr; refine ⟨r 0,List.mem_finRange _,?_⟩
    apply List.mem_flatMap.mpr; refine ⟨r 1,List.mem_finRange _,?_⟩
    apply List.mem_flatMap.mpr; refine ⟨r 2,List.mem_finRange _,?_⟩
    apply List.mem_flatMap.mpr; refine ⟨r 3,List.mem_finRange _,?_⟩
    apply List.mem_map.mpr; exact ⟨r 4,List.mem_finRange _,mkRow_eq r⟩
  · apply List.all_eq_true.mpr; intro x _; simp [(h x).1,(h x).2]

def initRel (L : Row) (a : C) (F : Row) : Rel := fun u b => decide (u≠a ∧ u≠b ∧ L u≠a ∧ F b≠u)
def domain (L : Row) (a : C) : List G := minimal (((legalRows a).map (fun F => graph (initRel L a F))).eraseDups)

theorem domain_below (L F : Row) (a : C) (hF : ∀ x, F x≠a ∧ F x≠x) : ∃ g∈domain L a, subB g (graph (initRel L a F))=true := by
  apply minimal_below; apply List.mem_eraseDups.mpr; exact List.mem_map.mpr ⟨F,row_mem F a hF,rfl⟩

abbrev Dom := Fin 4 → List G
abbrev Choice := Fin 4 → G
def missed (m : Nat) (a c : Fin 4) : Bool := !m.testBit (4*a.val+c.val)
def GraphChoice (m : Nat) (DL DR : Dom) (g h : Choice) : Prop :=
  (∀ a, g a∈DL a) ∧ (∀ c, h c∈DR c) ∧ (∀ a c, missed m a c=true → K1 (g a) (h c)=true)

def centerMask (f : Rule 5) : Nat := pack 16 (fun k => f 0 (maskA 0 k) (maskB 0 k) == 0)

theorem simultaneous_domains (f : Rule 5) (hl : Legal f) (hw : WinsOn [0] f) :
    ∃ g h : Choice, GraphChoice (centerMask f) (fun a => domain (fun u=>f 6 u 0) (skip 0 a)) (fun c => domain (fun v=>f 1 0 v) (skip 0 c)) g h := by
  classical
  have hL (a : Fin 4) : ∃ g∈domain (fun u=>f 6 u 0) (skip 0 a), subB g (graph (leftRel f (skip 0 a)))=true := by
    apply domain_below (F:=fun b=>f 5 b (skip 0 a)); intro b; exact ⟨(hl 5 b _).2,(hl 5 b _).1⟩
  have hR (c : Fin 4) : ∃ g∈domain (fun v=>f 1 0 v) (skip 0 c), subB g (graph (rightRel f (skip 0 c)))=true := by
    apply domain_below (F:=fun d=>f 2 (skip 0 c) d); intro d; exact hl 2 _ d
  let g : Choice := fun a => Classical.choose (hL a)
  let h : Choice := fun c => Classical.choose (hR c)
  refine ⟨g,h,fun a=>(Classical.choose_spec (hL a)).1,fun c=>(Classical.choose_spec (hR c)).1,?_⟩
  intro a c hm
  let k : Fin 16 := ⟨4*a.val+c.val,by omega⟩
  have hA : maskA 0 k=skip 0 a := by unfold maskA; congr; simp [k] <;> omega
  have hB : maskB 0 k=skip 0 c := by unfold maskB; congr; simp [k] <;> omega
  have hm' : (centerMask f).testBit k.val=false := by simpa [missed,k] using hm
  have hn : f 0 (skip 0 a) (skip 0 c)≠0 := by
    rw [centerMask,pack_bit] at hm'; simpa [hitAt,hA,hB] using hm'
  have hna : skip 0 a≠0 := by simp [skip]
  have hnc : skip 0 c≠0 := by simp [skip]
  exact K1_sound_of_actual _ _ _ _ _ (Classical.choose_spec (hL a)).2 (Classical.choose_spec (hR c)).2 (path_compat f hw _ _ hna hnc hn)

def pruneL (m : Nat) (DL DR : Dom) : Dom := fun a => (DL a).filter (fun g => (List.finRange 4).all (fun c => if missed m a c then (DR c).any (K1 g) else true))
def pruneR (m : Nat) (DL DR : Dom) : Dom := fun c => (DR c).filter (fun h => (List.finRange 4).all (fun a => if missed m a c then (DL a).any (fun g => K1 g h) else true))

theorem prune_preserves {m : Nat} {DL DR : Dom} {g h : Choice} (hc : GraphChoice m DL DR g h) : GraphChoice m (pruneL m DL DR) (pruneR m DL DR) g h := by
  refine ⟨?_,?_,hc.2.2⟩
  · intro a; apply List.mem_filter.mpr; refine ⟨hc.1 a,?_⟩
    apply List.all_eq_true.mpr; intro c _; split
    · rename_i hm; exact List.any_eq_true.mpr ⟨h c,hc.2.1 c,hc.2.2 a c hm⟩
    · rfl
  · intro c; apply List.mem_filter.mpr; refine ⟨hc.2.1 c,?_⟩
    apply List.all_eq_true.mpr; intro a _; split
    · rename_i hm; exact List.any_eq_true.mpr ⟨g a,hc.1 a,hc.2.2 a c hm⟩
    · rfl

def pruneN (m : Nat) : Nat → Dom → Dom → Dom×Dom
  | 0,DL,DR => (DL,DR)
  | n+1,DL,DR => pruneN m n (pruneL m DL DR) (pruneR m DL DR)

theorem pruneN_preserves {m : Nat} (n : Nat) {DL DR : Dom} {g h : Choice} (hc : GraphChoice m DL DR g h) : GraphChoice m (pruneN m n DL DR).1 (pruneN m n DL DR).2 g h := by
  induction n generalizing DL DR with
  | zero => exact hc
  | succ n ih => exact ih (prune_preserves hc)

theorem actual_endpoint_survives (f : Rule 5) (hl : Legal f) (hw : WinsOn [0] f) (n : Nat) :
    let P := pruneN (centerMask f) n (fun a => domain (fun u=>f 6 u 0) (skip 0 a)) (fun c => domain (fun v=>f 1 0 v) (skip 0 c))
    (∀ a, P.1 a≠[]) ∧ (∀ c, P.2 c≠[]) := by
  obtain ⟨g,h,hc⟩ := simultaneous_domains f hl hw
  have hh := pruneN_preserves n hc
  dsimp; constructor
  · intro a he; have hm := hh.1 a; simp [he] at hm
  · intro c he; have hm := hh.2.1 c; simp [he] at hm

#print axioms pack_bit
#print axioms minimal_below
#print axioms advance_col_valid
#print axioms K1_sound_of_actual
#print axioms middle_forced
#print axioms path_compat
#print axioms simultaneous_domains
#print axioms pruneN_preserves
#print axioms actual_endpoint_survives
end C7Endpoint110
