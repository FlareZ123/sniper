import Std

set_option maxHeartbeats 2000000

namespace LogPhaseGeneral4

-- Coefficient lists, increasing monomial order, with permitted trailing zeros.
def eval : List Rat → Rat → Rat
  | [], _ => 0
  | a::p, x => a + x * eval p x

def add : List Rat → List Rat → List Rat
  | [], q => q
  | p, [] => p
  | a::p, b::q => (a+b)::add p q

def scale (a : Rat) (p : List Rat) := p.map (fun b => a*b)

def mulLinear (h : Rat) (p : List Rat) : List Rat :=
  match p with
  | [] => []
  | _::_ => add (0::p) (scale h p)

def diff (h : Rat) : List Rat → List Rat
  | [] => []
  | _::p => add (scale h p) (mulLinear h (diff h p))

theorem eval_add (p q : List Rat) (x : Rat) : eval (add p q) x = eval p x + eval q x := by
  induction p generalizing q with
  | nil => simp [add,eval] <;> grind
  | cons a p ih =>
    cases q with
    | nil => simp [add,eval] <;> grind
    | cons b q =>
      simp only [add,eval,ih]
      grind

theorem eval_scale (a : Rat) (p : List Rat) (x : Rat) : eval (scale a p) x = a * eval p x := by
  induction p with
  | nil => simp [scale,eval]
  | cons b p ih =>
    simp only [scale,List.map_cons,eval]
    change a*b + x*eval (scale a p) x = a*(b+x*eval p x)
    rw [ih]
    grind

theorem eval_mulLinear (h : Rat) (p : List Rat) (x : Rat) : eval (mulLinear h p) x = (x+h)*eval p x := by
  cases p with
  | nil => simp [mulLinear,eval]
  | cons a p =>
    simp only [mulLinear,eval_add,eval_scale,eval]
    grind

theorem eval_diff (h : Rat) (p : List Rat) (x : Rat) : eval (diff h p) x = eval p (x+h) - eval p x := by
  induction p with
  | nil => simp [diff,eval] <;> grind
  | cons a p ih =>
    simp only [diff,eval_add,eval_scale,eval_mulLinear,ih,eval]
    grind

theorem length_add (p q : List Rat) : (add p q).length = max p.length q.length := by
  induction p generalizing q with
  | nil => simp [add]
  | cons a p ih =>
    cases q with
    | nil => simp [add]
    | cons b q =>
      simp only [add,List.length_cons,ih]
      omega

theorem length_scale (a : Rat) (p : List Rat) : (scale a p).length = p.length := by
  simp [scale]

theorem length_mulLinear (h : Rat) (p : List Rat) : (mulLinear h p).length ≤ p.length+1 := by
  cases p with
  | nil => simp [mulLinear]
  | cons a p => simp [mulLinear,length_add,length_scale]

theorem length_diff (h : Rat) (p : List Rat) : (diff h p).length ≤ p.length-1 := by
  induction p with
  | nil => simp [diff]
  | cons a p ih =>
    cases p with
    | nil => simp [diff,scale,mulLinear,add]
    | cons b p =>
      change (add (scale h (b::p)) (mulLinear h (diff h (b::p)))).length ≤ (a::b::p).length-1
      rw [length_add,length_scale]
      have hlen := length_mulLinear h (diff h (b::p))
      simp only [List.length_cons] at ih hlen ⊢
      omega

def iterDiff : List Rat → List Rat → List Rat
  | [], p => p
  | h::hs, p => iterDiff hs (diff h p)

def functionalDiff (h : Rat) (f : Rat → Rat) : Rat → Rat := fun x => f (x+h)-f x

def iterFunctionalDiff : List Rat → (Rat → Rat) → Rat → Rat
  | [], f => f
  | h::hs, f => iterFunctionalDiff hs (functionalDiff h f)

theorem iter_eval (hs p : List Rat) : eval (iterDiff hs p) = iterFunctionalDiff hs (eval p) := by
  induction hs generalizing p with
  | nil => rfl
  | cons h hs ih =>
    simp only [iterDiff,iterFunctionalDiff,ih]
    have heq : eval (diff h p) = functionalDiff h (eval p) := by
      funext x
      exact eval_diff h p x
    rw [heq]

theorem iter_length (hs p : List Rat) : (iterDiff hs p).length ≤ p.length-hs.length := by
  induction hs generalizing p with
  | nil => simp [iterDiff]
  | cons h hs ih =>
    simp only [iterDiff,List.length_cons]
    have h1 := ih (diff h p)
    have h2 := length_diff h p
    omega

theorem enough_differences_zero (hs p : List Rat) (h : p.length ≤ hs.length) (x : Rat) :
    iterFunctionalDiff hs (eval p) x = 0 := by
  rw [←iter_eval]
  have hlen := iter_length hs p
  have hz : (iterDiff hs p).length = 0 := by omega
  have hp : iterDiff hs p = [] := List.length_eq_zero_iff.mp hz
  rw [hp]
  rfl

#print axioms eval_add
#print axioms eval_scale
#print axioms eval_mulLinear
#print axioms eval_diff
#print axioms length_diff
#print axioms iter_eval
#print axioms iter_length
#print axioms enough_differences_zero

end LogPhaseGeneral4
