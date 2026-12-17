import Std

/-! Independent ordered-batch cancellation for the sibling/tuft and
true/false-twin bijections. The stack is newest batch first; reversing
it recovers the author's append-last convention. No finite graph is
assumed or enumerated by these identities. -/
namespace BatchCancellation97

universe u
abbrev Vec (V : Type u) := V → Nat

structure State (V : Type u) where
  bare : Vec V
  stack : List (Vec V)

variable {V : Type u}

def mass (bs : List (Vec V)) (v : V) : Nat :=
  match bs with
  | [] => 0
  | b :: rest => b v + mass rest v

def Good (x : State V) : Prop := ∀ b ∈ x.stack, ∃ v, b v > 0

def Overflow (d : Nat) (x : State V) : Prop := ∃ v, d ≤ x.bare v

def weight (d : Nat) (x : State V) (v : V) := x.bare v + d * mass x.stack v

def push (d : Nat) (x : State V) : State V :=
  ⟨fun v => x.bare v % d, (fun v => x.bare v / d) :: x.stack⟩

def pop (d : Nat) (x : State V) : State V :=
  match x.stack with
  | [] => x
  | b :: rest => ⟨fun v => x.bare v + d * b v, rest⟩

noncomputable def toggle (d : Nat) (x : State V) : State V := by
  classical
  exact if Overflow d x then push d x else pop d x

-- The exact coordinate identity: every root patch retains its weight.
theorem weight_push (d : Nat) (x : State V) (v : V) :
    weight d (push d x) v = weight d x v := by
  simp only [weight, push, mass, Nat.mul_add]
  rw [← Nat.add_assoc, Nat.mod_add_div]

theorem weight_pop (d : Nat) (x : State V) (v : V) :
    weight d (pop d x) v = weight d x v := by
  cases x with
  | mk bare stack =>
    cases stack with
    | nil => rfl
    | cons b rest => simp [weight, pop, mass, Nat.mul_add, Nat.add_assoc]

theorem weight_toggle (d : Nat) (x : State V) (v : V) :
    weight d (toggle d x) v = weight d x v := by
  classical
  unfold toggle
  split
  · exact weight_push d x v
  · exact weight_pop d x v

theorem push_no_overflow (d : Nat) (hd : 0 < d) (x : State V) :
    ¬ Overflow d (push d x) := by
  rintro ⟨v,hv⟩
  exact Nat.not_le_of_lt (Nat.mod_lt _ hd) hv

theorem push_good (d : Nat) (hd : 0 < d) (x : State V)
    (hx : Good x) (h : Overflow d x) : Good (push d x) := by
  intro b hb
  simp only [push, List.mem_cons] at hb
  rcases hb with rfl | hb
  · obtain ⟨v,hv⟩ := h
    exact ⟨v, Nat.div_pos hv hd⟩
  · exact hx b hb

theorem pop_good (d : Nat) (x : State V) (hx : Good x) : Good (pop d x) := by
  cases x with
  | mk bare stack =>
    cases stack with
    | nil => exact hx
    | cons b rest =>
      intro c hc
      exact hx c (List.mem_cons_of_mem _ hc)

theorem toggle_good (d : Nat) (hd : 0 < d) (x : State V) (hx : Good x) :
    Good (toggle d x) := by
  classical
  unfold toggle
  split
  · exact push_good d hd x hx (by assumption)
  · exact pop_good d x hx

theorem pop_push (d : Nat) (x : State V) : pop d (push d x) = x := by
  cases x with
  | mk bare stack =>
    change State.mk (fun v => bare v % d + d * (bare v / d)) stack = State.mk bare stack
    congr
    funext v
    exact Nat.mod_add_div _ _

theorem push_pop (d : Nat) (hd : 0 < d) (b : Vec V) (rest : List (Vec V))
    (bare : Vec V) (h : ∀ v, bare v < d) :
    push d (pop d ⟨bare, b :: rest⟩) = ⟨bare, b :: rest⟩ := by
  have hm : ∀ v, (bare v + d * b v) % d = bare v := by
    intro v
    rw [Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt (h v)]
  have hq : ∀ v, (bare v + d * b v) / d = b v := by
    intro v
    rw [Nat.add_mul_div_left _ _ hd, Nat.div_eq_of_lt (h v), Nat.zero_add]
  simp only [pop, push]
  have he : (fun v => (bare v + d * b v) % d) = bare := funext hm
  have hf : (fun v => (bare v + d * b v) / d) = b := funext hq
  rw [he, hf]

theorem toggle_involution (d : Nat) (hd : 0 < d) (x : State V) (hx : Good x) :
    toggle d (toggle d x) = x := by
  classical
  by_cases h : Overflow d x
  · have he : toggle d x = push d x := by simp [toggle, h]
    rw [he]
    simp [toggle, push_no_overflow d hd x, pop_push]
  · have he : toggle d x = pop d x := by simp [toggle, h]
    rw [he]
    cases x with
    | mk bare stack =>
      cases stack with
      | nil => simp [pop, toggle, h]
      | cons b rest =>
        obtain ⟨v,hv⟩ := hx b (by simp)
        have hp : Overflow d (pop d ⟨bare,b::rest⟩) := by
          refine ⟨v, ?_⟩
          change d ≤ bare v + d * b v
          have hh : d ≤ d * b v := by
            calc
              d = d * 1 := by simp
              _ ≤ d * b v := Nat.mul_le_mul_left d (by omega)
          omega
        rw [toggle, ite_eq_left hp]
        exact push_pop d hd b rest bare (fun v => Nat.lt_of_not_ge (fun hv => h ⟨v,hv⟩))

def normal (d : Nat) (x : State V) : Prop := x.stack = [] ∧ ¬ Overflow d x

theorem toggle_fixed_iff (d : Nat) (x : State V) : toggle d x = x ↔ normal d x := by
  classical
  constructor
  · intro h
    by_cases hov : Overflow d x
    · have hlen := congrArg (fun y : State V => y.stack.length) h
      rw [toggle, ite_eq_left hov] at hlen
      simp [push] at hlen
    · refine ⟨?_,hov⟩
      cases x with
      | mk bare stack =>
        cases stack with
        | nil => rfl
        | cons b rest =>
          have hlen := congrArg (fun y : State V => y.stack.length) h
          rw [toggle, ite_eq_right hov] at hlen
          simp [pop] at hlen
  · rintro ⟨hs,hn⟩
    rw [toggle, ite_eq_right hn]
    cases x with
    | mk bare stack =>
      change stack = [] at hs
      subst stack
      rfl

theorem toggle_sign (d : Nat) (x : State V) (h : toggle d x ≠ x) :
    (toggle d x).stack.length % 2 = 1 - x.stack.length % 2 := by
  classical
  by_cases hov : Overflow d x
  · rw [toggle, ite_eq_left hov]
    simp [push]
    omega
  · rw [toggle, ite_eq_right hov]
    cases x with
    | mk bare stack =>
      cases stack with
      | nil => exact False.elim (h ((toggle_fixed_iff d _).2 ⟨rfl, hov⟩))
      | cons b rest => simp [pop]; omega

-- The author's capacity formula agrees with the push operation, even
-- with arbitrarily many previously marked blocks.
theorem capacity_exact (d : Nat) (hd : 0 < d) (x : State V) (v : V) :
    weight d x v / d = mass x.stack v + x.bare v / d := by
  unfold weight
  rw [Nat.add_mul_div_left _ _ hd, Nat.add_comm]

theorem capacity_deficit (d : Nat) (hd : 0 < d) (x : State V) (v : V) :
    weight d x v / d - mass x.stack v = x.bare v / d := by
  rw [capacity_exact d hd, Nat.add_sub_cancel_left]

-- A maximal class of m vertices contains room for exactly floor(m/d)
-- blocks. If u blocks have already been marked, all deficits can fit.
theorem pack_all_deficits (m d u : Nat) (hd : 0 < d) (hu : u ≤ m / d) :
    d * (m / d - u) ≤ m - d * u ∧
    m - d * (u + (m / d - u)) < d := by
  have hmul : d * (m / d) ≤ m := Nat.mul_div_le m d
  have hsum : u + (m / d - u) = m / d := by omega
  have he : d * u + d * (m / d - u) = d * (m / d) := by
    rw [← Nat.mul_add, hsum]
  have hr := Nat.mod_add_div m d
  have hlt := Nat.mod_lt m hd
  constructor
  · omega
  · rw [hsum]
    omega

-- Reindexing by a surjective map includes every permutation of the
-- root set, hence the toggle cannot depend on a chosen vertex order.
def reindex {W : Type u} (f : W → V) (x : State V) : State W :=
  ⟨fun w => x.bare (f w), x.stack.map (fun b w => b (f w))⟩

theorem push_reindex {W : Type u} (f : W → V) (d : Nat) (x : State V) :
    push d (reindex f x) = reindex f (push d x) := rfl

theorem pop_reindex {W : Type u} (f : W → V) (d : Nat) (x : State V) :
    pop d (reindex f x) = reindex f (pop d x) := by
  cases x with
  | mk bare stack => cases stack <;> rfl

theorem overflow_reindex {W : Type u} (f : W → V) (hf : Function.Surjective f)
    (d : Nat) (x : State V) : Overflow d (reindex f x) ↔ Overflow d x := by
  constructor
  · rintro ⟨w, hw⟩
    exact ⟨f w, hw⟩
  · rintro ⟨v,hv⟩
    obtain ⟨w,rfl⟩ := hf v
    exact ⟨w,hv⟩

theorem toggle_reindex {W : Type u} (f : W → V) (hf : Function.Surjective f)
    (d : Nat) (x : State V) : toggle d (reindex f x) = reindex f (toggle d x) := by
  classical
  by_cases h : Overflow d x
  · have hh := (overflow_reindex f hf d x).2 h
    simp [toggle, h, hh, push_reindex]
  · have hh : ¬ Overflow d (reindex f x) := fun hv => h ((overflow_reindex f hf d x).1 hv)
    simp [toggle, h, hh, pop_reindex]

#print axioms capacity_exact
#print axioms capacity_deficit
#print axioms pack_all_deficits
#print axioms toggle_reindex
#print axioms weight_toggle
#print axioms toggle_good
#print axioms toggle_involution
#print axioms toggle_fixed_iff
#print axioms toggle_sign
end BatchCancellation97
