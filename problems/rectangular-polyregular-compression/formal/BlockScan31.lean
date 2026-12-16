import Std

namespace BlockScan31

inductive Cmd (A E S B : Type) where
  | nop : Cmd A E S B
  | action : (E → S → S × List B) → Cmd A E S B
  | seq : Cmd A E S B → Cmd A E S B → Cmd A E S B
  | branch : (E → S → Bool) → Cmd A E S B → Cmd A E S B → Cmd A E S B
  | scan : Bool → (E → A → E) → Cmd A E S B → Cmd A E S B

variable {A E S B : Type}

-- Append output; the state of the second command is the state left by the first.
def composeResult (r : S × List B) (f : S → S × List B) : S × List B :=
  let t := f r.1
  (t.1, r.2 ++ t.2)

def exec (w : List A) : Cmd A E S B → E → S → S × List B
  | .nop, _, s => (s, [])
  | .action f, e, s => f e s
  | .seq p q, e, s => composeResult (exec w p e s) (exec w q e)
  | .branch g p q, e, s => if g e s then exec w p e s else exec w q e s
  | .scan rev bind p, e, s =>
      (if rev then w.reverse else w).foldl
        (fun r a => composeResult r (exec w p (bind e a))) (s, [])

inductive Token (S B : Type) where
  | act : (S → S × List B) → Token S B
  | test : (S → Bool) → Token S B
  | otherwise : Token S B
  | close : Token S B

def trace (w : List A) : Cmd A E S B → E → List (Token S B)
  | .nop, _ => []
  | .action f, e => [.act (f e)]
  | .seq p q, e => trace w p e ++ trace w q e
  | .branch g p q, e => [.test (g e)] ++ trace w p e ++ [.otherwise] ++ trace w q e ++ [.close]
  | .scan rev bind p, e =>
      (if rev then w.reverse else w).flatMap (fun a => trace w p (bind e a))

structure Machine (S B : Type) where
  store : S
  active : Bool
  stack : List (Bool × Bool)
  out : List B

def step : Machine S B → Token S B → Machine S B
  | m, .act f => if m.active then
      let r := f m.store
      {m with store := r.1, out := m.out ++ r.2}
    else m
  | m, .test g =>
      let b := g m.store
      {m with active := m.active && b, stack := (m.active,b) :: m.stack}
  | m, .otherwise => match m.stack with
      | [] => m
      | (a,b) :: _ => {m with active := a && !b}
  | m, .close => match m.stack with
      | [] => m
      | (a,_) :: rest => {m with active := a, stack := rest}

def eval (ts : List (Token S B)) (m : Machine S B) : Machine S B := ts.foldl step m

theorem eval_append (u v : List (Token S B)) (m : Machine S B) :
    eval (u ++ v) m = eval v (eval u m) := by simp [eval, List.foldl_append]

def finish (m : Machine S B) (r : S × List B) : Machine S B :=
  if m.active then {m with store := r.1, out := m.out ++ r.2} else m

theorem finish_compose (m : Machine S B) (r : S × List B) (f : S → S × List B)
    (h : m.active = true) :
    finish (finish m r) (f r.1) = finish m (composeResult r f) := by
  cases m
  simp_all [finish, composeResult, List.append_assoc]

-- Iterating precompiled bodies agrees with the direct fold over loop values.
theorem scan_active (xs : List A) (body : A → List (Token S B))
    (run : A → S → S × List B)
    (ih : ∀ a m, eval (body a) m = finish m (run a m.store))
    (m : Machine S B) (h : m.active = true) (r : S × List B) :
    eval (xs.flatMap body) (finish m r) =
      finish m (xs.foldl (fun u a => composeResult u (run a)) r) := by
  induction xs generalizing r with
  | nil => rfl
  | cons a xs hi =>
    simp only [List.flatMap_cons, List.foldl_cons, eval_append]
    rw [ih]
    have hs : (finish m r).store = r.1 := by simp [finish, h]
    rw [hs, finish_compose m r (run a) h]
    exact hi _

theorem scan_inactive (xs : List A) (body : A → List (Token S B))
    (run : A → S → S × List B)
    (ih : ∀ a m, eval (body a) m = finish m (run a m.store))
    (m : Machine S B) (h : m.active = false) : eval (xs.flatMap body) m = m := by
  induction xs with
  | nil => rfl
  | cons a xs hi => simp [List.flatMap_cons, eval_append, ih, finish, h, hi]

-- Central semantic lemma: arbitrary surrounding branch context is preserved.
theorem trace_correct (w : List A) (p : Cmd A E S B) (e : E) (m : Machine S B) :
    eval (trace w p e) m = finish m (exec w p e m.store) := by
  induction p generalizing e m with
  | nop => cases m; simp [trace, exec, eval, finish]
  | action f => rfl
  | seq p q hp hq =>
    simp only [trace, exec, eval_append, hp, hq]
    cases h : m.active with
    | false => simp [finish, h]
    | true =>
      have hs : (finish m (exec w p e m.store)).store = (exec w p e m.store).1 := by simp [finish, h]
      rw [hs, finish_compose _ _ _ h]
  | branch g p q hp hq =>
    simp only [trace, exec, eval_append, hp, hq]
    cases m with
    | mk s active stack out =>
      cases active <;> cases hg : g e s <;>
        simp [eval, step, finish, hg]
  | scan rev bind p hp =>
    simp only [trace, exec]
    cases h : m.active with
    | false =>
      rw [scan_inactive _ _ (fun a => exec w p (bind e a)) (fun a m => hp (bind e a) m) m h]
      simp [finish, h]
    | true =>
      have hm : finish m (m.store, []) = m := by cases m; simp_all [finish]
      have hs := scan_active (if rev then w.reverse else w) (fun a => trace w p (bind e a))
        (fun a => exec w p (bind e a)) (fun a m => hp (bind e a) m) m h (m.store, [])
      simpa [hm] using hs

theorem initial_correct (w : List A) (p : Cmd A E S B) (e : E) (s : S) :
    let m : Machine S B := ⟨s,true,[],[]⟩
    let n := eval (trace w p e) m
    (n.store,n.out) = exec w p e s ∧ n.active = true ∧ n.stack = [] := by
  simp [trace_correct, finish]

#print axioms eval_append
#print axioms finish_compose
#print axioms scan_active
#print axioms scan_inactive
#print axioms trace_correct
#print axioms initial_correct

end BlockScan31
