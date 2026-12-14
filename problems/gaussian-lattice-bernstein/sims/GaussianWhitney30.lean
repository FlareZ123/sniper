import Std

namespace GaussianWhitney30

abbrev V := Int × Int

def add (x y : V) : V := (x.1 + y.1, x.2 + y.2)
def sub (x y : V) : V := (x.1 - y.1, x.2 - y.2)
def dot (x y : V) : Int := x.1*y.1 + x.2*y.2

def diff (h : V) (f : V → Int) (x : V) : Int := f (add x h) - f (sub x h)
def mixed : List V → (V → Int) → (V → Int)
  | [], f => f
  | h :: hs, f => diff h (mixed hs f)

theorem diff_comm (h k : V) (f : V → Int) :
    diff h (diff k f) = diff k (diff h f) := by
  funext x
  have hpp : add (add x h) k = add (add x k) h := by
    apply Prod.ext <;> simp [add] <;> omega
  have hpm : sub (add x h) k = add (sub x k) h := by
    apply Prod.ext <;> simp [add, sub] <;> omega
  have hmp : add (sub x h) k = sub (add x k) h := by
    apply Prod.ext <;> simp [add, sub] <;> omega
  have hmm : sub (sub x h) k = sub (sub x k) h := by
    apply Prod.ext <;> simp [sub] <;> omega
  simp only [diff, hpp, hpm, hmp, hmm]
  omega

theorem diff_mixed_comm (h : V) (hs : List V) (f : V → Int) :
    diff h (mixed hs f) = mixed hs (diff h f) := by
  induction hs with
  | nil => rfl
  | cons k ks ih =>
    simp only [mixed]
    rw [diff_comm h k, ih]

theorem mixed_zero (hs : List V) : mixed hs (fun _ => 0) = fun _ => 0 := by
  induction hs with
  | nil => rfl
  | cons h hs ih => rw [mixed, ih]; funext x; simp [diff]

theorem mixed_kills (hs : List V) (h : V) (f : V → Int)
    (hh : h ∈ hs) (hf : diff h f = fun _ => 0) :
    mixed hs f = fun _ => 0 := by
  induction hs with
  | nil => simp at hh
  | cons k ks ih =>
    simp only [List.mem_cons] at hh
    rcases hh with heq | hm
    · subst k
      rw [mixed, diff_mixed_comm, hf, mixed_zero]
    · rw [mixed, ih hm]
      funext x; simp [diff]

theorem ridge_killed (u h : V) (F : Int → Int) (hu : dot u h = 0) :
    diff h (fun x => F (dot u x)) = fun _ => 0 := by
  funext x
  have h1 : dot u (add x h) = dot u x + dot u h := by
    simp [dot, add, Int.mul_add]; omega
  have h2 : dot u (sub x h) = dot u x - dot u h := by
    simp [dot, sub, Int.mul_sub]; omega
  simp [diff, h1, h2, hu]

theorem mixed_ridge_killed (hs : List V) (h u : V) (F : Int → Int)
    (hh : h ∈ hs) (hu : dot u h = 0) :
    mixed hs (fun x => F (dot u x)) = fun _ => 0 :=
  mixed_kills hs h _ hh (ridge_killed u h F hu)

-- Every alternating difference is linear in the input; no assumption on
-- the unwanted ridge functions is needed to remove them.
theorem diff_add (h : V) (f g : V → Int) :
    diff h (fun x => f x + g x) = fun x => diff h f x + diff h g x := by
  funext x; simp [diff]; omega

theorem mixed_add (hs : List V) (f g : V → Int) :
    mixed hs (fun x => f x + g x) = fun x => mixed hs f x + mixed hs g x := by
  induction hs with
  | nil => rfl
  | cons h hs ih => simp only [mixed]; rw [ih, diff_add]

#print axioms diff_comm
#print axioms diff_mixed_comm
#print axioms mixed_kills
#print axioms ridge_killed
#print axioms mixed_ridge_killed
#print axioms mixed_add
end GaussianWhitney30
