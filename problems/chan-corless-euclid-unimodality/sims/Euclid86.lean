import Std

namespace Euclid86

/-- Coefficient lists, little-endian. -/
def padd : List Nat → List Nat → List Nat
  | [], q => q
  | p, [] => p
  | a::p, b::q => (a+b)::padd p q

def pmul : List Nat → List Nat → List Nat
  | [], _ => []
  | a::p, q => padd (q.map (a*·)) (0::pmul p q)

def peval (x : Nat) : List Nat → Nat
  | [] => 0
  | a::p => a + x * peval x p

def F : Nat → List Nat
  | 0 => [0,1]
  | t+1 => padd (F t) (pmul (F t) (F t))

def E (t : Nat) : List Nat := padd [1] (F t)

theorem eval_add (x : Nat) (p q : List Nat) :
    peval x (padd p q) = peval x p + peval x q := by
  induction p generalizing q with
  | nil => simp [padd, peval]
  | cons a p ih =>
    cases q with
    | nil => simp [padd, peval]
    | cons b q =>
      simp only [padd, peval, ih, Nat.mul_add]
      omega

theorem eval_scale (x a : Nat) (q : List Nat) :
    peval x (q.map (a*·)) = a * peval x q := by
  induction q with
  | nil => simp [peval]
  | cons b q ih =>
    simp [peval, ih, Nat.mul_add, Nat.mul_left_comm]

theorem eval_mul (x : Nat) (p q : List Nat) :
    peval x (pmul p q) = peval x p * peval x q := by
  induction p with
  | nil => simp [pmul, peval]
  | cons a p ih =>
    simp only [pmul, eval_add, eval_scale, peval, Nat.zero_add, ih,
      Nat.add_mul, Nat.mul_assoc]

def iterate (x : Nat) : Nat → Nat
  | 0 => x
  | t+1 => iterate x t + iterate x t * iterate x t

theorem eval_F (x t : Nat) : peval x (F t) = iterate x t := by
  induction t with
  | zero => simp [F, peval, iterate]
  | succ t ih => simp [F, eval_add, eval_mul, iterate, ih]

theorem coefficient_bound (p : List Nat) (i : Nat) :
    p.getD i 0 ≤ peval 1 p := by
  induction p generalizing i with
  | nil => simp [peval]
  | cons a p ih =>
    cases i with
    | zero => simp [peval]
    | succ i =>
      simp only [List.getD_cons_succ, peval, Nat.one_mul]
      exact Nat.le_trans (ih i) (Nat.le_add_left _ _)

/-- The no-carry extraction is a theorem, not an assumed encoding. -/
def digit (b z : Nat) : Nat → Nat
  | 0 => z % b
  | i+1 => digit b (z / b) i

theorem digit_eval (b : Nat) (p : List Nat) (hb : 0 < b)
    (h : peval 1 p < b) (i : Nat) :
    digit b (peval b p) i = p.getD i 0 := by
  induction p generalizing i with
  | nil =>
    induction i with
    | zero => simp [digit, peval]
    | succ i ih => simpa [digit, peval] using ih
  | cons a p ih =>
    simp only [peval, Nat.one_mul] at h
    have ha : a < b := by omega
    have hp : peval 1 p < b := by omega
    cases i with
    | zero => simp [digit, peval, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt ha]
    | succ i =>
      simp [digit, peval, Nat.add_mul_div_left _ _ hb, Nat.div_eq_of_lt ha, ih hp i]

/-- Local weak log-concavity propagates a strict descent. -/
theorem descent (u v w : Nat) (hv : 0 < v) (h : v*v ≥ u*w)
    (huv : v < u) : w < v := by
  apply Nat.lt_of_not_ge
  intro hw
  have h1 := Nat.mul_lt_mul_of_pos_right huv hv
  have h2 := Nat.mul_le_mul_left u hw
  omega

def Unimodal (a : Nat → Nat) (n : Nat) : Prop :=
  ∃ m, m ≤ n ∧ (∀ i, i < m → a i ≤ a (i+1)) ∧
    (∀ i, m ≤ i → i < n → a (i+1) ≤ a i)

/-- A row has a mode iff it has no strict decrease followed by a strict increase. -/
theorem unimodal_of_no_reversal (a : Nat → Nat) (n : Nat)
    (h : ∀ i j, i < j → j < n → a (i+1) < a i → a (j+1) ≤ a j) :
    Unimodal a n := by
  induction n with
  | zero => exact ⟨0, Nat.le_refl _, by omega, by omega⟩
  | succ n ih =>
    obtain ⟨m, hm, hL, hR⟩ := ih (fun i j hij hj hi => h i j hij (by omega) hi)
    by_cases hlast : a (n+1) ≤ a n
    · exact ⟨m, by omega, hL, by
        intro i hi hin
        by_cases he : i = n
        · simpa [he] using hlast
        · exact hR i hi (by omega)⟩
    · refine ⟨n+1, Nat.le_refl _, ?_, by omega⟩
      intro i hi
      by_cases he : i = n
      · simpa [he] using Nat.le_of_lt (Nat.lt_of_not_ge hlast)
      · apply Nat.le_of_not_gt
        intro hn
        exact hlast (h i n (by omega) (by omega) hn)

/-- Exact central-window bridge; endpoint bounds are on adjacent step indices,
    not on coefficient indices. Strict log-concavity is not needed. -/
theorem central_bridge (a : Nat → Nat) (n L R : Nat)
    (hp : ∀ i, L < i → i ≤ R → 0 < a i)
    (hleft : ∀ i, i ≤ L → i < n → a i ≤ a (i+1))
    (hright : ∀ i, R ≤ i → i < n → a (i+1) ≤ a i)
    (hlc : ∀ i, L < i → i ≤ R → a (i-1)*a (i+1) ≤ a i*a i) :
    Unimodal a n := by
  apply unimodal_of_no_reversal
  intro i j hij hj hi
  have hiL : L < i := by
    apply Nat.lt_of_not_ge
    intro hc
    exact (Nat.not_lt_of_ge (hleft i hc (by omega))) hi
  by_cases hjR : R ≤ j
  · exact hright j hjR hj
  · have aux : ∀ k, i ≤ k → k ≤ j → a (k+1) < a k := by
      intro k
      induction k with
      | zero => omega
      | succ k ih =>
        intro hik hkj
        by_cases he : k+1 = i
        · simpa [he] using hi
        · have hd := ih (by omega) (by omega)
          have hpos := hp (k+1) (by omega) (by omega)
          have hdet := hlc (k+1) (by omega) (by omega)
          simp only [Nat.add_sub_cancel] at hdet
          exact descent _ _ _ hpos hdet hd
    exact Nat.le_of_lt (aux j (by omega) (by omega))


theorem coeff_add (p q : List Nat) (i : Nat) :
    (padd p q).getD i 0 = p.getD i 0 + q.getD i 0 := by
  induction p generalizing q i with
  | nil => simp [padd]
  | cons a p ih =>
    cases q with
    | nil => simp [padd]
    | cons b q =>
      cases i with
      | zero => simp [padd]
      | succ i => simp only [padd, List.getD_cons_succ, ih]

theorem coeff_scale (p : List Nat) (a i : Nat) :
    (p.map (a*·)).getD i 0 = a * p.getD i 0 := by
  induction p generalizing i with
  | nil => simp
  | cons b p ih =>
    cases i with
    | zero => simp
    | succ i => simp only [List.map_cons, List.getD_cons_succ, ih]

theorem coeff_mul_lower (p q : List Nat) (i j : Nat) :
    p.getD i 0 * q.getD j 0 ≤ (pmul p q).getD (i+j) 0 := by
  induction p generalizing i with
  | nil => simp [pmul]
  | cons a p ih =>
    cases i with
    | zero =>
      simp only [List.getD_cons_zero, Nat.zero_add, pmul, coeff_add, coeff_scale]
      exact Nat.le_add_right _ _
    | succ i =>
      simp only [List.getD_cons_succ, Nat.succ_add, pmul, coeff_add, coeff_scale]
      exact Nat.le_trans (ih i) (Nat.le_add_left _ _)

theorem F_positive (t i : Nat) (hi : 1 ≤ i) (hd : i ≤ 2^t) :
    0 < (F t).getD i 0 := by
  induction t generalizing i with
  | zero =>
    have he : i = 1 := by simp at hd; omega
    simp [F, he]
  | succ t ih =>
    simp only [F, coeff_add]
    by_cases h : i ≤ 2^t
    · have hp := ih i hi h
      omega
    · have hd' : i ≤ 2^t * 2 := by simpa [Nat.pow_succ] using hd
      have hp := ih (2^t) (Nat.one_le_pow _ _ (by decide)) (Nat.le_refl _)
      have hq := ih (i-2^t) (by omega) (by omega)
      have hr := Nat.mul_pos hp hq
      have hl := coeff_mul_lower (F t) (F t) (2^t) (i-2^t)
      have he : 2^t+(i-2^t) = i := by omega
      rw [he] at hl
      omega

theorem length_add (p q : List Nat) : (padd p q).length = max p.length q.length := by
  induction p generalizing q with
  | nil => simp [padd]
  | cons a p ih =>
    cases q with
    | nil => simp [padd]
    | cons b q =>
      simp only [padd, List.length_cons, ih]
      omega

theorem length_mul (p q : List Nat) (hp : p ≠ []) (hq : q ≠ []) :
    (pmul p q).length = p.length + q.length - 1 := by
  induction p with
  | nil => contradiction
  | cons a p ih =>
    have hql : 1 ≤ q.length := by cases q <;> simp_all
    cases p with
    | nil => simp [pmul, length_add]; omega
    | cons b p =>
      have h := ih (by simp)
      change (padd (q.map (a*·)) (0::pmul (b::p) q)).length = _
      rw [length_add, List.length_map, List.length_cons, h]
      simp only [List.length_cons]
      omega

theorem length_F (t : Nat) : (F t).length = 2^t+1 := by
  induction t with
  | zero => rfl
  | succ t ih =>
    have hne : F t ≠ [] := by intro he; simp [he] at ih
    simp only [F, length_add, length_mul _ _ hne hne, ih, Nat.pow_succ]
    omega

theorem length_E (t : Nat) : (E t).length = 2^t+1 := by
  simp [E, length_add, length_F]

theorem eval_E (x t : Nat) : peval x (E t) = 1 + iterate x t := by
  simp [E, eval_add, eval_F, peval]

theorem literal_recurrence (x t : Nat) :
    peval x (E (t+1)) + peval x (E t) = (peval x (E t))^2 + 1 := by
  simp only [eval_E, iterate, Nat.pow_succ, Nat.pow_zero, Nat.one_mul,
    Nat.add_mul, Nat.mul_add, Nat.mul_one]
  omega

def decode (b z : Nat) : Nat → List Nat
  | 0 => []
  | n+1 => (z % b) :: decode b (z/b) n

theorem length_decode (b z n : Nat) : (decode b z n).length = n := by
  induction n generalizing z with
  | zero => rfl
  | succ n ih => simp [decode, ih]

theorem get_decode (b z n i : Nat) (hi : i < n) :
    (decode b z n).getD i 0 = digit b z i := by
  induction n generalizing z i with
  | zero => omega
  | succ n ih =>
    cases i with
    | zero => rfl
    | succ i => simp only [decode, digit, List.getD_cons_succ, ih _ _ (by omega : i < n)]

/-- Compare consecutive coefficients, allowing the mode to be an endpoint. -/
def checkMode (m : Nat) : List Nat → Bool
  | [] => true
  | a::p =>
    match p with
    | [] => true
    | b::_ => (if m = 0 then decide (b ≤ a) else decide (a ≤ b)) &&
              checkMode (m-1) p

theorem checkMode_sound (p : List Nat) (m : Nat) (h : checkMode m p = true)
    (i : Nat) (hi : i+1 < p.length) :
    (i < m → p.getD i 0 ≤ p.getD (i+1) 0) ∧
    (m ≤ i → p.getD (i+1) 0 ≤ p.getD i 0) := by
  induction p generalizing m i with
  | nil => simp at hi
  | cons a p ih =>
    cases p with
    | nil => simp at hi
    | cons b p =>
      simp only [checkMode, Bool.and_eq_true] at h
      cases i with
      | zero =>
        simp only [List.getD_cons_zero, List.getD_cons_succ]
        by_cases hm : m = 0
        · simp [hm] at h
          exact ⟨by omega, fun _ => h.1⟩
        · simp [hm] at h
          exact ⟨fun _ => h.1, by omega⟩
      | succ i =>
        have hsub := ih (m-1) h.2 i (by simp at hi ⊢; omega)
        simp only [List.getD_cons_succ] at ⊢
        exact ⟨fun hh => hsub.1 (by omega), fun hh => hsub.2 (by omega)⟩

def base (t : Nat) : Nat := 2^(2^t+1)
def packedE (t : Nat) : List Nat := decode (base t) (1+iterate (base t) t) (2^t+1)

theorem bound_iterate (t : Nat) : 1 + iterate 1 t ≤ 2^(2^t) := by
  induction t with
  | zero => decide
  | succ t ih =>
    have h1 := Nat.mul_le_mul ih ih
    simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one] at h1
    rw [Nat.pow_succ 2 t, Nat.pow_mul, Nat.pow_succ, Nat.pow_one]
    simp only [iterate]
    omega

theorem base_ok (t : Nat) : peval 1 (E t) < base t := by
  rw [eval_E, base, Nat.pow_succ]
  have h := bound_iterate t
  omega

theorem packed_coeff (t i : Nat) (hi : i ≤ 2^t) :
    (packedE t).getD i 0 = (E t).getD i 0 := by
  unfold packedE
  rw [get_decode _ _ _ _ (by omega)]
  rw [← eval_E]
  exact digit_eval _ _ (by exact Nat.pow_pos (by decide)) (base_ok t) i

theorem packed_sound (t m : Nat) (hm : m ≤ 2^t)
    (h : checkMode m (packedE t) = true) :
    Unimodal (fun i => (E t).getD i 0) (2^t) := by
  refine ⟨m, hm, ?_, ?_⟩
  · intro i hi
    have hl : i+1 < (packedE t).length := by simp [packedE, length_decode]; omega
    have hs := (checkMode_sound _ _ h i hl).1 hi
    rw [packed_coeff _ _ (by omega), packed_coeff _ _ (by omega)] at hs
    exact hs
  · intro i hi hn
    have hl : i+1 < (packedE t).length := by simp [packedE, length_decode]; omega
    have hs := (checkMode_sound _ _ h i hl).2 hi
    rw [packed_coeff _ _ (by omega), packed_coeff _ _ (by omega)] at hs
    exact hs

#print axioms eval_F
#print axioms digit_eval
#print axioms central_bridge
#print axioms F_positive
#print axioms length_E
#print axioms literal_recurrence
#print axioms packed_sound


theorem coeff_mul_zero (p q : List Nat) :
    (pmul p q).getD 0 0 = p.getD 0 0 * q.getD 0 0 := by
  cases p with
  | nil => simp [pmul]
  | cons a p => simp only [pmul, coeff_add, coeff_scale, List.getD_cons_zero, Nat.add_zero]

theorem coeff_mul_one (p q : List Nat) :
    (pmul p q).getD 1 0 = p.getD 0 0*q.getD 1 0 + p.getD 1 0*q.getD 0 0 := by
  cases p with
  | nil => simp [pmul]
  | cons a p =>
    simp only [pmul, coeff_add, coeff_scale, List.getD_cons_zero, List.getD_cons_succ]
    rw [coeff_mul_zero]

theorem F_zero (t : Nat) : (F t).getD 0 0 = 0 := by
  induction t with
  | zero => rfl
  | succ t ih => simp only [F, coeff_add, coeff_mul_zero, ih, Nat.zero_mul, Nat.add_zero]

theorem F_one (t : Nat) : (F t).getD 1 0 = 1 := by
  induction t with
  | zero => rfl
  | succ t ih => simp only [F, coeff_add, coeff_mul_one, F_zero, ih, Nat.zero_mul,
      Nat.mul_zero, Nat.add_zero]

theorem E_zero (t : Nat) : (E t).getD 0 0 = 1 := by
  rw [E, coeff_add, F_zero]
  rfl

theorem E_coeff (t i : Nat) (hi : 1 ≤ i) : (E t).getD i 0 = (F t).getD i 0 := by
  cases i with
  | zero => omega
  | succ i => rw [E, coeff_add]; simp only [List.getD_cons_succ, List.getD_nil, Nat.zero_add]

theorem E_one (t : Nat) : (E t).getD 1 0 = 1 := by
  rw [E_coeff t 1 (by decide), F_one]

/-- The exact A99 windows, cleared of fractional endpoints. The three
    hypotheses are the combinatorial/analytic obligations, not axioms. -/
theorem a99_bridge (t : Nat) (ht : 13 ≤ t)
    (hleft : ∀ i, 1 ≤ i → 2*i ≤ 2^t → (F t).getD i 0 ≤ (F t).getD (i+1) 0)
    (hright : ∀ i, 2*(2^t)-1 ≤ 3*i → i < 2^t → (F t).getD (i+1) 0 ≤ (F t).getD i 0)
    (hlc : ∀ i, 49*(2^t) ≤ 100*i → 100*i ≤ 68*(2^t) →
      (F t).getD (i-1) 0 * (F t).getD (i+1) 0 ≤ (F t).getD i 0 * (F t).getD i 0) :
    Unimodal (fun i => (E t).getD i 0) (2^t) := by
  have hd : 8192 ≤ 2^t := Nat.pow_le_pow_right (by decide : 0 < 2) ht
  apply central_bridge _ _ (2^t/2) ((2*(2^t)+1)/3)
  · intro i hi hR
    have hi' : 1 ≤ i := by omega
    rw [E_coeff _ _ hi']
    exact F_positive _ _ hi' (by omega)
  · intro i hi hn
    by_cases h0 : i=0
    · subst i; change (E t).getD 0 0 ≤ (E t).getD 1 0; rw [E_zero, E_one]; exact Nat.le_refl _
    · rw [E_coeff _ _ (by omega), E_coeff _ _ (by omega)]
      exact hleft _ (by omega) (by omega)
  · intro i hi hn
    rw [E_coeff _ _ (by omega), E_coeff _ _ (by omega)]
    exact hright _ (by omega) hn
  · intro i hi hR
    rw [E_coeff _ _ (by omega), E_coeff _ _ (by omega), E_coeff _ _ (by omega)]
    exact hlc _ (by omega) (by omega)

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 10000
theorem small_0 : Unimodal (fun i => (E 0).getD i 0) (2^0) :=
  packed_sound 0 0 (by decide) (by rfl)
theorem small_1 : Unimodal (fun i => (E 1).getD i 0) (2^1) :=
  packed_sound 1 0 (by decide) (by rfl)
theorem small_2 : Unimodal (fun i => (E 2).getD i 0) (2^2) :=
  packed_sound 2 2 (by decide) (by rfl)
theorem small_3 : Unimodal (fun i => (E 3).getD i 0) (2^3) :=
  packed_sound 3 5 (by decide) (by rfl)
theorem small_4 : Unimodal (fun i => (E 4).getD i 0) (2^4) :=
  packed_sound 4 9 (by decide) (by rfl)
theorem small_5 : Unimodal (fun i => (E 5).getD i 0) (2^5) :=
  packed_sound 5 19 (by decide) (by rfl)
theorem small_6 : Unimodal (fun i => (E 6).getD i 0) (2^6) :=
  packed_sound 6 37 (by decide) (by rfl)
theorem small_7 : Unimodal (fun i => (E 7).getD i 0) (2^7) :=
  packed_sound 7 74 (by decide) (by rfl)
theorem small_8 : Unimodal (fun i => (E 8).getD i 0) (2^8) :=
  packed_sound 8 147 (by decide) (by rfl)
theorem small_9 : Unimodal (fun i => (E 9).getD i 0) (2^9) :=
  packed_sound 9 294 (by decide) (by rfl)

theorem finite_to_nine (t : Nat) (ht : t ≤ 9) :
    Unimodal (fun i => (E t).getD i 0) (2^t) := by
  have hc : t = 0 ∨ t = 1 ∨ t = 2 ∨ t = 3 ∨ t = 4 ∨ t = 5 ∨ t = 6 ∨ t = 7 ∨ t = 8 ∨ t = 9 := by omega
  rcases hc with h|h|h|h|h|h|h|h|h|h <;> subst t
  · exact small_0
  · exact small_1
  · exact small_2
  · exact small_3
  · exact small_4
  · exact small_5
  · exact small_6
  · exact small_7
  · exact small_8
  · exact small_9

#print axioms a99_bridge
#print axioms finite_to_nine
end Euclid86
