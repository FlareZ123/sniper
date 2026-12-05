import Std

/-! A signed integer packing lemma for finite polynomial dot products.
The coefficient index is arbitrary, so no finite test or native_decide is used. -/
namespace DesaiPacking

abbrev Term := Nat × Int
abbrev Poly := List Term

def eval (b : Int) (p : Poly) : Int := (p.map fun t => t.2 * b^t.1).sum
def norm (p : Poly) : Int := (p.map fun t => (t.2.natAbs : Int)).sum
def coeff (p : Poly) (m : Nat) : Int := (p.map fun t => if t.1 = m then t.2 else 0).sum
def low (b : Int) (p : Poly) (m : Nat) : Int := (p.map fun t => if t.1 < m then t.2 * b^t.1 else 0).sum
def high (b : Int) (p : Poly) (m : Nat) : Int := (p.map fun t => if m < t.1 then t.2 * b^(t.1 - (m+1)) else 0).sum

theorem norm_nonneg (p : Poly) : 0 ≤ norm p := by
  induction p with
  | nil => simp [norm]
  | cons t p ih => simp only [norm, List.map_cons, List.sum_cons] at *; omega

theorem abs_lower (c : Int) : -(c.natAbs : Int) ≤ c := by
  have h := Int.le_natAbs (a := -c)
  rw [Int.natAbs_neg] at h
  omega

theorem coeff_bound (p : Poly) (m : Nat) : -norm p ≤ coeff p m ∧ coeff p m ≤ norm p := by
  induction p with
  | nil => simp [norm, coeff]
  | cons t p ih =>
    have hp := norm_nonneg p
    have hl := abs_lower t.2
    have hu := Int.le_natAbs (a := t.2)
    simp only [norm, coeff, List.map_cons, List.sum_cons] at *
    split <;> omega

theorem eval_split (b : Int) (p : Poly) (m : Nat) :
    eval b p = low b p m + b^m * coeff p m + b^(m+1) * high b p m := by
  induction p with
  | nil => simp [eval, low, coeff, high]
  | cons t p ih =>
    simp only [eval, low, coeff, high, List.map_cons, List.sum_cons] at *
    by_cases hlt : t.1 < m
    · have hne : t.1 ≠ m := by omega
      have hng : ¬m < t.1 := by omega
      simp only [ite_eq_left hlt, ite_eq_right hne, ite_eq_right hng, Int.zero_add]
      omega
    · by_cases heq : t.1 = m
      · have hng : ¬m < t.1 := by omega
        simp only [ite_eq_right hlt, ite_eq_left heq, ite_eq_right hng, Int.zero_add, Int.mul_add]
        rw [heq, Int.mul_comm t.2 (b^m)]
        omega
      · have hgt : m < t.1 := by omega
        simp only [ite_eq_right hlt, ite_eq_right heq, ite_eq_left hgt, Int.zero_add, Int.mul_add]
        have hp : t.1 = m+1+(t.1-(m+1)) := by omega
        have hterm : t.2 * b^t.1 = b^(m+1) * (t.2 * b^(t.1-(m+1))) := by
          calc
            t.2 * b^t.1 = t.2 * b^(m+1+(t.1-(m+1))) := congrArg (fun e : Nat => t.2 * b^e) hp
            _ = b^(m+1) * (t.2 * b^(t.1-(m+1))) := by
              rw [Int.pow_add]; simp [Int.mul_left_comm]
        rw [hterm]
        omega

theorem pow_mono (b : Int) (hb : 1 ≤ b) {i j : Nat} (h : i ≤ j) : b^i ≤ b^j := by
  have hb' : (0 : Int) ≤ b := by omega
  have hbn : 0 < b.toNat := by omega
  have hcast := Int.toNat_of_nonneg hb'
  have hpow := Nat.pow_le_pow_right hbn h
  have hc : (↑(b.toNat^i) : Int) ≤ ↑(b.toNat^j) := Int.ofNat_le.mpr hpow
  simpa only [Int.natCast_pow, hcast] using hc

theorem low_bound (b : Int) (hb : 1 ≤ b) (p : Poly) (m : Nat) :
    -(norm p * b^(m-1)) ≤ low b p m ∧ low b p m ≤ norm p * b^(m-1) := by
  induction p with
  | nil => simp [norm, low]
  | cons t p ih =>
    have hn := norm_nonneg p
    have hp : 0 ≤ b^(m-1) := Int.pow_nonneg (by omega)
    simp only [norm, low, List.map_cons, List.sum_cons] at *
    rw [Int.add_mul]
    by_cases hlt : t.1 < m
    · have htp : 0 ≤ b^t.1 := Int.pow_nonneg (by omega)
      have hmono : b^t.1 ≤ b^(m-1) := pow_mono b hb (by omega)
      have hl := Int.mul_le_mul_of_nonneg_right (abs_lower t.2) htp
      have hu := Int.mul_le_mul_of_nonneg_right (Int.le_natAbs (a:=t.2)) htp
      have hm := Int.mul_le_mul_of_nonneg_left hmono (show 0 ≤ (t.2.natAbs : Int) by omega)
      simp only [Int.neg_mul] at hl
      simp only [ite_eq_left hlt]
      omega
    · simp only [ite_eq_right hlt, Int.zero_add]
      have h := Int.mul_nonneg (show 0 ≤ (t.2.natAbs : Int) by omega) hp
      omega

theorem low_zero (b : Int) (p : Poly) : low b p 0 = 0 := by
  induction p with
  | nil => simp [low]
  | cons t p ih => simp [low] at *; exact ih

def digit (b K z : Int) (m : Nat) : Int :=
  (((z + (if m=0 then 0 else K*b^(m-1))) / b^m + K) % b) - K

/-- The signed central digit of any list of terms, even with repeated exponents. -/
theorem digit_correct (p : Poly) (m : Nat) (K b : Int) (hK : norm p ≤ K)
    (hb : 2*K < b) : digit b K (eval b p) m = coeff p m := by
  have hn := norm_nonneg p
  have hK0 : 0 ≤ K := by omega
  have hb1 : 1 ≤ b := by omega
  have hbp : 0 < b^m := Int.pow_pos (by omega)
  have hb0 : b ≠ 0 := by omega
  have hc := coeff_bound p m
  have hlo := low_bound b hb1 p m
  have hs := eval_split b p m
  have hp := Int.pow_nonneg (m := m-1) (show 0 ≤ b by omega)
  have hnm := Int.mul_le_mul_of_nonneg_right hK hp
  let shift := if m=0 then 0 else K*b^(m-1)
  have hsmall : 0 ≤ low b p m + shift ∧ low b p m + shift < b^m := by
    by_cases hm : m=0
    · subst m
      simp [shift, low_zero]
    · have he : m = (m-1)+1 := by omega
      have hpp : 0 < b^(m-1) := Int.pow_pos (by omega)
      have hh := Int.mul_lt_mul_of_pos_right hb hpp
      rw [Int.mul_assoc] at hh
      have hh' : b^m = b*b^(m-1) := by
        calc
          b^m = b^((m-1)+1) := congrArg (fun e : Nat => b^e) he
          _ = b*b^(m-1) := by rw [Int.pow_add, Int.pow_one, Int.mul_comm]
      simp only [shift, ite_eq_right hm]
      rw [hh']
      omega
  have hdiv : (low b p m + shift) / b^m = 0 := by
    have h1 := Int.le_ediv_of_mul_le hbp (by simpa using hsmall.1 : 0 * b^m ≤ low b p m + shift)
    have h2 := (Int.ediv_lt_iff_lt_mul hbp).2 (by simpa using hsmall.2 : low b p m + shift < 1 * b^m)
    omega
  have hz : eval b p + shift = (low b p m + shift) + b^m * (coeff p m + b * high b p m) := by
    rw [hs, Int.pow_add, Int.pow_one, Int.mul_add, Int.mul_assoc]
    omega
  unfold digit
  change (( (eval b p + shift) / b^m + K) % b) - K = coeff p m
  rw [hz, Int.add_mul_ediv_left _ _ (by omega), hdiv]
  have hrew : 0 + (coeff p m + b * high b p m) + K = (coeff p m + K) + b * high b p m := by omega
  rw [hrew, Int.add_mul_emod_self_left, Int.emod_eq_of_lt (by omega : 0 ≤ coeff p m + K) (by omega : coeff p m + K < b)]
  omega

def shiftTerm (t : Term) (q : Poly) : Poly := q.map fun u => (t.1 + u.1, t.2*u.2)
def mul (p q : Poly) : Poly := p.flatMap fun t => shiftTerm t q

theorem eval_append (b : Int) (p q : Poly) : eval b (p++q) = eval b p + eval b q := by
  simp [eval]

theorem norm_append (p q : Poly) : norm (p++q) = norm p + norm q := by
  simp [norm]

theorem coeff_append (p q : Poly) (m : Nat) : coeff (p++q) m = coeff p m + coeff q m := by
  simp [coeff]

theorem eval_shift (b : Int) (t : Term) (q : Poly) :
    eval b (shiftTerm t q) = t.2*b^t.1*eval b q := by
  induction q with
  | nil => simp [eval, shiftTerm]
  | cons u q ih =>
    simp only [shiftTerm, List.map_cons, eval, List.sum_cons] at *
    -- fold the unchanged tail, then factor the monomial.
    rw [ih, Int.pow_add, Int.mul_add]
    have he : t.2*u.2*(b^t.1*b^u.1)=t.2*b^t.1*(u.2*b^u.1) := by
      simp [Int.mul_assoc, Int.mul_left_comm]
    rw [he]

theorem eval_mul (b : Int) (p q : Poly) : eval b (mul p q) = eval b p * eval b q := by
  induction p with
  | nil => simp [mul, eval]
  | cons t p ih =>
    simp only [mul, List.flatMap_cons] at *
    rw [eval_append, eval_shift, ih]
    simp [eval, Int.add_mul, Int.mul_assoc]

theorem norm_shift (t : Term) (q : Poly) : norm (shiftTerm t q) = (t.2.natAbs : Int)*norm q := by
  induction q with
  | nil => simp [norm, shiftTerm]
  | cons u q ih =>
    simp only [shiftTerm, List.map_cons, norm, List.sum_cons, Int.natAbs_mul, Int.natCast_mul] at *
    rw [ih, Int.mul_add]

theorem norm_mul (p q : Poly) : norm (mul p q) = norm p * norm q := by
  induction p with
  | nil => simp [mul, norm]
  | cons t p ih =>
    simp only [mul, List.flatMap_cons] at *
    rw [norm_append, norm_shift, ih]
    simp [norm, Int.add_mul]

def revWeights (M : Nat) (w : Nat → Int) : Poly := (List.range (M+1)).map fun i => (M-i,w i)

theorem range_delta (n e : Nat) (f : Nat → Int) :
    ((List.range n).map fun i => if i=e then f i else 0).sum = if e<n then f e else 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.range_succ, List.map_append, List.sum_append, ih]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, Int.add_zero]
    by_cases h : n=e
    · subst n; simp
    · have hiff : e < n+1 ↔ e < n := by omega
      simp only [ite_eq_right h, hiff, Int.add_zero]

theorem coeff_shift_rev (t : Term) (M : Nat) (w : Nat → Int) (ht : t.1 ≤ M) :
    coeff (shiftTerm t (revWeights M w)) M = t.2 * w t.1 := by
  unfold coeff shiftTerm revWeights
  simp only [List.map_map]
  change ((List.range (M+1)).map (fun i => if t.1+(M-i)=M then t.2*w i else 0)).sum = _
  have he : (List.range (M+1)).map (fun i => if t.1+(M-i)=M then t.2*w i else 0) =
      (List.range (M+1)).map (fun i => if i=t.1 then t.2*w i else 0) := by
    apply List.map_congr_left
    intro i hi
    have hi' := List.mem_range.mp hi
    have hiff : t.1+(M-i)=M ↔ i=t.1 := by omega
    simp only [hiff]
  rw [he, range_delta]
  simp [show t.1 < M+1 by omega]

def dot (p : Poly) (w : Nat → Int) : Int := (p.map fun t => t.2*w t.1).sum

theorem coeff_mul_rev (p : Poly) (M : Nat) (w : Nat → Int) (hp : ∀ t ∈ p, t.1≤M) :
    coeff (mul p (revWeights M w)) M = dot p w := by
  induction p with
  | nil => simp [mul, coeff, dot]
  | cons t p ih =>
    have ht := hp t (by simp)
    have hp' : ∀ u ∈ p, u.1≤M := fun u hu => hp u (by simp [hu])
    simp only [mul, List.flatMap_cons] at *
    rw [coeff_append, coeff_shift_rev t M w ht, ih hp']
    simp [dot]

/-- Universal signed packing of a polynomial/weight scalar product. -/
theorem packed_dot (p : Poly) (M : Nat) (w : Nat → Int) (K b : Int)
    (hp : ∀ t ∈ p, t.1≤M) (hK : norm p * norm (revWeights M w) ≤ K) (hb : 2*K<b) :
    digit b K (eval b p * eval b (revWeights M w)) M = dot p w := by
  rw [← eval_mul, digit_correct _ _ K b (by rw [norm_mul]; exact hK) hb,
      coeff_mul_rev p M w hp]

#print axioms digit_correct
#print axioms packed_dot
end DesaiPacking

namespace DesaiAlgebra

structure Mono where
  u : Nat
  v : Nat
  c : Int
abbrev Poly := List Mono

def eval (h p : Int) (q : Poly) : Int := (q.map fun t => t.c*h^t.u*p^t.v).sum
def norm (q : Poly) : Int := (q.map fun t => (t.c.natAbs : Int)).sum
def bound (q : Poly) (B : Nat) : Prop := ∀ t ∈ q, t.u+2*t.v ≤ B

def shift (i j : Nat) (s : Int) (q : Poly) : Poly := q.map fun t => ⟨i+t.u,j+t.v,s*t.c⟩
def mul (q r : Poly) : Poly := q.flatMap fun t => shift t.u t.v t.c r

theorem eval_append (h p : Int) (q r : Poly) : eval h p (q++r) = eval h p q+eval h p r := by simp [eval]
theorem norm_append (q r : Poly) : norm (q++r) = norm q+norm r := by simp [norm]
theorem norm_nonneg (q : Poly) : 0 ≤ norm q := by
  induction q with
  | nil => simp [norm]
  | cons t q ih => simp only [norm,List.map_cons,List.sum_cons] at *; omega

theorem eval_shift (h p : Int) (i j : Nat) (s : Int) (q : Poly) :
    eval h p (shift i j s q) = s*h^i*p^j*eval h p q := by
  induction q with
  | nil => simp [eval,shift]
  | cons t q ih =>
    simp only [eval,shift,List.map_cons,List.sum_cons] at *
    rw [ih,Int.pow_add,Int.pow_add,Int.mul_add]
    have he : s*t.c*(h^i*h^t.u)*(p^j*p^t.v)=s*h^i*p^j*(t.c*h^t.u*p^t.v) := by
      simp [Int.mul_assoc,Int.mul_left_comm]
    rw [he]

theorem norm_shift (i j : Nat) (s : Int) (q : Poly) :
    norm (shift i j s q) = (s.natAbs : Int)*norm q := by
  induction q with
  | nil => simp [norm,shift]
  | cons t q ih =>
    simp only [norm,shift,List.map_cons,List.sum_cons,Int.natAbs_mul,Int.natCast_mul] at *
    rw [ih,Int.mul_add]

theorem eval_mul (h p : Int) (q r : Poly) : eval h p (mul q r) = eval h p q*eval h p r := by
  induction q with
  | nil => simp [mul,eval]
  | cons t q ih =>
    simp only [mul,List.flatMap_cons] at *
    rw [eval_append,eval_shift,ih]
    simp [eval,Int.add_mul,Int.mul_assoc]

theorem norm_mul (q r : Poly) : norm (mul q r) = norm q*norm r := by
  induction q with
  | nil => simp [mul,norm]
  | cons t q ih =>
    simp only [mul,List.flatMap_cons] at *
    rw [norm_append,norm_shift,ih]
    simp [norm,Int.add_mul]

theorem bound_weaken (q : Poly) {A B : Nat} (hq : bound q A) (hAB : A≤B) : bound q B := by
  intro t ht; exact Nat.le_trans (hq t ht) hAB

theorem bound_append (q r : Poly) (B : Nat) (hq : bound q B) (hr : bound r B) : bound (q++r) B := by
  intro t ht
  cases List.mem_append.mp ht with
  | inl h => exact hq t h
  | inr h => exact hr t h

theorem bound_shift (i j : Nat) (s : Int) (q : Poly) (B : Nat) (hq : bound q B) : bound (shift i j s q) (B+i+2*j) := by
  intro t ht
  obtain ⟨u,hu,he⟩ := List.mem_map.mp ht
  have hw := hq u hu
  subst t
  change i+u.u+2*(j+u.v) ≤ B+i+2*j
  omega

theorem bound_mul (q r : Poly) (A B : Nat) (hq : bound q A) (hr : bound r B) : bound (mul q r) (A+B) := by
  intro t ht
  obtain ⟨u,hu,hs⟩ := List.mem_flatMap.mp ht
  have h1 := hq u hu
  have h2 := bound_shift u.u u.v u.c r B hr t hs
  omega

-- The two recurrences are exactly S_n(h,p) and its unit h-shift difference.
def S : Nat → Poly
  | 0 => [⟨0,0,2⟩]
  | 1 => [⟨1,0,1⟩]
  | n+2 => shift 1 0 1 (S (n+1)) ++ shift 0 1 (-1) (S n)

def D : Nat → Poly
  | 0 => []
  | 1 => [⟨0,0,1⟩]
  | n+2 => shift 1 0 1 (D (n+1)) ++ D (n+1) ++ S (n+1) ++ shift 0 1 (-1) (D n)

def powerSum (h p : Int) : Nat → Int
  | 0 => 2
  | 1 => h
  | n+2 => h*powerSum h p (n+1)-p*powerSum h p n

theorem S_eval (h p : Int) (n : Nat) : eval h p (S n) = powerSum h p n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    cases n with
    | zero => simp [S,eval,powerSum]
    | succ n =>
      cases n with
      | zero => simp [S,eval,powerSum,Int.pow_one]
      | succ n =>
        simp only [S,powerSum,eval_append,eval_shift,Int.pow_zero,Int.pow_one,Int.one_mul,Int.mul_one,Int.neg_mul]
        rw [ih (n+1) (by omega),ih n (by omega)]
        omega

theorem D_eval (h p : Int) (n : Nat) : eval h p (D n) = powerSum (h+1) p n - powerSum h p n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    cases n with
    | zero => simp [D,eval,powerSum]
    | succ n =>
      cases n with
      | zero => simp [D,eval,powerSum]; omega
      | succ n =>
        simp only [D,powerSum,eval_append,eval_shift,Int.pow_zero,Int.pow_one,Int.one_mul,Int.mul_one,Int.neg_mul]
        rw [ih (n+1) (by omega), ih n (by omega), S_eval]
        simp only [Int.mul_sub,Int.add_mul]
        omega

theorem S_bound (n : Nat) : bound (S n) n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    cases n with
    | zero => simp [S,bound]
    | succ n =>
      cases n with
      | zero => simp [S,bound]
      | succ n =>
        rw [S]
        apply bound_append
        · apply bound_weaken _ (bound_shift 1 0 1 _ _ (ih (n+1) (by omega))); omega
        · apply bound_weaken _ (bound_shift 0 1 (-1) _ _ (ih n (by omega))); omega

theorem D_bound (n : Nat) : bound (D n) (n-1) := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    cases n with
    | zero => simp [D,bound]
    | succ n =>
      cases n with
      | zero => simp [D,bound]
      | succ n =>
        rw [D]
        apply bound_append
        · apply bound_append
          · apply bound_append
            · apply bound_weaken _ (bound_shift 1 0 1 _ _ (ih (n+1) (by omega))); omega
            · apply bound_weaken _ (ih (n+1) (by omega)); omega
          · apply bound_weaken _ (S_bound (n+1)); omega
        · cases n with
          | zero => simp [D,shift,bound]
          | succ n =>
            apply bound_weaken _ (bound_shift 0 1 (-1) _ _ (ih (n+1) (by omega))); omega

theorem S_norm (n : Nat) : norm (S n) ≤ (2:Int)^(n+1) := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    cases n with
    | zero => decide
    | succ n =>
      cases n with
      | zero => decide
      | succ n =>
        simp only [S,norm_append,norm_shift,Int.natAbs_one,Int.natAbs_neg,Int.natCast_one,Int.one_mul]
        have h1 := ih (n+1) (by omega)
        have h2 := ih n (by omega)
        have hp : 0 ≤ (2:Int)^(n+1) := Int.pow_nonneg (by decide)
        -- Rewrite only successive powers, keeping the shared positive base power.
        rw [show n.succ.succ+1=(n+1)+2 by omega,Int.pow_add]
        rw [Int.pow_succ] at h1
        rw [show (2:Int)^2=4 by decide]
        omega

theorem D_norm (n : Nat) : norm (D n) ≤ (4:Int)^n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    cases n with
    | zero => decide
    | succ n =>
      cases n with
      | zero => decide
      | succ n =>
        simp only [D,norm_append,norm_shift,Int.natAbs_one,Int.natAbs_neg,Int.natCast_one,Int.one_mul]
        have h1 := ih (n+1) (by omega)
        have h2 := ih n (by omega)
        have hs := S_norm (n+1)
        have hp : 0 ≤ (4:Int)^n := Int.pow_nonneg (by decide)
        have hpow : (2:Int)^(n+1+1) ≤ (4:Int)^(n+1) := by
          -- 2^(n+2) <= 2^(2n+2) = 4^(n+1)
          have h := DesaiPacking.pow_mono 2 (by decide) (i:=n+1+1) (j:=2*(n+1)) (by omega)
          rw [Int.pow_mul] at h
          simpa only [show (2:Int)^2=4 by decide] using h
        rw [Int.pow_succ (4:Int) n] at h1 hpow
        rw [show n+1+1=n+2 by omega, Int.pow_add]
        rw [show (4:Int)^2=16 by decide]
        omega

def productPoly : List Nat → Poly
  | [] => [⟨0,0,1⟩]
  | n::ns => mul (D n) (productPoly ns)

def productVal (h p : Int) (parts : List Nat) : Int :=
  (parts.map fun n => powerSum (h+1) p n-powerSum h p n).prod

theorem product_eval (h p : Int) (parts : List Nat) : eval h p (productPoly parts) = productVal h p parts := by
  induction parts with
  | nil => simp [productPoly,productVal,eval]
  | cons n ns ih => simp [productPoly,eval_mul,D_eval,ih,productVal] at *

theorem length_le_sum (parts : List Nat) (hparts : ∀ n∈parts, 0<n) : parts.length ≤ parts.sum := by
  induction parts with
  | nil => simp
  | cons n ns ih =>
    have hn := hparts n (by simp)
    have hs : ∀ m∈ns, 0<m := fun m hm => hparts m (by simp [hm])
    have ht := ih hs
    simp only [List.length_cons,List.sum_cons]
    omega

theorem product_bound (parts : List Nat) (hparts : ∀ n∈parts, 0<n) : bound (productPoly parts) (parts.sum-parts.length) := by
  induction parts with
  | nil => simp [productPoly,bound]
  | cons n ns ih =>
    have hn := hparts n (by simp)
    have hs : ∀ m∈ns, 0<m := fun m hm => hparts m (by simp [hm])
    have hlen := length_le_sum ns hs
    have hb := bound_mul _ _ (n-1) (ns.sum-ns.length) (D_bound n) (ih hs)
    simp only [productPoly,List.sum_cons,List.length_cons]
    apply bound_weaken _ hb
    omega

theorem product_norm (parts : List Nat) : norm (productPoly parts) ≤ (4:Int)^parts.sum := by
  induction parts with
  | nil => decide
  | cons n ns ih =>
    simp only [productPoly,norm_mul,List.sum_cons,Int.pow_add]
    exact Int.mul_le_mul (D_norm n) ih (norm_nonneg _) (Int.pow_nonneg (by decide))

def encode (H : Nat) (q : Poly) : DesaiPacking.Poly := q.map fun t => (t.u+H*t.v,t.c)

theorem encode_eval (b : Int) (H : Nat) (q : Poly) :
    DesaiPacking.eval b (encode H q) = eval b (b^H) q := by
  induction q with
  | nil => simp [DesaiPacking.eval,encode,eval]
  | cons t q ih =>
    simp only [DesaiPacking.eval,encode,eval,List.map_cons,List.sum_cons] at *
    rw [ih,Int.pow_add,Int.pow_mul,Int.mul_assoc]

theorem encode_norm (H : Nat) (q : Poly) : DesaiPacking.norm (encode H q) = norm q := by
  simp [DesaiPacking.norm,encode,norm,List.map_map,Function.comp_def]

theorem encode_bound (q : Poly) (B : Nat) (hq : bound q B) :
    ∀ t ∈ encode (B+1) q, t.1 ≤ B+(B+1)*(B/2) := by
  intro t ht
  obtain ⟨u,hu,he⟩ := List.mem_map.mp ht
  have hw := hq u hu
  have hv : u.v ≤ B/2 := by omega
  have hm := Nat.mul_le_mul_left (B+1) hv
  subst t
  change u.u+(B+1)*u.v ≤ B+(B+1)*(B/2)
  omega

def encodedWeight (H : Nat) (w : Nat → Nat → Int) (i : Nat) : Int := w (i%H) (i/H)

def functional (q : Poly) (w : Nat → Nat → Int) : Int := (q.map fun t => t.c*w t.u t.v).sum

theorem encode_dot (q : Poly) (B : Nat) (hq : bound q B) (w : Nat → Nat → Int) :
    DesaiPacking.dot (encode (B+1) q) (encodedWeight (B+1) w) = functional q w := by
  unfold DesaiPacking.dot encode encodedWeight functional
  rw [List.map_map]
  apply congrArg List.sum
  apply List.map_congr_left
  intro t ht
  have hw := hq t ht
  have hu : t.u<B+1 := by omega
  simp only [Function.comp_apply]
  rw [Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt hu,Nat.add_mul_div_left _ _ (by omega),Nat.div_eq_of_lt hu,Nat.zero_add]

-- Algorithm: the only weight enumeration is one univariate grid.
-- The base uses its norm, never expands the (potentially large) cycle polynomial.
def packedValue (parts : List Nat) (w : Nat → Nat → Int) : Int :=
  let B := parts.sum-parts.length
  let H := B+1
  let M := B+H*(B/2)
  let R := DesaiPacking.revWeights M (encodedWeight H w)
  let K := (4:Int)^parts.sum * DesaiPacking.norm R
  let b := 2*K+2
  DesaiPacking.digit b K (productVal b (b^H) parts * DesaiPacking.eval b R) M

theorem packedValue_correct (parts : List Nat) (hparts : ∀ n∈parts, 0<n) (w : Nat → Nat → Int) :
    packedValue parts w = functional (productPoly parts) w := by
  let B := parts.sum-parts.length
  let H := B+1
  let M := B+H*(B/2)
  let R := DesaiPacking.revWeights M (encodedWeight H w)
  let K := (4:Int)^parts.sum * DesaiPacking.norm R
  let b := 2*K+2
  change DesaiPacking.digit b K (productVal b (b^H) parts * DesaiPacking.eval b R) M = _
  have hb : 2*K < b := by dsimp [b]; omega
  have hK : DesaiPacking.norm (encode H (productPoly parts)) * DesaiPacking.norm R ≤ K := by
    rw [encode_norm]
    exact Int.mul_le_mul_of_nonneg_right (product_norm parts) (DesaiPacking.norm_nonneg R)
  have hbound := product_bound parts hparts
  have henc := encode_bound (productPoly parts) B hbound
  have h := DesaiPacking.packed_dot (encode H (productPoly parts)) M (encodedWeight H w) K b henc hK hb
  rw [encode_eval,product_eval,encode_dot _ B hbound w] at h
  exact h

#print axioms D_eval
#print axioms product_bound
#print axioms product_norm
#print axioms packedValue_correct
end DesaiAlgebra

namespace DesaiWeights

-- The Pascal recurrence is the usual binomial coefficient, including zeros for k>n.
def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1,k+1 => choose n k+choose n (k+1)

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

theorem fact_pos (n : Nat) : 0 < fact n := by
  induction n with
  | zero => decide
  | succ n ih => exact Nat.mul_pos (by omega) ih

theorem dvd_fact (n d : Nat) (hd : 0<d) (h : d≤n) : d ∣ fact n := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [fact]
    by_cases he : d=n+1
    · rw [he]; exact Nat.dvd_mul_right _ _
    · have h' : d≤n := by omega
      exact Nat.dvd_trans (ih h') (Nat.dvd_mul_left _ _)

def dval (a b v : Nat) : Nat := a+b-2*v

def valid (a b u v : Nat) : Prop := v≤a ∧ v≤b ∧ dval a b v≤u
instance (a b u v : Nat) : Decidable (valid a b u v) := by unfold valid; infer_instance

def numerator (a b u v : Nat) : Int :=
  let d := dval a b v
  (-1:Int)^(u-d) * (choose u d : Int) * (choose d (a-v) : Int)

def denom (a b u v : Nat) : Nat := u-dval a b v+1

def ratWeight (a b u v : Nat) : Rat :=
  if valid a b u v then Rat.divInt (numerator a b u v) (denom a b u v : Int) else 0

def intWeight (B a b u v : Nat) : Int :=
  if valid a b u v then numerator a b u v * (fact (B+1)/denom a b u v : Nat) else 0

/-- The integer weights clear exactly the source functional's denominators. -/
theorem weight_scale (B a b u v : Nat) (hu : u≤B) :
    Rat.divInt (intWeight B a b u v) (fact (B+1) : Int) = ratWeight a b u v := by
  unfold intWeight ratWeight
  by_cases hv : valid a b u v
  · simp only [ite_eq_left hv]
    let d := denom a b u v
    let F := fact (B+1)
    have hd : 0<d := by dsimp [d,denom]; omega
    have hdb : d≤B+1 := by dsimp [d,denom]; omega
    have hF := fact_pos (B+1)
    have hmul := Nat.div_mul_cancel (dvd_fact (B+1) d hd hdb)
    have hi : ((F/d : Nat) : Int)*(d:Int) = (F:Int) := by
      have hcast : ((F/d*d : Nat):Int) = (F:Int) := by rw [hmul]
      rw [Int.natCast_mul] at hcast
      exact hcast
    change Rat.divInt (numerator a b u v * ((F/d : Nat) : Int)) (F:Int) = Rat.divInt (numerator a b u v) (d:Int)
    apply (Rat.divInt_eq_divInt_iff (by dsimp [F]; omega) (by omega)).2
    rw [Int.mul_assoc,hi]
  · simp [hv]

def rationalFunctional (q : DesaiAlgebra.Poly) (a b : Nat) : Rat :=
  (q.map fun t => (t.c:Rat)*ratWeight a b t.u t.v).sum

theorem scaled_functional (q : DesaiAlgebra.Poly) (B a b : Nat) (hq : DesaiAlgebra.bound q B) :
    Rat.divInt (DesaiAlgebra.functional q (intWeight B a b)) (fact (B+1):Int) = rationalFunctional q a b := by
  induction q with
  | nil => simp [DesaiAlgebra.functional,rationalFunctional]
  | cons t q ih =>
    have ht := hq t (by simp)
    have hq' : DesaiAlgebra.bound q B := fun t ht => hq t (by simp [ht])
    have htail := ih hq'
    have hweight := weight_scale B a b t.u t.v (by omega)
    let F := (fact (B+1):Int)
    change Rat.divInt (t.c*intWeight B a b t.u t.v + DesaiAlgebra.functional q (intWeight B a b)) F =
      (t.c:Rat)*ratWeight a b t.u t.v + rationalFunctional q a b
    rw [← htail, ← hweight]
    dsimp [F]
    simp only [Rat.divInt_eq_div,Rat.intCast_add,Rat.intCast_mul,Rat.div_def]
    rw [Rat.add_mul,Rat.mul_assoc]

def packedFunctional (parts : List Nat) (a b : Nat) : Rat :=
  let B := parts.sum-parts.length
  Rat.divInt (DesaiAlgebra.packedValue parts (intWeight B a b)) (fact (B+1):Int)

/-- Universal exact scaled version of the monomial functional in equation (4).
This theorem does NOT postulate a relation between the cycle distribution and
that functional: the prior Boccara/Desai identity is a separate analytic input. -/
theorem packedFunctional_correct (parts : List Nat) (hparts : ∀ n∈parts, 0<n) (a b : Nat) :
    packedFunctional parts a b = rationalFunctional (DesaiAlgebra.productPoly parts) a b := by
  dsimp [packedFunctional]
  rw [DesaiAlgebra.packedValue_correct parts hparts]
  exact scaled_functional _ _ a b (DesaiAlgebra.product_bound parts hparts)

-- Exact normalizing constant m / (D_a D_b z_nu), for m>0.
-- z_nu = product of parts times product of factorials of multiplicities.
def zNu (parts : List Nat) : Nat := parts.prod * ((List.range (parts.sum+1)).map fun l => fact (parts.count l)).prod

def normalization (parts : List Nat) (m a b : Nat) : Rat :=
  Rat.divInt m (choose (a+m-1) (m-1) * choose (b+m-1) (m-1) * zNu parts : Nat)

def sourceRHS (parts : List Nat) (m a b : Nat) : Rat :=
  normalization parts m a b * rationalFunctional (DesaiAlgebra.productPoly parts) a b

def packedRHS (parts : List Nat) (m a b : Nat) : Rat :=
  normalization parts m a b * packedFunctional parts a b

/-- Exact statement-interface: for every positive part list, and in particular
for any partition of k+l-m with a=k-m, b=l-m, m>0, the packed formula equals the
coefficient/integral RHS (after its monomial-functional evaluation). -/
theorem packedRHS_correct (parts : List Nat) (hparts : ∀ n∈parts, 0<n) (m a b : Nat) :
    packedRHS parts m a b = sourceRHS parts m a b := by
  simp [packedRHS,sourceRHS,packedFunctional_correct parts hparts]

#print axioms weight_scale
#print axioms packedFunctional_correct
#print axioms packedRHS_correct
end DesaiWeights

namespace DesaiMonomials
open DesaiWeights

theorem choose_above (n k : Nat) (hk : n<k) : choose n k=0 := by
  induction n generalizing k with
  | zero => cases k with | zero => omega | succ k => rfl
  | succ n ih =>
    cases k with
    | zero => omega
    | succ k =>
      rw [choose,ih k (by omega),ih (k+1) (by omega)]

theorem choose_diag (n : Nat) : choose n n=1 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [choose,ih,choose_above n (n+1) (by omega)]

-- Number of words with i X's, j Y's, and all remaining letters T.
-- This recurrence adds one letter, not a closed multinomial assumption.
def colorCount : Nat → Nat → Nat → Nat
  | 0,i,j => if i=0 ∧ j=0 then 1 else 0
  | u+1,i,j =>
    (if i=0 then 0 else colorCount u (i-1) j) +
    (if j=0 then 0 else colorCount u i (j-1)) + colorCount u i j

theorem colorCount_closed (u i j : Nat) : colorCount u i j = choose u (i+j)*choose (i+j) i := by
  induction u generalizing i j with
  | zero =>
    cases i <;> cases j <;> simp [colorCount,choose]
  | succ u ih =>
    cases i with
    | zero =>
      cases j with
      | zero => simp [colorCount,choose,ih]
      | succ j => simp [colorCount,choose,ih]
    | succ i =>
      cases j with
      | zero => simp [colorCount,ih,choose_diag,choose,choose_above i (i+1) (by omega)]
      | succ j =>
        simp only [colorCount,Nat.succ_ne_zero,Nat.succ_sub_one,ih]
        -- d = i+j+2, and the two choices of the newly appended non-T letter
        -- partition the d non-T positions by Pascal's identity.
        have h1 : i+1+(j+1)=(i+j+1)+1 := by omega
        have h2 : i+(j+1)=i+j+1 := by omega
        have h3 : i+1+j=i+j+1 := by omega
        change choose u (i+(j+1))*choose (i+(j+1)) i +
          choose u (i+1+j)*choose (i+1+j) (i+1) +
          choose u (i+1+(j+1))*choose (i+1+(j+1)) (i+1) =
          choose (u+1) (i+1+(j+1))*choose (i+1+(j+1)) (i+1)
        rw [h1,h2,h3]
        have hp : choose (u+1) ((i+j+1)+1) = choose u (i+j+1)+choose u ((i+j+1)+1) := rfl
        have hp2 : choose ((i+j+1)+1) (i+1) = choose (i+j+1) i + choose (i+j+1) (i+1) := rfl
        rw [hp,hp2]
        simp only [Nat.add_mul,Nat.mul_add]
        omega

structure Tri where
  x : Nat
  y : Nat
  t : Nat
  c : Int

def addX (a : Tri) : Tri := ⟨a.x+1,a.y,a.t,a.c⟩
def addY (a : Tri) : Tri := ⟨a.x,a.y+1,a.t,a.c⟩
def addT (a : Tri) : Tri := ⟨a.x,a.y,a.t+1,-a.c⟩

-- Literal distributive expansion of (x+y-t)^u, retaining repeated terms.
def triPower : Nat → List Tri
  | 0 => [⟨0,0,0,1⟩]
  | u+1 => (triPower u).map addX ++ (triPower u).map addY ++ (triPower u).map addT

theorem triPower_shape (u : Nat) : ∀ a ∈ triPower u, a.x+a.y+a.t=u ∧ a.c=(-1:Int)^a.t := by
  induction u with
  | zero => intro a ha; simp [triPower] at ha; subst a; decide
  | succ u ih =>
    intro a ha
    simp only [triPower,List.mem_append,List.mem_map] at ha
    rcases ha with (⟨b,hb,he⟩|⟨b,hb,he⟩)|⟨b,hb,he⟩
    · have h := ih b hb; subst a; simp [addX,h.2]; omega
    · have h := ih b hb; subst a; simp [addY,h.2]; omega
    · have h := ih b hb; subst a; simp [addT,h.2,Int.pow_succ]; omega

def countXY (q : List Tri) (i j : Nat) : Nat := (q.map fun a => if a.x=i ∧ a.y=j then 1 else 0).sum

theorem count_append (q r : List Tri) (i j : Nat) : countXY (q++r) i j = countXY q i j + countXY r i j := by simp [countXY]

theorem count_addX (q : List Tri) (i j : Nat) :
    countXY (q.map addX) i j = if i=0 then 0 else countXY q (i-1) j := by
  induction q with
  | nil => simp [countXY]
  | cons a q ih =>
    simp only [countXY,List.map_cons,List.sum_cons,addX] at *
    by_cases h : i=0
    · simp [h] at *; exact ih
    · have he : a.x+1=i ↔ a.x=i-1 := by omega
      simp only [ite_eq_right h,he] at *
      rw [ih]

theorem count_addY (q : List Tri) (i j : Nat) :
    countXY (q.map addY) i j = if j=0 then 0 else countXY q i (j-1) := by
  induction q with
  | nil => simp [countXY]
  | cons a q ih =>
    simp only [countXY,List.map_cons,List.sum_cons,addY] at *
    by_cases h : j=0
    · simp [h] at *; exact ih
    · have he : a.y+1=j ↔ a.y=j-1 := by omega
      simp only [ite_eq_right h,he] at *
      rw [ih]

theorem count_addT (q : List Tri) (i j : Nat) : countXY (q.map addT) i j = countXY q i j := by
  simp [countXY,addT,List.map_map,Function.comp_def] <;> rfl

theorem count_triPower (u i j : Nat) : countXY (triPower u) i j = colorCount u i j := by
  induction u generalizing i j with
  | zero => simp [countXY,triPower,colorCount,eq_comm]
  | succ u ih => simp [triPower,count_append,count_addX,count_addY,count_addT,ih,colorCount,Nat.add_assoc]
end DesaiMonomials

namespace DesaiMonomials
open DesaiWeights

def triFunctional (q : List Tri) (a b v : Nat) : Rat :=
  (q.map fun z => if z.x+v=a ∧ z.y+v=b then Rat.divInt z.c (z.t+1 : Nat) else 0).sum

theorem sum_const_count (q : List Tri) (i j : Nat) (R : Rat) :
  (q.map fun z => if z.x=i ∧ z.y=j then R else 0).sum = (countXY q i j : Rat)*R := by
  induction q with
  | nil => simp [countXY]
  | cons z q ih =>
    simp only [List.map_cons,List.sum_cons,countXY] at *
    rw [ih,Rat.natCast_add,Rat.add_mul]
    by_cases hz : z.x=i ∧ z.y=j <;> simp [hz]

theorem literal_monomial_weight (u a b v : Nat) : triFunctional (triPower u) a b v = ratWeight a b u v := by
  unfold triFunctional ratWeight
  by_cases hv : valid a b u v
  · simp only [ite_eq_left hv]
    have h1 := hv.1
    have h2 := hv.2.1
    have hd := hv.2.2
    let i := a-v
    let j := b-v
    let d := dval a b v
    let R := Rat.divInt ((-1:Int)^(u-d)) (u-d+1 : Nat)
    have hij : i+j=d := by dsimp [i,j,d,dval]; omega
    have he : (triPower u).map (fun z => if z.x+v=a ∧ z.y+v=b then Rat.divInt z.c (z.t+1 : Nat) else 0) =
        (triPower u).map (fun z => if z.x=i ∧ z.y=j then R else 0) := by
      apply List.map_congr_left
      intro z hz
      have hs := triPower_shape u z hz
      have hc : z.x+v=a ∧ z.y+v=b ↔ z.x=i ∧ z.y=j := by dsimp [i,j]; omega
      by_cases hm : z.x=i ∧ z.y=j
      · simp only [ite_eq_left hm,ite_eq_left (hc.mpr hm)]
        have ht : z.t=u-d := by omega
        dsimp [R]
        rw [hs.2,ht]
      · simp [hm,show ¬ (z.x+v=a ∧ z.y+v=b) from fun h => hm (hc.mp h)]
    rw [he,sum_const_count,count_triPower,colorCount_closed,hij]
    dsimp [R,d,i,numerator,denom]
    simp only [Rat.natCast_mul,Rat.divInt_eq_div,Rat.intCast_mul,Rat.div_def]
    simp only [Rat.intCast_natCast]
    rw [Rat.mul_comm ((choose u (dval a b v) : Rat) * (choose (dval a b v) (a-v) : Rat))]
    simp only [Rat.mul_assoc]
    congr 1
    rw [Rat.mul_comm _ ((choose u (dval a b v) : Rat) * (choose (dval a b v) (a-v) : Rat)), Rat.mul_assoc]
  · simp only [ite_eq_right hv]
    have he : (triPower u).map (fun z => if z.x+v=a ∧ z.y+v=b then Rat.divInt z.c (z.t+1 : Nat) else 0) = (triPower u).map (fun _ => (0:Rat)) := by
      apply List.map_congr_left
      intro z hz
      have hs := (triPower_shape u z hz).1
      have hm : ¬ (z.x+v=a ∧ z.y+v=b) := by
        intro hh
        apply hv
        unfold valid dval
        omega
      simp [hm]
    rw [he]
    induction (triPower u) with
    | nil => rfl
    | cons z zs ih => simp [ih,Rat.zero_add]
end DesaiMonomials

namespace DesaiMonomials
open DesaiWeights

def triEval (q : List Tri) (x y t : Int) : Int := (q.map fun z => z.c*x^z.x*y^z.y*t^z.t).sum

theorem triEval_append (q r : List Tri) (x y t : Int) : triEval (q++r) x y t = triEval q x y t+triEval r x y t := by simp [triEval]

theorem triEval_X (q : List Tri) (x y t : Int) : triEval (q.map addX) x y t = triEval q x y t*x := by
  induction q with
  | nil => simp [triEval]
  | cons z q ih =>
    simp only [triEval,List.map_cons,List.sum_cons,addX] at *
    rw [ih,Int.pow_succ,Int.add_mul]
    congr 1
    ac_rfl

theorem triEval_Y (q : List Tri) (x y t : Int) : triEval (q.map addY) x y t = triEval q x y t*y := by
  induction q with
  | nil => simp [triEval]
  | cons z q ih =>
    simp only [triEval,List.map_cons,List.sum_cons,addY] at *
    rw [ih,Int.pow_succ,Int.add_mul]
    congr 1
    ac_rfl

theorem triEval_T (q : List Tri) (x y t : Int) : triEval (q.map addT) x y t = triEval q x y t*(-t) := by
  induction q with
  | nil => simp [triEval]
  | cons z q ih =>
    simp only [triEval,List.map_cons,List.sum_cons,addT] at *
    rw [ih,Int.pow_succ,Int.add_mul]
    congr 1
    simp only [Int.neg_mul,Int.mul_neg]
    congr 1
    ac_rfl

theorem triPower_eval (u : Nat) (x y t : Int) : triEval (triPower u) x y t = (x+y-t)^u := by
  induction u with
  | zero => simp [triEval,triPower]
  | succ u ih =>
    simp only [triPower,triEval_append,triEval_X,triEval_Y,triEval_T,ih,Int.pow_succ]
    rw [Int.sub_eq_add_neg,Int.mul_add,Int.mul_add]

-- A literal algorithm for the integrand: replace each h^u p^v by
-- the distributive expansion of (x+y-t)^u (xy)^v; retain x^a y^b;
-- send every t^j to 1/(j+1), the integral of t^j on [0,1].
def literalFunctional (q : DesaiAlgebra.Poly) (a b : Nat) : Rat :=
  (q.map fun z => (z.c:Rat)*triFunctional (triPower z.u) a b z.v).sum

theorem literalFunctional_eq (q : DesaiAlgebra.Poly) (a b : Nat) :
  literalFunctional q a b = rationalFunctional q a b := by
  simp [literalFunctional,rationalFunctional,literal_monomial_weight]

def literalRHS (parts : List Nat) (m a b : Nat) : Rat :=
  normalization parts m a b * literalFunctional (DesaiAlgebra.productPoly parts) a b

/-- The packed RHS equals the explicitly expanded coefficient/integral
algorithm for every partition (given as a positive list of parts).
The analytic derivation of this RHS from the distribution of two cycles is
not a hypothesis hidden in the definition or asserted as a Lean theorem. -/
theorem packedRHS_correct_literal (parts : List Nat) (hparts : ∀ n∈parts, 0<n) (m a b : Nat) :
    packedRHS parts m a b = literalRHS parts m a b := by
  rw [packedRHS_correct parts hparts]
  simp [sourceRHS,literalRHS,literalFunctional_eq]

#print axioms colorCount_closed
#print axioms triPower_eval
#print axioms literal_monomial_weight
#print axioms packedRHS_correct_literal
end DesaiMonomials
