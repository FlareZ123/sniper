import Std
namespace QRacahBoundary72
set_option maxHeartbeats 10000000

/-! Algebraic kernel of the double-degeneration degree-rank proof.
No specialization of Casoratians is assumed by these theorems; that
special-function limit is established in the paired manuscript. -/

def f (q a v : Rat) : Nat → Rat
  | 0 => 1
  | j+1 => f q a v j * (v-a*q^j)

theorem shifted_factorial (q a v : Rat) (hq : q≠0) (j : Nat) :
  q^j*(v-a)*f q a (v/q) j = (v-a*q^j)*f q a v j := by
  induction j with
  | zero => simp [f]
  | succ j ih =>
    simp only [f, Rat.pow_succ]
    grind

def op (q a : Rat) (g : Rat→Rat) (v : Rat) : Rat :=
  (1-a/v)*g (v/q)+(a/v)*g v

theorem diagonal_action (q a v : Rat) (hq : q≠0) (hv : v≠0) (j : Nat) :
  q^j*op q a (fun v => f q a v j) v=f q a v j := by
  have h := shifted_factorial q a v hq j
  unfold op
  grind

-- A one-sided finite shift with diagonal coefficient a_i-1.
def step (a : Nat→Rat) (g : Nat→Rat) (i : Nat) : Rat :=
  (1-a i)*g (i+1)+(a i-1)*g i

def iter (a : Nat→Rat) (g : Nat→Rat) : Nat→Nat→Rat
  | 0,i => g i
  | r+1,i => step a (iter a g r) i

theorem zero_window (a g : Nat→Rat) (r i : Nat)
    (h : ∀ j, i≤j → j≤i+r → g j=0) : iter a g r i=0 := by
  induction r generalizing i with
  | zero => exact h i (by omega) (by omega)
  | succ r ih =>
    have h0 := ih i (fun j hj hk => h j hj (by omega))
    have h1 := ih (i+1) (fun j hj hk => h j (by omega) (by omega))
    simp [iter, step, h0, h1] <;> grind

theorem diagonal_only (a g : Nat→Rat) (r i : Nat)
    (h : ∀ j, i<j → j≤i+r → g j=0) :
    iter a g r i=(a i-1)^r*g i := by
  induction r with
  | zero => simp [iter]
  | succ r ih =>
    have h0 := ih (fun j hj hk => h j hj (by omega))
    have h1 := zero_window a g r (i+1) (fun j hj hk => h j (by omega) (by omega))
    simp only [iter,step,h0,h1,Rat.pow_succ]
    grind

def sumR : List Rat → Rat
  | [] => 0
  | x::xs => x+sumR xs

theorem sumR_congr {A : Type} (xs : List A) (f g : A→Rat)
    (h : ∀ x, x∈xs → f x=g x) : sumR (xs.map f)=sumR (xs.map g) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons,sumR]
    rw [h x (by simp),ih (fun y hy => h y (List.mem_cons_of_mem _ hy))]

theorem polynomial_diagonal_only (a g c : Nat→Rat) (L i : Nat)
    (h : ∀ j, i<j → j≤i+L → g j=0) :
    sumR ((List.range (L+1)).map (fun r => c r*iter a g r i))=
    sumR ((List.range (L+1)).map (fun r => c r*((a i-1)^r*g i))) := by
  apply sumR_congr
  intro r hr
  have hr' := List.mem_range.mp hr
  rw [diagonal_only a g r i (fun j hj hk => h j hj (by omega))]

#print axioms shifted_factorial
#print axioms diagonal_action
#print axioms zero_window
#print axioms diagonal_only
#print axioms polynomial_diagonal_only
end QRacahBoundary72
