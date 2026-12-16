import Std
namespace GewirtzExact34

abbrev V := Fin 56

def blocks : Array Nat := #[1656,1926,6246,6552,27808,29504,43532,46098,49364,49450,73930,74036,84498,87052,101696,103072,140357,151683,165937,197385,272643,279077,296073,331857,395968,398624,417816,491526,533137,542793,561413,590883,655532,655698,706048,735232,789524,791050,827488,868736,1060905,1066257,1081923,1116293,1182730,1184276,1220992,1261664,1310898,1311052,1366016,1385984,1575712,1578176,1597446,1671192]

def adj (i j : V) : Bool := i != j && (blocks[i.val]! &&& blocks[j.val]!) == 0

def M (i j : V) : Int := if i == j || adj i j then 1 else 0

def U : List V := List.finRange 56

def S {α : Type} : List α → (α → Int) → Int
  | [], _ => 0
  | x :: xs, f => f x + S xs f

@[simp] theorem S_nil {α : Type} (f : α → Int) : S [] f = 0 := rfl
@[simp] theorem S_cons {α : Type} (x : α) (xs : List α) (f : α → Int) : S (x::xs) f = f x + S xs f := rfl

theorem S_congr {α : Type} (l : List α) (f g : α → Int) (h : ∀ x ∈ l, f x = g x) : S l f = S l g := by
  induction l with
  | nil => rfl
  | cons x xs ih =>
    rw [S_cons, S_cons, h x (by simp), ih (fun y hy => h y (by simp [hy]))]

theorem S_add {α : Type} (l : List α) (f g : α → Int) : S l (fun x => f x + g x) = S l f + S l g := by
  induction l with
  | nil => simp
  | cons x xs ih => simp only [S_cons, ih]; omega

theorem S_scale {α : Type} (l : List α) (k : Int) (f : α → Int) : S l (fun x => k*f x) = k*S l f := by
  induction l with
  | nil => simp
  | cons x xs ih => simp only [S_cons, ih]; grind

theorem S_const {α : Type} (l : List α) (k : Int) : S l (fun _ => k) = (l.length : Int)*k := by
  induction l with
  | nil => simp
  | cons x xs ih => simp only [S_cons, List.length_cons, ih, Int.natCast_succ]; grind

theorem S_le {α : Type} (l : List α) (f g : α → Int) (h : ∀ x ∈ l, f x ≤ g x) : S l f ≤ S l g := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hs := ih (fun y hy => h y (by simp [hy]))
    simp only [S_cons]
    omega

theorem S_swap {α β : Type} (l : List α) (m : List β) (f : α → β → Int) :
    S l (fun x => S m (f x)) = S m (fun y => S l (fun x => f x y)) := by
  induction l with
  | nil => simp only [S_nil]; rw [S_const]; simp
  | cons x xs ih =>
    simp only [S_cons, ih]
    rw [S_add]

def dot (i j : V) : Int := S U (fun x => M i x * M j x)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem dot_exact (i j : V) : dot i j = if i=j then 11 else 2 := by decide +revert

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem row_sum (i : V) : S U (M i) = 11 := by decide +revert

def c (a : List V) (x : V) : Int := S a (fun i => M i x)

theorem cross (i : V) (a : List V) : S U (fun x => M i x * c a x) = S a (dot i) := by
  induction a with
  | nil => simp only [c, S_nil, Int.mul_zero]; rw [S_const]; simp
  | cons j js ih =>
    have h : ∀ x, M i x * c (j::js) x = M i x*M j x + M i x*c js x := by
      intro x; simp [c, Int.mul_add]
    rw [S_congr U _ _ (fun x _ => h x), S_add, ih]
    rfl

theorem moment1 (a : List V) : S U (c a) = 11*(a.length : Int) := by
  have h := S_swap a U M
  have h' : S U (c a) = S a (fun _ => 11) := by
    rw [show S U (c a) = S a (fun i => S U (M i)) from h.symm]
    exact S_congr a _ _ (fun i _ => row_sum i)
  rw [h', S_const]
  grind

theorem moment2 (a : List V) (h : a.Nodup) : S U (fun x => c a x * c a x) = 2*(a.length : Int)*(a.length : Int)+9*(a.length : Int) := by
  induction a with
  | nil => simp only [c, S_nil, List.length_nil, Int.natCast_zero, Int.mul_zero, Int.add_zero]; rw [S_const]; simp
  | cons i is ih =>
    have hn := List.nodup_cons.mp h
    have hi := ih hn.2
    have hc : S U (fun x => M i x * c is x) = 2*(is.length : Int) := by
      rw [cross, S_congr is _ (fun _ => 2) (fun j hj => by rw [dot_exact]; have hij : i ≠ j := fun e => hn.1 (e ▸ hj); simp [hij]), S_const]
      grind
    have he : ∀ x, c (i::is) x*c (i::is) x = M i x*M i x + (2*(M i x*c is x) + c is x*c is x) := by
      intro x
      simp only [c, S_cons]
      grind
    rw [S_congr U _ _ (fun x _ => he x), S_add, S_add, S_scale, hc, hi]
    change dot i i + (2 * (2 * (is.length : Int)) + (2 * (is.length : Int) * (is.length : Int) + 9 * (is.length : Int))) = _
    rw [dot_exact, ite_eq_left rfl]
    simp only [List.length_cons, Int.natCast_succ]
    grind

-- Membership is counted exactly once by a duplicate-free list.
def delta (i j : V) : Int := if i=j then 1 else 0

theorem member_sum (b : List V) (hb : b.Nodup) (x : V) : S b (fun i => delta i x) = if x ∈ b then 1 else 0 := by
  induction b with
  | nil => simp
  | cons i is ih =>
    have h := List.nodup_cons.mp hb
    rw [S_cons, ih h.2]
    simp only [List.mem_cons, delta]
    by_cases e : i=x
    · subst x; simp [h.1]
    · have e' : x ≠ i := Ne.symm e
      simp [e,e']

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem delta_row (i : V) : S U (delta i) = 1 := by decide +revert

theorem membership_total (b : List V) (hb : b.Nodup) : S U (fun x => if x ∈ b then 1 else 0) = (b.length : Int) := by
  rw [S_congr U _ (fun x => S b (fun i => delta i x)) (fun x _ => (member_sum b hb x).symm)]
  rw [← S_swap b U delta, S_congr b _ (fun _ => 1) (fun x _ => delta_row x), S_const]
  simp

theorem consecutive_nonneg (x k : Int) : 0 ≤ (x-k)*(x-k-1) := by
  by_cases h : x ≤ k
  · have hh := Int.mul_nonneg (show 0 ≤ k-x by omega) (show 0 ≤ k+1-x by omega)
    grind
  · exact Int.mul_nonneg (by omega) (by omega)

theorem sum_poly {α : Type} (l : List α) (f : α → Int) (k : Int) :
    S l (fun x => (f x-k)*(f x-k-1)) = S l (fun x => f x*f x) - (2*k+1)*S l f + (l.length : Int)*k*(k+1) := by
  induction l with
  | nil => simp
  | cons x xs ih => simp only [S_cons, ih, List.length_cons, Int.natCast_succ]; grind

def Anti (a b : List V) : Prop := ∀ i ∈ a, ∀ j ∈ b, M i j = 0

theorem c_zero (a : List V) (x : V) (h : ∀ i ∈ a, M i x = 0) : c a x = 0 := by
  rw [c, S_congr a _ (fun _ => 0) (fun i hi => h i hi), S_const]
  simp

theorem integer_bound (a b : List V) (ha : a.Nodup) (hb : b.Nodup) (hab : Anti a b) (k : Int) :
    (2*k+1)*11*(a.length : Int) ≤ 2*(a.length : Int)*(a.length : Int)+9*(a.length : Int)+(56-(b.length : Int))*k*(k+1) := by
  have hp := S_le U (fun x => (k*(k+1))*(if x ∈ b then 1 else 0)) (fun x => (c a x-k)*(c a x-k-1)) (by
    intro x hx
    by_cases hxb : x ∈ b
    · have hz := c_zero a x (fun i hi => hab i hi x hxb)
      simp only [hxb, ite_true, hz, Int.mul_one]
      grind
    · simp only [hxb, ite_false, Int.mul_zero]
      exact consecutive_nonneg (c a x) k)
  rw [S_scale, membership_total b hb, sum_poly, moment1, moment2 a ha] at hp
  have hu : U.length = 56 := by decide
  rw [hu] at hp
  grind

-- A finite check of the integer moment inequalities, not a search over vertex sets.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem numeric_bound (a b : Fin 57) (ht : a.val+b.val ≤ 56) (hle : a.val ≤ b.val)
    (hbal : b.val ≤ 2*a.val)
    (h2 : 55*(a.val : Int) ≤ 2*(a.val : Int)*(a.val : Int)+9*(a.val : Int)+(56-(b.val : Int))*6)
    (h3 : 77*(a.val : Int) ≤ 2*(a.val : Int)*(a.val : Int)+9*(a.val : Int)+(56-(b.val : Int))*12)
    (h4 : 99*(a.val : Int) ≤ 2*(a.val : Int)*(a.val : Int)+9*(a.val : Int)+(56-(b.val : Int))*20) : a.val+b.val ≤ 24 := by decide +revert

theorem ordered_antipair (a b : List V) (ha : a.Nodup) (hb : b.Nodup) (hab : Anti a b)
    (ht : a.length+b.length ≤ 56) (hle : a.length ≤ b.length) (hbal : b.length ≤ 2*a.length) : a.length+b.length ≤ 24 := by
  have h2 := integer_bound a b ha hb hab 2
  have h3 := integer_bound a b ha hb hab 3
  have h4 := integer_bound a b ha hb hab 4
  have e2 : (2*(2:Int)+1)*11 = 55 := by decide
  have e3 : (2*(3:Int)+1)*11 = 77 := by decide
  have e4 : (2*(4:Int)+1)*11 = 99 := by decide
  let x : Fin 57 := ⟨a.length, by omega⟩
  let y : Fin 57 := ⟨b.length, by omega⟩
  apply numeric_bound x y ht hle hbal <;> dsimp [x,y] <;> grind

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem M_symm (i j : V) : M i j = M j i := by decide +revert

theorem antipair (a b : List V) (ha : a.Nodup) (hb : b.Nodup) (hab : Anti a b)
    (ht : a.length+b.length ≤ 56) (hbal1 : a.length ≤ 2*b.length) (hbal2 : b.length ≤ 2*a.length) : a.length+b.length ≤ 24 := by
  by_cases h : a.length ≤ b.length
  · exact ordered_antipair a b ha hb hab ht h hbal2
  · have h' : Anti b a := fun i hi j hj => (M_symm i j).trans (hab j hj i hi)
    have := ordered_antipair b a hb ha h' (by omega) (by omega) hbal1
    omega


theorem Anti_symm {a b : List V} (h : Anti a b) : Anti b a :=
  fun i hi j hj => (M_symm i j).trans (h j hj i hi)

-- A greedy prefix when every block is strictly smaller than one third.
theorem prefix_split (cs : List (List V)) (r t : Nat)
    (hsmall : ∀ c ∈ cs, 3*c.length < r) (ht : 3*t < r)
    (hall : r ≤ 3*(t+cs.flatten.length)) :
    ∃ a b : List (List V), cs = a++b ∧ r ≤ 3*(t+a.flatten.length) ∧ 3*(t+a.flatten.length) ≤ 2*r := by
  induction cs generalizing t with
  | nil => simp at hall; omega
  | cons c cs ih =>
    have hc := hsmall c (by simp)
    by_cases h : r ≤ 3*(t+c.length)
    · refine ⟨[c],cs,by simp,?_,?_⟩ <;> simp <;> omega
    · have hrest : ∀ d ∈ cs, 3*d.length < r := fun d hd => hsmall d (by simp [hd])
      have hh : r ≤ 3*(t+c.length+cs.flatten.length) := by simpa [List.flatten_cons,List.length_append,Nat.add_assoc] using hall
      obtain ⟨a,b,he,ha,hb⟩ := ih (t+c.length) hrest (by omega) hh
      refine ⟨c::a,b,?_,?_,?_⟩
      · rw [he]; rfl
      · simp only [List.flatten_cons,List.length_append]; omega
      · simp only [List.flatten_cons,List.length_append]; omega

-- Either a single block has size in [r/3,2r/3], or use the greedy prefix.
theorem group_blocks (cs : List (List V)) (hr : 0 < cs.flatten.length)
    (hsize : ∀ c ∈ cs, 3*c.length ≤ 2*cs.flatten.length) :
    ∃ a b : List (List V), cs.Perm (a++b) ∧ cs.flatten.length ≤ 3*a.flatten.length ∧ 3*a.flatten.length ≤ 2*cs.flatten.length := by
  by_cases hm : ∃ c ∈ cs, cs.flatten.length ≤ 3*c.length
  · obtain ⟨c,hc,h⟩ := hm
    refine ⟨[c],cs.erase c,?_,?_,?_⟩
    · exact List.perm_cons_erase hc
    · simpa using h
    · simpa using hsize c hc
  · have hs : ∀ c ∈ cs, 3*c.length < cs.flatten.length := by
      intro c hc
      exact Nat.lt_of_not_ge (fun hn => hm ⟨c,hc,hn⟩)
    obtain ⟨a,b,h,ha,hb⟩ := prefix_split cs cs.flatten.length 0 hs (by omega) (by omega)
    exact ⟨a,b,by rw [h],by simpa using ha,by simpa using hb⟩

theorem nodup_length (l : List V) (hl : l.Nodup) : l.length ≤ 56 := by
  have h := S_le U (fun x => if x ∈ l then 1 else 0) (fun _ => 1) (by intro x _; split <;> omega)
  rw [membership_total l hl, S_const] at h
  have hu : U.length=56 := by decide
  rw [hu] at h
  omega

-- This form allows a decomposition into nonconnected blocks; the exact
-- connected components are one possible decomposition, and any anticomplete
-- decomposition into small blocks implies the original component-size bound.
def WellSplits (s : List V) : Prop := ∃ cs : List (List V),
    (s++cs.flatten).Perm U ∧ cs.Pairwise Anti ∧
    ∀ c ∈ cs, c.length ≤ (cs.flatten.length+1)/2

theorem residual_le_24 (cs : List (List V)) (hn : cs.flatten.Nodup)
    (hp : cs.Pairwise Anti) (hsize : ∀ c ∈ cs, c.length ≤ (cs.flatten.length+1)/2) : cs.flatten.length ≤ 24 := by
  by_cases hlarge : cs.flatten.length ≤ 24
  · exact hlarge
  · have hr : 25 ≤ cs.flatten.length := by omega
    obtain ⟨a,b,hperm,ha,hb⟩ := group_blocks cs (by omega) (by intro c hc; have := hsize c hc; omega)
    have hf := hperm.flatten
    rw [List.flatten_append] at hf
    have hnd := List.nodup_append.mp (hf.nodup hn)
    have hpair := List.pairwise_append.mp (hperm.pairwise hp Anti_symm)
    have hab : Anti a.flatten b.flatten := by
      intro i hi j hj
      obtain ⟨p,hp',hip⟩ := List.mem_flatten.mp hi
      obtain ⟨q,hq',hjq⟩ := List.mem_flatten.mp hj
      exact hpair.2.2 p hp' q hq' i hip j hjq
    have hlen := hf.length_eq
    rw [List.length_append] at hlen
    have h56 := nodup_length cs.flatten hn
    have hh := antipair a.flatten b.flatten hnd.1 hnd.2.1 hab (by omega) (by omega) (by omega)
    omega

theorem wellSplits_lower (s : List V) (h : WellSplits s) : 32 ≤ s.length := by
  obtain ⟨cs,hp,hcross,hsize⟩ := h
  have hnd : (s++cs.flatten).Nodup := hp.symm.nodup (List.nodup_finRange 56)
  have hr := residual_le_24 cs (List.nodup_append.mp hnd).2.1 hcross hsize
  have hh := hp.length_eq
  rw [List.length_append] at hh
  have hu : U.length=56 := by decide
  rw [hu] at hh
  omega

-- Exact upper witness: six pairwise anticomplete induced 4-cycles.
def witness : List (List V) := [[0,30,44,39],[1,29,25,55],[3,34,49,31],[9,19,36,53],[13,22,33,52],[14,32,41,37]]
def removed : List V := U.filter (fun x => !witness.flatten.contains x)

instance (a b : List V) : Decidable (Anti a b) := by
  unfold Anti
  infer_instance

set_option maxRecDepth 10000 in
theorem witness_perm : (removed++witness.flatten).Perm U := by
  rw [List.perm_iff_count]
  decide

set_option maxRecDepth 10000 in
theorem witness_cross : witness.Pairwise Anti := by decide

theorem witness_sizes : ∀ c ∈ witness, c.length ≤ (witness.flatten.length+1)/2 := by decide

theorem witness_removed : removed.length = 32 := by decide

theorem wellSplits_exact : (∃ s : List V, WellSplits s ∧ s.length=32) ∧ (∀ s : List V, WellSplits s → 32 ≤ s.length) :=
  ⟨⟨removed,⟨witness,witness_perm,witness_cross,witness_sizes⟩,witness_removed⟩,wellSplits_lower⟩

-- Independent matching definition: no two selected endpoints coincide.
def Matching (es : List (V × V)) : Prop :=
  (es.flatMap (fun e => [e.1,e.2])).Nodup ∧ ∀ e ∈ es, adj e.1 e.2 = true

def perfect : List (V × V) := [(0,54),(1,55),(2,51),(3,47),(4,49),(5,48),(6,53),(7,19),(8,44),(9,45),(10,52),(11,42),(12,46),(13,38),(14,40),(15,41),(16,39),(17,36),(18,37),(20,34),(21,35),(22,33),(23,32),(24,31),(25,43),(26,30),(27,29),(28,50)]

theorem matching_endpoints (es : List (V × V)) : (es.flatMap (fun e => [e.1,e.2])).length = 2*es.length := by
  induction es with
  | nil => simp
  | cons e es ih => simp [ih]; omega

theorem matching_upper (es : List (V × V)) (h : Matching es) : es.length ≤ 28 := by
  have hlen := nodup_length _ h.1
  rw [matching_endpoints] at hlen
  omega

theorem perfect_valid : Matching perfect ∧ perfect.length=28 := by
  unfold Matching
  decide

theorem adj_irrefl (i : V) : adj i i = false := by simp [adj]

theorem adj_symm (i j : V) : adj i j = adj j i := by
  by_cases h : i = j
  · subst j; rfl
  · have h1 : (i != j) = true := bne_iff_ne.mpr h
    have h2 : (j != i) = true := bne_iff_ne.mpr (Ne.symm h)
    simp [adj,h1,h2,Nat.and_comm]

theorem M_self (i : V) : M i i = 1 := by simp [M]

theorem M_of_adj {i j : V} (h : adj i j = true) : M i j = 1 := by simp [M,h]

theorem M_nonneg (i j : V) : 0 ≤ M i j := by unfold M; split <;> omega

theorem triangleFree (i j k : V) : ¬ (adj i j = true ∧ adj j k = true ∧ adj k i = true) := by
  intro ⟨hij,hjk,hki⟩
  have ne_of_adj : ∀ a b : V, adj a b = true → a ≠ b := by
    intro a b h e
    subst b
    rw [adj_irrefl] at h
    contradiction
  have nij := ne_of_adj i j hij
  have njk := ne_of_adj j k hjk
  have nki := ne_of_adj k i hki
  have hb : ([i,j,k] : List V).Nodup := by simp [nij,njk,Ne.symm nki]
  have hji := (adj_symm j i).trans hij
  have hik := (adj_symm i k).trans hki
  have h := S_le U (fun x => if x ∈ ([i,j,k] : List V) then 1 else 0) (fun x => M i x*M j x) (by
    intro x hx
    by_cases hm : x ∈ ([i,j,k] : List V)
    · simp only [hm,ite_true]
      simp only [List.mem_cons,List.not_mem_nil,or_false] at hm
      rcases hm with e|e|e <;> subst x <;> simp [M_self,M_of_adj hij,M_of_adj hji,M_of_adj hjk,M_of_adj hik]
    · simp only [hm,ite_false]
      exact Int.mul_nonneg (M_nonneg i x) (M_nonneg j x))
  rw [membership_total _ hb,show S U (fun x => M i x*M j x)=dot i j from rfl,dot_exact] at h
  simp [nij] at h

-- The exact original inequality fails on this finite triangle-free graph.
theorem disproof : (∀ i j k : V, ¬ (adj i j = true ∧ adj j k = true ∧ adj k i = true)) ∧
    (∃ es, Matching es ∧ es.length=28) ∧ (∀ es, Matching es → es.length≤28) ∧
    (∃ s, WellSplits s ∧ s.length=32) ∧ (∀ s, WellSplits s → 32≤s.length) :=
  ⟨triangleFree,⟨perfect,perfect_valid⟩,matching_upper,wellSplits_exact.1,wellSplits_exact.2⟩

#print axioms dot_exact
#print axioms integer_bound
#print axioms numeric_bound
#print axioms residual_le_24
#print axioms wellSplits_exact
#print axioms disproof
end GewirtzExact34
