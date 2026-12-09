import Std
namespace HenonBitmap57

abbrev Point := Nat × Nat

def step (x : Point) : Point :=
  (x.2, (x.2*x.2+1+65537-x.1)%65537)

def inverse (x : Point) : Point :=
  ((x.1*x.1+1+65537-x.2)%65537, x.1)

def safeWalk (seed : Point) : Nat → Point → Option Point
  | 0, x => some x
  | n+1, x =>
    let y := step x
    if y == seed then none else safeWalk seed n y

theorem walk_join (seed x : Point) (n m : Nat) :
    safeWalk seed (n+m) x = (safeWalk seed n x).bind (safeWalk seed m) := by
  induction n generalizing x with
  | zero => simp [safeWalk]
  | succ n ih =>
    rw [Nat.succ_add]
    simp only [safeWalk]
    split <;> simp [ih]

theorem merge_walk (seed x y z : Point) (n m : Nat)
    (h : safeWalk seed n x = some y)
    (h' : safeWalk seed m y = some z) :
    safeWalk seed (n+m) x = some z := by
  rw [walk_join, h]
  exact h'

def iter : Nat → Point → Point
  | 0, x => x
  | n+1, x => iter n (step x)

theorem walk_state (seed x z : Point) (n : Nat)
    (h : safeWalk seed n x = some z) : iter n x = z := by
  induction n generalizing x with
  | zero => simpa [safeWalk, iter] using h
  | succ n ih =>
    simp only [safeWalk] at h
    split at h
    · contradiction
    · exact ih (step x) h

theorem walk_avoids (seed x z : Point) (n : Nat)
    (h : safeWalk seed n x = some z) :
    ∀ k, 0 < k → k ≤ n → iter k x ≠ seed := by
  induction n generalizing x with
  | zero => intro k hk hkn; omega
  | succ n ih =>
    simp only [safeWalk] at h
    split at h
    · contradiction
    · rename_i hne
      intro k hk hkn
      cases k with
      | zero => omega
      | succ k =>
        cases k with
        | zero =>
          simp [iter]
          exact fun hEq => hne (by simp [hEq])
        | succ k =>
          exact ih (step x) h (k+1) (by omega) (by omega)

theorem iter_succ_right (n : Nat) (x : Point) :
    iter (n+1) x = step (iter n x) := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih => exact ih (step x)

theorem period_from_walk (seed z : Point) (n : Nat)
    (h : safeWalk seed n seed = some z) (hclose : step z = seed) :
    iter (n+1) seed = seed ∧ ∀ k, 0 < k → k < n+1 → iter k seed ≠ seed := by
  constructor
  · rw [iter_succ_right, walk_state seed seed z n h, hclose]
  · intro k hk hkn
    exact walk_avoids seed seed z n h k hk (by omega)

def Valid (x : Point) : Prop := x.1 < 65537 ∧ x.2 < 65537

theorem step_valid (x : Point) (h : Valid x) : Valid (step x) := by
  exact ⟨h.2, Nat.mod_lt _ (by decide)⟩

theorem inverse_valid (x : Point) (h : Valid x) : Valid (inverse x) := by
  exact ⟨Nat.mod_lt _ (by decide), h.1⟩

theorem mod_sub_table (a b : Nat) (hb : b < 65537) :
    (a+65537-b)%65537 = (a%65537+65537-b)%65537 := by omega

theorem inverse_mod_sub (a b : Nat) (hb : b < 65537) :
    (a+65537-(a+65537-b)%65537)%65537 = b := by omega

theorem inv_step (x : Point) (h : Valid x) : inverse (step x) = x := by
  rcases x with ⟨a,b⟩
  simp only [Valid] at h
  simp only [step, inverse, Prod.mk.injEq, and_true]
  exact inverse_mod_sub (b*b+1) a h.1

theorem step_inv (x : Point) (h : Valid x) : step (inverse x) = x := by
  rcases x with ⟨a,b⟩
  simp only [Valid] at h
  simp only [step, inverse, Prod.mk.injEq, true_and]
  exact inverse_mod_sub (a*a+1) b h.2

def iterInv : Nat → Point → Point
  | 0, x => x
  | n+1, x => iterInv n (inverse x)

theorem iterInv_succ_right (n : Nat) (x : Point) :
    iterInv (n+1) x = inverse (iterInv n x) := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih => exact ih (inverse x)

theorem iter_valid (n : Nat) (x : Point) (h : Valid x) :
    Valid (iter n x) := by
  induction n generalizing x with
  | zero => exact h
  | succ n ih => exact ih (step x) (step_valid x h)

theorem iterInv_valid (n : Nat) (x : Point) (h : Valid x) :
    Valid (iterInv n x) := by
  induction n generalizing x with
  | zero => exact h
  | succ n ih => exact ih (inverse x) (inverse_valid x h)

theorem cancel_inv (n : Nat) (x : Point) (h : Valid x) :
    iter n (iterInv n x) = x := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih =>
    rw [iter_succ_right]
    change step (iter n (iterInv n (inverse x))) = x
    rw [ih (inverse x) (inverse_valid x h), step_inv x h]

theorem cancel_forward (n : Nat) (x : Point) (h : Valid x) :
    iterInv n (iter n x) = x := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih =>
    rw [iterInv_succ_right]
    change inverse (iterInv n (iter n (step x))) = x
    rw [ih (step x) (step_valid x h), inv_step x h]

theorem period_iff_inverse (n : Nat) (x : Point) (h : Valid x) :
    iter n x = x ↔ iterInv n x = x := by
  constructor
  · intro hn
    have hc := cancel_forward n x h
    rw [hn] at hc
    exact hc
  · intro hn
    have hc := cancel_inv n x h
    rw [hn] at hc
    exact hc

theorem invIter_add (n m : Nat) (x : Point) :
    iterInv (n+m) x = iterInv m (iterInv n x) := by
  induction n generalizing x with
  | zero => simp [iterInv]
  | succ n ih => rw [Nat.succ_add]; exact ih (inverse x)

theorem iterInv_inj (n : Nat) (x y : Point)
    (hx : Valid x) (hy : Valid y)
    (heq : iterInv n x = iterInv n y) : x = y := by
  have hc := congrArg (iter n) heq
  simpa only [cancel_inv n x hx, cancel_inv n y hy] using hc

/-- A first repeated inverse-orbit state cannot be a noninitial state:
    cancellation of i earlier steps produces an earlier seed return. -/
theorem inverse_repeat (i j : Nat) (x : Point) (hx : Valid x)
    (hij : i ≤ j) (heq : iterInv i x = iterInv j x) :
    iterInv (j-i) x = x := by
  have hj : j = (j-i)+i := by omega
  have heq' : iterInv i x = iterInv i (iterInv (j-i) x) := by
    calc
      iterInv i x = iterInv j x := heq
      _ = iterInv ((j-i)+i) x := by rw [← hj]
      _ = iterInv i (iterInv (j-i) x) := invIter_add _ _ _
  exact (iterInv_inj i x (iterInv (j-i) x) hx
    (iterInv_valid _ _ hx) heq').symm

/-- Earlier complete cycles are closed under the forward map.
    Thus inverse traversal from an unmarked seed cannot enter them. -/
theorem inverse_avoids_old (old : Point → Prop)
    (closed : ∀ x, Valid x → old x → old (step x))
    (x : Point) (hx : Valid x) (hnew : ¬ old x) (n : Nat) :
    ¬ old (iterInv n x) := by
  intro hn
  have propagate : ∀ (m : Nat) (y : Point), Valid y → old y → old (iter m y) := by
    intro m
    induction m with
    | zero => intro y hy ho; exact ho
    | succ m ih =>
      intro y hy ho
      exact ih (step y) (step_valid y hy) (closed y hy ho)
  have hc := propagate n (iterInv n x) (iterInv_valid n x hx) hn
  rw [cancel_inv n x hx] at hc
  exact hnew hc

def encode (x : Point) : Nat := x.1*65537+x.2

theorem encode_bound (x : Point) (h : Valid x) :
    encode x < 4295098369 := by
  rcases x with ⟨a,b⟩
  simp only [Valid,encode] at *
  omega

theorem encode_injective (x y : Point) (hx : Valid x) (hy : Valid y)
    (h : encode x = encode y) : x=y := by
  rcases x with ⟨a,b⟩
  rcases y with ⟨c,d⟩
  simp only [Valid,encode,Prod.mk.injEq] at *
  omega

theorem decode_encode (x : Point) (h : Valid x) :
    (encode x / 65537, encode x % 65537) = x := by
  rcases x with ⟨a,b⟩
  simp only [Valid,encode,Prod.mk.injEq] at *
  omega

theorem word_bit_bound (x : Point) (h : Valid x) :
    encode x / 64 < 67110913 ∧ encode x % 64 < 64 := by
  have hc := encode_bound x h
  omega

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem prime_trial : ∀ d : Fin 257, 2 ≤ d.val → 65537 % d.val ≠ 0 := by decide

theorem prime_factorization (a b : Nat) (h : a*b = 65537) : a=1 ∨ b=1 := by
  by_cases ha1 : a=1
  · exact Or.inl ha1
  by_cases hb1 : b=1
  · exact Or.inr hb1
  exfalso
  have ha : 2 ≤ a := by
    by_cases h0 : a=0
    · simp [h0] at h
    · omega
  have hb : 2 ≤ b := by
    by_cases h0 : b=0
    · simp [h0] at h
    · omega
  by_cases hasmall : a < 257
  · have hnot := prime_trial ⟨a,hasmall⟩ ha
    change 65537 % a ≠ 0 at hnot
    rw [← h, Nat.mul_mod_right] at hnot
    exact hnot rfl
  · have hbsmall : b < 257 := by
      by_cases hbs : b < 257
      · exact hbs
      · have ha' : 257 ≤ a := by omega
        have hb' : 257 ≤ b := by omega
        have hmul := Nat.mul_le_mul ha' hb'
        omega
    have hnot := prime_trial ⟨b,hbsmall⟩ hb
    change 65537 % b ≠ 0 at hnot
    rw [← h, Nat.mul_mod_left] at hnot
    exact hnot rfl

#print axioms mod_sub_table
#print axioms inv_step
#print axioms step_inv
#print axioms period_iff_inverse
#print axioms inverse_repeat
#print axioms inverse_avoids_old
#print axioms encode_bound
#print axioms encode_injective
#print axioms decode_encode
#print axioms word_bit_bound
#print axioms prime_factorization
#print axioms period_from_walk

end HenonBitmap57

namespace HenonBitmap57
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem segment_0 : safeWalk (8618, 8618) 1024 (8618, 8618) = some (42622, 713) := by rfl
theorem segment_1 : safeWalk (8618, 8618) 1024 (42622, 713) = some (61894, 64711) := by rfl
theorem segment_2 : safeWalk (8618, 8618) 1024 (61894, 64711) = some (2389, 27506) := by rfl
theorem segment_3 : safeWalk (8618, 8618) 1024 (2389, 27506) = some (65074, 33998) := by rfl
theorem segment_4 : safeWalk (8618, 8618) 1024 (65074, 33998) = some (54532, 60868) := by rfl
theorem segment_5 : safeWalk (8618, 8618) 1024 (54532, 60868) = some (64710, 18720) := by rfl
theorem segment_6 : safeWalk (8618, 8618) 1024 (64710, 18720) = some (60695, 56605) := by rfl
theorem segment_7 : safeWalk (8618, 8618) 1024 (60695, 56605) = some (58095, 1025) := by rfl
theorem segment_8 : safeWalk (8618, 8618) 1024 (58095, 1025) = some (49891, 27083) := by rfl
theorem segment_9 : safeWalk (8618, 8618) 1024 (49891, 27083) = some (4968, 52066) := by rfl
theorem segment_10 : safeWalk (8618, 8618) 1024 (4968, 52066) = some (38533, 3707) := by rfl
theorem segment_11 : safeWalk (8618, 8618) 1024 (38533, 3707) = some (27614, 7419) := by rfl
theorem segment_12 : safeWalk (8618, 8618) 1024 (27614, 7419) = some (33371, 24165) := by rfl
theorem segment_13 : safeWalk (8618, 8618) 1024 (33371, 24165) = some (4622, 51691) := by rfl
theorem segment_14 : safeWalk (8618, 8618) 1024 (4622, 51691) = some (14309, 59582) := by rfl
theorem segment_15 : safeWalk (8618, 8618) 1024 (14309, 59582) = some (22262, 4) := by rfl
theorem segment_16 : safeWalk (8618, 8618) 1024 (22262, 4) = some (26084, 21032) := by rfl
theorem segment_17 : safeWalk (8618, 8618) 1024 (26084, 21032) = some (3230, 3572) := by rfl
theorem segment_18 : safeWalk (8618, 8618) 1024 (3230, 3572) = some (35691, 19879) := by rfl
theorem segment_19 : safeWalk (8618, 8618) 1024 (35691, 19879) = some (31485, 52878) := by rfl
theorem segment_20 : safeWalk (8618, 8618) 1024 (31485, 52878) = some (20852, 28905) := by rfl
theorem segment_21 : safeWalk (8618, 8618) 1024 (20852, 28905) = some (17131, 12031) := by rfl
theorem segment_22 : safeWalk (8618, 8618) 1024 (17131, 12031) = some (12943, 60131) := by rfl
theorem segment_23 : safeWalk (8618, 8618) 1024 (12943, 60131) = some (1452, 44237) := by rfl
theorem segment_24 : safeWalk (8618, 8618) 1024 (1452, 44237) = some (59272, 17639) := by rfl
theorem segment_25 : safeWalk (8618, 8618) 1024 (59272, 17639) = some (41626, 17581) := by rfl
theorem segment_26 : safeWalk (8618, 8618) 1024 (41626, 17581) = some (43938, 64487) := by rfl
theorem segment_27 : safeWalk (8618, 8618) 1024 (43938, 64487) = some (61785, 9115) := by rfl
theorem segment_28 : safeWalk (8618, 8618) 1024 (61785, 9115) = some (38623, 39083) := by rfl
theorem segment_29 : safeWalk (8618, 8618) 1024 (38623, 39083) = some (29045, 63191) := by rfl
theorem segment_30 : safeWalk (8618, 8618) 1024 (29045, 63191) = some (8311, 9670) := by rfl
theorem segment_31 : safeWalk (8618, 8618) 1024 (8311, 9670) = some (7471, 53629) := by rfl
theorem segment_32 : safeWalk (8618, 8618) 1024 (7471, 53629) = some (33698, 40384) := by rfl
theorem segment_33 : safeWalk (8618, 8618) 1024 (33698, 40384) = some (38795, 65330) := by rfl
theorem segment_34 : safeWalk (8618, 8618) 1024 (38795, 65330) = some (63654, 29804) := by rfl
theorem segment_35 : safeWalk (8618, 8618) 1024 (63654, 29804) = some (33717, 46462) := by rfl
theorem segment_36 : safeWalk (8618, 8618) 1024 (33717, 46462) = some (36586, 34235) := by rfl
theorem segment_37 : safeWalk (8618, 8618) 1024 (36586, 34235) = some (38394, 35428) := by rfl
theorem segment_38 : safeWalk (8618, 8618) 1024 (38394, 35428) = some (2418, 18090) := by rfl
theorem segment_39 : safeWalk (8618, 8618) 1024 (2418, 18090) = some (24412, 56255) := by rfl
theorem segment_40 : safeWalk (8618, 8618) 1024 (24412, 56255) = some (49657, 34401) := by rfl
theorem segment_41 : safeWalk (8618, 8618) 1024 (49657, 34401) = some (45594, 14420) := by rfl
theorem segment_42 : safeWalk (8618, 8618) 1024 (45594, 14420) = some (65079, 59702) := by rfl
theorem segment_43 : safeWalk (8618, 8618) 1024 (65079, 59702) = some (50644, 50129) := by rfl
theorem segment_44 : safeWalk (8618, 8618) 1024 (50644, 50129) = some (4558, 31429) := by rfl
theorem segment_45 : safeWalk (8618, 8618) 1024 (4558, 31429) = some (55040, 51720) := by rfl
theorem segment_46 : safeWalk (8618, 8618) 1024 (55040, 51720) = some (47812, 949) := by rfl
theorem segment_47 : safeWalk (8618, 8618) 1024 (47812, 949) = some (59622, 19617) := by rfl
theorem segment_48 : safeWalk (8618, 8618) 1024 (59622, 19617) = some (29643, 4191) := by rfl
theorem segment_49 : safeWalk (8618, 8618) 1024 (29643, 4191) = some (40223, 54896) := by rfl
theorem segment_50 : safeWalk (8618, 8618) 1024 (40223, 54896) = some (6518, 57318) := by rfl
theorem segment_51 : safeWalk (8618, 8618) 1024 (6518, 57318) = some (44761, 40033) := by rfl
theorem segment_52 : safeWalk (8618, 8618) 1024 (44761, 40033) = some (27460, 61636) := by rfl
theorem segment_53 : safeWalk (8618, 8618) 1024 (27460, 61636) = some (34588, 22213) := by rfl
theorem segment_54 : safeWalk (8618, 8618) 1024 (34588, 22213) = some (19966, 44119) := by rfl
theorem segment_55 : safeWalk (8618, 8618) 1024 (19966, 44119) = some (44886, 56749) := by rfl
theorem segment_56 : safeWalk (8618, 8618) 1024 (44886, 56749) = some (60215, 47779) := by rfl
theorem segment_57 : safeWalk (8618, 8618) 1024 (60215, 47779) = some (62515, 12023) := by rfl
theorem segment_58 : safeWalk (8618, 8618) 1024 (62515, 12023) = some (58553, 51448) := by rfl
theorem segment_59 : safeWalk (8618, 8618) 1024 (58553, 51448) = some (23900, 55767) := by rfl
theorem segment_60 : safeWalk (8618, 8618) 1024 (23900, 55767) = some (30883, 16041) := by rfl
theorem segment_61 : safeWalk (8618, 8618) 1024 (30883, 16041) = some (61063, 10798) := by rfl
theorem segment_62 : safeWalk (8618, 8618) 1024 (61063, 10798) = some (55751, 539) := by rfl
theorem segment_63 : safeWalk (8618, 8618) 1024 (55751, 539) = some (63716, 56745) := by rfl
theorem segment_64 : safeWalk (8618, 8618) 1024 (63716, 56745) = some (58473, 9441) := by rfl
theorem segment_65 : safeWalk (8618, 8618) 1024 (58473, 9441) = some (30971, 44314) := by rfl
theorem segment_66 : safeWalk (8618, 8618) 1024 (30971, 44314) = some (62905, 26776) := by rfl
theorem segment_67 : safeWalk (8618, 8618) 1024 (62905, 26776) = some (51099, 36470) := by rfl
theorem segment_68 : safeWalk (8618, 8618) 1024 (51099, 36470) = some (1033, 52264) := by rfl
theorem segment_69 : safeWalk (8618, 8618) 1024 (1033, 52264) = some (47566, 41942) := by rfl
theorem segment_70 : safeWalk (8618, 8618) 1024 (47566, 41942) = some (62145, 34837) := by rfl
theorem segment_71 : safeWalk (8618, 8618) 1024 (62145, 34837) = some (5837, 20461) := by rfl
theorem segment_72 : safeWalk (8618, 8618) 1024 (5837, 20461) = some (45292, 19697) := by rfl
theorem segment_73 : safeWalk (8618, 8618) 1024 (45292, 19697) = some (49835, 62209) := by rfl
theorem segment_74 : safeWalk (8618, 8618) 1024 (49835, 62209) = some (5583, 48535) := by rfl
theorem segment_75 : safeWalk (8618, 8618) 1024 (5583, 48535) = some (63624, 48918) := by rfl
theorem segment_76 : safeWalk (8618, 8618) 1024 (63624, 48918) = some (8811, 18904) := by rfl
theorem segment_77 : safeWalk (8618, 8618) 1024 (8811, 18904) = some (52973, 18740) := by rfl
theorem segment_78 : safeWalk (8618, 8618) 1024 (52973, 18740) = some (38683, 65300) := by rfl
theorem segment_79 : safeWalk (8618, 8618) 1024 (38683, 65300) = some (65265, 7952) := by rfl
theorem segment_80 : safeWalk (8618, 8618) 1024 (65265, 7952) = some (56453, 22037) := by rfl
theorem segment_81 : safeWalk (8618, 8618) 1024 (56453, 22037) = some (15759, 50577) := by rfl
theorem segment_82 : safeWalk (8618, 8618) 1024 (15759, 50577) = some (61412, 34870) := by rfl
theorem segment_83 : safeWalk (8618, 8618) 1024 (61412, 34870) = some (9588, 13666) := by rfl
theorem segment_84 : safeWalk (8618, 8618) 1024 (9588, 13666) = some (20370, 5985) := by rfl
theorem segment_85 : safeWalk (8618, 8618) 1024 (20370, 5985) = some (32004, 58134) := by rfl
theorem segment_86 : safeWalk (8618, 8618) 1024 (32004, 58134) = some (53656, 8684) := by rfl
theorem segment_87 : safeWalk (8618, 8618) 1024 (53656, 8684) = some (4867, 4613) := by rfl
theorem segment_88 : safeWalk (8618, 8618) 1024 (4867, 4613) = some (58880, 32666) := by rfl
theorem segment_89 : safeWalk (8618, 8618) 1024 (58880, 32666) = some (10115, 51211) := by rfl
theorem segment_90 : safeWalk (8618, 8618) 1024 (10115, 51211) = some (41363, 26381) := by rfl
theorem segment_91 : safeWalk (8618, 8618) 1024 (41363, 26381) = some (61491, 17472) := by rfl
theorem segment_92 : safeWalk (8618, 8618) 1024 (61491, 17472) = some (13784, 49891) := by rfl
theorem segment_93 : safeWalk (8618, 8618) 1024 (13784, 49891) = some (56232, 15220) := by rfl
theorem segment_94 : safeWalk (8618, 8618) 1024 (56232, 15220) = some (4234, 6421) := by rfl
theorem segment_95 : safeWalk (8618, 8618) 1024 (4234, 6421) = some (2307, 44951) := by rfl
theorem segment_96 : safeWalk (8618, 8618) 1024 (2307, 44951) = some (43964, 533) := by rfl
theorem segment_97 : safeWalk (8618, 8618) 1024 (43964, 533) = some (8017, 9904) := by rfl
theorem segment_98 : safeWalk (8618, 8618) 1024 (8017, 9904) = some (13344, 32145) := by rfl
theorem segment_99 : safeWalk (8618, 8618) 1024 (13344, 32145) = some (7645, 9497) := by rfl
theorem segment_100 : safeWalk (8618, 8618) 1024 (7645, 9497) = some (53369, 59948) := by rfl
theorem segment_101 : safeWalk (8618, 8618) 1024 (53369, 59948) = some (14178, 61751) := by rfl
theorem segment_102 : safeWalk (8618, 8618) 1024 (14178, 61751) = some (60252, 50678) := by rfl
theorem segment_103 : safeWalk (8618, 8618) 1024 (60252, 50678) = some (24184, 24046) := by rfl
theorem segment_104 : safeWalk (8618, 8618) 1024 (24184, 24046) = some (6740, 38154) := by rfl
theorem segment_105 : safeWalk (8618, 8618) 1024 (6740, 38154) = some (18231, 18850) := by rfl
theorem segment_106 : safeWalk (8618, 8618) 1024 (18231, 18850) = some (34146, 23270) := by rfl
theorem segment_107 : safeWalk (8618, 8618) 1024 (34146, 23270) = some (32051, 63054) := by rfl
theorem segment_108 : safeWalk (8618, 8618) 1024 (32051, 63054) = some (27884, 48290) := by rfl
theorem segment_109 : safeWalk (8618, 8618) 1024 (27884, 48290) = some (60775, 23628) := by rfl
theorem segment_110 : safeWalk (8618, 8618) 1024 (60775, 23628) = some (49620, 33873) := by rfl
theorem segment_111 : safeWalk (8618, 8618) 1024 (49620, 33873) = some (7991, 13474) := by rfl
theorem segment_112 : safeWalk (8618, 8618) 1024 (7991, 13474) = some (56522, 53567) := by rfl
theorem segment_113 : safeWalk (8618, 8618) 1024 (56522, 53567) = some (55807, 42602) := by rfl
theorem segment_114 : safeWalk (8618, 8618) 1024 (55807, 42602) = some (42983, 29178) := by rfl
theorem segment_115 : safeWalk (8618, 8618) 1024 (42983, 29178) = some (35322, 33750) := by rfl
theorem segment_116 : safeWalk (8618, 8618) 1024 (35322, 33750) = some (42254, 19894) := by rfl
theorem segment_117 : safeWalk (8618, 8618) 1024 (42254, 19894) = some (6783, 28357) := by rfl
theorem segment_118 : safeWalk (8618, 8618) 1024 (6783, 28357) = some (54968, 56480) := by rfl
theorem segment_119 : safeWalk (8618, 8618) 1024 (54968, 56480) = some (11821, 2286) := by rfl
theorem segment_120 : safeWalk (8618, 8618) 1024 (11821, 2286) = some (40067, 41878) := by rfl
theorem segment_121 : safeWalk (8618, 8618) 1024 (40067, 41878) = some (38875, 64135) := by rfl
theorem segment_122 : safeWalk (8618, 8618) 1024 (38875, 64135) = some (11716, 8629) := by rfl
theorem segment_123 : safeWalk (8618, 8618) 1024 (11716, 8629) = some (15653, 41363) := by rfl
theorem segment_124 : safeWalk (8618, 8618) 1024 (15653, 41363) = some (33623, 64541) := by rfl
theorem segment_125 : safeWalk (8618, 8618) 1024 (33623, 64541) = some (26437, 12845) := by rfl
theorem segment_126 : safeWalk (8618, 8618) 1024 (26437, 12845) = some (60652, 5448) := by rfl
theorem segment_127 : safeWalk (8618, 8618) 1024 (60652, 5448) = some (39900, 30957) := by rfl
theorem segment_128 : safeWalk (8618, 8618) 1024 (39900, 30957) = some (53659, 39765) := by rfl
theorem segment_129 : safeWalk (8618, 8618) 1024 (53659, 39765) = some (53614, 8627) := by rfl
theorem segment_130 : safeWalk (8618, 8618) 1024 (53614, 8627) = some (53342, 31640) := by rfl
theorem segment_131 : safeWalk (8618, 8618) 1024 (53342, 31640) = some (32537, 25996) := by rfl
theorem segment_132 : safeWalk (8618, 8618) 1024 (32537, 25996) = some (59414, 23678) := by rfl
theorem segment_133 : safeWalk (8618, 8618) 1024 (59414, 23678) = some (22919, 44553) := by rfl
theorem segment_134 : safeWalk (8618, 8618) 1024 (22919, 44553) = some (19409, 26325) := by rfl
theorem segment_135 : safeWalk (8618, 8618) 1024 (19409, 26325) = some (29520, 26709) := by rfl
theorem segment_136 : safeWalk (8618, 8618) 1024 (29520, 26709) = some (11238, 53117) := by rfl
theorem segment_137 : safeWalk (8618, 8618) 1024 (11238, 53117) = some (11937, 9448) := by rfl
theorem segment_138 : safeWalk (8618, 8618) 1024 (11937, 9448) = some (9402, 1009) := by rfl
theorem segment_139 : safeWalk (8618, 8618) 1024 (9402, 1009) = some (48832, 38358) := by rfl
theorem segment_140 : safeWalk (8618, 8618) 1024 (48832, 38358) = some (45898, 49718) := by rfl
theorem segment_141 : safeWalk (8618, 8618) 1024 (45898, 49718) = some (45606, 60355) := by rfl
theorem segment_142 : safeWalk (8618, 8618) 1024 (45606, 60355) = some (16709, 7388) := by rfl
theorem segment_143 : safeWalk (8618, 8618) 1024 (16709, 7388) = some (40914, 14635) := by rfl
theorem segment_144 : safeWalk (8618, 8618) 1024 (40914, 14635) = some (4498, 5187) := by rfl
theorem segment_145 : safeWalk (8618, 8618) 1024 (4498, 5187) = some (37135, 21690) := by rfl
theorem segment_146 : safeWalk (8618, 8618) 1024 (37135, 21690) = some (2193, 3059) := by rfl
theorem segment_147 : safeWalk (8618, 8618) 1024 (2193, 3059) = some (27131, 35655) := by rfl
theorem segment_148 : safeWalk (8618, 8618) 1024 (27131, 35655) = some (13777, 29648) := by rfl
theorem segment_149 : safeWalk (8618, 8618) 1024 (13777, 29648) = some (61244, 27367) := by rfl
theorem segment_150 : safeWalk (8618, 8618) 1024 (61244, 27367) = some (39993, 3637) := by rfl
theorem segment_151 : safeWalk (8618, 8618) 1024 (39993, 3637) = some (5822, 43186) := by rfl
theorem segment_152 : safeWalk (8618, 8618) 1024 (5822, 43186) = some (7956, 63451) := by rfl
theorem segment_153 : safeWalk (8618, 8618) 1024 (7956, 63451) = some (43981, 42658) := by rfl
theorem segment_154 : safeWalk (8618, 8618) 1024 (43981, 42658) = some (47514, 25782) := by rfl
theorem segment_155 : safeWalk (8618, 8618) 1024 (47514, 25782) = some (33892, 46344) := by rfl
theorem segment_156 : safeWalk (8618, 8618) 1024 (33892, 46344) = some (10217, 7853) := by rfl
theorem segment_157 : safeWalk (8618, 8618) 1024 (10217, 7853) = some (32649, 9793) := by rfl
theorem segment_158 : safeWalk (8618, 8618) 1024 (32649, 9793) = some (54378, 25312) := by rfl
theorem segment_159 : safeWalk (8618, 8618) 1024 (54378, 25312) = some (36163, 60481) := by rfl
theorem segment_160 : safeWalk (8618, 8618) 1024 (36163, 60481) = some (5347, 61366) := by rfl
theorem segment_161 : safeWalk (8618, 8618) 1024 (5347, 61366) = some (28387, 37907) := by rfl
theorem segment_162 : safeWalk (8618, 8618) 1024 (28387, 37907) = some (21555, 60225) := by rfl
theorem segment_163 : safeWalk (8618, 8618) 1024 (21555, 60225) = some (19120, 48791) := by rfl
theorem segment_164 : safeWalk (8618, 8618) 1024 (19120, 48791) = some (57422, 42418) := by rfl
theorem segment_165 : safeWalk (8618, 8618) 1024 (57422, 42418) = some (22280, 65272) := by rfl
theorem segment_166 : safeWalk (8618, 8618) 1024 (22280, 65272) = some (43623, 13691) := by rfl
theorem segment_167 : safeWalk (8618, 8618) 1024 (43623, 13691) = some (47998, 53604) := by rfl
theorem segment_168 : safeWalk (8618, 8618) 1024 (47998, 53604) = some (55560, 54960) := by rfl
theorem segment_169 : safeWalk (8618, 8618) 1024 (55560, 54960) = some (8695, 62513) := by rfl
theorem segment_170 : safeWalk (8618, 8618) 1024 (8695, 62513) = some (51289, 26938) := by rfl
theorem segment_171 : safeWalk (8618, 8618) 1024 (51289, 26938) = some (44989, 49610) := by rfl
theorem segment_172 : safeWalk (8618, 8618) 1024 (44989, 49610) = some (53093, 36128) := by rfl
theorem segment_173 : safeWalk (8618, 8618) 1024 (53093, 36128) = some (11104, 65469) := by rfl
theorem segment_174 : safeWalk (8618, 8618) 1024 (11104, 65469) = some (16800, 47900) := by rfl
theorem segment_175 : safeWalk (8618, 8618) 1024 (16800, 47900) = some (30018, 22467) := by rfl
theorem segment_176 : safeWalk (8618, 8618) 1024 (30018, 22467) = some (7952, 39100) := by rfl
theorem segment_177 : safeWalk (8618, 8618) 1024 (7952, 39100) = some (11438, 63879) := by rfl
theorem segment_178 : safeWalk (8618, 8618) 1024 (11438, 63879) = some (2972, 2871) := by rfl
theorem segment_179 : safeWalk (8618, 8618) 1024 (2972, 2871) = some (34358, 26226) := by rfl
theorem segment_180 : safeWalk (8618, 8618) 1024 (34358, 26226) = some (38223, 40053) := by rfl
theorem segment_181 : safeWalk (8618, 8618) 1024 (38223, 40053) = some (3134, 32806) := by rfl
theorem segment_182 : safeWalk (8618, 8618) 1024 (3134, 32806) = some (37959, 32650) := by rfl
theorem segment_183 : safeWalk (8618, 8618) 1024 (37959, 32650) = some (34167, 59153) := by rfl
theorem segment_184 : safeWalk (8618, 8618) 1024 (34167, 59153) = some (43053, 42568) := by rfl
theorem segment_185 : safeWalk (8618, 8618) 1024 (43053, 42568) = some (23163, 48198) := by rfl
theorem segment_186 : safeWalk (8618, 8618) 1024 (23163, 48198) = some (22444, 32832) := by rfl
theorem segment_187 : safeWalk (8618, 8618) 1024 (22444, 32832) = some (49646, 52075) := by rfl
theorem segment_188 : safeWalk (8618, 8618) 1024 (49646, 52075) = some (9061, 59014) := by rfl
theorem segment_189 : safeWalk (8618, 8618) 1024 (9061, 59014) = some (7113, 12971) := by rfl
theorem segment_190 : safeWalk (8618, 8618) 1024 (7113, 12971) = some (18505, 33554) := by rfl
theorem segment_191 : safeWalk (8618, 8618) 1024 (18505, 33554) = some (3985, 64809) := by rfl
theorem segment_192 : safeWalk (8618, 8618) 1024 (3985, 64809) = some (47532, 60489) := by rfl
theorem segment_193 : safeWalk (8618, 8618) 1024 (47532, 60489) = some (23407, 45382) := by rfl
theorem segment_194 : safeWalk (8618, 8618) 1024 (23407, 45382) = some (38164, 56590) := by rfl
theorem segment_195 : safeWalk (8618, 8618) 1024 (38164, 56590) = some (29221, 64996) := by rfl
theorem segment_196 : safeWalk (8618, 8618) 1024 (29221, 64996) = some (45284, 12395) := by rfl
theorem segment_197 : safeWalk (8618, 8618) 1024 (45284, 12395) = some (13533, 16896) := by rfl
theorem segment_198 : safeWalk (8618, 8618) 1024 (13533, 16896) = some (22548, 38118) := by rfl
theorem segment_199 : safeWalk (8618, 8618) 1024 (22548, 38118) = some (57226, 4433) := by rfl
theorem segment_200 : safeWalk (8618, 8618) 1024 (57226, 4433) = some (15896, 23973) := by rfl
theorem segment_201 : safeWalk (8618, 8618) 1024 (15896, 23973) = some (29886, 12037) := by rfl
theorem segment_202 : safeWalk (8618, 8618) 1024 (29886, 12037) = some (11687, 29153) := by rfl
theorem segment_203 : safeWalk (8618, 8618) 1024 (11687, 29153) = some (51713, 37475) := by rfl
theorem segment_204 : safeWalk (8618, 8618) 1024 (51713, 37475) = some (25699, 23894) := by rfl
theorem segment_205 : safeWalk (8618, 8618) 1024 (25699, 23894) = some (1078, 21125) := by rfl
theorem segment_206 : safeWalk (8618, 8618) 1024 (1078, 21125) = some (44157, 33767) := by rfl
theorem segment_207 : safeWalk (8618, 8618) 1024 (44157, 33767) = some (52368, 47349) := by rfl
theorem segment_208 : safeWalk (8618, 8618) 1024 (52368, 47349) = some (2131, 1532) := by rfl
theorem segment_209 : safeWalk (8618, 8618) 1024 (2131, 1532) = some (32487, 57204) := by rfl
theorem segment_210 : safeWalk (8618, 8618) 1024 (32487, 57204) = some (49088, 53130) := by rfl
theorem segment_211 : safeWalk (8618, 8618) 1024 (49088, 53130) = some (21522, 42034) := by rfl
theorem segment_212 : safeWalk (8618, 8618) 1024 (21522, 42034) = some (61284, 65159) := by rfl
theorem segment_213 : safeWalk (8618, 8618) 1024 (61284, 65159) = some (61692, 30451) := by rfl
theorem segment_214 : safeWalk (8618, 8618) 1024 (61692, 30451) = some (29573, 19705) := by rfl
theorem segment_215 : safeWalk (8618, 8618) 1024 (29573, 19705) = some (45707, 19122) := by rfl
theorem segment_216 : safeWalk (8618, 8618) 1024 (45707, 19122) = some (25820, 2545) := by rfl
theorem segment_217 : safeWalk (8618, 8618) 1024 (25820, 2545) = some (579, 36554) := by rfl
theorem segment_218 : safeWalk (8618, 8618) 1024 (579, 36554) = some (36795, 43477) := by rfl
theorem segment_219 : safeWalk (8618, 8618) 1024 (36795, 43477) = some (25922, 34846) := by rfl
theorem segment_220 : safeWalk (8618, 8618) 1024 (25922, 34846) = some (59973, 3792) := by rfl
theorem segment_221 : safeWalk (8618, 8618) 1024 (59973, 3792) = some (50435, 32892) := by rfl
theorem segment_222 : safeWalk (8618, 8618) 1024 (50435, 32892) = some (64293, 17504) := by rfl
theorem segment_223 : safeWalk (8618, 8618) 1024 (64293, 17504) = some (10856, 53452) := by rfl
theorem segment_224 : safeWalk (8618, 8618) 1024 (10856, 53452) = some (1556, 41229) := by rfl
theorem segment_225 : safeWalk (8618, 8618) 1024 (1556, 41229) = some (30149, 42450) := by rfl
theorem segment_226 : safeWalk (8618, 8618) 1024 (30149, 42450) = some (48824, 34793) := by rfl
theorem segment_227 : safeWalk (8618, 8618) 1024 (48824, 34793) = some (44383, 14600) := by rfl
theorem segment_228 : safeWalk (8618, 8618) 1024 (44383, 14600) = some (16729, 62516) := by rfl
theorem segment_229 : safeWalk (8618, 8618) 1024 (16729, 62516) = some (8049, 59989) := by rfl
theorem segment_230 : safeWalk (8618, 8618) 1024 (8049, 59989) = some (56173, 18914) := by rfl
theorem segment_231 : safeWalk (8618, 8618) 1024 (56173, 18914) = some (37881, 32816) := by rfl
theorem segment_232 : safeWalk (8618, 8618) 1024 (37881, 32816) = some (38339, 10747) := by rfl
theorem segment_233 : safeWalk (8618, 8618) 1024 (38339, 10747) = some (297, 44873) := by rfl
theorem segment_234 : safeWalk (8618, 8618) 1024 (297, 44873) = some (38879, 34043) := by rfl
theorem segment_235 : safeWalk (8618, 8618) 1024 (38879, 34043) = some (64091, 6951) := by rfl
theorem segment_236 : safeWalk (8618, 8618) 1024 (64091, 6951) = some (39430, 27358) := by rfl
theorem segment_237 : safeWalk (8618, 8618) 1024 (39430, 27358) = some (5787, 17584) := by rfl
theorem segment_238 : safeWalk (8618, 8618) 1024 (5787, 17584) = some (43361, 39205) := by rfl
theorem segment_239 : safeWalk (8618, 8618) 1024 (43361, 39205) = some (18659, 14544) := by rfl
theorem segment_240 : safeWalk (8618, 8618) 1024 (18659, 14544) = some (43056, 57688) := by rfl
theorem segment_241 : safeWalk (8618, 8618) 1024 (43056, 57688) = some (34919, 61499) := by rfl
theorem segment_242 : safeWalk (8618, 8618) 1024 (34919, 61499) = some (20330, 30522) := by rfl
theorem segment_243 : safeWalk (8618, 8618) 1024 (20330, 30522) = some (44510, 41312) := by rfl
theorem segment_244 : safeWalk (8618, 8618) 1024 (44510, 41312) = some (14955, 57566) := by rfl
theorem segment_245 : safeWalk (8618, 8618) 1024 (14955, 57566) = some (30981, 38280) := by rfl
theorem segment_246 : safeWalk (8618, 8618) 1024 (30981, 38280) = some (12752, 19554) := by rfl
theorem segment_247 : safeWalk (8618, 8618) 1024 (12752, 19554) = some (729, 464) := by rfl
theorem segment_248 : safeWalk (8618, 8618) 1024 (729, 464) = some (56838, 35151) := by rfl
theorem segment_249 : safeWalk (8618, 8618) 1024 (56838, 35151) = some (52842, 1534) := by rfl
theorem segment_250 : safeWalk (8618, 8618) 1024 (52842, 1534) = some (29313, 700) := by rfl
theorem segment_251 : safeWalk (8618, 8618) 1024 (29313, 700) = some (14141, 44890) := by rfl
theorem segment_252 : safeWalk (8618, 8618) 1024 (14141, 44890) = some (35645, 7302) := by rfl
theorem segment_253 : safeWalk (8618, 8618) 1024 (35645, 7302) = some (43688, 39612) := by rfl
theorem segment_254 : safeWalk (8618, 8618) 1024 (43688, 39612) = some (15591, 36542) := by rfl
theorem segment_255 : safeWalk (8618, 8618) 1024 (15591, 36542) = some (41357, 8164) := by rfl
theorem segment_256 : safeWalk (8618, 8618) 1024 (41357, 8164) = some (22419, 58228) := by rfl
theorem segment_257 : safeWalk (8618, 8618) 1024 (22419, 58228) = some (58269, 33990) := by rfl
theorem segment_258 : safeWalk (8618, 8618) 1024 (58269, 33990) = some (3513, 34483) := by rfl
theorem segment_259 : safeWalk (8618, 8618) 1024 (3513, 34483) = some (2517, 33566) := by rfl
theorem segment_260 : safeWalk (8618, 8618) 1024 (2517, 33566) = some (23622, 8419) := by rfl
theorem segment_261 : safeWalk (8618, 8618) 1024 (23622, 8419) = some (42000, 21998) := by rfl
theorem segment_262 : safeWalk (8618, 8618) 1024 (42000, 21998) = some (432, 25749) := by rfl
theorem segment_263 : safeWalk (8618, 8618) 1024 (432, 25749) = some (5887, 1474) := by rfl
theorem segment_264 : safeWalk (8618, 8618) 1024 (5887, 1474) = some (42291, 51336) := by rfl
theorem segment_265 : safeWalk (8618, 8618) 1024 (42291, 51336) = some (17005, 41655) := by rfl
theorem segment_266 : safeWalk (8618, 8618) 1024 (17005, 41655) = some (7707, 22007) := by rfl
theorem segment_267 : safeWalk (8618, 8618) 1024 (7707, 22007) = some (9265, 57047) := by rfl
theorem segment_268 : safeWalk (8618, 8618) 1024 (9265, 57047) = some (58759, 30634) := by rfl
theorem segment_269 : safeWalk (8618, 8618) 1024 (58759, 30634) = some (5716, 52580) := by rfl
theorem segment_270 : safeWalk (8618, 8618) 1024 (5716, 52580) = some (25014, 45252) := by rfl
theorem segment_271 : safeWalk (8618, 8618) 1024 (25014, 45252) = some (25488, 46586) := by rfl
theorem segment_272 : safeWalk (8618, 8618) 1024 (25488, 46586) = some (20452, 3267) := by rfl
theorem segment_273 : safeWalk (8618, 8618) 1024 (20452, 3267) = some (39135, 20744) := by rfl
theorem segment_274 : safeWalk (8618, 8618) 1024 (39135, 20744) = some (37266, 9862) := by rfl
theorem segment_275 : safeWalk (8618, 8618) 1024 (37266, 9862) = some (4457, 15351) := by rfl
theorem segment_276 : safeWalk (8618, 8618) 1024 (4457, 15351) = some (37781, 16573) := by rfl
theorem segment_277 : safeWalk (8618, 8618) 1024 (37781, 16573) = some (21727, 2192) := by rfl
theorem segment_278 : safeWalk (8618, 8618) 1024 (21727, 2192) = some (32190, 26513) := by rfl
theorem segment_279 : safeWalk (8618, 8618) 1024 (32190, 26513) = some (7429, 48913) := by rfl
theorem segment_280 : safeWalk (8618, 8618) 1024 (7429, 48913) = some (13336, 48860) := by rfl
theorem segment_281 : safeWalk (8618, 8618) 1024 (13336, 48860) = some (11031, 47169) := by rfl
theorem segment_282 : safeWalk (8618, 8618) 1024 (11031, 47169) = some (55645, 37768) := by rfl
theorem segment_283 : safeWalk (8618, 8618) 1024 (55645, 37768) = some (48045, 28256) := by rfl
theorem segment_284 : safeWalk (8618, 8618) 1024 (48045, 28256) = some (24327, 48471) := by rfl
theorem segment_285 : safeWalk (8618, 8618) 1024 (24327, 48471) = some (20740, 47955) := by rfl
theorem segment_286 : safeWalk (8618, 8618) 1024 (20740, 47955) = some (42825, 12939) := by rfl
theorem segment_287 : safeWalk (8618, 8618) 1024 (42825, 12939) = some (7509, 50756) := by rfl
theorem segment_288 : safeWalk (8618, 8618) 1024 (7509, 50756) = some (236, 17990) := by rfl
theorem segment_289 : safeWalk (8618, 8618) 1024 (236, 17990) = some (60045, 57420) := by rfl
theorem segment_290 : safeWalk (8618, 8618) 1024 (60045, 57420) = some (17106, 61304) := by rfl
theorem segment_291 : safeWalk (8618, 8618) 1024 (17106, 61304) = some (25564, 8695) := by rfl
theorem segment_292 : safeWalk (8618, 8618) 1024 (25564, 8695) = some (29441, 47997) := by rfl
theorem segment_293 : safeWalk (8618, 8618) 1024 (29441, 47997) = some (12479, 15738) := by rfl
theorem segment_294 : safeWalk (8618, 8618) 1024 (12479, 15738) = some (17071, 30415) := by rfl
theorem segment_295 : safeWalk (8618, 8618) 1024 (17071, 30415) = some (23285, 13793) := by rfl
theorem segment_296 : safeWalk (8618, 8618) 1024 (23285, 13793) = some (22252, 17189) := by rfl
theorem segment_297 : safeWalk (8618, 8618) 1024 (22252, 17189) = some (51743, 20957) := by rfl
theorem segment_298 : safeWalk (8618, 8618) 1024 (51743, 20957) = some (51076, 948) := by rfl
theorem segment_299 : safeWalk (8618, 8618) 1024 (51076, 948) = some (28057, 56671) := by rfl
theorem segment_300 : safeWalk (8618, 8618) 1024 (28057, 56671) = some (38098, 25488) := by rfl
theorem segment_301 : safeWalk (8618, 8618) 1024 (38098, 25488) = some (57131, 59850) := by rfl
theorem segment_302 : safeWalk (8618, 8618) 1024 (57131, 59850) = some (38765, 58163) := by rfl
theorem segment_303 : safeWalk (8618, 8618) 1024 (38765, 58163) = some (28679, 26707) := by rfl
theorem segment_304 : safeWalk (8618, 8618) 1024 (28679, 26707) = some (39415, 17318) := by rfl
theorem segment_305 : safeWalk (8618, 8618) 1024 (39415, 17318) = some (13465, 5481) := by rfl
theorem segment_306 : safeWalk (8618, 8618) 1024 (13465, 5481) = some (46395, 4633) := by rfl
theorem segment_307 : safeWalk (8618, 8618) 1024 (46395, 4633) = some (14362, 61844) := by rfl
theorem segment_308 : safeWalk (8618, 8618) 1024 (14362, 61844) = some (60605, 9170) := by rfl
theorem segment_309 : safeWalk (8618, 8618) 1024 (60605, 9170) = some (49217, 15371) := by rfl
theorem segment_310 : safeWalk (8618, 8618) 1024 (49217, 15371) = some (11814, 65443) := by rfl
theorem segment_311 : safeWalk (8618, 8618) 1024 (11814, 65443) = some (35717, 55643) := by rfl
theorem segment_312 : safeWalk (8618, 8618) 1024 (35717, 55643) = some (18523, 45104) := by rfl
theorem segment_313 : safeWalk (8618, 8618) 1024 (18523, 45104) = some (56058, 24820) := by rfl
theorem segment_314 : safeWalk (8618, 8618) 1024 (56058, 24820) = some (60703, 58783) := by rfl
theorem segment_315 : safeWalk (8618, 8618) 1024 (60703, 58783) = some (55759, 45245) := by rfl
theorem segment_316 : safeWalk (8618, 8618) 1024 (55759, 45245) = some (27004, 12004) := by rfl
theorem segment_317 : safeWalk (8618, 8618) 1024 (27004, 12004) = some (1691, 14859) := by rfl
theorem segment_318 : safeWalk (8618, 8618) 1024 (1691, 14859) = some (65110, 24940) := by rfl
theorem segment_319 : safeWalk (8618, 8618) 1024 (65110, 24940) = some (61372, 3402) := by rfl
theorem segment_320 : safeWalk (8618, 8618) 1024 (61372, 3402) = some (11848, 40152) := by rfl
theorem segment_321 : safeWalk (8618, 8618) 1024 (11848, 40152) = some (57558, 14367) := by rfl
theorem segment_322 : safeWalk (8618, 8618) 1024 (57558, 14367) = some (4835, 4003) := by rfl
theorem segment_323 : safeWalk (8618, 8618) 1024 (4835, 4003) = some (57281, 38010) := by rfl
theorem segment_324 : safeWalk (8618, 8618) 1024 (57281, 38010) = some (27561, 39969) := by rfl
theorem segment_325 : safeWalk (8618, 8618) 1024 (27561, 39969) = some (419, 62472) := by rfl
theorem segment_326 : safeWalk (8618, 8618) 1024 (419, 62472) = some (30416, 31810) := by rfl
theorem segment_327 : safeWalk (8618, 8618) 668 (30416, 31810) = some (0, 139) := by rfl
theorem merged_0 : safeWalk (8618, 8618) 2048 (8618, 8618) = some (61894, 64711) :=
  merge_walk (8618, 8618) (8618, 8618) (42622, 713) (61894, 64711) 1024 1024 segment_0 segment_1
theorem merged_1 : safeWalk (8618, 8618) 2048 (2389, 27506) = some (54532, 60868) :=
  merge_walk (8618, 8618) (2389, 27506) (65074, 33998) (54532, 60868) 1024 1024 segment_3 segment_4
theorem merged_2 : safeWalk (8618, 8618) 3072 (61894, 64711) = some (54532, 60868) :=
  merge_walk (8618, 8618) (61894, 64711) (2389, 27506) (54532, 60868) 1024 2048 segment_2 merged_1
theorem merged_3 : safeWalk (8618, 8618) 5120 (8618, 8618) = some (54532, 60868) :=
  merge_walk (8618, 8618) (8618, 8618) (61894, 64711) (54532, 60868) 2048 3072 merged_0 merged_2
theorem merged_4 : safeWalk (8618, 8618) 2048 (54532, 60868) = some (60695, 56605) :=
  merge_walk (8618, 8618) (54532, 60868) (64710, 18720) (60695, 56605) 1024 1024 segment_5 segment_6
theorem merged_5 : safeWalk (8618, 8618) 2048 (58095, 1025) = some (4968, 52066) :=
  merge_walk (8618, 8618) (58095, 1025) (49891, 27083) (4968, 52066) 1024 1024 segment_8 segment_9
theorem merged_6 : safeWalk (8618, 8618) 3072 (60695, 56605) = some (4968, 52066) :=
  merge_walk (8618, 8618) (60695, 56605) (58095, 1025) (4968, 52066) 1024 2048 segment_7 merged_5
theorem merged_7 : safeWalk (8618, 8618) 5120 (54532, 60868) = some (4968, 52066) :=
  merge_walk (8618, 8618) (54532, 60868) (60695, 56605) (4968, 52066) 2048 3072 merged_4 merged_6
theorem merged_8 : safeWalk (8618, 8618) 10240 (8618, 8618) = some (4968, 52066) :=
  merge_walk (8618, 8618) (8618, 8618) (54532, 60868) (4968, 52066) 5120 5120 merged_3 merged_7
theorem merged_9 : safeWalk (8618, 8618) 2048 (4968, 52066) = some (27614, 7419) :=
  merge_walk (8618, 8618) (4968, 52066) (38533, 3707) (27614, 7419) 1024 1024 segment_10 segment_11
theorem merged_10 : safeWalk (8618, 8618) 2048 (33371, 24165) = some (14309, 59582) :=
  merge_walk (8618, 8618) (33371, 24165) (4622, 51691) (14309, 59582) 1024 1024 segment_13 segment_14
theorem merged_11 : safeWalk (8618, 8618) 3072 (27614, 7419) = some (14309, 59582) :=
  merge_walk (8618, 8618) (27614, 7419) (33371, 24165) (14309, 59582) 1024 2048 segment_12 merged_10
theorem merged_12 : safeWalk (8618, 8618) 5120 (4968, 52066) = some (14309, 59582) :=
  merge_walk (8618, 8618) (4968, 52066) (27614, 7419) (14309, 59582) 2048 3072 merged_9 merged_11
theorem merged_13 : safeWalk (8618, 8618) 2048 (14309, 59582) = some (26084, 21032) :=
  merge_walk (8618, 8618) (14309, 59582) (22262, 4) (26084, 21032) 1024 1024 segment_15 segment_16
theorem merged_14 : safeWalk (8618, 8618) 2048 (3230, 3572) = some (31485, 52878) :=
  merge_walk (8618, 8618) (3230, 3572) (35691, 19879) (31485, 52878) 1024 1024 segment_18 segment_19
theorem merged_15 : safeWalk (8618, 8618) 3072 (26084, 21032) = some (31485, 52878) :=
  merge_walk (8618, 8618) (26084, 21032) (3230, 3572) (31485, 52878) 1024 2048 segment_17 merged_14
theorem merged_16 : safeWalk (8618, 8618) 5120 (14309, 59582) = some (31485, 52878) :=
  merge_walk (8618, 8618) (14309, 59582) (26084, 21032) (31485, 52878) 2048 3072 merged_13 merged_15
theorem merged_17 : safeWalk (8618, 8618) 10240 (4968, 52066) = some (31485, 52878) :=
  merge_walk (8618, 8618) (4968, 52066) (14309, 59582) (31485, 52878) 5120 5120 merged_12 merged_16
theorem merged_18 : safeWalk (8618, 8618) 20480 (8618, 8618) = some (31485, 52878) :=
  merge_walk (8618, 8618) (8618, 8618) (4968, 52066) (31485, 52878) 10240 10240 merged_8 merged_17
theorem merged_19 : safeWalk (8618, 8618) 2048 (31485, 52878) = some (17131, 12031) :=
  merge_walk (8618, 8618) (31485, 52878) (20852, 28905) (17131, 12031) 1024 1024 segment_20 segment_21
theorem merged_20 : safeWalk (8618, 8618) 2048 (12943, 60131) = some (59272, 17639) :=
  merge_walk (8618, 8618) (12943, 60131) (1452, 44237) (59272, 17639) 1024 1024 segment_23 segment_24
theorem merged_21 : safeWalk (8618, 8618) 3072 (17131, 12031) = some (59272, 17639) :=
  merge_walk (8618, 8618) (17131, 12031) (12943, 60131) (59272, 17639) 1024 2048 segment_22 merged_20
theorem merged_22 : safeWalk (8618, 8618) 5120 (31485, 52878) = some (59272, 17639) :=
  merge_walk (8618, 8618) (31485, 52878) (17131, 12031) (59272, 17639) 2048 3072 merged_19 merged_21
theorem merged_23 : safeWalk (8618, 8618) 2048 (59272, 17639) = some (43938, 64487) :=
  merge_walk (8618, 8618) (59272, 17639) (41626, 17581) (43938, 64487) 1024 1024 segment_25 segment_26
theorem merged_24 : safeWalk (8618, 8618) 2048 (61785, 9115) = some (29045, 63191) :=
  merge_walk (8618, 8618) (61785, 9115) (38623, 39083) (29045, 63191) 1024 1024 segment_28 segment_29
theorem merged_25 : safeWalk (8618, 8618) 3072 (43938, 64487) = some (29045, 63191) :=
  merge_walk (8618, 8618) (43938, 64487) (61785, 9115) (29045, 63191) 1024 2048 segment_27 merged_24
theorem merged_26 : safeWalk (8618, 8618) 5120 (59272, 17639) = some (29045, 63191) :=
  merge_walk (8618, 8618) (59272, 17639) (43938, 64487) (29045, 63191) 2048 3072 merged_23 merged_25
theorem merged_27 : safeWalk (8618, 8618) 10240 (31485, 52878) = some (29045, 63191) :=
  merge_walk (8618, 8618) (31485, 52878) (59272, 17639) (29045, 63191) 5120 5120 merged_22 merged_26
theorem merged_28 : safeWalk (8618, 8618) 2048 (29045, 63191) = some (7471, 53629) :=
  merge_walk (8618, 8618) (29045, 63191) (8311, 9670) (7471, 53629) 1024 1024 segment_30 segment_31
theorem merged_29 : safeWalk (8618, 8618) 2048 (33698, 40384) = some (63654, 29804) :=
  merge_walk (8618, 8618) (33698, 40384) (38795, 65330) (63654, 29804) 1024 1024 segment_33 segment_34
theorem merged_30 : safeWalk (8618, 8618) 3072 (7471, 53629) = some (63654, 29804) :=
  merge_walk (8618, 8618) (7471, 53629) (33698, 40384) (63654, 29804) 1024 2048 segment_32 merged_29
theorem merged_31 : safeWalk (8618, 8618) 5120 (29045, 63191) = some (63654, 29804) :=
  merge_walk (8618, 8618) (29045, 63191) (7471, 53629) (63654, 29804) 2048 3072 merged_28 merged_30
theorem merged_32 : safeWalk (8618, 8618) 2048 (33717, 46462) = some (38394, 35428) :=
  merge_walk (8618, 8618) (33717, 46462) (36586, 34235) (38394, 35428) 1024 1024 segment_36 segment_37
theorem merged_33 : safeWalk (8618, 8618) 3072 (63654, 29804) = some (38394, 35428) :=
  merge_walk (8618, 8618) (63654, 29804) (33717, 46462) (38394, 35428) 1024 2048 segment_35 merged_32
theorem merged_34 : safeWalk (8618, 8618) 2048 (2418, 18090) = some (49657, 34401) :=
  merge_walk (8618, 8618) (2418, 18090) (24412, 56255) (49657, 34401) 1024 1024 segment_39 segment_40
theorem merged_35 : safeWalk (8618, 8618) 3072 (38394, 35428) = some (49657, 34401) :=
  merge_walk (8618, 8618) (38394, 35428) (2418, 18090) (49657, 34401) 1024 2048 segment_38 merged_34
theorem merged_36 : safeWalk (8618, 8618) 6144 (63654, 29804) = some (49657, 34401) :=
  merge_walk (8618, 8618) (63654, 29804) (38394, 35428) (49657, 34401) 3072 3072 merged_33 merged_35
theorem merged_37 : safeWalk (8618, 8618) 11264 (29045, 63191) = some (49657, 34401) :=
  merge_walk (8618, 8618) (29045, 63191) (63654, 29804) (49657, 34401) 5120 6144 merged_31 merged_36
theorem merged_38 : safeWalk (8618, 8618) 21504 (31485, 52878) = some (49657, 34401) :=
  merge_walk (8618, 8618) (31485, 52878) (29045, 63191) (49657, 34401) 10240 11264 merged_27 merged_37
theorem merged_39 : safeWalk (8618, 8618) 41984 (8618, 8618) = some (49657, 34401) :=
  merge_walk (8618, 8618) (8618, 8618) (31485, 52878) (49657, 34401) 20480 21504 merged_18 merged_38
theorem merged_40 : safeWalk (8618, 8618) 2048 (49657, 34401) = some (65079, 59702) :=
  merge_walk (8618, 8618) (49657, 34401) (45594, 14420) (65079, 59702) 1024 1024 segment_41 segment_42
theorem merged_41 : safeWalk (8618, 8618) 2048 (50644, 50129) = some (55040, 51720) :=
  merge_walk (8618, 8618) (50644, 50129) (4558, 31429) (55040, 51720) 1024 1024 segment_44 segment_45
theorem merged_42 : safeWalk (8618, 8618) 3072 (65079, 59702) = some (55040, 51720) :=
  merge_walk (8618, 8618) (65079, 59702) (50644, 50129) (55040, 51720) 1024 2048 segment_43 merged_41
theorem merged_43 : safeWalk (8618, 8618) 5120 (49657, 34401) = some (55040, 51720) :=
  merge_walk (8618, 8618) (49657, 34401) (65079, 59702) (55040, 51720) 2048 3072 merged_40 merged_42
theorem merged_44 : safeWalk (8618, 8618) 2048 (55040, 51720) = some (59622, 19617) :=
  merge_walk (8618, 8618) (55040, 51720) (47812, 949) (59622, 19617) 1024 1024 segment_46 segment_47
theorem merged_45 : safeWalk (8618, 8618) 2048 (29643, 4191) = some (6518, 57318) :=
  merge_walk (8618, 8618) (29643, 4191) (40223, 54896) (6518, 57318) 1024 1024 segment_49 segment_50
theorem merged_46 : safeWalk (8618, 8618) 3072 (59622, 19617) = some (6518, 57318) :=
  merge_walk (8618, 8618) (59622, 19617) (29643, 4191) (6518, 57318) 1024 2048 segment_48 merged_45
theorem merged_47 : safeWalk (8618, 8618) 5120 (55040, 51720) = some (6518, 57318) :=
  merge_walk (8618, 8618) (55040, 51720) (59622, 19617) (6518, 57318) 2048 3072 merged_44 merged_46
theorem merged_48 : safeWalk (8618, 8618) 10240 (49657, 34401) = some (6518, 57318) :=
  merge_walk (8618, 8618) (49657, 34401) (55040, 51720) (6518, 57318) 5120 5120 merged_43 merged_47
theorem merged_49 : safeWalk (8618, 8618) 2048 (6518, 57318) = some (27460, 61636) :=
  merge_walk (8618, 8618) (6518, 57318) (44761, 40033) (27460, 61636) 1024 1024 segment_51 segment_52
theorem merged_50 : safeWalk (8618, 8618) 2048 (34588, 22213) = some (44886, 56749) :=
  merge_walk (8618, 8618) (34588, 22213) (19966, 44119) (44886, 56749) 1024 1024 segment_54 segment_55
theorem merged_51 : safeWalk (8618, 8618) 3072 (27460, 61636) = some (44886, 56749) :=
  merge_walk (8618, 8618) (27460, 61636) (34588, 22213) (44886, 56749) 1024 2048 segment_53 merged_50
theorem merged_52 : safeWalk (8618, 8618) 5120 (6518, 57318) = some (44886, 56749) :=
  merge_walk (8618, 8618) (6518, 57318) (27460, 61636) (44886, 56749) 2048 3072 merged_49 merged_51
theorem merged_53 : safeWalk (8618, 8618) 2048 (44886, 56749) = some (62515, 12023) :=
  merge_walk (8618, 8618) (44886, 56749) (60215, 47779) (62515, 12023) 1024 1024 segment_56 segment_57
theorem merged_54 : safeWalk (8618, 8618) 2048 (58553, 51448) = some (30883, 16041) :=
  merge_walk (8618, 8618) (58553, 51448) (23900, 55767) (30883, 16041) 1024 1024 segment_59 segment_60
theorem merged_55 : safeWalk (8618, 8618) 3072 (62515, 12023) = some (30883, 16041) :=
  merge_walk (8618, 8618) (62515, 12023) (58553, 51448) (30883, 16041) 1024 2048 segment_58 merged_54
theorem merged_56 : safeWalk (8618, 8618) 5120 (44886, 56749) = some (30883, 16041) :=
  merge_walk (8618, 8618) (44886, 56749) (62515, 12023) (30883, 16041) 2048 3072 merged_53 merged_55
theorem merged_57 : safeWalk (8618, 8618) 10240 (6518, 57318) = some (30883, 16041) :=
  merge_walk (8618, 8618) (6518, 57318) (44886, 56749) (30883, 16041) 5120 5120 merged_52 merged_56
theorem merged_58 : safeWalk (8618, 8618) 20480 (49657, 34401) = some (30883, 16041) :=
  merge_walk (8618, 8618) (49657, 34401) (6518, 57318) (30883, 16041) 10240 10240 merged_48 merged_57
theorem merged_59 : safeWalk (8618, 8618) 2048 (30883, 16041) = some (55751, 539) :=
  merge_walk (8618, 8618) (30883, 16041) (61063, 10798) (55751, 539) 1024 1024 segment_61 segment_62
theorem merged_60 : safeWalk (8618, 8618) 2048 (63716, 56745) = some (30971, 44314) :=
  merge_walk (8618, 8618) (63716, 56745) (58473, 9441) (30971, 44314) 1024 1024 segment_64 segment_65
theorem merged_61 : safeWalk (8618, 8618) 3072 (55751, 539) = some (30971, 44314) :=
  merge_walk (8618, 8618) (55751, 539) (63716, 56745) (30971, 44314) 1024 2048 segment_63 merged_60
theorem merged_62 : safeWalk (8618, 8618) 5120 (30883, 16041) = some (30971, 44314) :=
  merge_walk (8618, 8618) (30883, 16041) (55751, 539) (30971, 44314) 2048 3072 merged_59 merged_61
theorem merged_63 : safeWalk (8618, 8618) 2048 (30971, 44314) = some (51099, 36470) :=
  merge_walk (8618, 8618) (30971, 44314) (62905, 26776) (51099, 36470) 1024 1024 segment_66 segment_67
theorem merged_64 : safeWalk (8618, 8618) 2048 (1033, 52264) = some (62145, 34837) :=
  merge_walk (8618, 8618) (1033, 52264) (47566, 41942) (62145, 34837) 1024 1024 segment_69 segment_70
theorem merged_65 : safeWalk (8618, 8618) 3072 (51099, 36470) = some (62145, 34837) :=
  merge_walk (8618, 8618) (51099, 36470) (1033, 52264) (62145, 34837) 1024 2048 segment_68 merged_64
theorem merged_66 : safeWalk (8618, 8618) 5120 (30971, 44314) = some (62145, 34837) :=
  merge_walk (8618, 8618) (30971, 44314) (51099, 36470) (62145, 34837) 2048 3072 merged_63 merged_65
theorem merged_67 : safeWalk (8618, 8618) 10240 (30883, 16041) = some (62145, 34837) :=
  merge_walk (8618, 8618) (30883, 16041) (30971, 44314) (62145, 34837) 5120 5120 merged_62 merged_66
theorem merged_68 : safeWalk (8618, 8618) 2048 (62145, 34837) = some (45292, 19697) :=
  merge_walk (8618, 8618) (62145, 34837) (5837, 20461) (45292, 19697) 1024 1024 segment_71 segment_72
theorem merged_69 : safeWalk (8618, 8618) 2048 (49835, 62209) = some (63624, 48918) :=
  merge_walk (8618, 8618) (49835, 62209) (5583, 48535) (63624, 48918) 1024 1024 segment_74 segment_75
theorem merged_70 : safeWalk (8618, 8618) 3072 (45292, 19697) = some (63624, 48918) :=
  merge_walk (8618, 8618) (45292, 19697) (49835, 62209) (63624, 48918) 1024 2048 segment_73 merged_69
theorem merged_71 : safeWalk (8618, 8618) 5120 (62145, 34837) = some (63624, 48918) :=
  merge_walk (8618, 8618) (62145, 34837) (45292, 19697) (63624, 48918) 2048 3072 merged_68 merged_70
theorem merged_72 : safeWalk (8618, 8618) 2048 (8811, 18904) = some (38683, 65300) :=
  merge_walk (8618, 8618) (8811, 18904) (52973, 18740) (38683, 65300) 1024 1024 segment_77 segment_78
theorem merged_73 : safeWalk (8618, 8618) 3072 (63624, 48918) = some (38683, 65300) :=
  merge_walk (8618, 8618) (63624, 48918) (8811, 18904) (38683, 65300) 1024 2048 segment_76 merged_72
theorem merged_74 : safeWalk (8618, 8618) 2048 (65265, 7952) = some (15759, 50577) :=
  merge_walk (8618, 8618) (65265, 7952) (56453, 22037) (15759, 50577) 1024 1024 segment_80 segment_81
theorem merged_75 : safeWalk (8618, 8618) 3072 (38683, 65300) = some (15759, 50577) :=
  merge_walk (8618, 8618) (38683, 65300) (65265, 7952) (15759, 50577) 1024 2048 segment_79 merged_74
theorem merged_76 : safeWalk (8618, 8618) 6144 (63624, 48918) = some (15759, 50577) :=
  merge_walk (8618, 8618) (63624, 48918) (38683, 65300) (15759, 50577) 3072 3072 merged_73 merged_75
theorem merged_77 : safeWalk (8618, 8618) 11264 (62145, 34837) = some (15759, 50577) :=
  merge_walk (8618, 8618) (62145, 34837) (63624, 48918) (15759, 50577) 5120 6144 merged_71 merged_76
theorem merged_78 : safeWalk (8618, 8618) 21504 (30883, 16041) = some (15759, 50577) :=
  merge_walk (8618, 8618) (30883, 16041) (62145, 34837) (15759, 50577) 10240 11264 merged_67 merged_77
theorem merged_79 : safeWalk (8618, 8618) 41984 (49657, 34401) = some (15759, 50577) :=
  merge_walk (8618, 8618) (49657, 34401) (30883, 16041) (15759, 50577) 20480 21504 merged_58 merged_78
theorem merged_80 : safeWalk (8618, 8618) 83968 (8618, 8618) = some (15759, 50577) :=
  merge_walk (8618, 8618) (8618, 8618) (49657, 34401) (15759, 50577) 41984 41984 merged_39 merged_79
theorem merged_81 : safeWalk (8618, 8618) 2048 (15759, 50577) = some (9588, 13666) :=
  merge_walk (8618, 8618) (15759, 50577) (61412, 34870) (9588, 13666) 1024 1024 segment_82 segment_83
theorem merged_82 : safeWalk (8618, 8618) 2048 (20370, 5985) = some (53656, 8684) :=
  merge_walk (8618, 8618) (20370, 5985) (32004, 58134) (53656, 8684) 1024 1024 segment_85 segment_86
theorem merged_83 : safeWalk (8618, 8618) 3072 (9588, 13666) = some (53656, 8684) :=
  merge_walk (8618, 8618) (9588, 13666) (20370, 5985) (53656, 8684) 1024 2048 segment_84 merged_82
theorem merged_84 : safeWalk (8618, 8618) 5120 (15759, 50577) = some (53656, 8684) :=
  merge_walk (8618, 8618) (15759, 50577) (9588, 13666) (53656, 8684) 2048 3072 merged_81 merged_83
theorem merged_85 : safeWalk (8618, 8618) 2048 (53656, 8684) = some (58880, 32666) :=
  merge_walk (8618, 8618) (53656, 8684) (4867, 4613) (58880, 32666) 1024 1024 segment_87 segment_88
theorem merged_86 : safeWalk (8618, 8618) 2048 (10115, 51211) = some (61491, 17472) :=
  merge_walk (8618, 8618) (10115, 51211) (41363, 26381) (61491, 17472) 1024 1024 segment_90 segment_91
theorem merged_87 : safeWalk (8618, 8618) 3072 (58880, 32666) = some (61491, 17472) :=
  merge_walk (8618, 8618) (58880, 32666) (10115, 51211) (61491, 17472) 1024 2048 segment_89 merged_86
theorem merged_88 : safeWalk (8618, 8618) 5120 (53656, 8684) = some (61491, 17472) :=
  merge_walk (8618, 8618) (53656, 8684) (58880, 32666) (61491, 17472) 2048 3072 merged_85 merged_87
theorem merged_89 : safeWalk (8618, 8618) 10240 (15759, 50577) = some (61491, 17472) :=
  merge_walk (8618, 8618) (15759, 50577) (53656, 8684) (61491, 17472) 5120 5120 merged_84 merged_88
theorem merged_90 : safeWalk (8618, 8618) 2048 (61491, 17472) = some (56232, 15220) :=
  merge_walk (8618, 8618) (61491, 17472) (13784, 49891) (56232, 15220) 1024 1024 segment_92 segment_93
theorem merged_91 : safeWalk (8618, 8618) 2048 (4234, 6421) = some (43964, 533) :=
  merge_walk (8618, 8618) (4234, 6421) (2307, 44951) (43964, 533) 1024 1024 segment_95 segment_96
theorem merged_92 : safeWalk (8618, 8618) 3072 (56232, 15220) = some (43964, 533) :=
  merge_walk (8618, 8618) (56232, 15220) (4234, 6421) (43964, 533) 1024 2048 segment_94 merged_91
theorem merged_93 : safeWalk (8618, 8618) 5120 (61491, 17472) = some (43964, 533) :=
  merge_walk (8618, 8618) (61491, 17472) (56232, 15220) (43964, 533) 2048 3072 merged_90 merged_92
theorem merged_94 : safeWalk (8618, 8618) 2048 (43964, 533) = some (13344, 32145) :=
  merge_walk (8618, 8618) (43964, 533) (8017, 9904) (13344, 32145) 1024 1024 segment_97 segment_98
theorem merged_95 : safeWalk (8618, 8618) 2048 (7645, 9497) = some (14178, 61751) :=
  merge_walk (8618, 8618) (7645, 9497) (53369, 59948) (14178, 61751) 1024 1024 segment_100 segment_101
theorem merged_96 : safeWalk (8618, 8618) 3072 (13344, 32145) = some (14178, 61751) :=
  merge_walk (8618, 8618) (13344, 32145) (7645, 9497) (14178, 61751) 1024 2048 segment_99 merged_95
theorem merged_97 : safeWalk (8618, 8618) 5120 (43964, 533) = some (14178, 61751) :=
  merge_walk (8618, 8618) (43964, 533) (13344, 32145) (14178, 61751) 2048 3072 merged_94 merged_96
theorem merged_98 : safeWalk (8618, 8618) 10240 (61491, 17472) = some (14178, 61751) :=
  merge_walk (8618, 8618) (61491, 17472) (43964, 533) (14178, 61751) 5120 5120 merged_93 merged_97
theorem merged_99 : safeWalk (8618, 8618) 20480 (15759, 50577) = some (14178, 61751) :=
  merge_walk (8618, 8618) (15759, 50577) (61491, 17472) (14178, 61751) 10240 10240 merged_89 merged_98
theorem merged_100 : safeWalk (8618, 8618) 2048 (14178, 61751) = some (24184, 24046) :=
  merge_walk (8618, 8618) (14178, 61751) (60252, 50678) (24184, 24046) 1024 1024 segment_102 segment_103
theorem merged_101 : safeWalk (8618, 8618) 2048 (6740, 38154) = some (34146, 23270) :=
  merge_walk (8618, 8618) (6740, 38154) (18231, 18850) (34146, 23270) 1024 1024 segment_105 segment_106
theorem merged_102 : safeWalk (8618, 8618) 3072 (24184, 24046) = some (34146, 23270) :=
  merge_walk (8618, 8618) (24184, 24046) (6740, 38154) (34146, 23270) 1024 2048 segment_104 merged_101
theorem merged_103 : safeWalk (8618, 8618) 5120 (14178, 61751) = some (34146, 23270) :=
  merge_walk (8618, 8618) (14178, 61751) (24184, 24046) (34146, 23270) 2048 3072 merged_100 merged_102
theorem merged_104 : safeWalk (8618, 8618) 2048 (34146, 23270) = some (27884, 48290) :=
  merge_walk (8618, 8618) (34146, 23270) (32051, 63054) (27884, 48290) 1024 1024 segment_107 segment_108
theorem merged_105 : safeWalk (8618, 8618) 2048 (60775, 23628) = some (7991, 13474) :=
  merge_walk (8618, 8618) (60775, 23628) (49620, 33873) (7991, 13474) 1024 1024 segment_110 segment_111
theorem merged_106 : safeWalk (8618, 8618) 3072 (27884, 48290) = some (7991, 13474) :=
  merge_walk (8618, 8618) (27884, 48290) (60775, 23628) (7991, 13474) 1024 2048 segment_109 merged_105
theorem merged_107 : safeWalk (8618, 8618) 5120 (34146, 23270) = some (7991, 13474) :=
  merge_walk (8618, 8618) (34146, 23270) (27884, 48290) (7991, 13474) 2048 3072 merged_104 merged_106
theorem merged_108 : safeWalk (8618, 8618) 10240 (14178, 61751) = some (7991, 13474) :=
  merge_walk (8618, 8618) (14178, 61751) (34146, 23270) (7991, 13474) 5120 5120 merged_103 merged_107
theorem merged_109 : safeWalk (8618, 8618) 2048 (7991, 13474) = some (55807, 42602) :=
  merge_walk (8618, 8618) (7991, 13474) (56522, 53567) (55807, 42602) 1024 1024 segment_112 segment_113
theorem merged_110 : safeWalk (8618, 8618) 2048 (42983, 29178) = some (42254, 19894) :=
  merge_walk (8618, 8618) (42983, 29178) (35322, 33750) (42254, 19894) 1024 1024 segment_115 segment_116
theorem merged_111 : safeWalk (8618, 8618) 3072 (55807, 42602) = some (42254, 19894) :=
  merge_walk (8618, 8618) (55807, 42602) (42983, 29178) (42254, 19894) 1024 2048 segment_114 merged_110
theorem merged_112 : safeWalk (8618, 8618) 5120 (7991, 13474) = some (42254, 19894) :=
  merge_walk (8618, 8618) (7991, 13474) (55807, 42602) (42254, 19894) 2048 3072 merged_109 merged_111
theorem merged_113 : safeWalk (8618, 8618) 2048 (6783, 28357) = some (11821, 2286) :=
  merge_walk (8618, 8618) (6783, 28357) (54968, 56480) (11821, 2286) 1024 1024 segment_118 segment_119
theorem merged_114 : safeWalk (8618, 8618) 3072 (42254, 19894) = some (11821, 2286) :=
  merge_walk (8618, 8618) (42254, 19894) (6783, 28357) (11821, 2286) 1024 2048 segment_117 merged_113
theorem merged_115 : safeWalk (8618, 8618) 2048 (40067, 41878) = some (11716, 8629) :=
  merge_walk (8618, 8618) (40067, 41878) (38875, 64135) (11716, 8629) 1024 1024 segment_121 segment_122
theorem merged_116 : safeWalk (8618, 8618) 3072 (11821, 2286) = some (11716, 8629) :=
  merge_walk (8618, 8618) (11821, 2286) (40067, 41878) (11716, 8629) 1024 2048 segment_120 merged_115
theorem merged_117 : safeWalk (8618, 8618) 6144 (42254, 19894) = some (11716, 8629) :=
  merge_walk (8618, 8618) (42254, 19894) (11821, 2286) (11716, 8629) 3072 3072 merged_114 merged_116
theorem merged_118 : safeWalk (8618, 8618) 11264 (7991, 13474) = some (11716, 8629) :=
  merge_walk (8618, 8618) (7991, 13474) (42254, 19894) (11716, 8629) 5120 6144 merged_112 merged_117
theorem merged_119 : safeWalk (8618, 8618) 21504 (14178, 61751) = some (11716, 8629) :=
  merge_walk (8618, 8618) (14178, 61751) (7991, 13474) (11716, 8629) 10240 11264 merged_108 merged_118
theorem merged_120 : safeWalk (8618, 8618) 41984 (15759, 50577) = some (11716, 8629) :=
  merge_walk (8618, 8618) (15759, 50577) (14178, 61751) (11716, 8629) 20480 21504 merged_99 merged_119
theorem merged_121 : safeWalk (8618, 8618) 2048 (11716, 8629) = some (33623, 64541) :=
  merge_walk (8618, 8618) (11716, 8629) (15653, 41363) (33623, 64541) 1024 1024 segment_123 segment_124
theorem merged_122 : safeWalk (8618, 8618) 2048 (26437, 12845) = some (39900, 30957) :=
  merge_walk (8618, 8618) (26437, 12845) (60652, 5448) (39900, 30957) 1024 1024 segment_126 segment_127
theorem merged_123 : safeWalk (8618, 8618) 3072 (33623, 64541) = some (39900, 30957) :=
  merge_walk (8618, 8618) (33623, 64541) (26437, 12845) (39900, 30957) 1024 2048 segment_125 merged_122
theorem merged_124 : safeWalk (8618, 8618) 5120 (11716, 8629) = some (39900, 30957) :=
  merge_walk (8618, 8618) (11716, 8629) (33623, 64541) (39900, 30957) 2048 3072 merged_121 merged_123
theorem merged_125 : safeWalk (8618, 8618) 2048 (39900, 30957) = some (53614, 8627) :=
  merge_walk (8618, 8618) (39900, 30957) (53659, 39765) (53614, 8627) 1024 1024 segment_128 segment_129
theorem merged_126 : safeWalk (8618, 8618) 2048 (53342, 31640) = some (59414, 23678) :=
  merge_walk (8618, 8618) (53342, 31640) (32537, 25996) (59414, 23678) 1024 1024 segment_131 segment_132
theorem merged_127 : safeWalk (8618, 8618) 3072 (53614, 8627) = some (59414, 23678) :=
  merge_walk (8618, 8618) (53614, 8627) (53342, 31640) (59414, 23678) 1024 2048 segment_130 merged_126
theorem merged_128 : safeWalk (8618, 8618) 5120 (39900, 30957) = some (59414, 23678) :=
  merge_walk (8618, 8618) (39900, 30957) (53614, 8627) (59414, 23678) 2048 3072 merged_125 merged_127
theorem merged_129 : safeWalk (8618, 8618) 10240 (11716, 8629) = some (59414, 23678) :=
  merge_walk (8618, 8618) (11716, 8629) (39900, 30957) (59414, 23678) 5120 5120 merged_124 merged_128
theorem merged_130 : safeWalk (8618, 8618) 2048 (59414, 23678) = some (19409, 26325) :=
  merge_walk (8618, 8618) (59414, 23678) (22919, 44553) (19409, 26325) 1024 1024 segment_133 segment_134
theorem merged_131 : safeWalk (8618, 8618) 2048 (29520, 26709) = some (11937, 9448) :=
  merge_walk (8618, 8618) (29520, 26709) (11238, 53117) (11937, 9448) 1024 1024 segment_136 segment_137
theorem merged_132 : safeWalk (8618, 8618) 3072 (19409, 26325) = some (11937, 9448) :=
  merge_walk (8618, 8618) (19409, 26325) (29520, 26709) (11937, 9448) 1024 2048 segment_135 merged_131
theorem merged_133 : safeWalk (8618, 8618) 5120 (59414, 23678) = some (11937, 9448) :=
  merge_walk (8618, 8618) (59414, 23678) (19409, 26325) (11937, 9448) 2048 3072 merged_130 merged_132
theorem merged_134 : safeWalk (8618, 8618) 2048 (11937, 9448) = some (48832, 38358) :=
  merge_walk (8618, 8618) (11937, 9448) (9402, 1009) (48832, 38358) 1024 1024 segment_138 segment_139
theorem merged_135 : safeWalk (8618, 8618) 2048 (45898, 49718) = some (16709, 7388) :=
  merge_walk (8618, 8618) (45898, 49718) (45606, 60355) (16709, 7388) 1024 1024 segment_141 segment_142
theorem merged_136 : safeWalk (8618, 8618) 3072 (48832, 38358) = some (16709, 7388) :=
  merge_walk (8618, 8618) (48832, 38358) (45898, 49718) (16709, 7388) 1024 2048 segment_140 merged_135
theorem merged_137 : safeWalk (8618, 8618) 5120 (11937, 9448) = some (16709, 7388) :=
  merge_walk (8618, 8618) (11937, 9448) (48832, 38358) (16709, 7388) 2048 3072 merged_134 merged_136
theorem merged_138 : safeWalk (8618, 8618) 10240 (59414, 23678) = some (16709, 7388) :=
  merge_walk (8618, 8618) (59414, 23678) (11937, 9448) (16709, 7388) 5120 5120 merged_133 merged_137
theorem merged_139 : safeWalk (8618, 8618) 20480 (11716, 8629) = some (16709, 7388) :=
  merge_walk (8618, 8618) (11716, 8629) (59414, 23678) (16709, 7388) 10240 10240 merged_129 merged_138
theorem merged_140 : safeWalk (8618, 8618) 2048 (16709, 7388) = some (4498, 5187) :=
  merge_walk (8618, 8618) (16709, 7388) (40914, 14635) (4498, 5187) 1024 1024 segment_143 segment_144
theorem merged_141 : safeWalk (8618, 8618) 2048 (37135, 21690) = some (27131, 35655) :=
  merge_walk (8618, 8618) (37135, 21690) (2193, 3059) (27131, 35655) 1024 1024 segment_146 segment_147
theorem merged_142 : safeWalk (8618, 8618) 3072 (4498, 5187) = some (27131, 35655) :=
  merge_walk (8618, 8618) (4498, 5187) (37135, 21690) (27131, 35655) 1024 2048 segment_145 merged_141
theorem merged_143 : safeWalk (8618, 8618) 5120 (16709, 7388) = some (27131, 35655) :=
  merge_walk (8618, 8618) (16709, 7388) (4498, 5187) (27131, 35655) 2048 3072 merged_140 merged_142
theorem merged_144 : safeWalk (8618, 8618) 2048 (27131, 35655) = some (61244, 27367) :=
  merge_walk (8618, 8618) (27131, 35655) (13777, 29648) (61244, 27367) 1024 1024 segment_148 segment_149
theorem merged_145 : safeWalk (8618, 8618) 2048 (39993, 3637) = some (7956, 63451) :=
  merge_walk (8618, 8618) (39993, 3637) (5822, 43186) (7956, 63451) 1024 1024 segment_151 segment_152
theorem merged_146 : safeWalk (8618, 8618) 3072 (61244, 27367) = some (7956, 63451) :=
  merge_walk (8618, 8618) (61244, 27367) (39993, 3637) (7956, 63451) 1024 2048 segment_150 merged_145
theorem merged_147 : safeWalk (8618, 8618) 5120 (27131, 35655) = some (7956, 63451) :=
  merge_walk (8618, 8618) (27131, 35655) (61244, 27367) (7956, 63451) 2048 3072 merged_144 merged_146
theorem merged_148 : safeWalk (8618, 8618) 10240 (16709, 7388) = some (7956, 63451) :=
  merge_walk (8618, 8618) (16709, 7388) (27131, 35655) (7956, 63451) 5120 5120 merged_143 merged_147
theorem merged_149 : safeWalk (8618, 8618) 2048 (7956, 63451) = some (47514, 25782) :=
  merge_walk (8618, 8618) (7956, 63451) (43981, 42658) (47514, 25782) 1024 1024 segment_153 segment_154
theorem merged_150 : safeWalk (8618, 8618) 2048 (33892, 46344) = some (32649, 9793) :=
  merge_walk (8618, 8618) (33892, 46344) (10217, 7853) (32649, 9793) 1024 1024 segment_156 segment_157
theorem merged_151 : safeWalk (8618, 8618) 3072 (47514, 25782) = some (32649, 9793) :=
  merge_walk (8618, 8618) (47514, 25782) (33892, 46344) (32649, 9793) 1024 2048 segment_155 merged_150
theorem merged_152 : safeWalk (8618, 8618) 5120 (7956, 63451) = some (32649, 9793) :=
  merge_walk (8618, 8618) (7956, 63451) (47514, 25782) (32649, 9793) 2048 3072 merged_149 merged_151
theorem merged_153 : safeWalk (8618, 8618) 2048 (54378, 25312) = some (5347, 61366) :=
  merge_walk (8618, 8618) (54378, 25312) (36163, 60481) (5347, 61366) 1024 1024 segment_159 segment_160
theorem merged_154 : safeWalk (8618, 8618) 3072 (32649, 9793) = some (5347, 61366) :=
  merge_walk (8618, 8618) (32649, 9793) (54378, 25312) (5347, 61366) 1024 2048 segment_158 merged_153
theorem merged_155 : safeWalk (8618, 8618) 2048 (28387, 37907) = some (19120, 48791) :=
  merge_walk (8618, 8618) (28387, 37907) (21555, 60225) (19120, 48791) 1024 1024 segment_162 segment_163
theorem merged_156 : safeWalk (8618, 8618) 3072 (5347, 61366) = some (19120, 48791) :=
  merge_walk (8618, 8618) (5347, 61366) (28387, 37907) (19120, 48791) 1024 2048 segment_161 merged_155
theorem merged_157 : safeWalk (8618, 8618) 6144 (32649, 9793) = some (19120, 48791) :=
  merge_walk (8618, 8618) (32649, 9793) (5347, 61366) (19120, 48791) 3072 3072 merged_154 merged_156
theorem merged_158 : safeWalk (8618, 8618) 11264 (7956, 63451) = some (19120, 48791) :=
  merge_walk (8618, 8618) (7956, 63451) (32649, 9793) (19120, 48791) 5120 6144 merged_152 merged_157
theorem merged_159 : safeWalk (8618, 8618) 21504 (16709, 7388) = some (19120, 48791) :=
  merge_walk (8618, 8618) (16709, 7388) (7956, 63451) (19120, 48791) 10240 11264 merged_148 merged_158
theorem merged_160 : safeWalk (8618, 8618) 41984 (11716, 8629) = some (19120, 48791) :=
  merge_walk (8618, 8618) (11716, 8629) (16709, 7388) (19120, 48791) 20480 21504 merged_139 merged_159
theorem merged_161 : safeWalk (8618, 8618) 83968 (15759, 50577) = some (19120, 48791) :=
  merge_walk (8618, 8618) (15759, 50577) (11716, 8629) (19120, 48791) 41984 41984 merged_120 merged_160
theorem merged_162 : safeWalk (8618, 8618) 167936 (8618, 8618) = some (19120, 48791) :=
  merge_walk (8618, 8618) (8618, 8618) (15759, 50577) (19120, 48791) 83968 83968 merged_80 merged_161
theorem merged_163 : safeWalk (8618, 8618) 2048 (19120, 48791) = some (22280, 65272) :=
  merge_walk (8618, 8618) (19120, 48791) (57422, 42418) (22280, 65272) 1024 1024 segment_164 segment_165
theorem merged_164 : safeWalk (8618, 8618) 2048 (43623, 13691) = some (55560, 54960) :=
  merge_walk (8618, 8618) (43623, 13691) (47998, 53604) (55560, 54960) 1024 1024 segment_167 segment_168
theorem merged_165 : safeWalk (8618, 8618) 3072 (22280, 65272) = some (55560, 54960) :=
  merge_walk (8618, 8618) (22280, 65272) (43623, 13691) (55560, 54960) 1024 2048 segment_166 merged_164
theorem merged_166 : safeWalk (8618, 8618) 5120 (19120, 48791) = some (55560, 54960) :=
  merge_walk (8618, 8618) (19120, 48791) (22280, 65272) (55560, 54960) 2048 3072 merged_163 merged_165
theorem merged_167 : safeWalk (8618, 8618) 2048 (55560, 54960) = some (51289, 26938) :=
  merge_walk (8618, 8618) (55560, 54960) (8695, 62513) (51289, 26938) 1024 1024 segment_169 segment_170
theorem merged_168 : safeWalk (8618, 8618) 2048 (44989, 49610) = some (11104, 65469) :=
  merge_walk (8618, 8618) (44989, 49610) (53093, 36128) (11104, 65469) 1024 1024 segment_172 segment_173
theorem merged_169 : safeWalk (8618, 8618) 3072 (51289, 26938) = some (11104, 65469) :=
  merge_walk (8618, 8618) (51289, 26938) (44989, 49610) (11104, 65469) 1024 2048 segment_171 merged_168
theorem merged_170 : safeWalk (8618, 8618) 5120 (55560, 54960) = some (11104, 65469) :=
  merge_walk (8618, 8618) (55560, 54960) (51289, 26938) (11104, 65469) 2048 3072 merged_167 merged_169
theorem merged_171 : safeWalk (8618, 8618) 10240 (19120, 48791) = some (11104, 65469) :=
  merge_walk (8618, 8618) (19120, 48791) (55560, 54960) (11104, 65469) 5120 5120 merged_166 merged_170
theorem merged_172 : safeWalk (8618, 8618) 2048 (11104, 65469) = some (30018, 22467) :=
  merge_walk (8618, 8618) (11104, 65469) (16800, 47900) (30018, 22467) 1024 1024 segment_174 segment_175
theorem merged_173 : safeWalk (8618, 8618) 2048 (7952, 39100) = some (2972, 2871) :=
  merge_walk (8618, 8618) (7952, 39100) (11438, 63879) (2972, 2871) 1024 1024 segment_177 segment_178
theorem merged_174 : safeWalk (8618, 8618) 3072 (30018, 22467) = some (2972, 2871) :=
  merge_walk (8618, 8618) (30018, 22467) (7952, 39100) (2972, 2871) 1024 2048 segment_176 merged_173
theorem merged_175 : safeWalk (8618, 8618) 5120 (11104, 65469) = some (2972, 2871) :=
  merge_walk (8618, 8618) (11104, 65469) (30018, 22467) (2972, 2871) 2048 3072 merged_172 merged_174
theorem merged_176 : safeWalk (8618, 8618) 2048 (2972, 2871) = some (38223, 40053) :=
  merge_walk (8618, 8618) (2972, 2871) (34358, 26226) (38223, 40053) 1024 1024 segment_179 segment_180
theorem merged_177 : safeWalk (8618, 8618) 2048 (3134, 32806) = some (34167, 59153) :=
  merge_walk (8618, 8618) (3134, 32806) (37959, 32650) (34167, 59153) 1024 1024 segment_182 segment_183
theorem merged_178 : safeWalk (8618, 8618) 3072 (38223, 40053) = some (34167, 59153) :=
  merge_walk (8618, 8618) (38223, 40053) (3134, 32806) (34167, 59153) 1024 2048 segment_181 merged_177
theorem merged_179 : safeWalk (8618, 8618) 5120 (2972, 2871) = some (34167, 59153) :=
  merge_walk (8618, 8618) (2972, 2871) (38223, 40053) (34167, 59153) 2048 3072 merged_176 merged_178
theorem merged_180 : safeWalk (8618, 8618) 10240 (11104, 65469) = some (34167, 59153) :=
  merge_walk (8618, 8618) (11104, 65469) (2972, 2871) (34167, 59153) 5120 5120 merged_175 merged_179
theorem merged_181 : safeWalk (8618, 8618) 20480 (19120, 48791) = some (34167, 59153) :=
  merge_walk (8618, 8618) (19120, 48791) (11104, 65469) (34167, 59153) 10240 10240 merged_171 merged_180
theorem merged_182 : safeWalk (8618, 8618) 2048 (34167, 59153) = some (23163, 48198) :=
  merge_walk (8618, 8618) (34167, 59153) (43053, 42568) (23163, 48198) 1024 1024 segment_184 segment_185
theorem merged_183 : safeWalk (8618, 8618) 2048 (22444, 32832) = some (9061, 59014) :=
  merge_walk (8618, 8618) (22444, 32832) (49646, 52075) (9061, 59014) 1024 1024 segment_187 segment_188
theorem merged_184 : safeWalk (8618, 8618) 3072 (23163, 48198) = some (9061, 59014) :=
  merge_walk (8618, 8618) (23163, 48198) (22444, 32832) (9061, 59014) 1024 2048 segment_186 merged_183
theorem merged_185 : safeWalk (8618, 8618) 5120 (34167, 59153) = some (9061, 59014) :=
  merge_walk (8618, 8618) (34167, 59153) (23163, 48198) (9061, 59014) 2048 3072 merged_182 merged_184
theorem merged_186 : safeWalk (8618, 8618) 2048 (9061, 59014) = some (18505, 33554) :=
  merge_walk (8618, 8618) (9061, 59014) (7113, 12971) (18505, 33554) 1024 1024 segment_189 segment_190
theorem merged_187 : safeWalk (8618, 8618) 2048 (3985, 64809) = some (23407, 45382) :=
  merge_walk (8618, 8618) (3985, 64809) (47532, 60489) (23407, 45382) 1024 1024 segment_192 segment_193
theorem merged_188 : safeWalk (8618, 8618) 3072 (18505, 33554) = some (23407, 45382) :=
  merge_walk (8618, 8618) (18505, 33554) (3985, 64809) (23407, 45382) 1024 2048 segment_191 merged_187
theorem merged_189 : safeWalk (8618, 8618) 5120 (9061, 59014) = some (23407, 45382) :=
  merge_walk (8618, 8618) (9061, 59014) (18505, 33554) (23407, 45382) 2048 3072 merged_186 merged_188
theorem merged_190 : safeWalk (8618, 8618) 10240 (34167, 59153) = some (23407, 45382) :=
  merge_walk (8618, 8618) (34167, 59153) (9061, 59014) (23407, 45382) 5120 5120 merged_185 merged_189
theorem merged_191 : safeWalk (8618, 8618) 2048 (23407, 45382) = some (29221, 64996) :=
  merge_walk (8618, 8618) (23407, 45382) (38164, 56590) (29221, 64996) 1024 1024 segment_194 segment_195
theorem merged_192 : safeWalk (8618, 8618) 2048 (45284, 12395) = some (22548, 38118) :=
  merge_walk (8618, 8618) (45284, 12395) (13533, 16896) (22548, 38118) 1024 1024 segment_197 segment_198
theorem merged_193 : safeWalk (8618, 8618) 3072 (29221, 64996) = some (22548, 38118) :=
  merge_walk (8618, 8618) (29221, 64996) (45284, 12395) (22548, 38118) 1024 2048 segment_196 merged_192
theorem merged_194 : safeWalk (8618, 8618) 5120 (23407, 45382) = some (22548, 38118) :=
  merge_walk (8618, 8618) (23407, 45382) (29221, 64996) (22548, 38118) 2048 3072 merged_191 merged_193
theorem merged_195 : safeWalk (8618, 8618) 2048 (57226, 4433) = some (29886, 12037) :=
  merge_walk (8618, 8618) (57226, 4433) (15896, 23973) (29886, 12037) 1024 1024 segment_200 segment_201
theorem merged_196 : safeWalk (8618, 8618) 3072 (22548, 38118) = some (29886, 12037) :=
  merge_walk (8618, 8618) (22548, 38118) (57226, 4433) (29886, 12037) 1024 2048 segment_199 merged_195
theorem merged_197 : safeWalk (8618, 8618) 2048 (11687, 29153) = some (25699, 23894) :=
  merge_walk (8618, 8618) (11687, 29153) (51713, 37475) (25699, 23894) 1024 1024 segment_203 segment_204
theorem merged_198 : safeWalk (8618, 8618) 3072 (29886, 12037) = some (25699, 23894) :=
  merge_walk (8618, 8618) (29886, 12037) (11687, 29153) (25699, 23894) 1024 2048 segment_202 merged_197
theorem merged_199 : safeWalk (8618, 8618) 6144 (22548, 38118) = some (25699, 23894) :=
  merge_walk (8618, 8618) (22548, 38118) (29886, 12037) (25699, 23894) 3072 3072 merged_196 merged_198
theorem merged_200 : safeWalk (8618, 8618) 11264 (23407, 45382) = some (25699, 23894) :=
  merge_walk (8618, 8618) (23407, 45382) (22548, 38118) (25699, 23894) 5120 6144 merged_194 merged_199
theorem merged_201 : safeWalk (8618, 8618) 21504 (34167, 59153) = some (25699, 23894) :=
  merge_walk (8618, 8618) (34167, 59153) (23407, 45382) (25699, 23894) 10240 11264 merged_190 merged_200
theorem merged_202 : safeWalk (8618, 8618) 41984 (19120, 48791) = some (25699, 23894) :=
  merge_walk (8618, 8618) (19120, 48791) (34167, 59153) (25699, 23894) 20480 21504 merged_181 merged_201
theorem merged_203 : safeWalk (8618, 8618) 2048 (25699, 23894) = some (44157, 33767) :=
  merge_walk (8618, 8618) (25699, 23894) (1078, 21125) (44157, 33767) 1024 1024 segment_205 segment_206
theorem merged_204 : safeWalk (8618, 8618) 2048 (52368, 47349) = some (32487, 57204) :=
  merge_walk (8618, 8618) (52368, 47349) (2131, 1532) (32487, 57204) 1024 1024 segment_208 segment_209
theorem merged_205 : safeWalk (8618, 8618) 3072 (44157, 33767) = some (32487, 57204) :=
  merge_walk (8618, 8618) (44157, 33767) (52368, 47349) (32487, 57204) 1024 2048 segment_207 merged_204
theorem merged_206 : safeWalk (8618, 8618) 5120 (25699, 23894) = some (32487, 57204) :=
  merge_walk (8618, 8618) (25699, 23894) (44157, 33767) (32487, 57204) 2048 3072 merged_203 merged_205
theorem merged_207 : safeWalk (8618, 8618) 2048 (32487, 57204) = some (21522, 42034) :=
  merge_walk (8618, 8618) (32487, 57204) (49088, 53130) (21522, 42034) 1024 1024 segment_210 segment_211
theorem merged_208 : safeWalk (8618, 8618) 2048 (61284, 65159) = some (29573, 19705) :=
  merge_walk (8618, 8618) (61284, 65159) (61692, 30451) (29573, 19705) 1024 1024 segment_213 segment_214
theorem merged_209 : safeWalk (8618, 8618) 3072 (21522, 42034) = some (29573, 19705) :=
  merge_walk (8618, 8618) (21522, 42034) (61284, 65159) (29573, 19705) 1024 2048 segment_212 merged_208
theorem merged_210 : safeWalk (8618, 8618) 5120 (32487, 57204) = some (29573, 19705) :=
  merge_walk (8618, 8618) (32487, 57204) (21522, 42034) (29573, 19705) 2048 3072 merged_207 merged_209
theorem merged_211 : safeWalk (8618, 8618) 10240 (25699, 23894) = some (29573, 19705) :=
  merge_walk (8618, 8618) (25699, 23894) (32487, 57204) (29573, 19705) 5120 5120 merged_206 merged_210
theorem merged_212 : safeWalk (8618, 8618) 2048 (29573, 19705) = some (25820, 2545) :=
  merge_walk (8618, 8618) (29573, 19705) (45707, 19122) (25820, 2545) 1024 1024 segment_215 segment_216
theorem merged_213 : safeWalk (8618, 8618) 2048 (579, 36554) = some (25922, 34846) :=
  merge_walk (8618, 8618) (579, 36554) (36795, 43477) (25922, 34846) 1024 1024 segment_218 segment_219
theorem merged_214 : safeWalk (8618, 8618) 3072 (25820, 2545) = some (25922, 34846) :=
  merge_walk (8618, 8618) (25820, 2545) (579, 36554) (25922, 34846) 1024 2048 segment_217 merged_213
theorem merged_215 : safeWalk (8618, 8618) 5120 (29573, 19705) = some (25922, 34846) :=
  merge_walk (8618, 8618) (29573, 19705) (25820, 2545) (25922, 34846) 2048 3072 merged_212 merged_214
theorem merged_216 : safeWalk (8618, 8618) 2048 (25922, 34846) = some (50435, 32892) :=
  merge_walk (8618, 8618) (25922, 34846) (59973, 3792) (50435, 32892) 1024 1024 segment_220 segment_221
theorem merged_217 : safeWalk (8618, 8618) 2048 (64293, 17504) = some (1556, 41229) :=
  merge_walk (8618, 8618) (64293, 17504) (10856, 53452) (1556, 41229) 1024 1024 segment_223 segment_224
theorem merged_218 : safeWalk (8618, 8618) 3072 (50435, 32892) = some (1556, 41229) :=
  merge_walk (8618, 8618) (50435, 32892) (64293, 17504) (1556, 41229) 1024 2048 segment_222 merged_217
theorem merged_219 : safeWalk (8618, 8618) 5120 (25922, 34846) = some (1556, 41229) :=
  merge_walk (8618, 8618) (25922, 34846) (50435, 32892) (1556, 41229) 2048 3072 merged_216 merged_218
theorem merged_220 : safeWalk (8618, 8618) 10240 (29573, 19705) = some (1556, 41229) :=
  merge_walk (8618, 8618) (29573, 19705) (25922, 34846) (1556, 41229) 5120 5120 merged_215 merged_219
theorem merged_221 : safeWalk (8618, 8618) 20480 (25699, 23894) = some (1556, 41229) :=
  merge_walk (8618, 8618) (25699, 23894) (29573, 19705) (1556, 41229) 10240 10240 merged_211 merged_220
theorem merged_222 : safeWalk (8618, 8618) 2048 (1556, 41229) = some (48824, 34793) :=
  merge_walk (8618, 8618) (1556, 41229) (30149, 42450) (48824, 34793) 1024 1024 segment_225 segment_226
theorem merged_223 : safeWalk (8618, 8618) 2048 (44383, 14600) = some (8049, 59989) :=
  merge_walk (8618, 8618) (44383, 14600) (16729, 62516) (8049, 59989) 1024 1024 segment_228 segment_229
theorem merged_224 : safeWalk (8618, 8618) 3072 (48824, 34793) = some (8049, 59989) :=
  merge_walk (8618, 8618) (48824, 34793) (44383, 14600) (8049, 59989) 1024 2048 segment_227 merged_223
theorem merged_225 : safeWalk (8618, 8618) 5120 (1556, 41229) = some (8049, 59989) :=
  merge_walk (8618, 8618) (1556, 41229) (48824, 34793) (8049, 59989) 2048 3072 merged_222 merged_224
theorem merged_226 : safeWalk (8618, 8618) 2048 (8049, 59989) = some (37881, 32816) :=
  merge_walk (8618, 8618) (8049, 59989) (56173, 18914) (37881, 32816) 1024 1024 segment_230 segment_231
theorem merged_227 : safeWalk (8618, 8618) 2048 (38339, 10747) = some (38879, 34043) :=
  merge_walk (8618, 8618) (38339, 10747) (297, 44873) (38879, 34043) 1024 1024 segment_233 segment_234
theorem merged_228 : safeWalk (8618, 8618) 3072 (37881, 32816) = some (38879, 34043) :=
  merge_walk (8618, 8618) (37881, 32816) (38339, 10747) (38879, 34043) 1024 2048 segment_232 merged_227
theorem merged_229 : safeWalk (8618, 8618) 5120 (8049, 59989) = some (38879, 34043) :=
  merge_walk (8618, 8618) (8049, 59989) (37881, 32816) (38879, 34043) 2048 3072 merged_226 merged_228
theorem merged_230 : safeWalk (8618, 8618) 10240 (1556, 41229) = some (38879, 34043) :=
  merge_walk (8618, 8618) (1556, 41229) (8049, 59989) (38879, 34043) 5120 5120 merged_225 merged_229
theorem merged_231 : safeWalk (8618, 8618) 2048 (38879, 34043) = some (39430, 27358) :=
  merge_walk (8618, 8618) (38879, 34043) (64091, 6951) (39430, 27358) 1024 1024 segment_235 segment_236
theorem merged_232 : safeWalk (8618, 8618) 2048 (5787, 17584) = some (18659, 14544) :=
  merge_walk (8618, 8618) (5787, 17584) (43361, 39205) (18659, 14544) 1024 1024 segment_238 segment_239
theorem merged_233 : safeWalk (8618, 8618) 3072 (39430, 27358) = some (18659, 14544) :=
  merge_walk (8618, 8618) (39430, 27358) (5787, 17584) (18659, 14544) 1024 2048 segment_237 merged_232
theorem merged_234 : safeWalk (8618, 8618) 5120 (38879, 34043) = some (18659, 14544) :=
  merge_walk (8618, 8618) (38879, 34043) (39430, 27358) (18659, 14544) 2048 3072 merged_231 merged_233
theorem merged_235 : safeWalk (8618, 8618) 2048 (43056, 57688) = some (20330, 30522) :=
  merge_walk (8618, 8618) (43056, 57688) (34919, 61499) (20330, 30522) 1024 1024 segment_241 segment_242
theorem merged_236 : safeWalk (8618, 8618) 3072 (18659, 14544) = some (20330, 30522) :=
  merge_walk (8618, 8618) (18659, 14544) (43056, 57688) (20330, 30522) 1024 2048 segment_240 merged_235
theorem merged_237 : safeWalk (8618, 8618) 2048 (44510, 41312) = some (30981, 38280) :=
  merge_walk (8618, 8618) (44510, 41312) (14955, 57566) (30981, 38280) 1024 1024 segment_244 segment_245
theorem merged_238 : safeWalk (8618, 8618) 3072 (20330, 30522) = some (30981, 38280) :=
  merge_walk (8618, 8618) (20330, 30522) (44510, 41312) (30981, 38280) 1024 2048 segment_243 merged_237
theorem merged_239 : safeWalk (8618, 8618) 6144 (18659, 14544) = some (30981, 38280) :=
  merge_walk (8618, 8618) (18659, 14544) (20330, 30522) (30981, 38280) 3072 3072 merged_236 merged_238
theorem merged_240 : safeWalk (8618, 8618) 11264 (38879, 34043) = some (30981, 38280) :=
  merge_walk (8618, 8618) (38879, 34043) (18659, 14544) (30981, 38280) 5120 6144 merged_234 merged_239
theorem merged_241 : safeWalk (8618, 8618) 21504 (1556, 41229) = some (30981, 38280) :=
  merge_walk (8618, 8618) (1556, 41229) (38879, 34043) (30981, 38280) 10240 11264 merged_230 merged_240
theorem merged_242 : safeWalk (8618, 8618) 41984 (25699, 23894) = some (30981, 38280) :=
  merge_walk (8618, 8618) (25699, 23894) (1556, 41229) (30981, 38280) 20480 21504 merged_221 merged_241
theorem merged_243 : safeWalk (8618, 8618) 83968 (19120, 48791) = some (30981, 38280) :=
  merge_walk (8618, 8618) (19120, 48791) (25699, 23894) (30981, 38280) 41984 41984 merged_202 merged_242
theorem merged_244 : safeWalk (8618, 8618) 2048 (30981, 38280) = some (729, 464) :=
  merge_walk (8618, 8618) (30981, 38280) (12752, 19554) (729, 464) 1024 1024 segment_246 segment_247
theorem merged_245 : safeWalk (8618, 8618) 2048 (56838, 35151) = some (29313, 700) :=
  merge_walk (8618, 8618) (56838, 35151) (52842, 1534) (29313, 700) 1024 1024 segment_249 segment_250
theorem merged_246 : safeWalk (8618, 8618) 3072 (729, 464) = some (29313, 700) :=
  merge_walk (8618, 8618) (729, 464) (56838, 35151) (29313, 700) 1024 2048 segment_248 merged_245
theorem merged_247 : safeWalk (8618, 8618) 5120 (30981, 38280) = some (29313, 700) :=
  merge_walk (8618, 8618) (30981, 38280) (729, 464) (29313, 700) 2048 3072 merged_244 merged_246
theorem merged_248 : safeWalk (8618, 8618) 2048 (29313, 700) = some (35645, 7302) :=
  merge_walk (8618, 8618) (29313, 700) (14141, 44890) (35645, 7302) 1024 1024 segment_251 segment_252
theorem merged_249 : safeWalk (8618, 8618) 2048 (43688, 39612) = some (41357, 8164) :=
  merge_walk (8618, 8618) (43688, 39612) (15591, 36542) (41357, 8164) 1024 1024 segment_254 segment_255
theorem merged_250 : safeWalk (8618, 8618) 3072 (35645, 7302) = some (41357, 8164) :=
  merge_walk (8618, 8618) (35645, 7302) (43688, 39612) (41357, 8164) 1024 2048 segment_253 merged_249
theorem merged_251 : safeWalk (8618, 8618) 5120 (29313, 700) = some (41357, 8164) :=
  merge_walk (8618, 8618) (29313, 700) (35645, 7302) (41357, 8164) 2048 3072 merged_248 merged_250
theorem merged_252 : safeWalk (8618, 8618) 10240 (30981, 38280) = some (41357, 8164) :=
  merge_walk (8618, 8618) (30981, 38280) (29313, 700) (41357, 8164) 5120 5120 merged_247 merged_251
theorem merged_253 : safeWalk (8618, 8618) 2048 (41357, 8164) = some (58269, 33990) :=
  merge_walk (8618, 8618) (41357, 8164) (22419, 58228) (58269, 33990) 1024 1024 segment_256 segment_257
theorem merged_254 : safeWalk (8618, 8618) 2048 (3513, 34483) = some (23622, 8419) :=
  merge_walk (8618, 8618) (3513, 34483) (2517, 33566) (23622, 8419) 1024 1024 segment_259 segment_260
theorem merged_255 : safeWalk (8618, 8618) 3072 (58269, 33990) = some (23622, 8419) :=
  merge_walk (8618, 8618) (58269, 33990) (3513, 34483) (23622, 8419) 1024 2048 segment_258 merged_254
theorem merged_256 : safeWalk (8618, 8618) 5120 (41357, 8164) = some (23622, 8419) :=
  merge_walk (8618, 8618) (41357, 8164) (58269, 33990) (23622, 8419) 2048 3072 merged_253 merged_255
theorem merged_257 : safeWalk (8618, 8618) 2048 (23622, 8419) = some (432, 25749) :=
  merge_walk (8618, 8618) (23622, 8419) (42000, 21998) (432, 25749) 1024 1024 segment_261 segment_262
theorem merged_258 : safeWalk (8618, 8618) 2048 (5887, 1474) = some (17005, 41655) :=
  merge_walk (8618, 8618) (5887, 1474) (42291, 51336) (17005, 41655) 1024 1024 segment_264 segment_265
theorem merged_259 : safeWalk (8618, 8618) 3072 (432, 25749) = some (17005, 41655) :=
  merge_walk (8618, 8618) (432, 25749) (5887, 1474) (17005, 41655) 1024 2048 segment_263 merged_258
theorem merged_260 : safeWalk (8618, 8618) 5120 (23622, 8419) = some (17005, 41655) :=
  merge_walk (8618, 8618) (23622, 8419) (432, 25749) (17005, 41655) 2048 3072 merged_257 merged_259
theorem merged_261 : safeWalk (8618, 8618) 10240 (41357, 8164) = some (17005, 41655) :=
  merge_walk (8618, 8618) (41357, 8164) (23622, 8419) (17005, 41655) 5120 5120 merged_256 merged_260
theorem merged_262 : safeWalk (8618, 8618) 20480 (30981, 38280) = some (17005, 41655) :=
  merge_walk (8618, 8618) (30981, 38280) (41357, 8164) (17005, 41655) 10240 10240 merged_252 merged_261
theorem merged_263 : safeWalk (8618, 8618) 2048 (17005, 41655) = some (9265, 57047) :=
  merge_walk (8618, 8618) (17005, 41655) (7707, 22007) (9265, 57047) 1024 1024 segment_266 segment_267
theorem merged_264 : safeWalk (8618, 8618) 2048 (58759, 30634) = some (25014, 45252) :=
  merge_walk (8618, 8618) (58759, 30634) (5716, 52580) (25014, 45252) 1024 1024 segment_269 segment_270
theorem merged_265 : safeWalk (8618, 8618) 3072 (9265, 57047) = some (25014, 45252) :=
  merge_walk (8618, 8618) (9265, 57047) (58759, 30634) (25014, 45252) 1024 2048 segment_268 merged_264
theorem merged_266 : safeWalk (8618, 8618) 5120 (17005, 41655) = some (25014, 45252) :=
  merge_walk (8618, 8618) (17005, 41655) (9265, 57047) (25014, 45252) 2048 3072 merged_263 merged_265
theorem merged_267 : safeWalk (8618, 8618) 2048 (25014, 45252) = some (20452, 3267) :=
  merge_walk (8618, 8618) (25014, 45252) (25488, 46586) (20452, 3267) 1024 1024 segment_271 segment_272
theorem merged_268 : safeWalk (8618, 8618) 2048 (39135, 20744) = some (4457, 15351) :=
  merge_walk (8618, 8618) (39135, 20744) (37266, 9862) (4457, 15351) 1024 1024 segment_274 segment_275
theorem merged_269 : safeWalk (8618, 8618) 3072 (20452, 3267) = some (4457, 15351) :=
  merge_walk (8618, 8618) (20452, 3267) (39135, 20744) (4457, 15351) 1024 2048 segment_273 merged_268
theorem merged_270 : safeWalk (8618, 8618) 5120 (25014, 45252) = some (4457, 15351) :=
  merge_walk (8618, 8618) (25014, 45252) (20452, 3267) (4457, 15351) 2048 3072 merged_267 merged_269
theorem merged_271 : safeWalk (8618, 8618) 10240 (17005, 41655) = some (4457, 15351) :=
  merge_walk (8618, 8618) (17005, 41655) (25014, 45252) (4457, 15351) 5120 5120 merged_266 merged_270
theorem merged_272 : safeWalk (8618, 8618) 2048 (4457, 15351) = some (21727, 2192) :=
  merge_walk (8618, 8618) (4457, 15351) (37781, 16573) (21727, 2192) 1024 1024 segment_276 segment_277
theorem merged_273 : safeWalk (8618, 8618) 2048 (32190, 26513) = some (13336, 48860) :=
  merge_walk (8618, 8618) (32190, 26513) (7429, 48913) (13336, 48860) 1024 1024 segment_279 segment_280
theorem merged_274 : safeWalk (8618, 8618) 3072 (21727, 2192) = some (13336, 48860) :=
  merge_walk (8618, 8618) (21727, 2192) (32190, 26513) (13336, 48860) 1024 2048 segment_278 merged_273
theorem merged_275 : safeWalk (8618, 8618) 5120 (4457, 15351) = some (13336, 48860) :=
  merge_walk (8618, 8618) (4457, 15351) (21727, 2192) (13336, 48860) 2048 3072 merged_272 merged_274
theorem merged_276 : safeWalk (8618, 8618) 2048 (11031, 47169) = some (48045, 28256) :=
  merge_walk (8618, 8618) (11031, 47169) (55645, 37768) (48045, 28256) 1024 1024 segment_282 segment_283
theorem merged_277 : safeWalk (8618, 8618) 3072 (13336, 48860) = some (48045, 28256) :=
  merge_walk (8618, 8618) (13336, 48860) (11031, 47169) (48045, 28256) 1024 2048 segment_281 merged_276
theorem merged_278 : safeWalk (8618, 8618) 2048 (24327, 48471) = some (42825, 12939) :=
  merge_walk (8618, 8618) (24327, 48471) (20740, 47955) (42825, 12939) 1024 1024 segment_285 segment_286
theorem merged_279 : safeWalk (8618, 8618) 3072 (48045, 28256) = some (42825, 12939) :=
  merge_walk (8618, 8618) (48045, 28256) (24327, 48471) (42825, 12939) 1024 2048 segment_284 merged_278
theorem merged_280 : safeWalk (8618, 8618) 6144 (13336, 48860) = some (42825, 12939) :=
  merge_walk (8618, 8618) (13336, 48860) (48045, 28256) (42825, 12939) 3072 3072 merged_277 merged_279
theorem merged_281 : safeWalk (8618, 8618) 11264 (4457, 15351) = some (42825, 12939) :=
  merge_walk (8618, 8618) (4457, 15351) (13336, 48860) (42825, 12939) 5120 6144 merged_275 merged_280
theorem merged_282 : safeWalk (8618, 8618) 21504 (17005, 41655) = some (42825, 12939) :=
  merge_walk (8618, 8618) (17005, 41655) (4457, 15351) (42825, 12939) 10240 11264 merged_271 merged_281
theorem merged_283 : safeWalk (8618, 8618) 41984 (30981, 38280) = some (42825, 12939) :=
  merge_walk (8618, 8618) (30981, 38280) (17005, 41655) (42825, 12939) 20480 21504 merged_262 merged_282
theorem merged_284 : safeWalk (8618, 8618) 2048 (42825, 12939) = some (236, 17990) :=
  merge_walk (8618, 8618) (42825, 12939) (7509, 50756) (236, 17990) 1024 1024 segment_287 segment_288
theorem merged_285 : safeWalk (8618, 8618) 2048 (60045, 57420) = some (25564, 8695) :=
  merge_walk (8618, 8618) (60045, 57420) (17106, 61304) (25564, 8695) 1024 1024 segment_290 segment_291
theorem merged_286 : safeWalk (8618, 8618) 3072 (236, 17990) = some (25564, 8695) :=
  merge_walk (8618, 8618) (236, 17990) (60045, 57420) (25564, 8695) 1024 2048 segment_289 merged_285
theorem merged_287 : safeWalk (8618, 8618) 5120 (42825, 12939) = some (25564, 8695) :=
  merge_walk (8618, 8618) (42825, 12939) (236, 17990) (25564, 8695) 2048 3072 merged_284 merged_286
theorem merged_288 : safeWalk (8618, 8618) 2048 (25564, 8695) = some (12479, 15738) :=
  merge_walk (8618, 8618) (25564, 8695) (29441, 47997) (12479, 15738) 1024 1024 segment_292 segment_293
theorem merged_289 : safeWalk (8618, 8618) 2048 (17071, 30415) = some (22252, 17189) :=
  merge_walk (8618, 8618) (17071, 30415) (23285, 13793) (22252, 17189) 1024 1024 segment_295 segment_296
theorem merged_290 : safeWalk (8618, 8618) 3072 (12479, 15738) = some (22252, 17189) :=
  merge_walk (8618, 8618) (12479, 15738) (17071, 30415) (22252, 17189) 1024 2048 segment_294 merged_289
theorem merged_291 : safeWalk (8618, 8618) 5120 (25564, 8695) = some (22252, 17189) :=
  merge_walk (8618, 8618) (25564, 8695) (12479, 15738) (22252, 17189) 2048 3072 merged_288 merged_290
theorem merged_292 : safeWalk (8618, 8618) 10240 (42825, 12939) = some (22252, 17189) :=
  merge_walk (8618, 8618) (42825, 12939) (25564, 8695) (22252, 17189) 5120 5120 merged_287 merged_291
theorem merged_293 : safeWalk (8618, 8618) 2048 (22252, 17189) = some (51076, 948) :=
  merge_walk (8618, 8618) (22252, 17189) (51743, 20957) (51076, 948) 1024 1024 segment_297 segment_298
theorem merged_294 : safeWalk (8618, 8618) 2048 (28057, 56671) = some (57131, 59850) :=
  merge_walk (8618, 8618) (28057, 56671) (38098, 25488) (57131, 59850) 1024 1024 segment_300 segment_301
theorem merged_295 : safeWalk (8618, 8618) 3072 (51076, 948) = some (57131, 59850) :=
  merge_walk (8618, 8618) (51076, 948) (28057, 56671) (57131, 59850) 1024 2048 segment_299 merged_294
theorem merged_296 : safeWalk (8618, 8618) 5120 (22252, 17189) = some (57131, 59850) :=
  merge_walk (8618, 8618) (22252, 17189) (51076, 948) (57131, 59850) 2048 3072 merged_293 merged_295
theorem merged_297 : safeWalk (8618, 8618) 2048 (57131, 59850) = some (28679, 26707) :=
  merge_walk (8618, 8618) (57131, 59850) (38765, 58163) (28679, 26707) 1024 1024 segment_302 segment_303
theorem merged_298 : safeWalk (8618, 8618) 2048 (39415, 17318) = some (46395, 4633) :=
  merge_walk (8618, 8618) (39415, 17318) (13465, 5481) (46395, 4633) 1024 1024 segment_305 segment_306
theorem merged_299 : safeWalk (8618, 8618) 3072 (28679, 26707) = some (46395, 4633) :=
  merge_walk (8618, 8618) (28679, 26707) (39415, 17318) (46395, 4633) 1024 2048 segment_304 merged_298
theorem merged_300 : safeWalk (8618, 8618) 5120 (57131, 59850) = some (46395, 4633) :=
  merge_walk (8618, 8618) (57131, 59850) (28679, 26707) (46395, 4633) 2048 3072 merged_297 merged_299
theorem merged_301 : safeWalk (8618, 8618) 10240 (22252, 17189) = some (46395, 4633) :=
  merge_walk (8618, 8618) (22252, 17189) (57131, 59850) (46395, 4633) 5120 5120 merged_296 merged_300
theorem merged_302 : safeWalk (8618, 8618) 20480 (42825, 12939) = some (46395, 4633) :=
  merge_walk (8618, 8618) (42825, 12939) (22252, 17189) (46395, 4633) 10240 10240 merged_292 merged_301
theorem merged_303 : safeWalk (8618, 8618) 2048 (46395, 4633) = some (60605, 9170) :=
  merge_walk (8618, 8618) (46395, 4633) (14362, 61844) (60605, 9170) 1024 1024 segment_307 segment_308
theorem merged_304 : safeWalk (8618, 8618) 2048 (49217, 15371) = some (35717, 55643) :=
  merge_walk (8618, 8618) (49217, 15371) (11814, 65443) (35717, 55643) 1024 1024 segment_310 segment_311
theorem merged_305 : safeWalk (8618, 8618) 3072 (60605, 9170) = some (35717, 55643) :=
  merge_walk (8618, 8618) (60605, 9170) (49217, 15371) (35717, 55643) 1024 2048 segment_309 merged_304
theorem merged_306 : safeWalk (8618, 8618) 5120 (46395, 4633) = some (35717, 55643) :=
  merge_walk (8618, 8618) (46395, 4633) (60605, 9170) (35717, 55643) 2048 3072 merged_303 merged_305
theorem merged_307 : safeWalk (8618, 8618) 2048 (35717, 55643) = some (56058, 24820) :=
  merge_walk (8618, 8618) (35717, 55643) (18523, 45104) (56058, 24820) 1024 1024 segment_312 segment_313
theorem merged_308 : safeWalk (8618, 8618) 2048 (60703, 58783) = some (27004, 12004) :=
  merge_walk (8618, 8618) (60703, 58783) (55759, 45245) (27004, 12004) 1024 1024 segment_315 segment_316
theorem merged_309 : safeWalk (8618, 8618) 3072 (56058, 24820) = some (27004, 12004) :=
  merge_walk (8618, 8618) (56058, 24820) (60703, 58783) (27004, 12004) 1024 2048 segment_314 merged_308
theorem merged_310 : safeWalk (8618, 8618) 5120 (35717, 55643) = some (27004, 12004) :=
  merge_walk (8618, 8618) (35717, 55643) (56058, 24820) (27004, 12004) 2048 3072 merged_307 merged_309
theorem merged_311 : safeWalk (8618, 8618) 10240 (46395, 4633) = some (27004, 12004) :=
  merge_walk (8618, 8618) (46395, 4633) (35717, 55643) (27004, 12004) 5120 5120 merged_306 merged_310
theorem merged_312 : safeWalk (8618, 8618) 2048 (27004, 12004) = some (65110, 24940) :=
  merge_walk (8618, 8618) (27004, 12004) (1691, 14859) (65110, 24940) 1024 1024 segment_317 segment_318
theorem merged_313 : safeWalk (8618, 8618) 2048 (61372, 3402) = some (57558, 14367) :=
  merge_walk (8618, 8618) (61372, 3402) (11848, 40152) (57558, 14367) 1024 1024 segment_320 segment_321
theorem merged_314 : safeWalk (8618, 8618) 3072 (65110, 24940) = some (57558, 14367) :=
  merge_walk (8618, 8618) (65110, 24940) (61372, 3402) (57558, 14367) 1024 2048 segment_319 merged_313
theorem merged_315 : safeWalk (8618, 8618) 5120 (27004, 12004) = some (57558, 14367) :=
  merge_walk (8618, 8618) (27004, 12004) (65110, 24940) (57558, 14367) 2048 3072 merged_312 merged_314
theorem merged_316 : safeWalk (8618, 8618) 2048 (4835, 4003) = some (27561, 39969) :=
  merge_walk (8618, 8618) (4835, 4003) (57281, 38010) (27561, 39969) 1024 1024 segment_323 segment_324
theorem merged_317 : safeWalk (8618, 8618) 3072 (57558, 14367) = some (27561, 39969) :=
  merge_walk (8618, 8618) (57558, 14367) (4835, 4003) (27561, 39969) 1024 2048 segment_322 merged_316
theorem merged_318 : safeWalk (8618, 8618) 1692 (419, 62472) = some (0, 139) :=
  merge_walk (8618, 8618) (419, 62472) (30416, 31810) (0, 139) 1024 668 segment_326 segment_327
theorem merged_319 : safeWalk (8618, 8618) 2716 (27561, 39969) = some (0, 139) :=
  merge_walk (8618, 8618) (27561, 39969) (419, 62472) (0, 139) 1024 1692 segment_325 merged_318
theorem merged_320 : safeWalk (8618, 8618) 5788 (57558, 14367) = some (0, 139) :=
  merge_walk (8618, 8618) (57558, 14367) (27561, 39969) (0, 139) 3072 2716 merged_317 merged_319
theorem merged_321 : safeWalk (8618, 8618) 10908 (27004, 12004) = some (0, 139) :=
  merge_walk (8618, 8618) (27004, 12004) (57558, 14367) (0, 139) 5120 5788 merged_315 merged_320
theorem merged_322 : safeWalk (8618, 8618) 21148 (46395, 4633) = some (0, 139) :=
  merge_walk (8618, 8618) (46395, 4633) (27004, 12004) (0, 139) 10240 10908 merged_311 merged_321
theorem merged_323 : safeWalk (8618, 8618) 41628 (42825, 12939) = some (0, 139) :=
  merge_walk (8618, 8618) (42825, 12939) (46395, 4633) (0, 139) 20480 21148 merged_302 merged_322
theorem merged_324 : safeWalk (8618, 8618) 83612 (30981, 38280) = some (0, 139) :=
  merge_walk (8618, 8618) (30981, 38280) (42825, 12939) (0, 139) 41984 41628 merged_283 merged_323
theorem merged_325 : safeWalk (8618, 8618) 167580 (19120, 48791) = some (0, 139) :=
  merge_walk (8618, 8618) (19120, 48791) (30981, 38280) (0, 139) 83968 83612 merged_243 merged_324
theorem merged_326 : safeWalk (8618, 8618) 335516 (8618, 8618) = some (0, 139) :=
  merge_walk (8618, 8618) (8618, 8618) (19120, 48791) (0, 139) 167936 167580 merged_162 merged_325
theorem segment_328 : safeWalk (8618, 8618) 1024 (0, 139) = some (62005, 27991) := by rfl
theorem segment_329 : safeWalk (8618, 8618) 1024 (62005, 27991) = some (37736, 2016) := by rfl
theorem segment_330 : safeWalk (8618, 8618) 1024 (37736, 2016) = some (45820, 43696) := by rfl
theorem segment_331 : safeWalk (8618, 8618) 1024 (45820, 43696) = some (25452, 5707) := by rfl
theorem segment_332 : safeWalk (8618, 8618) 1024 (25452, 5707) = some (42809, 39744) := by rfl
theorem segment_333 : safeWalk (8618, 8618) 1024 (42809, 39744) = some (8541, 29612) := by rfl
theorem segment_334 : safeWalk (8618, 8618) 1024 (8541, 29612) = some (49686, 30995) := by rfl
theorem segment_335 : safeWalk (8618, 8618) 1024 (49686, 30995) = some (55484, 41333) := by rfl
theorem segment_336 : safeWalk (8618, 8618) 1024 (55484, 41333) = some (13538, 40650) := by rfl
theorem segment_337 : safeWalk (8618, 8618) 1024 (13538, 40650) = some (27870, 44652) := by rfl
theorem segment_338 : safeWalk (8618, 8618) 1024 (27870, 44652) = some (42790, 13022) := by rfl
theorem segment_339 : safeWalk (8618, 8618) 1024 (42790, 13022) = some (63162, 46593) := by rfl
theorem segment_340 : safeWalk (8618, 8618) 1024 (63162, 46593) = some (65175, 32065) := by rfl
theorem segment_341 : safeWalk (8618, 8618) 1024 (65175, 32065) = some (56847, 13366) := by rfl
theorem segment_342 : safeWalk (8618, 8618) 1024 (56847, 13366) = some (19172, 15384) := by rfl
theorem segment_343 : safeWalk (8618, 8618) 1024 (19172, 15384) = some (30214, 25795) := by rfl
theorem segment_344 : safeWalk (8618, 8618) 1024 (30214, 25795) = some (49996, 47750) := by rfl
theorem segment_345 : safeWalk (8618, 8618) 1024 (49996, 47750) = some (8905, 29151) := by rfl
theorem segment_346 : safeWalk (8618, 8618) 1024 (8905, 29151) = some (61742, 22388) := by rfl
theorem segment_347 : safeWalk (8618, 8618) 1024 (61742, 22388) = some (35106, 55669) := by rfl
theorem segment_348 : safeWalk (8618, 8618) 1024 (35106, 55669) = some (56116, 14483) := by rfl
theorem segment_349 : safeWalk (8618, 8618) 1024 (56116, 14483) = some (45937, 62976) := by rfl
theorem segment_350 : safeWalk (8618, 8618) 1024 (45937, 62976) = some (31402, 29022) := by rfl
theorem segment_351 : safeWalk (8618, 8618) 1024 (31402, 29022) = some (37558, 48861) := by rfl
theorem segment_352 : safeWalk (8618, 8618) 1024 (37558, 48861) = some (46639, 30718) := by rfl
theorem segment_353 : safeWalk (8618, 8618) 1024 (46639, 30718) = some (33598, 42091) := by rfl
theorem segment_354 : safeWalk (8618, 8618) 1024 (33598, 42091) = some (219, 2290) := by rfl
theorem segment_355 : safeWalk (8618, 8618) 1024 (219, 2290) = some (1368, 9014) := by rfl
theorem segment_356 : safeWalk (8618, 8618) 1024 (1368, 9014) = some (57247, 27064) := by rfl
theorem segment_357 : safeWalk (8618, 8618) 1024 (57247, 27064) = some (60971, 54131) := by rfl
theorem segment_358 : safeWalk (8618, 8618) 1024 (60971, 54131) = some (44791, 4925) := by rfl
theorem segment_359 : safeWalk (8618, 8618) 1024 (44791, 4925) = some (13963, 20457) := by rfl
theorem segment_360 : safeWalk (8618, 8618) 1024 (13963, 20457) = some (15162, 54209) := by rfl
theorem segment_361 : safeWalk (8618, 8618) 1024 (15162, 54209) = some (55888, 48232) := by rfl
theorem segment_362 : safeWalk (8618, 8618) 1024 (55888, 48232) = some (38662, 10194) := by rfl
theorem segment_363 : safeWalk (8618, 8618) 1024 (38662, 10194) = some (27504, 46925) := by rfl
theorem segment_364 : safeWalk (8618, 8618) 1024 (27504, 46925) = some (15997, 3970) := by rfl
theorem segment_365 : safeWalk (8618, 8618) 1024 (15997, 3970) = some (22932, 43006) := by rfl
theorem segment_366 : safeWalk (8618, 8618) 1024 (22932, 43006) = some (10421, 15286) := by rfl
theorem segment_367 : safeWalk (8618, 8618) 1024 (10421, 15286) = some (52170, 62115) := by rfl
theorem segment_368 : safeWalk (8618, 8618) 1024 (52170, 62115) = some (62939, 10359) := by rfl
theorem segment_369 : safeWalk (8618, 8618) 1024 (62939, 10359) = some (42531, 1700) := by rfl
theorem segment_370 : safeWalk (8618, 8618) 1024 (42531, 1700) = some (37718, 15151) := by rfl
theorem segment_371 : safeWalk (8618, 8618) 1024 (37718, 15151) = some (33023, 52552) := by rfl
theorem segment_372 : safeWalk (8618, 8618) 1024 (33023, 52552) = some (62426, 25858) := by rfl
theorem segment_373 : safeWalk (8618, 8618) 1024 (62426, 25858) = some (63331, 14927) := by rfl
theorem segment_374 : safeWalk (8618, 8618) 1024 (63331, 14927) = some (39551, 4126) := by rfl
theorem segment_375 : safeWalk (8618, 8618) 1024 (39551, 4126) = some (545, 31960) := by rfl
theorem segment_376 : safeWalk (8618, 8618) 1024 (545, 31960) = some (6423, 17464) := by rfl
theorem segment_377 : safeWalk (8618, 8618) 1024 (6423, 17464) = some (60381, 26274) := by rfl
theorem segment_378 : safeWalk (8618, 8618) 1024 (60381, 26274) = some (48252, 5665) := by rfl
theorem segment_379 : safeWalk (8618, 8618) 1024 (48252, 5665) = some (3896, 28473) := by rfl
theorem segment_380 : safeWalk (8618, 8618) 1024 (3896, 28473) = some (41102, 15927) := by rfl
theorem segment_381 : safeWalk (8618, 8618) 1024 (41102, 15927) = some (31803, 41773) := by rfl
theorem segment_382 : safeWalk (8618, 8618) 1024 (31803, 41773) = some (13801, 50517) := by rfl
theorem segment_383 : safeWalk (8618, 8618) 1024 (13801, 50517) = some (45831, 34116) := by rfl
theorem segment_384 : safeWalk (8618, 8618) 1024 (45831, 34116) = some (52177, 57369) := by rfl
theorem segment_385 : safeWalk (8618, 8618) 1024 (52177, 57369) = some (14625, 47908) := by rfl
theorem segment_386 : safeWalk (8618, 8618) 1024 (14625, 47908) = some (49272, 59737) := by rfl
theorem segment_387 : safeWalk (8618, 8618) 1024 (49272, 59737) = some (8991, 30698) := by rfl
theorem segment_388 : safeWalk (8618, 8618) 1024 (8991, 30698) = some (17899, 23954) := by rfl
theorem segment_389 : safeWalk (8618, 8618) 1024 (17899, 23954) = some (45548, 1328) := by rfl
theorem segment_390 : safeWalk (8618, 8618) 1024 (45548, 1328) = some (44187, 7432) := by rfl
theorem segment_391 : safeWalk (8618, 8618) 1024 (44187, 7432) = some (46240, 58643) := by rfl
theorem segment_392 : safeWalk (8618, 8618) 1024 (46240, 58643) = some (48216, 63114) := by rfl
theorem segment_393 : safeWalk (8618, 8618) 1024 (48216, 63114) = some (51773, 1328) := by rfl
theorem segment_394 : safeWalk (8618, 8618) 1024 (51773, 1328) = some (57038, 5485) := by rfl
theorem segment_395 : safeWalk (8618, 8618) 1024 (57038, 5485) = some (43321, 36368) := by rfl
theorem segment_396 : safeWalk (8618, 8618) 1024 (43321, 36368) = some (22652, 1653) := by rfl
theorem segment_397 : safeWalk (8618, 8618) 1024 (22652, 1653) = some (26824, 33225) := by rfl
theorem segment_398 : safeWalk (8618, 8618) 1024 (26824, 33225) = some (13027, 5707) := by rfl
theorem segment_399 : safeWalk (8618, 8618) 1024 (13027, 5707) = some (19694, 46318) := by rfl
theorem segment_400 : safeWalk (8618, 8618) 1024 (19694, 46318) = some (36182, 25977) := by rfl
theorem segment_401 : safeWalk (8618, 8618) 1024 (36182, 25977) = some (61485, 23603) := by rfl
theorem segment_402 : safeWalk (8618, 8618) 1024 (61485, 23603) = some (12574, 32474) := by rfl
theorem segment_403 : safeWalk (8618, 8618) 1024 (12574, 32474) = some (29585, 64414) := by rfl
theorem segment_404 : safeWalk (8618, 8618) 1024 (29585, 64414) = some (37919, 7328) := by rfl
theorem segment_405 : safeWalk (8618, 8618) 1024 (37919, 7328) = some (19559, 53671) := by rfl
theorem segment_406 : safeWalk (8618, 8618) 1024 (19559, 53671) = some (48956, 43101) := by rfl
theorem segment_407 : safeWalk (8618, 8618) 1024 (48956, 43101) = some (30657, 11544) := by rfl
theorem segment_408 : safeWalk (8618, 8618) 1024 (30657, 11544) = some (46384, 2982) := by rfl
theorem segment_409 : safeWalk (8618, 8618) 1024 (46384, 2982) = some (48772, 25814) := by rfl
theorem segment_410 : safeWalk (8618, 8618) 1024 (48772, 25814) = some (60250, 12284) := by rfl
theorem segment_411 : safeWalk (8618, 8618) 1024 (60250, 12284) = some (21116, 57910) := by rfl
theorem segment_412 : safeWalk (8618, 8618) 1024 (21116, 57910) = some (15353, 47887) := by rfl
theorem segment_413 : safeWalk (8618, 8618) 1024 (15353, 47887) = some (29203, 65490) := by rfl
theorem segment_414 : safeWalk (8618, 8618) 1024 (29203, 65490) = some (15739, 63852) := by rfl
theorem segment_415 : safeWalk (8618, 8618) 1024 (15739, 63852) = some (47968, 8420) := by rfl
theorem segment_416 : safeWalk (8618, 8618) 1024 (47968, 8420) = some (38008, 39181) := by rfl
theorem segment_417 : safeWalk (8618, 8618) 1024 (38008, 39181) = some (14000, 49544) := by rfl
theorem segment_418 : safeWalk (8618, 8618) 1024 (14000, 49544) = some (17254, 24349) := by rfl
theorem segment_419 : safeWalk (8618, 8618) 1024 (17254, 24349) = some (4907, 39940) := by rfl
theorem segment_420 : safeWalk (8618, 8618) 1024 (4907, 39940) = some (49716, 24397) := by rfl
theorem segment_421 : safeWalk (8618, 8618) 1024 (49716, 24397) = some (31202, 7129) := by rfl
theorem segment_422 : safeWalk (8618, 8618) 1024 (31202, 7129) = some (26505, 10229) := by rfl
theorem segment_423 : safeWalk (8618, 8618) 1024 (26505, 10229) = some (21051, 46174) := by rfl
theorem segment_424 : safeWalk (8618, 8618) 1024 (21051, 46174) = some (20112, 27022) := by rfl
theorem segment_425 : safeWalk (8618, 8618) 1024 (20112, 27022) = some (61985, 13821) := by rfl
theorem segment_426 : safeWalk (8618, 8618) 1024 (61985, 13821) = some (40720, 58069) := by rfl
theorem segment_427 : safeWalk (8618, 8618) 1024 (40720, 58069) = some (29658, 61387) := by rfl
theorem segment_428 : safeWalk (8618, 8618) 1024 (29658, 61387) = some (50966, 27250) := by rfl
theorem segment_429 : safeWalk (8618, 8618) 1024 (50966, 27250) = some (18544, 3254) := by rfl
theorem segment_430 : safeWalk (8618, 8618) 1024 (18544, 3254) = some (59970, 15567) := by rfl
theorem segment_431 : safeWalk (8618, 8618) 1024 (59970, 15567) = some (20112, 12059) := by rfl
theorem segment_432 : safeWalk (8618, 8618) 1024 (20112, 12059) = some (60359, 39649) := by rfl
theorem segment_433 : safeWalk (8618, 8618) 1024 (60359, 39649) = some (53121, 31327) := by rfl
theorem segment_434 : safeWalk (8618, 8618) 1024 (53121, 31327) = some (58957, 62362) := by rfl
theorem segment_435 : safeWalk (8618, 8618) 1024 (58957, 62362) = some (54747, 21857) := by rfl
theorem segment_436 : safeWalk (8618, 8618) 1024 (54747, 21857) = some (35583, 47161) := by rfl
theorem segment_437 : safeWalk (8618, 8618) 1024 (35583, 47161) = some (36607, 56637) := by rfl
theorem segment_438 : safeWalk (8618, 8618) 1024 (36607, 56637) = some (42439, 52435) := by rfl
theorem segment_439 : safeWalk (8618, 8618) 1024 (42439, 52435) = some (41878, 20527) := by rfl
theorem segment_440 : safeWalk (8618, 8618) 1024 (41878, 20527) = some (51, 23595) := by rfl
theorem segment_441 : safeWalk (8618, 8618) 1024 (51, 23595) = some (38562, 50893) := by rfl
theorem segment_442 : safeWalk (8618, 8618) 1024 (38562, 50893) = some (3456, 53102) := by rfl
theorem segment_443 : safeWalk (8618, 8618) 1024 (3456, 53102) = some (17170, 32651) := by rfl
theorem segment_444 : safeWalk (8618, 8618) 1024 (17170, 32651) = some (61664, 32661) := by rfl
theorem segment_445 : safeWalk (8618, 8618) 1024 (61664, 32661) = some (45611, 39042) := by rfl
theorem segment_446 : safeWalk (8618, 8618) 1024 (45611, 39042) = some (30363, 8601) := by rfl
theorem segment_447 : safeWalk (8618, 8618) 1024 (30363, 8601) = some (21105, 53151) := by rfl
theorem segment_448 : safeWalk (8618, 8618) 1024 (21105, 53151) = some (46269, 29849) := by rfl
theorem segment_449 : safeWalk (8618, 8618) 1024 (46269, 29849) = some (45198, 10055) := by rfl
theorem segment_450 : safeWalk (8618, 8618) 1024 (45198, 10055) = some (15711, 47984) := by rfl
theorem segment_451 : safeWalk (8618, 8618) 1024 (15711, 47984) = some (11850, 6705) := by rfl
theorem segment_452 : safeWalk (8618, 8618) 1024 (11850, 6705) = some (64178, 930) := by rfl
theorem segment_453 : safeWalk (8618, 8618) 1024 (64178, 930) = some (1621, 7801) := by rfl
theorem segment_454 : safeWalk (8618, 8618) 1024 (1621, 7801) = some (42399, 1140) := by rfl
theorem segment_455 : safeWalk (8618, 8618) 1024 (42399, 1140) = some (35280, 41506) := by rfl
theorem segment_456 : safeWalk (8618, 8618) 1024 (35280, 41506) = some (59941, 51323) := by rfl
theorem segment_457 : safeWalk (8618, 8618) 1024 (59941, 51323) = some (18358, 42230) := by rfl
theorem segment_458 : safeWalk (8618, 8618) 1024 (18358, 42230) = some (51845, 35359) := by rfl
theorem segment_459 : safeWalk (8618, 8618) 1024 (51845, 35359) = some (26412, 30808) := by rfl
theorem segment_460 : safeWalk (8618, 8618) 1024 (26412, 30808) = some (15103, 48037) := by rfl
theorem segment_461 : safeWalk (8618, 8618) 1024 (15103, 48037) = some (64806, 22131) := by rfl
theorem segment_462 : safeWalk (8618, 8618) 1024 (64806, 22131) = some (59121, 59786) := by rfl
theorem segment_463 : safeWalk (8618, 8618) 1024 (59121, 59786) = some (4543, 9358) := by rfl
theorem segment_464 : safeWalk (8618, 8618) 1024 (4543, 9358) = some (33115, 53154) := by rfl
theorem segment_465 : safeWalk (8618, 8618) 1024 (33115, 53154) = some (11199, 6) := by rfl
theorem segment_466 : safeWalk (8618, 8618) 1024 (11199, 6) = some (44208, 11318) := by rfl
theorem segment_467 : safeWalk (8618, 8618) 1024 (44208, 11318) = some (11904, 53102) := by rfl
theorem segment_468 : safeWalk (8618, 8618) 1024 (11904, 53102) = some (34712, 54334) := by rfl
theorem segment_469 : safeWalk (8618, 8618) 1024 (34712, 54334) = some (65091, 21390) := by rfl
theorem segment_470 : safeWalk (8618, 8618) 1024 (65091, 21390) = some (4506, 18600) := by rfl
theorem segment_471 : safeWalk (8618, 8618) 1024 (4506, 18600) = some (50688, 12389) := by rfl
theorem segment_472 : safeWalk (8618, 8618) 1024 (50688, 12389) = some (35234, 3483) := by rfl
theorem segment_473 : safeWalk (8618, 8618) 1024 (35234, 3483) = some (45787, 33488) := by rfl
theorem segment_474 : safeWalk (8618, 8618) 1024 (45787, 33488) = some (62804, 41423) := by rfl
theorem segment_475 : safeWalk (8618, 8618) 1024 (62804, 41423) = some (13277, 37715) := by rfl
theorem segment_476 : safeWalk (8618, 8618) 1024 (13277, 37715) = some (18713, 45895) := by rfl
theorem segment_477 : safeWalk (8618, 8618) 1024 (18713, 45895) = some (22911, 2455) := by rfl
theorem segment_478 : safeWalk (8618, 8618) 1024 (22911, 2455) = some (522, 24043) := by rfl
theorem segment_479 : safeWalk (8618, 8618) 1024 (522, 24043) = some (26870, 943) := by rfl
theorem segment_480 : safeWalk (8618, 8618) 1024 (26870, 943) = some (62325, 31231) := by rfl
theorem segment_481 : safeWalk (8618, 8618) 1024 (62325, 31231) = some (14389, 64131) := by rfl
theorem segment_482 : safeWalk (8618, 8618) 1024 (14389, 64131) = some (480, 16447) := by rfl
theorem segment_483 : safeWalk (8618, 8618) 1024 (480, 16447) = some (17393, 42740) := by rfl
theorem segment_484 : safeWalk (8618, 8618) 1024 (17393, 42740) = some (28783, 32014) := by rfl
theorem segment_485 : safeWalk (8618, 8618) 1024 (28783, 32014) = some (33252, 5034) := by rfl
theorem segment_486 : safeWalk (8618, 8618) 1024 (33252, 5034) = some (63055, 6889) := by rfl
theorem segment_487 : safeWalk (8618, 8618) 1024 (63055, 6889) = some (36840, 17743) := by rfl
theorem segment_488 : safeWalk (8618, 8618) 1024 (36840, 17743) = some (7186, 57221) := by rfl
theorem segment_489 : safeWalk (8618, 8618) 1024 (7186, 57221) = some (60146, 62798) := by rfl
theorem segment_490 : safeWalk (8618, 8618) 1024 (60146, 62798) = some (1311, 21427) := by rfl
theorem segment_491 : safeWalk (8618, 8618) 1024 (1311, 21427) = some (64399, 23557) := by rfl
theorem segment_492 : safeWalk (8618, 8618) 1024 (64399, 23557) = some (42757, 47552) := by rfl
theorem segment_493 : safeWalk (8618, 8618) 1024 (42757, 47552) = some (13576, 63760) := by rfl
theorem segment_494 : safeWalk (8618, 8618) 1024 (13576, 63760) = some (11985, 24970) := by rfl
theorem segment_495 : safeWalk (8618, 8618) 1024 (11985, 24970) = some (20504, 50425) := by rfl
theorem segment_496 : safeWalk (8618, 8618) 1024 (20504, 50425) = some (9887, 56867) := by rfl
theorem segment_497 : safeWalk (8618, 8618) 1024 (9887, 56867) = some (30210, 63978) := by rfl
theorem segment_498 : safeWalk (8618, 8618) 1024 (30210, 63978) = some (14980, 45719) := by rfl
theorem segment_499 : safeWalk (8618, 8618) 1024 (14980, 45719) = some (60056, 13354) := by rfl
theorem segment_500 : safeWalk (8618, 8618) 1024 (60056, 13354) = some (8162, 44816) := by rfl
theorem segment_501 : safeWalk (8618, 8618) 1024 (8162, 44816) = some (9431, 42645) := by rfl
theorem segment_502 : safeWalk (8618, 8618) 1024 (9431, 42645) = some (35269, 55457) := by rfl
theorem segment_503 : safeWalk (8618, 8618) 1024 (35269, 55457) = some (17184, 55568) := by rfl
theorem segment_504 : safeWalk (8618, 8618) 1024 (17184, 55568) = some (31381, 58365) := by rfl
theorem segment_505 : safeWalk (8618, 8618) 1024 (31381, 58365) = some (48260, 33275) := by rfl
theorem segment_506 : safeWalk (8618, 8618) 1024 (48260, 33275) = some (62442, 12307) := by rfl
theorem segment_507 : safeWalk (8618, 8618) 1024 (62442, 12307) = some (48803, 63605) := by rfl
theorem segment_508 : safeWalk (8618, 8618) 1024 (48803, 63605) = some (58714, 46506) := by rfl
theorem segment_509 : safeWalk (8618, 8618) 1024 (58714, 46506) = some (34414, 9467) := by rfl
theorem segment_510 : safeWalk (8618, 8618) 1024 (34414, 9467) = some (51478, 41345) := by rfl
theorem segment_511 : safeWalk (8618, 8618) 1024 (51478, 41345) = some (11672, 19854) := by rfl
theorem segment_512 : safeWalk (8618, 8618) 1024 (11672, 19854) = some (64814, 1983) := by rfl
theorem segment_513 : safeWalk (8618, 8618) 1024 (64814, 1983) = some (44159, 63294) := by rfl
theorem segment_514 : safeWalk (8618, 8618) 1024 (44159, 63294) = some (43724, 7617) := by rfl
theorem segment_515 : safeWalk (8618, 8618) 1024 (43724, 7617) = some (48261, 25858) := by rfl
theorem segment_516 : safeWalk (8618, 8618) 1024 (48261, 25858) = some (41023, 38991) := by rfl
theorem segment_517 : safeWalk (8618, 8618) 1024 (41023, 38991) = some (6741, 41271) := by rfl
theorem segment_518 : safeWalk (8618, 8618) 1024 (6741, 41271) = some (49240, 24583) := by rfl
theorem segment_519 : safeWalk (8618, 8618) 1024 (49240, 24583) = some (34899, 28394) := by rfl
theorem segment_520 : safeWalk (8618, 8618) 1024 (34899, 28394) = some (19333, 30448) := by rfl
theorem segment_521 : safeWalk (8618, 8618) 1024 (19333, 30448) = some (15205, 35918) := by rfl
theorem segment_522 : safeWalk (8618, 8618) 1024 (15205, 35918) = some (49633, 5025) := by rfl
theorem segment_523 : safeWalk (8618, 8618) 1024 (49633, 5025) = some (11955, 7457) := by rfl
theorem segment_524 : safeWalk (8618, 8618) 1024 (11955, 7457) = some (57579, 2008) := by rfl
theorem segment_525 : safeWalk (8618, 8618) 1024 (57579, 2008) = some (25074, 19935) := by rfl
theorem segment_526 : safeWalk (8618, 8618) 1024 (25074, 19935) = some (45819, 4935) := by rfl
theorem segment_527 : safeWalk (8618, 8618) 1024 (45819, 4935) = some (17054, 14244) := by rfl
theorem segment_528 : safeWalk (8618, 8618) 1024 (17054, 14244) = some (23953, 32314) := by rfl
theorem segment_529 : safeWalk (8618, 8618) 1024 (23953, 32314) = some (4868, 24188) := by rfl
theorem segment_530 : safeWalk (8618, 8618) 1024 (4868, 24188) = some (39140, 49691) := by rfl
theorem segment_531 : safeWalk (8618, 8618) 1024 (39140, 49691) = some (53418, 13958) := by rfl
theorem segment_532 : safeWalk (8618, 8618) 1024 (53418, 13958) = some (14749, 63935) := by rfl
theorem segment_533 : safeWalk (8618, 8618) 1024 (14749, 63935) = some (62410, 28419) := by rfl
theorem segment_534 : safeWalk (8618, 8618) 1024 (62410, 28419) = some (47239, 13707) := by rfl
theorem segment_535 : safeWalk (8618, 8618) 1024 (47239, 13707) = some (22006, 64609) := by rfl
theorem segment_536 : safeWalk (8618, 8618) 1024 (22006, 64609) = some (53970, 46779) := by rfl
theorem segment_537 : safeWalk (8618, 8618) 1024 (53970, 46779) = some (37915, 1313) := by rfl
theorem segment_538 : safeWalk (8618, 8618) 1024 (37915, 1313) = some (31770, 33863) := by rfl
theorem segment_539 : safeWalk (8618, 8618) 1024 (31770, 33863) = some (12845, 44891) := by rfl
theorem segment_540 : safeWalk (8618, 8618) 1024 (12845, 44891) = some (159, 29977) := by rfl
theorem segment_541 : safeWalk (8618, 8618) 1024 (159, 29977) = some (41275, 11433) := by rfl
theorem segment_542 : safeWalk (8618, 8618) 1024 (41275, 11433) = some (34638, 50922) := by rfl
theorem segment_543 : safeWalk (8618, 8618) 1024 (34638, 50922) = some (41464, 51135) := by rfl
theorem segment_544 : safeWalk (8618, 8618) 1024 (41464, 51135) = some (3787, 29007) := by rfl
theorem segment_545 : safeWalk (8618, 8618) 1024 (3787, 29007) = some (55861, 50716) := by rfl
theorem segment_546 : safeWalk (8618, 8618) 1024 (55861, 50716) = some (29563, 25023) := by rfl
theorem segment_547 : safeWalk (8618, 8618) 1024 (29563, 25023) = some (41821, 4878) := by rfl
theorem segment_548 : safeWalk (8618, 8618) 1024 (41821, 4878) = some (49641, 14679) := by rfl
theorem segment_549 : safeWalk (8618, 8618) 1024 (49641, 14679) = some (58904, 13947) := by rfl
theorem segment_550 : safeWalk (8618, 8618) 1024 (58904, 13947) = some (11497, 24713) := by rfl
theorem segment_551 : safeWalk (8618, 8618) 1024 (11497, 24713) = some (25486, 48509) := by rfl
theorem segment_552 : safeWalk (8618, 8618) 1024 (25486, 48509) = some (17631, 54504) := by rfl
theorem segment_553 : safeWalk (8618, 8618) 1024 (17631, 54504) = some (44331, 19773) := by rfl
theorem segment_554 : safeWalk (8618, 8618) 1024 (44331, 19773) = some (44263, 41737) := by rfl
theorem segment_555 : safeWalk (8618, 8618) 1024 (44263, 41737) = some (43414, 7725) := by rfl
theorem segment_556 : safeWalk (8618, 8618) 1024 (43414, 7725) = some (54166, 30221) := by rfl
theorem segment_557 : safeWalk (8618, 8618) 1024 (54166, 30221) = some (17859, 64655) := by rfl
theorem segment_558 : safeWalk (8618, 8618) 1024 (17859, 64655) = some (43932, 48558) := by rfl
theorem segment_559 : safeWalk (8618, 8618) 1024 (43932, 48558) = some (35829, 24122) := by rfl
theorem segment_560 : safeWalk (8618, 8618) 1024 (35829, 24122) = some (40289, 11829) := by rfl
theorem segment_561 : safeWalk (8618, 8618) 1024 (40289, 11829) = some (59253, 27290) := by rfl
theorem segment_562 : safeWalk (8618, 8618) 1024 (59253, 27290) = some (64869, 6844) := by rfl
theorem segment_563 : safeWalk (8618, 8618) 1024 (64869, 6844) = some (14600, 14273) := by rfl
theorem segment_564 : safeWalk (8618, 8618) 1024 (14600, 14273) = some (23313, 24819) := by rfl
theorem segment_565 : safeWalk (8618, 8618) 1024 (23313, 24819) = some (33997, 53741) := by rfl
theorem segment_566 : safeWalk (8618, 8618) 1024 (33997, 53741) = some (9796, 28661) := by rfl
theorem segment_567 : safeWalk (8618, 8618) 1024 (9796, 28661) = some (18532, 44527) := by rfl
theorem segment_568 : safeWalk (8618, 8618) 1024 (18532, 44527) = some (9393, 32465) := by rfl
theorem segment_569 : safeWalk (8618, 8618) 1024 (9393, 32465) = some (47471, 19812) := by rfl
theorem segment_570 : safeWalk (8618, 8618) 1024 (47471, 19812) = some (44297, 27894) := by rfl
theorem segment_571 : safeWalk (8618, 8618) 1024 (44297, 27894) = some (15169, 56669) := by rfl
theorem segment_572 : safeWalk (8618, 8618) 1024 (15169, 56669) = some (18004, 14196) := by rfl
theorem segment_573 : safeWalk (8618, 8618) 1024 (18004, 14196) = some (42995, 14947) := by rfl
theorem segment_574 : safeWalk (8618, 8618) 1024 (42995, 14947) = some (10137, 45689) := by rfl
theorem segment_575 : safeWalk (8618, 8618) 1024 (10137, 45689) = some (60558, 178) := by rfl
theorem segment_576 : safeWalk (8618, 8618) 1024 (60558, 178) = some (55350, 4159) := by rfl
theorem segment_577 : safeWalk (8618, 8618) 1024 (55350, 4159) = some (51871, 46750) := by rfl
theorem segment_578 : safeWalk (8618, 8618) 1024 (51871, 46750) = some (8030, 47998) := by rfl
theorem segment_579 : safeWalk (8618, 8618) 1024 (8030, 47998) = some (48056, 29815) := by rfl
theorem segment_580 : safeWalk (8618, 8618) 1024 (48056, 29815) = some (56264, 51855) := by rfl
theorem segment_581 : safeWalk (8618, 8618) 1024 (56264, 51855) = some (34607, 38299) := by rfl
theorem segment_582 : safeWalk (8618, 8618) 1024 (34607, 38299) = some (35091, 21301) := by rfl
theorem segment_583 : safeWalk (8618, 8618) 1024 (35091, 21301) = some (20288, 13293) := by rfl
theorem segment_584 : safeWalk (8618, 8618) 1024 (20288, 13293) = some (51690, 28715) := by rfl
theorem segment_585 : safeWalk (8618, 8618) 1024 (51690, 28715) = some (31505, 26881) := by rfl
theorem segment_586 : safeWalk (8618, 8618) 1024 (31505, 26881) = some (5072, 46020) := by rfl
theorem segment_587 : safeWalk (8618, 8618) 1024 (5072, 46020) = some (16657, 28887) := by rfl
theorem segment_588 : safeWalk (8618, 8618) 1024 (16657, 28887) = some (5359, 54375) := by rfl
theorem segment_589 : safeWalk (8618, 8618) 1024 (5359, 54375) = some (6531, 32334) := by rfl
theorem segment_590 : safeWalk (8618, 8618) 1024 (6531, 32334) = some (39457, 54763) := by rfl
theorem segment_591 : safeWalk (8618, 8618) 1024 (39457, 54763) = some (45537, 29135) := by rfl
theorem segment_592 : safeWalk (8618, 8618) 1024 (45537, 29135) = some (57158, 27374) := by rfl
theorem segment_593 : safeWalk (8618, 8618) 1024 (57158, 27374) = some (49435, 52115) := by rfl
theorem segment_594 : safeWalk (8618, 8618) 1024 (49435, 52115) = some (5296, 9890) := by rfl
theorem segment_595 : safeWalk (8618, 8618) 1024 (5296, 9890) = some (2396, 61763) := by rfl
theorem segment_596 : safeWalk (8618, 8618) 1024 (2396, 61763) = some (47785, 33355) := by rfl
theorem segment_597 : safeWalk (8618, 8618) 1024 (47785, 33355) = some (58097, 33934) := by rfl
theorem segment_598 : safeWalk (8618, 8618) 1024 (58097, 33934) = some (30409, 6597) := by rfl
theorem segment_599 : safeWalk (8618, 8618) 1024 (30409, 6597) = some (58018, 27918) := by rfl
theorem segment_600 : safeWalk (8618, 8618) 1024 (58018, 27918) = some (35901, 64363) := by rfl
theorem segment_601 : safeWalk (8618, 8618) 1024 (35901, 64363) = some (57785, 21665) := by rfl
theorem segment_602 : safeWalk (8618, 8618) 1024 (57785, 21665) = some (22520, 20096) := by rfl
theorem segment_603 : safeWalk (8618, 8618) 1024 (22520, 20096) = some (16031, 47502) := by rfl
theorem segment_604 : safeWalk (8618, 8618) 1024 (16031, 47502) = some (13903, 18333) := by rfl
theorem segment_605 : safeWalk (8618, 8618) 1024 (13903, 18333) = some (52959, 56482) := by rfl
theorem segment_606 : safeWalk (8618, 8618) 1024 (52959, 56482) = some (48922, 22262) := by rfl
theorem segment_607 : safeWalk (8618, 8618) 1024 (48922, 22262) = some (8052, 48988) := by rfl
theorem segment_608 : safeWalk (8618, 8618) 1024 (8052, 48988) = some (33777, 4333) := by rfl
theorem segment_609 : safeWalk (8618, 8618) 1024 (33777, 4333) = some (43394, 21419) := by rfl
theorem segment_610 : safeWalk (8618, 8618) 1024 (43394, 21419) = some (60780, 63712) := by rfl
theorem segment_611 : safeWalk (8618, 8618) 1024 (60780, 63712) = some (9116, 52088) := by rfl
theorem segment_612 : safeWalk (8618, 8618) 1024 (9116, 52088) = some (12629, 25703) := by rfl
theorem segment_613 : safeWalk (8618, 8618) 1024 (12629, 25703) = some (22381, 38816) := by rfl
theorem segment_614 : safeWalk (8618, 8618) 1024 (22381, 38816) = some (25162, 38610) := by rfl
theorem segment_615 : safeWalk (8618, 8618) 1024 (25162, 38610) = some (24578, 45066) := by rfl
theorem segment_616 : safeWalk (8618, 8618) 1024 (24578, 45066) = some (12279, 19786) := by rfl
theorem segment_617 : safeWalk (8618, 8618) 1024 (12279, 19786) = some (31456, 8100) := by rfl
theorem segment_618 : safeWalk (8618, 8618) 1024 (31456, 8100) = some (40096, 36641) := by rfl
theorem segment_619 : safeWalk (8618, 8618) 1024 (40096, 36641) = some (53606, 5919) := by rfl
theorem segment_620 : safeWalk (8618, 8618) 1024 (53606, 5919) = some (11142, 44975) := by rfl
theorem segment_621 : safeWalk (8618, 8618) 1024 (11142, 44975) = some (35181, 54107) := by rfl
theorem segment_622 : safeWalk (8618, 8618) 1024 (35181, 54107) = some (18628, 27000) := by rfl
theorem segment_623 : safeWalk (8618, 8618) 1024 (18628, 27000) = some (32883, 55045) := by rfl
theorem segment_624 : safeWalk (8618, 8618) 1024 (32883, 55045) = some (43533, 60229) := by rfl
theorem segment_625 : safeWalk (8618, 8618) 1024 (43533, 60229) = some (20407, 28061) := by rfl
theorem segment_626 : safeWalk (8618, 8618) 1024 (20407, 28061) = some (2970, 64525) := by rfl
theorem segment_627 : safeWalk (8618, 8618) 1024 (2970, 64525) = some (62032, 18554) := by rfl
theorem segment_628 : safeWalk (8618, 8618) 1024 (62032, 18554) = some (40279, 41819) := by rfl
theorem segment_629 : safeWalk (8618, 8618) 1024 (40279, 41819) = some (51899, 35643) := by rfl
theorem segment_630 : safeWalk (8618, 8618) 1024 (51899, 35643) = some (44948, 65281) := by rfl
theorem segment_631 : safeWalk (8618, 8618) 1024 (44948, 65281) = some (40574, 45925) := by rfl
theorem segment_632 : safeWalk (8618, 8618) 1024 (40574, 45925) = some (39609, 21728) := by rfl
theorem segment_633 : safeWalk (8618, 8618) 1024 (39609, 21728) = some (55866, 28557) := by rfl
theorem segment_634 : safeWalk (8618, 8618) 1024 (55866, 28557) = some (20199, 20267) := by rfl
theorem segment_635 : safeWalk (8618, 8618) 1024 (20199, 20267) = some (62618, 64795) := by rfl
theorem segment_636 : safeWalk (8618, 8618) 1024 (62618, 64795) = some (2176, 48322) := by rfl
theorem segment_637 : safeWalk (8618, 8618) 1024 (2176, 48322) = some (20732, 49870) := by rfl
theorem segment_638 : safeWalk (8618, 8618) 1024 (20732, 49870) = some (14307, 24067) := by rfl
theorem segment_639 : safeWalk (8618, 8618) 1024 (14307, 24067) = some (2892, 50538) := by rfl
theorem segment_640 : safeWalk (8618, 8618) 1024 (2892, 50538) = some (43344, 28285) := by rfl
theorem segment_641 : safeWalk (8618, 8618) 1024 (43344, 28285) = some (54562, 42673) := by rfl
theorem segment_642 : safeWalk (8618, 8618) 1024 (54562, 42673) = some (2537, 52522) := by rfl
theorem segment_643 : safeWalk (8618, 8618) 1024 (2537, 52522) = some (15772, 55629) := by rfl
theorem segment_644 : safeWalk (8618, 8618) 1024 (15772, 55629) = some (45881, 54452) := by rfl
theorem segment_645 : safeWalk (8618, 8618) 1024 (45881, 54452) = some (58371, 62724) := by rfl
theorem segment_646 : safeWalk (8618, 8618) 1024 (58371, 62724) = some (21266, 53152) := by rfl
theorem segment_647 : safeWalk (8618, 8618) 1024 (21266, 53152) = some (50935, 30509) := by rfl
theorem segment_648 : safeWalk (8618, 8618) 1024 (50935, 30509) = some (58308, 61898) := by rfl
theorem segment_649 : safeWalk (8618, 8618) 1024 (58308, 61898) = some (36859, 24885) := by rfl
theorem segment_650 : safeWalk (8618, 8618) 1024 (36859, 24885) = some (12105, 12837) := by rfl
theorem segment_651 : safeWalk (8618, 8618) 1024 (12105, 12837) = some (6880, 44068) := by rfl
theorem segment_652 : safeWalk (8618, 8618) 1024 (6880, 44068) = some (21887, 42763) := by rfl
theorem segment_653 : safeWalk (8618, 8618) 1024 (21887, 42763) = some (55966, 10217) := by rfl
theorem segment_654 : safeWalk (8618, 8618) 1024 (55966, 10217) = some (27704, 50375) := by rfl
theorem segment_655 : safeWalk (8618, 8618) 1024 (27704, 50375) = some (35297, 65191) := by rfl
theorem segment_656 : safeWalk (8618, 8618) 1024 (35297, 65191) = some (25435, 41773) := by rfl
theorem segment_657 : safeWalk (8618, 8618) 1024 (25435, 41773) = some (24089, 19130) := by rfl
theorem segment_658 : safeWalk (8618, 8618) 1024 (24089, 19130) = some (46025, 7772) := by rfl
theorem segment_659 : safeWalk (8618, 8618) 1024 (46025, 7772) = some (47941, 24321) := by rfl
theorem segment_660 : safeWalk (8618, 8618) 1024 (47941, 24321) = some (6338, 52571) := by rfl
theorem segment_661 : safeWalk (8618, 8618) 1024 (6338, 52571) = some (35913, 50502) := by rfl
theorem segment_662 : safeWalk (8618, 8618) 1024 (35913, 50502) = some (50309, 25813) := by rfl
theorem segment_663 : safeWalk (8618, 8618) 1024 (50309, 25813) = some (15986, 10670) := by rfl
theorem segment_664 : safeWalk (8618, 8618) 1024 (15986, 10670) = some (22909, 37188) := by rfl
theorem segment_665 : safeWalk (8618, 8618) 1024 (22909, 37188) = some (36052, 14408) := by rfl
theorem segment_666 : safeWalk (8618, 8618) 1024 (36052, 14408) = some (7886, 56663) := by rfl
theorem segment_667 : safeWalk (8618, 8618) 1024 (7886, 56663) = some (63803, 22020) := by rfl
theorem segment_668 : safeWalk (8618, 8618) 1024 (63803, 22020) = some (11709, 15706) := by rfl
theorem segment_669 : safeWalk (8618, 8618) 1024 (11709, 15706) = some (49429, 45089) := by rfl
theorem segment_670 : safeWalk (8618, 8618) 1024 (49429, 45089) = some (46308, 21878) := by rfl
theorem segment_671 : safeWalk (8618, 8618) 1024 (46308, 21878) = some (50067, 40519) := by rfl
theorem segment_672 : safeWalk (8618, 8618) 1024 (50067, 40519) = some (18987, 55853) := by rfl
theorem segment_673 : safeWalk (8618, 8618) 1024 (18987, 55853) = some (26424, 48781) := by rfl
theorem segment_674 : safeWalk (8618, 8618) 1024 (26424, 48781) = some (298, 19801) := by rfl
theorem segment_675 : safeWalk (8618, 8618) 1024 (298, 19801) = some (24074, 101) := by rfl
theorem segment_676 : safeWalk (8618, 8618) 1024 (24074, 101) = some (49092, 35084) := by rfl
theorem segment_677 : safeWalk (8618, 8618) 1024 (49092, 35084) = some (25478, 29139) := by rfl
theorem segment_678 : safeWalk (8618, 8618) 1024 (25478, 29139) = some (23241, 13314) := by rfl
theorem segment_679 : safeWalk (8618, 8618) 1024 (23241, 13314) = some (27915, 9236) := by rfl
theorem segment_680 : safeWalk (8618, 8618) 1024 (27915, 9236) = some (63568, 25684) := by rfl
theorem segment_681 : safeWalk (8618, 8618) 1024 (63568, 25684) = some (64188, 28432) := by rfl
theorem segment_682 : safeWalk (8618, 8618) 1024 (64188, 28432) = some (61561, 63364) := by rfl
theorem segment_683 : safeWalk (8618, 8618) 1024 (61561, 63364) = some (13872, 55891) := by rfl
theorem segment_684 : safeWalk (8618, 8618) 1024 (13872, 55891) = some (3317, 19035) := by rfl
theorem segment_685 : safeWalk (8618, 8618) 1024 (3317, 19035) = some (60701, 40678) := by rfl
theorem segment_686 : safeWalk (8618, 8618) 1024 (60701, 40678) = some (60059, 16433) := by rfl
theorem segment_687 : safeWalk (8618, 8618) 1024 (60059, 16433) = some (17019, 54489) := by rfl
theorem segment_688 : safeWalk (8618, 8618) 1024 (17019, 54489) = some (61907, 57032) := by rfl
theorem segment_689 : safeWalk (8618, 8618) 1024 (61907, 57032) = some (49532, 38696) := by rfl
theorem segment_690 : safeWalk (8618, 8618) 1024 (49532, 38696) = some (26282, 44781) := by rfl
theorem segment_691 : safeWalk (8618, 8618) 1024 (26282, 44781) = some (10852, 32527) := by rfl
theorem segment_692 : safeWalk (8618, 8618) 1024 (10852, 32527) = some (3049, 11268) := by rfl
theorem segment_693 : safeWalk (8618, 8618) 1024 (3049, 11268) = some (38024, 65096) := by rfl
theorem segment_694 : safeWalk (8618, 8618) 1024 (38024, 65096) = some (37190, 500) := by rfl
theorem segment_695 : safeWalk (8618, 8618) 1024 (37190, 500) = some (17702, 13319) := by rfl
theorem segment_696 : safeWalk (8618, 8618) 1024 (17702, 13319) = some (16513, 43826) := by rfl
theorem segment_697 : safeWalk (8618, 8618) 1024 (16513, 43826) = some (9529, 12336) := by rfl
theorem segment_698 : safeWalk (8618, 8618) 1024 (9529, 12336) = some (26165, 40617) := by rfl
theorem segment_699 : safeWalk (8618, 8618) 1024 (26165, 40617) = some (30610, 24204) := by rfl
theorem segment_700 : safeWalk (8618, 8618) 1024 (30610, 24204) = some (63825, 15226) := by rfl
theorem segment_701 : safeWalk (8618, 8618) 1024 (63825, 15226) = some (18105, 26256) := by rfl
theorem segment_702 : safeWalk (8618, 8618) 1024 (18105, 26256) = some (3269, 46649) := by rfl
theorem segment_703 : safeWalk (8618, 8618) 1024 (3269, 46649) = some (3544, 17627) := by rfl
theorem segment_704 : safeWalk (8618, 8618) 1024 (3544, 17627) = some (20465, 48807) := by rfl
theorem segment_705 : safeWalk (8618, 8618) 1024 (20465, 48807) = some (56633, 42655) := by rfl
theorem segment_706 : safeWalk (8618, 8618) 1024 (56633, 42655) = some (62252, 31754) := by rfl
theorem segment_707 : safeWalk (8618, 8618) 1024 (62252, 31754) = some (39278, 29888) := by rfl
theorem segment_708 : safeWalk (8618, 8618) 1024 (39278, 29888) = some (47479, 63653) := by rfl
theorem segment_709 : safeWalk (8618, 8618) 1024 (47479, 63653) = some (60139, 28821) := by rfl
theorem segment_710 : safeWalk (8618, 8618) 1024 (60139, 28821) = some (24670, 29211) := by rfl
theorem segment_711 : safeWalk (8618, 8618) 1024 (24670, 29211) = some (15826, 26085) := by rfl
theorem segment_712 : safeWalk (8618, 8618) 1024 (15826, 26085) = some (23629, 57942) := by rfl
theorem segment_713 : safeWalk (8618, 8618) 1024 (23629, 57942) = some (5746, 53034) := by rfl
theorem segment_714 : safeWalk (8618, 8618) 1024 (5746, 53034) = some (63277, 62540) := by rfl
theorem segment_715 : safeWalk (8618, 8618) 1024 (63277, 62540) = some (1767, 12989) := by rfl
theorem segment_716 : safeWalk (8618, 8618) 1024 (1767, 12989) = some (23985, 516) := by rfl
theorem segment_717 : safeWalk (8618, 8618) 1024 (23985, 516) = some (19253, 34684) := by rfl
theorem segment_718 : safeWalk (8618, 8618) 1024 (19253, 34684) = some (1683, 12559) := by rfl
theorem segment_719 : safeWalk (8618, 8618) 1024 (1683, 12559) = some (51939, 49860) := by rfl
theorem segment_720 : safeWalk (8618, 8618) 1024 (51939, 49860) = some (53225, 36776) := by rfl
theorem segment_721 : safeWalk (8618, 8618) 1024 (53225, 36776) = some (4317, 31138) := by rfl
theorem segment_722 : safeWalk (8618, 8618) 1024 (4317, 31138) = some (802, 6718) := by rfl
theorem segment_723 : safeWalk (8618, 8618) 1024 (802, 6718) = some (14525, 6644) := by rfl
theorem segment_724 : safeWalk (8618, 8618) 1024 (14525, 6644) = some (33812, 49225) := by rfl
theorem segment_725 : safeWalk (8618, 8618) 1024 (33812, 49225) = some (52523, 40531) := by rfl
theorem segment_726 : safeWalk (8618, 8618) 1024 (52523, 40531) = some (41244, 21652) := by rfl
theorem segment_727 : safeWalk (8618, 8618) 1024 (41244, 21652) = some (21326, 53904) := by rfl
theorem segment_728 : safeWalk (8618, 8618) 1024 (21326, 53904) = some (30793, 39372) := by rfl
theorem segment_729 : safeWalk (8618, 8618) 1024 (30793, 39372) = some (4433, 36368) := by rfl
theorem segment_730 : safeWalk (8618, 8618) 1024 (4433, 36368) = some (54402, 41637) := by rfl
theorem segment_731 : safeWalk (8618, 8618) 1024 (54402, 41637) = some (39412, 16572) := by rfl
theorem segment_732 : safeWalk (8618, 8618) 1024 (39412, 16572) = some (63202, 26828) := by rfl
theorem segment_733 : safeWalk (8618, 8618) 1024 (63202, 26828) = some (35846, 52614) := by rfl
theorem segment_734 : safeWalk (8618, 8618) 1024 (35846, 52614) = some (19442, 35600) := by rfl
theorem segment_735 : safeWalk (8618, 8618) 1024 (19442, 35600) = some (45847, 29285) := by rfl
theorem segment_736 : safeWalk (8618, 8618) 305 (45847, 29285) = some (7886, 8618) := by rfl
theorem merged_327 : safeWalk (8618, 8618) 2048 (62005, 27991) = some (45820, 43696) :=
  merge_walk (8618, 8618) (62005, 27991) (37736, 2016) (45820, 43696) 1024 1024 segment_329 segment_330
theorem merged_328 : safeWalk (8618, 8618) 3072 (0, 139) = some (45820, 43696) :=
  merge_walk (8618, 8618) (0, 139) (62005, 27991) (45820, 43696) 1024 2048 segment_328 merged_327
theorem merged_329 : safeWalk (8618, 8618) 2048 (25452, 5707) = some (8541, 29612) :=
  merge_walk (8618, 8618) (25452, 5707) (42809, 39744) (8541, 29612) 1024 1024 segment_332 segment_333
theorem merged_330 : safeWalk (8618, 8618) 3072 (45820, 43696) = some (8541, 29612) :=
  merge_walk (8618, 8618) (45820, 43696) (25452, 5707) (8541, 29612) 1024 2048 segment_331 merged_329
theorem merged_331 : safeWalk (8618, 8618) 6144 (0, 139) = some (8541, 29612) :=
  merge_walk (8618, 8618) (0, 139) (45820, 43696) (8541, 29612) 3072 3072 merged_328 merged_330
theorem merged_332 : safeWalk (8618, 8618) 2048 (49686, 30995) = some (13538, 40650) :=
  merge_walk (8618, 8618) (49686, 30995) (55484, 41333) (13538, 40650) 1024 1024 segment_335 segment_336
theorem merged_333 : safeWalk (8618, 8618) 3072 (8541, 29612) = some (13538, 40650) :=
  merge_walk (8618, 8618) (8541, 29612) (49686, 30995) (13538, 40650) 1024 2048 segment_334 merged_332
theorem merged_334 : safeWalk (8618, 8618) 2048 (27870, 44652) = some (63162, 46593) :=
  merge_walk (8618, 8618) (27870, 44652) (42790, 13022) (63162, 46593) 1024 1024 segment_338 segment_339
theorem merged_335 : safeWalk (8618, 8618) 3072 (13538, 40650) = some (63162, 46593) :=
  merge_walk (8618, 8618) (13538, 40650) (27870, 44652) (63162, 46593) 1024 2048 segment_337 merged_334
theorem merged_336 : safeWalk (8618, 8618) 6144 (8541, 29612) = some (63162, 46593) :=
  merge_walk (8618, 8618) (8541, 29612) (13538, 40650) (63162, 46593) 3072 3072 merged_333 merged_335
theorem merged_337 : safeWalk (8618, 8618) 12288 (0, 139) = some (63162, 46593) :=
  merge_walk (8618, 8618) (0, 139) (8541, 29612) (63162, 46593) 6144 6144 merged_331 merged_336
theorem merged_338 : safeWalk (8618, 8618) 2048 (65175, 32065) = some (19172, 15384) :=
  merge_walk (8618, 8618) (65175, 32065) (56847, 13366) (19172, 15384) 1024 1024 segment_341 segment_342
theorem merged_339 : safeWalk (8618, 8618) 3072 (63162, 46593) = some (19172, 15384) :=
  merge_walk (8618, 8618) (63162, 46593) (65175, 32065) (19172, 15384) 1024 2048 segment_340 merged_338
theorem merged_340 : safeWalk (8618, 8618) 2048 (30214, 25795) = some (8905, 29151) :=
  merge_walk (8618, 8618) (30214, 25795) (49996, 47750) (8905, 29151) 1024 1024 segment_344 segment_345
theorem merged_341 : safeWalk (8618, 8618) 3072 (19172, 15384) = some (8905, 29151) :=
  merge_walk (8618, 8618) (19172, 15384) (30214, 25795) (8905, 29151) 1024 2048 segment_343 merged_340
theorem merged_342 : safeWalk (8618, 8618) 6144 (63162, 46593) = some (8905, 29151) :=
  merge_walk (8618, 8618) (63162, 46593) (19172, 15384) (8905, 29151) 3072 3072 merged_339 merged_341
theorem merged_343 : safeWalk (8618, 8618) 2048 (61742, 22388) = some (56116, 14483) :=
  merge_walk (8618, 8618) (61742, 22388) (35106, 55669) (56116, 14483) 1024 1024 segment_347 segment_348
theorem merged_344 : safeWalk (8618, 8618) 3072 (8905, 29151) = some (56116, 14483) :=
  merge_walk (8618, 8618) (8905, 29151) (61742, 22388) (56116, 14483) 1024 2048 segment_346 merged_343
theorem merged_345 : safeWalk (8618, 8618) 2048 (56116, 14483) = some (31402, 29022) :=
  merge_walk (8618, 8618) (56116, 14483) (45937, 62976) (31402, 29022) 1024 1024 segment_349 segment_350
theorem merged_346 : safeWalk (8618, 8618) 2048 (31402, 29022) = some (46639, 30718) :=
  merge_walk (8618, 8618) (31402, 29022) (37558, 48861) (46639, 30718) 1024 1024 segment_351 segment_352
theorem merged_347 : safeWalk (8618, 8618) 4096 (56116, 14483) = some (46639, 30718) :=
  merge_walk (8618, 8618) (56116, 14483) (31402, 29022) (46639, 30718) 2048 2048 merged_345 merged_346
theorem merged_348 : safeWalk (8618, 8618) 7168 (8905, 29151) = some (46639, 30718) :=
  merge_walk (8618, 8618) (8905, 29151) (56116, 14483) (46639, 30718) 3072 4096 merged_344 merged_347
theorem merged_349 : safeWalk (8618, 8618) 13312 (63162, 46593) = some (46639, 30718) :=
  merge_walk (8618, 8618) (63162, 46593) (8905, 29151) (46639, 30718) 6144 7168 merged_342 merged_348
theorem merged_350 : safeWalk (8618, 8618) 25600 (0, 139) = some (46639, 30718) :=
  merge_walk (8618, 8618) (0, 139) (63162, 46593) (46639, 30718) 12288 13312 merged_337 merged_349
theorem merged_351 : safeWalk (8618, 8618) 2048 (33598, 42091) = some (1368, 9014) :=
  merge_walk (8618, 8618) (33598, 42091) (219, 2290) (1368, 9014) 1024 1024 segment_354 segment_355
theorem merged_352 : safeWalk (8618, 8618) 3072 (46639, 30718) = some (1368, 9014) :=
  merge_walk (8618, 8618) (46639, 30718) (33598, 42091) (1368, 9014) 1024 2048 segment_353 merged_351
theorem merged_353 : safeWalk (8618, 8618) 2048 (57247, 27064) = some (44791, 4925) :=
  merge_walk (8618, 8618) (57247, 27064) (60971, 54131) (44791, 4925) 1024 1024 segment_357 segment_358
theorem merged_354 : safeWalk (8618, 8618) 3072 (1368, 9014) = some (44791, 4925) :=
  merge_walk (8618, 8618) (1368, 9014) (57247, 27064) (44791, 4925) 1024 2048 segment_356 merged_353
theorem merged_355 : safeWalk (8618, 8618) 6144 (46639, 30718) = some (44791, 4925) :=
  merge_walk (8618, 8618) (46639, 30718) (1368, 9014) (44791, 4925) 3072 3072 merged_352 merged_354
theorem merged_356 : safeWalk (8618, 8618) 2048 (13963, 20457) = some (55888, 48232) :=
  merge_walk (8618, 8618) (13963, 20457) (15162, 54209) (55888, 48232) 1024 1024 segment_360 segment_361
theorem merged_357 : safeWalk (8618, 8618) 3072 (44791, 4925) = some (55888, 48232) :=
  merge_walk (8618, 8618) (44791, 4925) (13963, 20457) (55888, 48232) 1024 2048 segment_359 merged_356
theorem merged_358 : safeWalk (8618, 8618) 2048 (55888, 48232) = some (27504, 46925) :=
  merge_walk (8618, 8618) (55888, 48232) (38662, 10194) (27504, 46925) 1024 1024 segment_362 segment_363
theorem merged_359 : safeWalk (8618, 8618) 2048 (27504, 46925) = some (22932, 43006) :=
  merge_walk (8618, 8618) (27504, 46925) (15997, 3970) (22932, 43006) 1024 1024 segment_364 segment_365
theorem merged_360 : safeWalk (8618, 8618) 4096 (55888, 48232) = some (22932, 43006) :=
  merge_walk (8618, 8618) (55888, 48232) (27504, 46925) (22932, 43006) 2048 2048 merged_358 merged_359
theorem merged_361 : safeWalk (8618, 8618) 7168 (44791, 4925) = some (22932, 43006) :=
  merge_walk (8618, 8618) (44791, 4925) (55888, 48232) (22932, 43006) 3072 4096 merged_357 merged_360
theorem merged_362 : safeWalk (8618, 8618) 13312 (46639, 30718) = some (22932, 43006) :=
  merge_walk (8618, 8618) (46639, 30718) (44791, 4925) (22932, 43006) 6144 7168 merged_355 merged_361
theorem merged_363 : safeWalk (8618, 8618) 2048 (10421, 15286) = some (62939, 10359) :=
  merge_walk (8618, 8618) (10421, 15286) (52170, 62115) (62939, 10359) 1024 1024 segment_367 segment_368
theorem merged_364 : safeWalk (8618, 8618) 3072 (22932, 43006) = some (62939, 10359) :=
  merge_walk (8618, 8618) (22932, 43006) (10421, 15286) (62939, 10359) 1024 2048 segment_366 merged_363
theorem merged_365 : safeWalk (8618, 8618) 2048 (42531, 1700) = some (33023, 52552) :=
  merge_walk (8618, 8618) (42531, 1700) (37718, 15151) (33023, 52552) 1024 1024 segment_370 segment_371
theorem merged_366 : safeWalk (8618, 8618) 3072 (62939, 10359) = some (33023, 52552) :=
  merge_walk (8618, 8618) (62939, 10359) (42531, 1700) (33023, 52552) 1024 2048 segment_369 merged_365
theorem merged_367 : safeWalk (8618, 8618) 6144 (22932, 43006) = some (33023, 52552) :=
  merge_walk (8618, 8618) (22932, 43006) (62939, 10359) (33023, 52552) 3072 3072 merged_364 merged_366
theorem merged_368 : safeWalk (8618, 8618) 2048 (62426, 25858) = some (39551, 4126) :=
  merge_walk (8618, 8618) (62426, 25858) (63331, 14927) (39551, 4126) 1024 1024 segment_373 segment_374
theorem merged_369 : safeWalk (8618, 8618) 3072 (33023, 52552) = some (39551, 4126) :=
  merge_walk (8618, 8618) (33023, 52552) (62426, 25858) (39551, 4126) 1024 2048 segment_372 merged_368
theorem merged_370 : safeWalk (8618, 8618) 2048 (39551, 4126) = some (6423, 17464) :=
  merge_walk (8618, 8618) (39551, 4126) (545, 31960) (6423, 17464) 1024 1024 segment_375 segment_376
theorem merged_371 : safeWalk (8618, 8618) 2048 (6423, 17464) = some (48252, 5665) :=
  merge_walk (8618, 8618) (6423, 17464) (60381, 26274) (48252, 5665) 1024 1024 segment_377 segment_378
theorem merged_372 : safeWalk (8618, 8618) 4096 (39551, 4126) = some (48252, 5665) :=
  merge_walk (8618, 8618) (39551, 4126) (6423, 17464) (48252, 5665) 2048 2048 merged_370 merged_371
theorem merged_373 : safeWalk (8618, 8618) 7168 (33023, 52552) = some (48252, 5665) :=
  merge_walk (8618, 8618) (33023, 52552) (39551, 4126) (48252, 5665) 3072 4096 merged_369 merged_372
theorem merged_374 : safeWalk (8618, 8618) 13312 (22932, 43006) = some (48252, 5665) :=
  merge_walk (8618, 8618) (22932, 43006) (33023, 52552) (48252, 5665) 6144 7168 merged_367 merged_373
theorem merged_375 : safeWalk (8618, 8618) 26624 (46639, 30718) = some (48252, 5665) :=
  merge_walk (8618, 8618) (46639, 30718) (22932, 43006) (48252, 5665) 13312 13312 merged_362 merged_374
theorem merged_376 : safeWalk (8618, 8618) 52224 (0, 139) = some (48252, 5665) :=
  merge_walk (8618, 8618) (0, 139) (46639, 30718) (48252, 5665) 25600 26624 merged_350 merged_375
theorem merged_377 : safeWalk (8618, 8618) 2048 (3896, 28473) = some (31803, 41773) :=
  merge_walk (8618, 8618) (3896, 28473) (41102, 15927) (31803, 41773) 1024 1024 segment_380 segment_381
theorem merged_378 : safeWalk (8618, 8618) 3072 (48252, 5665) = some (31803, 41773) :=
  merge_walk (8618, 8618) (48252, 5665) (3896, 28473) (31803, 41773) 1024 2048 segment_379 merged_377
theorem merged_379 : safeWalk (8618, 8618) 2048 (13801, 50517) = some (52177, 57369) :=
  merge_walk (8618, 8618) (13801, 50517) (45831, 34116) (52177, 57369) 1024 1024 segment_383 segment_384
theorem merged_380 : safeWalk (8618, 8618) 3072 (31803, 41773) = some (52177, 57369) :=
  merge_walk (8618, 8618) (31803, 41773) (13801, 50517) (52177, 57369) 1024 2048 segment_382 merged_379
theorem merged_381 : safeWalk (8618, 8618) 6144 (48252, 5665) = some (52177, 57369) :=
  merge_walk (8618, 8618) (48252, 5665) (31803, 41773) (52177, 57369) 3072 3072 merged_378 merged_380
theorem merged_382 : safeWalk (8618, 8618) 2048 (14625, 47908) = some (8991, 30698) :=
  merge_walk (8618, 8618) (14625, 47908) (49272, 59737) (8991, 30698) 1024 1024 segment_386 segment_387
theorem merged_383 : safeWalk (8618, 8618) 3072 (52177, 57369) = some (8991, 30698) :=
  merge_walk (8618, 8618) (52177, 57369) (14625, 47908) (8991, 30698) 1024 2048 segment_385 merged_382
theorem merged_384 : safeWalk (8618, 8618) 2048 (17899, 23954) = some (44187, 7432) :=
  merge_walk (8618, 8618) (17899, 23954) (45548, 1328) (44187, 7432) 1024 1024 segment_389 segment_390
theorem merged_385 : safeWalk (8618, 8618) 3072 (8991, 30698) = some (44187, 7432) :=
  merge_walk (8618, 8618) (8991, 30698) (17899, 23954) (44187, 7432) 1024 2048 segment_388 merged_384
theorem merged_386 : safeWalk (8618, 8618) 6144 (52177, 57369) = some (44187, 7432) :=
  merge_walk (8618, 8618) (52177, 57369) (8991, 30698) (44187, 7432) 3072 3072 merged_383 merged_385
theorem merged_387 : safeWalk (8618, 8618) 12288 (48252, 5665) = some (44187, 7432) :=
  merge_walk (8618, 8618) (48252, 5665) (52177, 57369) (44187, 7432) 6144 6144 merged_381 merged_386
theorem merged_388 : safeWalk (8618, 8618) 2048 (46240, 58643) = some (51773, 1328) :=
  merge_walk (8618, 8618) (46240, 58643) (48216, 63114) (51773, 1328) 1024 1024 segment_392 segment_393
theorem merged_389 : safeWalk (8618, 8618) 3072 (44187, 7432) = some (51773, 1328) :=
  merge_walk (8618, 8618) (44187, 7432) (46240, 58643) (51773, 1328) 1024 2048 segment_391 merged_388
theorem merged_390 : safeWalk (8618, 8618) 2048 (57038, 5485) = some (22652, 1653) :=
  merge_walk (8618, 8618) (57038, 5485) (43321, 36368) (22652, 1653) 1024 1024 segment_395 segment_396
theorem merged_391 : safeWalk (8618, 8618) 3072 (51773, 1328) = some (22652, 1653) :=
  merge_walk (8618, 8618) (51773, 1328) (57038, 5485) (22652, 1653) 1024 2048 segment_394 merged_390
theorem merged_392 : safeWalk (8618, 8618) 6144 (44187, 7432) = some (22652, 1653) :=
  merge_walk (8618, 8618) (44187, 7432) (51773, 1328) (22652, 1653) 3072 3072 merged_389 merged_391
theorem merged_393 : safeWalk (8618, 8618) 2048 (26824, 33225) = some (19694, 46318) :=
  merge_walk (8618, 8618) (26824, 33225) (13027, 5707) (19694, 46318) 1024 1024 segment_398 segment_399
theorem merged_394 : safeWalk (8618, 8618) 3072 (22652, 1653) = some (19694, 46318) :=
  merge_walk (8618, 8618) (22652, 1653) (26824, 33225) (19694, 46318) 1024 2048 segment_397 merged_393
theorem merged_395 : safeWalk (8618, 8618) 2048 (19694, 46318) = some (61485, 23603) :=
  merge_walk (8618, 8618) (19694, 46318) (36182, 25977) (61485, 23603) 1024 1024 segment_400 segment_401
theorem merged_396 : safeWalk (8618, 8618) 2048 (61485, 23603) = some (29585, 64414) :=
  merge_walk (8618, 8618) (61485, 23603) (12574, 32474) (29585, 64414) 1024 1024 segment_402 segment_403
theorem merged_397 : safeWalk (8618, 8618) 4096 (19694, 46318) = some (29585, 64414) :=
  merge_walk (8618, 8618) (19694, 46318) (61485, 23603) (29585, 64414) 2048 2048 merged_395 merged_396
theorem merged_398 : safeWalk (8618, 8618) 7168 (22652, 1653) = some (29585, 64414) :=
  merge_walk (8618, 8618) (22652, 1653) (19694, 46318) (29585, 64414) 3072 4096 merged_394 merged_397
theorem merged_399 : safeWalk (8618, 8618) 13312 (44187, 7432) = some (29585, 64414) :=
  merge_walk (8618, 8618) (44187, 7432) (22652, 1653) (29585, 64414) 6144 7168 merged_392 merged_398
theorem merged_400 : safeWalk (8618, 8618) 25600 (48252, 5665) = some (29585, 64414) :=
  merge_walk (8618, 8618) (48252, 5665) (44187, 7432) (29585, 64414) 12288 13312 merged_387 merged_399
theorem merged_401 : safeWalk (8618, 8618) 2048 (37919, 7328) = some (48956, 43101) :=
  merge_walk (8618, 8618) (37919, 7328) (19559, 53671) (48956, 43101) 1024 1024 segment_405 segment_406
theorem merged_402 : safeWalk (8618, 8618) 3072 (29585, 64414) = some (48956, 43101) :=
  merge_walk (8618, 8618) (29585, 64414) (37919, 7328) (48956, 43101) 1024 2048 segment_404 merged_401
theorem merged_403 : safeWalk (8618, 8618) 2048 (30657, 11544) = some (48772, 25814) :=
  merge_walk (8618, 8618) (30657, 11544) (46384, 2982) (48772, 25814) 1024 1024 segment_408 segment_409
theorem merged_404 : safeWalk (8618, 8618) 3072 (48956, 43101) = some (48772, 25814) :=
  merge_walk (8618, 8618) (48956, 43101) (30657, 11544) (48772, 25814) 1024 2048 segment_407 merged_403
theorem merged_405 : safeWalk (8618, 8618) 6144 (29585, 64414) = some (48772, 25814) :=
  merge_walk (8618, 8618) (29585, 64414) (48956, 43101) (48772, 25814) 3072 3072 merged_402 merged_404
theorem merged_406 : safeWalk (8618, 8618) 2048 (60250, 12284) = some (15353, 47887) :=
  merge_walk (8618, 8618) (60250, 12284) (21116, 57910) (15353, 47887) 1024 1024 segment_411 segment_412
theorem merged_407 : safeWalk (8618, 8618) 3072 (48772, 25814) = some (15353, 47887) :=
  merge_walk (8618, 8618) (48772, 25814) (60250, 12284) (15353, 47887) 1024 2048 segment_410 merged_406
theorem merged_408 : safeWalk (8618, 8618) 2048 (15353, 47887) = some (15739, 63852) :=
  merge_walk (8618, 8618) (15353, 47887) (29203, 65490) (15739, 63852) 1024 1024 segment_413 segment_414
theorem merged_409 : safeWalk (8618, 8618) 2048 (15739, 63852) = some (38008, 39181) :=
  merge_walk (8618, 8618) (15739, 63852) (47968, 8420) (38008, 39181) 1024 1024 segment_415 segment_416
theorem merged_410 : safeWalk (8618, 8618) 4096 (15353, 47887) = some (38008, 39181) :=
  merge_walk (8618, 8618) (15353, 47887) (15739, 63852) (38008, 39181) 2048 2048 merged_408 merged_409
theorem merged_411 : safeWalk (8618, 8618) 7168 (48772, 25814) = some (38008, 39181) :=
  merge_walk (8618, 8618) (48772, 25814) (15353, 47887) (38008, 39181) 3072 4096 merged_407 merged_410
theorem merged_412 : safeWalk (8618, 8618) 13312 (29585, 64414) = some (38008, 39181) :=
  merge_walk (8618, 8618) (29585, 64414) (48772, 25814) (38008, 39181) 6144 7168 merged_405 merged_411
theorem merged_413 : safeWalk (8618, 8618) 2048 (14000, 49544) = some (4907, 39940) :=
  merge_walk (8618, 8618) (14000, 49544) (17254, 24349) (4907, 39940) 1024 1024 segment_418 segment_419
theorem merged_414 : safeWalk (8618, 8618) 3072 (38008, 39181) = some (4907, 39940) :=
  merge_walk (8618, 8618) (38008, 39181) (14000, 49544) (4907, 39940) 1024 2048 segment_417 merged_413
theorem merged_415 : safeWalk (8618, 8618) 2048 (49716, 24397) = some (26505, 10229) :=
  merge_walk (8618, 8618) (49716, 24397) (31202, 7129) (26505, 10229) 1024 1024 segment_421 segment_422
theorem merged_416 : safeWalk (8618, 8618) 3072 (4907, 39940) = some (26505, 10229) :=
  merge_walk (8618, 8618) (4907, 39940) (49716, 24397) (26505, 10229) 1024 2048 segment_420 merged_415
theorem merged_417 : safeWalk (8618, 8618) 6144 (38008, 39181) = some (26505, 10229) :=
  merge_walk (8618, 8618) (38008, 39181) (4907, 39940) (26505, 10229) 3072 3072 merged_414 merged_416
theorem merged_418 : safeWalk (8618, 8618) 2048 (21051, 46174) = some (61985, 13821) :=
  merge_walk (8618, 8618) (21051, 46174) (20112, 27022) (61985, 13821) 1024 1024 segment_424 segment_425
theorem merged_419 : safeWalk (8618, 8618) 3072 (26505, 10229) = some (61985, 13821) :=
  merge_walk (8618, 8618) (26505, 10229) (21051, 46174) (61985, 13821) 1024 2048 segment_423 merged_418
theorem merged_420 : safeWalk (8618, 8618) 2048 (61985, 13821) = some (29658, 61387) :=
  merge_walk (8618, 8618) (61985, 13821) (40720, 58069) (29658, 61387) 1024 1024 segment_426 segment_427
theorem merged_421 : safeWalk (8618, 8618) 2048 (29658, 61387) = some (18544, 3254) :=
  merge_walk (8618, 8618) (29658, 61387) (50966, 27250) (18544, 3254) 1024 1024 segment_428 segment_429
theorem merged_422 : safeWalk (8618, 8618) 4096 (61985, 13821) = some (18544, 3254) :=
  merge_walk (8618, 8618) (61985, 13821) (29658, 61387) (18544, 3254) 2048 2048 merged_420 merged_421
theorem merged_423 : safeWalk (8618, 8618) 7168 (26505, 10229) = some (18544, 3254) :=
  merge_walk (8618, 8618) (26505, 10229) (61985, 13821) (18544, 3254) 3072 4096 merged_419 merged_422
theorem merged_424 : safeWalk (8618, 8618) 13312 (38008, 39181) = some (18544, 3254) :=
  merge_walk (8618, 8618) (38008, 39181) (26505, 10229) (18544, 3254) 6144 7168 merged_417 merged_423
theorem merged_425 : safeWalk (8618, 8618) 26624 (29585, 64414) = some (18544, 3254) :=
  merge_walk (8618, 8618) (29585, 64414) (38008, 39181) (18544, 3254) 13312 13312 merged_412 merged_424
theorem merged_426 : safeWalk (8618, 8618) 52224 (48252, 5665) = some (18544, 3254) :=
  merge_walk (8618, 8618) (48252, 5665) (29585, 64414) (18544, 3254) 25600 26624 merged_400 merged_425
theorem merged_427 : safeWalk (8618, 8618) 104448 (0, 139) = some (18544, 3254) :=
  merge_walk (8618, 8618) (0, 139) (48252, 5665) (18544, 3254) 52224 52224 merged_376 merged_426
theorem merged_428 : safeWalk (8618, 8618) 2048 (59970, 15567) = some (60359, 39649) :=
  merge_walk (8618, 8618) (59970, 15567) (20112, 12059) (60359, 39649) 1024 1024 segment_431 segment_432
theorem merged_429 : safeWalk (8618, 8618) 3072 (18544, 3254) = some (60359, 39649) :=
  merge_walk (8618, 8618) (18544, 3254) (59970, 15567) (60359, 39649) 1024 2048 segment_430 merged_428
theorem merged_430 : safeWalk (8618, 8618) 2048 (53121, 31327) = some (54747, 21857) :=
  merge_walk (8618, 8618) (53121, 31327) (58957, 62362) (54747, 21857) 1024 1024 segment_434 segment_435
theorem merged_431 : safeWalk (8618, 8618) 3072 (60359, 39649) = some (54747, 21857) :=
  merge_walk (8618, 8618) (60359, 39649) (53121, 31327) (54747, 21857) 1024 2048 segment_433 merged_430
theorem merged_432 : safeWalk (8618, 8618) 6144 (18544, 3254) = some (54747, 21857) :=
  merge_walk (8618, 8618) (18544, 3254) (60359, 39649) (54747, 21857) 3072 3072 merged_429 merged_431
theorem merged_433 : safeWalk (8618, 8618) 2048 (35583, 47161) = some (42439, 52435) :=
  merge_walk (8618, 8618) (35583, 47161) (36607, 56637) (42439, 52435) 1024 1024 segment_437 segment_438
theorem merged_434 : safeWalk (8618, 8618) 3072 (54747, 21857) = some (42439, 52435) :=
  merge_walk (8618, 8618) (54747, 21857) (35583, 47161) (42439, 52435) 1024 2048 segment_436 merged_433
theorem merged_435 : safeWalk (8618, 8618) 2048 (41878, 20527) = some (38562, 50893) :=
  merge_walk (8618, 8618) (41878, 20527) (51, 23595) (38562, 50893) 1024 1024 segment_440 segment_441
theorem merged_436 : safeWalk (8618, 8618) 3072 (42439, 52435) = some (38562, 50893) :=
  merge_walk (8618, 8618) (42439, 52435) (41878, 20527) (38562, 50893) 1024 2048 segment_439 merged_435
theorem merged_437 : safeWalk (8618, 8618) 6144 (54747, 21857) = some (38562, 50893) :=
  merge_walk (8618, 8618) (54747, 21857) (42439, 52435) (38562, 50893) 3072 3072 merged_434 merged_436
theorem merged_438 : safeWalk (8618, 8618) 12288 (18544, 3254) = some (38562, 50893) :=
  merge_walk (8618, 8618) (18544, 3254) (54747, 21857) (38562, 50893) 6144 6144 merged_432 merged_437
theorem merged_439 : safeWalk (8618, 8618) 2048 (3456, 53102) = some (61664, 32661) :=
  merge_walk (8618, 8618) (3456, 53102) (17170, 32651) (61664, 32661) 1024 1024 segment_443 segment_444
theorem merged_440 : safeWalk (8618, 8618) 3072 (38562, 50893) = some (61664, 32661) :=
  merge_walk (8618, 8618) (38562, 50893) (3456, 53102) (61664, 32661) 1024 2048 segment_442 merged_439
theorem merged_441 : safeWalk (8618, 8618) 2048 (45611, 39042) = some (21105, 53151) :=
  merge_walk (8618, 8618) (45611, 39042) (30363, 8601) (21105, 53151) 1024 1024 segment_446 segment_447
theorem merged_442 : safeWalk (8618, 8618) 3072 (61664, 32661) = some (21105, 53151) :=
  merge_walk (8618, 8618) (61664, 32661) (45611, 39042) (21105, 53151) 1024 2048 segment_445 merged_441
theorem merged_443 : safeWalk (8618, 8618) 6144 (38562, 50893) = some (21105, 53151) :=
  merge_walk (8618, 8618) (38562, 50893) (61664, 32661) (21105, 53151) 3072 3072 merged_440 merged_442
theorem merged_444 : safeWalk (8618, 8618) 2048 (46269, 29849) = some (15711, 47984) :=
  merge_walk (8618, 8618) (46269, 29849) (45198, 10055) (15711, 47984) 1024 1024 segment_449 segment_450
theorem merged_445 : safeWalk (8618, 8618) 3072 (21105, 53151) = some (15711, 47984) :=
  merge_walk (8618, 8618) (21105, 53151) (46269, 29849) (15711, 47984) 1024 2048 segment_448 merged_444
theorem merged_446 : safeWalk (8618, 8618) 2048 (15711, 47984) = some (64178, 930) :=
  merge_walk (8618, 8618) (15711, 47984) (11850, 6705) (64178, 930) 1024 1024 segment_451 segment_452
theorem merged_447 : safeWalk (8618, 8618) 2048 (64178, 930) = some (42399, 1140) :=
  merge_walk (8618, 8618) (64178, 930) (1621, 7801) (42399, 1140) 1024 1024 segment_453 segment_454
theorem merged_448 : safeWalk (8618, 8618) 4096 (15711, 47984) = some (42399, 1140) :=
  merge_walk (8618, 8618) (15711, 47984) (64178, 930) (42399, 1140) 2048 2048 merged_446 merged_447
theorem merged_449 : safeWalk (8618, 8618) 7168 (21105, 53151) = some (42399, 1140) :=
  merge_walk (8618, 8618) (21105, 53151) (15711, 47984) (42399, 1140) 3072 4096 merged_445 merged_448
theorem merged_450 : safeWalk (8618, 8618) 13312 (38562, 50893) = some (42399, 1140) :=
  merge_walk (8618, 8618) (38562, 50893) (21105, 53151) (42399, 1140) 6144 7168 merged_443 merged_449
theorem merged_451 : safeWalk (8618, 8618) 25600 (18544, 3254) = some (42399, 1140) :=
  merge_walk (8618, 8618) (18544, 3254) (38562, 50893) (42399, 1140) 12288 13312 merged_438 merged_450
theorem merged_452 : safeWalk (8618, 8618) 2048 (35280, 41506) = some (18358, 42230) :=
  merge_walk (8618, 8618) (35280, 41506) (59941, 51323) (18358, 42230) 1024 1024 segment_456 segment_457
theorem merged_453 : safeWalk (8618, 8618) 3072 (42399, 1140) = some (18358, 42230) :=
  merge_walk (8618, 8618) (42399, 1140) (35280, 41506) (18358, 42230) 1024 2048 segment_455 merged_452
theorem merged_454 : safeWalk (8618, 8618) 2048 (51845, 35359) = some (15103, 48037) :=
  merge_walk (8618, 8618) (51845, 35359) (26412, 30808) (15103, 48037) 1024 1024 segment_459 segment_460
theorem merged_455 : safeWalk (8618, 8618) 3072 (18358, 42230) = some (15103, 48037) :=
  merge_walk (8618, 8618) (18358, 42230) (51845, 35359) (15103, 48037) 1024 2048 segment_458 merged_454
theorem merged_456 : safeWalk (8618, 8618) 6144 (42399, 1140) = some (15103, 48037) :=
  merge_walk (8618, 8618) (42399, 1140) (18358, 42230) (15103, 48037) 3072 3072 merged_453 merged_455
theorem merged_457 : safeWalk (8618, 8618) 2048 (64806, 22131) = some (4543, 9358) :=
  merge_walk (8618, 8618) (64806, 22131) (59121, 59786) (4543, 9358) 1024 1024 segment_462 segment_463
theorem merged_458 : safeWalk (8618, 8618) 3072 (15103, 48037) = some (4543, 9358) :=
  merge_walk (8618, 8618) (15103, 48037) (64806, 22131) (4543, 9358) 1024 2048 segment_461 merged_457
theorem merged_459 : safeWalk (8618, 8618) 2048 (4543, 9358) = some (11199, 6) :=
  merge_walk (8618, 8618) (4543, 9358) (33115, 53154) (11199, 6) 1024 1024 segment_464 segment_465
theorem merged_460 : safeWalk (8618, 8618) 2048 (11199, 6) = some (11904, 53102) :=
  merge_walk (8618, 8618) (11199, 6) (44208, 11318) (11904, 53102) 1024 1024 segment_466 segment_467
theorem merged_461 : safeWalk (8618, 8618) 4096 (4543, 9358) = some (11904, 53102) :=
  merge_walk (8618, 8618) (4543, 9358) (11199, 6) (11904, 53102) 2048 2048 merged_459 merged_460
theorem merged_462 : safeWalk (8618, 8618) 7168 (15103, 48037) = some (11904, 53102) :=
  merge_walk (8618, 8618) (15103, 48037) (4543, 9358) (11904, 53102) 3072 4096 merged_458 merged_461
theorem merged_463 : safeWalk (8618, 8618) 13312 (42399, 1140) = some (11904, 53102) :=
  merge_walk (8618, 8618) (42399, 1140) (15103, 48037) (11904, 53102) 6144 7168 merged_456 merged_462
theorem merged_464 : safeWalk (8618, 8618) 2048 (34712, 54334) = some (4506, 18600) :=
  merge_walk (8618, 8618) (34712, 54334) (65091, 21390) (4506, 18600) 1024 1024 segment_469 segment_470
theorem merged_465 : safeWalk (8618, 8618) 3072 (11904, 53102) = some (4506, 18600) :=
  merge_walk (8618, 8618) (11904, 53102) (34712, 54334) (4506, 18600) 1024 2048 segment_468 merged_464
theorem merged_466 : safeWalk (8618, 8618) 2048 (50688, 12389) = some (45787, 33488) :=
  merge_walk (8618, 8618) (50688, 12389) (35234, 3483) (45787, 33488) 1024 1024 segment_472 segment_473
theorem merged_467 : safeWalk (8618, 8618) 3072 (4506, 18600) = some (45787, 33488) :=
  merge_walk (8618, 8618) (4506, 18600) (50688, 12389) (45787, 33488) 1024 2048 segment_471 merged_466
theorem merged_468 : safeWalk (8618, 8618) 6144 (11904, 53102) = some (45787, 33488) :=
  merge_walk (8618, 8618) (11904, 53102) (4506, 18600) (45787, 33488) 3072 3072 merged_465 merged_467
theorem merged_469 : safeWalk (8618, 8618) 2048 (62804, 41423) = some (18713, 45895) :=
  merge_walk (8618, 8618) (62804, 41423) (13277, 37715) (18713, 45895) 1024 1024 segment_475 segment_476
theorem merged_470 : safeWalk (8618, 8618) 3072 (45787, 33488) = some (18713, 45895) :=
  merge_walk (8618, 8618) (45787, 33488) (62804, 41423) (18713, 45895) 1024 2048 segment_474 merged_469
theorem merged_471 : safeWalk (8618, 8618) 2048 (18713, 45895) = some (522, 24043) :=
  merge_walk (8618, 8618) (18713, 45895) (22911, 2455) (522, 24043) 1024 1024 segment_477 segment_478
theorem merged_472 : safeWalk (8618, 8618) 2048 (522, 24043) = some (62325, 31231) :=
  merge_walk (8618, 8618) (522, 24043) (26870, 943) (62325, 31231) 1024 1024 segment_479 segment_480
theorem merged_473 : safeWalk (8618, 8618) 4096 (18713, 45895) = some (62325, 31231) :=
  merge_walk (8618, 8618) (18713, 45895) (522, 24043) (62325, 31231) 2048 2048 merged_471 merged_472
theorem merged_474 : safeWalk (8618, 8618) 7168 (45787, 33488) = some (62325, 31231) :=
  merge_walk (8618, 8618) (45787, 33488) (18713, 45895) (62325, 31231) 3072 4096 merged_470 merged_473
theorem merged_475 : safeWalk (8618, 8618) 13312 (11904, 53102) = some (62325, 31231) :=
  merge_walk (8618, 8618) (11904, 53102) (45787, 33488) (62325, 31231) 6144 7168 merged_468 merged_474
theorem merged_476 : safeWalk (8618, 8618) 26624 (42399, 1140) = some (62325, 31231) :=
  merge_walk (8618, 8618) (42399, 1140) (11904, 53102) (62325, 31231) 13312 13312 merged_463 merged_475
theorem merged_477 : safeWalk (8618, 8618) 52224 (18544, 3254) = some (62325, 31231) :=
  merge_walk (8618, 8618) (18544, 3254) (42399, 1140) (62325, 31231) 25600 26624 merged_451 merged_476
theorem merged_478 : safeWalk (8618, 8618) 2048 (14389, 64131) = some (17393, 42740) :=
  merge_walk (8618, 8618) (14389, 64131) (480, 16447) (17393, 42740) 1024 1024 segment_482 segment_483
theorem merged_479 : safeWalk (8618, 8618) 3072 (62325, 31231) = some (17393, 42740) :=
  merge_walk (8618, 8618) (62325, 31231) (14389, 64131) (17393, 42740) 1024 2048 segment_481 merged_478
theorem merged_480 : safeWalk (8618, 8618) 2048 (28783, 32014) = some (63055, 6889) :=
  merge_walk (8618, 8618) (28783, 32014) (33252, 5034) (63055, 6889) 1024 1024 segment_485 segment_486
theorem merged_481 : safeWalk (8618, 8618) 3072 (17393, 42740) = some (63055, 6889) :=
  merge_walk (8618, 8618) (17393, 42740) (28783, 32014) (63055, 6889) 1024 2048 segment_484 merged_480
theorem merged_482 : safeWalk (8618, 8618) 6144 (62325, 31231) = some (63055, 6889) :=
  merge_walk (8618, 8618) (62325, 31231) (17393, 42740) (63055, 6889) 3072 3072 merged_479 merged_481
theorem merged_483 : safeWalk (8618, 8618) 2048 (36840, 17743) = some (60146, 62798) :=
  merge_walk (8618, 8618) (36840, 17743) (7186, 57221) (60146, 62798) 1024 1024 segment_488 segment_489
theorem merged_484 : safeWalk (8618, 8618) 3072 (63055, 6889) = some (60146, 62798) :=
  merge_walk (8618, 8618) (63055, 6889) (36840, 17743) (60146, 62798) 1024 2048 segment_487 merged_483
theorem merged_485 : safeWalk (8618, 8618) 2048 (1311, 21427) = some (42757, 47552) :=
  merge_walk (8618, 8618) (1311, 21427) (64399, 23557) (42757, 47552) 1024 1024 segment_491 segment_492
theorem merged_486 : safeWalk (8618, 8618) 3072 (60146, 62798) = some (42757, 47552) :=
  merge_walk (8618, 8618) (60146, 62798) (1311, 21427) (42757, 47552) 1024 2048 segment_490 merged_485
theorem merged_487 : safeWalk (8618, 8618) 6144 (63055, 6889) = some (42757, 47552) :=
  merge_walk (8618, 8618) (63055, 6889) (60146, 62798) (42757, 47552) 3072 3072 merged_484 merged_486
theorem merged_488 : safeWalk (8618, 8618) 12288 (62325, 31231) = some (42757, 47552) :=
  merge_walk (8618, 8618) (62325, 31231) (63055, 6889) (42757, 47552) 6144 6144 merged_482 merged_487
theorem merged_489 : safeWalk (8618, 8618) 2048 (13576, 63760) = some (20504, 50425) :=
  merge_walk (8618, 8618) (13576, 63760) (11985, 24970) (20504, 50425) 1024 1024 segment_494 segment_495
theorem merged_490 : safeWalk (8618, 8618) 3072 (42757, 47552) = some (20504, 50425) :=
  merge_walk (8618, 8618) (42757, 47552) (13576, 63760) (20504, 50425) 1024 2048 segment_493 merged_489
theorem merged_491 : safeWalk (8618, 8618) 2048 (9887, 56867) = some (14980, 45719) :=
  merge_walk (8618, 8618) (9887, 56867) (30210, 63978) (14980, 45719) 1024 1024 segment_497 segment_498
theorem merged_492 : safeWalk (8618, 8618) 3072 (20504, 50425) = some (14980, 45719) :=
  merge_walk (8618, 8618) (20504, 50425) (9887, 56867) (14980, 45719) 1024 2048 segment_496 merged_491
theorem merged_493 : safeWalk (8618, 8618) 6144 (42757, 47552) = some (14980, 45719) :=
  merge_walk (8618, 8618) (42757, 47552) (20504, 50425) (14980, 45719) 3072 3072 merged_490 merged_492
theorem merged_494 : safeWalk (8618, 8618) 2048 (60056, 13354) = some (9431, 42645) :=
  merge_walk (8618, 8618) (60056, 13354) (8162, 44816) (9431, 42645) 1024 1024 segment_500 segment_501
theorem merged_495 : safeWalk (8618, 8618) 3072 (14980, 45719) = some (9431, 42645) :=
  merge_walk (8618, 8618) (14980, 45719) (60056, 13354) (9431, 42645) 1024 2048 segment_499 merged_494
theorem merged_496 : safeWalk (8618, 8618) 2048 (9431, 42645) = some (17184, 55568) :=
  merge_walk (8618, 8618) (9431, 42645) (35269, 55457) (17184, 55568) 1024 1024 segment_502 segment_503
theorem merged_497 : safeWalk (8618, 8618) 2048 (17184, 55568) = some (48260, 33275) :=
  merge_walk (8618, 8618) (17184, 55568) (31381, 58365) (48260, 33275) 1024 1024 segment_504 segment_505
theorem merged_498 : safeWalk (8618, 8618) 4096 (9431, 42645) = some (48260, 33275) :=
  merge_walk (8618, 8618) (9431, 42645) (17184, 55568) (48260, 33275) 2048 2048 merged_496 merged_497
theorem merged_499 : safeWalk (8618, 8618) 7168 (14980, 45719) = some (48260, 33275) :=
  merge_walk (8618, 8618) (14980, 45719) (9431, 42645) (48260, 33275) 3072 4096 merged_495 merged_498
theorem merged_500 : safeWalk (8618, 8618) 13312 (42757, 47552) = some (48260, 33275) :=
  merge_walk (8618, 8618) (42757, 47552) (14980, 45719) (48260, 33275) 6144 7168 merged_493 merged_499
theorem merged_501 : safeWalk (8618, 8618) 25600 (62325, 31231) = some (48260, 33275) :=
  merge_walk (8618, 8618) (62325, 31231) (42757, 47552) (48260, 33275) 12288 13312 merged_488 merged_500
theorem merged_502 : safeWalk (8618, 8618) 2048 (62442, 12307) = some (58714, 46506) :=
  merge_walk (8618, 8618) (62442, 12307) (48803, 63605) (58714, 46506) 1024 1024 segment_507 segment_508
theorem merged_503 : safeWalk (8618, 8618) 3072 (48260, 33275) = some (58714, 46506) :=
  merge_walk (8618, 8618) (48260, 33275) (62442, 12307) (58714, 46506) 1024 2048 segment_506 merged_502
theorem merged_504 : safeWalk (8618, 8618) 2048 (34414, 9467) = some (11672, 19854) :=
  merge_walk (8618, 8618) (34414, 9467) (51478, 41345) (11672, 19854) 1024 1024 segment_510 segment_511
theorem merged_505 : safeWalk (8618, 8618) 3072 (58714, 46506) = some (11672, 19854) :=
  merge_walk (8618, 8618) (58714, 46506) (34414, 9467) (11672, 19854) 1024 2048 segment_509 merged_504
theorem merged_506 : safeWalk (8618, 8618) 6144 (48260, 33275) = some (11672, 19854) :=
  merge_walk (8618, 8618) (48260, 33275) (58714, 46506) (11672, 19854) 3072 3072 merged_503 merged_505
theorem merged_507 : safeWalk (8618, 8618) 2048 (64814, 1983) = some (43724, 7617) :=
  merge_walk (8618, 8618) (64814, 1983) (44159, 63294) (43724, 7617) 1024 1024 segment_513 segment_514
theorem merged_508 : safeWalk (8618, 8618) 3072 (11672, 19854) = some (43724, 7617) :=
  merge_walk (8618, 8618) (11672, 19854) (64814, 1983) (43724, 7617) 1024 2048 segment_512 merged_507
theorem merged_509 : safeWalk (8618, 8618) 2048 (43724, 7617) = some (41023, 38991) :=
  merge_walk (8618, 8618) (43724, 7617) (48261, 25858) (41023, 38991) 1024 1024 segment_515 segment_516
theorem merged_510 : safeWalk (8618, 8618) 2048 (41023, 38991) = some (49240, 24583) :=
  merge_walk (8618, 8618) (41023, 38991) (6741, 41271) (49240, 24583) 1024 1024 segment_517 segment_518
theorem merged_511 : safeWalk (8618, 8618) 4096 (43724, 7617) = some (49240, 24583) :=
  merge_walk (8618, 8618) (43724, 7617) (41023, 38991) (49240, 24583) 2048 2048 merged_509 merged_510
theorem merged_512 : safeWalk (8618, 8618) 7168 (11672, 19854) = some (49240, 24583) :=
  merge_walk (8618, 8618) (11672, 19854) (43724, 7617) (49240, 24583) 3072 4096 merged_508 merged_511
theorem merged_513 : safeWalk (8618, 8618) 13312 (48260, 33275) = some (49240, 24583) :=
  merge_walk (8618, 8618) (48260, 33275) (11672, 19854) (49240, 24583) 6144 7168 merged_506 merged_512
theorem merged_514 : safeWalk (8618, 8618) 2048 (34899, 28394) = some (15205, 35918) :=
  merge_walk (8618, 8618) (34899, 28394) (19333, 30448) (15205, 35918) 1024 1024 segment_520 segment_521
theorem merged_515 : safeWalk (8618, 8618) 3072 (49240, 24583) = some (15205, 35918) :=
  merge_walk (8618, 8618) (49240, 24583) (34899, 28394) (15205, 35918) 1024 2048 segment_519 merged_514
theorem merged_516 : safeWalk (8618, 8618) 2048 (49633, 5025) = some (57579, 2008) :=
  merge_walk (8618, 8618) (49633, 5025) (11955, 7457) (57579, 2008) 1024 1024 segment_523 segment_524
theorem merged_517 : safeWalk (8618, 8618) 3072 (15205, 35918) = some (57579, 2008) :=
  merge_walk (8618, 8618) (15205, 35918) (49633, 5025) (57579, 2008) 1024 2048 segment_522 merged_516
theorem merged_518 : safeWalk (8618, 8618) 6144 (49240, 24583) = some (57579, 2008) :=
  merge_walk (8618, 8618) (49240, 24583) (15205, 35918) (57579, 2008) 3072 3072 merged_515 merged_517
theorem merged_519 : safeWalk (8618, 8618) 2048 (25074, 19935) = some (17054, 14244) :=
  merge_walk (8618, 8618) (25074, 19935) (45819, 4935) (17054, 14244) 1024 1024 segment_526 segment_527
theorem merged_520 : safeWalk (8618, 8618) 3072 (57579, 2008) = some (17054, 14244) :=
  merge_walk (8618, 8618) (57579, 2008) (25074, 19935) (17054, 14244) 1024 2048 segment_525 merged_519
theorem merged_521 : safeWalk (8618, 8618) 2048 (17054, 14244) = some (4868, 24188) :=
  merge_walk (8618, 8618) (17054, 14244) (23953, 32314) (4868, 24188) 1024 1024 segment_528 segment_529
theorem merged_522 : safeWalk (8618, 8618) 2048 (4868, 24188) = some (53418, 13958) :=
  merge_walk (8618, 8618) (4868, 24188) (39140, 49691) (53418, 13958) 1024 1024 segment_530 segment_531
theorem merged_523 : safeWalk (8618, 8618) 4096 (17054, 14244) = some (53418, 13958) :=
  merge_walk (8618, 8618) (17054, 14244) (4868, 24188) (53418, 13958) 2048 2048 merged_521 merged_522
theorem merged_524 : safeWalk (8618, 8618) 7168 (57579, 2008) = some (53418, 13958) :=
  merge_walk (8618, 8618) (57579, 2008) (17054, 14244) (53418, 13958) 3072 4096 merged_520 merged_523
theorem merged_525 : safeWalk (8618, 8618) 13312 (49240, 24583) = some (53418, 13958) :=
  merge_walk (8618, 8618) (49240, 24583) (57579, 2008) (53418, 13958) 6144 7168 merged_518 merged_524
theorem merged_526 : safeWalk (8618, 8618) 26624 (48260, 33275) = some (53418, 13958) :=
  merge_walk (8618, 8618) (48260, 33275) (49240, 24583) (53418, 13958) 13312 13312 merged_513 merged_525
theorem merged_527 : safeWalk (8618, 8618) 52224 (62325, 31231) = some (53418, 13958) :=
  merge_walk (8618, 8618) (62325, 31231) (48260, 33275) (53418, 13958) 25600 26624 merged_501 merged_526
theorem merged_528 : safeWalk (8618, 8618) 104448 (18544, 3254) = some (53418, 13958) :=
  merge_walk (8618, 8618) (18544, 3254) (62325, 31231) (53418, 13958) 52224 52224 merged_477 merged_527
theorem merged_529 : safeWalk (8618, 8618) 208896 (0, 139) = some (53418, 13958) :=
  merge_walk (8618, 8618) (0, 139) (18544, 3254) (53418, 13958) 104448 104448 merged_427 merged_528
theorem merged_530 : safeWalk (8618, 8618) 2048 (14749, 63935) = some (47239, 13707) :=
  merge_walk (8618, 8618) (14749, 63935) (62410, 28419) (47239, 13707) 1024 1024 segment_533 segment_534
theorem merged_531 : safeWalk (8618, 8618) 3072 (53418, 13958) = some (47239, 13707) :=
  merge_walk (8618, 8618) (53418, 13958) (14749, 63935) (47239, 13707) 1024 2048 segment_532 merged_530
theorem merged_532 : safeWalk (8618, 8618) 2048 (22006, 64609) = some (37915, 1313) :=
  merge_walk (8618, 8618) (22006, 64609) (53970, 46779) (37915, 1313) 1024 1024 segment_536 segment_537
theorem merged_533 : safeWalk (8618, 8618) 3072 (47239, 13707) = some (37915, 1313) :=
  merge_walk (8618, 8618) (47239, 13707) (22006, 64609) (37915, 1313) 1024 2048 segment_535 merged_532
theorem merged_534 : safeWalk (8618, 8618) 6144 (53418, 13958) = some (37915, 1313) :=
  merge_walk (8618, 8618) (53418, 13958) (47239, 13707) (37915, 1313) 3072 3072 merged_531 merged_533
theorem merged_535 : safeWalk (8618, 8618) 2048 (31770, 33863) = some (159, 29977) :=
  merge_walk (8618, 8618) (31770, 33863) (12845, 44891) (159, 29977) 1024 1024 segment_539 segment_540
theorem merged_536 : safeWalk (8618, 8618) 3072 (37915, 1313) = some (159, 29977) :=
  merge_walk (8618, 8618) (37915, 1313) (31770, 33863) (159, 29977) 1024 2048 segment_538 merged_535
theorem merged_537 : safeWalk (8618, 8618) 2048 (41275, 11433) = some (41464, 51135) :=
  merge_walk (8618, 8618) (41275, 11433) (34638, 50922) (41464, 51135) 1024 1024 segment_542 segment_543
theorem merged_538 : safeWalk (8618, 8618) 3072 (159, 29977) = some (41464, 51135) :=
  merge_walk (8618, 8618) (159, 29977) (41275, 11433) (41464, 51135) 1024 2048 segment_541 merged_537
theorem merged_539 : safeWalk (8618, 8618) 6144 (37915, 1313) = some (41464, 51135) :=
  merge_walk (8618, 8618) (37915, 1313) (159, 29977) (41464, 51135) 3072 3072 merged_536 merged_538
theorem merged_540 : safeWalk (8618, 8618) 12288 (53418, 13958) = some (41464, 51135) :=
  merge_walk (8618, 8618) (53418, 13958) (37915, 1313) (41464, 51135) 6144 6144 merged_534 merged_539
theorem merged_541 : safeWalk (8618, 8618) 2048 (3787, 29007) = some (29563, 25023) :=
  merge_walk (8618, 8618) (3787, 29007) (55861, 50716) (29563, 25023) 1024 1024 segment_545 segment_546
theorem merged_542 : safeWalk (8618, 8618) 3072 (41464, 51135) = some (29563, 25023) :=
  merge_walk (8618, 8618) (41464, 51135) (3787, 29007) (29563, 25023) 1024 2048 segment_544 merged_541
theorem merged_543 : safeWalk (8618, 8618) 2048 (41821, 4878) = some (58904, 13947) :=
  merge_walk (8618, 8618) (41821, 4878) (49641, 14679) (58904, 13947) 1024 1024 segment_548 segment_549
theorem merged_544 : safeWalk (8618, 8618) 3072 (29563, 25023) = some (58904, 13947) :=
  merge_walk (8618, 8618) (29563, 25023) (41821, 4878) (58904, 13947) 1024 2048 segment_547 merged_543
theorem merged_545 : safeWalk (8618, 8618) 6144 (41464, 51135) = some (58904, 13947) :=
  merge_walk (8618, 8618) (41464, 51135) (29563, 25023) (58904, 13947) 3072 3072 merged_542 merged_544
theorem merged_546 : safeWalk (8618, 8618) 2048 (11497, 24713) = some (17631, 54504) :=
  merge_walk (8618, 8618) (11497, 24713) (25486, 48509) (17631, 54504) 1024 1024 segment_551 segment_552
theorem merged_547 : safeWalk (8618, 8618) 3072 (58904, 13947) = some (17631, 54504) :=
  merge_walk (8618, 8618) (58904, 13947) (11497, 24713) (17631, 54504) 1024 2048 segment_550 merged_546
theorem merged_548 : safeWalk (8618, 8618) 2048 (17631, 54504) = some (44263, 41737) :=
  merge_walk (8618, 8618) (17631, 54504) (44331, 19773) (44263, 41737) 1024 1024 segment_553 segment_554
theorem merged_549 : safeWalk (8618, 8618) 2048 (44263, 41737) = some (54166, 30221) :=
  merge_walk (8618, 8618) (44263, 41737) (43414, 7725) (54166, 30221) 1024 1024 segment_555 segment_556
theorem merged_550 : safeWalk (8618, 8618) 4096 (17631, 54504) = some (54166, 30221) :=
  merge_walk (8618, 8618) (17631, 54504) (44263, 41737) (54166, 30221) 2048 2048 merged_548 merged_549
theorem merged_551 : safeWalk (8618, 8618) 7168 (58904, 13947) = some (54166, 30221) :=
  merge_walk (8618, 8618) (58904, 13947) (17631, 54504) (54166, 30221) 3072 4096 merged_547 merged_550
theorem merged_552 : safeWalk (8618, 8618) 13312 (41464, 51135) = some (54166, 30221) :=
  merge_walk (8618, 8618) (41464, 51135) (58904, 13947) (54166, 30221) 6144 7168 merged_545 merged_551
theorem merged_553 : safeWalk (8618, 8618) 25600 (53418, 13958) = some (54166, 30221) :=
  merge_walk (8618, 8618) (53418, 13958) (41464, 51135) (54166, 30221) 12288 13312 merged_540 merged_552
theorem merged_554 : safeWalk (8618, 8618) 2048 (17859, 64655) = some (35829, 24122) :=
  merge_walk (8618, 8618) (17859, 64655) (43932, 48558) (35829, 24122) 1024 1024 segment_558 segment_559
theorem merged_555 : safeWalk (8618, 8618) 3072 (54166, 30221) = some (35829, 24122) :=
  merge_walk (8618, 8618) (54166, 30221) (17859, 64655) (35829, 24122) 1024 2048 segment_557 merged_554
theorem merged_556 : safeWalk (8618, 8618) 2048 (40289, 11829) = some (64869, 6844) :=
  merge_walk (8618, 8618) (40289, 11829) (59253, 27290) (64869, 6844) 1024 1024 segment_561 segment_562
theorem merged_557 : safeWalk (8618, 8618) 3072 (35829, 24122) = some (64869, 6844) :=
  merge_walk (8618, 8618) (35829, 24122) (40289, 11829) (64869, 6844) 1024 2048 segment_560 merged_556
theorem merged_558 : safeWalk (8618, 8618) 6144 (54166, 30221) = some (64869, 6844) :=
  merge_walk (8618, 8618) (54166, 30221) (35829, 24122) (64869, 6844) 3072 3072 merged_555 merged_557
theorem merged_559 : safeWalk (8618, 8618) 2048 (14600, 14273) = some (33997, 53741) :=
  merge_walk (8618, 8618) (14600, 14273) (23313, 24819) (33997, 53741) 1024 1024 segment_564 segment_565
theorem merged_560 : safeWalk (8618, 8618) 3072 (64869, 6844) = some (33997, 53741) :=
  merge_walk (8618, 8618) (64869, 6844) (14600, 14273) (33997, 53741) 1024 2048 segment_563 merged_559
theorem merged_561 : safeWalk (8618, 8618) 2048 (33997, 53741) = some (18532, 44527) :=
  merge_walk (8618, 8618) (33997, 53741) (9796, 28661) (18532, 44527) 1024 1024 segment_566 segment_567
theorem merged_562 : safeWalk (8618, 8618) 2048 (18532, 44527) = some (47471, 19812) :=
  merge_walk (8618, 8618) (18532, 44527) (9393, 32465) (47471, 19812) 1024 1024 segment_568 segment_569
theorem merged_563 : safeWalk (8618, 8618) 4096 (33997, 53741) = some (47471, 19812) :=
  merge_walk (8618, 8618) (33997, 53741) (18532, 44527) (47471, 19812) 2048 2048 merged_561 merged_562
theorem merged_564 : safeWalk (8618, 8618) 7168 (64869, 6844) = some (47471, 19812) :=
  merge_walk (8618, 8618) (64869, 6844) (33997, 53741) (47471, 19812) 3072 4096 merged_560 merged_563
theorem merged_565 : safeWalk (8618, 8618) 13312 (54166, 30221) = some (47471, 19812) :=
  merge_walk (8618, 8618) (54166, 30221) (64869, 6844) (47471, 19812) 6144 7168 merged_558 merged_564
theorem merged_566 : safeWalk (8618, 8618) 2048 (44297, 27894) = some (18004, 14196) :=
  merge_walk (8618, 8618) (44297, 27894) (15169, 56669) (18004, 14196) 1024 1024 segment_571 segment_572
theorem merged_567 : safeWalk (8618, 8618) 3072 (47471, 19812) = some (18004, 14196) :=
  merge_walk (8618, 8618) (47471, 19812) (44297, 27894) (18004, 14196) 1024 2048 segment_570 merged_566
theorem merged_568 : safeWalk (8618, 8618) 2048 (42995, 14947) = some (60558, 178) :=
  merge_walk (8618, 8618) (42995, 14947) (10137, 45689) (60558, 178) 1024 1024 segment_574 segment_575
theorem merged_569 : safeWalk (8618, 8618) 3072 (18004, 14196) = some (60558, 178) :=
  merge_walk (8618, 8618) (18004, 14196) (42995, 14947) (60558, 178) 1024 2048 segment_573 merged_568
theorem merged_570 : safeWalk (8618, 8618) 6144 (47471, 19812) = some (60558, 178) :=
  merge_walk (8618, 8618) (47471, 19812) (18004, 14196) (60558, 178) 3072 3072 merged_567 merged_569
theorem merged_571 : safeWalk (8618, 8618) 2048 (55350, 4159) = some (8030, 47998) :=
  merge_walk (8618, 8618) (55350, 4159) (51871, 46750) (8030, 47998) 1024 1024 segment_577 segment_578
theorem merged_572 : safeWalk (8618, 8618) 3072 (60558, 178) = some (8030, 47998) :=
  merge_walk (8618, 8618) (60558, 178) (55350, 4159) (8030, 47998) 1024 2048 segment_576 merged_571
theorem merged_573 : safeWalk (8618, 8618) 2048 (8030, 47998) = some (56264, 51855) :=
  merge_walk (8618, 8618) (8030, 47998) (48056, 29815) (56264, 51855) 1024 1024 segment_579 segment_580
theorem merged_574 : safeWalk (8618, 8618) 2048 (56264, 51855) = some (35091, 21301) :=
  merge_walk (8618, 8618) (56264, 51855) (34607, 38299) (35091, 21301) 1024 1024 segment_581 segment_582
theorem merged_575 : safeWalk (8618, 8618) 4096 (8030, 47998) = some (35091, 21301) :=
  merge_walk (8618, 8618) (8030, 47998) (56264, 51855) (35091, 21301) 2048 2048 merged_573 merged_574
theorem merged_576 : safeWalk (8618, 8618) 7168 (60558, 178) = some (35091, 21301) :=
  merge_walk (8618, 8618) (60558, 178) (8030, 47998) (35091, 21301) 3072 4096 merged_572 merged_575
theorem merged_577 : safeWalk (8618, 8618) 13312 (47471, 19812) = some (35091, 21301) :=
  merge_walk (8618, 8618) (47471, 19812) (60558, 178) (35091, 21301) 6144 7168 merged_570 merged_576
theorem merged_578 : safeWalk (8618, 8618) 26624 (54166, 30221) = some (35091, 21301) :=
  merge_walk (8618, 8618) (54166, 30221) (47471, 19812) (35091, 21301) 13312 13312 merged_565 merged_577
theorem merged_579 : safeWalk (8618, 8618) 52224 (53418, 13958) = some (35091, 21301) :=
  merge_walk (8618, 8618) (53418, 13958) (54166, 30221) (35091, 21301) 25600 26624 merged_553 merged_578
theorem merged_580 : safeWalk (8618, 8618) 2048 (20288, 13293) = some (31505, 26881) :=
  merge_walk (8618, 8618) (20288, 13293) (51690, 28715) (31505, 26881) 1024 1024 segment_584 segment_585
theorem merged_581 : safeWalk (8618, 8618) 3072 (35091, 21301) = some (31505, 26881) :=
  merge_walk (8618, 8618) (35091, 21301) (20288, 13293) (31505, 26881) 1024 2048 segment_583 merged_580
theorem merged_582 : safeWalk (8618, 8618) 2048 (5072, 46020) = some (5359, 54375) :=
  merge_walk (8618, 8618) (5072, 46020) (16657, 28887) (5359, 54375) 1024 1024 segment_587 segment_588
theorem merged_583 : safeWalk (8618, 8618) 3072 (31505, 26881) = some (5359, 54375) :=
  merge_walk (8618, 8618) (31505, 26881) (5072, 46020) (5359, 54375) 1024 2048 segment_586 merged_582
theorem merged_584 : safeWalk (8618, 8618) 6144 (35091, 21301) = some (5359, 54375) :=
  merge_walk (8618, 8618) (35091, 21301) (31505, 26881) (5359, 54375) 3072 3072 merged_581 merged_583
theorem merged_585 : safeWalk (8618, 8618) 2048 (6531, 32334) = some (45537, 29135) :=
  merge_walk (8618, 8618) (6531, 32334) (39457, 54763) (45537, 29135) 1024 1024 segment_590 segment_591
theorem merged_586 : safeWalk (8618, 8618) 3072 (5359, 54375) = some (45537, 29135) :=
  merge_walk (8618, 8618) (5359, 54375) (6531, 32334) (45537, 29135) 1024 2048 segment_589 merged_585
theorem merged_587 : safeWalk (8618, 8618) 2048 (57158, 27374) = some (5296, 9890) :=
  merge_walk (8618, 8618) (57158, 27374) (49435, 52115) (5296, 9890) 1024 1024 segment_593 segment_594
theorem merged_588 : safeWalk (8618, 8618) 3072 (45537, 29135) = some (5296, 9890) :=
  merge_walk (8618, 8618) (45537, 29135) (57158, 27374) (5296, 9890) 1024 2048 segment_592 merged_587
theorem merged_589 : safeWalk (8618, 8618) 6144 (5359, 54375) = some (5296, 9890) :=
  merge_walk (8618, 8618) (5359, 54375) (45537, 29135) (5296, 9890) 3072 3072 merged_586 merged_588
theorem merged_590 : safeWalk (8618, 8618) 12288 (35091, 21301) = some (5296, 9890) :=
  merge_walk (8618, 8618) (35091, 21301) (5359, 54375) (5296, 9890) 6144 6144 merged_584 merged_589
theorem merged_591 : safeWalk (8618, 8618) 2048 (2396, 61763) = some (58097, 33934) :=
  merge_walk (8618, 8618) (2396, 61763) (47785, 33355) (58097, 33934) 1024 1024 segment_596 segment_597
theorem merged_592 : safeWalk (8618, 8618) 3072 (5296, 9890) = some (58097, 33934) :=
  merge_walk (8618, 8618) (5296, 9890) (2396, 61763) (58097, 33934) 1024 2048 segment_595 merged_591
theorem merged_593 : safeWalk (8618, 8618) 2048 (30409, 6597) = some (35901, 64363) :=
  merge_walk (8618, 8618) (30409, 6597) (58018, 27918) (35901, 64363) 1024 1024 segment_599 segment_600
theorem merged_594 : safeWalk (8618, 8618) 3072 (58097, 33934) = some (35901, 64363) :=
  merge_walk (8618, 8618) (58097, 33934) (30409, 6597) (35901, 64363) 1024 2048 segment_598 merged_593
theorem merged_595 : safeWalk (8618, 8618) 6144 (5296, 9890) = some (35901, 64363) :=
  merge_walk (8618, 8618) (5296, 9890) (58097, 33934) (35901, 64363) 3072 3072 merged_592 merged_594
theorem merged_596 : safeWalk (8618, 8618) 2048 (57785, 21665) = some (16031, 47502) :=
  merge_walk (8618, 8618) (57785, 21665) (22520, 20096) (16031, 47502) 1024 1024 segment_602 segment_603
theorem merged_597 : safeWalk (8618, 8618) 3072 (35901, 64363) = some (16031, 47502) :=
  merge_walk (8618, 8618) (35901, 64363) (57785, 21665) (16031, 47502) 1024 2048 segment_601 merged_596
theorem merged_598 : safeWalk (8618, 8618) 2048 (16031, 47502) = some (52959, 56482) :=
  merge_walk (8618, 8618) (16031, 47502) (13903, 18333) (52959, 56482) 1024 1024 segment_604 segment_605
theorem merged_599 : safeWalk (8618, 8618) 2048 (52959, 56482) = some (8052, 48988) :=
  merge_walk (8618, 8618) (52959, 56482) (48922, 22262) (8052, 48988) 1024 1024 segment_606 segment_607
theorem merged_600 : safeWalk (8618, 8618) 4096 (16031, 47502) = some (8052, 48988) :=
  merge_walk (8618, 8618) (16031, 47502) (52959, 56482) (8052, 48988) 2048 2048 merged_598 merged_599
theorem merged_601 : safeWalk (8618, 8618) 7168 (35901, 64363) = some (8052, 48988) :=
  merge_walk (8618, 8618) (35901, 64363) (16031, 47502) (8052, 48988) 3072 4096 merged_597 merged_600
theorem merged_602 : safeWalk (8618, 8618) 13312 (5296, 9890) = some (8052, 48988) :=
  merge_walk (8618, 8618) (5296, 9890) (35901, 64363) (8052, 48988) 6144 7168 merged_595 merged_601
theorem merged_603 : safeWalk (8618, 8618) 25600 (35091, 21301) = some (8052, 48988) :=
  merge_walk (8618, 8618) (35091, 21301) (5296, 9890) (8052, 48988) 12288 13312 merged_590 merged_602
theorem merged_604 : safeWalk (8618, 8618) 2048 (33777, 4333) = some (60780, 63712) :=
  merge_walk (8618, 8618) (33777, 4333) (43394, 21419) (60780, 63712) 1024 1024 segment_609 segment_610
theorem merged_605 : safeWalk (8618, 8618) 3072 (8052, 48988) = some (60780, 63712) :=
  merge_walk (8618, 8618) (8052, 48988) (33777, 4333) (60780, 63712) 1024 2048 segment_608 merged_604
theorem merged_606 : safeWalk (8618, 8618) 2048 (9116, 52088) = some (22381, 38816) :=
  merge_walk (8618, 8618) (9116, 52088) (12629, 25703) (22381, 38816) 1024 1024 segment_612 segment_613
theorem merged_607 : safeWalk (8618, 8618) 3072 (60780, 63712) = some (22381, 38816) :=
  merge_walk (8618, 8618) (60780, 63712) (9116, 52088) (22381, 38816) 1024 2048 segment_611 merged_606
theorem merged_608 : safeWalk (8618, 8618) 6144 (8052, 48988) = some (22381, 38816) :=
  merge_walk (8618, 8618) (8052, 48988) (60780, 63712) (22381, 38816) 3072 3072 merged_605 merged_607
theorem merged_609 : safeWalk (8618, 8618) 2048 (25162, 38610) = some (12279, 19786) :=
  merge_walk (8618, 8618) (25162, 38610) (24578, 45066) (12279, 19786) 1024 1024 segment_615 segment_616
theorem merged_610 : safeWalk (8618, 8618) 3072 (22381, 38816) = some (12279, 19786) :=
  merge_walk (8618, 8618) (22381, 38816) (25162, 38610) (12279, 19786) 1024 2048 segment_614 merged_609
theorem merged_611 : safeWalk (8618, 8618) 2048 (12279, 19786) = some (40096, 36641) :=
  merge_walk (8618, 8618) (12279, 19786) (31456, 8100) (40096, 36641) 1024 1024 segment_617 segment_618
theorem merged_612 : safeWalk (8618, 8618) 2048 (40096, 36641) = some (11142, 44975) :=
  merge_walk (8618, 8618) (40096, 36641) (53606, 5919) (11142, 44975) 1024 1024 segment_619 segment_620
theorem merged_613 : safeWalk (8618, 8618) 4096 (12279, 19786) = some (11142, 44975) :=
  merge_walk (8618, 8618) (12279, 19786) (40096, 36641) (11142, 44975) 2048 2048 merged_611 merged_612
theorem merged_614 : safeWalk (8618, 8618) 7168 (22381, 38816) = some (11142, 44975) :=
  merge_walk (8618, 8618) (22381, 38816) (12279, 19786) (11142, 44975) 3072 4096 merged_610 merged_613
theorem merged_615 : safeWalk (8618, 8618) 13312 (8052, 48988) = some (11142, 44975) :=
  merge_walk (8618, 8618) (8052, 48988) (22381, 38816) (11142, 44975) 6144 7168 merged_608 merged_614
theorem merged_616 : safeWalk (8618, 8618) 2048 (35181, 54107) = some (32883, 55045) :=
  merge_walk (8618, 8618) (35181, 54107) (18628, 27000) (32883, 55045) 1024 1024 segment_622 segment_623
theorem merged_617 : safeWalk (8618, 8618) 3072 (11142, 44975) = some (32883, 55045) :=
  merge_walk (8618, 8618) (11142, 44975) (35181, 54107) (32883, 55045) 1024 2048 segment_621 merged_616
theorem merged_618 : safeWalk (8618, 8618) 2048 (43533, 60229) = some (2970, 64525) :=
  merge_walk (8618, 8618) (43533, 60229) (20407, 28061) (2970, 64525) 1024 1024 segment_625 segment_626
theorem merged_619 : safeWalk (8618, 8618) 3072 (32883, 55045) = some (2970, 64525) :=
  merge_walk (8618, 8618) (32883, 55045) (43533, 60229) (2970, 64525) 1024 2048 segment_624 merged_618
theorem merged_620 : safeWalk (8618, 8618) 6144 (11142, 44975) = some (2970, 64525) :=
  merge_walk (8618, 8618) (11142, 44975) (32883, 55045) (2970, 64525) 3072 3072 merged_617 merged_619
theorem merged_621 : safeWalk (8618, 8618) 2048 (62032, 18554) = some (51899, 35643) :=
  merge_walk (8618, 8618) (62032, 18554) (40279, 41819) (51899, 35643) 1024 1024 segment_628 segment_629
theorem merged_622 : safeWalk (8618, 8618) 3072 (2970, 64525) = some (51899, 35643) :=
  merge_walk (8618, 8618) (2970, 64525) (62032, 18554) (51899, 35643) 1024 2048 segment_627 merged_621
theorem merged_623 : safeWalk (8618, 8618) 2048 (51899, 35643) = some (40574, 45925) :=
  merge_walk (8618, 8618) (51899, 35643) (44948, 65281) (40574, 45925) 1024 1024 segment_630 segment_631
theorem merged_624 : safeWalk (8618, 8618) 2048 (40574, 45925) = some (55866, 28557) :=
  merge_walk (8618, 8618) (40574, 45925) (39609, 21728) (55866, 28557) 1024 1024 segment_632 segment_633
theorem merged_625 : safeWalk (8618, 8618) 4096 (51899, 35643) = some (55866, 28557) :=
  merge_walk (8618, 8618) (51899, 35643) (40574, 45925) (55866, 28557) 2048 2048 merged_623 merged_624
theorem merged_626 : safeWalk (8618, 8618) 7168 (2970, 64525) = some (55866, 28557) :=
  merge_walk (8618, 8618) (2970, 64525) (51899, 35643) (55866, 28557) 3072 4096 merged_622 merged_625
theorem merged_627 : safeWalk (8618, 8618) 13312 (11142, 44975) = some (55866, 28557) :=
  merge_walk (8618, 8618) (11142, 44975) (2970, 64525) (55866, 28557) 6144 7168 merged_620 merged_626
theorem merged_628 : safeWalk (8618, 8618) 26624 (8052, 48988) = some (55866, 28557) :=
  merge_walk (8618, 8618) (8052, 48988) (11142, 44975) (55866, 28557) 13312 13312 merged_615 merged_627
theorem merged_629 : safeWalk (8618, 8618) 52224 (35091, 21301) = some (55866, 28557) :=
  merge_walk (8618, 8618) (35091, 21301) (8052, 48988) (55866, 28557) 25600 26624 merged_603 merged_628
theorem merged_630 : safeWalk (8618, 8618) 104448 (53418, 13958) = some (55866, 28557) :=
  merge_walk (8618, 8618) (53418, 13958) (35091, 21301) (55866, 28557) 52224 52224 merged_579 merged_629
theorem merged_631 : safeWalk (8618, 8618) 2048 (20199, 20267) = some (2176, 48322) :=
  merge_walk (8618, 8618) (20199, 20267) (62618, 64795) (2176, 48322) 1024 1024 segment_635 segment_636
theorem merged_632 : safeWalk (8618, 8618) 3072 (55866, 28557) = some (2176, 48322) :=
  merge_walk (8618, 8618) (55866, 28557) (20199, 20267) (2176, 48322) 1024 2048 segment_634 merged_631
theorem merged_633 : safeWalk (8618, 8618) 2048 (20732, 49870) = some (2892, 50538) :=
  merge_walk (8618, 8618) (20732, 49870) (14307, 24067) (2892, 50538) 1024 1024 segment_638 segment_639
theorem merged_634 : safeWalk (8618, 8618) 3072 (2176, 48322) = some (2892, 50538) :=
  merge_walk (8618, 8618) (2176, 48322) (20732, 49870) (2892, 50538) 1024 2048 segment_637 merged_633
theorem merged_635 : safeWalk (8618, 8618) 6144 (55866, 28557) = some (2892, 50538) :=
  merge_walk (8618, 8618) (55866, 28557) (2176, 48322) (2892, 50538) 3072 3072 merged_632 merged_634
theorem merged_636 : safeWalk (8618, 8618) 2048 (43344, 28285) = some (2537, 52522) :=
  merge_walk (8618, 8618) (43344, 28285) (54562, 42673) (2537, 52522) 1024 1024 segment_641 segment_642
theorem merged_637 : safeWalk (8618, 8618) 3072 (2892, 50538) = some (2537, 52522) :=
  merge_walk (8618, 8618) (2892, 50538) (43344, 28285) (2537, 52522) 1024 2048 segment_640 merged_636
theorem merged_638 : safeWalk (8618, 8618) 2048 (15772, 55629) = some (58371, 62724) :=
  merge_walk (8618, 8618) (15772, 55629) (45881, 54452) (58371, 62724) 1024 1024 segment_644 segment_645
theorem merged_639 : safeWalk (8618, 8618) 3072 (2537, 52522) = some (58371, 62724) :=
  merge_walk (8618, 8618) (2537, 52522) (15772, 55629) (58371, 62724) 1024 2048 segment_643 merged_638
theorem merged_640 : safeWalk (8618, 8618) 6144 (2892, 50538) = some (58371, 62724) :=
  merge_walk (8618, 8618) (2892, 50538) (2537, 52522) (58371, 62724) 3072 3072 merged_637 merged_639
theorem merged_641 : safeWalk (8618, 8618) 12288 (55866, 28557) = some (58371, 62724) :=
  merge_walk (8618, 8618) (55866, 28557) (2892, 50538) (58371, 62724) 6144 6144 merged_635 merged_640
theorem merged_642 : safeWalk (8618, 8618) 2048 (21266, 53152) = some (58308, 61898) :=
  merge_walk (8618, 8618) (21266, 53152) (50935, 30509) (58308, 61898) 1024 1024 segment_647 segment_648
theorem merged_643 : safeWalk (8618, 8618) 3072 (58371, 62724) = some (58308, 61898) :=
  merge_walk (8618, 8618) (58371, 62724) (21266, 53152) (58308, 61898) 1024 2048 segment_646 merged_642
theorem merged_644 : safeWalk (8618, 8618) 2048 (36859, 24885) = some (6880, 44068) :=
  merge_walk (8618, 8618) (36859, 24885) (12105, 12837) (6880, 44068) 1024 1024 segment_650 segment_651
theorem merged_645 : safeWalk (8618, 8618) 3072 (58308, 61898) = some (6880, 44068) :=
  merge_walk (8618, 8618) (58308, 61898) (36859, 24885) (6880, 44068) 1024 2048 segment_649 merged_644
theorem merged_646 : safeWalk (8618, 8618) 6144 (58371, 62724) = some (6880, 44068) :=
  merge_walk (8618, 8618) (58371, 62724) (58308, 61898) (6880, 44068) 3072 3072 merged_643 merged_645
theorem merged_647 : safeWalk (8618, 8618) 2048 (21887, 42763) = some (27704, 50375) :=
  merge_walk (8618, 8618) (21887, 42763) (55966, 10217) (27704, 50375) 1024 1024 segment_653 segment_654
theorem merged_648 : safeWalk (8618, 8618) 3072 (6880, 44068) = some (27704, 50375) :=
  merge_walk (8618, 8618) (6880, 44068) (21887, 42763) (27704, 50375) 1024 2048 segment_652 merged_647
theorem merged_649 : safeWalk (8618, 8618) 2048 (27704, 50375) = some (25435, 41773) :=
  merge_walk (8618, 8618) (27704, 50375) (35297, 65191) (25435, 41773) 1024 1024 segment_655 segment_656
theorem merged_650 : safeWalk (8618, 8618) 2048 (25435, 41773) = some (46025, 7772) :=
  merge_walk (8618, 8618) (25435, 41773) (24089, 19130) (46025, 7772) 1024 1024 segment_657 segment_658
theorem merged_651 : safeWalk (8618, 8618) 4096 (27704, 50375) = some (46025, 7772) :=
  merge_walk (8618, 8618) (27704, 50375) (25435, 41773) (46025, 7772) 2048 2048 merged_649 merged_650
theorem merged_652 : safeWalk (8618, 8618) 7168 (6880, 44068) = some (46025, 7772) :=
  merge_walk (8618, 8618) (6880, 44068) (27704, 50375) (46025, 7772) 3072 4096 merged_648 merged_651
theorem merged_653 : safeWalk (8618, 8618) 13312 (58371, 62724) = some (46025, 7772) :=
  merge_walk (8618, 8618) (58371, 62724) (6880, 44068) (46025, 7772) 6144 7168 merged_646 merged_652
theorem merged_654 : safeWalk (8618, 8618) 25600 (55866, 28557) = some (46025, 7772) :=
  merge_walk (8618, 8618) (55866, 28557) (58371, 62724) (46025, 7772) 12288 13312 merged_641 merged_653
theorem merged_655 : safeWalk (8618, 8618) 2048 (47941, 24321) = some (35913, 50502) :=
  merge_walk (8618, 8618) (47941, 24321) (6338, 52571) (35913, 50502) 1024 1024 segment_660 segment_661
theorem merged_656 : safeWalk (8618, 8618) 3072 (46025, 7772) = some (35913, 50502) :=
  merge_walk (8618, 8618) (46025, 7772) (47941, 24321) (35913, 50502) 1024 2048 segment_659 merged_655
theorem merged_657 : safeWalk (8618, 8618) 2048 (50309, 25813) = some (22909, 37188) :=
  merge_walk (8618, 8618) (50309, 25813) (15986, 10670) (22909, 37188) 1024 1024 segment_663 segment_664
theorem merged_658 : safeWalk (8618, 8618) 3072 (35913, 50502) = some (22909, 37188) :=
  merge_walk (8618, 8618) (35913, 50502) (50309, 25813) (22909, 37188) 1024 2048 segment_662 merged_657
theorem merged_659 : safeWalk (8618, 8618) 6144 (46025, 7772) = some (22909, 37188) :=
  merge_walk (8618, 8618) (46025, 7772) (35913, 50502) (22909, 37188) 3072 3072 merged_656 merged_658
theorem merged_660 : safeWalk (8618, 8618) 2048 (36052, 14408) = some (63803, 22020) :=
  merge_walk (8618, 8618) (36052, 14408) (7886, 56663) (63803, 22020) 1024 1024 segment_666 segment_667
theorem merged_661 : safeWalk (8618, 8618) 3072 (22909, 37188) = some (63803, 22020) :=
  merge_walk (8618, 8618) (22909, 37188) (36052, 14408) (63803, 22020) 1024 2048 segment_665 merged_660
theorem merged_662 : safeWalk (8618, 8618) 2048 (63803, 22020) = some (49429, 45089) :=
  merge_walk (8618, 8618) (63803, 22020) (11709, 15706) (49429, 45089) 1024 1024 segment_668 segment_669
theorem merged_663 : safeWalk (8618, 8618) 2048 (49429, 45089) = some (50067, 40519) :=
  merge_walk (8618, 8618) (49429, 45089) (46308, 21878) (50067, 40519) 1024 1024 segment_670 segment_671
theorem merged_664 : safeWalk (8618, 8618) 4096 (63803, 22020) = some (50067, 40519) :=
  merge_walk (8618, 8618) (63803, 22020) (49429, 45089) (50067, 40519) 2048 2048 merged_662 merged_663
theorem merged_665 : safeWalk (8618, 8618) 7168 (22909, 37188) = some (50067, 40519) :=
  merge_walk (8618, 8618) (22909, 37188) (63803, 22020) (50067, 40519) 3072 4096 merged_661 merged_664
theorem merged_666 : safeWalk (8618, 8618) 13312 (46025, 7772) = some (50067, 40519) :=
  merge_walk (8618, 8618) (46025, 7772) (22909, 37188) (50067, 40519) 6144 7168 merged_659 merged_665
theorem merged_667 : safeWalk (8618, 8618) 2048 (18987, 55853) = some (298, 19801) :=
  merge_walk (8618, 8618) (18987, 55853) (26424, 48781) (298, 19801) 1024 1024 segment_673 segment_674
theorem merged_668 : safeWalk (8618, 8618) 3072 (50067, 40519) = some (298, 19801) :=
  merge_walk (8618, 8618) (50067, 40519) (18987, 55853) (298, 19801) 1024 2048 segment_672 merged_667
theorem merged_669 : safeWalk (8618, 8618) 2048 (24074, 101) = some (25478, 29139) :=
  merge_walk (8618, 8618) (24074, 101) (49092, 35084) (25478, 29139) 1024 1024 segment_676 segment_677
theorem merged_670 : safeWalk (8618, 8618) 3072 (298, 19801) = some (25478, 29139) :=
  merge_walk (8618, 8618) (298, 19801) (24074, 101) (25478, 29139) 1024 2048 segment_675 merged_669
theorem merged_671 : safeWalk (8618, 8618) 6144 (50067, 40519) = some (25478, 29139) :=
  merge_walk (8618, 8618) (50067, 40519) (298, 19801) (25478, 29139) 3072 3072 merged_668 merged_670
theorem merged_672 : safeWalk (8618, 8618) 2048 (23241, 13314) = some (63568, 25684) :=
  merge_walk (8618, 8618) (23241, 13314) (27915, 9236) (63568, 25684) 1024 1024 segment_679 segment_680
theorem merged_673 : safeWalk (8618, 8618) 3072 (25478, 29139) = some (63568, 25684) :=
  merge_walk (8618, 8618) (25478, 29139) (23241, 13314) (63568, 25684) 1024 2048 segment_678 merged_672
theorem merged_674 : safeWalk (8618, 8618) 2048 (63568, 25684) = some (61561, 63364) :=
  merge_walk (8618, 8618) (63568, 25684) (64188, 28432) (61561, 63364) 1024 1024 segment_681 segment_682
theorem merged_675 : safeWalk (8618, 8618) 2048 (61561, 63364) = some (3317, 19035) :=
  merge_walk (8618, 8618) (61561, 63364) (13872, 55891) (3317, 19035) 1024 1024 segment_683 segment_684
theorem merged_676 : safeWalk (8618, 8618) 4096 (63568, 25684) = some (3317, 19035) :=
  merge_walk (8618, 8618) (63568, 25684) (61561, 63364) (3317, 19035) 2048 2048 merged_674 merged_675
theorem merged_677 : safeWalk (8618, 8618) 7168 (25478, 29139) = some (3317, 19035) :=
  merge_walk (8618, 8618) (25478, 29139) (63568, 25684) (3317, 19035) 3072 4096 merged_673 merged_676
theorem merged_678 : safeWalk (8618, 8618) 13312 (50067, 40519) = some (3317, 19035) :=
  merge_walk (8618, 8618) (50067, 40519) (25478, 29139) (3317, 19035) 6144 7168 merged_671 merged_677
theorem merged_679 : safeWalk (8618, 8618) 26624 (46025, 7772) = some (3317, 19035) :=
  merge_walk (8618, 8618) (46025, 7772) (50067, 40519) (3317, 19035) 13312 13312 merged_666 merged_678
theorem merged_680 : safeWalk (8618, 8618) 52224 (55866, 28557) = some (3317, 19035) :=
  merge_walk (8618, 8618) (55866, 28557) (46025, 7772) (3317, 19035) 25600 26624 merged_654 merged_679
theorem merged_681 : safeWalk (8618, 8618) 2048 (60701, 40678) = some (17019, 54489) :=
  merge_walk (8618, 8618) (60701, 40678) (60059, 16433) (17019, 54489) 1024 1024 segment_686 segment_687
theorem merged_682 : safeWalk (8618, 8618) 3072 (3317, 19035) = some (17019, 54489) :=
  merge_walk (8618, 8618) (3317, 19035) (60701, 40678) (17019, 54489) 1024 2048 segment_685 merged_681
theorem merged_683 : safeWalk (8618, 8618) 2048 (61907, 57032) = some (26282, 44781) :=
  merge_walk (8618, 8618) (61907, 57032) (49532, 38696) (26282, 44781) 1024 1024 segment_689 segment_690
theorem merged_684 : safeWalk (8618, 8618) 3072 (17019, 54489) = some (26282, 44781) :=
  merge_walk (8618, 8618) (17019, 54489) (61907, 57032) (26282, 44781) 1024 2048 segment_688 merged_683
theorem merged_685 : safeWalk (8618, 8618) 6144 (3317, 19035) = some (26282, 44781) :=
  merge_walk (8618, 8618) (3317, 19035) (17019, 54489) (26282, 44781) 3072 3072 merged_682 merged_684
theorem merged_686 : safeWalk (8618, 8618) 2048 (10852, 32527) = some (38024, 65096) :=
  merge_walk (8618, 8618) (10852, 32527) (3049, 11268) (38024, 65096) 1024 1024 segment_692 segment_693
theorem merged_687 : safeWalk (8618, 8618) 3072 (26282, 44781) = some (38024, 65096) :=
  merge_walk (8618, 8618) (26282, 44781) (10852, 32527) (38024, 65096) 1024 2048 segment_691 merged_686
theorem merged_688 : safeWalk (8618, 8618) 2048 (38024, 65096) = some (17702, 13319) :=
  merge_walk (8618, 8618) (38024, 65096) (37190, 500) (17702, 13319) 1024 1024 segment_694 segment_695
theorem merged_689 : safeWalk (8618, 8618) 2048 (17702, 13319) = some (9529, 12336) :=
  merge_walk (8618, 8618) (17702, 13319) (16513, 43826) (9529, 12336) 1024 1024 segment_696 segment_697
theorem merged_690 : safeWalk (8618, 8618) 4096 (38024, 65096) = some (9529, 12336) :=
  merge_walk (8618, 8618) (38024, 65096) (17702, 13319) (9529, 12336) 2048 2048 merged_688 merged_689
theorem merged_691 : safeWalk (8618, 8618) 7168 (26282, 44781) = some (9529, 12336) :=
  merge_walk (8618, 8618) (26282, 44781) (38024, 65096) (9529, 12336) 3072 4096 merged_687 merged_690
theorem merged_692 : safeWalk (8618, 8618) 13312 (3317, 19035) = some (9529, 12336) :=
  merge_walk (8618, 8618) (3317, 19035) (26282, 44781) (9529, 12336) 6144 7168 merged_685 merged_691
theorem merged_693 : safeWalk (8618, 8618) 2048 (26165, 40617) = some (63825, 15226) :=
  merge_walk (8618, 8618) (26165, 40617) (30610, 24204) (63825, 15226) 1024 1024 segment_699 segment_700
theorem merged_694 : safeWalk (8618, 8618) 3072 (9529, 12336) = some (63825, 15226) :=
  merge_walk (8618, 8618) (9529, 12336) (26165, 40617) (63825, 15226) 1024 2048 segment_698 merged_693
theorem merged_695 : safeWalk (8618, 8618) 2048 (18105, 26256) = some (3544, 17627) :=
  merge_walk (8618, 8618) (18105, 26256) (3269, 46649) (3544, 17627) 1024 1024 segment_702 segment_703
theorem merged_696 : safeWalk (8618, 8618) 3072 (63825, 15226) = some (3544, 17627) :=
  merge_walk (8618, 8618) (63825, 15226) (18105, 26256) (3544, 17627) 1024 2048 segment_701 merged_695
theorem merged_697 : safeWalk (8618, 8618) 6144 (9529, 12336) = some (3544, 17627) :=
  merge_walk (8618, 8618) (9529, 12336) (63825, 15226) (3544, 17627) 3072 3072 merged_694 merged_696
theorem merged_698 : safeWalk (8618, 8618) 2048 (20465, 48807) = some (62252, 31754) :=
  merge_walk (8618, 8618) (20465, 48807) (56633, 42655) (62252, 31754) 1024 1024 segment_705 segment_706
theorem merged_699 : safeWalk (8618, 8618) 3072 (3544, 17627) = some (62252, 31754) :=
  merge_walk (8618, 8618) (3544, 17627) (20465, 48807) (62252, 31754) 1024 2048 segment_704 merged_698
theorem merged_700 : safeWalk (8618, 8618) 2048 (62252, 31754) = some (47479, 63653) :=
  merge_walk (8618, 8618) (62252, 31754) (39278, 29888) (47479, 63653) 1024 1024 segment_707 segment_708
theorem merged_701 : safeWalk (8618, 8618) 2048 (47479, 63653) = some (24670, 29211) :=
  merge_walk (8618, 8618) (47479, 63653) (60139, 28821) (24670, 29211) 1024 1024 segment_709 segment_710
theorem merged_702 : safeWalk (8618, 8618) 4096 (62252, 31754) = some (24670, 29211) :=
  merge_walk (8618, 8618) (62252, 31754) (47479, 63653) (24670, 29211) 2048 2048 merged_700 merged_701
theorem merged_703 : safeWalk (8618, 8618) 7168 (3544, 17627) = some (24670, 29211) :=
  merge_walk (8618, 8618) (3544, 17627) (62252, 31754) (24670, 29211) 3072 4096 merged_699 merged_702
theorem merged_704 : safeWalk (8618, 8618) 13312 (9529, 12336) = some (24670, 29211) :=
  merge_walk (8618, 8618) (9529, 12336) (3544, 17627) (24670, 29211) 6144 7168 merged_697 merged_703
theorem merged_705 : safeWalk (8618, 8618) 26624 (3317, 19035) = some (24670, 29211) :=
  merge_walk (8618, 8618) (3317, 19035) (9529, 12336) (24670, 29211) 13312 13312 merged_692 merged_704
theorem merged_706 : safeWalk (8618, 8618) 2048 (15826, 26085) = some (5746, 53034) :=
  merge_walk (8618, 8618) (15826, 26085) (23629, 57942) (5746, 53034) 1024 1024 segment_712 segment_713
theorem merged_707 : safeWalk (8618, 8618) 3072 (24670, 29211) = some (5746, 53034) :=
  merge_walk (8618, 8618) (24670, 29211) (15826, 26085) (5746, 53034) 1024 2048 segment_711 merged_706
theorem merged_708 : safeWalk (8618, 8618) 2048 (63277, 62540) = some (23985, 516) :=
  merge_walk (8618, 8618) (63277, 62540) (1767, 12989) (23985, 516) 1024 1024 segment_715 segment_716
theorem merged_709 : safeWalk (8618, 8618) 3072 (5746, 53034) = some (23985, 516) :=
  merge_walk (8618, 8618) (5746, 53034) (63277, 62540) (23985, 516) 1024 2048 segment_714 merged_708
theorem merged_710 : safeWalk (8618, 8618) 6144 (24670, 29211) = some (23985, 516) :=
  merge_walk (8618, 8618) (24670, 29211) (5746, 53034) (23985, 516) 3072 3072 merged_707 merged_709
theorem merged_711 : safeWalk (8618, 8618) 2048 (19253, 34684) = some (51939, 49860) :=
  merge_walk (8618, 8618) (19253, 34684) (1683, 12559) (51939, 49860) 1024 1024 segment_718 segment_719
theorem merged_712 : safeWalk (8618, 8618) 3072 (23985, 516) = some (51939, 49860) :=
  merge_walk (8618, 8618) (23985, 516) (19253, 34684) (51939, 49860) 1024 2048 segment_717 merged_711
theorem merged_713 : safeWalk (8618, 8618) 2048 (51939, 49860) = some (4317, 31138) :=
  merge_walk (8618, 8618) (51939, 49860) (53225, 36776) (4317, 31138) 1024 1024 segment_720 segment_721
theorem merged_714 : safeWalk (8618, 8618) 2048 (4317, 31138) = some (14525, 6644) :=
  merge_walk (8618, 8618) (4317, 31138) (802, 6718) (14525, 6644) 1024 1024 segment_722 segment_723
theorem merged_715 : safeWalk (8618, 8618) 4096 (51939, 49860) = some (14525, 6644) :=
  merge_walk (8618, 8618) (51939, 49860) (4317, 31138) (14525, 6644) 2048 2048 merged_713 merged_714
theorem merged_716 : safeWalk (8618, 8618) 7168 (23985, 516) = some (14525, 6644) :=
  merge_walk (8618, 8618) (23985, 516) (51939, 49860) (14525, 6644) 3072 4096 merged_712 merged_715
theorem merged_717 : safeWalk (8618, 8618) 13312 (24670, 29211) = some (14525, 6644) :=
  merge_walk (8618, 8618) (24670, 29211) (23985, 516) (14525, 6644) 6144 7168 merged_710 merged_716
theorem merged_718 : safeWalk (8618, 8618) 2048 (33812, 49225) = some (41244, 21652) :=
  merge_walk (8618, 8618) (33812, 49225) (52523, 40531) (41244, 21652) 1024 1024 segment_725 segment_726
theorem merged_719 : safeWalk (8618, 8618) 3072 (14525, 6644) = some (41244, 21652) :=
  merge_walk (8618, 8618) (14525, 6644) (33812, 49225) (41244, 21652) 1024 2048 segment_724 merged_718
theorem merged_720 : safeWalk (8618, 8618) 2048 (21326, 53904) = some (4433, 36368) :=
  merge_walk (8618, 8618) (21326, 53904) (30793, 39372) (4433, 36368) 1024 1024 segment_728 segment_729
theorem merged_721 : safeWalk (8618, 8618) 3072 (41244, 21652) = some (4433, 36368) :=
  merge_walk (8618, 8618) (41244, 21652) (21326, 53904) (4433, 36368) 1024 2048 segment_727 merged_720
theorem merged_722 : safeWalk (8618, 8618) 6144 (14525, 6644) = some (4433, 36368) :=
  merge_walk (8618, 8618) (14525, 6644) (41244, 21652) (4433, 36368) 3072 3072 merged_719 merged_721
theorem merged_723 : safeWalk (8618, 8618) 2048 (54402, 41637) = some (63202, 26828) :=
  merge_walk (8618, 8618) (54402, 41637) (39412, 16572) (63202, 26828) 1024 1024 segment_731 segment_732
theorem merged_724 : safeWalk (8618, 8618) 3072 (4433, 36368) = some (63202, 26828) :=
  merge_walk (8618, 8618) (4433, 36368) (54402, 41637) (63202, 26828) 1024 2048 segment_730 merged_723
theorem merged_725 : safeWalk (8618, 8618) 2048 (63202, 26828) = some (19442, 35600) :=
  merge_walk (8618, 8618) (63202, 26828) (35846, 52614) (19442, 35600) 1024 1024 segment_733 segment_734
theorem merged_726 : safeWalk (8618, 8618) 1329 (19442, 35600) = some (7886, 8618) :=
  merge_walk (8618, 8618) (19442, 35600) (45847, 29285) (7886, 8618) 1024 305 segment_735 segment_736
theorem merged_727 : safeWalk (8618, 8618) 3377 (63202, 26828) = some (7886, 8618) :=
  merge_walk (8618, 8618) (63202, 26828) (19442, 35600) (7886, 8618) 2048 1329 merged_725 merged_726
theorem merged_728 : safeWalk (8618, 8618) 6449 (4433, 36368) = some (7886, 8618) :=
  merge_walk (8618, 8618) (4433, 36368) (63202, 26828) (7886, 8618) 3072 3377 merged_724 merged_727
theorem merged_729 : safeWalk (8618, 8618) 12593 (14525, 6644) = some (7886, 8618) :=
  merge_walk (8618, 8618) (14525, 6644) (4433, 36368) (7886, 8618) 6144 6449 merged_722 merged_728
theorem merged_730 : safeWalk (8618, 8618) 25905 (24670, 29211) = some (7886, 8618) :=
  merge_walk (8618, 8618) (24670, 29211) (14525, 6644) (7886, 8618) 13312 12593 merged_717 merged_729
theorem merged_731 : safeWalk (8618, 8618) 52529 (3317, 19035) = some (7886, 8618) :=
  merge_walk (8618, 8618) (3317, 19035) (24670, 29211) (7886, 8618) 26624 25905 merged_705 merged_730
theorem merged_732 : safeWalk (8618, 8618) 104753 (55866, 28557) = some (7886, 8618) :=
  merge_walk (8618, 8618) (55866, 28557) (3317, 19035) (7886, 8618) 52224 52529 merged_680 merged_731
theorem merged_733 : safeWalk (8618, 8618) 209201 (53418, 13958) = some (7886, 8618) :=
  merge_walk (8618, 8618) (53418, 13958) (55866, 28557) (7886, 8618) 104448 104753 merged_630 merged_732
theorem merged_734 : safeWalk (8618, 8618) 418097 (0, 139) = some (7886, 8618) :=
  merge_walk (8618, 8618) (0, 139) (53418, 13958) (7886, 8618) 208896 209201 merged_529 merged_733
theorem least_rep_on_author_orbit : iter 335516 (8618, 8618) = (0, 139) :=
  walk_state (8618, 8618) (8618, 8618) (0, 139) 335516 merged_326

theorem full_safe_walk : safeWalk (8618, 8618) 753613 (8618, 8618) = some (7886, 8618) :=
  merge_walk (8618, 8618) (8618, 8618) (0, 139) (7886, 8618) 335516 418097 merged_326 merged_734

theorem exact_author_period : iter 753614 (8618, 8618) = (8618, 8618) ∧
    ∀ k, 0 < k → k < 753614 → iter k (8618, 8618) ≠ (8618, 8618) :=
  period_from_walk (8618, 8618) (7886, 8618) 753613 full_safe_walk (by rfl)

#print axioms least_rep_on_author_orbit
#print axioms exact_author_period
end HenonBitmap57
