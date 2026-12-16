import Std

namespace FamilyNormalForms39

abbrev Vec (d : Nat) := Fin d → Nat

def add {d : Nat} (a b : Vec d) : Vec d := fun i => a i + b i
def sub {d : Nat} (a b : Vec d) : Vec d := fun i => a i - b i
def supV {d : Nat} (a b : Vec d) : Vec d := fun i => max (a i) (b i)
def leV {d : Nat} (a b : Vec d) : Prop := ∀ i, a i ≤ b i

/-- Common diagonal removals preserve availability of two competing choices. -/
theorem common_available {d : Nat} (v a b c : Vec d)
    (hc : leV (add (supV a b) c) v) :
    leV a (sub v c) ∧ leV b (sub v c) := by
  constructor <;> intro i <;> specialize hc i <;>
    simp [add, sub, supV] at hc ⊢ <;> omega

/-- The competing-choice square: either first removal, followed by a
    common residual reduction, has the same actual vertex. -/
theorem competing_square {d : Nat} (v a b r : Vec d)
    (_hr : leV (add (supV a b) r) v) :
    sub (sub v a) r = sub (sub v r) a ∧
    sub (sub v b) r = sub (sub v r) b := by
  constructor <;> funext i <;> specialize _hr i <;>
    simp [add, sub, supV] at _hr ⊢ <;> omega

/-- Every residual identity generator has bounded actual total mass. -/
theorem sum_bound (xs : List Nat) (M : Nat) (h : ∀ x ∈ xs, x < M) :
    xs.sum ≤ xs.length * (M-1) := by
  induction xs with
  | nil => simp
  | cons a as ih =>
    have ha := h a (by simp)
    have hs := ih (fun x hx => h x (by simp [hx]))
    simp only [List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
    omega

theorem identity_mass_bound (xs : List Nat) (M N0 muN muX N : Nat)
    (hmuN : muN ≤ 2*M) (hmuX : muX ≤ 2*M)
    (hN : N=muX+xs.sum)
    (h : N=N0+muN ∨ ∀ x ∈ xs, x<M) :
    N ≤ 2*M+max N0 (xs.length*(M-1)) := by
  rcases h with h | h
  · omega
  · have hs := sum_bound xs M h
    omega

/-- Two integer intervals add to the entire interval of endpoint sums. -/
theorem interval_sum (a b c d n : Nat) (hab : a ≤ b) (hcd : c ≤ d) :
    (∃ x y : Nat, a ≤ x ∧ x ≤ b ∧ c ≤ y ∧ y ≤ d ∧ x+y=n) ↔
    a+c ≤ n ∧ n ≤ b+d := by
  constructor
  · rintro ⟨x,y,hax,hxb,hcy,hyd,hxy⟩
    omega
  · rintro ⟨hlo,hhi⟩
    refine ⟨min b (n-c), n-min b (n-c), ?_, ?_, ?_, ?_, ?_⟩ <;> omega

/-- A bounded interval plus an unbounded interval has no holes. -/
theorem unbounded_interval_sum (a b c n : Nat) (hab : a ≤ b) :
    (∃ x y : Nat, a ≤ x ∧ x ≤ b ∧ c ≤ y ∧ x+y=n) ↔ a+c ≤ n := by
  constructor
  · rintro ⟨x,y,hax,hxb,hcy,hxy⟩; omega
  · intro hn
    exact ⟨a,n-a,by omega,hab,by omega,by omega⟩

/-- Exact first-coordinate split for removing an orthant from a box. -/
theorem first_split (a b x y : Nat) :
    ¬ (a ≤ x ∧ b ≤ y) ↔ x < a ∨ (a ≤ x ∧ y < b) := by omega

/-- A finite interval and an upper ray are constant under clipping once
    the cutoff passes all finite endpoints and lower thresholds. -/
theorem finite_clip (a b T n : Nat) (ha : a ≤ T) (hb : b<T) :
    (a ≤ n ∧ n ≤ b) ↔ (a ≤ min n T ∧ min n T ≤ b) := by omega

theorem ray_clip (a T n : Nat) (ha : a ≤ T) : a ≤ n ↔ a ≤ min n T := by omega

#print axioms common_available
#print axioms competing_square
#print axioms sum_bound
#print axioms identity_mass_bound
#print axioms interval_sum
#print axioms unbounded_interval_sum
#print axioms first_split
#print axioms finite_clip
#print axioms ray_clip
end FamilyNormalForms39
