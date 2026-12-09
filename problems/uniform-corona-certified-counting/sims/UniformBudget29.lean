import Std

/-! Agent 29. Uniform positive leaf multiplicity, exact finite cost and literal
    corona semantics. Only the pinned Lean distribution (Std) is imported. -/
namespace UniformBudget29

abbrev Edge (V : Type) := V × V

def sumBy (l : List α) (f : α → Nat) : Nat := (l.map f).sum

def bit (x : Bool) : Nat := if x then 1 else 0

@[simp] theorem sum_nil (f : α → Nat) : sumBy [] f = 0 := rfl
@[simp] theorem sum_cons (a : α) (l : List α) (f : α → Nat) :
    sumBy (a::l) f = f a + sumBy l f := rfl

theorem sum_congr (l : List α) (f g : α → Nat)
    (h : ∀ a ∈ l, f a = g a) : sumBy l f = sumBy l g := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp only [sum_cons]
    rw [h a (by simp), ih (fun x hx => h x (by simp [hx]))]

theorem sum_le (l : List α) (f g : α → Nat)
    (h : ∀ a ∈ l, f a ≤ g a) : sumBy l f ≤ sumBy l g := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [sum_cons]
    exact Nat.add_le_add (h a (by simp)) (ih (fun x hx => h x (by simp [hx])))

theorem sum_add (l : List α) (f g : α → Nat) :
    sumBy l (fun a => f a + g a) = sumBy l f + sumBy l g := by
  induction l with
  | nil => rfl
  | cons a l ih => simp only [sum_cons, ih]; omega

theorem sum_mul (l : List α) (k : Nat) (f : α → Nat) :
    sumBy l (fun a => k * f a) = k * sumBy l f := by
  induction l with
  | nil => simp
  | cons a l ih => simp [ih, Nat.mul_add]

theorem sum_const (l : List α) (k : Nat) :
    sumBy l (fun _ => k) = l.length * k := by
  induction l with
  | nil => simp
  | cons a l ih => simp [ih, Nat.add_mul, Nat.add_comm]

theorem sum_zero (l : List α) (f : α → Nat) :
    sumBy l f = 0 ↔ ∀ a ∈ l, f a = 0 := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [sum_cons, Nat.add_eq_zero_iff, ih, List.mem_cons]
    constructor
    · rintro ⟨ha,hl⟩ x (rfl | hx)
      · exact ha
      · exact hl x hx
    · intro h
      exact ⟨h a (Or.inl rfl), fun x hx => h x (Or.inr hx)⟩

theorem sum_eq_of_le (l : List α) (f g : α → Nat)
    (h : ∀ a ∈ l, f a ≤ g a) (he : sumBy l f = sumBy l g) :
    ∀ a ∈ l, f a = g a := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := h a (by simp)
    have ht := sum_le l f g (fun x hx => h x (by simp [hx]))
    simp only [sum_cons] at he
    have hae : f a = g a := by omega
    have hte : sumBy l f = sumBy l g := by omega
    intro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    · exact hae
    · exact ih (fun y hy => h y (by simp [hy])) hte x hx

theorem sum_comm (l : List α) (r : List β) (f : α → β → Nat) :
    sumBy l (fun a => sumBy r (f a)) = sumBy r (fun b => sumBy l (fun a => f a b)) := by
  induction l with
  | nil => simp [sum_const]
  | cons a l ih =>
    simp only [sum_cons]
    rw [ih, ← sum_add]

theorem sum_point [DecidableEq α] (l : List α) (a : α) (f : α → Nat)
    (hn : l.Nodup) :
    sumBy l (fun v => if v=a then f v else 0) = if a ∈ l then f a else 0 := by
  induction l with
  | nil => simp
  | cons v l ih =>
    have hnm := List.nodup_cons.mp hn
    simp only [sum_cons, List.mem_cons]
    by_cases h : v=a
    · subst v
      simp [ih hnm.2, hnm.1]
    · have h' : a ≠ v := Ne.symm h
      simp [h,h',ih hnm.2]

def incidence [DecidableEq α] (e : Edge α) (v : α) : Nat :=
    (if v=e.1 then 1 else 0)+(if v=e.2 then 1 else 0)

def degree [DecidableEq α] (E : List (Edge α)) (v : α) : Nat :=
    sumBy E (fun e => incidence e v)

def uncovered (x : α → Bool) (e : Edge α) : Nat := bit (!x e.1 && !x e.2)

def both (x : α → Bool) (e : Edge α) : Nat := bit (x e.1 && x e.2)

def cost (b : Nat) (V : List α) (E : List (Edge α)) (x : α → Bool) : Nat :=
    b * sumBy V (fun v => bit (x v)) + sumBy E (uncovered x)

def minimumCost (b : Nat) (V : List α) (E : List (Edge α)) (x : α → Bool) : Prop :=
    ∀ y, cost b V E x ≤ cost b V E y

theorem edge_balance (x : α → Bool) (e : Edge α) :
    bit (x e.1)+bit (x e.2)+uncovered x e = 1+both x e := by
  cases h1 : x e.1 <;> cases h2 : x e.2 <;> simp [bit,uncovered,both,h1,h2]

theorem incidence_mass [DecidableEq α] (V : List α) (e : Edge α) (x : α → Bool)
    (hn : V.Nodup) (he : e.1 ∈ V ∧ e.2 ∈ V) :
    sumBy V (fun v => bit (x v) * incidence e v) = bit (x e.1) + bit (x e.2) := by
  unfold incidence
  simp only [Nat.mul_add]
  rw [sum_add]
  have h1 (a : α) : sumBy V (fun v => bit (x v) * (if v=a then 1 else 0)) =
      if a ∈ V then bit (x a) else 0 := by
    rw [← sum_point V a (fun v => bit (x v)) hn]
    apply sum_congr
    intro v _
    by_cases hv : v=a <;> simp [hv]
  rw [h1,h1,ite_eq_left he.1,ite_eq_left he.2]

theorem mass [DecidableEq α] (V : List α) (E : List (Edge α)) (x : α → Bool)
    (hn : V.Nodup) (he : ∀ e ∈ E, e.1 ∈ V ∧ e.2 ∈ V) :
    sumBy V (fun v => bit (x v) * degree E v) =
      sumBy E (fun e => bit (x e.1)+bit (x e.2)) := by
  unfold degree
  calc
    _ = sumBy V (fun v => sumBy E (fun e => bit (x v)*incidence e v)) := by
      apply sum_congr; intro v _; rw [sum_mul]
    _ = sumBy E (fun e => sumBy V (fun v => bit (x v)*incidence e v)) := sum_comm V E _
    _ = _ := sum_congr E _ _ (fun e h => incidence_mass V e x hn (he e h))

theorem degree_boundary_slack [DecidableEq α] (b : Nat) (V : List α)
    (E : List (Edge α)) (x : α → Bool) (hn : V.Nodup)
    (he : ∀ e ∈ E, e.1 ∈ V ∧ e.2 ∈ V)
    (hd : ∀ v ∈ V, degree E v ≤ b) :
    cost b V E x = E.length + sumBy V (fun v => bit (x v)*(b-degree E v)) + sumBy E (both x) := by
  have hmass := mass V E x hn he
  have hvertex : sumBy V (fun v => bit (x v)*(b-degree E v)) +
      sumBy V (fun v => bit (x v)*degree E v) = b*sumBy V (fun v => bit (x v)) := by
    rw [← sum_add, ← sum_mul]
    apply sum_congr
    intro v hv
    have hvd := hd v hv
    rw [← Nat.mul_add, Nat.sub_add_cancel hvd, Nat.mul_comm]
  have hedge : sumBy E (fun e => bit (x e.1)+bit (x e.2)) + sumBy E (uncovered x) =
      E.length + sumBy E (both x) := by
    rw [← sum_add]
    calc
      _ = sumBy E (fun e => 1+both x e) := sum_congr E _ _ (fun e _ => edge_balance x e)
      _ = _ := by rw [sum_add,sum_const]; simp
  unfold cost
  omega

theorem min_at_degree_boundary [DecidableEq α] (b : Nat) (V : List α)
    (E : List (Edge α)) (x : α → Bool) (hn : V.Nodup)
    (he : ∀ e ∈ E, e.1 ∈ V ∧ e.2 ∈ V)
    (hd : ∀ v ∈ V, degree E v ≤ b) :
    minimumCost b V E x ↔
      (∀ v ∈ V, x v = true → degree E v = b) ∧
      (∀ e ∈ E, ¬(x e.1 = true ∧ x e.2 = true)) := by
  have h (y : α → Bool) := degree_boundary_slack b V E y hn he hd
  have hzero : cost b V E (fun _ => false) = E.length := by
    unfold cost uncovered bit
    simp [sum_const]
  have hm : minimumCost b V E x ↔ cost b V E x = E.length := by
    constructor
    · intro hx
      have hx0 := hx (fun _ => false)
      rw [hzero] at hx0
      have := h x
      omega
    · intro hx y
      have := h y
      omega
  rw [hm,h x]
  constructor
  · intro hx
    have hv : sumBy V (fun v => bit (x v)*(b-degree E v)) = 0 := by omega
    have he0 : sumBy E (both x) = 0 := by omega
    refine ⟨?_,?_⟩
    · intro v hv0 hxv
      have hz := (sum_zero _ _).mp hv v hv0
      simp [bit,hxv] at hz
      have := hd v hv0
      omega
    · intro e he1 h2
      have hz := (sum_zero _ _).mp he0 e he1
      simp [both,bit,h2.1,h2.2] at hz
  · rintro ⟨hv,he0⟩
    have h1 : sumBy V (fun v => bit (x v)*(b-degree E v)) = 0 := by
      apply (sum_zero _ _).mpr
      intro v hv0
      cases hxv : x v <;> simp [bit,hxv,hv v hv0]
    have h2 : sumBy E (both x) = 0 := by
      apply (sum_zero _ _).mpr
      intro e he1
      have hbad := he0 e he1
      cases ha : x e.1 <;> cases hb : x e.2 <;> simp_all [both,bit]
    omega

/-! Local conditional padding. The counts a,c range over the two b-vertex
    shores; r is the special outside-port bit and x is the old vertex bit. -/
def padCost (b a c r x : Int) : Int := b*(a+c+r)+(b-a)*(b-c+1-r)+(1-x)*(1-r)

theorem pad_identity (b a c r x : Int) :
  padCost b a c r x = b*b + a*c + b*r + (b-a)*(1-r) + (1-x)*(1-r) := by
  unfold padCost
  grind

theorem pad_min (b a c r x : Int) (hb : 2 ≤ b) (ha : 0 ≤ a ∧ a ≤ b) (hc : 0 ≤ c ∧ c ≤ b) (hr : r = 0 ∨ r = 1) (hx : x = 0 ∨ x = 1) :
  b*b+1-x ≤ padCost b a c r x ∧
  (padCost b a c r x = b*b+1-x ↔ a=b ∧ c=0 ∧ r=0) := by
  rw [pad_identity]
  have hnon := Int.mul_nonneg ha.1 hc.1
  rcases hr with rfl | rfl
  · simp only [Int.mul_zero, Int.add_zero, Int.sub_zero, Int.mul_one, and_true]
    constructor
    · omega
    · constructor
      · intro h
        have hab : a=b := by omega
        have hac : a*c=0 := by omega
        have hc0 : c=0 := by
          rcases Int.mul_eq_zero.mp hac with h0 | h0
          · omega
          · exact h0
        exact ⟨hab,hc0⟩
      · rintro ⟨rfl,rfl⟩
        simp <;> omega
  · simp only [Int.mul_one, Int.sub_self, Int.mul_zero, Int.add_zero, Int.reduceEq, and_false, iff_false]
    rcases hx with rfl | rfl <;> omega

theorem leaf_min (b : Int) (s x : Bool) (hb : 2 ≤ b) :
    1 - (if x then 1 else 0) ≤ b*(if s then 1 else 0) + (if x then 0 else 1)*(if s then 0 else 1) ∧
    (b*(if s then 1 else 0) + (if x then 0 else 1)*(if s then 0 else 1) = 1 - (if x then 1 else 0) ↔ s=false) := by
  cases s <;> cases x <;> simp <;> omega

#print axioms degree_boundary_slack
#print axioms min_at_degree_boundary
#print axioms pad_identity
#print axioms pad_min
#print axioms leaf_min


/-! A selected vertex of a minimum-cost base subset cannot have degree below
    the leaf budget plus one. This uses no bipartiteness or matching assumption. -/
def eraseBit [DecidableEq α] (x : α → Bool) (v : α) (w : α) : Bool :=
    if w=v then false else x w

theorem erase_vertex_count [DecidableEq α] (V : List α) (x : α → Bool) (v : α)
    (hn : V.Nodup) (hv : v ∈ V) (hx : x v=true) :
    sumBy V (fun w => bit (x w)) = sumBy V (fun w => bit (eraseBit x v w)) + 1 := by
  have hpoint : sumBy V (fun w => if w=v then 1 else 0) = 1 := by
    rw [sum_point V v (fun _ => 1) hn]
    simp [hv]
  rw [← hpoint, ← sum_add]
  apply sum_congr
  intro w _
  by_cases hw : w=v
  · subst w; simp [eraseBit,bit,hx]
  · simp [eraseBit,hw]

theorem erase_edge_bound [DecidableEq α] (x : α → Bool) (v : α) (e : Edge α) :
    uncovered (eraseBit x v) e ≤ uncovered x e + incidence e v := by
  by_cases h1 : e.1=v <;> by_cases h2 : e.2=v
  all_goals
    have h1' : v=e.1 ↔ e.1=v := eq_comm
    have h2' : v=e.2 ↔ e.2=v := eq_comm
    cases hx1 : x e.1 <;> cases hx2 : x e.2 <;>
      simp [uncovered,eraseBit,incidence,bit,h1,h2,h1',h2',hx1,hx2]

theorem selected_degree [DecidableEq α] (b : Nat) (V : List α) (E : List (Edge α))
    (x : α → Bool) (hn : V.Nodup) (hv : v ∈ V) (hx : x v=true)
    (hm : minimumCost b V E x) : b ≤ degree E v := by
  have hverts := erase_vertex_count V x v hn hv hx
  have hedges : sumBy E (uncovered (eraseBit x v)) ≤ sumBy E (uncovered x) + degree E v := by
    unfold degree
    rw [← sum_add]
    exact sum_le E _ _ (fun e _ => erase_edge_bound x v e)
  have hmin := hm (eraseBit x v)
  unfold cost at hmin
  rw [hverts,Nat.mul_add,Nat.mul_one] at hmin
  omega

theorem exists_minimumCost (b : Nat) (V : List α) (E : List (Edge α)) :
    ∃ x, minimumCost b V E x := by
  classical
  have h (k : Nat) : (∃ x, cost b V E x = k) → ∃ x, minimumCost b V E x := by
    induction k using Nat.strongRecOn with
    | ind k ih =>
      rintro ⟨x,hx⟩
      by_cases hm : minimumCost b V E x
      · exact ⟨x,hm⟩
      · unfold minimumCost at hm
        obtain ⟨y,hy⟩ := Classical.not_forall.mp hm
        have hy' : cost b V E y < k := by omega
        exact ih (cost b V E y) hy' ⟨y,rfl⟩
  exact h _ ⟨fun _ => false,rfl⟩

theorem sum_map (l : List α) (f : α → β) (g : β → Nat) :
    sumBy (l.map f) g = sumBy l (fun a => g (f a)) := by
  unfold sumBy
  rw [List.map_map]
  rfl

theorem sum_get (l : List α) (f : α → Nat) :
    sumBy (List.finRange l.length) (fun i => f (l.get i)) = sumBy l f := by
  induction l with
  | nil => simp [List.finRange]
  | cons a l ih =>
    simp only [List.length_cons, List.finRange_succ, sum_cons, sum_map, List.get_cons_zero]
    rw [← ih]
    congr 1

theorem two_of_degree [DecidableEq α] (E : List (Edge α)) (v : α)
    (hnoloop : ∀ e ∈ E, e.1 ≠ e.2) (hd : 2 ≤ degree E v) :
    ∃ i j : Fin E.length, i ≠ j ∧
      (v = (E.get i).1 ∨ v = (E.get i).2) ∧ (v = (E.get j).1 ∨ v = (E.get j).2) := by
  let p := fun i : Fin E.length => v = (E.get i).1 ∨ v = (E.get i).2
  have hs : sumBy (List.finRange E.length) (fun i => incidence (E.get i) v) = degree E v :=
    sum_get E (fun e => incidence e v)
  have hb (i : Fin E.length) : incidence (E.get i) v ≤ 1 := by
    have h := hnoloop (E.get i) (List.get_mem E i)
    by_cases h1 : v = (E.get i).1 <;> by_cases h2 : v = (E.get i).2
    · exact False.elim (h (h1.symm.trans h2))
    · simp only [incidence, ite_eq_left h1, ite_eq_right h2]; decide
    · simp only [incidence, ite_eq_right h1, ite_eq_left h2]; decide
    · simp only [incidence, ite_eq_right h1, ite_eq_right h2]; decide
  have hpos : ∃ i, p i := by
    apply Classical.byContradiction
    intro hh
    have hz : sumBy (List.finRange E.length) (fun i => incidence (E.get i) v) = 0 := by
      apply (sum_zero _ _).2
      intro i _
      have hn : ¬ p i := fun hi => hh ⟨i,hi⟩
      change ¬ (v = (E.get i).1 ∨ v = (E.get i).2) at hn
      simp only [not_or] at hn
      simp only [incidence,ite_eq_right hn.1,ite_eq_right hn.2,Nat.zero_add]
    omega
  obtain ⟨i,hi⟩ := hpos
  apply Classical.byContradiction
  intro hn
  have huniq (j : Fin E.length) (hj : p j) : j = i := by
    apply Classical.byContradiction
    intro hne
    exact hn ⟨i,j,Ne.symm hne,hi,hj⟩
  have hle : sumBy (List.finRange E.length) (fun j => incidence (E.get j) v) ≤
      sumBy (List.finRange E.length) (fun j => if j = i then 1 else 0) := by
    apply sum_le
    intro j _
    by_cases hp : p j
    · rw [huniq j hp,ite_eq_left rfl]; exact hb i
    · change ¬ (v = (E.get j).1 ∨ v = (E.get j).2) at hp
      simp only [not_or] at hp
      simp only [incidence,ite_eq_right hp.1,ite_eq_right hp.2,Nat.zero_add]
      omega
  rw [sum_point _ i _ (List.nodup_finRange _)] at hle
  simp only [ite_eq_left (List.mem_finRange i)] at hle
  omega

/-! The actual uniformly r-leaf subdivided corona. The two arm tags carry
    an independent Fin r index; the edge-midpoint tag carries an edge index. -/
inductive CoronaV (α : Type) (m r : Nat) where
  | base : α → CoronaV α m r
  | arm : α → Fin r → CoronaV α m r
  | tip : α → Fin r → CoronaV α m r
  | mid : Fin m → CoronaV α m r
  deriving DecidableEq

open CoronaV

def adj (E : List (Edge α)) {r : Nat} : CoronaV α E.length r → CoronaV α E.length r → Prop
  | base v, arm w _ => v=w
  | arm v _, base w => v=w
  | tip v i, arm w j => v=w ∧ i=j
  | arm v i, tip w j => v=w ∧ i=j
  | base v, mid i => v=(E.get i).1 ∨ v=(E.get i).2
  | mid i, base v => v=(E.get i).1 ∨ v=(E.get i).2
  | _, _ => False

def dominates (E : List (Edge α)) {r : Nat} (D : CoronaV α E.length r → Bool) : Prop :=
    ∀ v, D v=true ∨ ∃ w, D w=true ∧ adj E v w

def certified (E : List (Edge α)) {r : Nat} (D : CoronaV α E.length r → Bool) : Prop :=
    dominates E D ∧ ∀ v, D v=true →
      (∀ w, adj E v w → D w=true) ∨
      ∃ w z, w ≠ z ∧ adj E v w ∧ adj E v z ∧ D w=false ∧ D z=false

def card (V : List α) (E : List (Edge α)) {r : Nat} (D : CoronaV α E.length r → Bool) : Nat :=
    sumBy V (fun v => bit (D (base v)) + sumBy (List.finRange r) (fun j => bit (D (arm v j)) + bit (D (tip v j)))) +
    sumBy (List.finRange E.length) (fun i => bit (D (mid i)))

def phi (E : List (Edge α)) {r : Nat} (x : α → Bool) : CoronaV α E.length r → Bool
  | base v => x v
  | arm _ _ => true
  | tip v _ => x v
  | mid i => !x (E.get i).1 && !x (E.get i).2

theorem adj_symm (E : List (Edge α)) {r : Nat} (v w : CoronaV α E.length r) :
    adj E v w ↔ adj E w v := by
  cases v <;> cases w <;> simp [adj,eq_comm]

theorem adj_irrefl (E : List (Edge α)) {r : Nat} (v : CoronaV α E.length r) :
    ¬ adj E v v := by cases v <;> simp [adj]

theorem arm_forced (E : List (Edge α)) {r : Nat} (D : CoronaV α E.length r → Bool)
    (hD : certified E D) (v : α) (i : Fin r) : D (arm v i)=true := by
  apply Classical.byContradiction
  intro h
  have ha : D (arm v i)=false := Bool.eq_false_iff.mpr h
  have ht : D (tip v i)=true := by
    rcases hD.1 (tip v i) with h | ⟨w, hw, hadj⟩
    · exact h
    · cases w <;> simp [adj] at hadj
      obtain ⟨rfl,rfl⟩ := hadj
      simp [ha] at hw
  rcases hD.2 (tip v i) ht with hs | ⟨w,z,hn,hw,hz,_,_⟩
  · have := hs (arm v i) (by simp [adj]); simp [ha] at this
  · cases w <;> cases z <;> simp [adj] at hw hz
    obtain ⟨rfl,rfl⟩ := hw
    obtain ⟨rfl,rfl⟩ := hz
    exact hn rfl

theorem tip_matches (E : List (Edge α)) {r : Nat} (D : CoronaV α E.length r → Bool)
    (hD : certified E D) (v : α) (i : Fin r) : D (tip v i)=D (base v) := by
  have ha := arm_forced E D hD v i
  rcases hD.2 (arm v i) ha with hs | ⟨w,z,hn,hw,hz,hw',hz'⟩
  · rw [hs (tip v i) (by simp [adj]), hs (base v) (by simp [adj])]
  · cases w <;> cases z <;> simp [adj] at hw hz
    all_goals try obtain ⟨rfl,rfl⟩ := hw
    all_goals try obtain ⟨rfl,rfl⟩ := hz
    all_goals subst_vars
    all_goals first | exact (hn rfl).elim | exact hw'.trans hz'.symm | exact hz'.trans hw'.symm

theorem uncovered_forced (E : List (Edge α)) {r : Nat} (D : CoronaV α E.length r → Bool)
    (hD : certified E D) (i : Fin E.length)
    (h1 : D (base (E.get i).1)=false) (h2 : D (base (E.get i).2)=false) : D (mid i)=true := by
  rcases hD.1 (mid i) with h | ⟨w,hw,ha⟩
  · exact h
  · cases w <;> simp [adj] at ha
    rcases ha with h | h <;> subst_vars <;> simp_all

theorem card_phi (V : List α) (E : List (Edge α)) (r : Nat) (x : α → Bool) :
    card V E (phi E (r:=r) x) = V.length*r + cost (r+1) V E x := by
  unfold card cost
  have hbase : sumBy V (fun v => bit (phi E (r:=r) x (base v)) + sumBy (List.finRange r)
      (fun j => bit (phi E x (arm v j)) + bit (phi E x (tip v j)))) =
      V.length*r + (r+1)*sumBy V (fun v => bit (x v)) := by
    calc
      _ = sumBy V (fun v => r + (r+1)*bit (x v)) := by
        apply sum_congr; intro v _
        change bit (x v) + sumBy (List.finRange r) (fun _ => 1 + bit (x v)) = r + (r+1)*bit (x v)
        rw [sum_const,List.length_finRange]
        cases hx : x v <;> simp [bit] <;> omega
      _ = _ := by rw [sum_add,sum_const,sum_mul]
  have hmid : sumBy (List.finRange E.length) (fun i => bit (phi E (r:=r) x (mid i))) =
      sumBy E (uncovered x) := sum_get E (uncovered x)
  rw [hbase,hmid]; omega

theorem arm_tip_card_eq (V : List α) (E : List (Edge α)) {r : Nat}
    (D : CoronaV α E.length r → Bool) (hD : certified E D) :
    sumBy V (fun v => bit (D (base v)) + sumBy (List.finRange r) (fun j => bit (D (arm v j)) + bit (D (tip v j)))) =
    sumBy V (fun v => bit (phi E (r:=r) (fun w => D (base w)) (base v)) + sumBy (List.finRange r)
      (fun j => bit (phi E (fun w => D (base w)) (arm v j)) + bit (phi E (fun w => D (base w)) (tip v j)))) := by
  apply sum_congr
  intro v _
  apply congrArg (fun z => bit (D (base v)) + z)
  apply sum_congr
  intro j _
  simp [phi,arm_forced E D hD v j,tip_matches E D hD v j]

theorem mid_lower (E : List (Edge α)) {r : Nat} (D : CoronaV α E.length r → Bool)
    (hD : certified E D) (i : Fin E.length) :
    bit (phi E (r:=r) (fun v => D (base v)) (mid i)) ≤ bit (D (mid i)) := by
  change bit (!D (base (E.get i).1) && !D (base (E.get i).2)) ≤ bit (D (mid i))
  cases h1 : D (base (E.get i).1) <;> cases h2 : D (base (E.get i).2)
  · rw [uncovered_forced E D hD i h1 h2]; decide
  all_goals cases D (mid i) <;> decide

theorem card_lower (V : List α) (E : List (Edge α)) {r : Nat}
    (D : CoronaV α E.length r → Bool) (hD : certified E D) :
    V.length*r + cost (r+1) V E (fun v => D (base v)) ≤ card V E D := by
  rw [← card_phi V E r (fun v => D (base v))]
  unfold card
  rw [arm_tip_card_eq V E D hD]
  exact Nat.add_le_add_left (sum_le _ _ _ (fun i _ => mid_lower E D hD i)) _

theorem phi_of_equal (V : List α) (E : List (Edge α)) {r : Nat}
    (D : CoronaV α E.length r → Bool) (hD : certified E D)
    (hcard : card V E D = V.length*r + cost (r+1) V E (fun v => D (base v))) :
    D = phi E (fun v => D (base v)) := by
  let x := fun v => D (base v)
  rw [← card_phi V E r x] at hcard
  unfold card at hcard
  rw [arm_tip_card_eq V E D hD] at hcard
  have hmid : sumBy (List.finRange E.length) (fun i => bit (phi E (r:=r) x (mid i))) =
      sumBy (List.finRange E.length) (fun i => bit (D (mid i))) := by
    dsimp [x] at *; omega
  funext v
  cases v with
  | base v => rfl
  | arm v j => exact arm_forced E D hD v j
  | tip v j => exact tip_matches E D hD v j
  | mid i =>
    have h := sum_eq_of_le (List.finRange E.length) _ _ (fun i _ => mid_lower E D hD i) hmid i (List.mem_finRange i)
    change bit (phi E (r:=r) x (mid i)) = bit (D (mid i)) at h
    change D (mid i) = phi E (r:=r) x (mid i)
    exact (show ∀ a b : Bool, bit a = bit b → a=b from by decide) _ _ h.symm

theorem phi_certified (E : List (Edge α)) {r : Nat} (x : α → Bool) (hr : 0<r)
    (hnoloop : ∀ e ∈ E, e.1 ≠ e.2)
    (htwo : ∀ v, x v=true → ∃ i j : Fin E.length, i ≠ j ∧
      (v = (E.get i).1 ∨ v = (E.get i).2) ∧ (v = (E.get j).1 ∨ v = (E.get j).2)) :
    certified E (phi E (r:=r) x) := by
  constructor
  · intro v
    cases v with
    | base v => exact Or.inr ⟨arm v ⟨0,hr⟩,rfl,by simp [adj]⟩
    | arm v j => exact Or.inl rfl
    | tip v j => exact Or.inr ⟨arm v j,rfl,by simp [adj]⟩
    | mid i =>
      cases h1 : x (E.get i).1 <;> cases h2 : x (E.get i).2
      · left; change (!x (E.get i).1 && !x (E.get i).2)=true; rw [h1,h2]; rfl
      · exact Or.inr ⟨base (E.get i).2,h2,by simp [adj]⟩
      · exact Or.inr ⟨base (E.get i).1,h1,by simp [adj]⟩
      · exact Or.inr ⟨base (E.get i).1,h1,by simp [adj]⟩
  · intro v hv
    cases v with
    | base v =>
      obtain ⟨i,j,hij,hi,hj⟩ := htwo v hv
      right
      refine ⟨mid i,mid j,?_,hi,hj,?_,?_⟩
      · intro h; exact hij (CoronaV.mid.inj h)
      · rcases hi with h | h <;> simp_all [phi]
      · rcases hj with h | h <;> simp_all [phi]
    | arm v j =>
      cases h : x v
      · right
        exact ⟨base v,tip v j,by simp,by simp [adj],by simp [adj],h,h⟩
      · left
        intro w hw
        cases w <;> simp [adj] at hw
        all_goals try obtain ⟨rfl,rfl⟩ := hw
        all_goals subst_vars
        all_goals exact h
    | tip v j =>
      left
      intro w hw
      cases w <;> simp [adj] at hw
      obtain ⟨rfl,rfl⟩ := hw
      rfl
    | mid i =>
      right
      have hh := hnoloop (E.get i) (List.get_mem E i)
      have h : x (E.get i).1=false ∧ x (E.get i).2=false := by
        cases h1 : x (E.get i).1 <;> cases h2 : x (E.get i).2 <;> simp_all [phi]
      exact ⟨base (E.get i).1,base (E.get i).2,fun z => hh (CoronaV.base.inj z),by simp [adj],by simp [adj],h.1,h.2⟩

def minimumCertified (V : List α) (E : List (Edge α)) {r : Nat}
    (D : CoronaV α E.length r → Bool) : Prop :=
    certified E D ∧ ∀ (T : CoronaV α E.length r → Bool), certified E T → card V E D ≤ card V E T

-- All-order literal bridge, no bipartite or 2-matching hypothesis.
theorem literal_uniform_bijection [DecidableEq α] (V : List α) (E : List (Edge α)) {r : Nat}
    (hr : 0<r) (hn : V.Nodup) (hall : ∀ v, v ∈ V) (hl : ∀ e ∈ E, e.1 ≠ e.2)
    (D : CoronaV α E.length r → Bool) :
    minimumCertified V E D ↔ minimumCost (r+1) V E (fun v => D (base v)) ∧ D = phi E (fun v => D (base v)) := by
  have hcert (x : α → Bool) (hm : minimumCost (r+1) V E x) : certified E (phi E (r:=r) x) := by
    apply phi_certified E x hr hl
    intro v hv
    have hdeg := selected_degree (r+1) V E x hn (hall v) hv hm
    exact two_of_degree E v hl (by omega)
  constructor
  · rintro ⟨hc,hm⟩
    obtain ⟨z,hz⟩ := exists_minimumCost (r+1) V E
    let x := fun v => D (base v)
    have hlow := card_lower V E D hc
    have hhi := hm _ (hcert z hz)
    rw [card_phi] at hhi
    have hz' := hz x
    have heq : cost (r+1) V E x = cost (r+1) V E z := by dsimp [x] at *; omega
    have hcard : card V E D = V.length*r+cost (r+1) V E x := by dsimp [x] at *; omega
    exact ⟨fun y => by rw [heq]; exact hz y,phi_of_equal V E D hc hcard⟩
  · rintro ⟨hx,heq⟩
    let x := fun v => D (base v)
    have hc : certified E D := by rw [heq]; exact hcert x hx
    refine ⟨hc,?_⟩
    intro T hT
    have hlow := card_lower V E T hT
    have hmin := hx (fun v => T (base v))
    calc
      card V E D = V.length*r+cost (r+1) V E x := by rw [heq,card_phi]
      _ ≤ card V E T := by dsimp [x] at *; omega

theorem literal_boundary [DecidableEq α] (V : List α) (E : List (Edge α)) {r : Nat}
    (hr : 0<r) (hn : V.Nodup) (hall : ∀ v, v ∈ V) (hl : ∀ e ∈ E, e.1 ≠ e.2)
    (hd : ∀ v, degree E v ≤ r+1) (D : CoronaV α E.length r → Bool) :
    minimumCertified V E D ↔
      (∀ v, D (base v)=true → degree E v=r+1) ∧
      (∀ e ∈ E, ¬(D (base e.1)=true ∧ D (base e.2)=true)) ∧
      D=phi E (fun v => D (base v)) := by
  rw [literal_uniform_bijection V E hr hn hall hl]
  rw [min_at_degree_boundary (r+1) V E _ hn (fun e _ => ⟨hall e.1,hall e.2⟩) (fun v _ => hd v)]
  simp [hall, and_assoc]

#print axioms selected_degree
#print axioms exists_minimumCost
#print axioms literal_uniform_bijection
#print axioms literal_boundary

end UniformBudget29
