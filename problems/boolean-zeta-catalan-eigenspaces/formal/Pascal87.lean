import Transfer87

namespace OddCatalan87.Pascal
open Transfer

-- Pascal's recurrence, including the zero-outside-triangle convention.
def choose : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, j+1 => choose n (j+1) + choose n j

theorem choose_zero (n : Nat) : choose n 0=1 := by cases n <;> rfl
theorem choose_above (n j : Nat) (h : n<j) : choose n j=0 := by
  induction n generalizing j with
  | zero => cases j with | zero => omega | succ j => rfl
  | succ n ih =>
    cases j with
    | zero => omega
    | succ j => simp [choose,ih (j+1) (by omega),ih j (by omega)]

-- The coefficient of x^j in (1+x)^i is exactly the Pascal entry.
def sum : Nat → (Nat → Rat) → Rat
  | 0,_ => 0
  | n+1,f => sum n f+f n

theorem sum_congr (n : Nat) (f g : Nat→Rat) (h : ∀ i, i<n → f i=g i) : sum n f=sum n g := by
  induction n with
  | zero => rfl
  | succ n ih => rw [sum,sum,ih (by intro i hi; exact h i (by omega)),h n (by omega)]

theorem sum_add (n : Nat) (f g : Nat→Rat) : sum n (fun i => f i+g i)=sum n f+sum n g := by
  induction n with
  | zero => simp [sum] <;> grind
  | succ n ih => simp only [sum,ih]; grind

theorem sum_head (n : Nat) (f : Nat→Rat) : sum (n+1) f=f 0+sum n (fun i => f (i+1)) := by
  induction n with
  | zero => simp [sum] <;> grind
  | succ n ih => rw [sum,ih,sum]; grind

theorem sum_reverse (n : Nat) (f : Nat→Rat) : sum (n+1) (fun i => f (n-i))=sum (n+1) f := by
  induction n generalizing f with
  | zero => simp [sum]
  | succ n ih =>
    rw [sum]
    have he : sum (n+1) (fun i => f (n+1-i)) = sum (n+1) (fun i => f ((n-i)+1)) := by
      apply sum_congr
      intro i hi
      congr 1 <;> omega
    rw [he,ih (fun i => f (i+1)),sum_head (n+1) f]
    simp only [Nat.sub_self]
    grind

theorem U_pascal (m j : Nat) (p : C Rat) : U m p j=sum (m+1) (fun i => (choose i j:Rat)*p i) := by
  induction m generalizing p j with
  | zero =>
    cases j with
    | zero => simp [U,cst,sum,choose] <;> grind
    | succ j => simp [U,cst,sum,choose] <;> grind
  | succ m ih =>
    cases j with
    | zero =>
      simp only [U,add,cst,ite_true,sh,ih,choose_zero,Rat.add_zero,tail]
      change p 0 + sum (m+1) (fun i => (1:Rat)*p (i+1)) = sum (m+1+1) (fun i => (1:Rat)*p i)
      simp only [Rat.one_mul]
      exact (sum_head (m+1) p).symm
    | succ j =>
      simp only [U,add,cst,Nat.succ_ne_zero,ite_false,sh,ih,tail,Rat.zero_add]
      rw [sum_head (m+1) (fun i => (choose i (j+1):Rat)*p i)]
      simp only [choose,Rat.natCast_add,Rat.add_mul,sum_add]
      change _ = (0:Rat)*p 0 + _
      simp [Rat.zero_mul,Rat.zero_add]

theorem sum_zero (n : Nat) : sum n (fun _ => 0) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [sum,ih]; grind

theorem U_bound (m : Nat) (p : C Rat) : Bound m (U m p) := by
  intro j hj
  rw [U_pascal]
  calc
    _ = sum (m+1) (fun _ => 0) := by
      apply sum_congr
      intro i hi
      simp [choose_above i j (by omega)]
    _ = 0 := sum_zero _

theorem L_pascal (m j : Nat) (p : C Rat) (hj : j≤m) :
    L m p j=sum (m+1) (fun i => (choose (m-i) (m-j):Rat)*p i) := by
  unfold L J
  rw [ite_eq_left hj,U_pascal]
  symm
  rw [← sum_reverse m (fun i => (choose (m-i) (m-j):Rat)*p i)]
  apply sum_congr
  intro i hi
  have him : i≤m := by omega
  rw [show m-(m-i)=i by omega,ite_eq_left him]

-- Literal matrix rows: upper/lower unipotent shear on Sym^m, with binomial
-- entries. All rational vectors are extended by zero above degree m.
def entry (m j i : Nat) : Rat := (choose i j:Rat)+(choose (m-i) (m-j):Rat)
def MatrixEig (m : Nat) (p : C Rat) : Prop :=
  ∀ j, j≤m → sum (m+1) (fun i => entry m j i*p i)=3*p j
def MatrixRev (m : Nat) (e : Rat) (p : C Rat) : Prop := ∀ j, j≤m → p (m-j)=e*p j

theorem literal_eig_iff (m : Nat) (p : C Rat) (hp : Bound m p) : MatrixEig m p ↔ Eig m p := by
  constructor
  · intro h
    funext j
    by_cases hj : j≤m
    · have h' := h j hj
      simp only [entry,Rat.add_mul,sum_add] at h'
      simpa only [add,smul,U_pascal m j p,L_pascal m j p hj] using h'
    · have hu := U_bound m p j (by omega)
      simp [add,smul,L,J,hj,hu,hp j (by omega)] <;> grind
  · intro h j hj
    have h' := congrFun h j
    simp only [add,smul,U_pascal m j p,L_pascal m j p hj] at h'
    simpa only [entry,Rat.add_mul,sum_add] using h'

theorem literal_rev_iff (m : Nat) (p : C Rat) (hp : Bound m p) (e : Rat) : MatrixRev m e p ↔ Rev m e p := by
  constructor
  · intro h
    funext j
    by_cases hj : j≤m
    · simpa only [J,ite_eq_left hj,smul] using h j hj
    · simp [J,smul,hj,hp j (by omega)]
  · intro h j hj
    have h' := congrFun h j
    simpa only [J,ite_eq_left hj,smul] using h'

-- The literal rational Pascal-matrix exclusion, with no imported spectral
-- assumptions and no finite cutoff on the degree.
theorem literal_matrix_exclusion (m : Nat) (p : C Rat) (hp : Bound m p) (he : MatrixEig m p)
    (hr : (m%4=3 ∧ MatrixRev m 1 p) ∨ (m%4=1 ∧ MatrixRev m (-1) p)) : p=z := by
  apply rational_exclusion m p hp ((literal_eig_iff m p hp).mp he)
  rcases hr with ⟨hm,hj⟩ | ⟨hm,hj⟩
  · exact Or.inl ⟨hm,(literal_rev_iff m p hp 1).mp hj⟩
  · exact Or.inr ⟨hm,(literal_rev_iff m p hp (-1)).mp hj⟩

#print axioms U_pascal
#print axioms L_pascal
#print axioms literal_eig_iff
#print axioms literal_matrix_exclusion
end OddCatalan87.Pascal
