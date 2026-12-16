import Std

set_option linter.unusedSimpArgs false

namespace SandwichLiteral10

def dropCopies (x : Nat) (a : Nat) (w : List Nat) : List Nat :=
  match a, w with
  | 0, w => w
  | _+1, [] => []
  | n+1, y::ys => if y=x then dropCopies x n ys else dropCopies x (n+1) ys
termination_by structural w

theorem dropCopies_count (x a : Nat) (w : List Nat) :
    (dropCopies x a w).count x = w.count x - a := by
  induction w generalizing a with
  | nil => cases a <;> simp [dropCopies]
  | cons y ys ih =>
    cases a with
    | zero => simp [dropCopies]
    | succ n =>
      by_cases h : y=x
      · subst y
        simp [dropCopies, List.count_cons, ih]
      · have hb : (y == x) = false := by simp [h]
        simp [dropCopies,h,List.count_cons,hb,ih]

-- The exact greedy prefix deletion theorem holds even with empty q.
theorem prefix_sublist (x a : Nat) (q w : List Nat) :
    (List.replicate a x ++ q).Sublist w ↔
    a ≤ w.count x ∧ q.Sublist (dropCopies x a w) := by
  induction w generalizing a with
  | nil =>
    cases a with
    | zero => simp [dropCopies]
    | succ n => simp [dropCopies,List.replicate_succ,List.sublist_nil]
  | cons y ys ih =>
    cases a with
    | zero => simp [dropCopies]
    | succ n =>
      by_cases h : y=x
      · subst y
        rw [List.replicate_succ,List.cons_append,List.cons_sublist_cons,ih]
        simp [dropCopies,List.count_cons,Nat.succ_le_succ_iff]
      · have hb : (y==x)=false := by simp [h]
        rw [List.replicate_succ,List.cons_append,List.sublist_cons_iff]
        simp only [List.cons.injEq,Ne.symm h,false_and, false_and,exists_false,or_false]
        rw [show (x :: (List.replicate n x ++ q)) = (List.replicate (n+1) x ++ q) by simp [List.replicate_succ],ih]
        simp [dropCopies,h,List.count_cons,hb]

def trim (a b x : Nat) (w : List Nat) : List Nat :=
  (dropCopies x b (dropCopies x a w).reverse).reverse

def Pattern (a h b x y : Nat) : List Nat :=
  List.replicate a x ++ (List.replicate h y ++ List.replicate b x)

theorem literal_trim_iff (a h b x y : Nat) (w : List Nat) :
    (Pattern a h b x y).Sublist w ↔ a+b ≤ w.count x ∧ h ≤ (trim a b x w).count y := by
  unfold Pattern
  rw [prefix_sublist]
  let t := dropCopies x a w
  have hre : (List.replicate h y ++ List.replicate b x).Sublist t ↔
      (List.replicate b x ++ List.replicate h y).Sublist t.reverse := by
    rw [← List.reverse_sublist]
    simp [List.reverse_append]
  change a ≤ w.count x ∧ (List.replicate h y ++ List.replicate b x).Sublist t ↔ _
  rw [hre,prefix_sublist,List.replicate_sublist_iff,List.count_reverse]
  have hc : t.count x = w.count x - a := dropCopies_count x a w
  unfold trim
  rw [List.count_reverse]
  change (a ≤ w.count x ∧ b ≤ t.count x ∧ h ≤ (dropCopies x b t.reverse).count y) ↔ _
  rw [hc]
  change (a ≤ w.count x ∧ b ≤ w.count x - a ∧ h ≤ (dropCopies x b t.reverse).count y) ↔
    a+b ≤ w.count x ∧ h ≤ (dropCopies x b t.reverse).count y
  omega

theorem dropCopies_boundary (x a : Nat) (w : List Nat) (ha : 0<a) (hc : a≤w.count x) :
    ∃ l r, w=l++[x]++r ∧ l.count x=a-1 ∧ dropCopies x a w=r := by
  induction w generalizing a with
  | nil => simp at hc; omega
  | cons y ys ih =>
    obtain ⟨n,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : a≠0)
    by_cases h : y=x
    · subst y
      cases n with
      | zero => exact ⟨[],ys,by simp,by simp,by simp [dropCopies]⟩
      | succ n =>
        have hcnt : n+1 ≤ ys.count x := by simp [List.count_cons] at hc; omega
        obtain ⟨l,r,heq,hl,hr⟩ := ih (n+1) (by omega) hcnt
        refine ⟨x::l,r,by simp [heq,List.cons_append],?_,?_⟩
        · simp [List.count_cons,hl]
        · simpa [dropCopies] using hr
    · have hcnt : n+1 ≤ ys.count x := by simp [List.count_cons,h] at hc; exact hc
      obtain ⟨l,r,heq,hl,hr⟩ := ih (n+1) (by omega) hcnt
      refine ⟨y::l,r,by simp [heq,List.cons_append],by simp [List.count_cons,h,hl],by simp [dropCopies,h,hr]⟩

def arrow (a h b x y : Nat) (w : List Nat) : Bool :=
  (x != y) && decide (a+b ≤ w.count x) && decide (h ≤ (trim a b x w).count y)

theorem arrow_iff (a h b x y : Nat) (w : List Nat) :
    arrow a h b x y w = true ↔ x≠y ∧ (Pattern a h b x y).Sublist w := by
  simp [arrow,literal_trim_iff,and_assoc]

theorem arrow_sublist {a h b x y : Nat} {w v : List Nat} (hs : w.Sublist v)
    (he : arrow a h b x y w = true) : arrow a h b x y v = true := by
  rw [arrow_iff] at he ⊢
  exact ⟨he.1,he.2.trans hs⟩

#print axioms prefix_sublist
#print axioms literal_trim_iff
#print axioms dropCopies_boundary
#print axioms arrow_iff
#print axioms arrow_sublist
end SandwichLiteral10

namespace SandwichLiteral10

def pairMutual (w : List Nat) : Bool := arrow 1 2 2 0 1 w && arrow 1 2 2 1 0 w

def binary (n : Nat) : List (List Nat) :=
  match n with
  | 0 => [[]]
  | n+1 => (binary n).map (0 :: ·) ++ (binary n).map (1 :: ·)

def pairBasis : List (List Nat) :=
  [[0,1,1,0,0,1,1],
   [0,1,0,0,1,0,0,1], [0,1,0,0,1,0,1,0],
   [0,1,0,1,0,1,0,1], [0,1,0,1,0,1,1,0]]

def eqContains2 (p w : List Nat) : Bool :=
  decide (p.Sublist w) || decide ((p.map (fun x => 1-x)).Sublist w)

def containsBasis (w : List Nat) : Bool := pairBasis.any (fun p => eqContains2 p w)

-- All binary words of length <=10; a pair has at most 5+5 retained
-- endpoint and witness occurrences. This is kernel reduction, not native_decide.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem pair_basis_finite : (List.range 11).all (fun n =>
    (binary n).all (fun w => pairMutual w == containsBasis w)) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem pair_basis_minimal : pairBasis.all (fun w =>
    pairMutual w && (List.range w.length).all (fun i => !pairMutual (w.eraseIdx i))) = true := by decide

def tripleOnly (w : List Nat) : Bool :=
  arrow 1 2 2 0 1 w && arrow 1 2 2 1 2 w && arrow 1 2 2 2 0 w &&
  !arrow 1 2 2 1 0 w && !arrow 1 2 2 2 1 w && !arrow 1 2 2 0 2 w

def triangleBasis : List (List Nat) :=
  [[0,1,1,2,0,2,1,0,2,1,2], [0,1,1,2,0,2,1,0,2,2,1]]

def triangleCycle (w : List Nat) : Bool :=
  arrow 1 2 2 0 1 w && arrow 1 2 2 1 2 w && arrow 1 2 2 2 0 w

theorem triangle_basis_minimal : triangleBasis.all (fun w =>
    tripleOnly w && (List.range w.length).all (fun i => !triangleCycle (w.eraseIdx i))) = true := by decide

#print axioms pair_basis_finite
#print axioms pair_basis_minimal
#print axioms triangle_basis_minimal
end SandwichLiteral10
