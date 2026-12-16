import Std

/-! Independent finite-incidence formalization for the decorated fresh-color
edge attachment in A38's full palette theorem. Old copies are distinct tokens
whose vertices are a Boolean incidence function. The new copy tokens pair an
old token with a disjoint staircase or attached edge. Literal-subgraph bijection
is justified separately by the fresh leaf color and the no-isolates core. -/
namespace PaletteAttachmentAgent78

inductive Vertex where
  | old : Nat → Vertex
  | x : Nat → Vertex
  | y : Nat → Vertex
  deriving DecidableEq, BEq

inductive Edge where
  | stair : Nat → Nat → Edge
  | attached : Nat → Edge
  deriving DecidableEq, BEq

abbrev Copy := Nat → Bool

def staircase (n : Nat) : List Edge :=
  (List.range n).flatMap fun i =>
    (List.range n).filterMap fun j => if n ≤ i+j+1 then some (.stair i j) else none

def attached (n : Nat) : List Edge := (List.range n).map Edge.attached

def degree (C : List Copy) (v : Nat) : Nat := C.countP (fun c => c v)
def codegree (C : List Copy) (v u : Nat) : Nat := C.countP (fun c => c v && c u)
def avoid (C : List Copy) (u : Nat) : List Copy := C.filter fun c => !(c u)

def ext (C : List Copy) (st ats : List Edge) (u : Nat) : List (Copy × Edge) :=
  (C.flatMap fun c => st.map fun e => (c,e)) ++
  ((avoid C u).flatMap fun c => ats.map fun e => (c,e))

def contains (u : Nat) (ce : Copy × Edge) : Vertex → Bool
  | .old v => ce.1 v || (v == u && match ce.2 with | .attached _ => true | _ => false)
  | .x i => match ce.2 with | .stair j _ => i == j | _ => false
  | .y j => match ce.2 with | .stair _ k => j == k | .attached k => j == k

def inc (u : Nat) (C : List (Copy × Edge)) (v : Vertex) : Nat := C.countP fun ce => contains u ce v

def isStair (e : Edge) : Bool := match e with | .stair _ _ => true | _ => false
def isAttached (e : Edge) : Bool := match e with | .attached _ => true | _ => false

theorem count_complement (C : List Copy) (u : Nat) :
    (avoid C u).length + degree C u = C.length := by
  induction C with
  | nil => simp [avoid,degree]
  | cons c cs ih =>
    cases h : c u <;> simp [avoid,degree,h] at * <;> omega

theorem avoid_count (C : List Copy) (v u : Nat) :
    degree (avoid C u) v + codegree C v u = degree C v := by
  induction C with
  | nil => simp [avoid,degree,codegree]
  | cons c cs ih =>
    cases h : c u <;> cases hv : c v <;>
      simp [avoid,degree,codegree,h,hv] at * <;> omega

theorem avoided_absent (C : List Copy) (u : Nat) : degree (avoid C u) u = 0 := by
  induction C with
  | nil => simp [avoid,degree]
  | cons c cs ih => cases h : c u <;> simp [avoid,degree,h] at *

theorem count_product_left (C : List Copy) (es : List Edge) (p : Copy → Bool) :
    ((C.flatMap fun c => es.map fun e => (c,e)).countP fun ce => p ce.1) = C.countP p * es.length := by
  induction C with
  | nil => simp
  | cons c cs ih =>
    cases h : p c <;> simp [List.flatMap_cons,List.countP_append,List.countP_map,h,ih,Nat.add_mul,Function.comp_def,Nat.add_comm]

theorem count_product_right (C : List Copy) (es : List Edge) (p : Edge → Bool) :
    ((C.flatMap fun c => es.map fun e => (c,e)).countP fun ce => p ce.2) = C.length * es.countP p := by
  induction C with
  | nil => simp
  | cons c cs ih => simp [List.flatMap_cons,List.countP_append,List.countP_map,Function.comp_def,ih,Nat.add_mul,Nat.add_comm]

theorem length_product (C : List Copy) (es : List Edge) :
    (C.flatMap fun c => es.map fun e => (c,e)).length = C.length * es.length := by
  induction C with
  | nil => simp
  | cons c cs ih => simp [List.flatMap_cons,ih,Nat.add_mul,Nat.add_comm]

theorem ext_total (C : List Copy) (st ats : List Edge) (u : Nat) :
    (ext C st ats u).length = C.length * st.length + (C.length - degree C u) * ats.length := by
  have h := count_complement C u
  simp only [ext,List.length_append,length_product]
  rw [show (avoid C u).length = C.length - degree C u by omega]

theorem ext_x (C : List Copy) (st ats : List Edge) (u i : Nat)
    (ha : ∀ e ∈ ats, isAttached e = true) :
    inc u (ext C st ats u) (.x i) = C.length * st.countP (fun e => contains u ((fun _ => false),e) (.x i)) := by
  simp only [inc,ext,List.countP_append]
  change ((C.flatMap fun c => st.map fun e => (c,e)).countP fun ce => contains u ((fun _ => false),ce.2) (.x i)) +
    ((avoid C u).flatMap fun c => ats.map fun e => (c,e)).countP (fun ce => contains u ((fun _ => false),ce.2) (.x i)) = _
  rw [count_product_right C st (fun e => contains u ((fun _ => false),e) (.x i)), count_product_right (avoid C u) ats (fun e => contains u ((fun _ => false),e) (.x i))]
  have hz : ats.countP (fun e => contains u ((fun _ => false),e) (.x i)) = 0 := by
    apply List.countP_eq_zero.mpr
    intro e he
    specialize ha e he
    cases e <;> simp [isAttached,contains] at *
  simp [hz]

theorem ext_y (C : List Copy) (st ats : List Edge) (u j : Nat) :
    inc u (ext C st ats u) (.y j) = C.length * st.countP (fun e => contains u ((fun _ => false),e) (.y j)) +
      (C.length - degree C u) * ats.countP (fun e => contains u ((fun _ => false),e) (.y j)) := by
  simp only [inc,ext,List.countP_append]
  change ((C.flatMap fun c => st.map fun e => (c,e)).countP fun ce => contains u ((fun _ => false),ce.2) (.y j)) +
    ((avoid C u).flatMap fun c => ats.map fun e => (c,e)).countP (fun ce => contains u ((fun _ => false),ce.2) (.y j)) = _
  rw [count_product_right C st (fun e => contains u ((fun _ => false),e) (.y j)), count_product_right (avoid C u) ats (fun e => contains u ((fun _ => false),e) (.y j))]
  have h := count_complement C u
  rw [show (avoid C u).length = C.length - degree C u by omega]

theorem mem_product {C : List Copy} {es : List Edge} {ce : Copy × Edge}
    (h : ce ∈ C.flatMap (fun c => es.map fun e => (c,e))) :
    ce.1 ∈ C ∧ ce.2 ∈ es := by
  obtain ⟨c,hc,hm⟩ := List.mem_flatMap.mp h
  obtain ⟨e,he,rfl⟩ := List.mem_map.mp hm
  exact ⟨hc,he⟩

theorem ext_old (C : List Copy) (st ats : List Edge) (u v : Nat)
    (hs : ∀ e ∈ st, isStair e = true) (ha : ∀ e ∈ ats, isAttached e = true) :
    inc u (ext C st ats u) (.old v) =
      degree C v * st.length + (degree C v - codegree C v u) * ats.length +
        (if v = u then (C.length - degree C u) * ats.length else 0) := by
  have hst : ((C.flatMap fun c => st.map fun e => (c,e)).countP fun ce => contains u ce (.old v)) =
      degree C v * st.length := by
    unfold degree
    rw [← count_product_left C st (fun c => c v)]
    apply List.countP_congr
    intro ce h
    have he := hs ce.2 (mem_product h).2
    cases ee : ce.2 <;> simp [ee,isStair,contains] at *
  simp only [inc,ext,List.countP_append,hst]
  have hc := count_complement C u
  have hv := avoid_count C v u
  by_cases eq : v = u
  · subst v
    have hab : ((avoid C u).flatMap fun c => ats.map fun e => (c,e)).countP (fun ce => contains u ce (.old u)) =
          ((avoid C u).flatMap fun c => ats.map fun e => (c,e)).length := by
      apply List.countP_eq_length.mpr
      intro ce h
      have he := ha ce.2 (mem_product h).2
      cases ee : ce.2 <;> simp [ee,isAttached,contains] at *
    rw [hab,length_product,show (avoid C u).length = C.length - degree C u by omega]
    have hz := avoided_absent C u
    have : degree C u - codegree C u u = 0 := by omega
    simp [this]
  · have hab : ((avoid C u).flatMap fun c => ats.map fun e => (c,e)).countP (fun ce => contains u ce (.old v)) =
          degree (avoid C u) v * ats.length := by
      unfold degree
      rw [← count_product_left (avoid C u) ats (fun c => c v)]
      apply List.countP_congr
      intro ce h
      simp [contains,eq]
    rw [hab,show degree (avoid C u) v = degree C v - codegree C v u by omega]
    simp [eq]

-- Rearrangement of the old-copy formula, with all subtractions justified.
theorem old_formula_additive (C : List Copy) (st ats : List Edge) (u v : Nat)
    (hs : ∀ e ∈ st, isStair e = true) (ha : ∀ e ∈ ats, isAttached e = true) :
    inc u (ext C st ats u) (.old v) + codegree C v u * ats.length =
      (st.length + ats.length) * degree C v +
        (if v = u then (C.length - degree C u) * ats.length else 0) := by
  rw [ext_old C st ats u v hs ha]
  have h := avoid_count C v u
  have hle : codegree C v u ≤ degree C v := by omega
  rw [Nat.sub_mul, Nat.add_mul]
  have hmul := Nat.mul_le_mul_right ats.length hle
  rw [Nat.mul_comm st.length (degree C v), Nat.mul_comm ats.length (degree C v)]
  omega

theorem count_range_ge (n t : Nat) : (List.range n).countP (fun i => decide (t ≤ i)) = n - t := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.range_succ,List.countP_append,ih]
    by_cases h : t ≤ n <;> simp [h] <;> omega

theorem count_range_eq (n t : Nat) : (List.range n).countP (fun i => i == t) = if t < n then 1 else 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.range_succ,List.countP_append,ih]
    by_cases h : t = n
    · subst t; simp
    · have hne : n ≠ t := Ne.symm h
      by_cases hl : t < n <;> simp [hne,hl,show t < n+1 ↔ t < n by omega]

theorem staircase_types (n : Nat) : ∀ e ∈ staircase n, isStair e = true := by
  intro e he
  obtain ⟨i,hi,he⟩ := List.mem_flatMap.mp he
  obtain ⟨j,hj,h⟩ := List.mem_filterMap.mp he
  split at h
  · simp at h; subst e; rfl
  · simp at h

theorem attached_types (n : Nat) : ∀ e ∈ attached n, isAttached e = true := by
  intro e he
  obtain ⟨j,_,rfl⟩ := List.mem_map.mp he
  rfl

theorem attached_length (n : Nat) : (attached n).length = n := by simp [attached]

theorem attached_y (n u j : Nat) (hj : j < n) :
    (attached n).countP (fun e => contains u ((fun _ => false),e) (.y j)) = 1 := by
  simp [attached,List.countP_map,Function.comp_def,contains]
  calc
    (List.range n).countP (fun k => j == k) = (List.range n).countP (fun k => k == j) := by
      apply List.countP_congr
      intro k hk
      simp only [beq_iff_eq]; exact eq_comm
    _ = 1 := by rw [count_range_eq]; simp [hj]

-- The exact row sum in the staircase, independently of any old copies.
theorem row_count (n i : Nat) (hi : i < n) :
    ((List.range n).filterMap fun j => if n ≤ i+j+1 then some (Edge.stair i j) else none).length = i+1 := by
  rw [← List.countP_true]
  rw [List.countP_filterMap]
  have he : (List.range n).countP (fun j => (Option.map (fun _ => true) (if n ≤ i+j+1 then some (Edge.stair i j) else none)).getD false) =
      (List.range n).countP (fun j => decide (n-i-1 ≤ j)) := by
    apply List.countP_congr
    intro j hj
    by_cases h : n ≤ i+j+1 <;> simp [h] <;> omega
  rw [he,count_range_ge]
  omega

theorem sum_map_single (l : List Nat) (i c : Nat) :
    (l.map (fun k => if k = i then c else 0)).sum = l.countP (fun k => k == i) * c := by
  induction l with
  | nil => simp
  | cons k ks ih => by_cases h : k=i <;> simp [h,ih,Nat.add_mul,Nat.add_comm]

theorem staircase_x (n u i : Nat) (hi : i < n) :
    (staircase n).countP (fun e => contains u ((fun _ => false),e) (.x i)) = i+1 := by
  rw [staircase,List.countP_flatMap]
  have he : (List.range n).map ((List.countP (fun e => contains u ((fun _ => false),e) (.x i))) ∘
      (fun k => (List.range n).filterMap fun j => if n ≤ k+j+1 then some (Edge.stair k j) else none)) =
      (List.range n).map (fun k => if k=i then i+1 else 0) := by
    apply List.map_congr_left
    intro k hk
    by_cases h : k=i
    · subst k
      simp only [Function.comp_apply]
      rw [← row_count n i hi]
      apply List.countP_eq_length.mpr
      intro e he
      obtain ⟨j,hj,hj'⟩ := List.mem_filterMap.mp he
      split at hj'
      · simp at hj'; subst e; simp [contains]
      · simp at hj'
    · simp only [Function.comp_apply,h,ite_false]
      apply List.countP_eq_zero.mpr
      intro e he
      obtain ⟨j,hj,hj'⟩ := List.mem_filterMap.mp he
      split at hj'
      · simp at hj'; subst e; simp [contains,Ne.symm h]
      · simp at hj'
  rw [he,sum_map_single,count_range_eq]
  simp [hi]

theorem sum_map_indicator (l : List Nat) (p : Nat → Bool) :
    (l.map (fun k => if p k then 1 else 0)).sum = l.countP p := by
  induction l with
  | nil => simp
  | cons k ks ih => cases h : p k <;> simp [h,ih,Nat.add_comm]

theorem staircase_y (n u j : Nat) (hj : j < n) :
    (staircase n).countP (fun e => contains u ((fun _ => false),e) (.y j)) = j+1 := by
  rw [staircase,List.countP_flatMap]
  have he : (List.range n).map ((List.countP (fun e => contains u ((fun _ => false),e) (.y j))) ∘
      (fun i => (List.range n).filterMap fun k => if n ≤ i+k+1 then some (Edge.stair i k) else none)) =
      (List.range n).map (fun i => if n-i-1 ≤ j then 1 else 0) := by
    apply List.map_congr_left
    intro i hi
    simp only [Function.comp_apply,List.countP_filterMap]
    have he' : (List.range n).countP (fun k => (Option.map (fun e => contains u ((fun _ => false),e) (.y j))
        (if n ≤ i+k+1 then some (Edge.stair i k) else none)).getD false) =
        (List.range n).countP (fun k => (k == j) && decide (n ≤ i+j+1)) := by
      apply List.countP_congr
      intro k hk
      by_cases h : k=j
      · subst k; by_cases h' : n ≤ i+j+1 <;> simp [h',contains]
      · by_cases h' : n ≤ i+k+1 <;> simp [h,h',contains,Ne.symm h]
    rw [he']
    by_cases h : n ≤ i+j+1
    · simp [h,count_range_eq,hj,show n-i-1 ≤ j by omega]
    · simp [h,show ¬n-i-1 ≤ j by omega]
  rw [he]
  have he' : (List.range n).map (fun i => if n-i-1 ≤ j then 1 else 0) =
      (List.range n).map (fun i => if decide (n-j-1 ≤ i) then 1 else 0) := by
    apply List.map_congr_left
    intro i hi
    by_cases h : n-i-1 ≤ j <;> simp [h,show n-j-1 ≤ i ↔ n-i-1 ≤ j by omega]
  rw [he',sum_map_indicator,count_range_ge]
  omega

theorem sum_range_triangle (n : Nat) : 2 * ((List.range n).map (fun i => i+1)).sum = n*(n+1) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.range_succ,List.map_append,List.sum_append,Nat.mul_add,ih]
    simp [Nat.add_mul,Nat.mul_add,Nat.add_assoc,Nat.add_left_comm,Nat.add_comm,Nat.mul_comm]

theorem staircase_length (n : Nat) : 2*(staircase n).length = n*(n+1) := by
  rw [staircase,List.length_flatMap]
  have he : (List.range n).map (fun i => ((List.range n).filterMap fun j => if n ≤ i+j+1 then some (Edge.stair i j) else none).length) =
      (List.range n).map (fun i => i+1) := by
    apply List.map_congr_left
    intro i hi
    exact row_count n i (List.mem_range.mp hi)
  rw [he,sum_range_triangle]

theorem literal_staircase_x (C : List Copy) (n u i : Nat) (hi : i<n) :
    inc u (ext C (staircase n) (attached n) u) (.x i) = C.length*(i+1) := by
  rw [ext_x C (staircase n) (attached n) u i (attached_types n),staircase_x n u i hi]

theorem literal_staircase_y (C : List Copy) (n u j : Nat) (hj : j<n) :
    inc u (ext C (staircase n) (attached n) u) (.y j) = C.length*(j+1) + C.length - degree C u := by
  rw [ext_y,staircase_y n u j hj,attached_y n u j hj,Nat.mul_one]
  have h := count_complement C u
  omega

theorem literal_staircase_old (C : List Copy) (n u v : Nat) :
    inc u (ext C (staircase n) (attached n) u) (.old v) + codegree C v u * n =
      ((staircase n).length+n)*degree C v + (if v=u then (C.length-degree C u)*n else 0) := by
  simpa only [attached_length] using old_formula_additive C (staircase n) (attached n) u v (staircase_types n) (attached_types n)

#print axioms ext_total
#print axioms ext_old
#print axioms ext_x
#print axioms ext_y
#print axioms staircase_length
#print axioms literal_staircase_x
#print axioms literal_staircase_y
#print axioms literal_staircase_old
end PaletteAttachmentAgent78
