import Std

namespace ModStarAgent1

def cong (p x y : Int) : Prop := ∃ k : Int, x = y + p*k

theorem cong_refl (p x : Int) : cong p x x := ⟨0, by simp⟩

theorem cong_add {p x y u v : Int} (h : cong p x y) (j : cong p u v) : cong p (x+u) (y+v) := by
  obtain ⟨a, ha⟩ := h
  obtain ⟨b, hb⟩ := j
  refine ⟨a+b, ?_⟩
  grind

theorem cong_mul {p x y u v : Int} (h : cong p x y) (j : cong p u v) : cong p (x*u) (y*v) := by
  obtain ⟨a, ha⟩ := h
  obtain ⟨b, hb⟩ := j
  refine ⟨y*b+a*v+p*a*b, ?_⟩
  grind

def fall (x : Int) : Nat → Int
  | 0 => 1
  | n+1 => fall x n * (x - (n : Int))

theorem fall_cong {p x y : Int} (h : cong p x y) (r : Nat) : cong p (fall x r) (fall y r) := by
  induction r with
  | zero => exact cong_refl _ _
  | succ n ih =>
    simp only [fall]
    apply cong_mul ih
    obtain ⟨z, hz⟩ := h
    exact ⟨z, by grind⟩


theorem cong_symm {p x y : Int} (h : cong p x y) : cong p y x := by
  obtain ⟨a, ha⟩ := h
  exact ⟨-a, by grind⟩

theorem cong_trans {p x y z : Int} (h : cong p x y) (j : cong p y z) : cong p x z := by
  obtain ⟨a, ha⟩ := h
  obtain ⟨b, hb⟩ := j
  exact ⟨a+b, by grind⟩

def unit (p x : Int) : Prop := ∃ u : Int, cong p (x*u) 1

theorem cong_cancel_unit {p a x y : Int} (ha : unit p a) (h : cong p (a*x) (a*y)) : cong p x y := by
  obtain ⟨u, ⟨b, hb⟩⟩ := ha
  obtain ⟨c, hc⟩ := h
  refine ⟨u*c - b*(x-y), ?_⟩
  grind

theorem unit_mul {p a b : Int} (ha : unit p a) (hb : unit p b) : unit p (a*b) := by
  obtain ⟨u, hu⟩ := ha
  obtain ⟨v, hv⟩ := hb
  refine ⟨u*v, ?_⟩
  have t := cong_mul hu hv
  simpa [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm] using t

theorem unit_sq {p a : Int} (ha : unit p a) : unit (p*p) a := by
  obtain ⟨u, ⟨b, hb⟩⟩ := ha
  refine ⟨u*(2-a*u), ⟨-(b*b), ?_⟩⟩
  grind

theorem cong_square_to_base {p x y : Int} (h : cong (p*p) x y) : cong p x y := by
  obtain ⟨k, hk⟩ := h
  exact ⟨p*k, by grind⟩

theorem cong_scale {p x y : Int} (h : cong p x y) : cong (p*p) (p*x) (p*y) := by
  obtain ⟨k, hk⟩ := h
  exact ⟨k, by grind⟩

theorem fall_head (x : Int) (n : Nat) : fall x (n+1) = x*fall (x-1) n := by
  induction n with
  | zero => simp [fall]
  | succ n ih =>
    rw [fall, ih, fall]
    have heq : x - (↑(n+1) : Int) = x-1-(↑n : Int) := by omega
    rw [heq, Int.mul_assoc]

def fac (n : Nat) : Int := fall (n : Int) n

theorem fac_succ (n : Nat) : fac (n+1) = (n+1 : Int)*fac n := by
  unfold fac
  rw [fall_head]
  have heq : ((↑(n+1) : Int)-1) = (n : Int) := by omega
  rw [heq]
  congr 1

theorem neg_one_fall (n : Nat) : fall (-1) n = (-1 : Int)^n*fac n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [fall, ih, fac_succ, Int.pow_succ]
    grind

theorem fall_zero (n : Nat) : fall 0 (n+1) = 0 := by rw [fall_head]; simp

theorem fall_one (n : Nat) : fall 1 (n+2) = 0 := by
  rw [show n+2 = (n+1)+1 by omega, fall_head]
  simp only [Int.reduceSub, Int.one_mul]
  exact fall_zero n

-- Literal binomial arithmetic: c and w are the exact counts, so the
-- cleared factorial equations are part of the hypothesis, not a division
-- in a residue ring. A unit inverse is supplied by the prime > multiplicity.
theorem marker_factor {p d u c w z : Int} (n : Nat)
    (hd : cong (p*p) d (p*u))
    (hc : fac (n+1)*c = fall d (n+1))
    (hw : fac n*w = fall (d-1) n)
    (hi : unit p (fac (n+1))) (hj : unit p (fac n))
    (hz : cong p ((n+1 : Int)*z) (u*(-1 : Int)^n)) :
    cong (p*p) c (p*z) ∧ cong p w ((-1 : Int)^n) := by
  have hd0 : cong p (d-1) (-1) := by
    obtain ⟨k,hk⟩ := hd
    exact ⟨u+p*k, by grind⟩
  have hf := fall_cong hd0 n
  rw [neg_one_fall] at hf
  constructor
  · apply cong_cancel_unit (unit_sq hi)
    rw [hc, fall_head]
    have h1 := cong_scale hf
    have h2 := cong_mul hd (cong_refl (p*p) (fall (d-1) n))
    have h3 := cong_mul (cong_refl (p*p) u) h1
    have h4 := cong_mul (cong_refl p (fac n)) hz
    have h5 := cong_scale h4
    rw [fac_succ]
    apply cong_trans h2
    apply cong_trans (show cong (p*p) (p*u*fall (d-1) n) (p*u*((-1 : Int)^n*fac n)) from by
      simpa [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm] using h3)
    apply cong_symm
    simpa [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm] using h5
  · apply cong_cancel_unit hj
    rw [hw]
    simpa [Int.mul_comm] using hf

-- Main centers in the one-type case have d=1 mod p^2 and multiplicity at
-- least two. Both the center count and its distinguished leaf count vanish.
theorem main_one_type {p d c w : Int} (n : Nat)
    (hd : cong (p*p) d 1)
    (hc : fac (n+2)*c = fall d (n+2))
    (hw : fac (n+1)*w = fall (d-1) (n+1))
    (hi : unit p (fac (n+2))) (hj : unit p (fac (n+1))) :
    cong (p*p) c 0 ∧ cong (p*p) w 0 := by
  have hd0 : cong (p*p) (d-1) 0 := by
    obtain ⟨k,hk⟩ := hd
    exact ⟨k, by grind⟩
  constructor
  · apply cong_cancel_unit (unit_sq hi)
    rw [hc, Int.mul_zero]
    have t := fall_cong hd (n+2)
    simpa only [fall_one] using t
  · apply cong_cancel_unit (unit_sq hj)
    rw [hw, Int.mul_zero]
    have t := fall_cong hd0 (n+1)
    simpa only [fall_zero] using t

-- Main binomial factor at a degree divisible by p^2, any positive
-- multiplicity (for multi-type stars).
theorem main_multi_factor {p d c : Int} (n : Nat)
    (hd : cong (p*p) d 0)
    (hc : fac (n+1)*c = fall d (n+1))
    (hi : unit p (fac (n+1))) : cong (p*p) c 0 := by
  apply cong_cancel_unit (unit_sq hi)
  rw [hc, Int.mul_zero]
  have t := fall_cong hd (n+1)
  simpa only [fall_zero] using t

-- Product of h marker factors, each known to precision p^2.
def prodF (l : List (Int × Int)) : Int := (l.map Prod.fst).prod
def prodS (l : List (Int × Int)) : Int := (l.map Prod.snd).prod

theorem scaled_prod (p : Int) (l : List (Int × Int))
    (h : ∀ a ∈ l, cong (p*p) a.1 (p*a.2)) :
    cong (p^(l.length+1)) (prodF l) (p^l.length*prodS l) := by
  induction l with
  | nil => simp [prodF, prodS]; exact cong_refl _ _
  | cons a t ih =>
    obtain ⟨k,hk⟩ := h a (by simp)
    obtain ⟨j,hj⟩ := ih (fun b hb => h b (by simp [hb]))
    simp only [prodF, prodS, List.map_cons, List.prod_cons, List.length_cons] at *
    rw [Int.pow_succ p (t.length+1), Int.pow_succ p t.length]
    rw [Int.pow_succ p t.length] at hj
    refine ⟨(a.2+p*k)*j + k*(t.map Prod.snd).prod, ?_⟩
    grind

-- A factor equal to zero modulo p^2 contributes two powers of p.
theorem zero_prod (p : Int) (l : List Int)
    (h : ∀ a ∈ l, cong (p*p) a 0) :
    cong (p^(2*l.length)) l.prod 0 := by
  induction l with
  | nil => exact ⟨1, by simp⟩
  | cons a t ih =>
    obtain ⟨k,hk⟩ := h a (by simp)
    obtain ⟨j,hj⟩ := ih (fun b hb => h b (by simp [hb]))
    refine ⟨k*j, ?_⟩
    simp only [List.length_cons, List.prod_cons, Int.zero_add] at *
    rw [show 2*(t.length+1) = 2*t.length+2 by omega, Int.pow_add]
    simp only [Int.pow_succ, Int.pow_zero, Int.one_mul]
    grind

-- Congruence of an entire fixed marker group; group cardinality contributes
-- the additional factor p to its total.
theorem sum_same (p v : Int) (l : List Int)
    (h : ∀ a ∈ l, cong p a v) : cong p l.sum ((l.length : Int)*v) := by
  induction l with
  | nil => exact ⟨0, by simp⟩
  | cons a t ih =>
    have h1 := h a (by simp)
    have h2 := ih (fun b hb => h b (by simp [hb]))
    have h3 := cong_add h1 h2
    simp only [List.sum_cons, List.length_cons, Int.natCast_succ]
    simpa [Int.add_mul, Int.add_comm, Int.one_mul] using h3

theorem sum_scaled_zero (p v : Int) (n : Nat) (l : List Int)
    (h : ∀ a ∈ l, cong (p^(n+1)) a (p^n*v))
    (hk : cong p (l.length : Int) 0) : cong (p^(n+1)) l.sum 0 := by
  have t := sum_same (p^(n+1)) (p^n*v) l h
  obtain ⟨k,hk'⟩ := hk
  obtain ⟨j,hj⟩ := t
  refine ⟨j+k*v, ?_⟩
  rw [Int.pow_succ] at hj ⊢
  grind

-- Exact normalized score of a vertex, multiplied by the number S of core
-- copies and cleared by the denominator L of the isolate affine transform.
theorem affine_residue {p D S L a v lam : Int} (n : Nat)
    (hd : cong (p^(n+1)) D (p^n*v))
    (hs : cong (p^(n+1)) S 0)
    (hl : cong p (L-a) (L*lam)) :
    cong (p^(n+1)) ((L-a)*D+a*S) (L*(p^n*(lam*v))) := by
  obtain ⟨k,hk⟩ := hd
  obtain ⟨j,hj⟩ := hs
  obtain ⟨z,hz⟩ := hl
  refine ⟨(L-a)*k+a*j+z*v, ?_⟩
  rw [Int.pow_succ] at hk hj ⊢
  grind

theorem cancel_power {p x y : Int} (n : Nat) (hp : p ≠ 0)
    (h : cong (p^(n+1)) (p^n*x) (p^n*y)) : cong p x y := by
  obtain ⟨k,hk⟩ := h
  refine ⟨k, ?_⟩
  have hpn : p^n ≠ 0 := by exact Int.pow_ne_zero hp
  rw [Int.pow_succ] at hk
  have heq : p^n*x = p^n*(y+p*k) := by grind
  exact Int.eq_of_mul_eq_mul_left hpn heq

-- Two rational scores represented with p-unit denominators cannot be equal
-- when their leading (scaled) residue classes differ.
theorem affine_separation {p X Y L K v w : Int} (n : Nat)
    (hp : p ≠ 0) (hL : unit p L) (hK : unit p K)
    (hx : cong (p^(n+1)) X (L*(p^n*v)))
    (hy : cong (p^(n+1)) Y (K*(p^n*w)))
    (hne : ¬cong p v w) : X*K ≠ Y*L := by
  intro heq
  apply hne
  have h1 := cong_mul hx (cong_refl (p^(n+1)) K)
  have h2 := cong_mul hy (cong_refl (p^(n+1)) L)
  rw [heq] at h1
  have h3 := cong_trans (cong_symm h1) h2
  apply cong_cancel_unit (unit_mul hL hK)
  apply cancel_power n hp
  simpa [Int.mul_comm, Int.mul_left_comm, Int.mul_assoc] using h3

#print axioms scaled_prod
#print axioms zero_prod
#print axioms sum_scaled_zero
#print axioms affine_residue
#print axioms affine_separation
#print axioms cong_mul
#print axioms fall_cong
#print axioms marker_factor
#print axioms main_one_type
#print axioms main_multi_factor
end ModStarAgent1
