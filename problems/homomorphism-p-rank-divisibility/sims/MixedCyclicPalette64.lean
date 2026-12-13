import Std

/-! Arithmetic of independently choosing power-only and affine cyclic
values while subsequent heights see only a p-unit prefix. -/
namespace MixedCyclicPalette64

/-- Multiplication by an affine unit preserves the entire affine
coset. This exact identity constructs a desired affine cyclic value
without ever inverting a nonunit target. -/
theorem affine_unit_choice (d M P u v w k : Int)
    (hP : P = 1+d*u) (hinv : P*w = 1+M*k) :
    P*(1+d*(w*(v-u))) - (1+d*v) = M*(d*k*(v-u)) := by
  have h : P*(d*(w*(v-u))) = d*(P*w)*(v-u) := by ac_rfl
  calc
    P*(1+d*(w*(v-u))) - (1+d*v) = P+P*(d*(w*(v-u)))-(1+d*v) := by grind
    _ = P+d*(P*w)*(v-u)-(1+d*v) := by rw [h]
    _ = M*(d*k*(v-u)) := by rw [hinv,hP]; grind

/-- Adding a multiple of M to a pulse multiplicity does not change
its cyclic residue, even with an arbitrary prefix. -/
theorem affine_shift (d M P a b k : Int) :
    P*(1+d*(a+b+M*k)) - P*(1+d*(a+b)) = M*(P*d*k) := by
  grind

/-- The state consists only of the exponent of the p-unit prefix.
Even if an affine output is zero or nonunit, the future prefix
remains a p-power. -/
def prefixPower (p : Nat) (counts : List Nat) : Nat :=
  p ^ counts.foldl (· + ·) 0

theorem foldl_add_start (xs : List Nat) (a : Nat) :
    xs.foldl (·+·) a = a + xs.foldl (·+·) 0 := by
  induction xs generalizing a with
  | nil => simp
  | cons x xs ih =>
    simp only [List.foldl_cons]
    rw [ih (a+x),ih (0+x)]
    omega

theorem prefix_cons (p d : Nat) (counts : List Nat) :
    prefixPower p (d::counts) = p^d * prefixPower p counts := by
  simp only [prefixPower,List.foldl_cons,Nat.zero_add,foldl_add_start counts d,Nat.pow_add]

/-- A triangular list of cyclic requirements can be assembled from
locally available choices. The chosen value never enters the state;
only the chosen number of future-free coordinates does. -/
def validPlan {A V : Type} (out : Nat → A → V → Nat → Prop)
    (advance : Nat → A → Nat → Nat) : Nat → List (A × V) → List Nat → Prop
  | _, [], [] => True
  | n, (a,v)::rs, b::bs => 0<b ∧ out n a v b ∧ validPlan out advance (advance n a b) rs bs
  | _, _, _ => False

theorem triangular_plan {A V : Type} (out : Nat → A → V → Nat → Prop)
    (advance : Nat → A → Nat → Nat) (allowed : A → V → Prop)
    (localChoice : ∀ n a v, allowed a v → ∃ b, 0<b ∧ out n a v b)
    (reqs : List (A × V)) (n : Nat)
    (h : ∀ av ∈ reqs, allowed av.1 av.2) :
    ∃ bs, validPlan out advance n reqs bs := by
  induction reqs generalizing n with
  | nil => exact ⟨[],trivial⟩
  | cons av rs ih =>
    rcases av with ⟨a,v⟩
    obtain ⟨b,hb,hout⟩ := localChoice n a v (h (a,v) (by simp))
    have ht : ∀ av ∈ rs, allowed av.1 av.2 := by
      intro av hav
      exact h av (List.mem_cons_of_mem _ hav)
    obtain ⟨bs,hbs⟩ := ih (advance n a b) ht
    exact ⟨b::bs,hb,hout,hbs⟩

end MixedCyclicPalette64

#print axioms MixedCyclicPalette64.affine_unit_choice
#print axioms MixedCyclicPalette64.affine_shift
#print axioms MixedCyclicPalette64.foldl_add_start
#print axioms MixedCyclicPalette64.prefix_cons
#print axioms MixedCyclicPalette64.triangular_plan
