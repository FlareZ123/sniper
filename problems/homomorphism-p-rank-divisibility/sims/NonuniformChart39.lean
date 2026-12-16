import Std
set_option warningAsError true
namespace Chart39

def low (p : Int) (es : List Nat) : Int :=
  (es.map (fun x => 1 + p^x)).prod
def high (p : Int) (es : List Nat) : Int :=
  (es.map (fun x => 1 + p^(x+1))).prod
def count (p : Int) (es : List Nat) : Int :=
  1 + p^2*(p-1)*low p es + (p^2-1)*high p es
def coeff (p : Int) (es : List Nat) : Int :=
  p*(p-1)*low p es + (p^2-1)*high p es

theorem update (p : Int) (es : List Nat) (x : Nat) :
    count p (es ++ [x]) = count p es + p^(x+1)*coeff p es := by
  simp [count, low, high, coeff, List.map_append, List.prod_append, Int.pow_succ]
  grind


theorem high_cong (p : Int) (es : List Nat) :
    ∃ t : Int, high p es = 1 + p*t := by
  induction es with
  | nil => exact ⟨0, by simp [high]⟩
  | cons x es ih =>
    obtain ⟨t, ht⟩ := ih
    refine ⟨t + p^x + p^x*p*t, ?_⟩
    simp [high, List.map_cons, List.prod_cons] at ht ⊢
    rw [ht, Int.pow_succ]
    grind

theorem coeff_cong (p : Int) (es : List Nat) :
    ∃ t : Int, coeff p es = -1 + p*t := by
  obtain ⟨t, ht⟩ := high_cong p es
  refine ⟨(p-1)*low p es + p + (p^2-1)*t, ?_⟩
  unfold coeff
  rw [ht]
  grind

theorem count_nil (p : Int) : count p [] = p^3 := by
  simp [count, low, high]
  grind

theorem first_at_three (p : Int) : count p [2] = p^4*(2*p-1) := by
  simp [count, low, high]
  grind


theorem tail_cong (p : Int) (pre tail : List Nat) (k : Nat)
    (h : ∀ x ∈ tail, k ≤ x+1) :
    ∃ t : Int, count p (pre ++ tail) = count p pre + p^k*t := by
  induction tail generalizing pre with
  | nil => exact ⟨0, by simp⟩
  | cons x xs ih =>
    have hx : k ≤ x+1 := h x (by simp)
    have hxs : ∀ y ∈ xs, k ≤ y+1 := by
      intro y hy
      exact h y (by simp [hy])
    obtain ⟨t, ht⟩ := ih (pre ++ [x]) hxs
    have hexp : x+1 = k + (x+1-k) := by omega
    have hpow : p^(x+1) = p^k*p^(x+1-k) := by
      rw [← Int.pow_add]
      exact congrArg (fun e : Nat => p^e) hexp
    refine ⟨p^(x+1-k)*coeff p pre + t, ?_⟩
    have heq : pre ++ x :: xs = (pre ++ [x]) ++ xs := by simp
    rw [heq, ht, update, hpow]
    grind

theorem exact_of_residue (p u z : Int) (k : Nat) (hp : p ≠ 0)
    (hu : ¬ p ∣ u) :
    (p^k ∣ p^k*(u+p*z)) ∧ ¬ p^(k+1) ∣ p^k*(u+p*z) := by
  constructor
  · exact Int.dvd_mul_right _ _
  · intro hb
    rw [Int.pow_succ] at hb
    have hd : p ∣ u+p*z := (Int.mul_dvd_mul_iff_left (Int.pow_ne_zero hp)).mp hb
    have hs := Int.dvd_sub hd (Int.dvd_mul_right p z)
    apply hu
    simpa using hs

theorem extend_residue (p u z : Int) (k : Nat) (pre tail : List Nat)
    (hp : p ≠ 0) (hu : ¬ p ∣ u)
    (hprefix : count p pre = p^k*(u+p*z))
    (htail : ∀ x ∈ tail, k+1 ≤ x+1) :
    (p^k ∣ count p (pre ++ tail)) ∧ ¬ p^(k+1) ∣ count p (pre ++ tail) := by
  obtain ⟨t, ht⟩ := tail_cong p pre tail (k+1) htail
  have he : count p (pre ++ tail) = p^k*(u+p*(z+t)) := by
    rw [ht, hprefix, Int.pow_succ]
    grind
  rw [he]
  exact exact_of_residue p u (z+t) k hp hu

theorem small_nondiv (p : Int) (hp : 3 ≤ p) :
    (¬ p ∣ 1) ∧ (¬ p ∣ -1) ∧ (¬ p ∣ -2) := by
  constructor
  · intro hd
    have h := Int.le_of_dvd (by decide : (0 : Int) < 1) hd
    omega
  constructor
  · intro hd
    have hd' : p ∣ 1 := Int.dvd_neg.mp hd
    have h := Int.le_of_dvd (by decide : (0 : Int) < 1) hd'
    omega
  · intro hd
    have hd' : p ∣ 2 := Int.dvd_neg.mp hd
    have h := Int.le_of_dvd (by decide : (0 : Int) < 2) hd'
    omega

def exactPower (p : Int) (k : Nat) (v : Int) : Prop :=
  (p^k ∣ v) ∧ ¬ p^(k+1) ∣ v

def expected (es : List Nat) : Nat :=
  match es with
  | [] => 3
  | 0 :: _ => 1
  | 1 :: _ => 2
  | 2 :: _ => 4
  | _ :: _ => 3

theorem strict_schedule (p : Int) (hp : 3 ≤ p) (es : List Nat)
    (hs : es.Pairwise (· < ·)) :
    exactPower p (expected es) (count p es) := by
  have hp0 : p ≠ 0 := by omega
  obtain ⟨hpos, hneg, htwo⟩ := small_nondiv p hp
  cases es with
  | nil =>
    simp only [expected, exactPower, count_nil]
    have h := exact_of_residue p 1 0 3 hp0 hpos
    simpa using h
  | cons x xs =>
    obtain ⟨hx, hxs⟩ := List.pairwise_cons.mp hs
    by_cases h0 : x = 0
    · subst x
      obtain ⟨t, ht⟩ := coeff_cong p []
      have hf : count p [0] = p^1*(-1+p*(p+t)) := by
        have h := update p [] 0
        simp only [List.nil_append, count_nil, ht] at h
        rw [h]
        grind
      have hh : ∀ y ∈ xs, 1+1 ≤ y+1 := by
        intro y hy; have := hx y hy; omega
      exact extend_residue p (-1) (p+t) 1 [0] xs hp0 hneg hf hh
    by_cases h1 : x = 1
    · subst x
      obtain ⟨t, ht⟩ := coeff_cong p []
      have hf : count p [1] = p^2*(-1+p*(1+t)) := by
        have h := update p [] 1
        simp only [List.nil_append, count_nil, ht] at h
        rw [h]
        grind
      have hh : ∀ y ∈ xs, 2+1 ≤ y+1 := by
        intro y hy; have := hx y hy; omega
      exact extend_residue p (-1) (1+t) 2 [1] xs hp0 hneg hf hh
    by_cases h2 : x = 2
    · subst x
      have hf : count p [2] = p^4*(-1+p*2) := by
        rw [first_at_three]
        grind
      cases xs with
      | nil =>
        exact extend_residue p (-1) 2 4 [2] [] hp0 hneg hf (by simp)
      | cons y ys =>
        have hy : 2 < y := hx y (by simp)
        by_cases h3 : y = 3
        · subst y
          obtain ⟨t, ht⟩ := coeff_cong p [2]
          have hf2 : count p [2,3] = p^4*(-2+p*(2+t)) := by
            have he := update p [2] 3
            change count p [2,3] = count p [2] + p^4*coeff p [2] at he
            rw [he, hf, ht]
            grind
          have hh : ∀ z ∈ ys, 4+1 ≤ z+1 := by
            intro z hz
            have := (List.pairwise_cons.mp hxs).1 z hz
            omega
          exact extend_residue p (-2) (2+t) 4 [2,3] ys hp0 htwo hf2 hh
        · have hh : ∀ z ∈ y::ys, 4+1 ≤ z+1 := by
            intro z hz
            rcases List.mem_cons.mp hz with he|hz
            · omega
            · have := (List.pairwise_cons.mp hxs).1 z hz
              omega
          exact extend_residue p (-1) 2 4 [2] (y::ys) hp0 hneg hf hh
    · have hge : 3 ≤ x := by omega
      have he : expected (x::xs) = 3 := by
        cases x with
        | zero => omega
        | succ x => cases x with
          | zero => omega
          | succ x => cases x with
            | zero => omega
            | succ x => rfl
      rw [he]
      have hh : ∀ y ∈ x::xs, 3+1 ≤ y+1 := by
        intro y hy
        rcases List.mem_cons.mp hy with hy|hy
        · omega
        · have := hx y hy; omega
      have hf : count p [] = p^3*(1+p*0) := by simp [count_nil]
      exact extend_residue p 1 0 3 [] (x::xs) hp0 hpos hf hh


theorem repeat_cong (p : Int) (pre : List Nat) (x l : Nat) :
    ∃ t : Int, count p (pre ++ List.replicate l x) =
      count p pre - (l : Int)*p^(x+1) + p^(x+2)*t := by
  induction l with
  | zero => exact ⟨0, by simp⟩
  | succ l ih =>
    obtain ⟨t, ht⟩ := ih
    obtain ⟨z, hz⟩ := coeff_cong p (pre ++ List.replicate l x)
    refine ⟨t+z, ?_⟩
    have he : pre ++ List.replicate (l+1) x =
      (pre ++ List.replicate l x) ++ [x] := by
      have hr : ∀ l : Nat, List.replicate (l+1) x = List.replicate l x ++ [x] := by
        intro l
        induction l with
        | zero => rfl
        | succ l ih =>
          simp only [List.replicate_succ, List.cons_append]
          exact congrArg (List.cons x) ih
      rw [hr, List.append_assoc]
    rw [he, update, ht, hz, show x+2=x+1+1 by omega, Int.pow_succ]
    push_cast
    grind

theorem repeat_digit (p u : Int) (pre : List Nat) (x l : Nat)
    (h : count p pre = p^(x+1)*u)
    (hc : p ∣ u-(l : Int)) :
    p^(x+2) ∣ count p (pre ++ List.replicate l x) := by
  obtain ⟨z, hz⟩ := hc
  obtain ⟨t, ht⟩ := repeat_cong p pre x l
  refine ⟨z+t, ?_⟩
  rw [ht, h, show x+2=x+1+1 by omega, Int.pow_succ]
  grind

#print axioms update
#print axioms high_cong
#print axioms coeff_cong
#print axioms count_nil
#print axioms first_at_three
#print axioms tail_cong
#print axioms exact_of_residue
#print axioms extend_residue
#print axioms small_nondiv
#print axioms strict_schedule
#print axioms repeat_cong
#print axioms repeat_digit

end Chart39
