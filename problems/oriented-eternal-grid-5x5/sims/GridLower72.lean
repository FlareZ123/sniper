import Grid88

namespace EternalGrid72
open EternalGrid88

-- A nonnegative potential on holes. Positive weights form a vertex set
-- with strictly increasing weights along all induced arcs.
def cost {V : Type} (w : V → Nat) (H : List V) : Nat := (H.map w).sum

theorem cost_erase {V : Type} [DecidableEq V] (w : V → Nat)
    (H : List V) (e : V) (he : e ∈ H) :
    cost w H = w e + cost w (H.erase e) := by
  induction H with
  | nil => simp at he
  | cons a H ih =>
    by_cases h : a = e
    · subst a; simp [cost]
    · have hh : e ∈ H := by simpa [List.mem_cons, Ne.symm h] using he
      have hb : ¬ (a == e) = true := by simpa using h
      rw [List.erase_cons_tail hb]
      simp only [cost, List.map_cons, List.sum_cons]
      have ih' := ih hh
      unfold cost at ih'
      omega

theorem nodup_subset_length {V : Type} [DecidableEq V]
    (A B : List V) (hn : A.Nodup) (hs : ∀ a ∈ A, a ∈ B) : A.length ≤ B.length := by
  induction A generalizing B with
  | nil => simp
  | cons a A ih =>
    have ha := hs a (by simp)
    obtain ⟨hna,hnA⟩ := List.nodup_cons.mp hn
    have hsub : ∀ x ∈ A, x ∈ B.erase a := by
      intro x hx
      have hne : x ≠ a := by intro h; exact hna (h ▸ hx)
      exact (List.mem_erase_of_ne hne).2 (hs x (by simp [hx]))
    have hh := ih (B.erase a) hnA hsub
    rw [List.length_erase_of_mem ha] at hh
    have hb := List.length_pos_of_mem ha
    simp; omega

-- In every winning family one can reach a configuration with no holes
-- in a positive-weight induced acyclic set. This uses well-foundedness,
-- not a fixed attack schedule or a finite-depth approximation of the game.
theorem wins_avoids_positive {V : Type} [DecidableEq V]
    (a : V → V → Bool) (k : Nat) (w : V → Nat)
    (hw : ∀ f e, a f e = true → 0 < w e → w f < w e)
    (win : Wins a k) : ∃ H : List V, H.Nodup ∧ H.length = k ∧ ∀ e ∈ H, w e = 0 := by
  classical
  obtain ⟨W,⟨H0,h0⟩,hW⟩ := win
  have loop : ∀ n : Nat, ∀ H : List V, W H → cost w H = n →
      ∃ H' : List V, W H' ∧ ∀ e ∈ H', w e = 0 := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro H hh hc
      by_cases hz : ∀ e ∈ H, w e = 0
      · exact ⟨H,hh,hz⟩
      · have hx : ∃ e, e ∈ H ∧ w e ≠ 0 := by
          apply Classical.byContradiction
          intro hn
          apply hz
          intro e he
          apply Classical.byContradiction
          intro hne
          exact hn ⟨e,he,hne⟩
        obtain ⟨e,he,hne⟩ := hx
        obtain ⟨f,H',hm,hW'⟩ := (hW H hh).2.2 e he
        obtain ⟨_,_,haf,rfl⟩ := hm
        have hl := hw f e haf (by omega)
        have hce := cost_erase w H e he
        have hd : cost w (f :: H.erase e) < n := by
          change w f + cost w (H.erase e) < n
          omega
        exact ih _ hd _ hW' rfl
  obtain ⟨H,hH,hz⟩ := loop _ H0 h0 rfl
  exact ⟨H,(hW H hH).1,(hW H hH).2.1,hz⟩

-- Local connector types: down, up, or a vertical source/sink.
def kind (p q : Bool) : Fin 3 := if p = q then (if p then 0 else 1) else 2

def eligible (d : Bool) (t : Fin 3) : Prop := t = 2 ∨ t = (if d then 0 else 1)
instance (d : Bool) (t : Fin 3) : Decidable (eligible d t) := inferInstanceAs (Decidable (_ ∨ _))

def five (p0 p1 p2 p3 p4 : Fin 3) : Fin 5 → Fin 3
  | 0 => p0 | 1 => p1 | 2 => p2 | 3 => p3 | _ => p4

-- Just 3^5 local type strings, independent of all remaining grid edges.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem pair_local : ∀ p0 p1 p2 p3 p4 : Fin 3,
    ∃ d : Bool, ∃ a b : Fin 5, a.val+1 < b.val ∧
      eligible d (five p0 p1 p2 p3 p4 a) ∧ eligible d (five p0 p1 p2 p3 p4 b) := by decide

theorem choose_pair (p : Fin 5 → Fin 3) : ∃ d : Bool, ∃ a b : Fin 5,
    a.val+1 < b.val ∧ eligible d (p a) ∧ eligible d (p b) := by
  obtain ⟨d,a,b,hab,ha,hb⟩ := pair_local (p 0) (p 1) (p 2) (p 3) (p 4)
  have he (c : Fin 5) : five (p 0) (p 1) (p 2) (p 3) (p 4) c = p c := by
    have h : c = 0 ∨ c = 1 ∨ c = 2 ∨ c = 3 ∨ c = 4 := by omega
    rcases h with rfl | rfl | rfl | rfl | rfl <;> rfl
  rw [he] at ha hb
  exact ⟨d,a,b,hab,ha,hb⟩

def row (v : V) : Nat := v.val / 5
def col (v : V) : Nat := v.val % 5
def cell (r c : Nat) : V := Fin.ofNat 25 (5*r+c)

theorem cell_val (r c : Nat) (hr : r < 5) (hc : c < 5) : (cell r c).val = 5*r+c := by
  unfold cell; rw [Fin.val_ofNat, Nat.mod_eq_of_lt (by omega)]

theorem cell_row (r c : Nat) (hr : r < 5) (hc : c < 5) : row (cell r c) = r := by
  unfold row; rw [cell_val r c hr hc]; omega

theorem cell_col (r c : Nat) (hr : r < 5) (hc : c < 5) : col (cell r c) = c := by
  unfold col; rw [cell_val r c hr hc]; omega

-- Exact literal unit-grid adjacency, factored into horizontal/vertical edges.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem edge_cover : ∀ u v : V, adjacent u v = true →
    (∃ r : Fin 5, ∃ c : Fin 4,
      (u = cell r.val c.val ∧ v = cell r.val (c.val+1)) ∨
      (v = cell r.val c.val ∧ u = cell r.val (c.val+1))) ∨
    (∃ r : Fin 4, ∃ c : Fin 5,
      (u = cell r.val c.val ∧ v = cell (r.val+1) c.val) ∨
      (v = cell r.val c.val ∧ u = cell (r.val+1) c.val)) := by decide

theorem arc_adj {a : V → V → Bool} (ha : Orientation a) {u v : V}
    (h : a u v = true) : adjacent u v = true := by
  have hh := (ha u v).1
  simp [h] at hh; exact hh

theorem reverse_false {a : V → V → Bool} (ha : Orientation a) {u v : V}
    (h : a v u = true) : a u v = false := by
  have hh := (ha u v).2
  simpa [h] using hh

def selected (p q s t : Fin 5) (v : V) : Bool :=
  row v == 0 || row v == 2 || row v == 4 ||
  (row v == 1 && (col v == p.val || col v == q.val)) ||
  (row v == 3 && (col v == s.val || col v == t.val))

def selList (p q s t : Fin 5) : List V := (List.finRange 25).filter (selected p q s t)

theorem sel_nodup (p q s t : Fin 5) : (selList p q s t).Nodup :=
  List.Nodup.sublist List.filter_sublist (List.nodup_finRange 25)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem sel_length : ∀ p q s t : Fin 5, p.val+1 < q.val → s.val+1 < t.val →
    (selList p q s t).length = 19 := by decide

theorem sel_cell (p q s t : Fin 5) (r c : Nat) (hr : r < 5) (hc : c < 5) :
    selected p q s t (cell r c) = true ↔ r=0 ∨ r=2 ∨ r=4 ∨
      (r=1 ∧ (c=p.val ∨ c=q.val)) ∨ (r=3 ∧ (c=s.val ∨ c=t.val)) := by
  simp [selected, cell_row r c hr hc, cell_col r c hr hc, or_assoc]

-- Horizontal path height: +1 for a rightward edge, -1 otherwise.
def height (a : V → V → Bool) (r : Nat) : Nat → Nat
  | 0 => 4
  | c+1 => if a (cell r c) (cell r (c+1)) then height a r c + 1 else height a r c - 1

theorem height_bounds (a : V → V → Bool) (r c : Nat) (hc : c ≤ 4) :
    4-c ≤ height a r c ∧ height a r c ≤ 4+c := by
  induction c with
  | zero => simp [height]
  | succ c ih =>
    have hh := ih (by omega)
    simp only [height]
    split <;> omega

theorem height_right (a : V → V → Bool) (r c : Nat)
    (h : a (cell r c) (cell r (c+1)) = true) : height a r c < height a r (c+1) := by
  simp [height,h]

theorem height_left (a : V → V → Bool) (r c : Nat) (hc : c < 4)
    (h : a (cell r c) (cell r (c+1)) = false) : height a r (c+1) < height a r c := by
  have hh := height_bounds a r c (by omega)
  simp [height,h]; omega

-- Full rows have heights in separated bands; the middle connector is
-- between its adjacent bands, or a global source/sink.
def base (d1 d3 : Bool) (r : Nat) : Nat :=
  if r = 0 then 2 else if r = 2 then (if d1 then 3 else 1)
  else if d1 then (if d3 then 4 else 2) else (if d3 then 2 else 0)

def fullLevel (a : V → V → Bool) (d1 d3 : Bool) (r c : Nat) : Nat :=
  10+10*base d1 d3 r+height a r c

def topDown (a : V → V → Bool) (r c : Nat) : Bool := a (cell (r-1) c) (cell r c)
def bottomDown (a : V → V → Bool) (r c : Nat) : Bool := a (cell r c) (cell (r+1) c)
def profile (a : V → V → Bool) (r : Nat) (c : Fin 5) : Fin 3 := kind (topDown a r c.val) (bottomDown a r c.val)

def midLevel (a : V → V → Bool) (d1 d3 : Bool) (r c : Nat) : Nat :=
  if topDown a r c then
    if bottomDown a r c then 19+10*base d1 d3 (r-1) else 100
  else if bottomDown a r c then 1 else 19+10*base d1 d3 (r+1)

def level (a : V → V → Bool) (d1 d3 : Bool) (v : V) : Nat :=
  if row v = 1 ∨ row v = 3 then midLevel a d1 d3 (row v) (col v)
  else fullLevel a d1 d3 (row v) (col v)

theorem level_pos (a : V → V → Bool) (d1 d3 : Bool) (v : V) : 0 < level a d1 d3 v := by
  unfold level; split
  · unfold midLevel; split <;> split <;> omega
  · unfold fullLevel; omega

theorem level_full (a : V → V → Bool) (d1 d3 : Bool) (r c : Nat)
    (hr : r=0 ∨ r=2 ∨ r=4) (hc : c < 5) :
    level a d1 d3 (cell r c) = fullLevel a d1 d3 r c := by
  have hh : r<5 := by omega
  have hno : ¬(r=1 ∨ r=3) := by omega
  simp [level,cell_row r c hh hc,cell_col r c hh hc,hno]

theorem level_mid (a : V → V → Bool) (d1 d3 : Bool) (r c : Nat)
    (hr : r=1 ∨ r=3) (hc : c < 5) :
    level a d1 d3 (cell r c) = midLevel a d1 d3 r c := by
  have hh : r<5 := by omega
  simp [level,cell_row r c hh hc,cell_col r c hh hc,hr]

-- The four possible vertical arcs at a selected middle position.
-- This is a symbolic all-orientation lemma, not enumeration of 2^40 grids.
theorem mid_bounds (a : V → V → Bool) (d1 d3 : Bool) (r : Nat) (c : Fin 5)
    (hr : r=1 ∨ r=3)
    (hok : eligible (if r=1 then d1 else d3) (profile a r c)) :
    (topDown a r c.val = true → fullLevel a d1 d3 (r-1) c.val < midLevel a d1 d3 r c.val) ∧
    (topDown a r c.val = false → midLevel a d1 d3 r c.val < fullLevel a d1 d3 (r-1) c.val) ∧
    (bottomDown a r c.val = true → midLevel a d1 d3 r c.val < fullLevel a d1 d3 (r+1) c.val) ∧
    (bottomDown a r c.val = false → fullLevel a d1 d3 (r+1) c.val < midLevel a d1 d3 r c.val) := by
  have htop := (height_bounds a (r-1) c.val (by omega)).2
  have hbot := (height_bounds a (r+1) c.val (by omega)).2
  rcases hr with rfl | rfl <;>
    cases d1 <;> cases d3 <;>
    cases hp : topDown a _ c.val <;> cases hq : bottomDown a _ c.val <;>
    simp_all [profile,kind,eligible,fullLevel,midLevel,base] <;> omega

-- Both ends of a retained horizontal edge are necessarily in a full row.
theorem horizontal_levels (a : V → V → Bool) (ha : Orientation a)
    (d1 d3 : Bool) (p q s t : Fin 5) (hpq : p.val+1 < q.val) (hst : s.val+1 < t.val)
    (r : Fin 5) (c : Fin 4)
    (h1 : selected p q s t (cell r.val c.val) = true)
    (h2 : selected p q s t (cell r.val (c.val+1)) = true) :
    (a (cell r.val c.val) (cell r.val (c.val+1)) = true →
      level a d1 d3 (cell r.val c.val) < level a d1 d3 (cell r.val (c.val+1))) ∧
    (a (cell r.val (c.val+1)) (cell r.val c.val) = true →
      level a d1 d3 (cell r.val (c.val+1)) < level a d1 d3 (cell r.val c.val)) := by
  have hsel1 := (sel_cell p q s t r.val c.val (by omega) (by omega)).1 h1
  have hsel2 := (sel_cell p q s t r.val (c.val+1) (by omega) (by omega)).1 h2
  have hr : r.val=0 ∨ r.val=2 ∨ r.val=4 := by omega
  rw [level_full a d1 d3 _ _ hr (by omega), level_full a d1 d3 _ _ hr (by omega)]
  unfold fullLevel
  constructor
  · intro h
    have hh := height_right a r.val c.val h
    omega
  · intro h
    have hh := height_left a r.val c.val (by omega) (reverse_false ha h)
    omega

theorem selected_mid_eligible (a : V → V → Bool) (d1 d3 : Bool)
    (p q s t : Fin 5)
    (hp : eligible d1 (profile a 1 p)) (hq : eligible d1 (profile a 1 q))
    (hs : eligible d3 (profile a 3 s)) (ht : eligible d3 (profile a 3 t))
    (r : Nat) (c : Fin 5) (hr : r=1 ∨ r=3)
    (h : selected p q s t (cell r c.val) = true) :
    eligible (if r=1 then d1 else d3) (profile a r c) := by
  have hsel := (sel_cell p q s t r c.val (by omega) (by omega)).1 h
  rcases hr with rfl | rfl
  · have hh : c.val=p.val ∨ c.val=q.val := by omega
    rcases hh with hh | hh
    · have hcp : c=p := Fin.ext hh
      subst c; simpa using hp
    · have hcq : c=q := Fin.ext hh
      subst c; simpa using hq
  · have hh : c.val=s.val ∨ c.val=t.val := by omega
    rcases hh with hh | hh
    · have hcs : c=s := Fin.ext hh
      subst c; simpa using hs
    · have hct : c=t := Fin.ext hh
      subst c; simpa using ht

-- All four directed possibilities on the two vertical edges at a retained
-- middle-row vertex. Arc polarity is read from the literal orientation.
theorem vertical_at_mid (a : V → V → Bool) (ha : Orientation a)
    (d1 d3 : Bool) (r : Nat) (c : Fin 5) (hr : r=1 ∨ r=3)
    (hok : eligible (if r=1 then d1 else d3) (profile a r c)) :
    (a (cell (r-1) c.val) (cell r c.val) = true →
      level a d1 d3 (cell (r-1) c.val) < level a d1 d3 (cell r c.val)) ∧
    (a (cell r c.val) (cell (r-1) c.val) = true →
      level a d1 d3 (cell r c.val) < level a d1 d3 (cell (r-1) c.val)) ∧
    (a (cell r c.val) (cell (r+1) c.val) = true →
      level a d1 d3 (cell r c.val) < level a d1 d3 (cell (r+1) c.val)) ∧
    (a (cell (r+1) c.val) (cell r c.val) = true →
      level a d1 d3 (cell (r+1) c.val) < level a d1 d3 (cell r c.val)) := by
  have htop : r-1=0 ∨ r-1=2 ∨ r-1=4 := by omega
  have hbot : r+1=0 ∨ r+1=2 ∨ r+1=4 := by omega
  rw [level_full a d1 d3 _ _ htop (by omega), level_mid a d1 d3 _ _ hr (by omega),
      level_full a d1 d3 _ _ hbot (by omega)]
  obtain ⟨h1,h2,h3,h4⟩ := mid_bounds a d1 d3 r c hr hok
  refine ⟨?_,?_,?_,?_⟩
  · exact h1
  · intro h; exact h2 (reverse_false ha h)
  · exact h3
  · intro h; exact h4 (reverse_false ha h)

theorem vertical_levels (a : V → V → Bool) (ha : Orientation a)
    (d1 d3 : Bool) (p q s t : Fin 5)
    (hp : eligible d1 (profile a 1 p)) (hq : eligible d1 (profile a 1 q))
    (hs : eligible d3 (profile a 3 s)) (ht : eligible d3 (profile a 3 t))
    (r : Fin 4) (c : Fin 5)
    (h1 : selected p q s t (cell r.val c.val) = true)
    (h2 : selected p q s t (cell (r.val+1) c.val) = true) :
    (a (cell r.val c.val) (cell (r.val+1) c.val) = true →
      level a d1 d3 (cell r.val c.val) < level a d1 d3 (cell (r.val+1) c.val)) ∧
    (a (cell (r.val+1) c.val) (cell r.val c.val) = true →
      level a d1 d3 (cell (r.val+1) c.val) < level a d1 d3 (cell r.val c.val)) := by
  have hr : r=0 ∨ r=1 ∨ r=2 ∨ r=3 := by omega
  rcases hr with rfl | rfl | rfl | rfl
  · have hok := selected_mid_eligible a d1 d3 p q s t hp hq hs ht 1 c (by omega) h2
    have hh := vertical_at_mid a ha d1 d3 1 c (by omega) hok
    exact ⟨hh.1,hh.2.1⟩
  · have hok := selected_mid_eligible a d1 d3 p q s t hp hq hs ht 1 c (by omega) h1
    have hh := vertical_at_mid a ha d1 d3 1 c (by omega) hok
    exact ⟨hh.2.2.1,hh.2.2.2⟩
  · have hok := selected_mid_eligible a d1 d3 p q s t hp hq hs ht 3 c (by omega) h2
    have hh := vertical_at_mid a ha d1 d3 3 c (by omega) hok
    exact ⟨hh.1,hh.2.1⟩
  · have hok := selected_mid_eligible a d1 d3 p q s t hp hq hs ht 3 c (by omega) h1
    have hh := vertical_at_mid a ha d1 d3 3 c (by omega) hok
    exact ⟨hh.2.2.1,hh.2.2.2⟩

theorem selected_arc_level (a : V → V → Bool) (ha : Orientation a)
    (d1 d3 : Bool) (p q s t : Fin 5) (hpq : p.val+1<q.val) (hst : s.val+1<t.val)
    (hp : eligible d1 (profile a 1 p)) (hq : eligible d1 (profile a 1 q))
    (hs : eligible d3 (profile a 3 s)) (ht : eligible d3 (profile a 3 t))
    (u v : V) (hu : selected p q s t u = true) (hv : selected p q s t v = true)
    (h : a u v = true) : level a d1 d3 u < level a d1 d3 v := by
  rcases edge_cover u v (arc_adj ha h) with ⟨r,c,hpair⟩ | ⟨r,c,hpair⟩
  · rcases hpair with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
    · exact (horizontal_levels a ha d1 d3 p q s t hpq hst r c hu hv).1 h
    · exact (horizontal_levels a ha d1 d3 p q s t hpq hst r c hv hu).2 h
  · rcases hpair with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
    · exact (vertical_levels a ha d1 d3 p q s t hp hq hs ht r c hu hv).1 h
    · exact (vertical_levels a ha d1 d3 p q s t hp hq hs ht r c hv hu).2 h

-- Fully quantified over all Boolean arc functions satisfying the exact
-- unit-grid orientation predicate of Grid88, with no restricted orientation class.
theorem universal_acyclic19 (a : V → V → Bool) (ha : Orientation a) :
    ∃ S : List V, ∃ w : V → Nat, S.Nodup ∧ S.length=19 ∧
      (∀ v, v ∈ S ↔ 0 < w v) ∧
      (∀ f e, a f e = true → 0 < w e → w f < w e) := by
  obtain ⟨d1,p,q,hpq,hp,hq⟩ := choose_pair (profile a 1)
  obtain ⟨d3,s,t,hst,hs,ht⟩ := choose_pair (profile a 3)
  let w : V → Nat := fun v => if selected p q s t v then level a d1 d3 v else 0
  have hpos (v : V) : 0 < w v ↔ selected p q s t v = true := by
    change 0 < (if selected p q s t v then level a d1 d3 v else 0) ↔ _
    cases h : selected p q s t v <;> simp [level_pos]
  refine ⟨selList p q s t,w,sel_nodup p q s t,sel_length p q s t hpq hst,?_,?_⟩
  · intro v; rw [hpos]; simp [selList,List.mem_filter,List.mem_finRange]
  · intro f e h he
    have hse := (hpos e).1 he
    by_cases hsf : selected p q s t f = true
    · have hh := selected_arc_level a ha d1 d3 p q s t hpq hst hp hq hs ht f e hsf hse h
      simpa [w,hsf,hse] using hh
    · have hz : w f = 0 := by simp [w,hsf]
      omega

-- Universal lower bound directly in the same game model as the upper proof.
theorem at_most_six_holes (a : V → V → Bool) (ha : Orientation a) (k : Nat)
    (win : Wins a k) : k ≤ 6 := by
  obtain ⟨S,w,hn,hlen,hmem,hw⟩ := universal_acyclic19 a ha
  obtain ⟨H,hnH,hk,hz⟩ := wins_avoids_positive a k w hw win
  have hnd : (H++S).Nodup := by
    refine List.nodup_append.mpr ⟨hnH,hn,?_⟩
    intro u hu v hv heq
    subst v
    have hp := (hmem u).1 hv
    have hzero := hz u hu
    omega
  have hcard := nodup_subset_length (H++S) (List.finRange 25) hnd (by intro x hx; exact List.mem_finRange x)
  simp [List.length_finRange,hk,hlen] at hcard
  omega

-- Both directions of the exact 19-guard result, with the original
-- 25-vertex graph, exactly one guard per occupied vertex, and one move.
theorem exact_six_holes :
    (∃ a : V → V → Bool, Orientation a ∧ Wins a 6) ∧
    ∀ a : V → V → Bool, ∀ k : Nat, Orientation a → Wins a k → k ≤ 6 :=
  ⟨⟨arc,grid_orientation,grid_six_holes⟩,fun a k ha hw => at_most_six_holes a ha k hw⟩

theorem exact_nineteen_guards :
    (∃ a : V → V → Bool, Orientation a ∧ Wins a (25-19)) ∧
    ∀ a : V → V → Bool, ∀ g : Nat, Orientation a → g ≤ 25 → Wins a (25-g) → 19 ≤ g := by
  refine ⟨exact_six_holes.1,?_⟩
  intro a g ha hg hwin
  have h := at_most_six_holes a ha (25-g) hwin
  omega

-- Literal finite-horizon game, for an independent bridge to arbitrary
-- attack sequences. Base state and every next state have distinct holes.
def Defend {V : Type} [DecidableEq V] (a : V → V → Bool) : Nat → List V → Prop
  | 0,H => H.Nodup
  | n+1,H => H.Nodup ∧ ∀ e ∈ H, ∃ f H', Move a H e f H' ∧ Defend a n H'

theorem defend_nodup {V : Type} [DecidableEq V] (a : V → V → Bool)
    (n : Nat) (H : List V) (h : Defend a n H) : H.Nodup := by
  cases n with
  | zero => exact h
  | succ n => exact h.1

theorem move_length {V : Type} [DecidableEq V] (a : V → V → Bool)
    (H H' : List V) (e f : V) (h : Move a H e f H') : H'.length=H.length := by
  obtain ⟨he,_,_,rfl⟩ := h
  have hp := List.length_pos_of_mem he
  simp [List.length_erase_of_mem he]; omega

theorem wins_all_horizons {V : Type} [DecidableEq V] (a : V → V → Bool) (k : Nat)
    (win : Wins a k) : ∃ H, H.length=k ∧ ∀ n, Defend a n H := by
  obtain ⟨W,⟨H0,h0⟩,hW⟩ := win
  have loop : ∀ n H, W H → Defend a n H := by
    intro n
    induction n with
    | zero => intro H hh; exact (hW H hh).1
    | succ n ih =>
      intro H hh
      refine ⟨(hW H hh).1,?_⟩
      intro e he
      obtain ⟨f,H',hm,hh'⟩ := (hW H hh).2.2 e he
      exact ⟨f,H',hm,ih H' hh'⟩
  exact ⟨H0,(hW H0 h0).2.1,fun n => loop n H0 h0⟩

theorem positive_hole (S H : List V) (w : V → Nat) (hS : S.Nodup)
    (hH : H.Nodup) (hs : S.length=19) (hh : H.length>6)
    (hm : ∀ v, v ∈ S ↔ 0 < w v) : ∃ e ∈ H, 0 < w e := by
  classical
  apply Classical.byContradiction
  intro hno
  have hnd : (H++S).Nodup := by
    refine List.nodup_append.mpr ⟨hH,hS,?_⟩
    intro u hu v hv heq
    subst v
    exact hno ⟨u,hu,(hm u).1 hv⟩
  have hc := nodup_subset_length (H++S) (List.finRange 25) hnd (by intro x hx; exact List.mem_finRange x)
  simp [List.length_finRange,hs] at hc
  omega

-- A finite losing horizon for every >6-hole starting state, not just
-- the absence of a particular type of memoryless winning strategy.
theorem finite_loss (a : V → V → Bool) (ha : Orientation a) (H : List V)
    (hh : H.length>6) : ∃ n, ¬ Defend a n H := by
  obtain ⟨S,w,hn,hs,hm,hw⟩ := universal_acyclic19 a ha
  have loop : ∀ n H, H.length>6 → cost w H<n → ¬ Defend a n H := by
    intro n
    induction n with
    | zero => intro H hh hc; omega
    | succ n ih =>
      intro H hh hc hd
      obtain ⟨e,he,hpos⟩ := positive_hole S H w hn (defend_nodup a _ _ hd) hs hh hm
      obtain ⟨f,H',hmove,hd'⟩ := hd.2 e he
      have hl := move_length a H H' e f hmove
      obtain ⟨_,_,haf,rfl⟩ := hmove
      have hf := hw f e haf hpos
      have hce := cost_erase w H e he
      have hdec : cost w (f :: H.erase e)<n := by
        change w f + cost w (H.erase e)<n
        omega
      exact ih _ (by omega) hdec hd'
  exact ⟨cost w H+1,loop _ H hh (by omega)⟩

theorem exact_finite_horizon_model :
    (∃ a : V → V → Bool, Orientation a ∧ ∃ H, H.length=25-19 ∧ ∀ n, Defend a n H) ∧
    ∀ a : V → V → Bool, ∀ H : List V, Orientation a →
      (∀ n, Defend a n H) → H.length≤6 := by
  refine ⟨⟨arc,grid_orientation,wins_all_horizons arc 6 grid_six_holes⟩,?_⟩
  intro a H ha h
  by_cases hh : H.length>6
  · obtain ⟨n,hn⟩ := finite_loss a ha H hh
    exact False.elim (hn (h n))
  · omega

#print axioms cost_erase
#print axioms wins_avoids_positive
#print axioms pair_local
#print axioms edge_cover
#print axioms sel_length
#print axioms mid_bounds
#print axioms selected_arc_level
#print axioms universal_acyclic19
#print axioms at_most_six_holes
#print axioms exact_six_holes
#print axioms exact_nineteen_guards
#print axioms wins_all_horizons
#print axioms finite_loss
#print axioms exact_finite_horizon_model

end EternalGrid72
