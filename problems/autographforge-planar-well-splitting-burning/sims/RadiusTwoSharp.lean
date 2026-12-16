import Std

namespace RadiusTwoSharp

set_option maxHeartbeats 0
set_option maxRecDepth 8192

def vs : List Nat := List.range 18
def adj : List Nat := [132342,131097,8545,215346,43,285,9733,164865,10284,42048,33473,28936,124928,39748,71688,210560,184328,98443]
def edge (u v : Nat) : Bool := adj[u]!.testBit v

def grow (allowed seen : Nat) : Nat :=
  ((vs.foldl (fun acc u => if seen.testBit u then acc ||| adj[u]! else acc) seen) &&& allowed)
def reach (allowed root : Nat) : Nat → Nat
  | 0 => if allowed.testBit root then 2^root else 0
  | k+1 => grow allowed (reach allowed root k)
def size (m : Nat) : Nat := (vs.filter (fun v => m.testBit v)).length

def conn7 (m : Nat) : Bool := size m == 7 && vs.any (fun u => m.testBit u && reach m u 6 == m)

/-- A family of connected seven-sets whose transversal number exceeds six. -/
def family : List Nat := [127,12161,249986,99100,29796,138265,174370,197345,27210,88368,148876,38407,45265,101576,221205,78091,132786,170308,50729,143916,18823,43188,123712,230482,9592,53912,198702,212480,99621,131915,22697,140486,2901,20766,60419,205208,39840,218177,106666,13106,84057,78469,164468,1507,166426,92708,188681,115857,73028,14435,177536,67129,54346,157896,202898,150817,82284,1780,1183,186881,48140,98887,131510,30400,214658,233528,9998,164069,117632,139859,151722,75868,41924,167464,38481,70029,84026,29236,52548,143713,185362,71978,207877,33011,103108,215302,124036,41239,1646,9113,79384,134360,93376,213283,133263,20841,132757,209474,31492,11120,61856,149564,102794,106048,213046,28755,110605,172738,1591,1747,43185,197864,22810,38116,27669,164657,144712,743,99145,120448,173094,132044,33431,161408,213201,82234,137522,4036,44928,1207,99441,112832,68747,41133,18746,99882,200743,11795,88090,34660,10362,132338,131516]

theorem family_conn : family.all conn7 = true := by decide

/-- Recursive disjoint-set cover of all k-subsets of the remaining list. -/
def covered : List Nat → Nat → List Nat → Bool
  | _,0,F => !F.isEmpty
  | [],_+1,_ => true
  | v::xs,k+1,F => covered xs (k+1) F && covered xs k (F.filter (fun m => !m.testBit v))

theorem cover_sound {S xs : List Nat} (h : S.Sublist xs) (F : List Nat)
    (hc : covered xs S.length F = true) : ∃ m ∈ F, ∀ v ∈ S, m.testBit v = false := by
  induction h generalizing F with
  | slnil =>
    cases F with
    | nil => simp [covered] at hc
    | cons m F => exact ⟨m, by simp, by simp⟩
  | @cons S xs v h ih =>
    cases S with
    | nil =>
      cases F with
      | nil => simp [covered] at hc
      | cons m F => exact ⟨m, by simp, by simp⟩
    | cons u S =>
      simp only [List.length_cons, covered, Bool.and_eq_true] at hc
      exact ih F hc.1
  | @cons_cons S xs v h ih =>
    simp only [List.length_cons, covered, Bool.and_eq_true] at hc
    obtain ⟨m, hm, ht⟩ := ih (F.filter fun m => !m.testBit v) hc.2
    have hmem := List.mem_filter.mp hm
    refine ⟨m,hmem.1,?_⟩
    intro u hu
    rcases List.mem_cons.mp hu with rfl | hu
    · simpa using hmem.2
    · exact ht u hu

-- The cover has 18564 exact deletion cases. Chunked proofs are below.
theorem all_covered : covered vs 6 family = true := by decide

#print axioms family_conn
#print axioms cover_sound
#print axioms all_covered


inductive AliveReach (S : List Nat) (r : Nat) : Nat → Prop where
  | start (hr : r∈vs) (ha : r∉S) : AliveReach S r r
  | step {u v : Nat} (hu : AliveReach S r u) (hv : v∈vs) (ha : v∉S)
      (he : edge u v=true) : AliveReach S r v

theorem fold_sound (xs : List Nat) (seen acc v : Nat)
    (h : (xs.foldl (fun acc u => if seen.testBit u then acc ||| adj[u]! else acc) acc).testBit v=true) :
    acc.testBit v=true ∨ ∃ u∈xs, seen.testBit u=true ∧ edge u v=true := by
  induction xs generalizing acc with
  | nil => exact Or.inl h
  | cons u xs ih =>
    simp only [List.foldl_cons] at h
    rcases ih _ h with hh | ⟨w, hw, hs, he⟩
    · by_cases hb : seen.testBit u=true
      · simp only [hb, ite_true, Nat.testBit_or, Bool.or_eq_true] at hh
        rcases hh with ha | he
        · exact Or.inl ha
        · exact Or.inr ⟨u, by simp, hb, he⟩
      · exact Or.inl (by simpa [hb] using hh)
    · exact Or.inr ⟨w, by simp [hw], hs, he⟩

theorem reach_sound (S : List Nat) (allowed root k v : Nat) (hr : root∈vs) (hv : v∈vs)
    (hd : ∀ u∈S, allowed.testBit u=false) (h : (reach allowed root k).testBit v=true) :
    AliveReach S root v := by
  induction k generalizing v with
  | zero =>
    by_cases ha : allowed.testBit root=true
    · simp [reach,ha,Nat.testBit_two_pow] at h
      subst v
      exact .start hr (fun hm => by have := hd root hm; simp_all)
    · simp [reach,ha] at h
  | succ k ih =>
    simp only [reach,grow,Nat.testBit_and,Bool.and_eq_true] at h
    rcases fold_sound _ _ _ _ h.1 with hseen | ⟨u,hu,hu',he⟩
    · exact ih v hv hseen
    · exact .step (ih u hu hu') hv (fun hm => by have := hd v hm; simp_all) he

/-- Semantic residual-half predicate on a sorted list representing a vertex set. -/
def WellSplitting (S : List Nat) : Prop :=
  ∀ r∈vs, r∉S → ∀ T : List Nat, T.Sublist vs →
    (∀ v∈T, AliveReach S r v) → T.length ≤ (vs.length-S.length+1)/2

theorem no_six_wellSplitting {S : List Nat} (hs : S.Sublist vs) (hk : S.length=6) : ¬WellSplitting S := by
  intro h
  have hc : covered vs S.length family=true := by rw [hk]; exact all_covered
  obtain ⟨m,hm,hd⟩ := cover_sound hs family hc
  have hconn := List.all_eq_true.mp family_conn m hm
  simp only [conn7,Bool.and_eq_true,beq_iff_eq,List.any_eq_true] at hconn
  obtain ⟨hsize,root,hr,hroot,hreach⟩ := hconn
  have hnot : root∉S := fun hh => by have := hd root hh; simp_all
  let T := vs.filter (fun v => m.testBit v)
  have hsub : T.Sublist vs := List.filter_sublist
  have hall : ∀ v∈T, AliveReach S root v := by
    intro v hv
    have hb := List.mem_filter.mp hv
    have hbit : (reach m root 6).testBit v=true := by rw [hreach]; exact hb.2
    exact reach_sound S m root 6 v hr hb.1 hd hbit
  have hbound := h root hr hnot T hsub hall
  change size m ≤ (vs.length-S.length+1)/2 at hbound
  rw [hsize,hk] at hbound
  have hv : vs.length=18 := by decide
  omega

def cut : List Nat := [0,1,3,9,10,11,13]
def left : List Nat := [2,4,5,6,8]
def right : List Nat := [7,12,14,15,16,17]

theorem cut_sublist : cut.Sublist vs := by decide
theorem cut_card : cut.length=7 := by decide
theorem literal_partition : vs.all (fun v => cut.contains v || left.contains v || right.contains v)=true := by decide
theorem literal_no_cross : left.all (fun u => right.all (fun v => !edge u v && !edge v u))=true := by decide

theorem survivor_side (v : Nat) (hv : v∈vs) (ha : v∉cut) : v∈left ∨ v∈right := by
  have hh := List.all_eq_true.mp literal_partition v hv
  simp [ha] at hh
  exact hh

theorem reach_left {r v : Nat} (h : AliveReach cut r v) (hr : r∈left) : v∈left := by
  induction h with
  | start => exact hr
  | @step u v hu hv ha he ih =>
    rcases survivor_side v hv ha with hl | hr'
    · exact hl
    · have hcross := List.all_eq_true.mp (List.all_eq_true.mp literal_no_cross u ih) v hr'
      simp [he] at hcross

theorem reach_right {r v : Nat} (h : AliveReach cut r v) (hr : r∈right) : v∈right := by
  induction h with
  | start => exact hr
  | @step u v hu hv ha he ih =>
    rcases survivor_side v hv ha with hl | hr'
    · have hcross := List.all_eq_true.mp (List.all_eq_true.mp literal_no_cross v hl) u ih
      simp [he] at hcross
    · exact hr'

theorem vs_nodup : vs.Nodup := by decide

theorem wellSplitting_cut : WellSplitting cut := by
  intro r hr ha T ht hc
  rcases survivor_side r hr ha with hl | hr'
  · have hh : T.length≤left.length := (ht.nodup vs_nodup).length_le_of_subset
      (fun v hv => reach_left (hc v hv) hl)
    exact Nat.le_trans hh (by decide)
  · have hh : T.length≤right.length := (ht.nodup vs_nodup).length_le_of_subset
      (fun v hv => reach_right (hc v hv) hr')
    exact Nat.le_trans hh (by decide)

def path2 (u v : Nat) : Bool := u==v || edge u v || vs.any (fun w => edge u w && edge w v)
theorem center_reaches : vs.all (path2 17)=true := by decide
theorem no_universal : vs.all (fun u => vs.any (fun v => u != v && !edge u v))=true := by decide
theorem graph_simple : vs.all (fun u => !edge u u && vs.all (fun v => edge u v == edge v u))=true := by decide

#print axioms fold_sound
#print axioms reach_sound
#print axioms no_six_wellSplitting
#print axioms wellSplitting_cut
#print axioms center_reaches
#print axioms no_universal
#print axioms graph_simple

end RadiusTwoSharp
