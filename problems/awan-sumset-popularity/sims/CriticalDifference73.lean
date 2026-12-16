import Std

namespace CriticalDifference73

-- A tail vector with integer entries, each paired with its weight.
def weight : List (Int × Int) → Int
  | [] => 0
  | (a,x) :: xs => a*x + weight xs

def pos : List (Int × Int) → Nat
  | [] => 0
  | (_,x) :: xs => x.toNat + pos xs

def neg : List (Int × Int) → Nat
  | [] => 0
  | (_,x) :: xs => (-x).toNat + neg xs

def feasible (h : Nat) (xs : List (Int × Int)) : Prop :=
  pos xs ≤ h ∧ neg xs ≤ h

-- The literal integer slice: attach the final coefficient of the maximal weight.
def attained (h : Nat) (n p : Int) (xs : List (Int × Int)) : Prop :=
  ∃ v : Int, feasible h ((n,v)::xs) ∧ weight ((n,v)::xs) = p

-- The equivalent affine-coset test, with final coefficient forced.
theorem affine_coset_test (h : Nat) (n p : Int) (xs : List (Int × Int))
    (hn : 0 < n) :
    attained h n p xs ↔
      (p - weight xs) % n = 0 ∧
      feasible h ((n,(p - weight xs)/n)::xs) := by
  constructor
  · rintro ⟨v,hf,hw⟩
    simp only [weight] at hw
    have he : p - weight xs = n*v := by omega
    rw [he]
    have hm : (n*v) % n = 0 := by simp
    refine ⟨hm, ?_⟩
    have hd : (n*v)/n = v := by
      rw [Int.mul_comm]
      exact Int.mul_ediv_cancel v (by omega)
    simpa [hd] using hf
  · rintro ⟨hm,hf⟩
    refine ⟨(p-weight xs)/n,hf,?_⟩
    simp only [weight]
    have he := Int.emod_add_mul_ediv (p-weight xs) n
    omega

-- Each half-open block of n successive targets has exactly one representative
-- of every residue.  This is the arithmetic content of the block averaging.
theorem block_residue (n j u : Int) (_hn : 0 < n) (hu : 0 ≤ u) (hv : u < n) :
    (j*n+u)%n = u := by
  rw [Int.add_emod]
  simp [Int.emod_eq_of_lt hu hv]

theorem block_cover (n p : Int) (hn : 0 < n) :
    ∃ a : Int × Int, (0 ≤ a.2 ∧ a.2 < n ∧ p = a.1*n + a.2) ∧
      ∀ b : Int × Int, (0 ≤ b.2 ∧ b.2 < n ∧ p = b.1*n + b.2) → b = a := by
  refine ⟨(p/n,p%n), ?_, ?_⟩
  · have h₀ := Int.emod_nonneg p (by omega : n ≠ 0)
    have h₁ := Int.emod_lt_of_pos p hn
    have h₂ := Int.emod_add_ediv_mul p n
    exact ⟨h₀,h₁,by simpa [Int.add_comm] using h₂.symm⟩
  · rintro ⟨j,u⟩ ⟨hu,hv,he⟩
    have hr : p%n = u := by rw [he]; exact block_residue n j u hn hu hv
    have hd : p/n = j := by
      exact ((Int.ediv_emod_unique (a := p) (b := n) (r := u) (q := j) hn).2
        ⟨by simpa [Int.mul_comm, Int.add_comm] using he.symm, hu, hv⟩).1
    exact Prod.ext hd.symm hr.symm

-- Explicit nonnegative count vectors for the two h-fold sums.
def countsWeight : List (Int × Nat × Nat) → Int
  | [] => 0
  | (a,p,q)::xs => a*((p : Int)-(q : Int)) + countsWeight xs

def countPlus : List (Int × Nat × Nat) → Nat
  | [] => 0
  | (_,p,_)::xs => p+countPlus xs

def countMinus : List (Int × Nat × Nat) → Nat
  | [] => 0
  | (_,_,q)::xs => q+countMinus xs

def signed : List (Int × Nat × Nat) → List (Int × Int)
  | [] => []
  | (a,p,q)::xs => (a,(p : Int)-(q : Int))::signed xs

def canonicalCounts : List (Int × Int) → List (Int × Nat × Nat)
  | [] => []
  | (a,x)::xs => (a,x.toNat,(-x).toNat)::canonicalCounts xs

theorem signed_counts_inverse (xs : List (Int × Int)) :
    signed (canonicalCounts xs) = xs := by
  induction xs with
  | nil => rfl
  | cons hd tl ih =>
    rcases hd with ⟨a,x⟩
    simp only [canonicalCounts,signed,ih,List.cons.injEq,Prod.mk.injEq,true_and,and_true]
    omega

theorem counts_exact (xs : List (Int × Int)) :
    countPlus (canonicalCounts xs) = pos xs ∧
    countMinus (canonicalCounts xs) = neg xs := by
  induction xs with
  | nil => exact ⟨rfl,rfl⟩
  | cons hd tl ih =>
    rcases hd with ⟨a,x⟩
    simp [canonicalCounts,countPlus,countMinus,pos,neg,ih]

theorem counts_bound (cs : List (Int × Nat × Nat)) :
    pos (signed cs) ≤ countPlus cs ∧ neg (signed cs) ≤ countMinus cs := by
  induction cs with
  | nil => exact ⟨Nat.le_refl _,Nat.le_refl _⟩
  | cons hd tl ih =>
    rcases hd with ⟨a,p,q⟩
    simp only [signed,pos,neg,countPlus,countMinus]
    constructor <;> omega

theorem counts_weight (cs : List (Int × Nat × Nat)) :
    weight (signed cs) = countsWeight cs := by
  induction cs with
  | nil => rfl
  | cons hd tl ih =>
    rcases hd with ⟨a,p,q⟩
    simp [signed,weight,countsWeight,ih]

theorem budget_counts_iff (h : Nat) (xs : List (Int × Int)) :
    feasible h xs ↔ ∃ cs : List (Int × Nat × Nat), signed cs = xs ∧
      countPlus cs ≤ h ∧ countMinus cs ≤ h := by
  constructor
  · intro hf
    exact ⟨canonicalCounts xs,signed_counts_inverse xs,
      (counts_exact xs).1 ▸ hf.1,(counts_exact xs).2 ▸ hf.2⟩
  · rintro ⟨cs,rfl,hp,hm⟩
    exact ⟨Nat.le_trans (counts_bound cs).1 hp,Nat.le_trans (counts_bound cs).2 hm⟩

-- If a two-sided endpoint representation uses at most h terms per side,
-- the remaining multiple of n fits in the unused capacities whenever its
-- total number of terms is no larger than the combined residual capacity.
theorem split_capacity (h a b t : Nat) (ha : a ≤ h) (hb : b ≤ h)
    (ht : t ≤ (h-a)+(h-b)) :
    ∃ i j : Nat, i+j=t ∧ a+i≤h ∧ b+j≤h := by
  refine ⟨min t (h-a),t-min t (h-a),?_,?_,?_⟩ <;> omega

#print axioms affine_coset_test
#print axioms block_residue
#print axioms block_cover
#print axioms signed_counts_inverse
#print axioms counts_exact
#print axioms counts_bound
#print axioms counts_weight
#print axioms budget_counts_iff
#print axioms split_capacity

end CriticalDifference73
