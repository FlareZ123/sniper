import Std

namespace LayerCompression54
-- A finite sequence of membership bits. All counts are exact natural sums.
def count (p : Nat → Bool) : Nat → Nat
  | 0 => 0
  | n+1 => count p n + if p n then 1 else 0

def cost (p q : Nat → Bool) : Nat → Nat := count (fun i => p i && !q i)

def suffix (n k : Nat) (i : Nat) : Bool := decide (n-k≤i)

theorem count_le_length (p : Nat → Bool) (n : Nat) : count p n≤n := by
  induction n with
  | zero => simp [count]
  | succ n ih => cases h : p n <;> simp [count,h] <;> omega

theorem count_mono (p q : Nat → Bool) (n : Nat)
    (h : ∀ i, i<n → p i=true → q i=true) : count p n≤count q n := by
  induction n with
  | zero => simp [count]
  | succ n ih =>
    have hp := ih (fun i hi => h i (by omega))
    have hn := h n (by omega)
    cases a : p n <;> cases b : q n <;> simp [count,a,b] at * <;> omega

theorem count_debt (p q : Nat → Bool) (n : Nat) :
    count p n≤count q n+cost p q n := by
  induction n with
  | zero => simp [count,cost]
  | succ n ih =>
    unfold cost at *
    cases a : p n <;> cases b : q n <;> simp [count,a,b] at * <;> omega

theorem count_split (p q : Nat → Bool) (n : Nat)
    (h : ∀ i, i<n → q i=true → p i=true) :
    count p n=count q n+cost p q n := by
  induction n with
  | zero => simp [count,cost]
  | succ n ih =>
    have hp := ih (fun i hi => h i (by omega))
    have hn := h n (by omega)
    unfold cost at *
    cases a : p n <;> cases b : q n <;> simp [count,a,b] at * <;> omega

theorem threshold_count (a n : Nat) : count (fun i => decide (a≤i)) n=n-a := by
  induction n with
  | zero => simp [count]
  | succ n ih =>
    simp only [count,decide_eq_true_eq,ih]
    split <;> omega

theorem suffix_count (n k : Nat) (h : k≤n) : count (suffix n k) n=k := by
  unfold suffix
  rw [threshold_count]
  omega

theorem count_zero (p : Nat → Bool) (n : Nat) (h : ∀ i, i<n → p i=false) : count p n=0 := by
  induction n with
  | zero => simp [count]
  | succ n ih => simp [count,h n (by omega),ih (fun i hi => h i (by omega))]

theorem suffix_cost (n p q : Nat) (hp : p≤n) (hq : q≤n) :
    cost (suffix n p) (suffix n q) n=p-q := by
  by_cases h : q≤p
  · have hs : ∀ i, i<n → suffix n q i=true → suffix n p i=true := by
      intro i hi hh; simp [suffix] at hh ⊢; omega
    have he := count_split (suffix n p) (suffix n q) n hs
    rw [suffix_count n p hp,suffix_count n q hq] at he
    omega
  · have hz : ∀ i, i<n → (suffix n p i && !suffix n q i)=false := by
      intro i hi
      have hs : n-q≤n-p := by omega
      simp [suffix]; omega
    unfold cost
    rw [count_zero _ _ hz]
    omega

-- Let P be the union of predecessor memberships, and p the largest individual
-- predecessor count. The original union contains every individual predecessor,
-- so p <= count P. After suffix compression the union has exactly p entries.
-- q is the unchanged number of target memberships.
theorem compression (n p q : Nat) (P Q : Nat → Bool)
    (hp : p≤count P n) (hq : q=count Q n) :
    cost (suffix n p) (suffix n q) n≤cost P Q n := by
  have hn := count_le_length P n
  have hm := count_le_length Q n
  rw [suffix_cost n p q (by omega) (by omega)]
  have hd := count_debt P Q n
  omega

#print axioms count_mono
#print axioms count_debt
#print axioms count_split
#print axioms suffix_count
#print axioms suffix_cost
#print axioms compression
end LayerCompression54
