import Std

/-! Prefix-compressed exact enumeration of binary overflow histories.
Positions of high cars are one-based; an insertion gap is the number of old
positions before the inserted pair. This file proves the full arbitrary-length
state-compression theorem and the literal binary rewrite to position bridge. -/
namespace Stirling19

def insertPair (g : Nat) : List Nat → List Nat
  | [] => [g+1,g+2]
  | h :: t => if h ≤ g then h :: insertPair g t else
      (g+1) :: (g+2) :: (h :: t).map (· + 2)

def aStep (g : Nat) (hs : List Nat) : List Nat :=
  (g+2) :: hs.map (· + 2)

def bStep (g : Nat) (hs : List Nat) : List Nat := insertPair g hs.tail

theorem take_insertPair (r g : Nat) (hs : List Nat) :
    (insertPair g hs).take r = (insertPair g (hs.take r)).take r := by
  induction r generalizing hs with
  | zero => simp
  | succ r ih =>
    cases hs with
    | nil => simp
    | cons h t =>
      by_cases hg : h ≤ g
      · simp only [insertPair, ite_eq_left hg, List.take_succ_cons]
        rw [← ih]
      · cases r with
        | zero => simp [insertPair, hg]
        | succ r =>
          cases r with
          | zero => simp [insertPair, hg]
          | succ r =>
            simp [insertPair, hg, ← List.map_take, List.take_take]

theorem take_aStep (r g : Nat) (hs : List Nat) :
    (aStep g hs).take (r+1) = (aStep g (hs.take (r+1))).take (r+1) := by
  simp [aStep, ← List.map_take, List.take_take]

theorem take_bStep (r g : Nat) (hs : List Nat) :
    (bStep g hs).take r = (bStep g (hs.take (r+1))).take r := by
  cases hs with
  | nil => rfl
  | cons h t => simpa [bStep] using take_insertPair r g t

def threshold (m : Nat) (hs : List Nat) : Nat := hs.headD (2*m+1)

theorem threshold_take (m d : Nat) (hs : List Nat) :
    threshold m (hs.take (d+1)) = threshold m hs := by
  cases hs <;> simp [threshold]

def fullCount (t m d : Nat) (hs : List Nat) : Nat :=
  match t with
  | 0 => if d = 0 then 1 else 0
  | t+1 =>
    let h := threshold m hs
    ((List.range h).map (fun g => fullCount t (m+1) d (aStep g hs))).sum +
    match d with
    | 0 => 0
    | s+1 => ((List.range (2*m+1-h)).map (fun j =>
        fullCount t (m+1) s (bStep (h+j) hs))).sum

def prefixCount (t m d : Nat) (hs : List Nat) : Nat :=
  match t with
  | 0 => if d = 0 then 1 else 0
  | t+1 =>
    let h := threshold m hs
    ((List.range h).map (fun g =>
      prefixCount t (m+1) d ((aStep g hs).take (d+1)))).sum +
    match d with
    | 0 => 0
    | s+1 => ((List.range (2*m+1-h)).map (fun j =>
        prefixCount t (m+1) s ((bStep (h+j) hs).take (s+1)))).sum

theorem compression (t m d : Nat) (hs : List Nat) :
    fullCount t m d hs = prefixCount t m d (hs.take (d+1)) := by
  induction t generalizing m d hs with
  | zero => rfl
  | succ t ih =>
    rw [fullCount.eq_def, prefixCount.eq_def]
    simp only [threshold_take]
    have he : (List.range (threshold m hs)).map (fun g => fullCount t (m+1) d (aStep g hs)) =
        (List.range (threshold m hs)).map (fun g =>
          prefixCount t (m+1) d ((aStep g (hs.take (d+1))).take (d+1))) := by
      apply List.map_congr_left
      intro g _
      rw [ih, take_aStep]
    rw [he]
    cases d with
    | zero => rfl
    | succ s =>
      have hb : (List.range (2*m+1-threshold m hs)).map (fun j =>
          fullCount t (m+1) s (bStep (threshold m hs+j) hs)) =
          (List.range (2*m+1-threshold m hs)).map (fun j =>
            prefixCount t (m+1) s ((bStep (threshold m hs+j) (hs.take (s+2))).take (s+1))) := by
        apply List.map_congr_left
        intro j _
        rw [ih, take_bStep]
      change _ + ((List.range (2*m+1-threshold m hs)).map (fun j =>
          fullCount t (m+1) s (bStep (threshold m hs+j) hs))).sum =
        _ + ((List.range (2*m+1-threshold m hs)).map (fun j =>
          prefixCount t (m+1) s ((bStep (threshold m hs+j) (hs.take (s+2))).take (s+1)))).sum
      rw [hb]

-- Literal binary positions and the two exact rewrite rules.
def highsFrom (o : Nat) : List Bool → List Nat
  | [] => []
  | b::t => if b then o :: highsFrom (o+1) t else highsFrom (o+1) t

def highs (w : List Bool) := highsFrom 1 w

theorem highsFrom_append (o : Nat) (p q : List Bool) :
    highsFrom o (p++q) = highsFrom o p ++ highsFrom (o+p.length) q := by
  induction p generalizing o with
  | nil => simp [highsFrom]
  | cons b p ih =>
    cases b <;> simp [highsFrom, ih, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]

theorem highsFrom_shift (o a : Nat) (w : List Bool) :
    highsFrom (o+a) w = (highsFrom o w).map (·+a) := by
  induction w generalizing o with
  | nil => simp [highsFrom]
  | cons b w ih =>
    cases b <;> simp only [highsFrom, Bool.false_eq_true, ite_false, ite_true, List.map_cons]
    all_goals rw [show o + a + 1 = o + 1 + a by omega, ih (o+1)]

theorem highsFrom_false (o : Nat) (p : List Bool) (hp : true ∉ p) :
    highsFrom o p = [] := by
  induction p generalizing o with
  | nil => rfl
  | cons b p ih =>
    have hbp : b = false := by cases b <;> simp_all
    have hp' : true ∉ p := by simpa [hbp] using hp
    simp [highsFrom, hbp, ih _ hp']

theorem highsFrom_bounds (o : Nat) (w : List Bool) :
    ∀ x ∈ highsFrom o w, o ≤ x ∧ x < o+w.length := by
  induction w generalizing o with
  | nil => simp [highsFrom]
  | cons b w ih =>
    intro x hx
    cases b with
    | false =>
      simp only [highsFrom, Bool.false_eq_true, ite_false] at hx
      have := ih (o+1) x hx
      simp only [List.length_cons]
      omega
    | true =>
      simp only [highsFrom, ite_true, List.mem_cons] at hx
      rcases hx with rfl | hx
      · simp
      · have := ih (o+1) x hx
        simp only [List.length_cons]
        omega

theorem insertPair_split (g : Nat) (xs ys : List Nat)
    (hx : ∀ x ∈ xs, x ≤ g) (hy : ∀ y ∈ ys, g < y) :
    insertPair g (xs++ys) = xs ++ [g+1,g+2] ++ ys.map (·+2) := by
  induction xs with
  | nil =>
    cases ys with
    | nil => rfl
    | cons y ys =>
      have hn : ¬ y ≤ g := by have := hy y (by simp); omega
      simp [insertPair, hn]
  | cons x xs ih =>
    have h := hx x (by simp)
    simp [insertPair, h, ih (fun z hz => hx z (by simp [hz]))]

theorem literal_a (p q : List Bool) (hp : true ∉ p) :
    highs (p ++ [false,true] ++ q) = aStep p.length (highs (p++q)) := by
  unfold highs aStep
  simp only [highsFrom_append, highsFrom_false _ _ hp, List.nil_append, List.length_append,
    List.length_cons, List.length_nil, highsFrom, Bool.false_eq_true, ite_false, ite_true,
    List.cons_append, List.nil_append]
  rw [← highsFrom_shift]
  simp [Nat.add_comm, Nat.add_left_comm, Nat.add_assoc]

theorem literal_b (p q r : List Bool) (hp : true ∉ p) :
    highs (p ++ [false] ++ q ++ [true,true] ++ r) =
      bStep (p.length+1+q.length) (highs (p ++ [true] ++ q ++ r)) := by
  let g := p.length+1+q.length
  have hq : ∀ x ∈ highsFrom (p.length+2) q, x ≤ g := by
    intro x hx
    have := highsFrom_bounds _ _ x hx
    dsimp [g]
    omega
  have hr : ∀ x ∈ highsFrom (g+1) r, g < x := by
    intro x hx
    have := highsFrom_bounds _ _ x hx
    omega
  have h₁ : highs (p ++ [true] ++ q ++ r) =
      (p.length+1) :: (highsFrom (p.length+2) q ++ highsFrom (g+1) r) := by
    unfold highs
    simp only [highsFrom_append, highsFrom_false _ _ hp, List.nil_append, List.length_append,
      List.length_cons, List.length_nil, highsFrom, ite_true, List.cons_append, List.nil_append]
    simp [g, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]
  have h₂ : highs (p ++ [false] ++ q ++ [true,true] ++ r) =
      highsFrom (p.length+2) q ++ [g+1,g+2] ++ highsFrom (g+3) r := by
    unfold highs
    simp only [highsFrom_append, highsFrom_false _ _ hp, List.nil_append, List.length_append,
      List.length_cons, List.length_nil, highsFrom, Bool.false_eq_true, ite_false, ite_true,
      List.cons_append, List.nil_append]
    simp [g, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]
  rw [h₁,h₂]
  change _ = insertPair g (highsFrom (p.length+2) q ++ highsFrom (g+1) r)
  rw [insertPair_split g _ _ hq hr, ← highsFrom_shift]

#print axioms compression
#print axioms literal_a
#print axioms literal_b
end Stirling19
