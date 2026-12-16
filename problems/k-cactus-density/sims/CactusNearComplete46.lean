import Std

/-! Directed cyclic orders, a literal three-edge switching, and finite arithmetic
for the near-complete k-cactus density theorem. -/
namespace CactusNearComplete46

variable {V : Type}

/-- All consecutive ordered pairs are allowed. -/
def Walk (E : V → V → Prop) : List V → Prop
  | [] => True
  | [_] => True
  | a :: b :: xs => E a b ∧ Walk E (b :: xs)

/-- An empty endpoint segment imposes no joining constraint. -/
def Join (E : V → V → Prop) (A B : List V) : Prop :=
  ∀ a b, A.getLast? = some a → B.head? = some b → E a b

 theorem walk_append (E : V → V → Prop) (A B : List V) :
    Walk E (A ++ B) ↔ Walk E A ∧ Walk E B ∧ Join E A B := by
  induction A with
  | nil => simp [Walk, Join]
  | cons a xs ih =>
    cases xs with
    | nil =>
      cases B with
      | nil => simp [Walk, Join]
      | cons b ys => simp [Walk, Join, and_comm]
    | cons b ys =>
      simp only [List.cons_append, Walk] at *
      rw [ih]
      simp only [Join, List.getLast?_cons_cons]
      simp [and_assoc]

 theorem join_right_append (E : V → V → Prop) (A B C : List V)
    (hB : B ≠ []) (h : Join E A B) : Join E A (B ++ C) := by
  cases B with
  | nil => contradiction
  | cons b bs => simpa [Join] using h

/-- A directed Hamilton cyclic order is normalized by its specified initial
vertex.  The list `xs` contains all remaining vertices exactly once. -/
def Cyclic (E : V → V → Prop) (u : V) (xs : List V) : Prop :=
  (u :: xs).Nodup ∧ Walk E (u :: xs ++ [u])

/-- Literal block transposition: cutting u->head(A), last(A)->head(B),
last(B)->head(C or [u]) and reconnecting u->head(B), last(B)->head(A),
last(A)->head(C or [u]) gives one cyclic order on exactly the same vertices.
No symmetry or undirectedness is assumed. The final segment may be empty. -/
theorem switch_valid (E : V → V → Prop) (u : V) (A B C : List V)
    (hA : A ≠ []) (hB : B ≠ []) (h : Cyclic E u (A ++ B ++ C))
    (h1 : Join E [u] B) (h2 : Join E B A)
    (h3 : Join E A (C ++ [u])) :
    Cyclic E u (B ++ A ++ C) ∧ (u :: A ++ B ++ C).Perm (u :: B ++ A ++ C) := by
  have perm : (u :: A ++ B ++ C).Perm (u :: B ++ A ++ C) :=
    List.Perm.cons u (List.Perm.append_right C List.perm_append_comm)
  have w : Walk E ([u] ++ (A ++ (B ++ (C ++ [u])))) := by
    simpa [List.append_assoc] using h.2
  have wArest := (walk_append E [u] (A ++ (B ++ (C ++ [u])))).1 w
  have wA := (walk_append E A (B ++ (C ++ [u]))).1 wArest.2.1
  have wB := (walk_append E B (C ++ [u])).1 wA.2.1
  have wAR : Walk E (A ++ (C ++ [u])) :=
    (walk_append E A (C ++ [u])).2 ⟨wA.1, wB.2.1, h3⟩
  have wBAR : Walk E (B ++ (A ++ (C ++ [u]))) :=
    (walk_append E B (A ++ (C ++ [u]))).2
      ⟨wB.1, wAR, join_right_append E B A (C ++ [u]) hA h2⟩
  have wfinal : Walk E ([u] ++ (B ++ (A ++ (C ++ [u])))) :=
    (walk_append E [u] (B ++ (A ++ (C ++ [u])))).2
      ⟨by simp [Walk], wBAR, join_right_append E [u] B (A ++ (C ++ [u])) hB h1⟩
  exact ⟨⟨perm.nodup_iff.mp h.1, by simpa [List.append_assoc] using wfinal⟩, perm⟩

/-- The inverse is computed from the missing arc's target v and one mark:
the length of A. The position of v recovers the length of B. -/
def decode [DecidableEq V] (v : V) (out : List V) (mark : Nat) :
    List V × List V × List V :=
  let j := out.idxOf v
  ((out.drop j).take mark, out.take j, (out.drop j).drop mark)

 theorem decode_switch [DecidableEq V] (v : V) (as B C : List V)
    (hv : v ∉ B) :
    decode v (B ++ ((v :: as) ++ C)) (v :: as).length = (v :: as, B, C) := by
  have hi : (B ++ ((v :: as) ++ C)).idxOf v = B.length := by
    rw [List.idxOf_append, ite_eq_right hv]
    simp
  simp only [decode, hi, List.drop_left, List.take_left]

 theorem marked_switch_injective [DecidableEq V] (v : V)
    (as as' B B' C C' : List V) (hv : v ∉ B) (hv' : v ∉ B')
    (hout : B ++ ((v :: as) ++ C) = B' ++ ((v :: as') ++ C'))
    (hmark : (v :: as).length = (v :: as').length) :
    as = as' ∧ B = B' ∧ C = C' := by
  have h := decode_switch v as B C hv
  rw [hout, hmark, decode_switch v as' B' C' hv'] at h
  simp at h
  exact ⟨h.1.symm, h.2.1.symm, h.2.2.symm⟩

/-- Distinctness implies the forbidden arc u->v really disappears. -/
theorem switch_removes_arc (u v : V) (as B C : List V)
    (hn : (u :: (v :: as) ++ B ++ C).Nodup) (hB : B ≠ []) :
    (B ++ ((v :: as) ++ C)).head? ≠ some v := by
  have hv : v ∉ B := by
    simp [List.nodup_cons, List.mem_append] at hn
    exact hn.2.1.2.1
  cases B with
  | nil => contradiction
  | cons b bs =>
    simp only [List.cons_append, List.head?_cons]
    intro he
    apply hv
    have hEq : b = v := Option.some.inj he
    simp [hEq]

/-- Factorial sums for all ordered subsets: F(m)=sum_{i=0}^m (m)_i. -/
def F : Nat → Nat
  | 0 => 1
  | m + 1 => 1 + (m+1) * F m

theorem F_positive (m : Nat) : 0 < F m := by
  cases m <;> simp [F] <;> omega

/-- Two disjoint marked edges contribute twice the ordered-subsets containing
a designated internal vertex. A third marked edge costs at most 2F(m).
For m>=3, this exceeds the loss from two adjacent marked edges. -/
theorem disjoint_pair_wins (m : Nat) (hm : 3 ≤ m) :
    F (m+1) < 2 * (F (m+1) - F m) - 2 * F m := by
  have h : 4 * F m < F (m+1) := by
    rw [F]
    have hp := Nat.mul_le_mul_right (F m) (show 4 ≤ m+1 by omega)
    omega
  omega

/-- The scalar defect after deleting r vertices of degree below n/5.
Here q is the clique threshold and n<=1001q/1000. At most one deletion
is possible if the original excess over q(n-1)/2 was positive. -/
theorem two_deletions_impossible (q n : Nat) (hq : 0 < q)
    (hn : 1000*n ≤ 1001*q) : 2 * (q - 2*(n/5)) > q := by
  have hdiv := Nat.div_mul_le_self n 5
  omega

/-- Integer switching probability estimate. X cycles contain the designated
arc; Y omit it. At least (n-1)(n-2)/4 good switches per X and at most n
preimages per Y imply X/(X+Y)<=8/n for n>=8. -/
theorem switch_ratio (n X Y : Nat) (hn : 8 ≤ n)
    (h : (n-1)*(n-2)*X ≤ 4*n*Y) : n*X ≤ 8*(X+Y) := by
  have h1 : n*n ≤ 2*((n-1)*(n-2)) := by
    have e : n = (n-2)+2 := by omega
    calc
      n*n = ((n-2)+2)*((n-2)+2) := by rw [← e]
      _ ≤ 2*((n-1)*(n-2)) := by
        have hs : n-2 ≥ 6 := by omega
        have hs' : n-1 = (n-2)+1 := by omega
        rw [hs']
        simp only [Nat.add_mul, Nat.mul_add]
        have hp := Nat.mul_le_mul_left (n-2) (show 4 ≤ n-2 by omega)
        omega
  have h2 := Nat.mul_le_mul_right X h1
  have h3 := Nat.mul_le_mul_left 2 h
  have h4 : n*(n*X) ≤ n*(8*Y) := by
    calc
      n*(n*X) = n*n*X := by rw [Nat.mul_assoc]
      _ ≤ 2*((n-1)*(n-2))*X := h2
      _ = 2*((n-1)*(n-2)*X) := by rw [Nat.mul_assoc]
      _ ≤ 2*(4*n*Y) := h3
      _ = n*(8*Y) := by ac_rfl
  have h5 := Nat.le_of_mul_le_mul_left h4 (show 0<n by omega)
  omega

#print axioms walk_append
#print axioms switch_valid
#print axioms decode_switch
#print axioms marked_switch_injective
#print axioms switch_removes_arc
#print axioms disjoint_pair_wins
#print axioms two_deletions_impossible
#print axioms switch_ratio

end CactusNearComplete46
