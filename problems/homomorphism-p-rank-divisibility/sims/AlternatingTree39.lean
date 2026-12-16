import Lean

/-! All-size combinatorial obstruction underlying the prescribed-order theorem.
    Number-field and finite-group existence arguments are in the manuscript. -/
namespace AlternatingTree39

def next (i : Fin 3) : Fin 3 := Fin.ofNat 3 (i.val + 1)
def prev (i : Fin 3) : Fin 3 := Fin.ofNat 3 (i.val + 2)

theorem prev_next : forall i : Fin 3, prev (next i) = i := by decide
theorem next_prev : forall i : Fin 3, next (prev i) = i := by decide
theorem prev_ne : forall i : Fin 3, prev i ≠ i := by decide
theorem prev_ne_next : forall i : Fin 3, prev i ≠ next i := by decide

variable {V : Type}

def bucket (layer : V -> Fin 3) (inside : V -> Bool) (x : V) : Fin 3 :=
  if inside x then layer x else prev (layer x)

def goodArc (layer : V -> Fin 3) (x y : V) : Prop := layer y = next (layer x)

def oriented (inside : V -> Bool) (arcs : List (V × V)) : Prop :=
  forall x y, (x,y) ∈ arcs -> inside x = true ∧ inside y = false

def undirected (arcs : List (V × V)) (x y : V) : Prop :=
  (x,y) ∈ arcs ∨ (y,x) ∈ arcs

inductive Walk (e : V -> V -> Prop) : V -> V -> Prop where
  | refl (a : V) : Walk e a a
  | step {a b c : V} : Walk e a b -> e b c -> Walk e a c

def connected (arcs : List (V × V)) : Prop := forall x y, Walk (undirected arcs) x y

theorem good_arc_bucket {layer : V -> Fin 3} {inside : V -> Bool}
    {arcs : List (V × V)} (hor : oriented inside arcs)
    (hg : forall x y, (x,y) ∈ arcs -> goodArc layer x y)
    {x y : V} (h : (x,y) ∈ arcs) : bucket layer inside x = bucket layer inside y := by
  have hx := hor x y h
  have hy := hg x y h
  simp [bucket, hx.1, hx.2, goodArc] at *
  rw [hy, prev_next]

theorem walk_bucket {layer : V -> Fin 3} {inside : V -> Bool}
    {arcs : List (V × V)} (hor : oriented inside arcs)
    (hg : forall x y, (x,y) ∈ arcs -> goodArc layer x y)
    {x y : V} (w : Walk (undirected arcs) x y) : bucket layer inside x = bucket layer inside y := by
  induction w with
  | refl => rfl
  | step w e ih =>
    apply ih.trans
    rcases e with e | e
    · exact good_arc_bucket hor hg e
    · exact (good_arc_bucket hor hg e).symm

theorem bucket_layer {layer : V -> Fin 3} {inside : V -> Bool} (x : V) :
    layer x = bucket layer inside x ∨ layer x = next (bucket layer inside x) := by
  cases h : inside x with
  | false => right; simp [bucket, h, next_prev]
  | true => left; simp [bucket, h]

/-- Every connected bipartitely oriented graph on all three layers contains
    an arc that is not a cyclic-successor arc. Trees are a special case. -/
theorem bad_arc_exists {layer : V -> Fin 3} {inside : V -> Bool}
    {arcs : List (V × V)} (hs : forall j : Fin 3, Exists fun x => layer x = j)
    (hor : oriented inside arcs) (hc : connected arcs) :
    Exists fun x => Exists fun y => (x,y) ∈ arcs ∧ ¬ goodArc layer x y := by
  classical
  by_cases hn : Exists fun x => Exists fun y => (x,y) ∈ arcs ∧ ¬ goodArc layer x y
  · exact hn
  exfalso
  have hg : forall x y, (x,y) ∈ arcs -> goodArc layer x y := by
    intro x y he
    by_cases hgood : goodArc layer x y
    · exact hgood
    · exact False.elim (hn ⟨x,y,he,hgood⟩)
  obtain ⟨a, _⟩ := hs 0
  let j := bucket layer inside a
  obtain ⟨b, hb⟩ := hs (prev j)
  have heq : bucket layer inside a = bucket layer inside b := walk_bucket hor hg (hc a b)
  have hbl := bucket_layer (layer := layer) (inside := inside) b
  change j = bucket layer inside b at heq
  rw [hb, ← heq] at hbl
  rcases hbl with h | h
  · exact (prev_ne j) h
  · exact (prev_ne_next j) h

/-- Exact source-vertex contribution: lcm of the orders on its outgoing arcs. -/
def ordersAt {n : Nat} (ord : Fin n -> Fin n -> Nat)
    (arcs : List (Fin n × Fin n)) (x : Fin n) : List Nat :=
  (arcs.filter fun a => a.1 == x).map fun a => ord a.1 a.2

def weight {n : Nat} (ord : Fin n -> Fin n -> Nat)
    (inside : Fin n -> Bool) (arcs : List (Fin n × Fin n)) : Nat :=
  ((List.finRange n).map fun x =>
    if inside x then (ordersAt ord arcs x).foldl Nat.lcm 1 else 1).prod

theorem dvd_foldl_lcm_init (d init : Nat) (xs : List Nat) (h : d ∣ init) :
    d ∣ xs.foldl Nat.lcm init := by
  induction xs generalizing init with
  | nil => exact h
  | cons x xs ih =>
    exact ih (init.lcm x) (Nat.dvd_trans h (Nat.dvd_lcm_left init x))

theorem dvd_foldl_lcm_mem (d init x : Nat) (xs : List Nat)
    (hm : x ∈ xs) (hd : d ∣ x) : d ∣ xs.foldl Nat.lcm init := by
  induction xs generalizing init with
  | nil => simp at hm
  | cons y ys ih =>
    rcases List.mem_cons.mp hm with rfl | htail
    · exact dvd_foldl_lcm_init d (init.lcm x) ys (Nat.dvd_trans hd (Nat.dvd_lcm_right init x))
    · exact ih (init.lcm y) htail

theorem dvd_prod_of_mem (d x : Nat) (xs : List Nat) (hm : x ∈ xs) (hd : d ∣ x) :
    d ∣ xs.prod := by
  induction xs with
  | nil => simp at hm
  | cons y ys ih =>
    rw [List.prod_cons]
    rcases List.mem_cons.mp hm with rfl | htail
    · exact Nat.dvd_trans hd (Nat.dvd_mul_right x ys.prod)
    · exact Nat.dvd_trans (ih htail) (Nat.dvd_mul_left ys.prod y)

/-- Exact all-size weight divisibility: the product of outgoing lcms of
    any connected alternating tree is divisible by d under the cyclic
    three-layer directed-order pattern. -/
theorem all_tree_weights_divisible {n d : Nat} (layer : Fin n -> Fin 3)
    (inside : Fin n -> Bool) (ord : Fin n -> Fin n -> Nat)
    (arcs : List (Fin n × Fin n))
    (hs : forall j : Fin 3, Exists fun x => layer x = j)
    (hor : oriented inside arcs) (hc : connected arcs)
    (hd : forall x y, ¬ goodArc layer x y -> d ∣ ord x y) :
    d ∣ weight ord inside arcs := by
  obtain ⟨x,y,hxy,hbad⟩ := bad_arc_exists hs hor hc
  have hm : ord x y ∈ ordersAt ord arcs x := by
    unfold ordersAt
    apply List.mem_map.mpr
    refine ⟨(x,y), ?_, rfl⟩
    exact List.mem_filter.mpr ⟨hxy, by simp⟩
  have hw := dvd_foldl_lcm_mem d 1 (ord x y) (ordersAt ord arcs x) hm (hd x y hbad)
  have hx := (hor x y hxy).1
  have hmem : (ordersAt ord arcs x).foldl Nat.lcm 1 ∈
      (List.finRange n).map (fun z => if inside z then (ordersAt ord arcs z).foldl Nat.lcm 1 else 1) := by
    apply List.mem_map.mpr
    exact ⟨x, List.mem_finRange x, by simp [hx]⟩
  exact dvd_prod_of_mem d _ _ hmem hw

/-- If every possible tree weight is a multiple of d and a star has weight
    exactly d, the ideal generator gcd(m,all weights) is d. -/
theorem gcd_fold_exact (m d : Nat) (ws : List Nat) (hm : d ∣ m)
    (hdiv : forall w, w ∈ ws -> d ∣ w) (hstar : d ∈ ws) :
    ws.foldl Nat.gcd m = d := by
  have lower : forall (xs : List Nat) (z : Nat), d ∣ z ->
      (forall w, w ∈ xs -> d ∣ w) -> d ∣ xs.foldl Nat.gcd z := by
    intro xs
    induction xs with
    | nil => intro z hz _; exact hz
    | cons x xs ih =>
      intro z hz hh
      exact ih (z.gcd x) (Nat.dvd_gcd hz (hh x (by simp))) (fun w hw => hh w (by simp [hw]))
  have upperInit : forall (xs : List Nat) (z : Nat), xs.foldl Nat.gcd z ∣ z := by
    intro xs
    induction xs with
    | nil => intro z; exact Nat.dvd_refl z
    | cons x xs ih => intro z; exact Nat.dvd_trans (ih (z.gcd x)) (Nat.gcd_dvd_left z x)
  have upper : forall (xs : List Nat) (z : Nat), d ∈ xs -> xs.foldl Nat.gcd z ∣ d := by
    intro xs
    induction xs with
    | nil => intro z h; simp at h
    | cons x xs ih =>
      intro z h
      rcases List.mem_cons.mp h with rfl | htail
      · exact Nat.dvd_trans (upperInit xs (z.gcd d)) (Nat.gcd_dvd_right z d)
      · exact ih (z.gcd x) htail
  exact Nat.dvd_antisymm (upper ws m hstar) (lower ws m hm hdiv)

#print axioms bad_arc_exists
#print axioms all_tree_weights_divisible
#print axioms gcd_fold_exact
end AlternatingTree39
