import Std

namespace HalfPort54

abbrev C := Fin 3
abbrev B := Fin 4

structure Profile where
  kind : C
  a : C
  b : C
  deriving DecidableEq, Repr

def valid (p : Profile) : Prop := p.a != p.b && p.a != p.kind && p.b != p.kind
def leafOK (p : Profile) (c : C) : Prop := p.kind == 2 || c == 2
def allowed (p : Profile) (x y : B) : Prop :=
  x.val != p.kind.val && y.val != p.kind.val

-- Shapes 0..7: rich with 0 outgoing, rich0+leaf, rich1, rich1+leaf,
-- rich2, thin0, thin1, leaf-only. The second thin slot is virtual background.
def cap (s : Fin 8) : Nat :=
  if s.val < 2 then 2 else if s.val == 2 || s.val == 3 || s.val == 5 then 1 else 0

def badCount (x y : B) : Nat := (if x == 3 then 0 else 1) + (if y == 3 then 0 else 1)
def fits (s : Fin 8) (p : Profile) (f g : C) : Prop :=
  valid p ∧
  match s.val with
  | 0 => True
  | 1 => leafOK p p.b
  | 2 => p.a ≠ f
  | 3 => p.a ≠ f ∧ leafOK p p.b
  | 4 => p.a ≠ f ∧ p.b ≠ g
  | 5 => p.a ≠ 2 ∧ p.b = 2
  | 6 => p.a ≠ 2 ∧ p.b = 2 ∧ p.a ≠ f
  | _ => leafOK p p.a ∧ leafOK p p.b

instance (p : Profile) : Decidable (valid p) := inferInstanceAs (Decidable (_ = true))
instance (p : Profile) (c : C) : Decidable (leafOK p c) := inferInstanceAs (Decidable (_ = true))
instance (p : Profile) (x y : B) : Decidable (allowed p x y) := inferInstanceAs (Decidable (_ = true))
instance (s : Fin 8) (p : Profile) (f g : C) : Decidable (fits s p f g) := by
  unfold fits
  split <;> infer_instance

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem local_choice : ∀ (s : Fin 8) (f g : C) (x y : B),
    badCount x y ≤ cap s →
      ∃ k a b : C, fits s ⟨k,a,b⟩ f g ∧ allowed ⟨k,a,b⟩ x y := by
  decide

-- Inputs at an already processed later vertex, or the fixed background.
abbrev Dest (n : Nat) := Option (Fin n × Bool)
structure Network (n : Nat) where
  shape : Fin n → Fin 8
  bad1 : Fin n → Option (Fin n)
  bad2 : Fin n → Option (Fin n)
  dst1 : Fin n → Dest n
  dst2 : Fin n → Dest n
  bad1Later : ∀ i j, bad1 i = some j → i.val < j.val
  bad2Later : ∀ i j, bad2 i = some j → i.val < j.val
  dst1Later : ∀ i j b, dst1 i = some (j,b) → i.val < j.val
  dst2Later : ∀ i j b, dst2 i = some (j,b) → i.val < j.val
  budget : ∀ i, (if (bad1 i).isSome then 1 else 0) +
                    (if (bad2 i).isSome then 1 else 0) ≤ cap (shape i)

def badValue {n : Nat} (A : Fin n → Profile) (d : Option (Fin n)) : B :=
  match d with
  | none => 3
  | some j => ⟨(A j).kind.val, by have := (A j).kind.isLt; omega⟩

def targetValue {n : Nat} (A : Fin n → Profile) (d : Dest n) : C :=
  match d with
  | none => 2
  | some (j,b) => if b then (A j).b else (A j).a

def Good {n : Nat} (N : Network n) (A : Fin n → Profile) (i : Fin n) : Prop :=
  fits (N.shape i) (A i) (targetValue A (N.dst1 i)) (targetValue A (N.dst2 i)) ∧
  allowed (A i) (badValue A (N.bad1 i)) (badValue A (N.bad2 i))

theorem bad_count_value {n : Nat} (A : Fin n → Profile) (x y : Option (Fin n)) :
    badCount (badValue A x) (badValue A y) =
      (if x.isSome then 1 else 0) + (if y.isSome then 1 else 0) := by
  have h : ∀ z : Option (Fin n), (if badValue A z == 3 then 0 else 1 : Nat) =
      (if z.isSome then 1 else 0) := by
    intro z
    cases z with
    | none => rfl
    | some j =>
      have hn : (badValue A (some j)) ≠ 3 := by
        intro he
        have hv := congrArg Fin.val he
        change (A j).kind.val = 3 at hv
        have := (A j).kind.isLt
        omega
      simp [hn]
  unfold badCount
  rw [h x, h y]

theorem bad_value_congr {n : Nat} (A D : Fin n → Profile) (i : Fin n)
    (x : Option (Fin n)) (hx : ∀ j, x = some j → i.val < j.val)
    (h : ∀ j, i.val < j.val → D j = A j) : badValue D x = badValue A x := by
  cases x with
  | none => rfl
  | some j => simp [badValue, h j (hx j rfl)]

theorem target_value_congr {n : Nat} (A D : Fin n → Profile) (i : Fin n)
    (x : Dest n) (hx : ∀ j b, x = some (j,b) → i.val < j.val)
    (h : ∀ j, i.val < j.val → D j = A j) : targetValue D x = targetValue A x := by
  cases x with
  | none => rfl
  | some p => obtain ⟨j,b⟩ := p; simp [targetValue, h j (hx j b rfl)]

-- Full arbitrary-order greedy theorem for the abstract port constraints.
theorem greedy_exists {n : Nat} (N : Network n) : ∃ A : Fin n → Profile, ∀ i, Good N A i := by
  have hstep : ∀ k : Nat, k ≤ n → ∃ A : Fin n → Profile,
      ∀ j : Fin n, n-k ≤ j.val → Good N A j := by
    intro k
    induction k with
    | zero =>
      intro _
      refine ⟨fun _ => ⟨2,0,1⟩, ?_⟩
      intro j hj
      have := j.isLt
      omega
    | succ k ih =>
      intro hk
      obtain ⟨A,hA⟩ := ih (by omega)
      let i : Fin n := ⟨n-(k+1), by omega⟩
      have hi : i.val = n-(k+1) := rfl
      have hc : badCount (badValue A (N.bad1 i)) (badValue A (N.bad2 i)) ≤ cap (N.shape i) := by
        rw [bad_count_value]
        exact N.budget i
      obtain ⟨u,a,b,hf,ha⟩ := local_choice (N.shape i) (targetValue A (N.dst1 i))
        (targetValue A (N.dst2 i)) (badValue A (N.bad1 i)) (badValue A (N.bad2 i)) hc
      let p : Profile := ⟨u,a,b⟩
      let D : Fin n → Profile := fun j => if j=i then p else A j
      have hDi : D i = p := by simp [D]
      have hLater : ∀ j : Fin n, i.val < j.val → D j = A j := by
        intro j hj
        have hne : j ≠ i := by intro e; subst j; omega
        simp [D,hne]
      refine ⟨D, ?_⟩
      intro j hj
      have hij : i.val ≤ j.val := by omega
      have hLaterJ : ∀ l : Fin n, j.val < l.val → D l = A l := by
        intro l hl
        exact hLater l (by omega)
      have ht1 := target_value_congr A D j (N.dst1 j) (N.dst1Later j) hLaterJ
      have ht2 := target_value_congr A D j (N.dst2 j) (N.dst2Later j) hLaterJ
      have hb1 := bad_value_congr A D j (N.bad1 j) (N.bad1Later j) hLaterJ
      have hb2 := bad_value_congr A D j (N.bad2 j) (N.bad2Later j) hLaterJ
      unfold Good
      rw [ht1,ht2,hb1,hb2]
      by_cases he : j=i
      · subst j
        rw [hDi]
        exact ⟨hf,ha⟩
      · have hv : i.val < j.val := by
          have hne : i.val ≠ j.val := by
            intro eq
            exact he (Fin.ext eq.symm)
          omega
        rw [hLater j hv]
        exact hA j (by omega)
  obtain ⟨A,hA⟩ := hstep n (by omega)
  exact ⟨A, fun i => hA i (by omega)⟩

-- Actual marker-coordinate differences. Profile uses selected pair plus d-2 background.
def hit (c x : C) : Int := if c=x then 1 else 0

def pairCount (a b c : C) : Int := hit c a + hit c b

def actualCount (p : Profile) (d : Nat) (c : C) : Int :=
  pairCount p.a p.b c + ((d : Int)-2)*hit c 2

def unit (x : Int) : Prop := x=1 ∨ x= -1

def markUnit (a b : C → Int) : Prop := unit (a 0-b 0) ∨ unit (a 1-b 1)

def inward (p : Profile) (a b : C) : Prop :=
  markUnit (pairCount p.a p.b) (pairCount a b)

def portOK (p : Profile) (a : C) : Prop := a=2 ∨ a≠p.kind

instance (x : Int) : Decidable (unit x) := inferInstanceAs (Decidable (_ ∨ _))
instance (a b : C → Int) : Decidable (markUnit a b) := inferInstanceAs (Decidable (_ ∨ _))
instance (p : Profile) (a b : C) : Decidable (inward p a b) := inferInstanceAs (Decidable (markUnit _ _))
instance (p : Profile) (a : C) : Decidable (portOK p a) := inferInstanceAs (Decidable (_ ∨ _))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem inward_two : ∀ k x y a : C, valid ⟨k,x,y⟩ → portOK ⟨k,x,y⟩ a →
    ∃ b c : C, b≠c ∧ inward ⟨k,x,y⟩ a b ∧ inward ⟨k,x,y⟩ a c := by decide

set_option maxRecDepth 10000 in
theorem two_lists_intersect : ∀ a b c d : C, a≠b → c≠d →
    a=c ∨ a=d ∨ b=c ∨ b=d := by decide

theorem length3_middle (p q : Profile) (a b : C) (hp : valid p) (hq : valid q)
    (ha : portOK p a) (hb : portOK q b) : ∃ t : C, inward p a t ∧ inward q b t := by
  obtain ⟨u,v,huv,hu,hv⟩ := inward_two p.kind p.a p.b a hp ha
  obtain ⟨x,y,hxy,hx,hy⟩ := inward_two q.kind q.a q.b b hq hb
  rcases two_lists_intersect u v x y huv hxy with h|h|h|h
  · exact ⟨u,hu,h ▸ hx⟩
  · exact ⟨u,hu,h ▸ hy⟩
  · exact ⟨v,hv,h ▸ hx⟩
  · exact ⟨v,hv,h ▸ hy⟩

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem distinct_kind_markers : ∀ k a b l c d : C,
    valid ⟨k,a,b⟩ → valid ⟨l,c,d⟩ → k≠l →
    markUnit (pairCount a b) (pairCount c d) := by decide

theorem inward_actual (p : Profile) (d : Nat) (a b : C) (h : inward p a b) :
    markUnit (actualCount p d) (pairCount a b) := by
  simpa [inward,markUnit,actualCount,hit] using h

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem background2 : ∀ k a b : C, valid ⟨k,a,b⟩ → inward ⟨k,a,b⟩ 2 2 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem leaf_actual_markers : ∀ k a b c : C, valid ⟨k,a,b⟩ →
    (c=2 ∨ (c≠k ∧ leafOK ⟨k,a,b⟩ c)) →
    markUnit (pairCount a b) (fun x => hit x c) := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem interior_unit : ∀ a b c : C, a≠c →
    ∃ x : C, unit (pairCount a b x-pairCount b c x) := by decide

#print axioms local_choice
#print axioms greedy_exists
#print axioms inward_two
#print axioms two_lists_intersect
#print axioms length3_middle
#print axioms distinct_kind_markers
#print axioms inward_actual
#print axioms background2
#print axioms leaf_actual_markers
#print axioms interior_unit

end HalfPort54
