import Std
/-! Exact rooted prefix-product budget and stability gap.
All graph-to-layer and metric-cut bridges are supplied analytically. -/
namespace GeodesicExtremal34

def F : Nat → Nat
  | 0 => 1
  | 1 => 2
  | 2 => 3
  | 3 => 5
  | 4 => 7
  | 5 => 11
  | 6 => 16
  | 7 => 23
  | n+8 => 1 + 3 * F (n+5)

theorem shift3 (n : Nat) (h : 5 ≤ n) : F (n+3) = 1+3*F n := by
  obtain ⟨k, hk⟩ : ∃ k, n = k+5 := ⟨n-5, by omega⟩
  subst n
  show F (k+8) = _
  rw [F]

theorem F_pos (n : Nat) : 0 < F n := by
  cases n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hn : n < 8
    · exact (show ∀ i : Fin 8, 0 < F i.val from by decide) ⟨n, hn⟩
    · have h := shift3 (n-3) (by omega)
      have he : n-3+3 = n := by omega
      rw [he] at h
      omega


/-- Strict loss for the small non-three first choices. -/
theorem small_gap (n a : Nat) (hn : 8 ≤ n)
    (ha : a = 1 ∨ a = 2 ∨ a = 4) :
    200 * (1+a*F (n-a)) + 101 ≤ 199*F n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : n < 12
    · have ha' : a < 5 := by omega
      exact (show ∀ i : Fin 12, ∀ j : Fin 5,
          8 ≤ i.val → (j.val = 1 ∨ j.val = 2 ∨ j.val = 4) →
          200*(1+j.val*F (i.val-j.val))+101 ≤ 199*F i.val from by decide)
          ⟨n,h⟩ ⟨a,ha'⟩ hn ha
    · have h1 := ih (n-3) (by omega) (by omega)
      have h2 := shift3 (n-3) (by omega)
      have h3 := shift3 (n-3-a) (by omega)
      have e1 : n-3+3 = n := by omega
      have e2 : n-3-a+3 = n-a := by omega
      rw [e1] at h2
      rw [e2] at h3
      rcases ha with ha | ha | ha <;> subst a <;> omega

/-- All first-part choices are bounded by the candidate budget. -/
theorem step_upper (n a : Nat) (ha : 1 ≤ a) (han : a ≤ n) :
    1+a*F (n-a) ≤ F n := by
  induction n using Nat.strongRecOn generalizing a with
  | ind n ih =>
    by_cases hn : n < 8
    · exact (show ∀ i : Fin 8, ∀ j : Fin 8,
          1 ≤ j.val → j.val ≤ i.val →
          1+j.val*F (i.val-j.val) ≤ F i.val from by decide)
          ⟨n,hn⟩ ⟨a, by omega⟩ ha han
    · by_cases h : a = 3
      · subst a
        have h1 := shift3 (n-3) (by omega)
        rw [show n-3+3=n by omega] at h1
        omega
      · by_cases hs : a ≤ 4
        · have h1 := small_gap n a (by omega) (by omega)
          omega
        · have h1 := ih (n-2) (by omega) (a-2) (by omega) (by omega)
          rw [show n-2-(a-2)=n-a by omega] at h1
          have h2 := small_gap n 2 (by omega) (by omega)
          have h3 := Nat.mul_le_mul_right (F (n-a)) (show a ≤ 2*(a-2) by omega)
          rw [Nat.mul_assoc] at h3
          omega

/-- Uniform loss for every non-three first choice when n is large. -/
theorem first_gap (n a : Nat) (hn : 8 ≤ n) (ha : 1 ≤ a)
    (han : a ≤ n) (h3 : a ≠ 3) :
    200*(1+a*F (n-a)) ≤ 199*F n := by
  by_cases hs : a ≤ 4
  · have h := small_gap n a hn (by omega)
    omega
  · have h1 := step_upper (n-2) (a-2) (by omega) (by omega)
    rw [show n-2-(a-2)=n-a by omega] at h1
    have h2 := step_upper n 2 (by omega) (by omega)
    have h3 := Nat.mul_le_mul_right (F (n-a)) (show 6*a ≤ 10*(a-2) by omega)
    rw [Nat.mul_assoc, Nat.mul_assoc] at h3
    have h4 : 6*(1+a*F (n-a)) ≤ 5*F n := by omega
    omega


def score : List Nat → Nat
  | [] => 1
  | a::xs => 1+a*score xs

def positive (xs : List Nat) : Prop := ∀ a ∈ xs, 1 ≤ a

theorem score_upper (xs : List Nat) (hx : positive xs) :
    score xs ≤ F xs.sum := by
  induction xs with
  | nil => decide
  | cons a xs ih =>
    have ha := hx a (by simp)
    have ht : positive xs := fun b hb => hx b (by simp [hb])
    have h1 := ih ht
    have h2 := step_upper (a+xs.sum) a ha (by omega)
    rw [show a+xs.sum-a=xs.sum by omega] at h2
    have h3 := Nat.mul_le_mul_left a h1
    simp only [List.sum_cons, score]
    omega

/-- Uniform discrete loss for *every* nonoptimal positive composition. -/
theorem composition_gap (xs : List Nat) (hx : positive xs) :
    score xs = F xs.sum ∨
    400*(2*score xs+1) ≤ 399*(2*F xs.sum+1) := by
  induction xs with
  | nil => left; decide
  | cons a xs ih =>
    have ha := hx a (by simp)
    have ht : positive xs := fun b hb => hx b (by simp [hb])
    have hupper := score_upper (a::xs) hx
    by_cases hsmall : a+xs.sum < 8
    · have hF : F (a+xs.sum) ≤ 23 :=
        (show ∀ i : Fin 8, F i.val ≤ 23 from by decide) ⟨a+xs.sum,hsmall⟩
      simp only [List.sum_cons] at hupper ⊢
      omega
    · by_cases hthree : a=3
      · subst a
        have hshift := shift3 xs.sum (by omega)
        rw [Nat.add_comm] at hshift
        simp only [List.sum_cons, score]
        rw [hshift]
        rcases ih ht with heq | hgap
        · left
          omega
        · right
          omega
      · have h1 := first_gap (a+xs.sum) a (by omega) ha (by omega) hthree
        rw [show a+xs.sum-a=xs.sum by omega] at h1
        have h2 := Nat.mul_le_mul_left a (score_upper xs ht)
        have hpos := F_pos (a+xs.sum)
        right
        simp only [List.sum_cons, score]
        omega

theorem plain_gap (xs : List Nat) (hx : positive xs)
    (hn : score xs ≠ F xs.sum) : 400*score xs ≤ 399*F xs.sum := by
  rcases composition_gap xs hx with h|h
  · contradiction
  · omega


def opt : Nat → List Nat
  | 0 => []
  | 1 => [1]
  | 2 => [2]
  | 3 => [2,1]
  | 4 => [2,2]
  | 5 => [2,2,1]
  | 6 => [3,2,1]
  | 7 => [2,2,2,1]
  | n+8 => 3 :: opt (n+5)

theorem opt_shift (n : Nat) (h : 5 ≤ n) : opt (n+3) = 3 :: opt n := by
  obtain ⟨k, hk⟩ : ∃ k, n=k+5 := ⟨n-5, by omega⟩
  subst n
  show opt (k+8) = _
  rw [opt]

theorem opt_sum_score (n : Nat) : (opt n).sum = n ∧ score (opt n) = F n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hn : n < 8
    · exact (show ∀ i : Fin 8, (opt i.val).sum = i.val ∧ score (opt i.val)=F i.val from by decide) ⟨n,hn⟩
    · have h1 := ih (n-3) (by omega)
      have h2 := opt_shift (n-3) (by omega)
      have h3 := shift3 (n-3) (by omega)
      have e : n-3+3=n := by omega
      rw [e] at h2 h3
      rw [h2, h3]
      simp only [List.sum_cons,score]
      omega

theorem opt_parts (n : Nat) : ∀ a ∈ opt n, 1 ≤ a ∧ a ≤ 3 := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hn : n < 8
    · have hn' : n=0 ∨ n=1 ∨ n=2 ∨ n=3 ∨ n=4 ∨ n=5 ∨ n=6 ∨ n=7 := by omega
      rcases hn' with h|h|h|h|h|h|h|h <;> subst n <;> simp [opt] <;> omega
    · have h1 := ih (n-3) (by omega)
      have h2 := opt_shift (n-3) (by omega)
      rw [show n-3+3=n by omega] at h2
      rw [h2]
      intro a ha
      rcases List.mem_cons.mp ha with he | ht
      · omega
      · exact h1 a ht

theorem opt_product (n : Nat) (hn : 5 ≤ n) : F n+1 ≤ 3*(opt n).prod := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : n < 8
    · exact (show ∀ i : Fin 8, 5 ≤ i.val → F i.val+1 ≤ 3*(opt i.val).prod from by decide) ⟨n,h⟩ hn
    · have h1 := ih (n-3) (by omega) (by omega)
      have h2 := opt_shift (n-3) (by omega)
      have h3 := shift3 (n-3) (by omega)
      have e : n-3+3=n := by omega
      rw [e] at h2 h3
      rw [h2,h3]
      simp only [List.prod_cons]
      omega

theorem small_first (n a : Nat) (hn : n < 8) (ha : 1 ≤ a)
    (han : a ≤ n) (h2 : n ≠ 2) (h4 : n ≠ 4)
    (hscore : 1+a*F (n-a)=F n) :
    (n=1 ∧ a=1) ∨ (n=3 ∧ a=2) ∨ (n=5 ∧ a=2) ∨
    (n=6 ∧ a=3) ∨ (n=7 ∧ a=2) := by
  exact (show ∀ i : Fin 8, ∀ j : Fin 8,
    1 ≤ j.val → j.val ≤ i.val → i.val ≠ 2 → i.val ≠ 4 →
    1+j.val*F (i.val-j.val)=F i.val →
    (i.val=1 ∧ j.val=1) ∨ (i.val=3 ∧ j.val=2) ∨
    (i.val=5 ∧ j.val=2) ∨ (i.val=6 ∧ j.val=3) ∨
    (i.val=7 ∧ j.val=2) from by decide)
    ⟨n,hn⟩ ⟨a,by omega⟩ ha han h2 h4 hscore

/-- All optimal compositions are unique except at budget 2 and 4. -/
theorem opt_unique (n : Nat) (h2 : n ≠ 2) (h4 : n ≠ 4)
    (xs : List Nat) (hs : xs.sum = n) (hp : positive xs)
    (he : score xs = F n) : xs = opt n := by
  induction n using Nat.strongRecOn generalizing xs with
  | ind n ih =>
    cases xs with
    | nil =>
      simp at hs
      subst n
      rfl
    | cons a xs =>
      have ha := hp a (by simp)
      have ht : positive xs := fun b hb => hp b (by simp [hb])
      simp only [List.sum_cons] at hs
      simp only [score] at he
      have hupper := score_upper xs ht
      have hstep := step_upper n a ha (by omega)
      rw [show n-a=xs.sum by omega] at hstep
      have hmul := Nat.mul_le_mul_left a hupper
      have hstepeq : 1+a*F xs.sum=F n := by omega
      have htaileq : score xs=F xs.sum := by
        by_cases hne : score xs = F xs.sum
        · exact hne
        · have hlt : score xs < F xs.sum := by omega
          have hm := Nat.mul_lt_mul_of_pos_left hlt (by omega : 0 < a)
          omega
      by_cases hn : 8 ≤ n
      · have hthree : a=3 := by
          by_cases hne : a=3
          · exact hne
          · have hg := first_gap n a hn ha (by omega) hne
            rw [show n-a=xs.sum by omega, hstepeq] at hg
            have hpos := F_pos n
            omega
        subst a
        have htail := ih xs.sum (by omega) (by omega) (by omega) xs rfl ht htaileq
        have hshift := opt_shift xs.sum (by omega)
        rw [show xs.sum+3=n by omega] at hshift
        rw [hshift, ← htail]
      · have hf := small_first n a (by omega) ha (by omega) h2 h4
          (by rw [show n-a=xs.sum by omega]; exact hstepeq)
        rcases hf with ⟨hn,ha'⟩|⟨hn,ha'⟩|⟨hn,ha'⟩|⟨hn,ha'⟩|⟨hn,ha'⟩ <;>
          subst n <;> subst a
        all_goals
          have htail := ih xs.sum (by omega) (by omega) (by omega) xs rfl ht htaileq
          rw [hn]
          have hsum : xs.sum=0 ∨ xs.sum=1 ∨ xs.sum=3 ∨ xs.sum=5 := by omega
          rcases hsum with hh|hh|hh|hh
          all_goals
            first
            | omega
            | rw [hh] at htail
              rw [htail]
              rfl


/-- Closed forms for the three sufficiently large budget residues. -/
theorem F_mod0 (k : Nat) : 2*F (3*k+6)+1 = 33*3^k := by
  induction k with
  | zero => decide
  | succ k ih =>
    have h := shift3 (3*k+6) (by omega)
    rw [show 3*(k+1)+6=(3*k+6)+3 by omega, h, Nat.pow_succ]
    omega

theorem F_mod1 (k : Nat) : 2*F (3*k+7)+1 = 47*3^k := by
  induction k with
  | zero => decide
  | succ k ih =>
    have h := shift3 (3*k+7) (by omega)
    rw [show 3*(k+1)+7=(3*k+7)+3 by omega, h, Nat.pow_succ]
    omega

theorem F_mod2 (k : Nat) : 2*F (3*k+5)+1 = 23*3^k := by
  induction k with
  | zero => decide
  | succ k ih =>
    have h := shift3 (3*k+5) (by omega)
    rw [show 3*(k+1)+5=(3*k+5)+3 by omega, h, Nat.pow_succ]
    omega

theorem opt_mod0 (k : Nat) :
    opt (3*k+6) = List.replicate (k+1) 3 ++ [2,1] := by
  induction k with
  | zero => decide
  | succ k ih =>
    have h := opt_shift (3*k+6) (by omega)
    rw [show 3*(k+1)+6=(3*k+6)+3 by omega, h, ih]
    rfl

theorem opt_mod1 (k : Nat) :
    opt (3*k+7) = List.replicate k 3 ++ [2,2,2,1] := by
  induction k with
  | zero => decide
  | succ k ih =>
    have h := opt_shift (3*k+7) (by omega)
    rw [show 3*(k+1)+7=(3*k+7)+3 by omega, h, ih]
    rfl

theorem opt_mod2 (k : Nat) :
    opt (3*k+5) = List.replicate k 3 ++ [2,2,1] := by
  induction k with
  | zero => decide
  | succ k ih =>
    have h := opt_shift (3*k+5) (by omega)
    rw [show 3*(k+1)+5=(3*k+5)+3 by omega, h, ih]
    rfl

/-- Abstract loss when at least w complete longest path choices are forbidden
    by a missing edge between two consecutive optimal layers of size <=3. -/
theorem missing_edge_gap (f s a b w : Nat) (ha : a ≤ 3) (hb : b ≤ 3)
    (hf : f ≤ 3*(a*b*w)) (hs : s+w ≤ f) : 400*s ≤ 399*f := by
  have h1 := Nat.mul_le_mul ha hb
  have h2 := Nat.mul_le_mul_right w h1
  have h3 : f ≤ 27*w := by omega
  omega

/-- Ratios of the losing to winning residue combinations, with the
    common positive powers of rho=3^(1/3) canceled. -/
theorem residue_gap :
    400*(47*23) ≤ 399*(11*11*9) ∧
    400*(11*47) ≤ 399*(23*23) ∧
    400*(47*47) ≤ 399*(11*23*9) := by decide

/-- Each incomplete regular cut forbids at least 1/16 of its choices.
    This is the exact numerical inequality giving m<11k. -/
theorem incomplete_cut_pow (k : Nat) (hk : 0 < k) :
    2^k * 15^(11*k) < 16^(11*k) := by
  rw [Nat.pow_mul, Nat.pow_mul, ← Nat.mul_pow]
  exact Nat.pow_lt_pow_left (by decide : 2*15^11 < 16^11) (by omega)

/-- Dyadic bound ensuring the complete cut can be taken with each
    side containing at least n/64 vertices. -/
theorem dyadic_cut (j : Nat) (hj : 13 ≤ j) :
    64*(276*(j+1)+4) ≤ 31*2^j := by
  obtain ⟨i,hi⟩ : ∃ i, j=13+i := ⟨j-13,by omega⟩
  subst j
  induction i with
  | zero => decide
  | succ i ih =>
    rw [show 13+(i+1)=(13+i)+1 by omega,Nat.pow_succ]
    omega

/-- Dyadic inequality used to bound the noncrossing path contribution. -/
theorem dyadic_error (j : Nat) (hj : 13 ≤ j) :
    192*(2*j+16) ≤ 2^j := by
  obtain ⟨i,hi⟩ : ∃ i, j=13+i := ⟨j-13,by omega⟩
  subst j
  induction i with
  | zero => decide
  | succ i ih =>
    rw [show 13+(i+1)=(13+i)+1 by omega,Nat.pow_succ]
    omega

theorem final_error : 24*400 < 3*2^14 := by decide

#print axioms step_upper
#print axioms first_gap
#print axioms score_upper
#print axioms composition_gap
#print axioms plain_gap
#print axioms opt_sum_score
#print axioms opt_parts
#print axioms opt_product
#print axioms opt_unique
#print axioms F_mod0
#print axioms F_mod1
#print axioms F_mod2
#print axioms opt_mod0
#print axioms opt_mod1
#print axioms opt_mod2
#print axioms missing_edge_gap
#print axioms residue_gap
#print axioms incomplete_cut_pow
#print axioms dyadic_cut
#print axioms dyadic_error
#print axioms final_error

end GeodesicExtremal34
