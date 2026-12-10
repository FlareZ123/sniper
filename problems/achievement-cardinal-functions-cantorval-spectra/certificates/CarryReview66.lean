import Std

namespace CarryReview66

-- Independent arithmetic definition: solve the literal carry equation by
-- enumerating all candidate prior states and all indexed block selections.
def digits : List Nat → List Nat
  | [] => [0]
  | a :: as => (digits as).flatMap (fun x => [x, x+a])

def hits (D : List Nat) (q c t : Nat) : List Nat :=
  (List.range q).flatMap fun p =>
    (D.filter fun d => 8*p + c == t+d).map (fun _ => p)

def rows (D : List Nat) (q : Nat) : List (List Nat) :=
  (List.range 8).map fun c =>
    (List.range q).map fun t => (hits D q c t).headD q

def uniquelyLegal (D : List Nat) (q : Nat) : Bool :=
  (List.range 8).all fun c => (List.range q).all fun t =>
    (hits D q c t).length == 1

def A := digits [3,4,10]
def B := digits [6,7,28]
def Rₐ := rows A 3
def Rᵦ := rows B 6

theorem blockA : A = [0,3,4,7,10,13,14,17] := by decide
theorem blockB : B = [0,6,7,13,28,34,35,41] := by decide
theorem residuesA : (List.range 8).all (fun r => (A.filter (fun d => d % 8 == r)).length == 1) = true := by decide
theorem residuesB : (List.range 8).all (fun r => (B.filter (fun d => d % 8 == r)).length == 1) = true := by decide
theorem gapA : 17 < 7*3 := by decide
theorem gapB : 41 < 7*6 := by decide
theorem legalA : uniquelyLegal A 3 = true := by decide
theorem legalB : uniquelyLegal B 6 = true := by decide

theorem rowA : Rₐ = [[0,1,2],[2,0,1],[1,2,0],[0,1,2],[0,0,1],[1,0,0],[1,1,0],[0,1,1]] := by decide
theorem rowB : Rᵦ = [[0,1,1,2,4,5],[5,0,1,1,2,4],[4,5,0,1,1,2],[4,4,5,0,1,1],
  [3,4,4,5,0,1],[1,3,4,4,5,0],[0,1,3,4,4,5],[0,0,1,3,4,4]] := by decide

theorem boundB : Rᵦ.all (fun r => r.eraseDups.length < 6) = true := by decide

def app (R : List (List Nat)) (w : List Nat) (t : Nat) : Nat :=
  w.foldr (fun c z => (R[c]?.getD [])[z]?.getD 1000) t

def stable (R : List (List Nat)) (q : Nat) (w : List Nat) : List Nat :=
  (List.range q).filter fun t => ((List.range q).map (app R (List.flatten (List.replicate q w)))).contains t

def count (R : List (List Nat)) (T w : List Nat) (s : Nat) : Nat :=
  (T.filter fun t => app R w t == s).length

theorem cyclesA : stable Rₐ 3 [1] = [0,1,2] := by decide
theorem cyclesB : stable Rᵦ 6 [1] = [0,1,2,4,5] := by decide

theorem authorA : ([[],[4],[4,4]].map (fun w => count Rₐ (stable Rₐ 3 [1]) w 0)) = [1,2,3] := by decide
theorem authorB : ([(0,[]),(1,[0]),(1,[2,4]),(1,[0,2,5,3]),(1,[0,2,5,3,0])].map
  (fun (s,w) => count Rᵦ (stable Rᵦ 6 [1]) w s)) = [1,2,3,4,5] := by decide

-- Independently obtained shorter terminating/periodic witnesses.
theorem independentA : ([[],[4],[4,4]].map (fun w => count Rₐ (stable Rₐ 3 [0]) w 0)) = [1,2,3] := by decide
theorem independentB : ([(0,[],[0]),(1,[3],[0]),(4,[3,0],[0,6]),(4,[3,0,1,3],[0]),(4,[3,0,1,3,0],[0,6])].map
  (fun (s,w,v) => count Rᵦ (stable Rᵦ 6 v) w s)) = [1,2,3,4,5] := by decide

-- In an inverse limit of a repeated idempotent map, every boundary state
-- is fixed and consecutive boundary states coincide.  This is the exact
-- algebraic step in the finite-monoid eventual-periodic reduction.
theorem idempotent_boundary {α : Type} (e : α → α) (h : ∀ x, e (e x) = e x)
    (a : Nat → α) (ha : ∀ n, a n = e (a (n+1))) :
    ∀ n, e (a n) = a n ∧ a n = a (n+1) := by
  intro n
  have fixed (k : Nat) : e (a k) = a k := by
    conv => lhs; arg 1; rw [ha k]
    rw [h, ← ha k]
  exact ⟨fixed n, (ha n).trans (fixed (n+1))⟩

-- A late merger forces equality of every earlier state.
theorem backwards {α : Type} (p : Nat → α → α) (a b : Nat → α)
    (ha : ∀ n, a n = p n (a (n+1))) (hb : ∀ n, b n = p n (b (n+1)))
    (n : Nat) (h : a n = b n) : ∀ i ≤ n, a i = b i := by
  induction n with
  | zero =>
    intro i hi
    have h0 : i = 0 := by omega
    simpa [h0] using h
  | succ n ih =>
    intro i hi
    by_cases hn : i = n+1
    · simpa [hn] using h
    · have h' : a n = b n := by rw [ha n, hb n, h]
      exact ih h' i (by omega)

#print axioms blockA
#print axioms blockB
#print axioms residuesA
#print axioms residuesB
#print axioms gapA
#print axioms gapB
#print axioms legalA
#print axioms legalB
#print axioms rowA
#print axioms rowB
#print axioms boundB
#print axioms cyclesA
#print axioms cyclesB
#print axioms authorA
#print axioms authorB
#print axioms independentA
#print axioms independentB
#print axioms idempotent_boundary
#print axioms backwards
end CarryReview66
