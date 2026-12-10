import Grid88

namespace EternalGridLower5
set_option maxRecDepth 10000
set_option maxHeartbeats 0
open EternalGrid88

-- A nonnegative potential on holes. Replacing a positive-weight hole by a
-- predecessor of strictly smaller weight strictly decreases the potential.
def mass {U : Type} (w : U → Nat) (H : List U) : Nat := (H.map w).sum

theorem mass_erase {U : Type} [DecidableEq U] (w : U → Nat)
    (H : List U) (e : U) (he : e ∈ H) :
    mass w H = w e + mass w (H.erase e) := by
  induction H with
  | nil => simp at he
  | cons g H ih =>
    by_cases h : g = e
    · subst g
      simp [mass]
    · have h' : e ∈ H := (List.mem_cons.mp he).resolve_left (Ne.symm h)
      have hh := ih h'
      have heq : ¬ (g == e) = true := by simpa using h
      rw [List.erase_cons_tail heq]
      simp only [mass, List.map_cons, List.sum_cons] at *
      omega

theorem zero_mass_holes {U : Type} [DecidableEq U]
    (a : U → U → Bool) (w : U → Nat) (k : Nat) (hw : Wins a k)
    (hdec : ∀ f e, a f e = true → 0 < w e → w f < w e) :
    ∃ H : List U, H.Nodup ∧ H.length = k ∧ ∀ e ∈ H, w e = 0 := by
  classical
  obtain ⟨W,⟨H0,h0⟩,hW⟩ := hw
  have descend : ∀ m : Nat, ∀ H : List U, W H → mass w H = m →
      ∃ X : List U, W X ∧ ∀ e ∈ X, w e = 0 := by
    intro m
    induction m using Nat.strongRecOn with
    | ind m ih =>
      intro H hH hm
      by_cases hz : ∀ e ∈ H, w e = 0
      · exact ⟨H,hH,hz⟩
      · have ⟨e,he⟩ := Classical.not_forall.mp hz
        have heH : e ∈ H := by
          by_cases h : e ∈ H
          · exact h
          · exfalso
            exact he (fun h' => False.elim (h h'))
        have hne : w e ≠ 0 := fun h => he (fun _ => h)
        obtain ⟨f,H',⟨_,_,hfa,rfl⟩,hH'⟩ := (hW H hH).2.2 e heH
        have hs := mass_erase w H e heH
        have hd := hdec f e hfa (Nat.pos_of_ne_zero hne)
        have hl : mass w (f :: H.erase e) < m := by
          change w f + mass w (H.erase e) < m
          omega
        exact ih _ hl _ hH' rfl
  obtain ⟨X,hX,hz⟩ := descend _ H0 h0 rfl
  exact ⟨X,(hW X hX).1,(hW X hX).2.1,hz⟩

theorem acyclic_size_bound {n : Nat} (a : Fin n → Fin n → Bool)
    (S : List (Fin n)) (hs : S.Nodup) (w : Fin n → Nat)
    (hpos : ∀ e ∈ S, 0 < w e)
    (hdec : ∀ f e, a f e = true → 0 < w e → w f < w e)
    (k : Nat) (hw : Wins a k) : k + S.length ≤ n := by
  obtain ⟨H,hn,hl,hzero⟩ := zero_mass_holes a w k hw hdec
  have hdis : ∀ x ∈ H, ∀ y ∈ S, x ≠ y := by
    intro x hx y hy heq
    subst y
    have := hpos x hy
    have := hzero x hx
    omega
  have hnd : (H ++ S).Nodup := List.nodup_append.mpr ⟨hn,hs,hdis⟩
  have hle := hnd.length_le_of_subset (l₂ := List.finRange n) (fun _ _ => List.mem_finRange _)
  simpa [hl] using hle

-- Coordinates for the exact Fin 25 grid used in the upper-bound module.
def cell (r c : Nat) : V := Fin.ofNat 25 (5*r+c)
def row (v : V) : Nat := v.val / 5
def col (v : V) : Nat := v.val % 5

theorem cell_val (r c : Nat) (hr : r < 5) (hc : c < 5) :
    (cell r c).val = 5*r+c := by
  change (5*r+c)%25 = 5*r+c
  apply Nat.mod_eq_of_lt
  omega

theorem row_cell (r c : Nat) (hr : r < 5) (hc : c < 5) : row (cell r c) = r := by
  unfold row; rw [cell_val r c hr hc]; omega

theorem col_cell (r c : Nat) (hr : r < 5) (hc : c < 5) : col (cell r c) = c := by
  unfold col; rw [cell_val r c hr hc]; omega

theorem row_lt (v : V) : row v < 5 := by unfold row; omega

theorem col_lt (v : V) : col v < 5 := by unfold col; omega

theorem cell_of_coord (v : V) : cell (row v) (col v) = v := by
  apply Fin.ext
  rw [cell_val _ _ (row_lt v) (col_lt v)]
  unfold row col
  omega

-- All arrows are between horizontal or vertical consecutive coordinates.
theorem arc_coords (a : V → V → Bool) (ha : Orientation a) (f e : V)
    (h : a f e = true) :
    (row f = row e ∧ col f + 1 = col e) ∨
    (row f = row e ∧ col e + 1 = col f) ∨
    (row f + 1 = row e ∧ col f = col e) ∨
    (row e + 1 = row f ∧ col f = col e) := by
  have hAdj : adjacent f e = true := by simpa [h] using (ha f e).1.symm
  unfold adjacent at hAdj
  simp only [Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq] at hAdj
  unfold row col
  omega

theorem reverse_false (a : V → V → Bool) (ha : Orientation a) (f e : V)
    (h : a f e = true) : a e f = false := by simpa [h] using (ha f e).2

-- Potential within an arbitrarily oriented five-vertex path.
def rowWeight (a : V → V → Bool) (r : Nat) : Nat → Nat
  | 0 => 4
  | c+1 => if a (cell r c) (cell r (c+1)) then rowWeight a r c + 1 else rowWeight a r c - 1

theorem rowWeight_bounds (a : V → V → Bool) (r c : Nat) (hc : c ≤ 4) :
    4-c ≤ rowWeight a r c ∧ rowWeight a r c ≤ 4+c := by
  induction c with
  | zero => simp [rowWeight]
  | succ c ih =>
    have hb := ih (by omega)
    rw [rowWeight]
    split <;> omega

theorem rowWeight_inc (a : V → V → Bool) (r c : Nat)
    (h : a (cell r c) (cell r (c+1)) = true) :
    rowWeight a r c < rowWeight a r (c+1) := by
  simp [rowWeight, h]

theorem rowWeight_dec (a : V → V → Bool) (r c : Nat) (hc : c < 4)
    (h : a (cell r c) (cell r (c+1)) = false) :
    rowWeight a r (c+1) < rowWeight a r c := by
  have hb := rowWeight_bounds a r c (by omega)
  simp [rowWeight, h]
  omega

-- For each middle row, even the three fixed columns 0,2,4 suffice:
-- two have the same binary compatibility type, hence are nonadjacent.
structure Pick where
  i : Nat
  j : Nat
  gap : i + 1 < j
  bound : j < 5

theorem pair_same (b : Nat → Bool) : ∃ p : Pick, b p.i = b p.j := by
  by_cases h : b 0 = b 2
  · exact ⟨⟨0,2,by decide,by decide⟩,h⟩
  by_cases h' : b 0 = b 4
  · exact ⟨⟨0,4,by decide,by decide⟩,h'⟩
  refine ⟨⟨2,4,by decide,by decide⟩,?_⟩
  change b 2 = b 4
  cases h0 : b 0 <;> cases h2 : b 2 <;> cases h4 : b 4 <;> simp_all

def topBit (a : V → V → Bool) (r c : Nat) : Bool := a (cell (r-1) c) (cell r c)
def bottomBit (a : V → V → Bool) (r c : Nat) : Bool := a (cell r c) (cell (r+1) c)
def compatible (a : V → V → Bool) (r c : Nat) : Bool := topBit a r c || bottomBit a r c

def selected (p q : Pick) (v : V) : Prop :=
  row v = 0 ∨ row v = 2 ∨ row v = 4 ∨
  (row v = 1 ∧ (col v = p.i ∨ col v = p.j)) ∨
  (row v = 3 ∧ (col v = q.i ∨ col v = q.j))

instance (p q : Pick) (v : V) : Decidable (selected p q v) := by unfold selected; infer_instance

def vertices (p q : Pick) : List V :=
 [0,1,2,3,4,10,11,12,13,14,20,21,22,23,24,cell 1 p.i,cell 1 p.j,cell 3 q.i,cell 3 q.j]

theorem vertices_length (p q : Pick) : (vertices p q).length = 19 := rfl

theorem vertices_nodup (p q : Pick) : (vertices p q).Nodup := by
  have hp := p.gap; have hpb := p.bound
  have hq := q.gap; have hqb := q.bound
  have h1 := cell_val 1 p.i (by decide) (by omega)
  have h2 := cell_val 1 p.j (by decide) (by omega)
  have h3 := cell_val 3 q.i (by decide) (by omega)
  have h4 := cell_val 3 q.j (by decide) (by omega)
  simp [vertices, List.nodup_cons, Fin.ext_iff, h1,h2,h3,h4] <;> omega

theorem vertices_selected (p q : Pick) (v : V) : v ∈ vertices p q ↔ selected p q v := by
  have hp := p.gap; have hpb := p.bound
  have hq := q.gap; have hqb := q.bound
  have h1 := cell_val 1 p.i (by decide) (by omega)
  have h2 := cell_val 1 p.j (by decide) (by omega)
  have h3 := cell_val 3 q.i (by decide) (by omega)
  have h4 := cell_val 3 q.j (by decide) (by omega)
  simp only [vertices, List.mem_cons, List.not_mem_nil, or_false, Fin.ext_iff, selected,row,col,h1,h2,h3,h4]
  omega

-- Full rows have bases separated by twenty, and internal range at most eight.
def base2 (d : Bool) : Nat := if d then 80 else 40
def base4 (d e : Bool) : Nat := if e then base2 d + 20 else base2 d - 20
def base (d e : Bool) (r : Nat) : Nat := if r = 0 then 60 else if r = 2 then base2 d else base4 d e

def midRank (top bot : Bool) (lo hi : Nat) : Nat :=
  match top, bot with
  | true, true => lo + 10
  | false, false => hi + 10
  | true, false => 200
  | false, true => 1

def raw (a : V → V → Bool) (d e : Bool) (r c : Nat) : Nat :=
  if r = 1 ∨ r = 3 then
    midRank (topBit a r c) (bottomBit a r c) (base d e (r-1)) (base d e (r+1))
  else base d e r + rowWeight a r c

theorem base_bounds (d e : Bool) (r : Nat) : 20 ≤ base d e r ∧ base d e r ≤ 100 := by
  by_cases h0 : r = 0
  · simp [base,h0]
  by_cases h2 : r = 2
  · cases d <;> simp [base,h0,h2,base2]
  · cases d <;> cases e <;> simp [base,h0,h2,base2,base4]

theorem raw_pos (a : V → V → Bool) (d e : Bool) (r c : Nat) : 0 < raw a d e r c := by
  have h := base_bounds d e r
  unfold raw
  split
  · cases topBit a r c <;> cases bottomBit a r c <;> simp [midRank]
  · omega

theorem raw_horizontal (a : V → V → Bool) (d e : Bool) (r c : Nat)
    (hr : r = 0 ∨ r = 2 ∨ r = 4) (hc : c < 4) :
    (a (cell r c) (cell r (c+1)) = true → raw a d e r c < raw a d e r (c+1)) ∧
    (a (cell r c) (cell r (c+1)) = false → raw a d e r (c+1) < raw a d e r c) := by
  have hnr : ¬ (r = 1 ∨ r = 3) := by omega
  simp only [raw, ite_eq_right hnr, Nat.add_lt_add_iff_left]
  exact ⟨rowWeight_inc a r c, rowWeight_dec a r c hc⟩

-- Pure scalar inequality for the four local orientations of a middle vertex.
theorem middle_edges (top bot d : Bool) (lo hi x y : Nat)
    (hc : (top || bot) = d)
    (hb : if d then lo + 20 = hi else hi + 20 = lo)
    (hl : 20 ≤ lo) (hu : lo ≤ 100) (hl' : 20 ≤ hi) (hu' : hi ≤ 100)
    (hx : lo ≤ x ∧ x ≤ lo+8) (hy : hi ≤ y ∧ y ≤ hi+8) :
    (top = true → x < midRank top bot lo hi) ∧
    (top = false → midRank top bot lo hi < x) ∧
    (bot = true → midRank top bot lo hi < y) ∧
    (bot = false → y < midRank top bot lo hi) := by
  cases top <;> cases bot <;> cases d <;> simp [midRank] at * <;> omega

theorem mid_base (d e : Bool) (r : Nat) (hr : r = 1 ∨ r = 3) :
    if (if r = 1 then d else e) then base d e (r-1)+20 = base d e (r+1)
    else base d e (r+1)+20 = base d e (r-1) := by
  rcases hr with rfl | rfl <;> cases d <;> cases e <;> decide

theorem raw_middle (a : V → V → Bool) (d e : Bool) (r c : Nat)
    (hr : r = 1 ∨ r = 3) (hc : c < 5)
    (hcompat : compatible a r c = (if r = 1 then d else e)) :
    (topBit a r c = true → raw a d e (r-1) c < raw a d e r c) ∧
    (topBit a r c = false → raw a d e r c < raw a d e (r-1) c) ∧
    (bottomBit a r c = true → raw a d e r c < raw a d e (r+1) c) ∧
    (bottomBit a r c = false → raw a d e (r+1) c < raw a d e r c) := by
  have hl := base_bounds d e (r-1)
  have hu := base_bounds d e (r+1)
  have hn1 : ¬ (r-1 = 1 ∨ r-1 = 3) := by omega
  have hn2 : ¬ (r+1 = 1 ∨ r+1 = 3) := by omega
  have hx := rowWeight_bounds a (r-1) c (by omega)
  have hy := rowWeight_bounds a (r+1) c (by omega)
  have hb := mid_base d e r hr
  simp only [raw, ite_eq_left hr, ite_eq_right hn1, ite_eq_right hn2]
  exact middle_edges _ _ _ _ _ _ _ hcompat hb hl.1 hl.2 hu.1 hu.2
    ⟨by omega,by omega⟩ ⟨by omega,by omega⟩

def d1 (a : V → V → Bool) (p : Pick) := compatible a 1 p.i
def d3 (a : V → V → Bool) (q : Pick) := compatible a 3 q.i

def weight (a : V → V → Bool) (p q : Pick) (v : V) : Nat :=
  if selected p q v then raw a (d1 a p) (d3 a q) (row v) (col v) else 0

theorem compat_selected (a : V → V → Bool) (p q : Pick)
    (hp : compatible a 1 p.i = compatible a 1 p.j)
    (hq : compatible a 3 q.i = compatible a 3 q.j)
    (v : V) (hs : selected p q v) (hr : row v = 1 ∨ row v = 3) :
    compatible a (row v) (col v) = (if row v = 1 then d1 a p else d3 a q) := by
  unfold selected at hs
  rcases hr with hr | hr
  · have hh : col v = p.i ∨ col v = p.j := by omega
    rcases hh with hh | hh <;> simp [hr,hh,d1,hp]
  · have hh : col v = q.i ∨ col v = q.j := by omega
    rcases hh with hh | hh <;> simp [hr,hh,d3,hq]

-- Selected adjacent horizontal vertices can only be in a full row.
theorem selected_horizontal (p q : Pick) (f e : V)
    (hf : selected p q f) (he : selected p q e)
    (hr : row f = row e) (hc : col f + 1 = col e ∨ col e + 1 = col f) :
    row f = 0 ∨ row f = 2 ∨ row f = 4 := by
  have hp := p.gap; have hq := q.gap
  unfold selected at hf he
  omega

-- All arrows among the selected vertices increase the displayed rank.
theorem selected_increases (a : V → V → Bool) (ha : Orientation a) (p q : Pick)
    (hp : compatible a 1 p.i = compatible a 1 p.j)
    (hq : compatible a 3 q.i = compatible a 3 q.j)
    (f e : V) (hf : selected p q f) (he : selected p q e) (h : a f e = true) :
    raw a (d1 a p) (d3 a q) (row f) (col f) <
      raw a (d1 a p) (d3 a q) (row e) (col e) := by
  let d := d1 a p
  let t := d3 a q
  change raw a d t (row f) (col f) < raw a d t (row e) (col e)
  have hrf := row_lt f; have hre := row_lt e
  have hcf := col_lt f; have hce := col_lt e
  have cf := cell_of_coord f; have ce := cell_of_coord e
  have hrev := reverse_false a ha f e h
  rcases arc_coords a ha f e h with ⟨hr,hc⟩ | ⟨hr,hc⟩ | ⟨hr,hc⟩ | ⟨hr,hc⟩
  · have hr' := selected_horizontal p q f e hf he hr (Or.inl hc)
    have hb : a (cell (row f) (col f)) (cell (row f) (col f+1)) = true := by
      rw [cf, hc, hr, ce]; exact h
    rw [←hr, ←hc]
    exact (raw_horizontal a d t (row f) (col f) hr' (by omega)).1 hb
  · have hr' := selected_horizontal p q f e hf he hr (Or.inr hc)
    have hb : a (cell (row f) (col e)) (cell (row f) (col e+1)) = false := by
      rw [hc, cf, hr, ce]; exact hrev
    rw [←hr, ←hc]
    exact (raw_horizontal a d t (row f) (col e) hr' (by omega)).2 hb
  · by_cases hm : row e = 1 ∨ row e = 3
    · have hmid := raw_middle a d t (row e) (col e) hm hce (compat_selected a p q hp hq e he hm)
      have hb : topBit a (row e) (col e) = true := by
        unfold topBit
        have hh : row e-1 = row f := by omega
        rw [hh, ←hc, cf, hc, ce]; exact h
      have hh : row e-1 = row f := by omega
      have H := hmid.1 hb
      rw [hh] at H
      simpa only [hc] using H
    · have hm' : row f = 1 ∨ row f = 3 := by omega
      have hmid := raw_middle a d t (row f) (col f) hm' hcf (compat_selected a p q hp hq f hf hm')
      have hb : bottomBit a (row f) (col f) = true := by
        unfold bottomBit; rw [cf, hr, hc, ce]; exact h
      have H := hmid.2.2.1 hb
      rw [hr] at H
      simpa only [hc] using H
  · by_cases hm : row f = 1 ∨ row f = 3
    · have hmid := raw_middle a d t (row f) (col f) hm hcf (compat_selected a p q hp hq f hf hm)
      have hb : topBit a (row f) (col f) = false := by
        unfold topBit
        have hh : row f-1 = row e := by omega
        rw [hh, hc, ce, ←hc, cf]; exact hrev
      have hh : row f-1 = row e := by omega
      have H := hmid.2.1 hb
      rw [hh] at H
      simpa only [hc] using H
    · have hm' : row e = 1 ∨ row e = 3 := by omega
      have hmid := raw_middle a d t (row e) (col e) hm' hce (compat_selected a p q hp hq e he hm')
      have hb : bottomBit a (row e) (col e) = false := by
        unfold bottomBit; rw [ce, hr, ←hc, cf]; exact hrev
      have H := hmid.2.2.2 hb
      rw [hr] at H
      simpa only [hc] using H

-- Explicit positive rank certificate for every orientation, not a census of
-- the 2^40 orientations. It uses only the two local pigeonhole choices.
theorem every_orientation_rank19 (a : V → V → Bool) (ha : Orientation a) :
    ∃ S : List V, S.Nodup ∧ S.length = 19 ∧
      ∃ w : V → Nat, (∀ v ∈ S, 0 < w v) ∧
        ∀ f e, a f e = true → 0 < w e → w f < w e := by
  obtain ⟨p,hp⟩ := pair_same (compatible a 1)
  obtain ⟨q,hq⟩ := pair_same (compatible a 3)
  refine ⟨vertices p q,vertices_nodup p q,vertices_length p q,weight a p q,?_,?_⟩
  · intro v hv
    have hs := (vertices_selected p q v).mp hv
    simp only [weight, ite_eq_left hs]
    exact raw_pos a _ _ _ _
  · intro f e h hpos
    have he : selected p q e := by
      by_cases he : selected p q e
      · exact he
      · simp [weight, he] at hpos
    by_cases hf : selected p q f
    · simpa only [weight,ite_eq_left he,ite_eq_left hf] using selected_increases a ha p q hp hq f e hf he h
    · simpa only [weight,ite_eq_right hf] using hpos

-- Exact lower and upper in the SAME model as the original certificate.
theorem grid_at_most_six_holes (a : V → V → Bool) (ha : Orientation a)
    (k : Nat) (hw : Wins a k) : k ≤ 6 := by
  obtain ⟨S,hs,hl,w,hpos,hdec⟩ := every_orientation_rank19 a ha
  have h := acyclic_size_bound a S hs w hpos hdec k hw
  omega

theorem grid_exact_nineteen :
    (∃ a : V → V → Bool, Orientation a ∧ Wins a (25-19)) ∧
    ∀ a : V → V → Bool, Orientation a → ∀ k : Nat, Wins a k → 19 ≤ 25-k := by
  refine ⟨⟨arc,grid_orientation,grid_six_holes⟩,?_⟩
  intro a ha k hw
  have := grid_at_most_six_holes a ha k hw
  omega

#print axioms mass_erase
#print axioms zero_mass_holes
#print axioms acyclic_size_bound
#print axioms every_orientation_rank19
#print axioms grid_at_most_six_holes
#print axioms grid_exact_nineteen

end EternalGridLower5
