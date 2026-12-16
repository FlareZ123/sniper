import BergmanStrong83

/-! Core verification for the sharp degree-plus-one theorem.
  The ambient division-ring and simple-Artinian identifications are
  established in the companion mathematical manuscript. -/
namespace Bergman83

universe u

theorem good_from_local_three {P : Nat → Type u} (inc : Inc P)
    (wit : P 1 → Prop) (allowed : (d : Nat) → P d → Prop)
    (base : ∀ U : P 1, allowed 1 U → wit U)
    (step : ∀ (n : Nat) (U : P (n+2)), allowed (n+2) U →
      ∀ K : P n, inc n (n+2) K U →
        Three (fun H : P (n+1) => inc n (n+1) K H ∧
          inc (n+1) (n+2) H U ∧ allowed (n+1) H)) :
    ∀ (n : Nat) (U : P (n+1)), allowed (n+1) U → good inc wit n U := by
  intro n
  induction n with
  | zero => exact base
  | succ n ih =>
    intro U hU K hK
    apply three_map (fun H : P (n+1) => H) (step n U hU K hK)
    · intro H hh
      exact ⟨hh.1,hh.2.1,ih H hh.2.2⟩
    · intro X Y _ _ h
      exact h

-- A pencil loses at most one candidate hyperplane per exclusion.
-- The following lemma checks the finite list step with no cardinality axiom.
theorem nodup_filter83 {X : Type u} (p : X → Bool) (xs : List X)
    (h : xs.Nodup) : (xs.filter p).Nodup := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have hh := List.nodup_cons.mp h
    cases hp : p a with
    | false => simpa [List.filter,hp] using ih hh.2
    | true =>
      simp only [List.filter_cons,hp,if_true,List.nodup_cons]
      exact ⟨fun hm => hh.1 (List.mem_filter.mp hm).1,ih hh.2⟩

theorem filter_split_length83 {X : Type u} (p : X → Bool) (xs : List X) :
    (xs.filter p).length + (xs.filter (fun x => !p x)).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    cases hp : p a <;> simp [List.filter_cons,hp] <;> omega

theorem three_of_list83 {X : Type u} (xs : List X) (h : xs.Nodup)
    (hlen : 3 ≤ xs.length) : Three (fun x => x ∈ xs) := by
  cases xs with
  | nil => simp at hlen
  | cons a xs =>
    cases xs with
    | nil => simp at hlen
    | cons b xs =>
      cases xs with
      | nil => simp at hlen
      | cons c xs =>
        have h1 := List.nodup_cons.mp h
        have h2 := List.nodup_cons.mp h1.2
        exact ⟨a,b,c,by simp,by simp,by simp,
          fun e => h1.1 (by simp [e]),fun e => h1.1 (by simp [e]),
          fun e => h2.1 (by simp [e])⟩

theorem avoid_pencil83 {X : Type u} [BEq X] [LawfulBEq X]
    (xs bad : List X) (h : xs.Nodup) (hlen : bad.length+3 ≤ xs.length) :
    Three (fun x => x ∈ xs ∧ x ∉ bad) := by
  let p : X → Bool := fun x => bad.contains x
  have hbad : (xs.filter p).length ≤ bad.length := by
    apply List.Nodup.length_le_of_subset (nodup_filter83 p xs h)
    intro x hx
    exact List.contains_iff_mem.mp (List.mem_filter.mp hx).2
  have hsplit := filter_split_length83 p xs
  have hgood : 3 ≤ (xs.filter (fun x => !p x)).length := by omega
  apply three_map (fun x : X => x) (three_of_list83 _ (nodup_filter83 _ xs h) hgood)
  · intro x hx
    have hh := List.mem_filter.mp hx
    refine ⟨hh.1,?_⟩
    intro hmem
    have hp : p x = true := List.contains_iff_mem.mpr hmem
    simp [hp] at hh
  · intro X Y _ _ hxy
    exact hxy

-- One-sided recursive strength pays the full strong-side dimension
-- plus half of the opposite witness rank minus one half.
-- The step records k lost independent witnesses and kernel length K.
-- Using 2*L+1 >= 2*n+r avoids truncated subtraction and fractions.
theorem half_length_bound (P : Nat → Nat → Nat → Prop)
    (span : ∀ n r a, P (n+1) r a → n+1 ≤ a)
    (base : ∀ r a, P 1 r a → r ≤ a)
    (step : ∀ n r a, 2 ≤ r → P (n+2) r a →
      2*(n+2)+r ≤ 2*a+1 ∨
      ∃ b r' k K, P (n+1) r' b ∧ r ≤ r'+k+1 ∧
        2 ≤ K ∧ k+1 ≤ K ∧ b+K ≤ a) :
    ∀ n r a, P (n+1) r a → 2*(n+1)+r ≤ 2*a+1 := by
  intro n
  induction n with
  | zero =>
    intro r a h
    have hs := span 0 r a h
    have hb := base r a h
    omega
  | succ n ih =>
    intro r a h
    by_cases hr : 2 ≤ r
    · rcases step n r a hr h with hd | ⟨b,r',k,K,hb,hR,hK,hk,hA⟩
      · exact hd
      · have hbnd := ih r' b hb
        omega
    · have hs := span (n+1) r a h
      omega

-- Endpoint factors 0,1,2 encode no charge, half charge (two
-- eligible edges), and full charge (unique eligible edge).
-- For unique/half edges the hypotheses are exactly the half theorem;
-- for unique/unique they are exactly the two-sided strong theorem.
theorem edge_double_charge (m n a r l : Nat)
    (hm : 1 ≤ m) (hn : 1 ≤ n) (ha : 1 ≤ a)
    (hr : r ≤ 2) (hl : l ≤ 2)
    (rSpan : 0 < r → m ≤ a) (lSpan : 0 < l → n ≤ a)
    (bothFull : r=2 → l=2 → m+n-1 ≤ a)
    (rFull : r=2 → l=1 → 2*m+n ≤ 2*a+1)
    (lFull : r=1 → l=2 → m+2*n ≤ 2*a+1) :
    r*(m-1)+l*(n-1) ≤ 2*(a-1) := by
  have hrc : r=0 ∨ r=1 ∨ r=2 := by omega
  have hlc : l=0 ∨ l=1 ∨ l=2 := by omega
  rcases hrc with hr0 | hr1 | hr2 <;> rcases hlc with hl0 | hl1 | hl2 <;>
    subst r <;> subst l <;> simp at * <;> omega

-- Finite graph accounting. No graph library or real arithmetic.
-- Each endpoint label occurs once in its vertex list.
theorem sum_map_add83 {X : Type u} (xs : List X) (f g : X → Nat) :
    (xs.map (fun x => f x + g x)).sum = (xs.map f).sum + (xs.map g).sum := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [List.map_cons,List.sum_cons,ih]; omega

theorem sum_map_double83 {X : Type u} (xs : List X) (f : X → Nat) :
    (xs.map (fun x => 2 * f x)).sum = 2*(xs.map f).sum := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [List.map_cons,List.sum_cons,ih]; omega

theorem sum_ite_absent83 (vs : List Nat) (v c : Nat) (h : v ∉ vs) :
    (vs.map (fun u => if u=v then c else 0)).sum = 0 := by
  induction vs with
  | nil => rfl
  | cons x xs ih =>
    have hx : x ≠ v := fun e => h (by simp [e])
    have ht : v ∉ xs := fun e => h (by simp [e])
    simp [hx,ih ht]

theorem sum_ite_present83 (vs : List Nat) (v c : Nat)
    (h : vs.Nodup) (hv : v ∈ vs) :
    (vs.map (fun u => if u=v then c else 0)).sum = c := by
  induction vs with
  | nil => simp at hv
  | cons x xs ih =>
    have hh := List.nodup_cons.mp h
    by_cases hx : x=v
    · subst x
      simp [sum_ite_absent83 xs v c hh.1]
    · have ht : v ∈ xs := by
        rcases List.mem_cons.mp hv with e | e
        · exact False.elim (hx e.symm)
        · exact e
      simp [hx,ih hh.2 ht]

theorem sum_map_zero83 (vs : List Nat) : (vs.map (fun _ => 0)).sum = 0 := by
  induction vs with
  | nil => rfl
  | cons v vs ih => simp [ih]

theorem endpoint_conservation83 {X : Type u} (vs : List Nat) (es : List X)
    (key : X → Nat) (charge : X → Nat) (hvs : vs.Nodup)
    (hmem : ∀ e ∈ es, key e ∈ vs) :
    (vs.map (fun v => (es.map (fun e => if key e=v then charge e else 0)).sum)).sum =
      (es.map charge).sum := by
  induction es with
  | nil => simp [sum_map_zero83]
  | cons e es ih =>
    have he := hmem e (by simp)
    have ht : ∀ z ∈ es, key z ∈ vs := fun z hz => hmem z (by simp [hz])
    simp only [List.map_cons,List.sum_cons]
    rw [sum_map_add83,ih ht]
    have hs := sum_ite_present83 vs (key e) (charge e) hvs he
    have heq : (fun v => if key e = v then charge e else 0) =
        (fun v => if v = key e then charge e else 0) := by
      funext v
      by_cases h : v=key e
      · simp [h]
      · have hh : key e ≠ v := Ne.symm h
        simp [h,hh]
    rw [heq,hs]

theorem sum_minus_one83 {X : Type u} (xs : List X) (f : X → Nat)
    (h : ∀ x ∈ xs, 1 ≤ f x) :
    (xs.map (fun x => f x-1)).sum + xs.length = (xs.map f).sum := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, 1 ≤ f y := fun y hy => h y (by simp [hy])
    simp only [List.map_cons,List.sum_cons,List.length_cons]
    have hs := ih ht
    omega

theorem sum_pointwise_le83 {X : Type u} (xs : List X) (f g : X → Nat)
    (h : ∀ x ∈ xs, f x ≤ g x) : (xs.map f).sum ≤ (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, f y ≤ g y := fun y hy => h y (by simp [hy])
    simp only [List.map_cons,List.sum_cons]
    have hs := ih ht
    omega

structure GraphEdge83 where
  right : Nat
  left : Nat
  length : Nat
  rightCharge : Nat
  leftCharge : Nat

-- Actual double-counting over finite labeled bipartite graph edges;
-- hypotheses are positive lengths, vertex coverage charges and edge budgets.
-- The conclusion is the source's Euler inequality with negative chi
-- moved to the left, so it remains exact in Nat.
theorem finite_graph_bound83 (R L : List Nat) (E : List GraphEdge83)
    (m n : Nat → Nat)
    (hR : R.Nodup) (hL : L.Nodup)
    (hr : ∀ e ∈ E, e.right ∈ R) (hl : ∀ e ∈ E, e.left ∈ L)
    (hm : ∀ v ∈ R, 1 ≤ m v) (hn : ∀ v ∈ L, 1 ≤ n v)
    (he : ∀ e ∈ E, 1 ≤ e.length)
    (rcharge : ∀ v ∈ R,
      (E.map (fun e => if e.right=v then e.rightCharge else 0)).sum = 2*(m v-1))
    (lcharge : ∀ v ∈ L,
      (E.map (fun e => if e.left=v then e.leftCharge else 0)).sum = 2*(n v-1))
    (budget : ∀ e ∈ E, e.rightCharge+e.leftCharge ≤ 2*(e.length-1)) :
    (R.map m).sum + (L.map n).sum + E.length ≤
      (E.map GraphEdge83.length).sum + R.length + L.length := by
  have er := endpoint_conservation83 R E GraphEdge83.right GraphEdge83.rightCharge hR hr
  have el := endpoint_conservation83 L E GraphEdge83.left GraphEdge83.leftCharge hL hl
  have cr : R.map (fun v => (E.map (fun e => if e.right=v then e.rightCharge else 0)).sum) =
      R.map (fun v => 2*(m v-1)) := by
    apply List.map_congr_left
    intro v hv
    exact rcharge v hv
  have cl : L.map (fun v => (E.map (fun e => if e.left=v then e.leftCharge else 0)).sum) =
      L.map (fun v => 2*(n v-1)) := by
    apply List.map_congr_left
    intro v hv
    exact lcharge v hv
  rw [cr,sum_map_double83] at er
  rw [cl,sum_map_double83] at el
  have eb := sum_pointwise_le83 E (fun e => e.rightCharge+e.leftCharge)
    (fun e => 2*(e.length-1)) budget
  rw [sum_map_add83,sum_map_double83] at eb
  have a := sum_minus_one83 R m hm
  have b := sum_minus_one83 L n hn
  have c := sum_minus_one83 E GraphEdge83.length he
  omega

-- The exact universal degree-equality counterexample has q right and q
-- left vertices, q^2 edges, module lengths 2 each, and total A length
-- q^2+q. Move the Euler edge term to the left.
theorem degree_equal_budget_failure (q : Nat) (hq : 2 ≤ q) :
    ¬ (4*q+q*q ≤ q*q+q+2*q) := by omega

-- Exact q=2 and q=3 witness checks for the block construction.
-- Projective covector and output representatives of F_q^2 are
-- (1,0),(0,1),(1,t) for t=1,...,q-1. Code by (index below).
def projRep (q i : Nat) : Nat :=
  if i=0 then 1 else if i=1 then q else 1+q*(i-1)
def vdigit (q v i : Nat) : Nat := v / q^i % q

def rankOneEntry (q v w i j : Nat) : Nat :=
  (vdigit q v i * vdigit q w j) % q

def matrixEntry (q M i j : Nat) : Nat := M / q^(i*2+j) % q

def blockMember (q e f M : Nat) : Prop :=
  if e=f then matrixEntry q M 0 1 = 0 ∧ matrixEntry q M 1 0 = 0
  else ∃ c : Fin q, ∀ i j : Fin 2,
    matrixEntry q M i.val j.val =
      (c.val * rankOneEntry q (projRep q (((f+q-e)%q)+1))
        (projRep q (((f+q-e)%q)+1)) i.val j.val) % q

instance (q e f M : Nat) : Decidable (blockMember q e f M) := by
  unfold blockMember
  infer_instance

def leftWit (q e f p : Nat) : Prop :=
  ∃ w : Fin (q*q), w.val ≠ 0 ∧
    ∃ M : Fin (q^4), blockMember q e f M.val ∧
      ∀ i j : Fin 2, matrixEntry q M.val i.val j.val =
        rankOneEntry q (projRep q p) w.val i.val j.val

def rightWit (q e f p : Nat) : Prop :=
  ∃ v : Fin (q*q), v.val ≠ 0 ∧
    ∃ M : Fin (q^4), blockMember q e f M.val ∧
      ∀ i j : Fin 2, matrixEntry q M.val i.val j.val =
        rankOneEntry q v.val (projRep q p) i.val j.val

instance (q e f p : Nat) : Decidable (leftWit q e f p) := by
  unfold leftWit
  infer_instance
instance (q e f p : Nat) : Decidable (rightWit q e f p) := by
  unfold rightWit
  infer_instance

-- Check that the diagonal and off-diagonal blocks have exactly their
-- prescribed witness sets, not just that each vertex's union covers.
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem degree_equal_F2_exact : ∀ e f : Fin 2, ∀ p : Fin 3,
    (leftWit 2 e.val f.val p.val ↔
      (if e=f then p.val<2 else p.val=((f.val+2-e.val)%2)+1)) ∧
    (rightWit 2 e.val f.val p.val ↔
      (if e=f then p.val<2 else p.val=((f.val+2-e.val)%2)+1)) := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem degree_equal_F3_exact : ∀ e f : Fin 3, ∀ p : Fin 4,
    (leftWit 3 e.val f.val p.val ↔
      (if e=f then p.val<2 else p.val=((f.val+3-e.val)%3)+1)) ∧
    (rightWit 3 e.val f.val p.val ↔
      (if e=f then p.val<2 else p.val=((f.val+3-e.val)%3)+1)) := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem degree_equal_F2_coverage :
    (∀ e : Fin 2, ∀ p : Fin 3, ∃ f : Fin 2, rightWit 2 e.val f.val p.val) ∧
    (∀ f : Fin 2, ∀ p : Fin 3, ∃ e : Fin 2, leftWit 2 e.val f.val p.val) := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem degree_equal_F3_coverage :
    (∀ e : Fin 3, ∀ p : Fin 4, ∃ f : Fin 3, rightWit 3 e.val f.val p.val) ∧
    (∀ f : Fin 3, ∀ p : Fin 4, ∃ e : Fin 3, leftWit 3 e.val f.val p.val) := by decide

#print axioms good_from_local_three
#print axioms avoid_pencil83
#print axioms half_length_bound
#print axioms edge_double_charge
#print axioms endpoint_conservation83
#print axioms finite_graph_bound83
#print axioms degree_equal_budget_failure
#print axioms degree_equal_F2_exact
#print axioms degree_equal_F3_exact
#print axioms degree_equal_F2_coverage
#print axioms degree_equal_F3_coverage

end Bergman83
