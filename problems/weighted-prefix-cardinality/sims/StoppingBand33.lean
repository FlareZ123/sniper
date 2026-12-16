import Std

namespace StoppingBand33

-- A factor has endpoints (s,e), with s < e.  An earliest-end rule
-- can follow a previous endpoint as soon as the other schedule can.
def Earliest (B : Nat → Nat → Prop) (i j : Nat) : Prop :=
  (∃ s, i ≤ s ∧ s < j ∧ B s j) ∧
  ∀ s e, i ≤ s → s < e → B s e → j ≤ e

theorem earliest_step (B : Nat → Nat → Prop) (i i' s e j : Nat)
    (h : i ≤ i') (hs : i' ≤ s) (he : s < e) (hb : B s e)
    (hj : Earliest B i j) : j ≤ e := by
  exact hj.2 s e (Nat.le_trans h hs) he hb

inductive Schedule (B : Nat → Nat → Prop) : Nat → List Nat → Prop where
  | nil (i : Nat) : Schedule B i []
  | cons {i s e es} : i ≤ s → s < e → B s e →
      Schedule B e es → Schedule B i (e::es)

inductive Greedy (B : Nat → Nat → Prop) : Nat → List Nat → Prop where
  | nil (i : Nat) : Greedy B i []
  | cons {i e es} : Earliest B i e → Greedy B e es → Greedy B i (e::es)

def PointwiseLE : List Nat → List Nat → Prop
  | [], [] => True
  | x::xs, y::ys => x ≤ y ∧ PointwiseLE xs ys
  | _, _ => False

theorem greedy_earlier (B : Nat → Nat → Prop) (i j : Nat)
    (xs ys : List Nat) (h : i ≤ j) (hx : Greedy B i xs)
    (hy : Schedule B j ys) (hlen : xs.length = ys.length) :
    PointwiseLE xs ys := by
  induction hx generalizing j ys with
  | nil i =>
    cases ys with
    | nil => trivial
    | cons y ys => simp at hlen
  | @cons i e es he hg ih =>
    cases hy with
    | nil => simp at hlen
    | @cons j s f fs hj hs hb hfs =>
      have hef := earliest_step B i j s f e h hj hs hb he
      simp only [List.length_cons, Nat.succ.injEq] at hlen
      exact ⟨hef, ih f fs hef hfs hlen⟩

-- If the start is earlier, a first endpoint exists whenever a
-- competing next factor exists. No finite-horizon assumption.
theorem earliest_exists (B : Nat → Nat → Prop) (i s e : Nat)
    (hi : i ≤ s) (hs : s < e) (hb : B s e) :
    ∃ j, Earliest B i j := by
  classical
  let P (j : Nat) := ∃ a, i ≤ a ∧ a < j ∧ B a j
  have hP : ∃ j, P j := ⟨e, s, hi, hs, hb⟩
  have haux : ∀ n : Nat, (∃ j, j ≤ n ∧ P j) →
      ∃ j, P j ∧ ∀ k, P k → j ≤ k := by
    intro n
    induction n with
    | zero =>
      intro h
      obtain ⟨j,hj,hp⟩ := h
      have hj0 : j = 0 := by omega
      subst j
      exact ⟨0,hp,fun k _ => Nat.zero_le k⟩
    | succ n ih =>
      intro h
      by_cases hh : ∃ j, j ≤ n ∧ P j
      · exact ih hh
      · obtain ⟨j,hj,hp⟩ := h
        have hnj : j = n+1 := by
          by_cases hlt : j ≤ n
          · exact False.elim (hh ⟨j,hlt,hp⟩)
          · omega
        subst j
        refine ⟨n+1,hp,?_⟩
        intro k hk
        by_cases hlt : k ≤ n
        · exact False.elim (hh ⟨k,hlt,hk⟩)
        · omega
  obtain ⟨j,hj,hmin⟩ := haux e ⟨e,Nat.le_refl e,s,hi,hs,hb⟩
  refine ⟨j,hj,?_⟩
  intro s' e' hi' hs' hb'
  exact hmin e' ⟨s',hi',hs',hb'⟩

theorem greedy_exists_of_schedule (B : Nat → Nat → Prop) (i j : Nat)
    (ys : List Nat) (h : i ≤ j) (hy : Schedule B j ys) :
    ∃ xs, Greedy B i xs ∧ xs.length = ys.length ∧ PointwiseLE xs ys := by
  induction hy generalizing i with
  | nil j => exact ⟨[],Greedy.nil i,rfl,True.intro⟩
  | @cons j s e es hj hs hb htail ih =>
    obtain ⟨f,hf⟩ := earliest_exists B i s e (Nat.le_trans h hj) hs hb
    have hfe := earliest_step B i j s e f h hj hs hb hf
    obtain ⟨fs,hfs,hl,hpt⟩ := ih f hfe
    exact ⟨f::fs,Greedy.cons hf hfs,by simp [hl],⟨hfe,hpt⟩⟩

-- A selected suffix can compensate a root whose rank is below the
-- assigned rank. Centered-score separation is the linear condition.
theorem score_margin_filter (r A d s : Nat) (m : Int)
    (_hm : 0 ≤ m)
    (hroot : 3*(r:Int) + 2*(d:Int) ≥ 3*(A:Int) + m)
    (hsuf : 3*(s:Int) + m ≥ 2*(d:Int)) : A ≤ r+s := by omega

def filteredMass (r : Nat) (xs : List Nat) : Nat :=
  (xs.map (fun s => 2^(r+s))).sum

theorem filtered_exact_units (r A : Nat) (xs : List Nat)
    (h : ∀ s, s ∈ xs → A ≤ r+s) :
    ∃ units : Nat, filteredMass r xs = 2^A * units ∧ xs.length ≤ units := by
  induction xs with
  | nil => exact ⟨0,by simp [filteredMass],by simp⟩
  | cons s xs ih =>
    have hs := h s (by simp)
    have htail : ∀ u, u ∈ xs → A ≤ r+u := by
      intro u hu
      exact h u (by simp [hu])
    obtain ⟨v,hv,hc⟩ := ih htail
    have hpow : 2^(r+s) = 2^A * 2^(r+s-A) := by
      calc
        2^(r+s) = 2^(A+(r+s-A)) := congrArg (fun n : Nat => 2^n) (by omega)
        _ = 2^A * 2^(r+s-A) := Nat.pow_add 2 A (r+s-A)
    refine ⟨2^(r+s-A)+v,?_,?_⟩
    · simp only [filteredMass,List.map_cons,List.sum_cons] at *
      rw [hpow,hv,Nat.mul_add]
    · have hp : 1 ≤ 2^(r+s-A) := Nat.one_le_pow _ _ (by decide)
      simp only [List.length_cons]
      omega

-- Subtracting whole chosen prefix contributions leaves an integer
-- number of original rank units and no count penalty for the repair.
theorem exact_residual (W U C M : Nat) (h : 0 < W)
    (hU : W*U ≤ W*M) (hC : C ≤ U) :
    ∃ R, W*U+W*R = W*M ∧ C+R ≤ M := by
  have hu := Nat.le_of_mul_le_mul_left hU h
  refine ⟨M-U,?_,?_⟩
  · rw [← Nat.mul_add]
    congr 1
    omega
  · omega

#print axioms earliest_step
#print axioms greedy_earlier
#print axioms earliest_exists
#print axioms greedy_exists_of_schedule
#print axioms score_margin_filter
#print axioms filtered_exact_units
#print axioms exact_residual
end StoppingBand33
