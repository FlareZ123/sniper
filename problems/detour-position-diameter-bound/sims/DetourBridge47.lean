import Std

namespace DetourBridge47

-- A finite undirected graph is represented by its explicit neighbor lists.
-- The path relation is over arbitrary lists, not just generated paths.
def Walk (adj : Nat → List Nat) : List Nat → Prop
  | [] => True
  | [_] => True
  | x :: y :: xs => y ∈ adj x ∧ Walk adj (y :: xs)

def Path (n : Nat) (adj : Nat → List Nat) (p : List Nat) (u v : Nat) : Prop :=
  p.head? = some u ∧ p.getLast? = some v ∧ p.Nodup ∧
  (∀ x ∈ p, x < n) ∧ Walk adj p

-- Decidable path checking is distinct from the abstract path relation.
def walkB (adj : Nat → List Nat) : List Nat → Bool
  | [] => true
  | [_] => true
  | x :: y :: xs => (adj x).contains y && walkB adj (y :: xs)

theorem walkB_iff (adj : Nat → List Nat) (p : List Nat) :
    walkB adj p = true ↔ Walk adj p := by
  induction p with
  | nil => simp [walkB, Walk]
  | cons x xs ih =>
    cases xs with
    | nil => simp [walkB, Walk]
    | cons y ys => simpa [walkB, Walk, List.contains_iff_mem] using
        (and_congr_right (fun _ : y ∈ adj x => ih))

def pathB (n : Nat) (adj : Nat → List Nat) (p : List Nat) (u v : Nat) : Bool :=
  (p.head? == some u) && (p.getLast? == some v) && decide p.Nodup &&
  p.all (fun x => x < n) && walkB adj p

theorem pathB_iff (n : Nat) (adj : Nat → List Nat) (p : List Nat) (u v : Nat) :
    pathB n adj p u v = true ↔ Path n adj p u v := by
  simp [pathB, Path, walkB_iff, List.all_eq_true, and_assoc]

def extend (n : Nat) (adj : Nat → List Nat) : Nat → Nat → List Nat → List (List Nat)
  | 0, u, _ => [[u]]
  | k+1, u, used =>
      [ [u] ] ++ ((adj u).filter fun v => (v < n) && !(u::used).contains v).flatMap
        (fun v => (extend n adj k v (u::used)).map (u :: ·))

-- All suffixes with enough fuel and disjoint from the used prefix are generated.
theorem complete (n : Nat) (adj : Nat → List Nat) (xs : List Nat) :
    ∀ k u used, xs.length ≤ k → (u::xs).Nodup →
    (∀ x ∈ u::xs, x < n) → (∀ x ∈ u::xs, x ∉ used) → Walk adj (u::xs) →
    u::xs ∈ extend n adj k u used := by
  induction xs with
  | nil =>
    intro k u used _ _ _ _ _
    cases k <;> simp [extend]
  | cons v xs ih =>
    intro k u used hl hn hr hb hw
    cases k with
    | zero => simp at hl
    | succ k =>
      have hn' := List.nodup_cons.mp hn
      have hw' : v ∈ adj u ∧ Walk adj (v::xs) := hw
      have hfilter : v ∈ (adj u).filter (fun w => (w < n) && !(u::used).contains w) := by
        apply List.mem_filter.mpr
        refine ⟨hw'.1, ?_⟩
        have vr : v < n := hr v (by simp)
        have vu : v ≠ u := fun h => hn'.1 (h ▸ List.mem_cons_self)
        have vb : v ∉ used := hb v (by simp)
        simp [vr, vu, vb]
      have htail : ∀ x ∈ v::xs, x ∉ u::used := by
        intro x hx hh
        rcases List.mem_cons.mp hh with h|h
        · exact hn'.1 (h ▸ hx)
        · exact hb x (List.mem_cons_of_mem u hx) h
      have hs := ih k v (u::used) (by simpa using hl) hn'.2
        (fun x hx => hr x (List.mem_cons_of_mem u hx)) htail hw'.2
      apply List.mem_append.mpr
      right
      exact List.mem_flatMap.mpr ⟨v,hfilter,List.mem_map.mpr ⟨v::xs,hs,rfl⟩⟩

theorem path_length_le (n : Nat) (adj : Nat → List Nat) {p : List Nat} {u v : Nat}
    (hp : Path n adj p u v) : p.length ≤ n := by
  have sub : p ⊆ List.range n := fun x hx => List.mem_range.mpr (hp.2.2.2.1 x hx)
  simpa using hp.2.2.1.length_le_of_subset sub

def candidates (n : Nat) (adj : Nat → List Nat) (u v : Nat) : List (List Nat) :=
  (extend n adj n u []).filter (fun p => pathB n adj p u v)

theorem candidates_iff (n : Nat) (adj : Nat → List Nat) (p : List Nat) (u v : Nat) :
    p ∈ candidates n adj u v ↔ Path n adj p u v := by
  constructor
  · intro h
    exact (pathB_iff n adj p u v).mp (List.mem_filter.mp h).2
  · intro hp
    apply List.mem_filter.mpr
    refine ⟨?_,(pathB_iff n adj p u v).mpr hp⟩
    have hl := path_length_le n adj hp
    cases p with
    | nil => simp [Path] at hp
    | cons x xs =>
      have hx : x = u := by simpa using hp.1
      subst x
      apply complete n adj xs n u []
      · simp at hl; omega
      · exact hp.2.2.1
      · exact hp.2.2.2.1
      · simp
      · exact hp.2.2.2.2

def Detour (n : Nat) (adj : Nat → List Nat) (p : List Nat) (u v : Nat) : Prop :=
  Path n adj p u v ∧ ∀ q, Path n adj q u v → q.length ≤ p.length

def Position (n : Nat) (adj : Nat → List Nat) (s : List Nat) : Prop :=
  ∀ a ∈ s, ∀ b ∈ s, ∀ c ∈ s, a ≠ b → a ≠ c → b ≠ c →
    ∀ p, Detour n adj p a b → c ∉ p

-- A certificate checks the precise set of longest paths, not one preferred detour.
def boundOK (n : Nat) (adj : Nat → List Nat) (s : List Nat) (a b L : Nat) : Bool :=
  (candidates n adj a b).all (fun p => (p.length ≤ L) &&
      ((p.length < L) || s.all (fun c => c == a || c == b || !p.contains c)))

theorem bound_sound (n : Nat) (adj : Nat → List Nat) (s : List Nat) {a b L : Nat}
    (cert : boundOK n adj s a b L = true) {q : List Nat}
    (hq : Path n adj q a b) (hL : q.length = L) {p : List Nat}
    (hp : Detour n adj p a b) {c : Nat} (hc : c ∈ s) (ha : c ≠ a) (hb : c ≠ b) : c ∉ p := by
  have h := List.all_eq_true.mp cert p ((candidates_iff n adj p a b).mpr hp.1)
  have hge := hp.2 q hq
  rw [hL] at hge
  simp only [Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at h
  have hs := h.2.resolve_left (by omega)
  have hcs := List.all_eq_true.mp hs c hc
  simpa [ha,hb,List.contains_iff_mem] using hcs

-- Each 11-vertex half is a path with chords 0--6 and 2--10.
def half : Nat → List Nat
  | 0 => [1,6]
  | 1 => [0,2]
  | 2 => [1,3,10]
  | 3 => [2,4]
  | 4 => [3,5]
  | 5 => [4,6]
  | 6 => [0,5,7]
  | 7 => [6,8]
  | 8 => [7,9]
  | 9 => [8,10]
  | 10 => [2,9]
  | _ => []

def adj (u : Nat) : List Nat :=
  if u = 0 then 11 :: half 0
  else if u = 11 then 0 :: (half 0).map (·+11)
  else if u < 11 then half u
  else if u < 22 then (half (u-11)).map (·+11)
  else []

def marked : List Nat := [1,5,12,16]

def witness (a b : Nat) : List Nat :=
  if a > b then [] else
  match a,b with
  | 1,5 => [1,0,6,7,8,9,10,2,3,4,5]
  | 1,12 => [1,2,10,9,8,7,6,0,11,17,18,19,20,21,13,12]
  | 1,16 => [1,2,10,9,8,7,6,0,11,17,18,19,20,21,13,14,15,16]
  | 5,12 => [5,4,3,2,10,9,8,7,6,0,11,17,18,19,20,21,13,12]
  | 5,16 => [5,4,3,2,10,9,8,7,6,0,11,17,18,19,20,21,13,14,15,16]
  | 12,16 => [12,11,17,18,19,20,21,13,14,15,16]
  | _,_ => []

def route (a b : Nat) : List Nat := if a ≤ b then witness a b else (witness b a).reverse

def pairs : List (Nat × Nat) := marked.flatMap fun a => (marked.filter (· != a)).map (a, ·)

def allCert : Bool := pairs.all fun (a,b) =>
  pathB 22 adj (route a b) a b && boundOK 22 adj marked a b (route a b).length

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all_cert : allCert = true := by decide

theorem marked_position : Position 22 adj marked := by
  intro a ha b hb c hc hab hac hbc p hp
  have hm : (a,b) ∈ pairs := by
    apply List.mem_flatMap.mpr
    refine ⟨a,ha,List.mem_map.mpr ⟨b,?_,rfl⟩⟩
    simp [hb,Ne.symm hab]
  have h := List.all_eq_true.mp all_cert (a,b) hm
  simp only [Bool.and_eq_true] at h
  exact bound_sound 22 adj marked h.2 ((pathB_iff 22 adj (route a b) a b).mp h.1)
    rfl hp hc (Ne.symm hac) (Ne.symm hbc)

def hamilton : List Nat := (List.range 11).reverse ++ (List.range 11).map (·+11)

theorem hamilton_path : Path 22 adj hamilton 10 21 :=
  (pathB_iff 22 adj hamilton 10 21).mp (by decide)

theorem diameter : ∃ p, Path 22 adj p 10 21 ∧ p.length = 22 ∧
    ∀ q u v, Path 22 adj q u v → q.length ≤ 22 :=
  ⟨hamilton,hamilton_path,rfl,fun _ _ _ h => path_length_le 22 adj h⟩

theorem four_counterexample : ∃ s : List Nat, s.Nodup ∧ s.length = 4 ∧
    (∀ x ∈ s, x < 22) ∧ Position 22 adj s := by
  refine ⟨marked,by decide,rfl,?_,marked_position⟩
  simp [marked]

-- Explicit finite witness that a third vertex belongs to a longest path.
def bad (n : Nat) (adj : Nat → List Nat) (a b c : Nat) : Bool :=
  let ps := candidates n adj a b
  ps.any fun p => p.contains c && ps.all fun q => q.length ≤ p.length

theorem bad_sound (n : Nat) (adj : Nat → List Nat) {a b c : Nat}
    (h : bad n adj a b c = true) : ∃ p, Detour n adj p a b ∧ c ∈ p := by
  unfold bad at h
  obtain ⟨p,hp,h⟩ := List.any_eq_true.mp h
  simp only [Bool.and_eq_true] at h
  refine ⟨p,⟨(candidates_iff n adj p a b).mp hp,?_⟩,List.contains_iff_mem.mp h.1⟩
  intro q hq
  exact of_decide_eq_true (List.all_eq_true.mp h.2 q ((candidates_iff n adj q a b).mpr hq))

def tripleBad (a b c : Nat) : Bool := bad 22 adj a b c || bad 22 adj a c b || bad 22 adj b c a

def halfCert (lo : Nat) : Bool :=
  let vs := (List.range 11).map (·+lo)
  vs.all fun a => vs.all fun b => vs.all fun c =>
    if a < b && b < c then tripleBad a b c else true

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem half_cert0 : halfCert 0 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem half_cert11 : halfCert 11 = true := by decide

theorem half_no_triple {lo a b c : Nat} (h : halfCert lo = true)
    (ha : lo ≤ a ∧ a < lo+11) (hb : lo ≤ b ∧ b < lo+11) (hc : lo ≤ c ∧ c < lo+11)
    (hab : a < b) (hbc : b < c) : tripleBad a b c = true := by
  have mem : ∀ x, lo ≤ x ∧ x < lo+11 → x ∈ (List.range 11).map (·+lo) := by
    intro x hx
    apply List.mem_map.mpr
    exact ⟨x-lo,List.mem_range.mpr (by omega),by omega⟩
  have h1 := List.all_eq_true.mp h a (mem a ha)
  have h2 := List.all_eq_true.mp h1 b (mem b hb)
  have h3 := List.all_eq_true.mp h2 c (mem c hc)
  simpa [hab,hbc] using h3

theorem no_ordered_triple_in_half {lo a b c : Nat} {s : List Nat}
    (h : halfCert lo = true) (hs : Position 22 adj s)
    (ha : a ∈ s) (hb : b ∈ s) (hc : c ∈ s)
    (hra : lo ≤ a ∧ a < lo+11) (hrb : lo ≤ b ∧ b < lo+11) (hrc : lo ≤ c ∧ c < lo+11)
    (hab : a < b) (hbc : b < c) : False := by
  have h1 := half_no_triple h hra hrb hrc hab hbc
  simp only [tripleBad,Bool.or_eq_true] at h1
  rcases h1 with (h1|h1)|h1
  · obtain ⟨p,hp,hc'⟩ := bad_sound 22 adj h1
    exact hs a ha b hb c hc (by omega) (by omega) (by omega) p hp hc'
  · obtain ⟨p,hp,hb'⟩ := bad_sound 22 adj h1
    exact hs a ha c hc b hb (by omega) (by omega) (by omega) p hp hb'
  · obtain ⟨p,hp,ha'⟩ := bad_sound 22 adj h1
    exact hs b hb c hc a ha (by omega) (by omega) (by omega) p hp ha'

-- Any three distinct naturals can be sorted. Avoid a dependency on list sorting
-- by applying the six possible orders directly.
theorem no_triple_in_half {lo a b c : Nat} {s : List Nat}
    (h : halfCert lo = true) (hs : Position 22 adj s)
    (ha : a ∈ s) (hb : b ∈ s) (hc : c ∈ s)
    (hra : lo ≤ a ∧ a < lo+11) (hrb : lo ≤ b ∧ b < lo+11) (hrc : lo ≤ c ∧ c < lo+11)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) : False := by
  by_cases h1 : a < b
  · by_cases h2 : b < c
    · exact no_ordered_triple_in_half h hs ha hb hc hra hrb hrc h1 h2
    · by_cases h3 : a < c
      · exact no_ordered_triple_in_half h hs ha hc hb hra hrc hrb h3 (by omega)
      · exact no_ordered_triple_in_half h hs hc ha hb hrc hra hrb (by omega) h1
  · by_cases h2 : a < c
    · exact no_ordered_triple_in_half h hs hb ha hc hrb hra hrc (by omega) h2
    · by_cases h3 : b < c
      · exact no_ordered_triple_in_half h hs hb hc ha hrb hrc hra h3 (by omega)
      · exact no_ordered_triple_in_half h hs hc hb ha hrc hrb hra (by omega) (by omega)

theorem half_at_most_two {lo : Nat} {s : List Nat} (h : halfCert lo = true)
    (hs : Position 22 adj s) (hn : s.Nodup) :
    (s.filter fun x => lo ≤ x && x < lo+11).length ≤ 2 := by
  let t := s.filter fun x => lo ≤ x && x < lo+11
  have ht : t.Nodup := hn.filter (fun x => lo ≤ x && x < lo+11)
  have hh : ∀ x ∈ t, x ∈ s ∧ lo ≤ x ∧ x < lo+11 := by
    intro x hx
    simpa [t,Bool.and_eq_true,and_assoc] using (List.mem_filter.mp hx)
  change t.length ≤ 2
  cases ht' : t with
  | nil => simp
  | cons a t1 =>
    cases t1 with
    | nil => simp
    | cons b t2 =>
      cases t2 with
      | nil => simp
      | cons c t3 =>
        have hmem : a ∈ t ∧ b ∈ t ∧ c ∈ t := by simp [ht']
        have hnodup : (a::b::c::t3).Nodup := by rw [← ht']; exact ht
        have hab : a ≠ b := fun he => (List.nodup_cons.mp hnodup).1 (by simp [he])
        have hac : a ≠ c := fun he => (List.nodup_cons.mp hnodup).1 (by simp [he])
        have hbc : b ≠ c := fun he => (List.nodup_cons.mp (List.nodup_cons.mp hnodup).2).1 (by simp [he])
        exact False.elim (no_triple_in_half h hs (hh a hmem.1).1 (hh b hmem.2.1).1
          (hh c hmem.2.2).1 (hh a hmem.1).2 (hh b hmem.2.1).2 (hh c hmem.2.2).2 hab hac hbc)

-- Partitioning a vertex list into the two halves proves exact dp=4.
theorem position_upper {s : List Nat} (hs : Position 22 adj s) (hn : s.Nodup)
    (hr : ∀ x ∈ s, x < 22) : s.length ≤ 4 := by
  have h0 := half_at_most_two half_cert0 hs hn
  have h11 := half_at_most_two half_cert11 hs hn
  have hp : ∀ (t : List Nat), (∀ x ∈ t, x < 22) →
      t.length = (t.filter fun x => 0 ≤ x && x < 0+11).length +
        (t.filter fun x => 11 ≤ x && x < 11+11).length := by
    intro t ht
    induction t with
    | nil => simp
    | cons x xs ih =>
      have hx := ht x (by simp)
      have hxs : ∀ y ∈ xs, y < 22 := fun y hy => ht y (by simp [hy])
      have hi := ih hxs
      by_cases h : x < 11
      · simp [h,show ¬ 11 ≤ x by omega,hi]; omega
      · simp [h,show 11 ≤ x by omega,hx,hi]; omega
  have := hp s hr
  omega

-- Independently check the frozen 12-vertex A27 witness with the same generic
-- path equivalence, but a separate graph definition and route table.
def originalAdj (u : Nat) : List Nat :=
  if u = 0 then [1]
  else if u = 1 then 0 :: (half 0).map (·+1)
  else if u < 12 then (half (u-1)).map (·+1)
  else []

def originalS : List Nat := [0,2,6]
def origWitness (a b : Nat) : List Nat :=
  match a,b with
  | 0,2 => [0,1,7,8,9,10,11,3,2]
  | 0,6 => [0,1,7,8,9,10,11,3,4,5,6]
  | 2,6 => [2,1,7,8,9,10,11,3,4,5,6]
  | _,_ => []
def origRoute (a b : Nat) : List Nat := if a ≤ b then origWitness a b else (origWitness b a).reverse

def origPairs : List (Nat × Nat) := originalS.flatMap fun a => (originalS.filter (· != a)).map (a, ·)
def origCert : Bool := origPairs.all fun (a,b) =>
  pathB 12 originalAdj (origRoute a b) a b &&
  boundOK 12 originalAdj originalS a b (origRoute a b).length

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem orig_cert : origCert = true := by decide

theorem original_position : Position 12 originalAdj originalS := by
  intro a ha b hb c hc hab hac hbc p hp
  have hm : (a,b) ∈ origPairs := by
    apply List.mem_flatMap.mpr
    refine ⟨a,ha,List.mem_map.mpr ⟨b,?_,rfl⟩⟩
    simp [hb,Ne.symm hab]
  have h := List.all_eq_true.mp orig_cert (a,b) hm
  simp only [Bool.and_eq_true] at h
  exact bound_sound 12 originalAdj originalS h.2 ((pathB_iff 12 originalAdj (origRoute a b) a b).mp h.1)
    rfl hp hc (Ne.symm hac) (Ne.symm hbc)

theorem original_diameter : ∃ p, Path 12 originalAdj p 0 11 ∧ p.length = 12 ∧
    ∀ q u v, Path 12 originalAdj q u v → q.length ≤ 12 :=
  ⟨List.range 12,(pathB_iff 12 originalAdj (List.range 12) 0 11).mp (by decide),rfl,
    fun _ _ _ h => path_length_le 12 originalAdj h⟩

-- A structural consequence: no adjacent pair can belong to a position set
-- with at least three vertices, assuming the relevant detours exist.
theorem prepend_path {n : Nat} {adj : Nat → List Nat} {p : List Nat} {a b c : Nat}
    (hp : Path n adj p b c) (ha : a < n) (hnot : a ∉ p) (he : b ∈ adj a) :
    Path n adj (a::p) a c := by
  cases p with
  | nil => simp [Path] at hp
  | cons x xs =>
    have hx : x = b := by simpa using hp.1
    subst x
    refine ⟨rfl,?_,List.nodup_cons.mpr ⟨hnot,hp.2.2.1⟩,?_,⟨he,hp.2.2.2.2⟩⟩
    · simpa using hp.2.1
    · intro z hz
      rcases List.mem_cons.mp hz with h|h
      · simpa [h] using ha
      · exact hp.2.2.2.1 z h

theorem independent_triple {n : Nat} {adj : Nat → List Nat} {s : List Nat} {a b c : Nat}
    (hs : Position n adj s) (ha : a ∈ s) (hb : b ∈ s) (hc : c ∈ s)
    (har : a < n) (hbr : b < n) (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (he : b ∈ adj a) (he' : a ∈ adj b)
    (hp : Detour n adj p a c) (hq : Detour n adj q b c) : False := by
  have hpnot := hs a ha c hc b hb hac hab (Ne.symm hbc) p hp
  have hqnot := hs b hb c hc a ha hbc (Ne.symm hab) (Ne.symm hac) q hq
  have h1 := hp.2 (a::q) (prepend_path hq.1 har hqnot he)
  have h2 := hq.2 (b::p) (prepend_path hp.1 hbr hpnot he')
  simp at h1 h2
  omega

-- The literal adjacency functions really define simple undirected graphs on
-- the stated finite vertex sets, including no edges escaping the vertex set.
def graphCheck (n : Nat) (adj : Nat → List Nat) : Bool :=
  (List.range n).all fun u => !(adj u).contains u &&
    (adj u).all (fun v => (v < n) && (adj v).contains u)

theorem graph_check22 : graphCheck 22 adj = true := by decide
theorem graph_check12 : graphCheck 12 originalAdj = true := by decide

theorem graph_simple_undirected (n : Nat) (adj : Nat → List Nat) (h : graphCheck n adj = true)
    {u : Nat} (hu : u < n) : u ∉ adj u ∧ ∀ v ∈ adj u, v < n ∧ u ∈ adj v := by
  have h1 := List.all_eq_true.mp h u (List.mem_range.mpr hu)
  simp only [Bool.and_eq_true, Bool.not_eq_true'] at h1
  refine ⟨?_,?_⟩
  · intro hm
    have ht := List.contains_iff_mem.mpr hm
    rw [ht] at h1
    simp at h1
  · intro v hv
    have h2 := List.all_eq_true.mp h1.2 v hv
    simpa [List.contains_iff_mem] using h2

#print axioms candidates_iff
#print axioms marked_position
#print axioms diameter
#print axioms four_counterexample
#print axioms position_upper
#print axioms original_position
#print axioms original_diameter
#print axioms independent_triple
#print axioms graph_simple_undirected
end DetourBridge47
