import Std

/-- Numerical optimum 46 at order 512: all even pairs after swapping. -/
theorem even_cases_512 (a b : Nat) (hab : a ≤ b) (hs : a+b ≤ 46)
    (ha : a % 2 = 0) (hb : b % 2 = 0) (hp : 512 ≤ a*b) :
    (a=20 ∧ b=26) ∨ (a=22 ∧ b=24) := by
  have ha23 : a ≤ 23 := by omega
  have hcases : a=0 ∨ a=2 ∨ a=4 ∨ a=6 ∨ a=8 ∨ a=10 ∨ a=12 ∨ a=14 ∨ a=16 ∨ a=18 ∨ a=20 ∨ a=22 := by omega
  rcases hcases with h|h|h|h|h|h|h|h|h|h|h|h <;> subst a <;> omega

/-- Peak t=6 alone forces at least 20 excess; for any t >= 6 the
same follows from the monotone quadratic lower bound. -/
theorem excess16_peak (t e : Nat) (_ht : 1 ≤ t) (he : e ≤ 16)
    (hbudget : (t-1) + t*(t-1)/2 ≤ e) : t ≤ 5 := by
  by_cases hn : t ≤ 5
  · exact hn
  · exfalso
    have ht6 : 6 ≤ t := by omega
    have hmul := Nat.mul_le_mul ht6 (show 5 ≤ t-1 by omega)
    omega

/-- Four vertices with a repeated binary pair sum generate the other two
repeated pair sums (cancellation and associativity in literal XOR). -/
theorem xor_four_repetitions (a b c d : BitVec n)
    (h : a ^^^ b = c ^^^ d) :
    a ^^^ c = b ^^^ d ∧ a ^^^ d = b ^^^ c := by
  have bool_step : ∀ a b c d : Bool, (a ^^ b) = (c ^^ d) →
      (a ^^ c) = (b ^^ d) ∧ (a ^^ d) = (b ^^ c) := by
    intro a b c d h
    cases a <;> cases b <;> cases c <;> cases d <;> simp_all
  constructor <;> apply BitVec.eq_of_getLsbD_eq <;> intro i _hi
  · have hp := congrArg (fun x : BitVec n => x.getLsbD i) h
    simp only [BitVec.getLsbD_xor] at hp ⊢
    exact (bool_step _ _ _ _ hp).1
  · have hp := congrArg (fun x : BitVec n => x.getLsbD i) h
    simp only [BitVec.getLsbD_xor] at hp ⊢
    exact (bool_step _ _ _ _ hp).2

/-- If one 5-fold representation occurs, ten other positive excesses
leave only two units beyond the mandatory support at excess 16. This
arithmetic theorem states the sharp sum-of-squares bound after that
geometric reduction. -/
theorem ten_positive_energy (l : List Nat) (hlen : 10 ≤ l.length)
    (hpos : ∀ x ∈ l, 1 ≤ x) (hs : l.sum = 12) :
    (l.map (fun x => x*x)).sum ≤ 18 := by
  have aux : ∀ (l : List Nat), (∀ x ∈ l, 1 ≤ x) →
      (l.map (fun x => x*x)).sum ≤ l.length + 2*(l.sum-l.length) + (l.sum-l.length)*(l.sum-l.length) := by
    intro l
    induction l with
    | nil => simp
    | cons x xs ih =>
      intro hp
      have hx : 1 ≤ x := hp x (by simp)
      have hxs : ∀ y ∈ xs, 1 ≤ y := by intro y hy; exact hp y (by simp [hy])
      have hlenxs : xs.length ≤ xs.sum := by
        clear ih hp hx
        induction xs with
        | nil => simp
        | cons y ys ihs =>
          have hy : 1 ≤ y := hxs y (by simp)
          have hy' : ∀ z ∈ ys, 1 ≤ z := by intro z hz; exact hxs z (by simp [hz])
          have h := ihs hy'
          simp; omega
      have hi := ih hxs
      have hdiff : (x + xs.sum) - (xs.length + 1) = (x-1) + (xs.sum-xs.length) := by omega
      simp only [List.map_cons, List.sum_cons, List.length_cons]
      rw [hdiff]
      have h1 : x*x = 1+2*(x-1)+(x-1)*(x-1) := by
        have he : x = (x-1)+1 := by omega
        conv => lhs; rw [he]
        grind
      rw [h1]
      have h2 : ((x-1)+(xs.sum-xs.length))*((x-1)+(xs.sum-xs.length)) =
          (x-1)*(x-1) + (xs.sum-xs.length)*(xs.sum-xs.length) + 2*(x-1)*(xs.sum-xs.length) := by grind
      omega
  have h := aux l hpos
  rw [hs] at h
  have hlen12 : l.length ≤ 12 := by
    have hl : ∀ (l : List Nat), (∀ x ∈ l, 1 ≤ x) → l.length ≤ l.sum := by
      intro l; induction l with
      | nil => simp
      | cons x xs ih =>
        intro hp
        have hx := hp x (by simp)
        have hxs := ih (fun y hy => hp y (by simp [hy]))
        simp; omega
    have := hl l hpos
    omega
  have hcases : l.length = 10 ∨ l.length = 11 ∨ l.length = 12 := by omega
  rcases hcases with hh|hh|hh <;> rw [hh] at h <;> omega

/-- Exact surviving excess profiles at energy >= 44 and peak excess <= 3. -/
theorem energy16_profiles (n1 n2 n3 : Nat)
    (hmass : n1+2*n2+3*n3=16) (henergy : 44 ≤ n1+4*n2+9*n3) :
    (n1=1 ∧ n2=0 ∧ n3=5) ∨ (n1=0 ∧ n2=2 ∧ n3=4) := by omega

/-- The order-512 restricted Fourier budget forces energy 44 or more,
and at equality forces zero B autocorrelation and zero off-slice energy. -/
theorem half_slice_512 (q c off : Nat)
    (hbudget : 4*(256*(24+c)-24*24) + 16*16 + off ≤ 512*q) :
    44 ≤ q ∧ (q=44 → c=0 ∧ off=0) := by omega

/-- Zero XOR sum: all characters belong to the Fourier slice. -/
theorem full_slice_512 (q : Nat)
    (hbudget : 4*(512*24-24*24)+16*16 ≤ 512*q) : 92 ≤ q := by omega

/-- E=8 and pointwise |Bhat| <= 4 on the half slice give a contradiction. -/
theorem half_slice_eight (c : Nat)
    (hbudget : 256*(20+c)-20*20 ≤ 255*16) : False := by omega

theorem full_slice_eight (hbudget : 512*20-20*20 ≤ 511*16) : False := by omega

#print axioms even_cases_512
#print axioms excess16_peak
#print axioms xor_four_repetitions
#print axioms ten_positive_energy
#print axioms energy16_profiles
#print axioms half_slice_512
#print axioms full_slice_512
#print axioms half_slice_eight
#print axioms full_slice_eight
