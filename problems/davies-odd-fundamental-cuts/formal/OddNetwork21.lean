import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace OddNetwork21

-- A finite family of disjoint two-element option lists admits an ordering
-- in which each constrained element has an earlier option (or an option outside).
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

theorem peel_step (opt : Nat → List Nat) (xs : List Nat)
    (hne : xs ≠ []) (hn : (xs.flatMap opt).Nodup)
    (ht : ∀ x ∈ xs, opt x = [] ∨ (opt x).length = 2) :
    ∃ x ∈ xs, opt x = [] ∨ ∃ y ∈ opt x, y ∉ xs := by
  classical
  by_cases h : (∃ x ∈ xs, opt x = [] ∨ ∃ y ∈ opt x, y ∉ xs)
  · exact h
  exfalso
  have h2 : ∀ x ∈ xs, (opt x).length = 2 := by
    intro x hx
    rcases ht x hx with h0 | h2
    · exact False.elim (h ⟨x,hx,Or.inl h0⟩)
    · exact h2
  have hsub : xs.flatMap opt ⊆ xs := by
    intro y hy
    rcases List.mem_flatMap.mp hy with ⟨x,hx,hy⟩
    by_cases hy' : y ∈ xs
    · exact hy'
    · exact False.elim (h ⟨x,hx,Or.inr ⟨y,hy,hy'⟩⟩)
  have hle := hn.length_le_of_subset hsub
  rw [two_options_length opt xs h2] at hle
  have hpos := List.length_pos_iff.mpr hne
  omega

def GoodOrder (opt : Nat → List Nat) (xs : List Nat) : Prop :=
  ∀ x ∈ xs, opt x ≠ [] → ∃ y ∈ opt x, y ∉ xs ∨ xs.idxOf y < xs.idxOf x

theorem ordered_options (opt : Nat → List Nat) (xs : List Nat)
    (nd : xs.Nodup) (hn : (xs.flatMap opt).Nodup)
    (ht : ∀ x ∈ xs, opt x = [] ∨ (opt x).length = 2) :
    ∃ ys, ys.Perm xs ∧ GoodOrder opt ys := by
  classical
  by_cases hempty : xs = []
  · subst xs
    exact ⟨[],List.Perm.refl _,by simp [GoodOrder]⟩
  rcases peel_step opt xs hempty hn ht with ⟨x,hx,hopt⟩
  let rest := xs.erase x
  have hsub : rest.Sublist xs := List.erase_sublist
  have ndrest : rest.Nodup := nd.sublist hsub
  have hnrest : (rest.flatMap opt).Nodup := hn.sublist (flatMap_sublist opt hsub)
  have htrest : ∀ y ∈ rest, opt y = [] ∨ (opt y).length = 2 :=
    fun y hy => ht y (hsub.subset hy)
  have hlen : rest.length < xs.length := by
    dsimp [rest]
    rw [List.length_erase_of_mem hx]
    have hp := List.length_pos_iff.mpr hempty
    omega
  obtain ⟨ys,hperm,hgood⟩ := ordered_options opt rest ndrest hnrest htrest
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
    · by_cases hyx : y = x
      · subst y
        right
        simp [List.idxOf_cons, Ne.symm hzx]
      · exact Or.inl (fun h => (List.mem_cons.mp h).elim hyx hyn)
    · have hyx : y ≠ x := by
        intro h
        subst y
        rw [List.idxOf_eq_length hxnot] at hylt
        have hzlt := List.idxOf_lt_length_of_mem hz
        omega
      right
      simp only [List.idxOf_cons, beq_iff_eq, Ne.symm hyx, Ne.symm hzx, ite_false]
      omega
termination_by xs.length

-- In the complete list all options are real edges, so an earlier option exists.
theorem total_preference_order (opt : Nat → List Nat) (xs : List Nat)
    (nd : xs.Nodup) (hn : (xs.flatMap opt).Nodup)
    (ht : ∀ x ∈ xs, opt x = [] ∨ (opt x).length = 2)
    (closed : ∀ x ∈ xs, ∀ y ∈ opt x, y ∈ xs) :
    ∃ ys : List Nat, ys.Perm xs ∧ ∀ x ∈ ys, opt x ≠ [] →
      ∃ y ∈ opt x, ys.idxOf y < ys.idxOf x := by
  obtain ⟨ys,hperm,hgood⟩ := ordered_options opt xs nd hn ht
  refine ⟨ys,hperm,?_⟩
  intro x hx hne
  obtain ⟨y,hy,hh⟩ := hgood x hx hne
  refine ⟨y,hy,?_⟩
  exact hh.resolve_left (fun hn => hn (hperm.mem_iff.mpr (closed x (hperm.mem_iff.mp hx) y hy)))

-- Four possible dependency arcs in the original coordinates.
-- hh: chosen at source high, unchosen at target high.
-- hl: high edge unused at a low loop target, whose chosen edge is earlier.
-- lh: low-loop selected edge unchosen at its odd high partner.
-- ll: chosen low-loop edge unused at the other low loop, which chooses earlier.
inductive Arc : Nat → Nat → Prop where
  | hh {source target edge : Nat} : edge ≤ source → target < edge → Arc source target
  | hl {source target edge : Nat} : edge ≤ source → target < edge → Arc source target
  | lh {source target : Nat} : target < source → Arc source target
  | ll {source target : Nat} : target < source → Arc source target

theorem arc_decreases {a b : Nat} (h : Arc a b) : b < a := by
  cases h <;> omega

-- A nonempty closed directed walk cannot follow the strictly decreasing weights.
inductive Walk : Nat → Nat → Prop where
  | single {a b : Nat} : Arc a b → Walk a b
  | extend {a b c : Nat} : Walk a b → Arc b c → Walk a c

theorem walk_decreases {a b : Nat} (h : Walk a b) : b < a := by
  induction h with
  | single h => exact arc_decreases h
  | extend h h' ih => exact Nat.lt_trans (arc_decreases h') ih

theorem no_dependency_cycle (a : Nat) : ¬Walk a a := fun h => Nat.lt_irrefl _ (walk_decreases h)


abbrev Label := BitVec 2
abbrev Row := Nat → Label

def sx : List Label → Label
  | [] => 0
  | a::xs => a ^^^ sx xs

theorem sx_zero (xs : List Label) (h : ∀ a ∈ xs, a = 0) : sx xs = 0 := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    rw [sx, h a (by simp), ih (fun b hb => h b (by simp [hb]))]
    decide

theorem sx_perm {xs ys : List Label} (h : xs.Perm ys) : sx xs = sx ys := by
  induction h with
  | nil => rfl
  | cons a h ih => simp [sx, ih]
  | swap a b xs =>
    simp only [sx]
    rw [← BitVec.xor_assoc, BitVec.xor_comm b a, BitVec.xor_assoc]
  | trans h₁ h₂ ih₁ ih₂ => exact ih₁.trans ih₂

theorem choose_max_active (xs : List Nat) (w : Nat → Nat) (active : Nat → Prop)
    (h : ∃ x ∈ xs, active x) :
    ∃ a ∈ xs, active a ∧ ∀ b ∈ xs, active b → w b ≤ w a := by
  classical
  induction xs with
  | nil => simp at h
  | cons x xs ih =>
    by_cases htail : ∃ y ∈ xs, active y
    · obtain ⟨a,ha,haact,hamax⟩ := ih htail
      by_cases hx : active x ∧ w a ≤ w x
      · refine ⟨x,by simp,hx.1,?_⟩
        intro b hb hba
        rcases List.mem_cons.mp hb with rfl | hb
        · exact Nat.le_refl _
        · exact Nat.le_trans (hamax b hb hba) hx.2
      · refine ⟨a,by simp [ha],haact,?_⟩
        intro b hb hba
        rcases List.mem_cons.mp hb with rfl | hb
        · have hh : ¬w a ≤ w b := fun hle => hx ⟨hba,hle⟩
          omega
        · exact hamax b hb hba
    · obtain ⟨y,hy,hya⟩ := h
      have hx : active x := by
        rcases List.mem_cons.mp hy with rfl | hy
        · exact hya
        · exact False.elim (htail ⟨y,hy,hya⟩)
      refine ⟨x,by simp,hx,?_⟩
      intro b hb hba
      rcases List.mem_cons.mp hb with rfl | hb
      · exact Nat.le_refl _
      · exact False.elim (htail ⟨b,hb,hba⟩)

-- Each owner is an actual nonparent coordinate, not a detached slot.
-- Any cross-support points to strictly smaller weight; a relation on
-- parent coordinates therefore has no nonzero summand.
theorem weighted_rank_elimination (xs : List Nat) (v : Nat → Row) (w : Nat → Nat)
    (nd : xs.Nodup)
    (hinj : ∀ a ∈ xs, v a a = 0 → ∀ g, v a g = 0)
    (hdep : ∀ a ∈ xs, ∀ b ∈ xs, a ≠ b → v a b ≠ 0 → w b < w a)
    (hrel : ∀ a ∈ xs, sx (xs.map fun b => v b a) = 0) :
    ∀ a ∈ xs, ∀ g, v a g = 0 := by
  classical
  intro a ha g
  by_cases hv : v a a = 0
  · exact hinj a ha hv g
  · obtain ⟨m,hm,hmact,hmmax⟩ := choose_max_active xs w (fun x => v x x ≠ 0) ⟨a,ha,hv⟩
    have hz : ∀ b ∈ xs.erase m, v b m = 0 := by
      intro b hb
      have hbxs := List.mem_of_mem_erase hb
      have hbm : b ≠ m := by
        intro h
        subst b
        exact nd.not_mem_erase hb
      by_cases hval : v b m = 0
      · exact hval
      · have hbact : v b b ≠ 0 := fun h => hval (hinj b hbxs h m)
        have hle := hmmax b hbxs hbact
        have hlt := hdep b hbxs m hm hbm hval
        omega
    have htail : sx ((xs.erase m).map fun b => v b m) = 0 := by
      apply sx_zero
      intro z hzmem
      obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hzmem
      exact hz b hb
    have hsum : sx (v m m :: (xs.erase m).map fun b => v b m) = 0 := by
      change sx ((m :: xs.erase m).map fun b => v b m) = 0
      rw [← sx_perm ((List.perm_cons_erase hm).map (fun b => v b m))]
      exact hrel m hm
    rw [sx,htail] at hsum
    exact False.elim (hmact (by simpa using hsum))


-- Literal 22-port example with a high preference triangle, a virtual high
-- loop, and a deficient low loop touching an odd high original coordinate.
def ports : List (List Nat) := [[0, 1, 2], [0, 11, 13], [0, 7, 11], [0, 17, 9], [1, 15, 9], [1, 17, 8], [1, 7, 12], [2, 16, 6], [2, 16, 7], [2, 8, 10], [3, 4, 14], [4, 5, 15], [5, 3, 13], [3, 12, 10], [3, 6, 8], [3, 6, 9], [4, 16, 14], [4, 18, 13], [4, 12, 14], [5, 17, 18], [5, 10, 15], [5, 18, 11]]
def witnesses : List (List (List Nat)) := [
  [[1, 2, 3], [1, 1, 1], [2, 2, 2], [2, 2, 1], [2, 2, 2], [3, 3, 2], [3, 3, 2], [3, 3, 1], [1, 1, 1], [1, 1, 1], [2, 2, 1], [2, 2, 1], [2, 3, 2], [1, 1, 2], [2, 2, 3], [2, 3, 3], [2, 2, 2], [1, 1, 3], [3, 3, 3], [1, 1, 3], [3, 3, 3], [2, 2, 3]],
  [[1, 1, 2], [1, 1, 1], [2, 2, 2], [2, 2, 1], [1, 1, 2], [3, 3, 2], [3, 3, 3], [2, 2, 1], [1, 1, 1], [1, 1, 1], [2, 2, 1], [2, 2, 2], [2, 3, 2], [1, 1, 2], [2, 2, 3], [2, 3, 3], [3, 3, 2], [1, 1, 3], [2, 2, 3], [1, 1, 3], [3, 3, 3], [2, 2, 3]],
  [[1, 2, 1], [1, 1, 1], [2, 2, 2], [2, 2, 1], [2, 2, 2], [3, 3, 1], [3, 3, 3], [1, 1, 1], [2, 2, 1], [2, 2, 1], [2, 2, 1], [2, 2, 1], [2, 3, 2], [1, 1, 2], [2, 2, 3], [2, 3, 3], [3, 3, 2], [1, 1, 3], [2, 2, 3], [1, 1, 3], [3, 3, 3], [2, 2, 3]],
  [[1, 2, 2], [1, 1, 1], [2, 2, 2], [2, 2, 1], [2, 2, 2], [3, 3, 2], [3, 3, 3], [2, 2, 1], [1, 1, 1], [1, 1, 1], [2, 2, 1], [2, 2, 1], [2, 3, 2], [1, 1, 2], [2, 2, 3], [2, 3, 3], [3, 3, 2], [1, 1, 3], [2, 2, 3], [1, 1, 3], [3, 3, 3], [2, 2, 3]]]

def groups := List.range 19
def real := (List.range 22).tail
def order : List Nat := [16,3,18,13,21,1,17,19,2,10,9,8,6,20,5,11,12,15,14,4,7]
def pref (i : Nat) : List Nat := ports[i]!.take 2
def selected (h : Nat) : List Nat := (order.filter (fun i => (pref i).contains h)).take 3
def options (i : Nat) : List Nat :=
  let y := ports[i]![2]!
  let ps := real.filter (fun j => (pref j).contains y)
  if ps.length == 2 then ps else []

theorem literal_mult : groups.map (fun g => ports.countP (fun p => p.contains g)) =
    [4,4,4,5,5,5,3,3,3,3,3,3,3,3,3,3,3,3,3] := by decide

theorem literal_order : order.length = 21 ∧ order.Nodup ∧
    real.all (fun e => order.contains e) = true ∧
    order.all (fun e => (options e).isEmpty || (options e).any (fun f => order.idxOf f < order.idxOf e)) = true := by decide

theorem literal_detachment : [3,4,5].map selected = [[13,10,12],[16,18,17],[21,19,20]] := by decide

def endpoint (i g : Nat) : Nat :=
  if [3,4,5].contains g && (selected g).contains i then g+100 else g

def ends (i : Nat) : List Nat :=
  if i >= 22 then [100,i-22] else (pref i).map (endpoint i)

def terminal (g : Nat) : Bool := g >= 6
abbrev Route := List Nat × List Nat
-- Distinct-terminal paths use all three s slots. The remaining two routes are
-- the virtual-3 and true-6 terminal excursions, respectively.
def paths : List Route := [([22,1],[100,0,11]),([23,4],[100,1,15]),([24,7],[100,2,16]),
  ([2,3],[7,0,17]),([5,6],[17,1,7]),([8,9],[16,2,8]),
  ([13],[103,12]),([16],[104,16]),([17],[104,18]),([18],[104,12]),
  ([19],[105,17]),([20],[105,10]),([21],[105,18])]
def loops : List Route := [([10,11,12],[103,4,5,103]),([14,15],[6,3,6])]
def routeValid (r : Route) : Bool :=
  let es := r.1; let vs := r.2
  vs.length == es.length+1 && terminal vs.head! && terminal vs.getLast! &&
  vs.tail.dropLast.all (fun g => !terminal g) &&
  (es.zip (vs.zip vs.tail)).all (fun (e,a,b) => ends e == [a,b] || ends e == [b,a])

theorem literal_route_cover : (paths++loops).all routeValid = true ∧
    paths.all (fun r => r.2.head! != r.2.getLast!) = true ∧
    loops.all (fun r => r.2.head! == r.2.getLast!) = true ∧
    ((paths++loops).flatMap Prod.fst).Nodup ∧
    ((List.range 25).tail).all (fun i => ((paths++loops).flatMap Prod.fst).contains i) = true ∧
    ((paths++loops).flatMap Prod.fst).length = 24 := by decide

def degree (g : Nat) : Nat := ((List.range 25).tail).countP (fun i => (ends i).contains g)
def boundary (vs : List Nat) : Nat := ((List.range 25).tail).countP (fun i =>
  vs.contains (ends i)[0]! != vs.contains (ends i)[1]!)

theorem literal_saturation_and_deficiency : degree 100 = 3 ∧
    (paths.countP (fun r => r.2.contains 100)) = 3 ∧
    degree 103 = 3 ∧ boundary [103,4,5] = 1 ∧
    degree 6 = 2 ∧ boundary [6,3] = 0 := by decide

-- All four exact parent shapes and the two genuine nonpreferred BC rows.
def coords (w : List (List Nat)) (g : Nat) : List Nat :=
  (ports.zip w).flatMap (fun (p,l) => (p.zip l).filterMap fun (h,x) => if h == g then some x else none)
def balanced (w : List (List Nat)) : Bool := groups.all (fun g => (coords w g).foldl Nat.xor 0 == 0)
def valid (w : List (List Nat)) : Bool := w.length == ports.length &&
  w.all (fun p => p.length == 3 && p.all (fun x => 0 < x && x < 4)) && balanced w
def exceptions (w : List (List Nat)) : List Nat := (List.range w.length).filter fun i =>
  i != 0 && w[i]![0]! != w[i]![1]!

theorem literal_witnesses : witnesses.all valid = true := by decide
theorem literal_shapes : witnesses.map (·.head!) = [[1,2,3],[1,1,2],[1,2,1],[1,2,2]] := by decide
theorem literal_exceptions : witnesses.map exceptions = [[12,15],[12,15],[12,15],[12,15]] := by decide
-- Exception 15 is owned by true low 6 and can touch high owner 3. Exception
-- 12 is owned by odd high 3 but misses 6. The chosen order decreases 17>16.
theorem literal_owner_order : ports[12]! = [5,3,13] ∧ ports[15]! = [3,6,9] ∧
    order.idxOf 12 < order.idxOf 15 ∧ !(ports[12]!.contains 6) = true := by decide

-- Irreducibility by deletion of any at most three group identifiers.
def gmask (g : Nat) : Nat := (List.range ports.length).foldl (fun m i =>
  if ports[i]!.contains g then m ||| (1 <<< i) else m) 0
def subsetsAtMost3 : List (List Nat) := [[]] ++ groups.map (fun x => [x]) ++
  (groups.flatMap fun x => (groups.filter (· > x)).map fun y => [x,y]) ++
  (groups.flatMap fun x => (groups.filter (· > x)).flatMap fun y => (groups.filter (· > y)).map fun z => [x,y,z])
def grow (ms : List Nat) (m : Nat) : Nat := ms.foldl (fun v e => if v &&& e != 0 then v ||| e else v) m
def growFix (ms : List Nat) : Nat → Nat → Nat
  | 0,m => m
  | k+1,m => let n := grow ms m; if n == m then m else growFix ms k n
def reachable (ms : List Nat) (start : Nat) : Nat := growFix ms ports.length (1 <<< start)
def bitcount (m : Nat) : Nat := (List.range ports.length).countP (fun i => m.testBit i)
def masks : List Nat := [15, 113, 897, 62464, 461824, 3676160, 49280, 324, 16928, 32792, 1057280, 2097158, 270400, 135170, 328704, 1050640, 65920, 524328, 2752512]
theorem literal_masks : groups.map gmask = masks := by decide
def goodDeletion (ds : List Nat) : Bool :=
  let ms := (groups.zip masks).filterMap (fun (g,m) => if ds.contains g then none else some m)
  bitcount (reachable ms 0) >= 21 || bitcount (reachable ms 1) >= 21

theorem literal_deletion_count : subsetsAtMost3.length = 1160 := by decide
theorem literal_deletion_connectivity : subsetsAtMost3.all goodDeletion = true := by decide +kernel

#print axioms flatMap_sublist
#print axioms two_options_length
#print axioms peel_step
#print axioms ordered_options
#print axioms total_preference_order
#print axioms arc_decreases
#print axioms walk_decreases
#print axioms no_dependency_cycle
#print axioms sx_perm
#print axioms choose_max_active
#print axioms weighted_rank_elimination
#print axioms literal_mult
#print axioms literal_order
#print axioms literal_detachment
#print axioms literal_route_cover
#print axioms literal_saturation_and_deficiency
#print axioms literal_witnesses
#print axioms literal_shapes
#print axioms literal_exceptions
#print axioms literal_owner_order
#print axioms literal_masks
#print axioms literal_deletion_count
#print axioms literal_deletion_connectivity

end OddNetwork21
