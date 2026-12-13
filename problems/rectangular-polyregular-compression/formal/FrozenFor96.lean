import Std
set_option autoImplicit false
namespace FrozenFor96

variable {Q A B : Type}

def run (body : Q → A → Q × List B) (q : Q) : List A → Q × List B
| [] => (q, [])
| x :: xs =>
  let (q', out) := body q x
  let (q'', rest) := run body q' xs
  (q'', out ++ rest)

def select (q : Q) : List (Q → Q × List B) → Q × List B
| [] => (q, [])
| tab :: tabs =>
  let (q', out) := tab q
  let (q'', rest) := select q' tabs
  (q'', out ++ rest)

theorem table_compilation (body : Q → A → Q × List B)
    (xs : List A) (q : Q) :
    select q (xs.map (fun x => fun s => body s x)) = run body q xs := by
  induction xs generalizing q with
  | nil => rfl
  | cons x xs ih =>
    simp [select, run, ih]

theorem run_append (body : Q → A → Q × List B)
    (xs ys : List A) (q : Q) :
    run body q (xs ++ ys) =
      let (q', out) := run body q xs
      let (q'', rest) := run body q' ys
      (q'', out ++ rest) := by
  induction xs generalizing q with
  | nil => simp [run]
  | cons x xs ih =>
    simp [run, ih, List.append_assoc]

theorem select_append (ts us : List (Q → Q × List B)) (q : Q) :
    select q (ts ++ us) =
      let (q', out) := select q ts
      let (q'', rest) := select q' us
      (q'', out ++ rest) := by
  induction ts generalizing q with
  | nil => simp [select]
  | cons t ts ih => simp [select, ih, List.append_assoc]

variable {E : Type}

def freeze (env : E) (body : E → Q → A → Q × List B)
    (xs : List A) (q : Q) : Q × List B :=
  select q ((xs.map (fun x => (env, x))).map
    (fun p => fun s => body p.1 s p.2))

theorem freeze_correct (env : E) (body : E → Q → A → Q × List B)
    (xs : List A) (q : Q) :
    freeze env body xs q = run (body env) q xs := by
  simp [freeze, List.map_map, Function.comp_def, table_compilation]

theorem nested_compilation (body : E → Q → A → B → Q × List B)
    (env : E) (xs : List A) (ys : List B) (q : Q) :
    freeze env (fun e s a => freeze e (fun e' t b => body e' t a b) ys s) xs q =
      run (fun s a => run (fun t b => body env t a b) s ys) q xs := by
  rw [freeze_correct]
  congr 1
  funext s a
  exact freeze_correct env (fun e' t b => body e' t a b) ys s

#print axioms table_compilation
#print axioms run_append
#print axioms select_append
#print axioms freeze_correct
#print axioms nested_compilation
end FrozenFor96
