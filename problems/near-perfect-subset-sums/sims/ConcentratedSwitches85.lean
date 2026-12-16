import Std

namespace Agent85Switch

-- A difference cube. Its evaluation is the signed sum on the binary switch.
def eval {α : Type} (gs : List (α → α)) (f : α → Int) (x : α) : Int :=
  match gs with
  | [] => f x
  | g :: hs => eval hs f x - eval hs f (g x)

def commute {α : Type} (a b : α → α) : Prop := ∀ x, a (b x) = b (a x)

def invariant {α : Type} (q : Int) (a : α → α) (f : α → Int) : Prop :=
  ∀ x, q ∣ (f (a x) - f x)

theorem eval_invariant {α : Type} (q : Int) (a : α → α) (gs : List (α → α))
    (f : α → Int) (h : invariant q a f) (hc : ∀ g ∈ gs, commute a g) :
    invariant q a (eval gs f) := by
  induction gs with
  | nil => exact h
  | cons g hs ih =>
    have htail : ∀ k ∈ hs, commute a k := fun k hk => hc k (by simp [hk])
    have hcomm : commute a g := hc g (by simp)
    have hinv := ih htail
    intro x
    change q ∣ (eval hs f (a x) - eval hs f (g (a x))) -
      (eval hs f x - eval hs f (g x))
    rw [← hcomm x]
    have ha := hinv x
    have hb := hinv (g x)
    obtain ⟨u, hu⟩ := ha
    obtain ⟨v, hv⟩ := hb
    refine ⟨u - v, ?_⟩
    rw [Int.mul_sub]
    omega

theorem eval_kills {α : Type} (q : Int) (gs : List (α → α))
    (f : α → Int) (a : α → α) (ha : a ∈ gs) (hi : invariant q a f)
    (hc : ∀ g ∈ gs, commute a g) (x : α) : q ∣ eval gs f x := by
  induction gs generalizing x with
  | nil => simp at ha
  | cons g hs ih =>
    have htail : ∀ k ∈ hs, commute a k := fun k hk => hc k (by simp [hk])
    rcases List.mem_cons.mp ha with h | h
    · subst g
      have hinv := eval_invariant q a hs f hi htail x
      change q ∣ eval hs f x - eval hs f (a x)
      obtain ⟨z, hz⟩ := hinv
      refine ⟨-z, ?_⟩
      rw [Int.mul_neg]
      omega
    · change q ∣ eval hs f x - eval hs f (g x)
      obtain ⟨u, hu⟩ := ih h htail x
      obtain ⟨v, hv⟩ := ih h htail (g x)
      refine ⟨u-v, ?_⟩
      rw [hu, hv, Int.mul_sub]

theorem eval_add {α : Type} (gs : List (α → α)) (f g : α → Int) (x : α) :
    eval gs (fun y => f y + g y) x = eval gs f x + eval gs g x := by
  induction gs generalizing x with
  | nil => rfl
  | cons a hs ih =>
    simp only [eval, ih]
    omega

theorem eval_sum {α : Type} (gs : List (α → α)) (fs : List (α → Int)) (x : α) :
    eval gs (fun y => (fs.map (fun f => f y)).sum) x =
      (fs.map (fun f => eval gs f x)).sum := by
  induction fs with
  | nil =>
    simp only [List.map_nil, List.sum_nil]
    induction gs generalizing x with
    | nil => rfl
    | cons a hs ih => simp [eval, ih]
  | cons f hs ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [eval_add, ih]

theorem kills_sum {α : Type} (q : Int) (gs : List (α → α)) (fs : List (α → Int))
    (h : ∀ f ∈ fs, ∃ a ∈ gs, invariant q a f ∧ ∀ g ∈ gs, commute a g) (x : α) :
    q ∣ eval gs (fun y => (fs.map (fun f => f y)).sum) x := by
  rw [eval_sum]
  induction fs with
  | nil => simp
  | cons f hs ih =>
    obtain ⟨a, ha, hi, hc⟩ := h f (by simp)
    obtain ⟨u, hu⟩ := eval_kills q gs f a ha hi hc x
    obtain ⟨v, hv⟩ := ih (fun f hf => h f (by simp [hf]))
    refine ⟨u+v, ?_⟩
    simp only [List.map_cons, List.sum_cons]
    rw [hu, hv, Int.mul_add]

-- Literal signed vertex list, not just an abstract count recurrence.
def vertices {α : Type} (gs : List (α → α)) (x : α) : List (α × Bool) :=
  match gs with
  | [] => [(x, true)]
  | g :: hs => vertices hs x ++ (vertices hs (g x)).map (fun z => (z.1, !z.2))

def signed {α : Type} (f : α → Int) (z : α × Bool) : Int :=
  if z.2 then f z.1 else -(f z.1)

theorem sum_flip {α : Type} (f : α → Int) (zs : List (α × Bool)) :
    (zs.map (fun z => signed f (z.1, !z.2))).sum = -(zs.map (signed f)).sum := by
  induction zs with
  | nil => simp
  | cons z zs ih =>
    cases z with
    | mk x b =>
      cases b <;> simp only [List.map_cons, List.sum_cons, signed, Bool.not_false, Bool.not_true, ite_true, ite_false, Bool.false_eq_true] <;> simp only [signed] at ih <;> omega

theorem eval_vertices {α : Type} (gs : List (α → α)) (f : α → Int) (x : α) :
    eval gs f x = ((vertices gs x).map (signed f)).sum := by
  induction gs generalizing x with
  | nil => simp [eval, vertices, signed]
  | cons g hs ih =>
    simp only [eval, vertices, List.map_append, List.sum_append, List.map_map]
    rw [ih x, ih (g x)]
    change ((vertices hs x).map (signed f)).sum - ((vertices hs (g x)).map (signed f)).sum =
      ((vertices hs x).map (signed f)).sum + ((vertices hs (g x)).map (fun z => signed f (z.1, !z.2))).sum
    rw [sum_flip]
    omega

theorem vertices_length {α : Type} (gs : List (α → α)) (x : α) :
    (vertices gs x).length = 2^gs.length := by
  induction gs generalizing x with
  | nil => simp [vertices]
  | cons g hs ih => simp [vertices, ih, Nat.pow_succ]; omega

theorem count_complement {α : Type} (zs : List (α × Bool)) :
    zs.countP (fun z => z.2) + zs.countP (fun z => !z.2) = zs.length := by
  induction zs with
  | nil => simp
  | cons z zs ih =>
    cases z with
    | mk x b => cases b <;> simp [List.countP_cons, ih] <;> omega

theorem count_independent {α : Type} (gs : List (α → α)) (x y : α) :
    (vertices gs x).countP (fun z => z.2) = (vertices gs y).countP (fun z => z.2) := by
  induction gs generalizing x y with
  | nil => simp [vertices]
  | cons g hs ih =>
    simp only [vertices, List.countP_append, List.countP_map, Function.comp_def]
    have h1 := ih x y
    have h2 := ih (g x) (g y)
    have h3 := count_complement (vertices hs (g x))
    have h4 := count_complement (vertices hs (g y))
    rw [vertices_length] at h3 h4
    omega

theorem balanced {α : Type} (g : α → α) (gs : List (α → α)) (x : α) :
    (vertices (g::gs) x).countP (fun z => z.2) = 2^gs.length ∧
    (vertices (g::gs) x).countP (fun z => !z.2) = 2^gs.length := by
  have h := count_independent gs x (g x)
  have h2 := count_complement (vertices gs (g x))
  have h3 := count_complement (vertices (g::gs) x)
  rw [vertices_length] at h2 h3
  simp only [List.length_cons, Nat.pow_succ] at h3
  have hpos : (vertices (g::gs) x).countP (fun z => z.2) = 2^gs.length := by
    simp only [vertices, List.countP_append, List.countP_map, Function.comp_def]
    omega
  exact ⟨hpos, by omega⟩

-- Finite pigeonhole with literal finite types.
theorem pigeonhole {n m : Nat} (f : Fin n → Fin m) (h : m < n) :
    ∃ a b, a ≠ b ∧ f a = f b := by
  apply Classical.byContradiction
  intro hn
  have hinj : ∀ a b, f a = f b → a = b := by
    intro a b hab
    apply Classical.byContradiction
    intro hne
    exact hn ⟨a,b,hne,hab⟩
  have hnodup : ((List.finRange n).map f).Nodup := by
    unfold List.Nodup
    rw [List.pairwise_map]
    exact (List.nodup_finRange n).imp (fun hab hfab => hab (hinj _ _ hfab))
  have hs : (List.finRange n).map f ⊆ List.finRange m := by
    intro a ha
    exact List.mem_finRange a
  have hle := hnodup.length_le_of_subset hs
  simp only [List.length_map, List.length_finRange] at hle
  omega

-- Literal new C73 profile. All five extras are indexed, including the two zeros.
def extras : List Nat := [0,0,1,14,58]
def coefficients : List Int := [28,3,18,20,29,-8,2,-67,24,3,36,-3,-21,2,13,-41,6,28,-28,4,-2,-26,25,25,-6,25,-8,-12,33,1,-15,5,8,14,43,-31]
def positive : List Nat := [4,7,8,15,17,18,20,24,29,32,36,39,45,50,52,54,55,57,63]
def negative : List Nat := [10,16,19,22,23,25,28,34,35,37,43,44,49,60,61,62,66,67,70]
def vector (x : Nat) : Int := (if positive.contains x then 1 else 0) - (if negative.contains x then 1 else 0)
def subsetOf (mask : Nat) : List Nat := ((List.range 5).filter (fun k => mask.testBit k)).map (fun k => extras[k]!)
def row (u x : Nat) : Int := ((List.range 32).map (fun mask =>
  let t := subsetOf mask
  if ((39-t.length)*x+t.sum)%73 = u then (if t.length%2=0 then (1:Int) else -1) else 0)).sum
def combination (x : Nat) : Int := ((List.range 36).map (fun i => coefficients[i]! * row (i+1) x)).sum

def certOK : Bool :=
  (List.range 73).all (fun x => combination x == 73 * vector x) &&
  extras.all (fun x => vector x == 0) &&
  positive.length == negative.length && positive.length == 19 &&
  (positive.sum : Int) - (negative.sum : Int) == -146 &&
  positive.all (fun x => !negative.contains x && x < 73) &&
  negative.all (fun x => x < 73) &&
  positive.Nodup && negative.Nodup

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem literal_certificate : certOK = true := by decide

theorem complementary_bezout :
  (-(76610100025893315863:Int))*73 + 15*372835820126014137200 = 1 := by decide

#print axioms eval_invariant
#print axioms eval_kills
#print axioms eval_add
#print axioms eval_sum
#print axioms kills_sum
#print axioms eval_vertices
#print axioms vertices_length
#print axioms balanced
#print axioms pigeonhole
#print axioms literal_certificate
#print axioms complementary_bezout
end Agent85Switch
