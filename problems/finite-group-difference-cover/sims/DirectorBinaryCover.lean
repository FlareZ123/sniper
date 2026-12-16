import Std

/-- Integer obstruction behind the odd-factor theorem. The hypotheses hnear and
hbudget come respectively from numerical optimality and the mod-two convolution
covering argument. -/
theorem odd_factor_budget_obstruction (N a b e : Int)
    (ha : 1 ≤ a) (_hb : 1 ≤ b) (hao : a % 2 = 1)
    (hN : N % 4 = 0) (he : e = a*b-N)
    (hbudget : N-b ≤ a*e)
    (hnear : (a+b-1)*(a+b-1) < 4*N) : False := by
  let x := a-1
  let delta := N-x*b
  let w := b-x
  have hx : 0 ≤ x := by dsimp [x]; omega
  have hxe : x % 2 = 0 := by dsimp [x]; omega
  have hde : delta % 2 = 0 := by
    have hNe : N % 2 = 0 := by omega
    have hprod : (x*b) % 2 = 0 := by rw [Int.mul_emod, hxe]; simp
    dsimp [delta]; omega
  have hlow : w*w < 4*delta := by
    dsimp [w, delta, x]
    have hidentity : (b-(a-1))*(b-(a-1)) + 4*((a-1)*b) = (a+b-1)*(a+b-1) := by grind
    omega
  have hsq : 0 ≤ w*w := by
    by_cases hw : 0 ≤ w
    · exact Int.mul_nonneg hw hw
    · have hneg : 0 ≤ -w := by omega
      have h := Int.mul_nonneg hneg hneg
      have heq : (-w)*(-w) = w*w := by grind
      omega
  have hd : 2 ≤ delta := by omega
  have hup : (x+2)*delta ≤ 2*b := by
    dsimp [x,delta]
    have hidentity : (a+1)*(N-(a-1)*b) + a*(a*b-N) = N+b := by grind
    rw [he] at hbudget
    have heq : a-1+2 = a+1 := by omega
    rw [heq]
    omega
  have htwo : 2*(x+2) ≤ (x+2)*delta := by
    have h := Int.mul_le_mul_of_nonneg_left hd (show 0 ≤ x+2 by omega)
    have heq : (x+2)*2 = 2*(x+2) := by grind
    omega
  have hw : 2 ≤ w := by dsimp [w]; omega
  have hdw : delta ≤ w := by
    by_cases h : delta ≤ w
    · exact h
    · exfalso
      have hpos : 0 < x+2 := by omega
      have hmul := Int.mul_lt_mul_of_pos_left (show w < delta by omega) hpos
      have hmul2 := Int.mul_nonneg hx (show 0 ≤ w-2 by omega)
      have hidentity : (x+2)*w = 2*b+x*(w-2) := by dsimp [w]; grind
      omega
  have hwle : w ≤ 3 := by
    by_cases h : w ≤ 3
    · exact h
    · exfalso
      have hpos : 0 ≤ w-4 := by omega
      have hmul := Int.mul_nonneg (show 0 ≤ w by omega) hpos
      have hidentity : w*(w-4) = w*w-4*w := by grind
      omega
  have hwtwo : w = 2 := by
    by_cases h : w = 2
    · exact h
    · exfalso
      have hwthree : w = 3 := by omega
      rw [hwthree] at hlow hdw
      omega
  have hdelta : delta = 2 := by omega
  have hb' : b = x+2 := by dsimp [w] at hwtwo; omega
  have hN' : N = x*(x+2)+2 := by
    dsimp [delta] at hdelta
    rw [hb'] at hdelta
    omega
  have hxx : (x*(x+2)) % 4 = 0 := by
    have h2 : x = 2*(x/2) := by omega
    have hform : x*(x+2) = 4*((x/2)*(x/2+1)) := by
      calc
        x*(x+2) = (2*(x/2))*(2*(x/2)+2) := by conv => lhs; rw [h2]
        _ = 4*((x/2)*(x/2+1)) := by grind
    omega
  omega

/-- Literal size cases at order 128. -/
theorem size23_cases (a b : Nat) (hab : a ≤ b) (hs : a+b ≤ 23)
    (hp : 128 ≤ a*b) : (a=10 ∧ b=13) ∨ (a=11 ∧ b=12) := by
  have ha : a ≤ 11 := by omega
  have hcases : a=0 ∨ a=1 ∨ a=2 ∨ a=3 ∨ a=4 ∨ a=5 ∨ a=6 ∨ a=7 ∨ a=8 ∨ a=9 ∨ a=10 ∨ a=11 := by omega
  rcases hcases with h|h|h|h|h|h|h|h|h|h|h|h <;> subst a <;> omega

#print axioms odd_factor_budget_obstruction
#print axioms size23_cases

/-- Parity of a symmetric double sum, including repeated list entries. -/
def pairSum (l : List α) (f : α → α → Nat) : Nat :=
  (l.map (fun x => (l.map (f x)).sum)).sum

private theorem sum_map_add_nat (l : List α) (f g : α → Nat) :
    (l.map (fun x => f x + g x)).sum = (l.map f).sum + (l.map g).sum := by
  induction l with
  | nil => simp
  | cons x xs ih => simp [ih]; omega

theorem symmetric_pair_parity (l : List α) (f : α → α → Nat) (v : Nat)
    (hs : ∀ x y, f x y = f y x) (hd : ∀ x, f x x = v) :
    pairSum l f % 2 = (l.length * v) % 2 := by
  induction l with
  | nil => simp [pairSum]
  | cons x xs ih =>
    have hsplit : pairSum (x::xs) f = v + 2*(xs.map (f x)).sum + pairSum xs f := by
      simp only [pairSum, List.map_cons, List.sum_cons, hd]
      rw [sum_map_add_nat]
      have hsym : (xs.map (fun y => f y x)).sum = (xs.map (f x)).sum := by
        congr 1
        apply List.map_congr_left
        intro y _
        exact hs y x
      rw [hsym]
      omega
    rw [hsplit]
    simp only [List.length_cons, Nat.add_mul]
    omega

#print axioms symmetric_pair_parity

private theorem sum_map_one (l : List α) : (l.map (fun _ => (1:Nat))).sum = l.length := by
  induction l with
  | nil => simp
  | cons x xs ih => simp [ih]; omega

/-- If all row sums are positive, zero diagonal and symmetry prevent every
row sum from being one when the number of rows is odd. -/
theorem odd_row_excess (l : List α) (f : α → α → Nat)
    (hs : ∀ x y, f x y = f y x) (hd : ∀ x, f x x = 0)
    (ho : l.length % 2 = 1) (hr : ∀ x ∈ l, 1 ≤ (l.map (f x)).sum) :
    ∃ x ∈ l, 1 < (l.map (f x)).sum := by
  by_cases h : ∃ x ∈ l, 1 < (l.map (f x)).sum
  · exact h
  · exfalso
    have hall : ∀ x ∈ l, (l.map (f x)).sum = 1 := by
      intro x hx
      have hp := hr x hx
      have hn : ¬ 1 < (l.map (f x)).sum := fun hn => h ⟨x,hx,hn⟩
      omega
    have hsum := sum_map_one l
    have heq : pairSum l f = l.length := by
      unfold pairSum
      rw [List.map_congr_left hall, hsum]
    have hpar := symmetric_pair_parity l f 0 hs hd
    rw [heq, ho] at hpar
    simp at hpar

/-- Literal XOR witness: an absent g forces some a with at least two
representations of g XOR a, expressed by the actual membership rows. -/
theorem xor_excess_witness (A B : List (BitVec d)) (g : BitVec d)
    (ho : A.length % 2 = 1) (hg : g ∉ B)
    (hcover : ∀ z : BitVec d, 1 ≤ (A.map (fun a => if (z ^^^ a) ∈ B then 1 else 0)).sum) :
    ∃ a ∈ A, 1 < (A.map (fun a' => if ((g ^^^ a) ^^^ a') ∈ B then 1 else 0)).sum := by
  let f : BitVec d → BitVec d → Nat := fun a a' => if ((g ^^^ a) ^^^ a') ∈ B then 1 else 0
  have hs : ∀ x y, f x y = f y x := by
    intro x y
    dsimp [f]
    rw [BitVec.xor_assoc g x y, BitVec.xor_assoc g y x, BitVec.xor_comm x y]
  have hd : ∀ x, f x x = 0 := by
    intro x
    dsimp [f]
    rw [BitVec.xor_assoc, BitVec.xor_self, BitVec.xor_zero]
    simp [hg]
  exact odd_row_excess A f hs hd ho (fun x _ => hcover (g ^^^ x))

#print axioms odd_row_excess
#print axioms xor_excess_witness
