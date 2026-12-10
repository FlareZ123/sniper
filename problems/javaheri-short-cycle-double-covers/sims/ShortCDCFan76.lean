import Std

/-! Exact arithmetic of the path-square dual cycle-cover automaton.
The three live costs are (shared, old-only, new-only) after two
consecutive face labels. Costs are signed to retain the final -1 update.
The graph/dual and label-to-transition bridge is proved in the manuscript. -/
namespace ShortCDCFan76

abbrev State := Int × Int × Int

def star (w : Int) (s : State) : State := (s.1 + w - 4, s.2.2, w)
def triangle (w : Int) (s : State) : State := (s.2.2 + w - 2, s.1, s.2.1 + w - 2)
def within (L : Int) (s : State) : Bool := decide (s.1 ≤ L ∧ s.2.1 ≤ L ∧ s.2.2 ≤ L)
theorem within_iff (L : Int) (s : State) : within L s = true ↔ s.1 ≤ L ∧ s.2.1 ≤ L ∧ s.2.2 ≤ L := by
  unfold within
  exact ⟨of_decide_eq_true,decide_eq_true⟩

def raw (L w : Int) (s : State) : List State :=
  (if s.2.1 ≤ L then [star w s] else []) ++ [triangle w s]
def stateLE (s t : State) : Bool :=
  decide (s.1 < t.1 ∨ (s.1 = t.1 ∧ (s.2.1 < t.2.1 ∨ (s.2.1 = t.2.1 ∧ s.2.2 ≤ t.2.2))))
def insertState (s : State) : List State → List State
  | [] => [s]
  | t::ts => if stateLE s t then s::t::ts else t::insertState s ts
def sortStates : List State → List State
  | [] => []
  | s::ss => insertState s (sortStates ss)
theorem mem_insertState (s t : State) (xs : List State) :
    t ∈ insertState s xs ↔ t = s ∨ t ∈ xs := by
  induction xs with
  | nil => simp [insertState]
  | cons a xs ih =>
    by_cases h : stateLE s a = true
    · simp [insertState, h]
    · simp [insertState, h, ih, or_left_comm]
theorem mem_sortStates (t : State) (xs : List State) :
    t ∈ sortStates xs ↔ t ∈ xs := by
  induction xs with
  | nil => rfl
  | cons s xs ih => simp [sortStates, mem_insertState, ih]
def advance (L w : Int) (xs : List State) : List State :=
  sortStates (((xs.flatMap (raw L w)).filter (within (L+1))).eraseDups)

theorem advance_spec (L w : Int) (xs : List State) (t : State) :
    t ∈ advance L w xs ↔
    within (L+1) t = true ∧ ∃ s ∈ xs,
      (s.2.1 ≤ L ∧ t = star w s) ∨ t = triangle w s := by
  simp only [advance, mem_sortStates, List.mem_eraseDups, List.mem_filter,
    List.mem_flatMap, raw, List.mem_append, List.mem_singleton]
  constructor
  · rintro ⟨⟨s, hs, h⟩, hc⟩
    refine ⟨hc, s, hs, ?_⟩
    by_cases hL : s.2.1 ≤ L <;> simp_all
  · rintro ⟨hc, s, hs, h⟩
    refine ⟨⟨s, hs, ?_⟩, hc⟩
    by_cases hL : s.2.1 ≤ L <;> simp_all

def levels (L : Int) : Nat → List State
  | 0 => [(5,3,4)]
  | n+1 => advance L 5 (levels L n)

def tail (L : Int) (xs : List State) : List State := advance L 3 (advance L 4 xs)
def accepted (L : Int) (j : Nat) : Bool := (tail L (levels L j)).any (within L)
def accepted3 (L : Int) : Bool := (advance L 3 [(4,3,3)]).any (within L)

theorem empty_advance (L w : Int) : advance L w [] = [] := by rfl

theorem nine_middle_empty : levels 9 9 = [] := by decide

theorem nine_empty_all (n : Nat) : levels 9 (9+n) = [] := by
  induction n with
  | zero => exact nine_middle_empty
  | succ n ih =>
    change advance 9 5 (levels 9 (9+n)) = []
    rw [ih, empty_advance]

theorem nine_impossible (j : Nat) (hj : 8 ≤ j) : accepted 9 j = false := by
  by_cases h : j = 8
  · subst j; decide
  · have h' : j = 9+(j-9) := by omega
    rw [h', accepted, nine_empty_all]
    rfl

theorem ten_fixed : levels 10 7 = levels 10 6 := by decide

theorem ten_levels_stable (n : Nat) : levels 10 (6+n) = levels 10 6 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change advance 10 5 (levels 10 (6+n)) = levels 10 6
    rw [ih]
    exact ten_fixed

theorem ten_possible (j : Nat) (hj : 6 ≤ j) : accepted 10 j = true := by
  have h : j = 6+(j-6) := by omega
  rw [h, accepted, ten_levels_stable]
  decide

/- m = j+4. Each pair (j,L) gives success at L and failure at L-1.
   The separate m=3 triangle dual has weights 3,3,3. -/
def small : List (Nat × Int) := [(0,4),(1,5),(2,6),(3,7),(4,8),(5,8),(6,9),(7,9)]
theorem small_table : small.all (fun (j,L) => accepted L j && !(accepted (L-1) j)) = true := by decide
theorem three_table : accepted3 3 = true ∧ accepted3 2 = false := by decide

theorem exact_large (j : Nat) (hj : 8 ≤ j) :
    accepted 10 j = true ∧ accepted 9 j = false :=
  ⟨ten_possible j (by omega), nine_impossible j hj⟩


/-! Literal local pair-label rule.  `oneOverlap` means exactly one
of the two distinct symbols of the second pair is present in the first. -/
abbrev Pair := Nat × Nat

abbrev contains (p : Pair) (x : Nat) : Prop := x = p.1 ∨ x = p.2
def oneOverlap (p q : Pair) : Prop :=
  (contains p q.1 ∧ ¬contains p q.2) ∨
  (¬contains p q.1 ∧ contains p q.2)
def samePair (p q : Pair) : Prop := p = q ∨ p = (q.2,q.1)

theorem pair_shape (x y z : Nat) (p : Pair)
    (_hxy : x ≠ y) (_hxz : x ≠ z) (hyz : y ≠ z)
    (hp : p.1 ≠ p.2)
    (h1 : oneOverlap p (x,y)) (h2 : oneOverlap p (x,z)) :
    (∃ d, d ≠ x ∧ d ≠ y ∧ d ≠ z ∧ samePair p (x,d)) ∨
      samePair p (y,z) := by
  rcases p with ⟨a,b⟩
  simp [oneOverlap, contains] at h1 h2
  simp [samePair]
  by_cases ha : a = x
  · left
    refine ⟨b, ?_, ?_, ?_, Or.inl ⟨ha,rfl⟩⟩ <;> grind
  · by_cases hb : b = x
    · left
      refine ⟨a, ha, ?_, ?_, Or.inr ⟨rfl,hb⟩⟩ <;> grind
    · right
      grind

/-! Exact ledger semantics for a normalized transition sequence.
Every star step retires exactly the older-only symbol.  A triangle
step retires no symbol.  Keeping the retired ledger gives the actual
final maximum cut size; it is not part of the compressed DP state. -/
inductive Move where
  | star
  | triangle
  deriving DecidableEq

structure Ledger where
  live : State
  retired : List Int

def ledgerStep (w : Int) (move : Move) (l : Ledger) : Ledger :=
  match move with
  | .star => ⟨star w l.live, l.live.2.1 :: l.retired⟩
  | .triangle => ⟨triangle w l.live, l.retired⟩

def retiredBound (L : Int) (l : Ledger) : Prop := ∀ v ∈ l.retired, v ≤ L
def bound (L : Int) (l : Ledger) : Prop :=
  within L l.live = true ∧ retiredBound L l

def penalty (w : Int) : Int := max 0 (4-w)
def penalties : List Int → Int
  | [] => 0
  | w::ws => penalty w + penalties ws

theorem penalties_nonneg (ws : List Int) : 0 ≤ penalties ws := by
  induction ws with
  | nil => decide
  | cons w ws ih => simp only [penalties, penalty]; omega

theorem within_mono (L M : Int) (s : State) (h : L ≤ M)
    (hs : within L s = true) : within M s = true := by
  simp [within] at hs ⊢
  omega

theorem step_retired (w : Int) (move : Move) (l : Ledger) (v : Int)
    (hv : v ∈ l.retired) : v ∈ (ledgerStep w move l).retired := by
  cases move <;> simp [ledgerStep, hv]

theorem step_backward (L w : Int) (move : Move) (l : Ledger)
    (h : bound L (ledgerStep w move l)) : bound (L+penalty w) l := by
  constructor
  · have hl := (within_iff _ _).1 h.1
    have hr := h.2
    cases move with
    | star =>
      have hy : l.live.2.1 ≤ L := hr _ (by simp [ledgerStep])
      simp [ledgerStep, star] at hl
      unfold within
      apply decide_eq_true
      unfold penalty
      omega
    | triangle =>
      simp [ledgerStep, triangle] at hl
      unfold within
      apply decide_eq_true
      unfold penalty
      omega
  · intro v hv
    have hle := h.2 v (step_retired w move l v hv)
    simp [penalty]
    omega

inductive Exec : List Int → Ledger → Ledger → Prop where
  | nil (l) : Exec [] l l
  | cons (w ws l t move) : Exec ws (ledgerStep w move l) t → Exec (w::ws) l t

theorem exec_retired {ws : List Int} {l t : Ledger} (h : Exec ws l t)
    (v : Int) (hv : v ∈ l.retired) : v ∈ t.retired := by
  induction h with
  | nil => exact hv
  | cons w ws l t move ex ih => exact ih (step_retired w move l v hv)

theorem exec_backward {ws : List Int} {l t : Ledger} (h : Exec ws l t)
    (L : Int) (hf : bound L t) : bound (L+penalties ws) l := by
  induction h with
  | nil => simpa [penalties] using hf
  | cons w ws l t move ex ih =>
    have hb := step_backward (L+penalties ws) w move l (ih hf)
    simp only [penalties]
    rw [show L+(penalty w+penalties ws) = L+penalties ws+penalty w by omega]
    exact hb

def run (L : Int) : List Int → List State → List State
  | [], xs => xs
  | w::ws, xs => run L ws (advance L w xs)

theorem run_complete {ws : List Int} {l t : Ledger} (ex : Exec ws l t)
    (L : Int) (hf : bound L t) (hp : penalties ws ≤ 1) (xs : List State)
    (hm : l.live ∈ xs) : t.live ∈ run L ws xs := by
  induction ex generalizing xs with
  | nil => exact hm
  | cons w ws l t move ex ih =>
    have hpen : 0 ≤ penalty w := by unfold penalty; omega
    have hs : penalties ws ≤ 1 := by simp only [penalties] at hp; omega
    have hc := (exec_backward ex L hf).1
    have hcap : within (L+1) (ledgerStep w move l).live = true :=
      within_mono _ _ _ (by omega) hc
    have hmem : (ledgerStep w move l).live ∈ advance L w xs := by
      apply (advance_spec L w xs _).2
      refine ⟨hcap, l.live, hm, ?_⟩
      cases move with
      | star =>
        left
        refine ⟨?_,rfl⟩
        apply hf.2
        exact exec_retired ex _ (by simp [ledgerStep])
      | triangle => exact Or.inr rfl
    exact ih hf hs (advance L w xs) hmem

/- Soundness reconstructs an exact ledger trajectory from any retained
numeric state. Prior retired costs can be appended unchanged. -/
def addRetired (l : Ledger) (extra : List Int) : Ledger := ⟨l.live,l.retired ++ extra⟩

theorem step_addRetired (w : Int) (move : Move) (l : Ledger) (extra : List Int) :
    ledgerStep w move (addRetired l extra) = addRetired (ledgerStep w move l) extra := by
  cases move <;> rfl

theorem exec_addRetired {ws : List Int} {l t : Ledger} (ex : Exec ws l t)
    (extra : List Int) : Exec ws (addRetired l extra) (addRetired t extra) := by
  induction ex with
  | nil => exact Exec.nil _
  | cons w ws l t move ex ih =>
    apply Exec.cons w ws (addRetired l extra) (addRetired t extra) move
    rw [step_addRetired]
    exact ih

theorem run_sound (L : Int) (ws : List Int) (xs : List State) (s : State)
    (hm : s ∈ run L ws xs) : ∃ a ∈ xs, ∃ t : Ledger,
      Exec ws ⟨a,[]⟩ t ∧ t.live = s ∧ retiredBound L t := by
  induction ws generalizing xs with
  | nil =>
    exact ⟨s,hm,⟨s,[]⟩,Exec.nil _,rfl,by simp [retiredBound]⟩
  | cons w ws ih =>
    obtain ⟨b,hb,t,ex,ht,hret⟩ := ih (advance L w xs) hm
    obtain ⟨_,a,ha,hmv⟩ := (advance_spec L w xs b).1 hb
    rcases hmv with ⟨hy,hb⟩ | hb
    · subst b
      let r := [a.2.1]
      refine ⟨a,ha,addRetired t r,?_,ht,?_⟩
      · apply Exec.cons w ws ⟨a,[]⟩ _ Move.star
        exact exec_addRetired ex r
      · intro v hv
        simp [addRetired, r] at hv
        rcases hv with hv | hv
        · exact hret _ hv
        · simpa [hv] using hy
    · subst b
      exact ⟨a,ha,t,Exec.cons w ws ⟨a,[]⟩ _ Move.triangle ex,ht,hret⟩

theorem run_iff (L : Int) (ws : List Int) (a : State)
    (hp : penalties ws ≤ 1) :
    (run L ws [a]).any (within L) = true ↔
    ∃ t : Ledger, Exec ws ⟨a,[]⟩ t ∧ bound L t := by
  constructor
  · intro h
    obtain ⟨s,hm,hs⟩ := List.any_eq_true.mp h
    obtain ⟨a',ha,t,ex,ht,hret⟩ := run_sound L ws [a] s hm
    have he : a' = a := by simpa using ha
    subst a'
    exact ⟨t,ex,by rw [bound, ht]; exact ⟨hs,hret⟩⟩
  · rintro ⟨t,ex,hf⟩
    exact List.any_eq_true.mpr ⟨t.live,run_complete ex L hf hp [a] (by simp),hf.1⟩

/- Connect `run` with the exact degree word of the fan. -/
theorem run_append (L : Int) (ws vs : List Int) (xs : List State) :
    run L (ws++vs) xs = run L vs (run L ws xs) := by
  induction ws generalizing xs with
  | nil => rfl
  | cons w ws ih => simp [run, ih]

theorem run_middle (L : Int) (j : Nat) :
    run L (List.replicate j 5) [(5,3,4)] = levels L j := by
  induction j with
  | zero => rfl
  | succ j ih =>
    rw [List.replicate_succ']
    rw [run_append, ih]
    rfl

theorem fan_penalties (j : Nat) : penalties (List.replicate j 5 ++ [4,3]) = 1 := by
  induction j with
  | zero => decide
  | succ j ih => simp only [List.replicate_succ, List.cons_append, penalties, ih]; decide

theorem fan_ledger_exact (L : Int) (j : Nat) : accepted L j = true ↔
    ∃ t : Ledger, Exec (List.replicate j 5 ++ [4,3]) ⟨(5,3,4),[]⟩ t ∧ bound L t := by
  have h := run_iff L (List.replicate j 5 ++ [4,3]) (5,3,4) (by rw [fan_penalties]; decide)
  rw [run_append, run_middle] at h
  exact h

theorem fan3_ledger_exact (L : Int) : accepted3 L = true ↔
    ∃ t : Ledger, Exec [3] ⟨(4,3,3),[]⟩ t ∧ bound L t := by
  exact run_iff L [3] (4,3,3) (by decide)

theorem literal_large (j : Nat) (hj : 8 ≤ j) :
    (∃ t : Ledger, Exec (List.replicate j 5 ++ [4,3]) ⟨(5,3,4),[]⟩ t ∧ bound 10 t) ∧
    ¬(∃ t : Ledger, Exec (List.replicate j 5 ++ [4,3]) ⟨(5,3,4),[]⟩ t ∧ bound 9 t) := by
  constructor
  · exact (fan_ledger_exact 10 j).1 (exact_large j hj).1
  · intro h
    have ht := (fan_ledger_exact 9 j).2 h
    rw [(exact_large j hj).2] at ht
    contradiction


/-! Literal cut cost increment: a new bounded face of degree w
contributes w, minus two for each of the preceding two faces that
already has the same symbol.  This is the degree-sum identity for
cuts of the path-square plus a universal outer vertex. -/
def bit (p : Pair) (s : Nat) : Int := if contains p s then 1 else 0

def increment (w : Int) (old new cur : Pair) (s : Nat) : Int :=
  if contains cur s then w - 2*bit old s - 2*bit new s else 0

theorem star_increment (w : Int) (x y z d : Nat)
    (hxy : x ≠ y) (hxz : x ≠ z) (_hyz : y ≠ z)
    (hdx : d ≠ x) (hdy : d ≠ y) (hdz : d ≠ z) :
    increment w (x,y) (x,z) (x,d) x = w-4 ∧
    increment w (x,y) (x,z) (x,d) y = 0 ∧
    increment w (x,y) (x,z) (x,d) z = 0 ∧
    increment w (x,y) (x,z) (x,d) d = w := by
  have hyx := Ne.symm hxy
  have hzx := Ne.symm hxz
  have hxd := Ne.symm hdx
  have hyd := Ne.symm hdy
  have hzd := Ne.symm hdz
  simp [increment, bit, contains, hxy, hxz, hdx, hdy, hdz, hyx, hzx, hxd, hyd, hzd]
  omega

theorem triangle_increment (w : Int) (x y z : Nat)
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z) :
    increment w (x,y) (x,z) (y,z) x = 0 ∧
    increment w (x,y) (x,z) (y,z) y = w-2 ∧
    increment w (x,y) (x,z) (y,z) z = w-2 := by
  have hyx := Ne.symm hxy
  have hzx := Ne.symm hxz
  have hzy := Ne.symm hyz
  simp [increment, bit, contains, hxy, hxz, hyz, hyx, hzx, hzy]

/- Four actual index types always suffice for the transition.
In a star, the new symbol takes the unique unused type; in a triangle
all three live types are retained. The condition also rules out a
star if only three types are available. -/
theorem fourth_type : ∀ a b c : Fin 4,
    a ≠ b → a ≠ c → b ≠ c → ∃ d : Fin 4, d ≠ a ∧ d ≠ b ∧ d ≠ c := by decide

theorem no_fourth_three : ∀ a b c d : Fin 3,
    a ≠ b → a ≠ c → b ≠ c → d ≠ a → d ≠ b → d ≠ c → False := by decide

#print axioms advance_spec
#print axioms nine_middle_empty
#print axioms nine_empty_all
#print axioms nine_impossible
#print axioms ten_fixed
#print axioms ten_levels_stable
#print axioms ten_possible
#print axioms small_table
#print axioms three_table
#print axioms exact_large
#print axioms pair_shape
#print axioms step_backward
#print axioms exec_backward
#print axioms run_complete
#print axioms run_sound
#print axioms run_iff
#print axioms fan_ledger_exact
#print axioms fan3_ledger_exact
#print axioms literal_large
#print axioms star_increment
#print axioms triangle_increment
#print axioms fourth_type
#print axioms no_fourth_three
end ShortCDCFan76
