import Std
open Lean.Grind
namespace P6Prior57
set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option linter.unusedSimpArgs false
abbrev F := Fin 5
abbrev V (n : Nat) := Fin n → F

def sm : (n : Nat) → V n → F
  | 0, _ => 0
  | n+1, f => f 0 + sm n (fun i => f i.succ)

@[simp] theorem sm_zero (n : Nat) : sm n (fun _ => 0) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [sm, ih, Fin.add_zero]

theorem sm_add (n : Nat) (f g : V n) :
    sm n (fun i => f i + g i) = sm n f + sm n g := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sm, ih]; grind

theorem sm_lmul (n : Nat) (a : F) (f : V n) :
    sm n (fun i => a*f i) = a*sm n f := by
  induction n with
  | zero => simp [sm, Fin.mul_zero]
  | succ n ih => simp only [sm, ih]; grind

theorem sm_rmul (n : Nat) (a : F) (f : V n) :
    sm n (fun i => f i*a) = sm n f*a := by
  induction n with
  | zero => simp [sm, Fin.zero_mul]
  | succ n ih => simp only [sm, ih]; grind

theorem sm_swap (n m : Nat) (f : Fin n → Fin m → F) :
    sm n (fun i => sm m (f i)) = sm m (fun j => sm n (fun i => f i j)) := by
  induction n with
  | zero => simp [sm]
  | succ n ih =>
    change sm m (f 0) + sm n (fun i => sm m (f i.succ)) = _
    rw [ih]
    symm; exact sm_add m _ _

def delta {n : Nat} (i j : Fin n) : F := if i=j then 1 else 0

theorem sm_delta (n : Nat) (f : V n) (i : Fin n) :
    sm n (fun j => delta i j*f j) = f i := by
  induction n with
  | zero => exact Fin.elim0 i
  | succ n ih =>
    refine Fin.cases ?_ (fun k => ?_) i
    · simp [sm,delta,Ne.symm (Fin.succ_ne_zero _),Fin.one_mul,Fin.zero_mul,Fin.add_zero]

    · simp [sm,delta,Fin.succ_ne_zero,Fin.succ_inj,Fin.zero_mul,Fin.zero_add]
      exact ih (fun j => f j.succ) k

def lin {m n : Nat} (M : Fin m → Fin n → F) (v : V n) : V m :=
  fun i => sm n (fun j => M i j*v j)
def LeftInv {m n : Nat} (L : Fin n → Fin m → F) (M : Fin m → Fin n → F) : Prop :=
  ∀ i j, sm m (fun k => L i k*M k j)=delta i j

theorem left_inverse_action {m n : Nat} (L : Fin n → Fin m → F) (M : Fin m → Fin n → F)
    (h : LeftInv L M) (v : V n) : lin L (lin M v)=v := by
  funext i
  change sm m (fun k => L i k*sm n (fun j => M k j*v j)) = v i
  calc
    _ = sm m (fun k => sm n (fun j => (L i k*M k j)*v j)) := by
      congr 1; funext k
      rw [← sm_lmul]
      congr 1; funext j; grind
    _ = sm n (fun j => sm m (fun k => (L i k*M k j)*v j)) := sm_swap _ _ _
    _ = sm n (fun j => delta i j*v j) := by
      congr 1; funext j; rw [sm_rmul,h]
    _ = v i := sm_delta _ _ _

theorem injection_of_leftInverse {m n : Nat} (L : Fin n → Fin m → F) (M : Fin m → Fin n → F)
    (h : LeftInv L M) : Function.Injective (lin M) := by
  intro v w e
  simpa only [left_inverse_action L M h] using congrArg (lin L) e

-- The actual old construction's top functional: pure fifth powers and
-- the three permitted mixed degree-six monomials are identified.
def lam (i j : Nat) : F :=
  if (i=5 && j=0) || (i=0 && j=5) || (i+j=6 && 2≤i && i≤4) then 1 else 0

def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1,k+1 => choose n k+choose n (k+1)

-- coefficient of a^k b^(i+j-k) in (alpha a+beta b)^i (gamma a+delta b)^j.
def substCoeff (ex : Nat × Nat) (su : Nat × Nat × Nat × Nat) (k : Nat) : F :=
  let (i,j) := ex
  let (a,b,c,d) := su
  sm (i+1) (fun r =>
    if r.val≤k && k-r.val≤j then
      Fin.ofNat 5 (choose i r.val * choose j (k-r.val) * a^r.val * b^(i-r.val) * c^(k-r.val) * d^(j-(k-r.val)))
    else 0)

def basis : Array (Nat × Nat) := #[(0, 1), (1, 0), (0, 2), (1, 1), (2, 0), (0, 3), (1, 2), (2, 1), (3, 0), (0, 4), (1, 3), (2, 2), (3, 1), (4, 0), (0, 5), (1, 4), (2, 3), (3, 2), (4, 1), (5, 0), (2, 4), (3, 3), (4, 2)]
def rowsB : Array ((Nat × Nat × Nat × Nat) × (Nat × Nat)) := #[((1, 0, 0, 1), (0, 0)), ((1, 0, 0, 1), (0, 1)), ((1, 0, 0, 1), (1, 0)), ((1, 0, 0, 1), (0, 2)), ((1, 0, 0, 1), (1, 1)), ((1, 0, 0, 1), (2, 0)), ((1, 0, 0, 1), (0, 3)), ((1, 0, 0, 1), (1, 2)), ((1, 0, 0, 1), (2, 1)), ((1, 0, 0, 1), (3, 0)), ((1, 0, 0, 1), (0, 4)), ((1, 0, 0, 1), (1, 3)), ((1, 0, 0, 1), (2, 2)), ((1, 0, 0, 1), (3, 1)), ((1, 0, 0, 1), (4, 0)), ((1, 0, 1, 1), (0, 0)), ((1, 0, 1, 1), (0, 1)), ((1, 0, 1, 1), (1, 0)), ((1, 0, 1, 1), (0, 2)), ((1, 0, 1, 1), (1, 1)), ((1, 0, 2, 1), (0, 0)), ((1, 1, 0, 1), (0, 0)), ((0, 0, 0, 1), (0, 0))]
def rowsDN : Array (Nat × (Nat × Nat × Nat × Nat) × (Nat × Nat)) := #[(0, (1, 0, 0, 1), (0, 1)), (0, (1, 0, 0, 1), (0, 2)), (0, (1, 0, 0, 1), (1, 0)), (0, (1, 0, 0, 1), (1, 1)), (0, (1, 0, 0, 1), (1, 2)), (0, (1, 0, 0, 1), (2, 0)), (0, (1, 0, 0, 1), (2, 1)), (0, (1, 0, 0, 1), (2, 2)), (0, (1, 0, 0, 1), (3, 0)), (0, (1, 0, 0, 1), (3, 1)), (0, (1, 0, 0, 1), (3, 2)), (0, (1, 0, 0, 1), (4, 0)), (0, (1, 0, 0, 1), (4, 1)), (0, (1, 0, 0, 1), (4, 2)), (0, (1, 0, 1, 1), (1, 2)), (0, (1, 0, 1, 1), (2, 2)), (0, (1, 0, 1, 1), (3, 1)), (0, (1, 0, 1, 1), (3, 2)), (0, (1, 0, 1, 1), (4, 1)), (0, (1, 0, 1, 1), (4, 2)), (0, (1, 0, 2, 1), (4, 2)), (1, (1, 0, 0, 0), (5, 0)), (1, (0, 1, 0, 0), (5, 0))]
def pairRows : Array (Nat × Nat) := #[(0, 0), (0, 1), (1, 0), (0, 2), (1, 1), (2, 0), (0, 3), (1, 2), (2, 1), (3, 0), (0, 4), (1, 3), (2, 2), (3, 1), (4, 0), (0, 5)]
def pairCols : Array (Nat × Nat) := #[(0, 0), (0, 1), (1, 0), (0, 2), (1, 1), (2, 0), (0, 3), (1, 2), (2, 1), (3, 0), (0, 4), (1, 3), (2, 2), (3, 1), (4, 0), (0, 5)]
def invB : Array (Array Nat) := #[#[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 4, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0], #[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 4, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0], #[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], #[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 4, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0], #[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0], #[0, 0, 0, 0, 0, 0, 1, 4, 0, 1, 0, 1, 3, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0], #[0, 0, 0, 0, 0, 0, 4, 1, 0, 0, 0, 4, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], #[0, 0, 0, 0, 0, 0, 0, 0, 1, 4, 0, 0, 1, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0], #[0, 0, 0, 0, 0, 0, 1, 0, 4, 1, 0, 1, 3, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0], #[0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 2, 0, 0, 0], #[0, 0, 0, 4, 1, 2, 3, 0, 2, 3, 0, 3, 4, 3, 0, 0, 0, 0, 1, 3, 0, 0, 0], #[0, 0, 0, 4, 4, 4, 1, 0, 4, 1, 0, 1, 3, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0], #[0, 0, 0, 2, 1, 4, 1, 0, 4, 1, 0, 1, 3, 1, 0, 0, 0, 0, 3, 2, 0, 0, 0], #[0, 0, 0, 0, 0, 2, 2, 1, 2, 2, 0, 2, 1, 2, 0, 0, 0, 0, 1, 3, 0, 0, 0], #[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1], #[0, 2, 3, 3, 4, 2, 2, 1, 2, 2, 0, 2, 1, 2, 0, 0, 3, 1, 3, 1, 0, 0, 0], #[0, 0, 3, 1, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 4, 1, 0, 0, 0], #[0, 3, 0, 1, 3, 1, 1, 3, 1, 1, 0, 1, 3, 1, 0, 0, 2, 2, 2, 0, 0, 0, 0], #[0, 3, 2, 1, 4, 4, 4, 2, 4, 4, 0, 4, 2, 4, 0, 0, 3, 1, 1, 2, 0, 0, 0], #[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 1, 1], #[3, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 2, 0, 0, 0, 3, 0, 0], #[3, 4, 4, 3, 2, 1, 1, 3, 1, 1, 0, 1, 3, 1, 0, 2, 4, 3, 0, 2, 0, 0, 3], #[0, 3, 1, 2, 3, 4, 4, 2, 4, 4, 0, 4, 2, 4, 0, 0, 4, 2, 0, 3, 2, 4, 0]]
def invDN : Array (Array Nat) := #[#[1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], #[0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], #[0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], #[0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], #[0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], #[0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0], #[0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], #[0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], #[0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], #[0, 0, 0, 0, 0, 0, 0, 3, 0, 3, 0, 0, 0, 0, 0, 3, 2, 0, 0, 0, 0, 0, 0], #[0, 0, 0, 0, 0, 0, 0, 2, 0, 4, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0], #[0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], #[0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], #[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], #[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1], #[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 3, 0, 0, 0, 0, 3, 2, 0, 0, 0, 0], #[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 4, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0], #[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], #[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], #[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0], #[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 4, 3, 0, 0], #[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 4, 4, 0, 0], #[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0]]
def invPair : Array (Array Nat) := #[#[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1], #[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 4, 1, 0, 0], #[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 4, 0, 1, 0], #[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 0, 0, 0], #[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 4, 1, 0, 0], #[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 4, 0, 0], #[0, 0, 0, 0, 0, 0, 1, 4, 0, 1, 0, 1, 3, 1, 0, 0], #[0, 0, 0, 0, 0, 0, 4, 1, 0, 0, 0, 4, 1, 0, 0, 0], #[0, 0, 0, 0, 0, 0, 0, 0, 1, 4, 0, 0, 1, 4, 0, 0], #[0, 0, 0, 0, 0, 0, 1, 0, 4, 1, 0, 1, 3, 1, 0, 0], #[0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], #[0, 0, 1, 4, 1, 0, 1, 4, 0, 1, 0, 1, 3, 1, 0, 0], #[0, 4, 4, 1, 4, 1, 3, 1, 1, 3, 0, 3, 4, 3, 0, 0], #[0, 1, 0, 0, 1, 4, 1, 0, 4, 1, 0, 1, 3, 1, 0, 0], #[0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], #[1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]]

def ex (k : Fin 23) : Nat × Nat := basis.getD k.val (0,0)
def mat (A : Array (Array Nat)) (i j : Fin n) : F := Fin.ofNat 5 ((A.getD i.val #[]).getD j.val 0)

def MB (k j : Fin 23) : F :=
  let (su,(u,v)) := rowsB.getD k.val ((0,0,0,0),(0,0))
  let e := ex j
  sm (e.1+e.2+1) (fun r => substCoeff e su r.val * lam (r.val+u) (e.1+e.2-r.val+v))

def MDN (k j : Fin 23) : F :=
  let (kind,su,(u,v)) := rowsDN.getD k.val (0,(0,0,0,0),(0,0))
  let e := ex j
  if kind=0 then (if e.1+e.2=u+v then substCoeff e su u else 0)
  else if e.1+e.2=u then Fin.ofNat 5 (su.1^e.1*su.2.1^e.2) else 0

def MP (k j : Fin 16) : F :=
  let (u,v) := pairRows.getD k.val (0,0)
  let (i,j) := pairCols.getD j.val (0,0)
  lam (i+u) (j+v)

theorem invB_ok : LeftInv (mat invB) MB := by unfold LeftInv; decide

theorem invDN_ok : LeftInv (mat invDN) MDN := by unfold LeftInv; decide

theorem invPair_ok : LeftInv (mat invPair) MP := by unfold LeftInv; decide

theorem B_eval_injective : Function.Injective (lin MB) := injection_of_leftInverse _ _ invB_ok

theorem DN_eval_injective : Function.Injective (lin MDN) := injection_of_leftInverse _ _ invDN_ok

theorem pairing_minor_injective : Function.Injective (lin MP) := injection_of_leftInverse _ _ invPair_ok

-- All positive monomials in the two-generator relatively free algebra:
-- degree <=6, exponents <=4, or one pure fifth power.
theorem basis_exact : ∀ i j : Fin 7,
    (0<i.val+j.val ∧ i.val+j.val≤6 ∧ ((i.val≤4 ∧ j.val≤4) ∨ (i.val=5 ∧ j.val=0) ∨ (i.val=0 ∧ j.val=5))) ↔
    ∃ k : Fin 23, ex k=(i.val,j.val) := by decide

theorem basis_distinct : Function.Injective ex := by unfold Function.Injective; decide

theorem DN_rows_valid : ∀ k : Fin 23,
    let (kind,su,(u,v)) := rowsDN.getD k.val (0,(0,0,0,0),(0,0))
    if kind=0 then (0<u+v ∧ u≤4 ∧ v≤2)
    else kind=1 ∧ u=5 ∧ v=0 := by decide

theorem B_rows_valid : ∀ k : Fin 23,
    let (_,(u,v)) := rowsB.getD k.val ((0,0,0,0),(0,0))
    u+v≤6 := by decide

-- The pairing minor consists of 16 genuine unital monomials; only one
-- has degree zero. Hence the augmentation ideal has dimension >=15.
theorem pair_minor_rows_valid : ∀ k : Fin 16,
    let (u,v) := pairRows.getD k.val (0,0)
    u+v≤6 ∧ ((u=0 ∧ v=0) ↔ k.val=0) := by decide

theorem pair_minor_cols_valid : ∀ k : Fin 16,
    let (u,v) := pairCols.getD k.val (0,0)
    u+v≤6 ∧ ((u=0 ∧ v=0) ↔ k.val=0) := by decide

-- Degree-six top z=a^4 b^2. The corrected relations a^5=b^5=z,
-- a^3 b^3=a^2 b^4=z, and all forbidden products vanish in the pairing quotient.
def pairEq (e f : Nat × Nat) : Prop :=
  ∀ i j : Fin 7, lam (e.1+i.val) (e.2+j.val)=lam (f.1+i.val) (f.2+j.val)

theorem corrected_relations : pairEq (5,0) (4,2) ∧ pairEq (0,5) (4,2) ∧
    pairEq (3,3) (4,2) ∧ pairEq (2,4) (4,2) := by unfold pairEq; decide

theorem forbidden_degree_six : ∀ i j : Fin 7,
    i.val+j.val=6 → (i.val≤1 ∨ j.val≤1) →
    ∀ u v : Fin 7, lam (i.val+u.val) (j.val+v.val)=0 := by decide

theorem top_nonzero : lam 4 2=1 := by decide

#print axioms B_eval_injective
#print axioms DN_eval_injective
#print axioms pairing_minor_injective
#print axioms basis_exact
#print axioms basis_distinct
#print axioms corrected_relations
#print axioms forbidden_degree_six
#print axioms top_nonzero
end P6Prior57
