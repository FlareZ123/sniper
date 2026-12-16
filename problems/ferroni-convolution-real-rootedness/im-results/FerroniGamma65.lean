import Std

/-! Independent exact source-to-prior gamma bridge for Ferroni MO 457138.
    Poincare index n+1 is stored as A n. All rational parameters and rows. -/
namespace FerroniGamma65

def choose : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, j+1 => choose n j + choose n (j+1)

theorem choose_zero (n : Nat) : choose n 0 = 1 := by cases n <;> rfl

theorem choose_above (n j : Nat) (h : n < j) : choose n j = 0 := by
  induction n generalizing j with
  | zero => cases j <;> simp [choose] at *
  | succ n ih =>
    cases j with
    | zero => omega
    | succ j => simp [choose,ih j (by omega),ih (j+1) (by omega)]

theorem choose_top (n : Nat) : choose n n = 1 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [choose,ih,choose_above n (n+1) (by omega)]

theorem choose_sym (n j : Nat) (h : j ≤ n) : choose n j = choose n (n-j) := by
  induction n generalizing j with
  | zero =>
    have he : j = 0 := by omega
    subst j
    rfl
  | succ n ih =>
    by_cases hj : j=0
    · subst j; rw [choose_zero, Nat.sub_zero,choose_top]
    by_cases ht : j=n+1
    · subst j; rw [choose_top,Nat.sub_self,choose_zero]
    obtain ⟨k,rfl⟩ : ∃ k, j=k+1 := ⟨j-1, by omega⟩
    have he : n+1-(k+1) = (n-k-1)+1 := by omega
    rw [he,choose,choose]
    rw [ih k (by omega),ih (k+1) (by omega)]
    have h1 : n-(k+1)=n-k-1 := by omega
    have h2 : n-k=(n-k-1)+1 := by omega
    rw [h1,h2]
    exact Nat.add_comm _ _

def sumN : Nat → (Nat → Rat) → Rat
  | 0, _ => 0
  | n+1, f => sumN n f + f n

theorem sumN_congr (n : Nat) (f g : Nat → Rat) (h : ∀ j, j<n → f j=g j) :
    sumN n f = sumN n g := by
  induction n with
  | zero => rfl
  | succ n ih => rw [sumN,sumN,ih (fun j hj => h j (by omega)),h n (by omega)]

theorem sumN_add (n : Nat) (f g : Nat → Rat) :
    sumN n (fun j => f j+g j) = sumN n f+sumN n g := by
  induction n with
  | zero => simp [sumN,Rat.add_zero]
  | succ n ih => simp only [sumN,ih]; grind

theorem sumN_mul (n : Nat) (a : Rat) (f : Nat → Rat) :
    sumN n (fun j => a*f j) = a*sumN n f := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp only [sumN,ih]; grind

theorem sumN_shift (n : Nat) (f : Nat → Rat) :
    sumN (n+1) f = f 0+sumN n (fun j => f (j+1)) := by
  induction n with
  | zero => simp [sumN,Rat.add_zero,Rat.zero_add]
  | succ n ih => rw [sumN,ih,sumN,Rat.add_assoc]

theorem sumN_reverse (n : Nat) (f : Nat → Rat) :
    sumN (n+1) f = sumN (n+1) (fun j => f (n-j)) := by
  induction n generalizing f with
  | zero => simp [sumN]
  | succ n ih =>
    have hh : sumN (n+1) (fun j => f (n-j)) = sumN (n+1) (fun j => f (n+1-(j+1))) := by
      apply sumN_congr; intro j _; congr 1; omega
    calc
      sumN (n+1+1) f = sumN (n+1) f + f (n+1) := rfl
      _ = f (n+1) + sumN (n+1) (fun j => f (n-j)) := by rw [ih f,Rat.add_comm]
      _ = f (n+1-0) + sumN (n+1) (fun j => f (n+1-(j+1))) := by rw [hh,Nat.sub_zero]
      _ = sumN (n+1+1) (fun j => f (n+1-j)) := (sumN_shift (n+1) (fun j => f (n+1-j))).symm

/-- The literal original recurrence uses all j from 2 through n-2. -/
def sourceSum (n : Nat) (p : Nat → Rat) : Rat :=
  sumN (n+1) (fun j => if 2 ≤ j ∧ j+2 ≤ n then
    (choose n j : Rat)*p j*p (n-j) else 0)

/-- Keel-Manin-Getzler recurrence (Berczi-Kiem eq. (3)) after A n = P_(n+1). -/
def keelSum (n : Nat) (A : Nat → Rat) : Rat :=
  sumN (n+1) (fun j => if 2 ≤ j ∧ j+2 ≤ n then
    (choose (n-1) j : Rat)*A j*A (n-j) else 0)

/-- Explicit symmetry of the sum: Pascal coefficients combine in pairs. -/
theorem symmetrized_keel (n : Nat) (A : Nat → Rat) (hn : 3 ≤ n) :
    sourceSum n A = keelSum n A + keelSum n A := by
  let f : Nat → Rat := fun j => if 2 ≤ j ∧ j+2 ≤ n then
    (choose (n-1) j : Rat)*A j*A (n-j) else 0
  have hr : sumN (n+1) f = sumN (n+1) (fun j => f (n-j)) := sumN_reverse n f
  change sourceSum n A = sumN (n+1) f + sumN (n+1) f
  have hh : sumN (n+1) f + sumN (n+1) f = sumN (n+1) (fun j => f j+f (n-j)) := by
    rw [sumN_add, ←hr]
  rw [hh]
  unfold sourceSum
  apply sumN_congr
  intro j hj
  by_cases h : 2 ≤ j ∧ j+2 ≤ n
  · have hh : 2 ≤ n-j ∧ n-j+2 ≤ n := by omega
    have h1 : n-(n-j)=j := by omega
    have h2 : n-1-(n-j)=j-1 := by omega
    have he : choose n j = choose (n-1) (j-1) + choose (n-1) j := by
      obtain ⟨k,hn'⟩ : ∃ k, n=k+1 := ⟨n-1,by omega⟩
      obtain ⟨l,hj'⟩ : ∃ l, j=l+1 := ⟨j-1,by omega⟩
      subst n; subst j; simp [choose]
    dsimp [f]
    simp only [h,hh,h1,he,Rat.natCast_add]
    rw [choose_sym (n-1) (n-j) (by omega),h2]
    grind
  · have hh : ¬(2 ≤ n-j ∧ n-j+2 ≤ n) := by omega
    simp [f,h,hh,Rat.add_zero]

/-- The homogeneous factor (1+x)^(n-2) exactly distributes over every
    source convolution term. No division at the exceptional x=-1. -/
theorem scaled_source (c t x : Rat) (p : Nat → Rat) (n : Nat)
    (hn : 3 ≤ n) (hx : t*c^2=x) :
    c^(n-2)*(t/2)*sourceSum n p =
      (x/2)*sourceSum n (fun j => c^(j-2)*p j) := by
  unfold sourceSum
  rw [← sumN_mul,← sumN_mul]
  apply sumN_congr
  intro j hj
  by_cases h : 2≤j ∧ j+2≤n
  · simp only [h]
    have he : n-2 = (j-2)+(n-j-2)+2 := by omega
    rw [he,Lean.Grind.Semiring.pow_add,Lean.Grind.Semiring.pow_add]
    grind
  · simp [h]

def Source (t : Rat) (p : Nat → Rat) : Prop :=
  p 2=1 ∧ ∀ n, 3≤n → p n = p (n-1)+(t/2)*sourceSum n p

def Keel (x : Rat) (A : Nat → Rat) : Prop :=
  A 2=1 ∧ ∀ n, 3≤n → A n = (1+x)*A (n-1)+x*keelSum n A

/-- All-index, all-rational-parameter correspondence, with exact source
    recurrence on both sides. h makes t=x/(1+x)^2 away from x=-1. -/
theorem gamma_transform (x t : Rat) (p : Nat → Rat) (hp : Source t p)
    (h : t*(1+x)^2=x) : Keel x (fun n => (1+x)^(n-2)*p n) := by
  constructor
  · simp [hp.1]
  · intro n hn
    have he : n-2 = (n-1-2)+1 := by omega
    have hscale := scaled_source (1+x) t x p n hn h
    have hsym := symmetrized_keel n (fun j => (1+x)^(j-2)*p j) hn
    dsimp
    calc
      (1+x)^(n-2)*p n = (1+x)^(n-2)*p (n-1)+(1+x)^(n-2)*(t/2)*sourceSum n p := by
        rw [hp.2 n hn]; grind
      _ = (1+x)*((1+x)^(n-1-2)*p (n-1))+x*keelSum n (fun j => (1+x)^(j-2)*p j) := by
        rw [hscale,hsym]
        have hpw : (1+x)^(n-2)=(1+x)^(n-1-2)*(1+x) := by
          rw [he, Lean.Grind.Semiring.pow_succ]
        rw [hpw]
        grind

/-- Both sequences are uniquely determined for n>=2. -/
theorem keel_unique (x : Rat) (A B : Nat → Rat) (ha : Keel x A) (hb : Keel x B)
    (n : Nat) (hn : 2≤n) : A n=B n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : n=2
    · subst n; rw [ha.1,hb.1]
    have h3 : 3≤n := by omega
    rw [ha.2 n h3,hb.2 n h3,ih (n-1) (by omega) (by omega)]
    congr 2
    unfold keelSum
    apply sumN_congr
    intro j hj
    by_cases h : 2≤j ∧ j+2≤n
    · simp only [h]
      rw [ih j (by omega) (by omega), ih (n-j) (by omega) (by omega)]
    · simp [h]

theorem gamma_exact (x t : Rat) (p A : Nat → Rat) (hp : Source t p) (ha : Keel x A)
    (h : t*(1+x)^2=x) (n : Nat) (hn : 2≤n) :
    A n=(1+x)^(n-2)*p n := keel_unique x A _ ha (gamma_transform x t p hp h) n hn

#print axioms choose_sym
#print axioms sumN_reverse
#print axioms symmetrized_keel
#print axioms scaled_source
#print axioms gamma_transform
#print axioms keel_unique
#print axioms gamma_exact
end FerroniGamma65
