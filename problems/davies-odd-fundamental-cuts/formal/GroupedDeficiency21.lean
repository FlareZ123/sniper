import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace GroupedDeficiency21

theorem flatMap_sublist (f : Nat → List Nat) {a b : List Nat}
    (h : a.Sublist b) : (a.flatMap f).Sublist (b.flatMap f) := by
  induction h with
  | slnil => exact List.Sublist.slnil
  | cons x h ih =>
    rw [List.flatMap_cons]
    exact ih.trans (List.sublist_append_right _ _)
  | cons_cons x h ih =>
    rw [List.flatMap_cons, List.flatMap_cons]
    exact ih.append_left (f x)

theorem two_options_length (opt : Nat → List Nat) (xs : List Nat)
    (h : ∀ x ∈ xs, (opt x).length = 2) : (xs.flatMap opt).length = 2 * xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rw [List.flatMap_cons, List.length_append, h x (by simp), ih (fun y hy => h y (by simp [hy]))]
    simp
    omega

theorem one_block_length (es : Nat → List Nat) (xs : List Nat)
    (h : ∀ x ∈ xs, (es x).length = 1) : (xs.flatMap es).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rw [List.flatMap_cons, List.length_append, h x (by simp), ih (fun y hy => h y (by simp [hy]))]
    simp
    omega

-- A constrained unused-coordinate block contains exactly one real edge.
-- Options are edge IDs (disjoint), not necessarily different block IDs.
theorem block_peel (opt es : Nat → List Nat) (own : Nat → Nat) (xs : List Nat)
    (hne : xs ≠ []) (hn : (xs.flatMap opt).Nodup)
    (ht : ∀ x ∈ xs, opt x = [] ∨ ((opt x).length = 2 ∧ (es x).length = 1))
    (hown : ∀ x ∈ xs, ∀ e ∈ opt x, e ∈ es (own e)) :
    ∃ x ∈ xs, opt x = [] ∨ ∃ e ∈ opt x, own e ∉ xs := by
  classical
  by_cases h : (∃ x ∈ xs, opt x = [] ∨ ∃ e ∈ opt x, own e ∉ xs)
  · exact h
  exfalso
  have h2 : ∀ x ∈ xs, (opt x).length = 2 ∧ (es x).length = 1 := by
    intro x hx
    rcases ht x hx with h0 | h2
    · exact False.elim (h ⟨x,hx,Or.inl h0⟩)
    · exact h2
  have hsub : xs.flatMap opt ⊆ xs.flatMap es := by
    intro e he
    rcases List.mem_flatMap.mp he with ⟨x,hx,he⟩
    by_cases he' : own e ∈ xs
    · exact List.mem_flatMap.mpr ⟨own e,he',hown x hx e he⟩
    · exact False.elim (h ⟨x,hx,Or.inr ⟨e,he,he'⟩⟩)
  have hle := hn.length_le_of_subset hsub
  rw [two_options_length opt xs (fun x hx => (h2 x hx).1), one_block_length es xs (fun x hx => (h2 x hx).2)] at hle
  have hpos := List.length_pos_iff.mpr hne
  omega

def GoodOrder (opt : Nat → List Nat) (own : Nat → Nat) (xs : List Nat) : Prop :=
  ∀ x ∈ xs, opt x ≠ [] → ∃ y ∈ opt x, own y ∉ xs ∨ xs.idxOf (own y) < xs.idxOf x

theorem ordered_options (opt es : Nat → List Nat) (own : Nat → Nat) (xs : List Nat)
    (nd : xs.Nodup) (hn : (xs.flatMap opt).Nodup)
    (ht : ∀ x ∈ xs, opt x = [] ∨ ((opt x).length = 2 ∧ (es x).length = 1))
    (hown : ∀ x ∈ xs, ∀ e ∈ opt x, e ∈ es (own e)) :
    ∃ ys, ys.Perm xs ∧ GoodOrder opt own ys := by
  classical
  by_cases hempty : xs = []
  · subst xs
    exact ⟨[],List.Perm.refl _,by simp [GoodOrder]⟩
  rcases block_peel opt es own xs hempty hn ht hown with ⟨x,hx,hopt⟩
  let rest := xs.erase x
  have hsub : rest.Sublist xs := List.erase_sublist
  have ndrest : rest.Nodup := nd.sublist hsub
  have hnrest : (rest.flatMap opt).Nodup := hn.sublist (flatMap_sublist opt hsub)
  have htrest : ∀ y ∈ rest, opt y = [] ∨ ((opt y).length = 2 ∧ (es y).length = 1) :=
    fun y hy => ht y (hsub.subset hy)
  have hlen : rest.length < xs.length := by
    dsimp [rest]
    rw [List.length_erase_of_mem hx]
    have hp := List.length_pos_iff.mpr hempty
    omega
  obtain ⟨ys,hperm,hgood⟩ := ordered_options opt es own rest ndrest hnrest htrest (fun x hx e he => hown x (hsub.subset hx) e he)
  have hp : (x :: ys).Perm xs := (hperm.cons x).trans (List.perm_cons_erase hx).symm
  refine ⟨x::ys,hp,?_⟩
  intro z hz hnz
  rcases List.mem_cons.mp hz with heq | hz
  · subst z
    rcases hopt with h0 | ⟨y,hy,hnmem⟩
    · exact False.elim (hnz h0)
    · exact ⟨y,hy,Or.inl (fun h => hnmem (hp.mem_iff.mp h))⟩
  · rcases hgood z hz hnz with ⟨y,hy,hycase⟩
    have hxnot : x ∉ ys := by
      intro h
      have h' := hperm.mem_iff.mp h
      have hxerase : x ∉ xs.erase x := by
        simpa using List.Nodup.not_mem_erase nd
      exact hxerase h'
    have hzx : z ≠ x := fun h => hxnot (h ▸ hz)
    refine ⟨y,hy,?_⟩
    rcases hycase with hyn | hylt
    · by_cases hyx : own y = x
      · right
        rw [hyx]
        simp [List.idxOf_cons, Ne.symm hzx]
      · exact Or.inl (fun h => (List.mem_cons.mp h).elim hyx hyn)
    · have hyx : own y ≠ x := by
        intro h
        rw [h] at hylt
        rw [List.idxOf_eq_length hxnot] at hylt
        have hzlt := List.idxOf_lt_length_of_mem hz
        omega
      right
      simp only [List.idxOf_cons, beq_iff_eq, Ne.symm hyx, Ne.symm hzx, ite_false]
      omega
termination_by xs.length

-- In the complete list all options are real edges, so an earlier option exists.
theorem total_block_order (opt es : Nat → List Nat) (own : Nat → Nat) (xs : List Nat)
    (nd : xs.Nodup) (hn : (xs.flatMap opt).Nodup)
    (ht : ∀ x ∈ xs, opt x = [] ∨ ((opt x).length = 2 ∧ (es x).length = 1))
    (hown : ∀ x ∈ xs, ∀ e ∈ opt x, e ∈ es (own e))
    (closed : ∀ x ∈ xs, ∀ y ∈ opt x, own y ∈ xs) :
    ∃ ys : List Nat, ys.Perm xs ∧ ∀ x ∈ ys, opt x ≠ [] →
      ∃ y ∈ opt x, ys.idxOf (own y) < ys.idxOf x := by
  obtain ⟨ys,hperm,hgood⟩ := ordered_options opt es own xs nd hn ht hown
  refine ⟨ys,hperm,?_⟩
  intro x hx hne
  obtain ⟨y,hy,hh⟩ := hgood x hx hne
  refine ⟨y,hy,?_⟩
  exact hh.resolve_left (fun hn => hn (hperm.mem_iff.mpr (closed x (hperm.mem_iff.mp hx) y hy)))


-- The five BC states with first two coordinates preferred, copied from the
-- literal 20-state width-three checker. Shape order 111,112,121,122,123.
def states : List (List (List Nat)) := [
  [[1],[1],[65,129],[65,16385],[513]],
  [[1],[1],[65,513,16385],[65,129,513],[17025,33345]],
  [[1],[1],[65,513,2049],[65,513,8193],[2565,8721]],
  [[1],[1],[65,129,513],[65,513,16385],[17025,33345]],
  [[1],[1],[65,513,8193],[65,513,2049],[2565,8721,33345]]]
def vecs (m : Nat) : List Nat := (List.range 16).tail.filter (fun i => m.testBit i)
def repeatedOptions (s shape : Nat) : List Nat := states[s]![shape]!
def fullSupport (i : Nat) : Bool := i % 4 != 0 && i / 4 != 0 && (i % 4 ^^^ i / 4) != 0

def repeatedGood (ms : List Nat) : Bool := ms.length >= 2 &&
  ms.all (fun m => (vecs m).length == 1 && (vecs m).all fullSupport) && ms.Nodup

theorem repeated_two_full_lines : states.all (fun s => repeatedGood s[2]! && repeatedGood s[3]!) = true := by decide

-- A repeated BC family contains two distinct line choices. The common
-- nonzero vectors of every D promise number at most one; hence one of the
-- repeated line choices can be kept disjoint from one D promise.
def commonVectors (ms : List Nat) : List Nat :=
  (List.range 16).tail.filter (fun i => ms.all (fun m => m.testBit i))

theorem D_common_at_most_one : states.all (fun s => (commonVectors s[4]!).length <= 1) = true := by decide

-- Any two nonpreferred BC rows sharing two actual coordinates project
-- injectively there (their coordinate xor is zero). The exact joint rank
-- finite test below checks all pairs of BC states, both preferred endpoint
-- orientations at the shared high owner, relative colour permutations,
-- and the fixed third low-slot label. First preferred pair normalized 1,2.
def colors : List Nat := [1,2,3]
def perms : List (List Nat) := [[1,2,3],[1,3,2],[2,1,3],[2,3,1],[3,1,2],[3,2,1]]
def permColor (p : List Nat) (c : Nat) := if c == 0 then 0 else p[c-1]!
def shape (a b c : Nat) : Nat := if a == b then (if b == c then 0 else 1) else
  if a == c then 2 else if b == c then 3 else 4

def canonical : Nat → List Nat
  | 0 => [1,1,1]
  | 1 => [1,1,2]
  | 2 => [1,2,1]
  | 3 => [1,2,2]
  | _ => [1,2,3]

def aligned (a b c : Nat) : List (List Nat) :=
  perms.filter (fun p => (canonical (shape a b c)).map (permColor p) == [a,b,c])
def jointVector (p : List Nat) (h i : Nat) : Nat :=
  let a := i%4; let b := i/4; let c := a^^^b
  4 * permColor p (if h == 0 then a else b) + permColor p c

def jointOptions (s a b c h : Nat) : List (List Nat) :=
  (aligned a b c).flatMap (fun p => states[s]![shape a b c]!.map (fun m => (vecs m).map (jointVector p h)))
def disjointNonzero (a b : List Nat) : Bool :=
  !(a.contains 0) && !(b.contains 0) && a.Nodup && b.Nodup && a.all (fun x => !b.contains x)
def jointGood (a b z h k s t : Nat) : Bool :=
  colors.any (fun u => colors.any (fun v => u != z && v != z && u != v &&
    (jointOptions s 1 2 u h).any (fun A => (jointOptions t a b v k).any (disjointNonzero A))))
def allJointCases : Bool := colors.all (fun a => colors.all (fun b => a == b ||
  colors.all (fun z => [0,1].all (fun h => [0,1].all (fun k =>
  (List.range 5).all (fun s => (List.range 5).all (fun t => jointGood a b z h k s t)))))))

theorem two_BC_joint_rank : allJointCases = true := by decide +kernel

-- Literal 19-port atom: special deficiency and virtual-high deficiency in
-- the same routing, with special and high exceptional ports sharing both
-- their unused group and original high owner (same unused-coordinate block).
def ports : List (List Nat) := [[0,1,2],[0,3,10],[0,3,11],[1,4,12],[1,4,13],[2,3,9],[3,5,10],[3,5,8],
  [5,6,11],[6,7,8],[7,5,13],[6,7,9],[6,7,12],[0,1,13],[1,2,8],[2,4,12],[4,0,10],[0,1,9],[0,1,11]]
def witnesses : List (List (List Nat)) := [
  [[1,2,3],[2,3,2],[3,3,1],[1,3,1],[3,3,1],[3,3,1],[1,2,1],[2,2,1],[1,1,2],[1,1,2],[1,1,2],[1,1,2],[1,1,2],[1,1,3],[1,1,3],[1,1,3],[1,1,3],[1,1,3],[1,1,3]],
  [[1,1,2],[2,3,2],[3,3,1],[2,3,2],[3,3,1],[2,2,1],[1,3,1],[3,3,1],[1,1,2],[1,1,2],[1,1,2],[1,1,2],[1,1,1],[1,1,3],[1,1,3],[1,1,3],[1,1,3],[1,1,3],[1,1,3]],
  [[1,2,1],[2,3,2],[3,3,1],[1,3,1],[3,3,1],[1,1,1],[2,3,3],[3,3,1],[1,1,2],[1,1,2],[1,1,2],[1,1,2],[1,1,2],[1,1,3],[1,1,3],[1,1,3],[1,1,1],[1,1,3],[1,1,3]],
  [[1,2,2],[2,3,2],[3,3,1],[1,3,1],[3,3,1],[2,2,1],[1,3,1],[3,3,1],[1,1,2],[1,1,2],[1,1,2],[1,1,2],[1,1,2],[1,1,3],[1,1,3],[1,1,3],[1,1,3],[1,1,3],[1,1,3]]]
def groups := List.range 14
def real := (List.range 19).tail
def pref (i : Nat) : List Nat := ports[i]!.take 2
def order : List Nat := [7,9,14,5,11,17,6,1,16,2,8,18,3,12,15,4,10,13]
def unused (i : Nat) : Nat := ports[i]![2]!
def sel3 : List Nat := (order.filter (fun i => (pref i).contains 3)).take 3

theorem literal_mult : groups.map (fun g => ports.countP (fun p => p.contains g)) = [7,7,4,5,4,4,4,4,3,3,3,3,3,3] := by decide
theorem literal_all_high : real.all (fun i => (pref i).all (· < 8) && unused i >= 8) = true := by decide
theorem literal_grouped_order : order.Nodup ∧ order.length = 18 ∧ real.all (fun i => order.contains i) = true ∧
    (order.map unused) = [8,8,8,9,9,9,10,10,10,11,11,11,12,12,12,13,13,13] ∧ sel3 = [7,5,6] := by decide

def endpoint (i g : Nat) : Nat :=
  if (g == 0 && [1,2].contains i) || (g == 1 && [3,4].contains i) then 100
  else if g == 3 && sel3.contains i then 103 else g
def ends (i : Nat) : List Nat := if i == 19 then [100,2] else (pref i).map (endpoint i)
def specialLoops : List (List Nat × List Nat) := [([1,2],[100,3,100]),([3,4],[100,4,100])]
def highLoop : List Nat × List Nat := ([6,7],[103,5,103])
def path : List Nat × List Nat := ([19,5],[100,2,103])
def cycles : List (List Nat × List Nat) := [([8,9,10],[5,6,7,5]),([11,12],[6,7,6]),([13,14,15,16],[0,1,2,4,0]),([17,18],[0,1,0])]
def routeValid (r : List Nat × List Nat) : Bool :=
  let es := r.1; let vs := r.2
  vs.length == es.length+1 && (es.zip (vs.zip vs.tail)).all (fun (e,a,b) => ends e == [a,b] || ends e == [b,a])
def routes := specialLoops ++ [highLoop,path] ++ cycles

theorem literal_route_cover : routes.all routeValid = true ∧ (routes.flatMap Prod.fst).Nodup ∧
    (routes.flatMap Prod.fst).length = 19 ∧ (List.range 20).tail.all (fun i => (routes.flatMap Prod.fst).contains i) = true := by decide

def degree (g : Nat) : Nat := (List.range 20).tail.countP (fun i => (ends i).contains g)
def boundary (vs : List Nat) : Nat := (List.range 20).tail.countP (fun i => vs.contains (ends i)[0]! != vs.contains (ends i)[1]!)
theorem literal_cut_deficiency : degree 100 = 5 ∧ degree 103 = 3 ∧ boundary [103,5,6,7] = 1 := by decide

theorem literal_same_block : unused 1 = unused 6 ∧ unused 1 = 10 ∧ sel3.contains 6 = true ∧ sel3.contains 1 = false ∧
    order.idxOf 6 < order.idxOf 1 ∧ (pref 1).contains 3 = true ∧ (pref 6).contains 3 = true := by decide

-- The literal actual labels and three genuine nonpreferred BCs.
def coords (w : List (List Nat)) (g : Nat) : List Nat :=
  (ports.zip w).flatMap (fun (p,l) => (p.zip l).filterMap fun (h,x) => if h == g then some x else none)
def balanced (w : List (List Nat)) : Bool := groups.all (fun g => (coords w g).foldl Nat.xor 0 == 0)
def valid (w : List (List Nat)) : Bool := w.length == ports.length &&
  w.all (fun p => p.length == 3 && p.all (fun x => 0 < x && x < 4)) && balanced w
def exceptions (w : List (List Nat)) : List Nat := real.filter (fun i => w[i]![0]! != w[i]![1]!)
def repeatUnused (w : List (List Nat)) (i : Nat) : Bool := (w[i]!.take 2).contains w[i]![2]!

theorem literal_witnesses : witnesses.all valid = true := by decide
theorem literal_shapes : witnesses.map (·.head!) = [[1,2,3],[1,1,2],[1,2,1],[1,2,2]] := by decide
theorem literal_exceptions : witnesses.map exceptions = [[1,3,6],[1,3,6],[1,3,6],[1,3,6]] := by decide
theorem literal_repeated_collision : witnesses.all (fun w => [1,3,6].all (repeatUnused w) && w[1]![2]! != w[6]![2]!) = true := by decide

def gmask (g : Nat) : Nat := (List.range ports.length).foldl (fun m i => if ports[i]!.contains g then m ||| (1 <<< i) else m) 0
def subsetsAtMost3 : List (List Nat) := [[]] ++ groups.map (fun x => [x]) ++
  (groups.flatMap fun x => (groups.filter (· > x)).map fun y => [x,y]) ++
  (groups.flatMap fun x => (groups.filter (· > x)).flatMap fun y => (groups.filter (· > y)).map fun z => [x,y,z])
def grow (ms : List Nat) (m : Nat) : Nat := ms.foldl (fun v e => if v &&& e != 0 then v ||| e else v) m
def growFix (ms : List Nat) : Nat → Nat → Nat
  | 0,m => m
  | k+1,m => let n := grow ms m; if n == m then m else growFix ms k n
def reachable (ms : List Nat) (start : Nat) : Nat := growFix ms ports.length (1 <<< start)
def bitcount (m : Nat) : Nat := (List.range ports.length).countP (fun i => m.testBit i)

def goodDeletion (ds : List Nat) : Bool :=
  let ms := (groups.filter (fun g => !ds.contains g)).map gmask
  bitcount (reachable ms 0) >= 18 || bitcount (reachable ms 1) >= 18

theorem literal_deletion_count : subsetsAtMost3.length = 470 := by decide
theorem literal_deletion_connectivity : subsetsAtMost3.all goodDeletion = true := by decide +kernel

#print axioms block_peel
#print axioms ordered_options
#print axioms total_block_order
#print axioms repeated_two_full_lines
#print axioms D_common_at_most_one
#print axioms two_BC_joint_rank
#print axioms literal_mult
#print axioms literal_all_high
#print axioms literal_grouped_order
#print axioms literal_route_cover
#print axioms literal_cut_deficiency
#print axioms literal_same_block
#print axioms literal_witnesses
#print axioms literal_shapes
#print axioms literal_exceptions
#print axioms literal_repeated_collision
#print axioms literal_deletion_count
#print axioms literal_deletion_connectivity

end GroupedDeficiency21
