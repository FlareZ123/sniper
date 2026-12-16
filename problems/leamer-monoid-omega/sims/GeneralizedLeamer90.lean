import Std

/-! Kernel-checked arithmetic and exchange lemmas for the generalized
arithmetic Leamer catenary drop proof. The global R-class argument and
membership/atom correspondence are proved in the accompanying manuscript. -/
namespace GeneralizedLeamer90

theorem pair_height_transfer (k ni ri nj rj : Nat)
    (hi : 1 ≤ ni) (hj : 1 < nj) (hc : ni < k)
    (ci : ni + ri ≤ k) (cj : nj + rj ≤ k) :
    ∃ ri' rj' : Nat, ri' + rj' = ri + rj ∧
      1 ≤ ni + 1 ∧ 1 ≤ nj - 1 ∧
      ni + 1 + ri' ≤ k ∧ nj - 1 + rj' ≤ k := by
  by_cases h : ni + ri < k
  · exact ⟨ri, rj, by omega, by omega, by omega, by omega, by omega⟩
  · exact ⟨ri-1, rj+1, by omega, by omega, by omega, by omega, by omega⟩

theorem interval_sum (m lo hi total : Nat) (hlo : lo ≤ hi)
    (hl : m*lo ≤ total) (hu : total ≤ m*hi) :
    ∃ xs : List Nat, xs.length = m ∧ xs.sum = total ∧
      ∀ x ∈ xs, lo ≤ x ∧ x ≤ hi := by
  induction m generalizing total with
  | zero =>
    refine ⟨[], rfl, ?_, ?_⟩
    · simp at hu; simp [hu]
    · simp
  | succ m ih =>
    rw [Nat.succ_mul] at hl hu
    let a := max lo (total - m*hi)
    have hma : m*lo ≤ m*hi := Nat.mul_le_mul_left m hlo
    have ha1 : lo ≤ a := by dsimp [a]; omega
    have ha2 : a ≤ hi := by dsimp [a]; omega
    have ha3 : a ≤ total := by dsimp [a]; omega
    have hrest1 : m*lo ≤ total-a := by dsimp [a]; omega
    have hrest2 : total-a ≤ m*hi := by dsimp [a]; omega
    obtain ⟨xs, hlen, hsum, hall⟩ := ih (total-a) hrest1 hrest2
    refine ⟨a::xs, by simp [hlen], ?_, ?_⟩
    · simp [hsum]; omega
    · intro x hx
      simp only [List.mem_cons] at hx
      rcases hx with rfl | hx
      · exact ⟨ha1,ha2⟩
      · exact hall x hx

theorem rigid_height_threshold (B k : Nat) (hB : 2 ≤ B) (hk : 2 ≤ k) :
    B+1 < k*(B-1)+2 := by
  have t : 2*(B-1) ≤ k*(B-1) := Nat.mul_le_mul_right (B-1) hk
  omega

theorem lower_height (B k n : Nat) (hB : 2 ≤ B)
    (hr : k*(B-1)+2 ≤ n-k) : k*B+2 ≤ n := by
  have hmul : k ≤ k*B := by simpa using Nat.mul_le_mul_left k (show 1 ≤ B by omega)
  rw [Nat.mul_sub, Nat.mul_one] at hr
  omega

theorem upper_height (B k n : Nat) (hk : 2 ≤ k)
    (hn : k*B+3 ≤ n) : k*B+2 ≤ min (n-1) (k*(B+1)) := by
  rw [Nat.mul_add, Nat.mul_one]
  omega

theorem at_most_two_big (B k t : Nat) (hk : 2 ≤ k) (ht : t ≤ B+2)
    (hcap : k*B+2 ≤ k*(B+2-t)+t) : t ≤ 2 := by
  have hmul : k*t ≤ k*(B+2) := Nat.mul_le_mul_left k ht
  rw [Nat.mul_sub, Nat.mul_add] at hcap
  rw [Nat.mul_add] at hmul
  by_cases ht2 : t ≤ 2
  · exact ht2
  have hkt : 2*(t-2) ≤ k*(t-2) := Nat.mul_le_mul_right (t-2) hk
  rw [Nat.mul_sub] at hkt
  have he : k*(t-2) = k*t-k*2 := by rw [Nat.mul_sub]
  rw [he] at hkt
  omega

theorem drop_quotient_cap (B h d q : Nat) (hh : 2 ≤ h)
    (hd : d ≤ B*(h-1)) (hq : q < h*(B+2)+d) :
    q ≤ (2*h-1)*(B+1) := by
  rw [Nat.mul_sub, Nat.mul_one] at hd
  rw [Nat.mul_add] at hq
  rw [Nat.sub_mul, Nat.mul_add, Nat.mul_one, Nat.mul_assoc]
  rw [Nat.mul_add, Nat.mul_one]
  have t : B ≤ B*h := by simpa using Nat.mul_le_mul_left B (show 1 ≤ h by omega)
  have hhB : h*B = B*h := Nat.mul_comm _ _
  omega

theorem complementary_quotient (B h q : Nat) (hB : 2 ≤ B)
    (hh : 2 ≤ h) (hl : h*(B+2) ≤ q)
    (hu : q ≤ (2*h-1)*(B+1)) :
    let a := min (2*h-1) (q-h*(B+1));
    h ≤ a ∧ a ≤ 2*h-1 ∧ h*B ≤ q-a ∧ q-a ≤ (2*h-1)*B := by
  dsimp
  have hprod : 2*(h-1) ≤ B*(h-1) := Nat.mul_le_mul_right (h-1) hB
  have hprod2 : B*(h-1) = B*h-B := by rw [Nat.mul_sub, Nat.mul_one]
  rw [hprod2] at hprod
  rw [Nat.mul_add] at hl hu ⊢
  simp only [Nat.mul_one] at hu ⊢
  have hb : (2*h-1)*B = 2*(h*B)-B := by
    rw [Nat.sub_mul, Nat.mul_assoc, Nat.one_mul]
  rw [hb] at hu ⊢
  have hbh : B*h = h*B := Nat.mul_comm _ _
  by_cases ha : 2*h-1 ≤ q-(h*B+h)
  · rw [Nat.min_eq_left ha]
    omega
  · have hb2 : q-(h*B+h) ≤ 2*h-1 := by omega
    rw [Nat.min_eq_right hb2]
    omega

theorem complementary_height (B k : Nat) (hB : 2 ≤ B) (hk : 2 ≤ k) :
    B ≤ k*(B-1)+2 ∧ k*(B-1)+2 ≤ k*B := by
  have hl := rigid_height_threshold B k hB hk
  have hm : k ≤ k*B := by simpa using Nat.mul_le_mul_left k (show 1 ≤ B by omega)
  rw [Nat.mul_sub, Nat.mul_one] at hl ⊢
  omega

end GeneralizedLeamer90

#print axioms GeneralizedLeamer90.pair_height_transfer
#print axioms GeneralizedLeamer90.interval_sum
#print axioms GeneralizedLeamer90.rigid_height_threshold
#print axioms GeneralizedLeamer90.lower_height
#print axioms GeneralizedLeamer90.upper_height
#print axioms GeneralizedLeamer90.at_most_two_big
#print axioms GeneralizedLeamer90.drop_quotient_cap
#print axioms GeneralizedLeamer90.complementary_quotient
#print axioms GeneralizedLeamer90.complementary_height
