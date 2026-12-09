import Std

set_option linter.unusedSimpArgs false
attribute [-simp] List.get_eq_getElem

/-! Uniform one-leaf subdivided coronas: exact b-matching certificate and
    cycle-gadget Boolean bijection. Uses only Lean Std. -/
namespace UniformCorona98

def sumBy (l : List α) (f : α → Nat) : Nat := (l.map f).sum

def bit (b : Bool) : Nat := if b then 1 else 0

@[simp] theorem sum_nil (f : α → Nat) : sumBy [] f = 0 := rfl
@[simp] theorem sum_cons (a : α) (l : List α) (f : α → Nat) :
    sumBy (a :: l) f = f a + sumBy l f := rfl

theorem sum_append (l r : List α) (f : α → Nat) :
    sumBy (l ++ r) f = sumBy l f + sumBy r f := by
  simp [sumBy, List.sum_append]

theorem sum_congr (l : List α) (f g : α → Nat)
    (h : ∀ a ∈ l, f a = g a) : sumBy l f = sumBy l g := by
  unfold sumBy
  rw [List.map_congr_left h]

theorem sum_add (l : List α) (f g : α → Nat) :
    sumBy l (fun a => f a + g a) = sumBy l f + sumBy l g := by
  induction l with
  | nil => rfl
  | cons a l ih => simp only [sum_cons, ih]; omega

theorem sum_const (l : List α) (c : Nat) : sumBy l (fun _ => c) = l.length * c := by
  induction l with
  | nil => simp
  | cons a l ih => simp [ih, Nat.add_mul, Nat.add_comm]

theorem sum_mul (l : List α) (c : Nat) (f : α → Nat) :
    sumBy l (fun a => c * f a) = c * sumBy l f := by
  induction l with
  | nil => simp
  | cons a l ih => simp [ih, Nat.mul_add]

theorem sum_zero_iff (l : List α) (f : α → Nat) :
    sumBy l f = 0 ↔ ∀ a ∈ l, f a = 0 := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [sum_cons, Nat.add_eq_zero_iff, ih, List.mem_cons]
    constructor
    · rintro ⟨ha, hl⟩ b (rfl | hb)
      · exact ha
      · exact hl b hb
    · intro h
      exact ⟨h a (Or.inl rfl), fun b hb => h b (Or.inr hb)⟩

theorem sum_le (l : List α) (f g : α → Nat)
    (h : ∀ a ∈ l, f a ≤ g a) : sumBy l f ≤ sumBy l g := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [sum_cons]
    exact Nat.add_le_add (h a (by simp)) (ih fun b hb => h b (by simp [hb]))

theorem sum_eq_of_le (l : List α) (f g : α → Nat)
    (h : ∀ a ∈ l, f a ≤ g a) (hs : sumBy l f = sumBy l g) :
    ∀ a ∈ l, f a = g a := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have hhead := h a (by simp)
    have htail : ∀ b ∈ l, f b ≤ g b := fun b hb => h b (by simp [hb])
    have hle := sum_le l f g htail
    simp only [sum_cons] at hs
    intro b hb
    rcases List.mem_cons.mp hb with rfl | hb
    · omega
    · exact ih htail (by omega) b hb

theorem sum_comm (l : List α) (r : List β) (f : α → β → Nat) :
    sumBy l (fun a => sumBy r (f a)) = sumBy r (fun b => sumBy l (fun a => f a b)) := by
  induction l with
  | nil =>
    simp only [sum_nil]
    exact ((sum_zero_iff r _).2 fun _ _ => rfl).symm
  | cons a l ih =>
    simp only [sum_cons, ih, sum_add]

theorem sum_map (l : List α) (f : α → β) (g : β → Nat) :
    sumBy (l.map f) g = sumBy l (fun a => g (f a)) := by
  simp [sumBy, List.map_map, Function.comp_def]

theorem sum_point [DecidableEq α] (l : List α) (a : α) (f : α → Nat)
    (hn : l.Nodup) : sumBy l (fun b => if b = a then f b else 0) =
      if a ∈ l then f a else 0 := by
  induction l with
  | nil => simp
  | cons b l ih =>
    obtain ⟨hb, hn'⟩ := List.nodup_cons.mp hn
    simp only [sum_cons, ih hn', List.mem_cons]
    by_cases h : b = a
    · subst b; simp [hb]
    · have h' : a ≠ b := Ne.symm h
      simp [h, h']

abbrev Edge (α : Type) := α × α

def incidence [DecidableEq α] (e : Edge α) (v : α) : Nat :=
    (if v = e.1 then 1 else 0) + (if v = e.2 then 1 else 0)

def deg [DecidableEq α] (M : List (Edge α)) (v : α) : Nat :=
    sumBy M (fun e => incidence e v)

def uncovered (x : α → Bool) (e : Edge α) : Nat := bit (!x e.1 && !x e.2)

def doubled (x : α → Bool) (e : Edge α) : Nat := bit (x e.1 && x e.2)

def cost (V : List α) (E : List (Edge α)) (x : α → Bool) : Nat :=
    2 * sumBy V (fun v => bit (x v)) + sumBy E (uncovered x)

theorem incidence_mass [DecidableEq α] (V : List α) (e : Edge α) (x : α → Bool)
    (hn : V.Nodup) (h1 : e.1 ∈ V) (h2 : e.2 ∈ V) :
    sumBy V (fun v => incidence e v * bit (x v)) = bit (x e.1) + bit (x e.2) := by
  calc
    _ = sumBy V (fun v => (if v = e.1 then bit (x v) else 0) +
                    (if v = e.2 then bit (x v) else 0)) := by
      apply sum_congr
      intro v _
      simp only [incidence, Nat.add_mul]
      congr 1 <;> split <;> simp_all
    _ = _ := by rw [sum_add, sum_point V e.1 _ hn, sum_point V e.2 _ hn]; simp [h1,h2]

theorem edge_mass [DecidableEq α] (V : List α) (M : List (Edge α)) (x : α → Bool)
    (hn : V.Nodup) (he : ∀ e ∈ M, e.1 ∈ V ∧ e.2 ∈ V) :
    sumBy V (fun v => deg M v * bit (x v)) =
    sumBy M (fun e => bit (x e.1) + bit (x e.2)) := by
  calc
    _ = sumBy V (fun v => sumBy M (fun e => incidence e v * bit (x v))) := by
      apply sum_congr
      intro v _
      rw [Nat.mul_comm, deg, ← sum_mul]
      apply sum_congr
      intro e _
      exact Nat.mul_comm _ _
    _ = sumBy M (fun e => sumBy V (fun v => incidence e v * bit (x v))) := sum_comm _ _ _
    _ = _ := sum_congr M _ _ (fun e he' => incidence_mass V e x hn (he e he').1 (he e he').2)

theorem local_edge (x : α → Bool) (e : Edge α) :
    bit (x e.1) + bit (x e.2) + uncovered x e = 1 + doubled x e := by
  cases h : x e.1 <;> cases k : x e.2 <;> simp [bit, uncovered, doubled, h, k]

theorem matching_gap [DecidableEq α] (V : List α) (M U : List (Edge α))
    (x : α → Bool) (hn : V.Nodup) (he : ∀ e ∈ M, e.1 ∈ V ∧ e.2 ∈ V)
    (hd : ∀ v ∈ V, deg M v ≤ 2) :
    cost V (M ++ U) x = M.length +
      sumBy V (fun v => (2 - deg M v) * bit (x v)) +
      sumBy M (doubled x) + sumBy U (uncovered x) := by
  have hmass := edge_mass V M x hn he
  have hsplit : 2 * sumBy V (fun v => bit (x v)) =
      sumBy V (fun v => (2 - deg M v) * bit (x v)) +
      sumBy V (fun v => deg M v * bit (x v)) := by
    rw [← sum_mul, ← sum_add]
    apply sum_congr
    intro v hv
    cases hx : x v <;> simp [bit, hx] <;> have := hd v hv <;> omega
  have hloc : sumBy M (fun e => bit (x e.1) + bit (x e.2)) + sumBy M (uncovered x) =
      M.length + sumBy M (doubled x) := by
    calc
      _ = sumBy M (fun e => bit (x e.1) + bit (x e.2) + uncovered x e) := (sum_add _ _ _).symm
      _ = sumBy M (fun e => 1 + doubled x e) := sum_congr M _ _ (fun e _ => local_edge x e)
      _ = _ := by rw [sum_add, sum_const]; simp
  unfold cost
  rw [sum_append, hsplit, hmass]
  omega

def tight [DecidableEq α] (V : List α) (M U : List (Edge α)) (x : α → Bool) : Prop :=
    (∀ v ∈ V, deg M v < 2 → x v = false) ∧
    (∀ e ∈ M, ¬ (x e.1 = true ∧ x e.2 = true)) ∧
    (∀ e ∈ U, x e.1 = true ∨ x e.2 = true)

theorem gap_iff [DecidableEq α] (V : List α) (M U : List (Edge α))
    (x : α → Bool) (hn : V.Nodup) (he : ∀ e ∈ M, e.1 ∈ V ∧ e.2 ∈ V)
    (hd : ∀ v ∈ V, deg M v ≤ 2) :
    cost V (M ++ U) x = M.length ↔ tight V M U x := by
  rw [matching_gap V M U x hn he hd]
  have hzero : (M.length + sumBy V (fun v => (2 - deg M v) * bit (x v)) +
       sumBy M (doubled x) + sumBy U (uncovered x) = M.length) ↔
       sumBy V (fun v => (2 - deg M v) * bit (x v)) = 0 ∧
       sumBy M (doubled x) = 0 ∧ sumBy U (uncovered x) = 0 := by omega
  rw [hzero, sum_zero_iff, sum_zero_iff, sum_zero_iff]
  unfold tight
  constructor
  · rintro ⟨hv, hm, hu⟩
    refine ⟨?_, ?_, ?_⟩
    · intro v hmem hlt
      have h := hv v hmem
      cases hx : x v <;> simp [bit,hx] at h ⊢ <;> omega
    · intro e he'
      have h := hm e he'
      cases h1 : x e.1 <;> cases h2 : x e.2 <;> simp [doubled,bit,h1,h2] at h ⊢
    · intro e he'
      have h := hu e he'
      cases h1 : x e.1 <;> cases h2 : x e.2 <;> simp [uncovered,bit,h1,h2] at h ⊢
  · rintro ⟨hv, hm, hu⟩
    refine ⟨?_, ?_, ?_⟩
    · intro v hmem
      by_cases hlt : deg M v < 2
      · simp [hv v hmem hlt, bit]
      · have : 2 - deg M v = 0 := by omega
        simp [this]
    · intro e he'
      have h := hm e he'
      cases h1 : x e.1 <;> cases h2 : x e.2 <;> simp [doubled,bit,h1,h2] at h ⊢
    · intro e he'
      have h := hu e he'
      cases h1 : x e.1 <;> cases h2 : x e.2 <;> simp [uncovered,bit,h1,h2] at h ⊢

theorem min_iff_tight [DecidableEq α] (V : List α) (M U : List (Edge α))
    (x : α → Bool) (hn : V.Nodup) (he : ∀ e ∈ M, e.1 ∈ V ∧ e.2 ∈ V)
    (hd : ∀ v ∈ V, deg M v ≤ 2) (hex : ∃ z, tight V M U z) :
    (∀ y, cost V (M ++ U) x ≤ cost V (M ++ U) y) ↔ tight V M U x := by
  obtain ⟨z,hz⟩ := hex
  have hz' := (gap_iff V M U z hn he hd).2 hz
  have hgap (y : α → Bool) := matching_gap V M U y hn he hd
  constructor
  · intro hm
    have := hm z
    apply (gap_iff V M U x hn he hd).1
    have := hgap x
    omega
  · intro hx y
    have := (gap_iff V M U x hn he hd).2 hx
    have := hgap y
    omega


/-! Literal subdivided corona. The base has an exhaustive duplicate-free vertex
    list; each edge is an index in the edge list. For a simple base the endpoints
    are distinct and each unordered pair occurs at most once. -/
inductive CoronaV (α : Type) (m : Nat) where
  | base : α → CoronaV α m
  | arm : α → CoronaV α m
  | tip : α → CoronaV α m
  | mid : Fin m → CoronaV α m
  deriving DecidableEq

open CoronaV

def adj (E : List (Edge α)) : CoronaV α E.length → CoronaV α E.length → Prop
  | base v, arm w => v = w
  | arm v, base w => v = w
  | tip v, arm w => v = w
  | arm v, tip w => v = w
  | base v, mid i => v = (E.get i).1 ∨ v = (E.get i).2
  | mid i, base v => v = (E.get i).1 ∨ v = (E.get i).2
  | _, _ => False

def dominates (E : List (Edge α)) (D : CoronaV α E.length → Bool) : Prop :=
    ∀ v, D v = true ∨ ∃ w, D w = true ∧ adj E v w

def certified (E : List (Edge α)) (D : CoronaV α E.length → Bool) : Prop :=
    dominates E D ∧ ∀ v, D v = true →
      (∀ w, adj E v w → D w = true) ∨
      ∃ w z, w ≠ z ∧ adj E v w ∧ adj E v z ∧ D w = false ∧ D z = false

def card (V : List α) (E : List (Edge α)) (D : CoronaV α E.length → Bool) : Nat :=
    sumBy V (fun v => bit (D (base v)) + bit (D (arm v)) + bit (D (tip v))) +
    sumBy (List.finRange E.length) (fun i => bit (D (mid i)))

def phi (E : List (Edge α)) (x : α → Bool) : CoronaV α E.length → Bool
  | base v => x v
  | arm _ => true
  | tip v => x v
  | mid i => !x (E.get i).1 && !x (E.get i).2

-- Graph statement fidelity: the listed adjacency is symmetric and loopless.
theorem adj_symm (E : List (Edge α)) (v w : CoronaV α E.length) :
    adj E v w ↔ adj E w v := by
  cases v <;> cases w <;> simp [adj, eq_comm]

theorem adj_irrefl (E : List (Edge α)) (v : CoronaV α E.length) : ¬ adj E v v := by
  cases v <;> simp [adj]

theorem sum_get (l : List α) (f : α → Nat) :
    sumBy (List.finRange l.length) (fun i => f (l.get i)) = sumBy l f := by
  induction l with
  | nil => simp [List.finRange]
  | cons a l ih =>
    simp only [List.length_cons, List.finRange_succ, sum_cons, sum_map, List.get_cons_zero]
    rw [← ih]
    congr 1

theorem arm_forced (E : List (Edge α)) (D : CoronaV α E.length → Bool)
    (hD : certified E D) (v : α) : D (arm v) = true := by
  apply Classical.byContradiction
  intro h
  have ha : D (arm v) = false := Bool.eq_false_iff.mpr h
  have ht : D (tip v) = true := by
    rcases hD.1 (tip v) with h | ⟨w, hw, hadj⟩
    · exact h
    · cases w <;> simp [adj] at hadj
      subst_vars
      simp [ha] at hw
  rcases hD.2 (tip v) ht with hs | ⟨w,z,hn,hw,hz,_,_⟩
  · have := hs (arm v) (by simp [adj]); simp [ha] at this
  · cases w <;> cases z <;> simp [adj] at hw hz
    subst_vars
    exact hn rfl

theorem tip_matches (E : List (Edge α)) (D : CoronaV α E.length → Bool)
    (hD : certified E D) (v : α) : D (tip v) = D (base v) := by
  have ha := arm_forced E D hD v
  rcases hD.2 (arm v) ha with hs | ⟨w,z,hn,hw,hz,hw',hz'⟩
  · rw [hs (tip v) (by simp [adj]), hs (base v) (by simp [adj])]
  · cases w <;> cases z <;> simp [adj] at hw hz
    all_goals subst_vars
    all_goals first | exact (hn rfl).elim | exact hw'.trans hz'.symm | exact hz'.trans hw'.symm

theorem uncovered_forced (E : List (Edge α)) (D : CoronaV α E.length → Bool)
    (hD : certified E D) (i : Fin E.length)
    (h1 : D (base (E.get i).1) = false) (h2 : D (base (E.get i).2) = false) :
    D (mid i) = true := by
  rcases hD.1 (mid i) with h | ⟨w, hw, ha⟩
  · exact h
  · cases w <;> simp [adj] at ha
    rcases ha with h | h <;> subst_vars <;> simp_all

theorem card_phi (V : List α) (E : List (Edge α)) (x : α → Bool) :
    card V E (phi E x) = V.length + cost V E x := by
  unfold card cost
  have hbase : sumBy V (fun v => bit (phi E x (base v)) + bit (phi E x (arm v)) +
       bit (phi E x (tip v))) = V.length + 2 * sumBy V (fun v => bit (x v)) := by
    calc
      _ = sumBy V (fun v => 1 + 2 * bit (x v)) := by
        apply sum_congr; intro v _; cases h : x v <;> simp [phi, bit, h]
      _ = _ := by rw [sum_add, sum_const, sum_mul]; simp
  have hmid : sumBy (List.finRange E.length) (fun i => bit (phi E x (mid i))) =
      sumBy E (uncovered x) := sum_get E (uncovered x)
  rw [hbase,hmid]; omega

theorem card_lower (V : List α) (E : List (Edge α))
    (D : CoronaV α E.length → Bool) (hD : certified E D) :
    V.length + cost V E (fun v => D (base v)) ≤ card V E D := by
  let x := fun v => D (base v)
  have hbase : sumBy V (fun v => bit (D (base v)) + bit (D (arm v)) + bit (D (tip v))) =
      sumBy V (fun v => bit (phi E x (base v)) + bit (phi E x (arm v)) + bit (phi E x (tip v))) := by
    apply sum_congr
    intro v _
    simp [phi, x, arm_forced E D hD v, tip_matches E D hD v]
  have hmid : ∀ i ∈ List.finRange E.length, bit (phi E x (mid i)) ≤ bit (D (mid i)) := by
    intro i _
    cases h1 : D (base (E.get i).1) <;> cases h2 : D (base (E.get i).2) <;>
      simp [phi, x, h1, h2, bit]
    simp [uncovered_forced E D hD i h1 h2]
  have hh := sum_le (List.finRange E.length) _ _ hmid
  rw [← card_phi V E x]
  unfold card
  rw [hbase]
  exact Nat.add_le_add_left hh _

theorem phi_of_equal (V : List α) (E : List (Edge α))
    (D : CoronaV α E.length → Bool) (hD : certified E D)
    (hcard : card V E D = V.length + cost V E (fun v => D (base v))) :
    D = phi E (fun v => D (base v)) := by
  let x := fun v => D (base v)
  have hbase : sumBy V (fun v => bit (D (base v)) + bit (D (arm v)) + bit (D (tip v))) =
      sumBy V (fun v => bit (phi E x (base v)) + bit (phi E x (arm v)) + bit (phi E x (tip v))) := by
    apply sum_congr
    intro v _
    simp [phi, x, arm_forced E D hD v, tip_matches E D hD v]
  have hmid : ∀ i ∈ List.finRange E.length, bit (phi E x (mid i)) ≤ bit (D (mid i)) := by
    intro i _
    cases h1 : D (base (E.get i).1) <;> cases h2 : D (base (E.get i).2) <;>
      simp [phi, x, h1, h2, bit]
    simp [uncovered_forced E D hD i h1 h2]
  rw [← card_phi V E x] at hcard
  unfold card at hcard
  rw [hbase] at hcard
  have heq : sumBy (List.finRange E.length) (fun i => bit (phi E x (mid i))) =
      sumBy (List.finRange E.length) (fun i => bit (D (mid i))) := by omega
  funext v
  cases v with
  | base v => rfl
  | arm v => exact arm_forced E D hD v
  | tip v => exact tip_matches E D hD v
  | mid i =>
    have h := sum_eq_of_le (List.finRange E.length) _ _ hmid heq i (List.mem_finRange i)
    cases h1 : D (mid i) <;> cases h2 : phi E x (mid i) <;> simp_all [bit]

theorem phi_certified (E : List (Edge α)) (x : α → Bool)
    (hnoloop : ∀ e ∈ E, e.1 ≠ e.2)
    (htwo : ∀ v, x v = true → ∃ i j : Fin E.length, i ≠ j ∧
      (v = (E.get i).1 ∨ v = (E.get i).2) ∧ (v = (E.get j).1 ∨ v = (E.get j).2)) :
    certified E (phi E x) := by
  constructor
  · intro v
    cases v with
    | base v => exact Or.inr ⟨arm v, rfl, by simp [adj]⟩
    | arm v => exact Or.inl rfl
    | tip v => exact Or.inr ⟨arm v, rfl, by simp [adj]⟩
    | mid i =>
      cases h1 : x (E.get i).1 <;> cases h2 : x (E.get i).2
      · left; simp [phi,h1,h2]
      · exact Or.inr ⟨base (E.get i).2, h2, by simp [adj]⟩
      · exact Or.inr ⟨base (E.get i).1, h1, by simp [adj]⟩
      · exact Or.inr ⟨base (E.get i).1, h1, by simp [adj]⟩
  · intro v hv
    cases v with
    | base v =>
      obtain ⟨i,j,hij,hi,hj⟩ := htwo v hv
      right
      refine ⟨mid i,mid j,?_,hi,hj,?_,?_⟩
      · intro h; exact hij (CoronaV.mid.inj h)
      · rcases hi with h | h <;> simp_all [phi]
      · rcases hj with h | h <;> simp_all [phi]
    | arm v =>
      cases h : x v
      · right
        exact ⟨base v,tip v,by simp,by simp [adj],by simp [adj],h,h⟩
      · left
        intro w hw
        cases w <;> simp [adj] at hw
        all_goals subst_vars
        all_goals exact h
    | tip v =>
      left
      intro w hw
      cases w <;> simp [adj] at hw
      subst_vars; rfl
    | mid i =>
      right
      have hh := hnoloop (E.get i) (List.get_mem E i)
      have h : x (E.get i).1 = false ∧ x (E.get i).2 = false := by
        cases h1 : x (E.get i).1 <;> cases h2 : x (E.get i).2 <;> simp_all [phi]
      exact ⟨base (E.get i).1,base (E.get i).2,fun z => hh (CoronaV.base.inj z),
        by simp [adj],by simp [adj],h.1,h.2⟩

theorem two_of_degree [DecidableEq α] (E : List (Edge α)) (v : α)
    (hnoloop : ∀ e ∈ E, e.1 ≠ e.2) (hd : 2 ≤ deg E v) :
    ∃ i j : Fin E.length, i ≠ j ∧
      (v = (E.get i).1 ∨ v = (E.get i).2) ∧ (v = (E.get j).1 ∨ v = (E.get j).2) := by
  let p := fun i : Fin E.length => v = (E.get i).1 ∨ v = (E.get i).2
  have hs : sumBy (List.finRange E.length) (fun i => incidence (E.get i) v) = deg E v :=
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
      apply (sum_zero_iff _ _).2
      intro i _
      have hn : ¬ p i := fun hi => hh ⟨i,hi⟩
      simp [p] at hn
      simp [incidence,hn.1,hn.2]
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
    · simp [huniq j hp, hb]
    · simp [p] at hp
      simp [incidence,hp.1,hp.2]
  rw [sum_point _ i _ (List.nodup_finRange _)] at hle
  simp at hle
  omega

def minimumCertified (V : List α) (E : List (Edge α)) (D : CoronaV α E.length → Bool) : Prop :=
    certified E D ∧ ∀ T, certified E T → card V E D ≤ card V E T

theorem matching_to_corona [DecidableEq α] (V : List α) (M U : List (Edge α))
    (hn : V.Nodup) (hall : ∀ v, v ∈ V) (hd : ∀ v, deg M v ≤ 2)
    (hl : ∀ e ∈ M ++ U, e.1 ≠ e.2) (hex : ∃ x, tight V M U x)
    (D : CoronaV α (M ++ U).length → Bool) :
    minimumCertified V (M ++ U) D ↔ ∃ x, tight V M U x ∧ D = phi (M ++ U) x := by
  have he : ∀ e ∈ M, e.1 ∈ V ∧ e.2 ∈ V := fun e _ => ⟨hall e.1,hall e.2⟩
  have hgap (x : α → Bool) := matching_gap V M U x hn he (fun v _ => hd v)
  have htight (x : α → Bool) := gap_iff V M U x hn he (fun v _ => hd v)
  have hcert (x : α → Bool) (hx : tight V M U x) : certified (M ++ U) (phi (M ++ U) x) := by
    apply phi_certified (M ++ U) x hl
    intro v hv
    have h1 : 2 ≤ deg M v := by
      apply Classical.byContradiction
      intro h
      have hlt : deg M v < 2 := by omega
      have hc := hx.1 v (hall v) hlt
      rw [hv] at hc
      contradiction
    have h2 : deg (M ++ U) v = deg M v + deg U v := sum_append M U _
    exact two_of_degree (M ++ U) v hl (by omega)
  have hbound (T : CoronaV α (M ++ U).length → Bool) (hT : certified (M ++ U) T) :
      V.length + M.length ≤ card V (M ++ U) T := by
    have hc := card_lower V (M ++ U) T hT
    have hg := hgap (fun v => T (base v))
    omega
  constructor
  · rintro ⟨hc,hm⟩
    obtain ⟨z,hz⟩ := hex
    have hcz := hcert z hz
    have hcard := card_phi V (M ++ U) z
    have hcost := (htight z).2 hz
    have hupper := hm _ hcz
    have hlow := card_lower V (M ++ U) D hc
    have hg := hgap (fun v => D (base v))
    let x := fun v => D (base v)
    have hcx : cost V (M ++ U) x = M.length := by dsimp [x]; omega
    have hEq : card V (M ++ U) D = V.length + cost V (M ++ U) x := by
      dsimp [x] at hcx ⊢
      omega
    exact ⟨x,(htight x).1 hcx,phi_of_equal V (M ++ U) D hc hEq⟩
  · rintro ⟨x,hx,rfl⟩
    refine ⟨hcert x hx,?_⟩
    intro T hT
    have hcard := card_phi V (M ++ U) x
    have hcost := (htight x).2 hx
    have := hbound T hT
    omega


/-! Explicit subcubic gadget graph. The abstract port type is subsequently
    instantiated by pairs (input vertex, cyclic port index). The two spare-port
    fillers are mirrored K(2,3)'s, including unused isolated-from-main fillers.
    They have unique optimal choices even when not connected to the port. -/
inductive Tag where
  | A | B | AL1 | AL2 | AR0 | AR1 | AR2 | BL0 | BL1 | BL2 | BR1 | BR2
  deriving DecidableEq, Repr

open Tag
abbrev GV (P : Type) := Tag × P

def tags : List Tag := [A,B,AL1,AL2,AR0,AR1,AR2,BL0,BL1,BL2,BR1,BR2]
def vertices (P : List π) : List (GV π) := tags.flatMap (fun t => P.map (fun p => (t,p)))

theorem vertices_all (P : List π) (h : ∀ p, p ∈ P) (v : GV π) : v ∈ vertices P := by
  obtain ⟨t,p⟩ := v
  apply List.mem_flatMap.mpr
  refine ⟨t,?_,List.mem_map.mpr ⟨p,h p,rfl⟩⟩
  cases t <;> simp [tags]

theorem vertices_nodup (P : List π) (h : P.Nodup) : (vertices P).Nodup := by
  unfold vertices
  apply List.pairwise_flatMap.mpr
  constructor
  · intro t _
    apply List.pairwise_map.mpr
    exact h.imp (fun hneq heq => hneq (congrArg Prod.snd heq))
  · have ht : tags.Nodup := by decide
    apply ht.imp
    intro a b hab x hx y hy heq
    obtain ⟨p,_,rfl⟩ := List.mem_map.mp hx
    obtain ⟨q,_,rfl⟩ := List.mem_map.mp hy
    exact hab (congrArg Prod.fst heq)

def tagged (t u : Tag) (L : List (π × π)) : List (Edge (GV π)) :=
    L.map (fun e => ((t,e.1),(u,e.2)))
def diag (P : List π) : List (π × π) := P.map (fun p => (p,p))
def rotatePairs (P : List π) (next : π → π) : List (π × π) := P.map (fun p => (next p,p))
def reversePairs (Q : List (π × π)) : List (π × π) := Q.map Prod.swap
def src (Q : List (π × π)) : List π := Q.map Prod.fst
def dst (Q : List (π × π)) : List π := Q.map Prod.snd

def missing [DecidableEq π] (P L : List π) : List π := P.filter (fun p => decide (p ∉ L))

def gadgetM [DecidableEq π] (P : List π) (next : π → π) (Q : List (π × π)) : List (Edge (GV π)) :=
    tagged A B (rotatePairs P next) ++ tagged A B (reversePairs Q) ++
    tagged A AR0 (diag (missing P (dst Q))) ++ tagged BL0 B (diag (missing P (src Q))) ++
    tagged AL1 AR1 (diag P) ++ tagged AL1 AR2 (diag P) ++
    tagged AL2 AR1 (diag P) ++ tagged AL2 AR2 (diag P) ++
    tagged BL1 BR1 (diag P) ++ tagged BL1 BR2 (diag P) ++
    tagged BL2 BR1 (diag P) ++ tagged BL2 BR2 (diag P)

def gadgetU (P : List π) : List (Edge (GV π)) :=
    tagged A B (diag P) ++ tagged AL1 AR0 (diag P) ++ tagged AL2 AR0 (diag P) ++
    tagged BL0 BR1 (diag P) ++ tagged BL0 BR2 (diag P)

def occ [DecidableEq π] (L : List π) (p : π) : Nat := sumBy L (fun q => if q = p then 1 else 0)

theorem occ_nodup [DecidableEq π] (L : List π) (p : π) (h : L.Nodup) :
    occ L p = if p ∈ L then 1 else 0 := sum_point L p (fun _ => 1) h

theorem occ_missing [DecidableEq π] (P L : List π) (p : π)
    (hn : P.Nodup) (ha : p ∈ P) : occ (missing P L) p = if p ∈ L then 0 else 1 := by
  unfold missing
  rw [occ_nodup _ _ (List.Nodup.sublist List.filter_sublist hn)]
  by_cases hp : p ∈ L <;> simp [List.mem_filter,ha,hp]

theorem occ_perm [DecidableEq π] (P : List π) (next : π → π)
    (hn : P.Nodup) (ha : ∀ p, p ∈ P)
    (hi : ∀ a b, next a = next b → a = b) (hs : ∀ p, ∃ q, next q = p)
    (p : π) : occ (P.map next) p = 1 := by
  apply (show occ (P.map next) p = if p ∈ P.map next then 1 else 0 from
      occ_nodup _ _ (List.pairwise_map.mpr (hn.imp (fun hneq heq => hneq (hi _ _ heq))))) |>.trans
  have hm : p ∈ P.map next := by
    obtain ⟨q,hq⟩ := hs p
    exact List.mem_map.mpr ⟨q,ha q,hq⟩
  simp [hm]

theorem deg_append [DecidableEq α] (L R : List (Edge α)) (v : α) :
    deg (L ++ R) v = deg L v + deg R v := sum_append L R _

theorem tag_count [DecidableEq π] (s t : Tag) (L : List π) (p : π) :
    sumBy L (fun q => if (s,p) = (t,q) then 1 else 0) =
      if s = t then occ L p else 0 := by
  by_cases h : s = t
  · subst s
    simp only [ite_eq_left rfl, occ]
    apply sum_congr
    intro q _
    by_cases hq : q = p
    · subst q; simp
    · have hp : (t,p) ≠ (t,q) := fun h' => hq ((congrArg Prod.snd h').symm)
      simp only [ite_eq_right hp, ite_eq_right hq]
  · rw [ite_eq_right h]
    apply (sum_zero_iff _ _).2
    intro q _
    exact ite_eq_right (fun h' => h (congrArg Prod.fst h'))

theorem degree_tagged [DecidableEq π] (t u s : Tag) (L : List (π × π)) (p : π) :
    deg (tagged t u L) (s,p) = (if s = t then occ (src L) p else 0) +
      (if s = u then occ (dst L) p else 0) := by
  unfold deg tagged
  rw [sum_map]
  change sumBy L (fun e => (if (s,p) = (t,e.1) then 1 else 0) +
       (if (s,p) = (u,e.2) then 1 else 0)) = _
  rw [sum_add]
  have h1 := tag_count s t (src L) p
  have h2 := tag_count s u (dst L) p
  unfold src at h1
  unfold dst at h2
  rw [sum_map] at h1 h2
  rw [h1,h2]; rfl

@[simp] theorem src_diag (P : List π) : src (diag P) = P := by simp [src,diag,List.map_map,Function.comp_def]
@[simp] theorem dst_diag (P : List π) : dst (diag P) = P := by simp [dst,diag,List.map_map,Function.comp_def]
@[simp] theorem src_rotate (P : List π) (next : π → π) : src (rotatePairs P next) = P.map next := by
  simp [src,rotatePairs,List.map_map,Function.comp_def]
@[simp] theorem dst_rotate (P : List π) (next : π → π) : dst (rotatePairs P next) = P := by
  simp [dst,rotatePairs,List.map_map,Function.comp_def]
@[simp] theorem src_reverse (Q : List (π × π)) : src (reversePairs Q) = dst Q := by
  simp [src,dst,reversePairs,List.map_map,Function.comp_def]
@[simp] theorem dst_reverse (Q : List (π × π)) : dst (reversePairs Q) = src Q := by
  simp [src,dst,reversePairs,List.map_map,Function.comp_def]

def matchDegree [DecidableEq π] (Q : List (π × π)) (v : GV π) : Nat :=
    match v.1 with
    | AR0 => if v.2 ∈ dst Q then 0 else 1
    | BL0 => if v.2 ∈ src Q then 0 else 1
    | _ => 2

def unmatchDegree (t : Tag) : Nat :=
    match t with
    | AR0 | BL0 => 2
    | A | B | AL1 | AL2 | BR1 | BR2 => 1
    | _ => 0

theorem gadget_degreeM [DecidableEq π] (P : List π) (next : π → π) (Q : List (π × π))
    (hn : P.Nodup) (ha : ∀ p, p ∈ P)
    (hi : ∀ a b, next a = next b → a = b) (hs : ∀ p, ∃ q, next q = p)
    (hsrc : (src Q).Nodup) (hdst : (dst Q).Nodup) (v : GV π) :
    deg (gadgetM P next Q) v = matchDegree Q v := by
  obtain ⟨t,p⟩ := v
  have hp : occ P p = 1 := by rw [occ_nodup _ _ hn]; simp [ha p]
  have hnxt := occ_perm P next hn ha hi hs p
  have hms := occ_missing P (src Q) p hn (ha p)
  have hmt := occ_missing P (dst Q) p hn (ha p)
  have hoS := occ_nodup (src Q) p hsrc
  have hoT := occ_nodup (dst Q) p hdst
  cases t <;> simp [gadgetM,deg_append,degree_tagged,matchDegree,hp,hnxt,hms,hmt,hoS,hoT]
  all_goals split <;> simp_all

theorem gadget_degreeU [DecidableEq π] (P : List π) (hn : P.Nodup) (ha : ∀ p, p ∈ P)
    (v : GV π) : deg (gadgetU P) v = unmatchDegree v.1 := by
  obtain ⟨t,p⟩ := v
  have hp : occ P p = 1 := by rw [occ_nodup _ _ hn]; simp [ha p]
  cases t <;> simp [gadgetU,deg_append,degree_tagged,unmatchDegree,hp]

def isLeft (t : Tag) : Bool :=
    match t with
    | A | AL1 | AL2 | BL0 | BL1 | BL2 => true
    | _ => false

theorem gadget_bipartite [DecidableEq π] (P : List π) (next : π → π) (Q : List (π × π))
    (e : Edge (GV π)) (h : e ∈ gadgetM P next Q ++ gadgetU P) :
    isLeft e.1.1 = true ∧ isLeft e.2.1 = false := by
  simp only [gadgetM,gadgetU,List.mem_append,tagged,List.mem_map] at h
  rcases h with (((((((((((h|h)|h)|h)|h)|h)|h)|h)|h)|h)|h)|h) | ((((h|h)|h)|h)|h) <;>
    obtain ⟨q,_,rfl⟩ := h <;> constructor <;> rfl

theorem gadget_degrees [DecidableEq π] (P : List π) (next : π → π) (Q : List (π × π))
    (hn : P.Nodup) (ha : ∀ p, p ∈ P)
    (hi : ∀ a b, next a = next b → a = b) (hs : ∀ p, ∃ q, next q = p)
    (hsrc : (src Q).Nodup) (hdst : (dst Q).Nodup) (v : GV π) :
    deg (gadgetM P next Q) v ≤ 2 ∧
      2 ≤ deg (gadgetM P next Q ++ gadgetU P) v ∧
      deg (gadgetM P next Q ++ gadgetU P) v ≤ 3 := by
  rw [deg_append,gadget_degreeM P next Q hn ha hi hs hsrc hdst,
    gadget_degreeU P hn ha]
  obtain ⟨t,p⟩ := v
  cases t <;> simp [matchDegree,unmatchDegree]
  all_goals split <;> decide


def padOK (x : GV π → Bool) (p : π) : Prop :=
    x (AL1,p) = true ∧ x (AL2,p) = true ∧ x (AR0,p) = false ∧
    x (AR1,p) = false ∧ x (AR2,p) = false ∧ x (BL0,p) = false ∧
    x (BL1,p) = false ∧ x (BL2,p) = false ∧ x (BR1,p) = true ∧ x (BR2,p) = true

def localOK (next : π → π) (Q : List (π × π)) (x : GV π → Bool) : Prop :=
    (∀ p, x (A,p) = true ∨ x (B,p) = true) ∧
    (∀ p, ¬ (x (A,next p) = true ∧ x (B,p) = true)) ∧
    (∀ e ∈ Q, ¬ (x (A,e.2) = true ∧ x (B,e.1) = true)) ∧
    (∀ p, padOK x p)

theorem gadget_tight [DecidableEq π] (P : List π) (next : π → π) (Q : List (π × π))
    (hn : P.Nodup) (ha : ∀ p, p ∈ P)
    (hi : ∀ a b, next a = next b → a = b) (hs : ∀ p, ∃ q, next q = p)
    (hsrc : (src Q).Nodup) (hdst : (dst Q).Nodup) (x : GV π → Bool) :
    tight (vertices P) (gadgetM P next Q) (gadgetU P) x ↔ localOK next Q x := by
  have hdeg := gadget_degreeM P next Q hn ha hi hs hsrc hdst
  constructor
  · rintro ⟨hslack,hm,hu⟩
    simp only [gadgetM,List.forall_mem_append,tagged,List.forall_mem_map,diag,
      rotatePairs,reversePairs,and_assoc,Prod.swap,Prod.fst,Prod.snd] at hm
    simp only [gadgetU,List.forall_mem_append,tagged,List.forall_mem_map,diag,
      and_assoc,Prod.fst,Prod.snd] at hu
    rcases hm with ⟨hc,hcross,hfa,hfb,ha11,ha12,ha21,ha22,hb11,hb12,hb21,hb22⟩
    rcases hu with ⟨hdiag,ha1,ha2,hb1,hb2⟩
    refine ⟨fun p => hdiag p (ha p),fun p => hc p (ha p),hcross,?_⟩
    intro p
    have ha0 : x (AR0,p) = false := by
      apply hslack _ (vertices_all P ha _)
      rw [hdeg]
      simp [matchDegree]; split <;> decide
    have hb0 : x (BL0,p) = false := by
      apply hslack _ (vertices_all P ha _)
      rw [hdeg]
      simp [matchDegree]; split <;> decide
    have hal1 := ha1 p (ha p)
    have hal2 := ha2 p (ha p)
    have hbr1 := hb1 p (ha p)
    have hbr2 := hb2 p (ha p)
    simp [ha0,hb0] at hal1 hal2 hbr1 hbr2
    have har1 := ha11 p (ha p)
    have har2 := ha12 p (ha p)
    have hbl1 := hb11 p (ha p)
    have hbl2 := hb21 p (ha p)
    simp [hal1,hbr1] at har1 har2 hbl1 hbl2
    exact ⟨hal1,hal2,ha0,har1,har2,hb0,hbl1,hbl2,hbr1,hbr2⟩
  · rintro ⟨hdiag,hcycle,hcross,hpad⟩
    refine ⟨?_,?_,?_⟩
    · rintro ⟨t,p⟩ _ hlt
      rw [hdeg] at hlt
      have hp := hpad p
      rcases hp with ⟨ha1,ha2,ha0,har1,har2,hb0,hbl1,hbl2,hb1,hb2⟩
      cases t <;> simp [matchDegree] at hlt <;> assumption
    · simp only [gadgetM,List.forall_mem_append,tagged,List.forall_mem_map,diag,
        rotatePairs,reversePairs,and_assoc,Prod.swap,Prod.fst,Prod.snd]
      refine ⟨fun p _ => hcycle p,hcross,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
      all_goals
        intro p _
        rcases hpad p with ⟨ha1,ha2,ha0,har1,har2,hb0,hbl1,hbl2,hb1,hb2⟩
        simp [ha0,hb0,ha1,ha2,har1,har2,hbl1,hbl2,hb1,hb2]
    · simp only [gadgetU,List.forall_mem_append,tagged,List.forall_mem_map,diag,
        and_assoc,Prod.fst,Prod.snd]
      refine ⟨fun p _ => hdiag p,?_,?_,?_,?_⟩
      all_goals
        intro p _
        rcases hpad p with ⟨ha1,ha2,ha0,har1,har2,hb0,hbl1,hbl2,hb1,hb2⟩
        simp [ha1,ha2,hb1,hb2]


/-! Ports: a fixed common cyclic length at least two suffices; for a graph
    on n vertices choose this length at least the maximum input degree. -/
def nextFin {k : Nat} (i : Fin (k+2)) : Fin (k+2) :=
    if h : i.val + 1 < k+2 then ⟨i.val+1,h⟩ else 0

theorem nextFin_inj {k : Nat} (i j : Fin (k+2)) (h : nextFin i = nextFin j) : i = j := by
  have hh := congrArg Fin.val h
  unfold nextFin at hh
  split at hh <;> split at hh <;> simp only [Fin.val_zero] at hh <;>
    apply Fin.ext <;> omega

theorem nextFin_surj {k : Nat} (j : Fin (k+2)) : ∃ i, nextFin i = j := by
  by_cases h : j.val = 0
  · let i : Fin (k+2) := ⟨k+1,by omega⟩
    refine ⟨i,?_⟩
    have hp : ¬ i.val+1 < k+2 := by dsimp [i]; omega
    rw [nextFin,dite_eq_right hp]
    exact Fin.ext h.symm
  · let i : Fin (k+2) := ⟨j.val-1,by omega⟩
    refine ⟨i,?_⟩
    have hp : i.val+1 < k+2 := by dsimp [i]; omega
    rw [nextFin,dite_eq_left hp]
    apply Fin.ext
    dsimp [i]
    omega

theorem nextFin_ne {k : Nat} (i : Fin (k+2)) : nextFin i ≠ i := by
  intro h
  have hh := congrArg Fin.val h
  unfold nextFin at hh
  split at hh <;> simp only [Fin.val_zero] at hh <;> omega

theorem cyclic_constant {k : Nat} (b : Fin (k+2) → Bool)
    (hstep : ∀ i, b i = true → b (nextFin i) = true) : ∀ i, b i = b 0 := by
  have advance (i : Fin (k+2)) (hi : b i = true) :
      ∀ t (ht : i.val+t < k+2), b ⟨i.val+t,ht⟩ = true := by
    intro t
    induction t with
    | zero => intro ht; simpa using hi
    | succ t ih =>
      intro ht
      have hp : i.val+t < k+2 := by omega
      have hh := hstep ⟨i.val+t,hp⟩ (ih hp)
      have hn : nextFin (⟨i.val+t,hp⟩ : Fin (k+2)) = ⟨i.val+(t+1),ht⟩ := by
        unfold nextFin
        split
        · apply Fin.ext; simp only [Fin.val_mk]; omega
        · simp only [Fin.val_mk] at *; omega
      simpa only [hn] using hh
  have fromZero (hz : b 0 = true) (i : Fin (k+2)) : b i = true := by
    have hh := advance 0 hz i.val (by simp [i.isLt])
    simpa using hh
  have toZero (i : Fin (k+2)) (hi : b i = true) : b 0 = true := by
    have hh := advance i hi (k+1-i.val) (by omega)
    have he : (⟨i.val+(k+1-i.val),by omega⟩ : Fin (k+2)) = ⟨k+1,by omega⟩ := by
      apply Fin.ext; simp only [Fin.val_mk]; omega
    rw [he] at hh
    have ht := hstep _ hh
    have hn : nextFin (⟨k+1,by omega⟩ : Fin (k+2)) = 0 := by
      have hp : ¬ (⟨k+1,by omega⟩ : Fin (k+2)).val+1 < k+2 := by change ¬ k+1+1 < k+2; omega
      rw [nextFin,dite_eq_right hp]
    simpa only [hn] using ht
  intro i
  cases hz : b 0
  · apply Bool.eq_false_iff.mpr
    intro hi
    have := toZero i hi
    simp_all
  · exact fromZero hz i

theorem cycle_rigid {k : Nat} (a b : Fin (k+2) → Bool)
    (hd : ∀ i, a i = true ∨ b i = true)
    (hm : ∀ i, ¬ (a (nextFin i) = true ∧ b i = true)) :
    ∀ i, a i = !b 0 ∧ b i = b 0 := by
  have hb : ∀ i, b i = b 0 := by
    apply cyclic_constant
    intro i hi
    have hh := hm i
    rcases hd (nextFin i) with h | h
    · exact False.elim (hh ⟨h,hi⟩)
    · exact h
  intro i
  refine ⟨?_,hb i⟩
  cases hz : b 0
  · have hh := hb i
    rcases hd i with h | h
    · simpa [hz] using h
    · simp_all
  · obtain ⟨j,hj⟩ := nextFin_surj i
    have hh := hm j
    rw [hj,hb j,hz] at hh
    simpa [hz,Bool.not_eq_true] using hh

abbrev Port (n k : Nat) := Fin n × Fin (k+2)
def ports (n k : Nat) : List (Port n k) :=
    (List.finRange n).flatMap (fun v => (List.finRange (k+2)).map (fun i => (v,i)))
def portNext {n k : Nat} (p : Port n k) : Port n k := (p.1,nextFin p.2)

theorem ports_all {n k : Nat} (p : Port n k) : p ∈ ports n k :=
    List.mem_flatMap.mpr ⟨p.1,List.mem_finRange _,List.mem_map.mpr ⟨p.2,List.mem_finRange _,rfl⟩⟩

theorem ports_nodup (n k : Nat) : (ports n k).Nodup := by
  unfold ports
  apply List.pairwise_flatMap.mpr
  constructor
  · intro v _
    apply List.pairwise_map.mpr
    exact (List.nodup_finRange _).imp (fun hn he => hn (congrArg Prod.snd he))
  · apply (List.nodup_finRange n).imp
    intro v w hneq a ha b hb he
    obtain ⟨i,_,rfl⟩ := List.mem_map.mp ha
    obtain ⟨j,_,rfl⟩ := List.mem_map.mp hb
    exact hneq (congrArg Prod.fst he)

theorem portNext_inj {n k : Nat} (p q : Port n k) (h : portNext p = portNext q) : p = q := by
  change (p.1,nextFin p.2) = (q.1,nextFin q.2) at h
  have hh := Prod.mk.inj h
  exact Prod.ext hh.1 (nextFin_inj _ _ hh.2)

theorem portNext_surj {n k : Nat} (p : Port n k) : ∃ q, portNext q = p := by
  obtain ⟨j,hj⟩ := nextFin_surj p.2
  exact ⟨(p.1,j),Prod.ext rfl hj⟩

theorem portNext_ne {n k : Nat} (p : Port n k) : portNext p ≠ p := by
  intro h
  exact nextFin_ne p.2 (congrArg Prod.snd h)

def state {n : Nat} (side I : Fin n → Bool) (v : Fin n) : Bool :=
    if side v then I v else !I v

def encode {n k : Nat} (side I : Fin n → Bool) : GV (Port n k) → Bool
  | (A,p) => !state side I p.1
  | (B,p) => state side I p.1
  | (AL1,_) | (AL2,_) | (BR1,_) | (BR2,_) => true
  | _ => false

def decode {n k : Nat} (side : Fin n → Bool) (x : GV (Port n k) → Bool) (v : Fin n) : Bool :=
    if side v then x (B,(v,0)) else !x (B,(v,0))

def independent {n k : Nat} (Q : List (Port n k × Port n k)) (I : Fin n → Bool) : Prop :=
    ∀ e ∈ Q, ¬ (I e.1.1 = true ∧ I e.2.1 = true)

theorem decode_encode {n k : Nat} (side I : Fin n → Bool) :
    decode side (encode (k:=k) side I) = I := by
  funext v
  cases h : side v <;> simp [decode,encode,state,h]

theorem encode_injective {n k : Nat} (side I J : Fin n → Bool)
    (h : encode (k:=k) side I = encode (k:=k) side J) : I = J := by
  have h' := congrArg (decode side) h
  simpa only [decode_encode] using h'

theorem local_encode_iff {n k : Nat} (Q : List (Port n k × Port n k)) (side I : Fin n → Bool)
    (hside : ∀ e ∈ Q, side e.1.1 = true ∧ side e.2.1 = false) :
    localOK portNext Q (encode side I) ↔ independent Q I := by
  constructor
  · intro h e he
    have hh := h.2.2.1 e he
    have hs := hside e he
    have hA : encode side I (A,e.2) = I e.2.1 := by simp [encode,state,hs.2]
    have hB : encode side I (B,e.1) = I e.1.1 := by simp [encode,state,hs.1]
    rw [hA,hB] at hh
    exact fun hi => hh ⟨hi.2,hi.1⟩
  · intro h
    refine ⟨?_,?_,?_,?_⟩
    · intro p
      cases hs : state side I p.1 <;> simp [encode,hs]
    · intro p
      cases hs : state side I p.1 <;> simp [encode,portNext,hs]
    · intro e he
      have hs := hside e he
      have hA : encode side I (A,e.2) = I e.2.1 := by simp [encode,state,hs.2]
      have hB : encode side I (B,e.1) = I e.1.1 := by simp [encode,state,hs.1]
      rw [hA,hB]
      exact fun hi => h e he ⟨hi.2,hi.1⟩
    · intro p
      simp [padOK,encode]

theorem local_decode {n k : Nat} (Q : List (Port n k × Port n k)) (side : Fin n → Bool)
    (x : GV (Port n k) → Bool) (hx : localOK portNext Q x) :
    x = encode side (decode side x) := by
  have hr (v : Fin n) (i : Fin (k+2)) :
      x (A,(v,i)) = !x (B,(v,0)) ∧ x (B,(v,i)) = x (B,(v,0)) :=
    cycle_rigid (fun i => x (A,(v,i))) (fun i => x (B,(v,i)))
      (fun i => hx.1 (v,i)) (fun i => hx.2.1 (v,i)) i
  have hs (v : Fin n) : state side (decode side x) v = x (B,(v,0)) := by
    cases h : side v <;> simp [state,decode,h]
  funext u
  obtain ⟨t,v,i⟩ := u
  have hp := hx.2.2.2 (v,i)
  rcases hp with ⟨ha1,ha2,ha0,har1,har2,hb0,hbl1,hbl2,hb1,hb2⟩
  cases t <;> simp [encode,hs,(hr v i).1,(hr v i).2,ha1,ha2,ha0,har1,har2,hb0,hbl1,hbl2,hb1,hb2]

theorem local_bijection {n k : Nat} (Q : List (Port n k × Port n k)) (side : Fin n → Bool)
    (hside : ∀ e ∈ Q, side e.1.1 = true ∧ side e.2.1 = false) (x : GV (Port n k) → Bool) :
    localOK portNext Q x ↔ ∃ I, independent Q I ∧ x = encode side I := by
  constructor
  · intro hx
    have he := local_decode Q side x hx
    refine ⟨decode side x,?_,he⟩
    exact (local_encode_iff Q side _ hside).1 (he ▸ hx)
  · rintro ⟨I,hI,rfl⟩
    exact (local_encode_iff Q side I hside).2 hI


theorem nodup_map_of_inj (L : List α) (f : α → β) (hn : L.Nodup)
    (hi : ∀ a b, f a = f b → a = b) : (L.map f).Nodup := by
  apply List.pairwise_map.mpr
  exact hn.imp (fun hneq heq => hneq (hi _ _ heq))

theorem nodup_tagged (t u : Tag) (L : List (π × π)) (hn : L.Nodup) :
    (tagged t u L).Nodup := by
  apply nodup_map_of_inj _ _ hn
  intro a b h
  have hh := Prod.mk.inj h
  exact Prod.ext (Prod.mk.inj hh.1).2 (Prod.mk.inj hh.2).2

theorem nodup_diag (P : List π) (hn : P.Nodup) : (diag P).Nodup :=
    nodup_map_of_inj _ _ hn (fun _ _ h => congrArg Prod.fst h)

theorem nodup_rotate (P : List π) (next : π → π) (hn : P.Nodup) :
    (rotatePairs P next).Nodup := nodup_map_of_inj _ _ hn (fun _ _ h => congrArg Prod.snd h)

theorem nodup_reverse (Q : List (π × π)) (h : Q.Nodup) : (reversePairs Q).Nodup := by
  apply nodup_map_of_inj _ _ h
  intro a b hh
  exact Prod.ext (congrArg Prod.snd hh) (congrArg Prod.fst hh)

theorem src_nodup_implies (Q : List (π × π)) (h : (src Q).Nodup) : Q.Nodup := by
  unfold src at h
  have hh := List.pairwise_map.mp h
  exact hh.imp (fun hneq heq => hneq (congrArg Prod.fst heq))

-- All mapped pairs are ordered left-to-right. Hence Nodup below also excludes
-- duplicate *unordered* edges; reversed duplicates are impossible.
set_option maxHeartbeats 3000000 in
theorem gadget_simple {n k : Nat} (Q : List (Port n k × Port n k))
    (hsrc : (src Q).Nodup) (hcross : ∀ e ∈ Q, e.1.1 ≠ e.2.1) :
    (gadgetM (ports n k) portNext Q ++ gadgetU (ports n k)).Nodup := by
  have hp := ports_nodup n k
  have hq := src_nodup_implies Q hsrc
  have hm1 : (missing (ports n k) (dst Q)).Nodup := List.Nodup.sublist List.filter_sublist hp
  have hm2 : (missing (ports n k) (src Q)).Nodup := List.Nodup.sublist List.filter_sublist hp
  simp only [gadgetM,gadgetU,List.nodup_append,List.forall_mem_append]
  repeat' apply And.intro
  all_goals first
    | exact nodup_tagged _ _ _ (nodup_rotate _ _ hp)
    | exact nodup_tagged _ _ _ (nodup_reverse _ hq)
    | exact nodup_tagged _ _ _ (nodup_diag _ hp)
    | exact nodup_tagged _ _ _ (nodup_diag _ hm1)
    | exact nodup_tagged _ _ _ (nodup_diag _ hm2)
    | skip
  all_goals
    simp only [tagged,List.forall_mem_map,diag,rotatePairs,reversePairs,Prod.swap,
      Prod.fst,Prod.snd]
    intro a ha
    repeat' apply And.intro
    all_goals
      intro b hb he
      simp at he
  · apply hcross b hb
    have h1 := congrArg (fun p : Port n k => p.1) he.1
    change a.1 = b.2.1 at h1
    have h2 := congrArg (fun p : Port n k => p.1) he.2
    exact h2.symm.trans h1
  · exact portNext_ne a (he.1.trans he.2.symm)
  · apply hcross a ha
    exact congrArg (fun p : Port n k => p.1) (he.2.trans he.1.symm)


def portEdges {n k : Nat} (Q : List (Port n k × Port n k)) : List (Edge (GV (Port n k))) :=
    gadgetM (ports n k) portNext Q ++ gadgetU (ports n k)

theorem exact_port_reduction {n k : Nat} (Q : List (Port n k × Port n k))
    (side : Fin n → Bool) (hside : ∀ e ∈ Q, side e.1.1 = true ∧ side e.2.1 = false)
    (hsrc : (src Q).Nodup) (hdst : (dst Q).Nodup)
    (D : CoronaV (GV (Port n k)) (portEdges Q).length → Bool) :
    minimumCertified (vertices (ports n k)) (portEdges Q) D ↔
      ∃ I, independent Q I ∧ D = phi (portEdges Q) (encode side I) := by
  have ht := gadget_tight (ports n k) portNext Q (ports_nodup n k) ports_all
    portNext_inj portNext_surj hsrc hdst
  have hd (v : GV (Port n k)) := (gadget_degrees (ports n k) portNext Q
    (ports_nodup n k) ports_all portNext_inj portNext_surj hsrc hdst v).1
  have hl : ∀ e ∈ portEdges Q, e.1 ≠ e.2 := by
    intro e he heq
    have hb := gadget_bipartite (ports n k) portNext Q e he
    rw [heq] at hb
    simp_all
  have hex : ∃ x, tight (vertices (ports n k)) (gadgetM (ports n k) portNext Q) (gadgetU (ports n k)) x := by
    refine ⟨encode side (fun _ => false), (ht _).2 ?_⟩
    exact (local_encode_iff Q side _ hside).2 (by intro e he; simp)
  unfold portEdges
  rw [matching_to_corona _ _ _ (vertices_nodup _ (ports_nodup n k))
    (vertices_all _ ports_all) hd hl hex D]
  constructor
  · rintro ⟨x,hx,rfl⟩
    obtain ⟨I,hI,he⟩ := (local_bijection Q side hside x).1 ((ht x).1 hx)
    exact ⟨I,hI,by rw [he]⟩
  · rintro ⟨I,hI,rfl⟩
    exact ⟨_,(ht _).2 ((local_encode_iff Q side I hside).2 hI),rfl⟩

theorem output_injective {n k : Nat} (Q : List (Port n k × Port n k))
    (side I J : Fin n → Bool)
    (h : phi (portEdges Q) (encode side I) = phi (portEdges Q) (encode side J)) : I = J := by
  apply encode_injective (k:=k) side I J
  funext v
  exact congrFun h (base v)

/-! Concrete assignment of ports for ANY input edge list: use global edge
    indices as the local port indices. This is quadratic rather than the
    degree-adaptive linear construction in the manuscript, but is polynomial
    and avoids any unproved allocation or graph-size hypothesis. -/
def portIndex {m : Nat} (i : Fin m) : Fin (m+2) := ⟨i.val,by omega⟩
def assignPorts {n : Nat} (E : List (Fin n × Fin n)) : List (Port n E.length × Port n E.length) :=
    (List.finRange E.length).map (fun i => (((E.get i).1,portIndex i),((E.get i).2,portIndex i)))

theorem portIndex_inj {m : Nat} (i j : Fin m) (h : portIndex i = portIndex j) : i = j := by
  apply Fin.ext
  have hh := congrArg Fin.val h
  exact hh

theorem assigned_src {n : Nat} (E : List (Fin n × Fin n)) : (src (assignPorts E)).Nodup := by
  unfold src assignPorts
  rw [List.map_map]
  apply nodup_map_of_inj _ _ (List.nodup_finRange _)
  intro i j h
  apply portIndex_inj
  exact congrArg Prod.snd h

theorem assigned_dst {n : Nat} (E : List (Fin n × Fin n)) : (dst (assignPorts E)).Nodup := by
  unfold dst assignPorts
  rw [List.map_map]
  apply nodup_map_of_inj _ _ (List.nodup_finRange _)
  intro i j h
  apply portIndex_inj
  exact congrArg Prod.snd h

def inputIndependent {n : Nat} (E : List (Fin n × Fin n)) (I : Fin n → Bool) : Prop :=
    ∀ e ∈ E, ¬ (I e.1 = true ∧ I e.2 = true)

theorem assigned_independent {n : Nat} (E : List (Fin n × Fin n)) (I : Fin n → Bool) :
    independent (assignPorts E) I ↔ inputIndependent E I := by
  unfold independent assignPorts inputIndependent
  rw [List.forall_mem_map]
  constructor
  · intro h e he
    obtain ⟨i,hi⟩ := List.get_of_mem he
    rw [← hi]
    exact h i (List.mem_finRange i)
  · intro h i _
    exact h (E.get i) (List.get_mem E i)

theorem assigned_side {n : Nat} (E : List (Fin n × Fin n)) (side : Fin n → Bool)
    (hs : ∀ e ∈ E, side e.1 = true ∧ side e.2 = false) :
    ∀ e ∈ assignPorts E, side e.1.1 = true ∧ side e.2.1 = false := by
  unfold assignPorts
  rw [List.forall_mem_map]
  intro i _
  exact hs (E.get i) (List.get_mem E i)

def outputV {n : Nat} (E : List (Fin n × Fin n)) : List (GV (Port n E.length)) := vertices (ports n E.length)
def outputE {n : Nat} (E : List (Fin n × Fin n)) : List (Edge (GV (Port n E.length))) := portEdges (assignPorts E)

def outputSet {n : Nat} (E : List (Fin n × Fin n)) (side I : Fin n → Bool) :
    CoronaV (GV (Port n E.length)) (outputE E).length → Bool := phi (outputE E) (encode side I)

def inverseSet {n : Nat} (E : List (Fin n × Fin n)) (side : Fin n → Bool)
    (D : CoronaV (GV (Port n E.length)) (outputE E).length → Bool) : Fin n → Bool :=
    decode side (fun v => D (base v))

theorem inverse_output {n : Nat} (E : List (Fin n × Fin n)) (side I : Fin n → Bool) :
    inverseSet E side (outputSet E side I) = I := decode_encode side I

-- All input edges are oriented from the left part to the right part; no other
-- graph promise is required. The output has a simple bipartite base, 2<=deg<=3.
theorem output_simple_bipartite_subcubic {n : Nat} (E : List (Fin n × Fin n)) (side : Fin n → Bool)
    (hs : ∀ e ∈ E, side e.1 = true ∧ side e.2 = false) :
    (outputV E).Nodup ∧ (∀ v, v ∈ outputV E) ∧ (outputE E).Nodup ∧
    (∀ e ∈ outputE E, isLeft e.1.1 = true ∧ isLeft e.2.1 = false) ∧
    (∀ v, 2 ≤ deg (outputE E) v ∧ deg (outputE E) v ≤ 3) := by
  refine ⟨vertices_nodup _ (ports_nodup _ _),vertices_all _ ports_all,?_,?_,?_⟩
  · apply gadget_simple _ (assigned_src E)
    intro e he h
    have hh := assigned_side E side hs e he
    rw [h] at hh
    simp_all
  · exact gadget_bipartite _ _ _
  · intro v
    exact (gadget_degrees (ports n E.length) portNext (assignPorts E) (ports_nodup _ _)
      ports_all portNext_inj portNext_surj (assigned_src E) (assigned_dst E) v).2

-- Final exact mathematical statement: literal minimum certified dominating
-- sets of the constructed one-leaf subdivided corona are precisely the
-- encodings of input independent sets, with an explicit inverse.
theorem literal_count_bijection {n : Nat} (E : List (Fin n × Fin n)) (side : Fin n → Bool)
    (hs : ∀ e ∈ E, side e.1 = true ∧ side e.2 = false)
    (D : CoronaV (GV (Port n E.length)) (outputE E).length → Bool) :
    minimumCertified (outputV E) (outputE E) D ↔
      inputIndependent E (inverseSet E side D) ∧ D = outputSet E side (inverseSet E side D) := by
  have h := exact_port_reduction (assignPorts E) side (assigned_side E side hs)
    (assigned_src E) (assigned_dst E) D
  constructor
  · intro hmin
    obtain ⟨I,hI,he⟩ := h.1 hmin
    change D = outputSet E side I at he
    rw [he,inverse_output]
    exact ⟨(assigned_independent E I).1 hI,rfl⟩
  · rintro ⟨hI,he⟩
    exact h.2 ⟨_,(assigned_independent E _).2 hI,he⟩

theorem input_to_minimum {n : Nat} (E : List (Fin n × Fin n)) (side I : Fin n → Bool)
    (hs : ∀ e ∈ E, side e.1 = true ∧ side e.2 = false) :
    inputIndependent E I ↔ minimumCertified (outputV E) (outputE E) (outputSet E side I) := by
  rw [literal_count_bijection E side hs,inverse_output]
  simp

theorem ports_length (n k : Nat) : (ports n k).length = n*(k+2) := by
  unfold ports
  rw [List.length_flatMap]
  simp only [List.length_map,List.length_finRange]
  change sumBy (List.finRange n) (fun _ => k+2) = _
  rw [sum_const,List.length_finRange]

theorem output_vertex_count {n : Nat} (E : List (Fin n × Fin n)) :
    (outputV E).length = 12 * (n * (E.length+2)) := by
  unfold outputV vertices
  rw [List.length_flatMap]
  simp only [List.length_map,ports_length]
  change sumBy tags (fun _ => n*(E.length+2)) = _
  rw [sum_const]
  rfl

#print axioms matching_gap
#print axioms matching_to_corona
#print axioms gadget_tight
#print axioms gadget_simple
#print axioms output_simple_bipartite_subcubic
#print axioms literal_count_bijection
#print axioms inverse_output
#print axioms input_to_minimum
#print axioms output_vertex_count

end UniformCorona98
