import Std

namespace HSPReview
abbrev F := Fin 5
abbrev V (n : Nat) := Fin n → F

private theorem addAssoc : ∀ a b c : F, (a+b)+c=a+(b+c) := by decide
private theorem addComm : ∀ a b : F, a+b=b+a := by decide
private theorem leftDist : ∀ a b c : F, a*(b+c)=a*b+a*c := by decide
private theorem rightDist : ∀ a b c : F, (a+b)*c=a*c+b*c := by decide
private theorem rearrange : ∀ a b c d : F, (a+b)+(c+d)=(a+c)+(b+d) := by decide

def sumF : (n : Nat) → V n → F
  | 0, _ => 0
  | n+1, f => f 0 + sumF n (fun i => f i.succ)

@[simp] theorem sumF_zero (n : Nat) : sumF n (fun _ => 0) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [sumF, ih]

theorem sumF_add (n : Nat) (f g : V n) :
    sumF n (fun i => f i + g i) = sumF n f + sumF n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sumF, ih]
    exact rearrange _ _ _ _

theorem sumF_lmul (n : Nat) (a : F) (f : V n) :
    sumF n (fun i => a * f i) = a * sumF n f := by
  induction n with
  | zero => simp [sumF, Fin.mul_zero]
  | succ n ih => simp [sumF, ih, leftDist]

theorem sumF_rmul (n : Nat) (a : F) (f : V n) :
    sumF n (fun i => f i * a) = sumF n f * a := by
  induction n with
  | zero => simp [sumF, Fin.zero_mul]
  | succ n ih => simp [sumF, ih, rightDist]

theorem sumF_swap (n m : Nat) (f : Fin n → Fin m → F) :
    sumF n (fun i => sumF m (f i)) = sumF m (fun j => sumF n (fun i => f i j)) := by
  induction n with
  | zero => simp [sumF]
  | succ n ih =>
    change sumF m (f 0) + sumF n (fun i => sumF m (f i.succ)) = _
    rw [ih]
    symm
    exact sumF_add m _ _

def delta {n : Nat} (i j : Fin n) : F := if i=j then 1 else 0

theorem sumF_delta (n : Nat) (f : V n) (i : Fin n) :
    sumF n (fun j => delta i j * f j) = f i := by
  induction n with
  | zero => exact Fin.elim0 i
  | succ n ih =>
    refine Fin.cases ?_ (fun k => ?_) i
    · simp [sumF, delta, Ne.symm (Fin.succ_ne_zero _), Fin.one_mul, Fin.zero_mul, Fin.add_zero]
    · simp [sumF, delta, Fin.succ_ne_zero, Fin.succ_inj, Fin.zero_mul, Fin.zero_add]
      exact ih (fun j => f j.succ) k

def lin {m n : Nat} (M : Fin m → Fin n → F) (v : V n) : V m :=
  fun i => sumF n (fun j => M i j * v j)

def leftInverse {m n : Nat} (L : Fin n → Fin m → F) (M : Fin m → Fin n → F) : Prop :=
  ∀ i j, sumF m (fun k => L i k * M k j) = delta i j

theorem left_inverse_action {m n : Nat} (L : Fin n → Fin m → F) (M : Fin m → Fin n → F)
    (h : leftInverse L M) (v : V n) : lin L (lin M v) = v := by
  funext i
  change sumF m (fun k => L i k * sumF n (fun j => M k j * v j)) = v i
  calc
    _ = sumF m (fun k => sumF n (fun j => (L i k * M k j) * v j)) := by
      congr 1
      funext k
      rw [← sumF_lmul]
      congr 1
      funext j
      rw [Fin.mul_assoc]
    _ = sumF n (fun j => sumF m (fun k => (L i k * M k j) * v j)) := sumF_swap _ _ _
    _ = sumF n (fun j => delta i j * v j) := by
      congr 1
      funext j
      rw [sumF_rmul, h]
    _ = v i := sumF_delta _ _ _

theorem injection_of_leftInverse {m n : Nat} (L : Fin n → Fin m → F) (M : Fin m → Fin n → F)
    (h : leftInverse L M) : Function.Injective (lin M) := by
  intro v w e
  have e' := congrArg (lin L) e
  simpa only [left_inverse_action L M h] using e'

-- A concrete coordinate selection for two genuinely different polynomial algebras.
def basis : Fin 18 → Nat × Nat := fun i =>
  #[(0,1),(1,0),(0,2),(1,1),(2,0),(0,3),(1,2),(2,1),(3,0),(0,4),(1,3),(2,2),(3,1),(4,0),(1,4),(2,3),(3,2),(4,1)].getD i.val (0,0)

def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => choose n k + choose n (k+1)

-- Row (d,v,t,false): coefficient of x^(d-v) y^v in X=x,Y=t*x+y.
-- Row (d,v,t,true): X=t*x+y,Y=x.
def entry (row : Nat × Nat × Nat × Bool) (ex : Nat × Nat) : F :=
  let (d,v,t,sw) := row
  let (i,j) := ex
  let b := if sw then i else j
  if i+j=d && v≤b then Fin.ofNat 5 (choose b v * t^(b-v)) else 0

def matrix (rows : Fin 18 → Nat × Nat × Nat × Bool) : Fin 18 → Fin 18 → F :=
  fun k j => entry (rows k) (basis j)
def rowsD : Fin 18 → Nat × Nat × Nat × Bool := fun k =>
  #[(1, 0, 0, false), (1, 0, 1, false), (2, 0, 0, false), (2, 0, 1, false), (2, 0, 2, false), (3, 0, 0, false), (3, 0, 1, false), (3, 0, 2, false), (3, 0, 3, false), (4, 0, 0, false), (4, 0, 1, false), (4, 0, 2, false), (4, 0, 3, false), (4, 0, 4, false), (5, 1, 0, false), (5, 1, 1, false), (5, 1, 2, false), (5, 1, 3, false)].getD k.val (0,0,0,false)
def invD : Fin 18 → Fin 18 → F := fun i j =>
  let a : Array (Array Nat) := #[#[4, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    #[1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    #[0, 0, 3, 4, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    #[0, 0, 1, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    #[0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    #[0, 0, 0, 0, 0, 4, 3, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    #[0, 0, 0, 0, 0, 1, 0, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    #[0, 0, 0, 0, 0, 4, 3, 1, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    #[0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    #[0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 4, 4, 4, 4, 0, 0, 0, 0],
    #[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 3, 2, 1, 0, 0, 0, 0],
    #[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 1, 4, 0, 0, 0, 0],
    #[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 2, 3, 1, 0, 0, 0, 0],
    #[0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0],
    #[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4],
    #[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 4, 4],
    #[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 4, 3, 1],
    #[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0]]
  Fin.ofNat 5 ((a.getD i.val #[]).getD j.val 0)
def rowsC : Fin 18 → Nat × Nat × Nat × Bool := fun k =>
  #[(1, 0, 0, false), (1, 0, 1, false), (2, 0, 0, false), (2, 0, 1, false), (2, 0, 2, false), (3, 0, 0, false), (3, 0, 1, false), (3, 0, 2, false), (3, 0, 3, false), (4, 1, 0, false), (4, 1, 1, false), (4, 1, 2, false), (4, 1, 3, false), (4, 1, 1, true), (5, 2, 0, false), (5, 2, 1, false), (5, 2, 2, false), (5, 2, 1, true)].getD k.val (0,0,0,false)
def invC : Fin 18 → Fin 18 → F := fun i j =>
  let a : Array (Array Nat) := #[#[4, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    #[1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    #[0, 0, 3, 4, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    #[0, 0, 1, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    #[0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    #[0, 0, 0, 0, 0, 4, 3, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    #[0, 0, 0, 0, 0, 1, 0, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    #[0, 0, 0, 0, 0, 4, 3, 1, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    #[0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    #[0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 0, 0, 0, 0, 0],
    #[0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 4, 4, 0, 0, 0, 0, 0],
    #[0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 4, 3, 1, 0, 0, 0, 0, 0],
    #[0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0],
    #[0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 3, 0, 1, 4, 0, 0, 0, 0],
    #[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 4, 3, 0],
    #[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 4, 4, 0],
    #[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0],
    #[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1]]
  Fin.ofNat 5 ((a.getD i.val #[]).getD j.val 0)

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem invD_ok : leftInverse invD (matrix rowsD) := by unfold leftInverse; decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem invC_ok : leftInverse invC (matrix rowsC) := by unfold leftInverse; decide

theorem D_injective : Function.Injective (lin (matrix rowsD)) :=
  injection_of_leftInverse invD _ invD_ok

theorem C_injective : Function.Injective (lin (matrix rowsC)) :=
  injection_of_leftInverse invC _ invC_ok

-- All selected output coordinates really occur in the respective augmentation ideal.
theorem rowsD_valid : ∀ i : Fin 18,
    let (d,v,_,_) := rowsD i
    0 < d ∧ v ≤ 1 ∧ v ≤ d ∧ d-v ≤ 4 := by decide

theorem rowsC_valid : ∀ i : Fin 18,
    let (d,v,_,_) := rowsC i
    0 < d ∧ v ≤ 2 ∧ v ≤ d ∧ d-v ≤ 3 := by decide

theorem basis_exact : ∀ a b : Fin 5,
    (0 < a.val+b.val ∧ a.val+b.val ≤ 5) ↔ ∃ i : Fin 18, basis i=(a.val,b.val) := by decide

#print axioms D_injective
#print axioms C_injective
#print axioms rowsD_valid
#print axioms rowsC_valid
#print axioms basis_exact
end HSPReview
