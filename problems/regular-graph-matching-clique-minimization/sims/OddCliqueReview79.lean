import Std
namespace Review79

open List

-- Integer-weight monomer/dimer partition. 10 for each unmatched vertex,
-- 130 for each matched edge makes the value 10^n Z_G(13/10).
def part (adj : Nat -> Nat -> Bool) (a b : Nat) (vs : List Nat) : Nat :=
  match vs with
  | [] => 1
  | u :: us => a * part adj a b us + b * ((us.filter (adj u)).map (fun v => part adj a b (us.erase v))).sum
termination_by vs.length
decreasing_by
  all_goals simp_wf
  all_goals have h := List.length_erase_le (l := us) (a := v)
  all_goals omega


private theorem sum_mul_right (xs : List Nat) (r : Nat) :
    (xs.map (fun x => x * r)).sum = xs.sum * r := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.add_mul]

-- Ordered-list factorization. It is intentionally stronger than the graph claim:
-- no vertex-disjointness hypothesis is needed if no edge crosses left to right.
theorem part_append (adj : Nat -> Nat -> Bool) (a b : Nat)
    (xs ys : List Nat) (h : forall u, u ∈ xs -> forall v, v ∈ ys -> adj u v = false) :
    part adj a b (xs ++ ys) = part adj a b xs * part adj a b ys := by
  cases xs with
  | nil => simp [part]
  | cons u us =>
    have ht : forall u', u' ∈ us -> forall v, v ∈ ys -> adj u' v = false :=
      fun u' hu v hv => h u' (List.mem_cons_of_mem u hu) v hv
    have hy : ys.filter (adj u) = [] := by
      apply List.filter_eq_nil_iff.mpr
      intro v hv
      simp [h u (List.mem_cons_self) v hv]
    have hmap : ((us.filter (adj u)).map (fun v => part adj a b ((us ++ ys).erase v))).sum =
        ((us.filter (adj u)).map (fun v => part adj a b (us.erase v))).sum * part adj a b ys := by
      rw [← sum_mul_right]
      simp only [List.map_map]
      congr 1
      apply List.map_congr_left
      intro v hv
      have hm : v ∈ us := (List.mem_filter.mp hv).1
      rw [List.erase_append_left ys hm]
      exact part_append adj a b (us.erase v) ys (fun w hw z hz => ht w (List.mem_of_mem_erase hw) z hz)
    simp only [List.cons_append, part.eq_2, List.filter_append, hy, List.append_nil]
    rw [part_append adj a b us ys ht, hmap]
    rw [Nat.add_mul, Nat.mul_assoc, Nat.mul_assoc]
termination_by xs.length
decreasing_by
  all_goals simp_wf
  all_goals rw [show xs = u :: us from by assumption]
  all_goals simp only [List.length_cons]
  all_goals first | omega | (have hle := List.length_erase_le (l := us) (a := v); omega)


def separated (adj : Nat -> Nat -> Bool) (xs ys : List Nat) : Bool :=
  xs.all (fun u => ys.all (fun v => !(adj u v)))

theorem part_sep (adj : Nat -> Nat -> Bool) (a b : Nat) (xs ys : List Nat)
    (h : separated adj xs ys = true) :
    part adj a b (xs ++ ys) = part adj a b xs * part adj a b ys := by
  apply part_append
  intro u hu v hv
  have h1 := List.all_eq_true.mp h u hu
  exact (Bool.not_eq_true' _).mp (List.all_eq_true.mp h1 v hv)

def allSeparated (adj : Nat -> Nat -> Bool) : List (List Nat) -> Bool
  | [] => true
  | xs :: xss => separated adj xs xss.flatten && allSeparated adj xss

theorem part_flatten (adj : Nat -> Nat -> Bool) (a b : Nat) (xss : List (List Nat))
    (h : allSeparated adj xss = true) :
    part adj a b xss.flatten = (xss.map (part adj a b)).prod := by
  induction xss with
  | nil => simp [part]
  | cons xs xss ih =>
    simp only [allSeparated, Bool.and_eq_true] at h
    simp only [List.flatten_cons, List.map_cons, List.prod_cons]
    rw [part_sep adj a b xs xss.flatten h.1, ih h.2]

def K (u v : Nat) : Bool := u != v

def H (u v : Nat) : Bool :=
  let x := min u v
  let y := max u v
  u != v && !((x == 0 && (y == 1 || y == 2)) || (x == 3 && y == 4) || (x == 5 && y == 6))

def G (u v : Nat) : Bool :=
  if u == 0 then v != 0 && (v - 1) % 7 == 0
  else if v == 0 then (u - 1) % 7 == 0
  else (u-1)/7 == (v-1)/7 && H ((u-1)%7) ((v-1)%7)

def lobe (i : Nat) : List Nat := (List.range 7).map (fun x => 7*i + 1 + x)
def lobes : List (List Nat) := (List.range 5).map lobe
def vs : List Nat := List.range 36

-- Structural executable evaluator; agreement with the well-founded recurrence.
def partF (adj : Nat -> Nat -> Bool) (a b : Nat) : Nat -> List Nat -> Nat
  | 0, _ => 1
  | _+1, [] => 1
  | f+1, u::us => a * partF adj a b f us + b *
      ((us.filter (adj u)).map (fun v => partF adj a b f (us.erase v))).sum

theorem part_eq_fuel (adj : Nat -> Nat -> Bool) (a b f : Nat) (xs : List Nat)
    (h : xs.length <= f) : part adj a b xs = partF adj a b f xs := by
  induction f generalizing xs with
  | zero =>
    cases xs with
    | nil => simp [part, partF]
    | cons u us => simp at h
  | succ f ih =>
    cases xs with
    | nil => simp [part, partF]
    | cons u us =>
      have ht : us.length <= f := by simpa using h
      rw [part.eq_2, partF]
      rw [ih us ht]
      have hm : (us.filter (adj u)).map (fun v => part adj a b (us.erase v)) =
          (us.filter (adj u)).map (fun v => partF adj a b f (us.erase v)) := by
        apply List.map_congr_left
        intro v hv
        exact ih (us.erase v) (Nat.le_trans List.length_erase_le ht)
      rw [hm]

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem lobe_values :
    part H 10 130 (List.range 7) = 2688260000 ∧
    part H 10 130 [1,2,3,4,5,6] = 97330000 ∧
    part K 10 130 (List.range 6) = 129505000 := by
  rw [part_eq_fuel H 10 130 7 (List.range 7) (by decide),
      part_eq_fuel H 10 130 6 [1,2,3,4,5,6] (by decide),
      part_eq_fuel K 10 130 6 (List.range 6) (by decide)]
  decide

-- Degree and symmetry are tested on actual vertex labels, not on assumed lobe sizes.
def degree (adj : Nat -> Nat -> Bool) (xs : List Nat) (u : Nat) : Nat :=
  (xs.filter (adj u)).length

theorem graph_properties :
  (∀ u : Fin 36, G u.val u.val = false) ∧
  (∀ u v : Fin 36, G u.val v.val = G v.val u.val) ∧
  (∀ u : Fin 36, degree G vs u.val = 5) ∧
  vs.Nodup := by decide

def port (u : Nat) : Nat := 7*((u-1)/7)+1

theorem root_paths : ∀ u : Fin 36,
    u.val = 0 ∨ G 0 u.val = true ∨
    (G 0 (port u.val) = true ∧ G (port u.val) u.val = true) ∨
    (G 0 (port u.val) = true ∧ G (port u.val) (port u.val+3) = true ∧
      G (port u.val+3) u.val = true) := by decide


theorem part_calc (adj : Nat -> Nat -> Bool) (a b f : Nat) (xss : List (List Nat))
    (hs : allSeparated adj xss = true)
    (hl : xss.all (fun xs => decide (xs.length <= f)) = true) :
    part adj a b xss.flatten = (xss.map (partF adj a b f)).prod := by
  rw [part_flatten adj a b xss hs]
  congr 1
  apply List.map_congr_left
  intro xs hx
  exact part_eq_fuel adj a b f xs (of_decide_eq_true (List.all_eq_true.mp hl xs hx))

def erasedLobes (v : Nat) : List (List Nat) := lobes.map (fun xs => xs.erase v)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem tail_value : part G 10 130 lobes.flatten = 2688260000^5 := by
  rw [part_calc G 10 130 7 lobes (by decide) (by decide)]
  decide

theorem erased_tail_value (v : Nat)
    (he : lobes.flatten.erase v = (erasedLobes v).flatten)
    (hs : allSeparated G (erasedLobes v) = true)
    (hl : (erasedLobes v).all (fun xs => decide (xs.length <= 7)) = true)
    (hv : ((erasedLobes v).map (partF G 10 130 7)).prod = 97330000*2688260000^4) :
    part G 10 130 (lobes.flatten.erase v) = 97330000*2688260000^4 := by
  rw [he, part_calc G 10 130 7 (erasedLobes v) hs hl, hv]

set_option maxRecDepth 10000 in
set_option maxHeartbeats 2000000 in
theorem e1 : part G 10 130 (lobes.flatten.erase 1) = 97330000*2688260000^4 :=
 erased_tail_value 1 (by decide) (by decide) (by decide) (by decide)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 2000000 in
theorem e8 : part G 10 130 (lobes.flatten.erase 8) = 97330000*2688260000^4 :=
 erased_tail_value 8 (by decide) (by decide) (by decide) (by decide)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 2000000 in
theorem e15 : part G 10 130 (lobes.flatten.erase 15) = 97330000*2688260000^4 :=
 erased_tail_value 15 (by decide) (by decide) (by decide) (by decide)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 2000000 in
theorem e22 : part G 10 130 (lobes.flatten.erase 22) = 97330000*2688260000^4 :=
 erased_tail_value 22 (by decide) (by decide) (by decide) (by decide)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 2000000 in
theorem e29 : part G 10 130 (lobes.flatten.erase 29) = 97330000*2688260000^4 :=
 erased_tail_value 29 (by decide) (by decide) (by decide) (by decide)

private theorem map5_sum (f : Nat -> Nat) (k : Nat)
    (h1 : f 1 = k) (h8 : f 8 = k) (h15 : f 15 = k) (h22 : f 22 = k) (h29 : f 29 = k) :
    ([1,8,15,22,29].map f).sum = 5*k := by
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil,h1,h8,h15,h22,h29]
  omega

private theorem star_calc (x y a b : Nat) (hx : x = a^5) (hy : y = 5*(b*a^4)) :
    10*x + 130*y = 10*a^5 + 5*130*b*a^4 := by
  rw [hx,hy]
  simp only [Nat.mul_assoc]
  ac_rfl

set_option maxRecDepth 10000 in
set_option maxHeartbeats 2000000 in
theorem full_graph_value :
    part G 10 130 vs = 10*2688260000^5 + 5*130*97330000*2688260000^4 := by
  have hvs : vs = 0 :: lobes.flatten := by decide
  have hf : lobes.flatten.filter (G 0) = [1,8,15,22,29] := by decide
  let f := fun v => part G 10 130 (lobes.flatten.erase v)
  have hs : ((lobes.flatten.filter (G 0)).map f).sum = 5 * (97330000*2688260000^4) :=
    (congrArg (fun l : List Nat => (l.map f).sum) hf).trans
      (map5_sum f (97330000*2688260000^4) e1 e8 e15 e22 e29)
  exact (congrArg (part G 10 130) hvs).trans
    ((part.eq_2 G 10 130 0 lobes.flatten).trans
      (star_calc _ _ 2688260000 97330000 tail_value hs))

-- Both sides have 36 vertices, so division by 10^36 preserves the comparison.
theorem literal_pressure_counterexample :
    part G 10 130 vs < (part K 10 130 (List.range 6))^6 := by
  rw [full_graph_value, lobe_values.2.2]
  decide

-- P5(z) = -4*z^2*(1 + 3*z + 9*z^2 - 9*z^3).
-- Positive scaling of the bracket at 13/10: 1000*(...) = 337.
-- For every 0 <= t <= 13/10, the positive and negative terms can
-- be grouped in a way that proves positivity; see the mathematical review.
theorem threshold_sign :
    (1000 : Int) + 3*13*100 + 9*13^2*10 - 9*13^3 = 337 := by decide

def Kminus (u v : Nat) : Bool := K u v && !((u==0 && v==1) || (u==1 && v==0))

-- The actual Section 5 polynomial P_5 evaluated at the same activity is negative.
-- The left and right terms each scale by 10^10; no approximate root is used.
theorem exact_threshold_negative :
    part Kminus 10 130 (List.range 6) * part K 10 130 (List.range 4) <
      (part K 10 130 (List.range 5))^2 := by
  rw [part_eq_fuel Kminus 10 130 6 (List.range 6) (by decide),
      part_eq_fuel K 10 130 4 (List.range 4) (by decide),
      part_eq_fuel K 10 130 5 (List.range 5) (by decide)]
  decide

-- Literal 36-vertex, d=5 restriction of the conjectured lower interval.
-- The permitted activity predicate is the negative sign of the source P_5;
-- its equivalence at a positive z to z<c_5 follows from the source's unique
-- positive root and the sign on the interval before that root.
def simpleRegular36 (adj : Nat -> Nat -> Bool) : Prop :=
  (∀ u : Fin 36, adj u.val u.val = false) ∧
  (∀ u v : Fin 36, adj u.val v.val = adj v.val u.val) ∧
  (∀ u : Fin 36, degree adj vs u.val = 5)

def conjecture36At13Over10 : Prop :=
  (part Kminus 10 130 (List.range 6) * part K 10 130 (List.range 4) <
     (part K 10 130 (List.range 5))^2) ->
  ∀ adj : Nat -> Nat -> Bool, simpleRegular36 adj ->
    (part K 10 130 (List.range 6))^6 <= part adj 10 130 vs

theorem refute_conjecture36At13Over10 : ¬conjecture36At13Over10 := by
  intro h
  have hg : simpleRegular36 G := ⟨graph_properties.1, graph_properties.2.1, graph_properties.2.2.1⟩
  exact (Nat.not_le_of_lt literal_pressure_counterexample) (h exact_threshold_negative G hg)

#print axioms part_append
#print axioms part_sep
#print axioms part_flatten
#print axioms part_eq_fuel
#print axioms part_calc
#print axioms graph_properties
#print axioms root_paths
#print axioms lobe_values
#print axioms tail_value
#print axioms erased_tail_value
#print axioms full_graph_value
#print axioms literal_pressure_counterexample
#print axioms threshold_sign
#print axioms exact_threshold_negative
#print axioms refute_conjecture36At13Over10

end Review79
