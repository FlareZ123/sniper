import PSDWellSplit13

/- Explicit 142-vertex planar cubic cylindrical graph. Its separator lower
   bound is universal over all deletion predicates of cardinality <= 5, not a
   finite deletion census. The graph's embedding is established in the prose.
   Reproduce with the three-file compilation commands in the dossier. -/
namespace CubicCylinder13
open PSDWellSplit13
noncomputable section
open Classical

-- Disjoint families: every hit set consumes at least one deleted vertex.
def family (F : ι → Pred (Fin n)) (L : List ι) : Pred (Fin n) :=
  fun v => ∃ i ∈ L, F i v

def PairDisj (F : ι → Pred (Fin n)) : Prop :=
  ∀ i j, i ≠ j → Disj (F i) (F j)

theorem family_nil (F : ι → Pred (Fin n)) : card (family F []) = 0 := by
  apply card_empty
  simp [family]

theorem family_cons (F : ι → Pred (Fin n)) (i : ι) (L : List ι) :
    ∀ v, family F (i :: L) v ↔ PSDWellSplit13.Union (F i) (family F L) v := by
  intro v
  simp only [family, PSDWellSplit13.Union, List.mem_cons]
  constructor
  · rintro ⟨j, h, hj⟩
    rcases h with e | h
    · subst j; exact Or.inl hj
    · exact Or.inr ⟨j, h, hj⟩
  · rintro (h | ⟨j, hj, h⟩)
    · exact ⟨i, Or.inl rfl, h⟩
    · exact ⟨j, Or.inr hj, h⟩

theorem family_card (F : ι → Pred (Fin n)) (hd : PairDisj F) (L : List ι)
    (hn : L.Nodup) : card (family F L) = (L.map (fun i => card (F i))).sum := by
  induction L with
  | nil => simp [family_nil]
  | cons i L ih =>
    have hnd := List.nodup_cons.mp hn
    have disj : Disj (F i) (family F L) := by
      intro v hi hj
      obtain ⟨j, hm, hj⟩ := hj
      exact hd i j (fun e => hnd.1 (e ▸ hm)) v hi hj
    rw [card_congr (family_cons F i L), card_disj disj, ih hnd.2]
    rfl

theorem card_pos {P : Pred (Fin n)} (h : ∃ v, P v) : 1 ≤ card P := by
  obtain ⟨v,hv⟩ := h
  have hm : Sub (Sing v) P := by intro x e; subst x; exact hv
  have := card_mono hm
  rw [card_sing] at this
  exact this

theorem length_le_sum (xs : List Nat) (h : ∀ a ∈ xs, 1 ≤ a) : xs.length ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hb := ih (fun b hb => h b (by simp [hb]))
    simp only [List.length_cons, List.sum_cons]
    omega

theorem hit_count (F : ι → Pred (Fin n)) (hd : PairDisj F) (L : List ι)
    (hn : L.Nodup) (S : Pred (Fin n)) (hh : ∀ i ∈ L, ∃ v, F i v ∧ S v) :
    L.length ≤ card S := by
  let H : ι → Pred (Fin n) := fun i v => F i v ∧ S v
  have hHd : PairDisj H := fun i j h v hi hj => hd i j h v hi.1 hj.1
  have hf := family_card H hHd L hn
  have hm : Sub (family H L) S := by
    rintro v ⟨i,_,h⟩
    exact h.2
  have hs := card_mono hm
  have hl := length_le_sum (L.map fun i => card (H i)) (by
    intro a ha
    obtain ⟨i,hi,he⟩ := List.mem_map.mp ha
    subst a
    exact card_pos (hh i hi))
  rw [List.length_map] at hl
  omega

theorem family_card_constant (F : ι → Pred (Fin n)) (hd : PairDisj F) (L : List ι)
    (hn : L.Nodup) (c : Nat) (hc : ∀ i ∈ L, card (F i) = c) :
    card (family F L) = L.length * c := by
  rw [family_card F hd L hn]
  induction L with
  | nil => simp
  | cons i L ih =>
    have hi := hc i (by simp)
    have hh : ∀ j ∈ L, card (F j) = c := fun j hj => hc j (by simp [hj])
    rw [List.map_cons, List.sum_cons, hi, ih (List.nodup_cons.mp hn).2 hh]
    simp [Nat.add_mul, Nat.add_comm]

-- A finite checked walk represents connectedness of a literal vertex set.
def Chain (G : α → α → Prop) : List α → Prop
  | [] => True
  | [_] => True
  | a :: b :: L => G a b ∧ Chain G (b :: L)

theorem chain_head_reach {G : α → α → Prop} {W : Pred α} : ∀ (a : α) (L : List α),
    Chain G (a :: L) → (∀ x ∈ a :: L, W x) →
    ∀ x ∈ a :: L, Reach G W a x := by
  intro a L
  induction L generalizing a with
  | nil =>
    intro _ hW x hx
    have e : x = a := by simpa using hx
    subst x
    exact Reach.refl a (hW a (by simp))
  | cons b L ih =>
    intro h hW x hx
    have he : x = a ∨ x ∈ b :: L := by simpa using hx
    rcases he with e | hm
    · subst x; exact Reach.refl a (hW a (by simp))
    · have h' : G a b ∧ Chain G (b :: L) := h
      have hb : W b := hW b (by simp)
      have ha : W a := hW a (by simp)
      have hr := ih b h'.2 (fun y hy => hW y (by simp [hy])) x hm
      exact Reach.trans (Reach.step (Reach.refl a ha) h'.1 hb) hr

theorem chain_connected {G : α → α → Prop} (hs : ∀ a b, G a b → G b a)
    (W : Pred α) (L : List α) (hc : Chain G L) (hm : ∀ x, W x ↔ x ∈ L) :
    Connected G W := by
  intro x y hx hy
  cases L with
  | nil => exact False.elim (by simpa using (hm x).mp hx)
  | cons a L =>
    have hW := fun z hz => (hm z).mpr hz
    have h1 := chain_head_reach a L hc hW x ((hm x).mp hx)
    have h2 := chain_head_reach a L hc hW y ((hm y).mp hy)
    exact Reach.trans (Reach.symm hs h1) h2

-- Literal graph encoding: row-major 6 x 23 cylinder, four cap vertices.
abbrev V := Fin 142

def row (v : V) : Nat := v.val / 6

def col (v : V) : Nat := v.val % 6

def laneVertex (r c : Nat) : V := ⟨(6*r+c)%142, Nat.mod_lt _ (by decide)⟩

def nextMatch (r c : Nat) : Nat := if r%2 = c%2 then (c+1)%6 else (c+5)%6

def capEdge (u v : V) : Bool :=
  v.val < 138 && ((u.val = 138 + col v / 3 && row v = 0) ||
    (u.val = 140 + col v / 3 && row v = 22))

def adjB (u v : V) : Bool :=
  if u.val < 138 && v.val < 138 then
    (col u = col v && (row u+1 = row v || row v+1 = row u)) ||
    (row u = row v && (nextMatch (row u) (col u) = col v || nextMatch (row v) (col v) = col u))
  else capEdge u v || capEdge v u

def Adj (u v : V) : Prop := adjB u v = true
instance (u v : V) : Decidable (Adj u v) := inferInstanceAs (Decidable (adjB u v = true))

def lane (i : Fin 6) (v : V) : Prop := v.val < 138 ∧ col v = i.val
instance (i : Fin 6) (v : V) : Decidable (lane i v) := inferInstanceAs (Decidable (_ ∧ _))

def block (j : Fin 11) (v : V) : Prop := v.val < 132 ∧ v.val / 12 = j.val
instance (j : Fin 11) (v : V) : Decidable (block j v) := inferInstanceAs (Decidable (_ ∧ _))

def laneWalk (i : Fin 6) : List V := (List.range 23).map fun r => laneVertex r i.val

def blockWalk (j : Fin 11) : List V :=
  [(0,0),(0,1),(1,1),(1,2),(0,2),(0,3),(1,3),(1,4),(0,4),(0,5),(1,5),(1,0)].map
    fun p => laneVertex (2*j.val+p.1) p.2

instance (G : α → α → Prop) [∀ a b, Decidable (G a b)] (L : List α) : Decidable (Chain G L) := by
  induction L with
  | nil => exact isTrue trivial
  | cons a L ih =>
    cases L with
    | nil => exact isTrue trivial
    | cons b L =>
      letI : Decidable (Chain G (b :: L)) := ih
      exact inferInstanceAs (Decidable (G a b ∧ Chain G (b :: L)))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem literal_checks :
    (∀ u v : V, Adj u v → Adj v u) ∧
    (∀ u : V, ¬ Adj u u) ∧
    (∀ u : V, ((List.finRange 142).filter fun v => adjB u v).length = 3) ∧
    (∀ i : Fin 6, Chain Adj (laneWalk i)) ∧
    (∀ j : Fin 11, Chain Adj (blockWalk j)) ∧
    (∀ i : Fin 6, ∀ v : V, lane i v ↔ v ∈ laneWalk i) ∧
    (∀ j : Fin 11, ∀ v : V, block j v ↔ v ∈ blockWalk j) ∧
    (∀ i : Fin 6, ∀ j : Fin 11, ∃ v : V, lane i v ∧ block j v) := by decide

theorem symmetric : ∀ u v : V, Adj u v → Adj v u := literal_checks.1

theorem lane_disj : PairDisj lane := by
  intro i j h v hi hj
  apply h
  apply Fin.ext
  exact hi.2.symm.trans hj.2

theorem block_disj : PairDisj block := by
  intro i j h v hi hj
  apply h
  apply Fin.ext
  exact hi.2.symm.trans hj.2

theorem lane_conn (i : Fin 6) : Connected Adj (lane i) :=
  chain_connected symmetric (lane i) (laneWalk i) (literal_checks.2.2.2.1 i) (literal_checks.2.2.2.2.2.1 i)

theorem block_conn (j : Fin 11) : Connected Adj (block j) :=
  chain_connected symmetric (block j) (blockWalk j) (literal_checks.2.2.2.2.1 j) (literal_checks.2.2.2.2.2.2.1 j)

-- Card equality from a computable Boolean count, independently of classical choice.
theorem count_eq_filter (L : List α) (P : Pred α) (p : α → Bool)
    (h : ∀ v, P v ↔ p v = true) : count L P = (L.filter p).length := by
  induction L with
  | nil => simp
  | cons a L ih =>
    rw [count_cons, ih]
    by_cases ha : p a = true
    · have hp := (h a).mpr ha
      simp [hp, ha]
    · have hp : ¬ P a := fun e => ha ((h a).mp e)
      simp [hp, ha]

def blockB (j : Fin 11) (v : V) : Bool := v.val < 132 && v.val / 12 = j.val

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem block_count_literal : ∀ j : Fin 11, ((List.finRange 142).filter (blockB j)).length = 12 := by decide

theorem block_card (j : Fin 11) : card (block j) = 12 := by
  unfold card
  rw [count_eq_filter _ _ (blockB j) (by intro v; simp [block, blockB])]
  exact block_count_literal j

-- Any deletion predicate with <=5 vertices leaves an actual component of
-- order >=72. This is stronger than the residual-half violation (<=71).
theorem universal_large_component (S : Pred V) (hs : card S ≤ 5) :
    ∃ a : V, ¬ S a ∧ 72 ≤ card (Component Adj S a) := by
  classical
  have cleanLane : ∃ i : Fin 6, ∀ v, lane i v → ¬ S v := by
    apply Classical.byContradiction
    intro hn
    have hh : ∀ i : Fin 6, ∃ v, lane i v ∧ S v := by
      intro i
      apply Classical.byContradiction
      intro hi
      apply hn
      exact ⟨i, fun v hv hS => hi ⟨v,hv,hS⟩⟩
    have h := hit_count lane lane_disj (List.finRange 6) (List.nodup_finRange _) S
      (fun i _ => hh i)
    rw [List.length_finRange] at h
    omega
  obtain ⟨i, hi⟩ := cleanLane
  let hit : Fin 11 → Prop := fun j => ∃ v, block j v ∧ S v
  let bad : List (Fin 11) := (List.finRange 11).filter (fun j => decide (hit j))
  let good : List (Fin 11) := (List.finRange 11).filter (fun j => decide (¬ hit j))
  have badN : bad.Nodup := (List.nodup_finRange _).filter _
  have goodN : good.Nodup := (List.nodup_finRange _).filter _
  have hb : bad.length ≤ card S := hit_count block block_disj bad badN S (by
    intro j hj
    simpa [bad] using (List.mem_filter.mp hj).2)
  have hl : bad.length + good.length = 11 := by
    have h := count_compl (List.finRange 11) hit
    rw [count_eq_filter _ _ (fun j => decide (hit j)) (by simp),
        count_eq_filter _ _ (fun j => decide (¬ hit j)) (by simp [Compl]), List.length_finRange] at h
    exact h
  have hg : 6 ≤ good.length := by omega
  obtain ⟨a, ha, _⟩ := literal_checks.2.2.2.2.2.2.2 i (0 : Fin 11)
  refine ⟨a, hi a ha, ?_⟩
  have hfamily : Sub (family block good) (Component Adj S a) := by
    rintro v ⟨j, hj, hv⟩
    have hgood : ¬ hit j := by simpa [good] using (List.mem_filter.mp hj).2
    have hbwhite : Sub (block j) (Compl S) := by
      intro x hx hS
      exact hgood ⟨x,hx,hS⟩
    obtain ⟨w, hwL, hwB⟩ := literal_checks.2.2.2.2.2.2.2 i j
    have h1 := Reach.mono (lane_conn i a w ha hwL) hi
    have h2 := Reach.mono (block_conn j w v hwB hv) hbwhite
    exact Reach.trans h1 h2
  have h := card_mono hfamily
  rw [family_card_constant block block_disj good goodN 12 (fun j _ => block_card j)] at h
  omega

theorem no_small_separator (S : Pred V) (hs : card S ≤ 5) :
    ¬ Small Adj S ((142-card S+1)/2) := by
  intro sm
  obtain ⟨a,ha,hc⟩ := universal_large_component S hs
  have h := sm a ha
  omega

end
end CubicCylinder13
