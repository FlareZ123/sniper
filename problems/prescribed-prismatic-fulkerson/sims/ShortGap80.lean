import Std

namespace ShortGap80

def modI (m : Nat) : Int := 2 * (m : Int) + 1

def sd (m : Nat) (x : Int) : Int := (x + (m : Int)) % modI m - (m : Int)
def wc (m : Nat) (x : Int) : Int := -((x + (m : Int)) / modI m)

theorem modI_pos (m : Nat) : 0 < modI m := by unfold modI; omega

theorem sd_rep (m : Nat) (x : Int) : sd m x = x + modI m * wc m x := by
  unfold sd wc
  rw [Int.mul_neg]
  have h := Int.emod_add_mul_ediv (x + (m : Int)) (modI m)
  omega

theorem sd_bounds (m : Nat) (x : Int) : -(m : Int) ≤ sd m x ∧ sd m x ≤ (m : Int) := by
  have p := modI_pos m
  have h0 := Int.emod_nonneg (x + (m : Int)) (Int.ne_of_gt p)
  have h1 := Int.emod_lt_of_pos (x + (m : Int)) p
  unfold sd
  have hm : modI m = 2*(m : Int)+1 := rfl
  omega

theorem sd_unique (m : Nat) (x y k : Int)
    (hr : y = x + modI m * k) (hb : -(m : Int) ≤ y ∧ y ≤ (m : Int)) : sd m x = y := by
  have p := modI_pos m
  have hh : (x + (m : Int)) / modI m = -k ∧ (x + (m : Int)) % modI m = y + (m : Int) := by
    apply (Int.ediv_emod_unique p).2
    rw [Int.mul_neg]
    unfold modI at *
    omega
  unfold sd
  rw [hh.2]
  omega

theorem sd_neg (m : Nat) (x : Int) : sd m (-x) = -sd m x := by
  apply sd_unique m (-x) (-sd m x) (-wc m x)
  · rw [sd_rep, Int.mul_neg]; omega
  · have h := sd_bounds m x; omega

theorem sd_zero (m : Nat) : sd m 0 = 0 := by
  apply sd_unique m 0 0 0
  · simp
  · omega

def s (m : Nat) (q : Nat → Int) (i a : Nat) : Int := sd m (q (i+a) - q i)
def w (m : Nat) (q : Nat → Int) (i a : Nat) : Int := wc m (q (i+a) - q i)

def pref (f : Nat → Int) : Nat → Int
  | 0 => 0
  | i+1 => pref f i + f i

def U (m : Nat) (q : Nat → Int) (i : Nat) : Int :=
  q i + modI m * pref (fun j => w m q j 1) i

def H (m : Nat) (q : Nat → Int) (i a : Nat) : Int :=
  w m q i a - (pref (fun j => w m q j 1) (i+a) - pref (fun j => w m q j 1) i)

theorem H_one (m : Nat) (q : Nat → Int) (i : Nat) : H m q i 1 = 0 := by
  simp [H, pref]
  omega

theorem s_U_H (m : Nat) (q : Nat → Int) (i a : Nat) :
    s m q i a = U m q (i+a) - U m q i + modI m * H m q i a := by
  unfold s U H w
  rw [sd_rep, Int.mul_sub, Int.mul_sub]
  omega

theorem U_step (m : Nat) (q : Nat → Int) (i : Nat) :
    U m q (i+1) - U m q i = s m q i 1 := by
  rw [s_U_H, H_one]
  simp

theorem H_add (m : Nat) (q : Nat → Int) (i a b : Nat)
    (ha : s m q i a + s m q (i+a) b = s m q i (a+b)) :
    H m q i (a+b) = H m q i a + H m q (i+a) b := by
  have h : modI m * H m q i (a+b) = modI m * (H m q i a + H m q (i+a) b) := by
    rw [Int.mul_add]
    rw [s_U_H m q i a, s_U_H m q (i+a) b, s_U_H m q i (a+b)] at ha
    rw [Nat.add_assoc] at ha
    omega
  exact Int.eq_of_mul_eq_mul_left (Int.ne_of_gt (modI_pos m)) h

-- All cyclic red triples with an arc of size 1 force all odd lengths
-- to have spatially constant winding corrections. Arc size 3 forces
-- these constants to form an integer arithmetic progression.
theorem wrap_progression (m : Nat) (_hm : 3 ≤ m) (F : Nat → Nat → Int)
    (h1 : ∀ i, F i 1 = 0)
    (hleft : ∀ i r, r < m → F i (2*r+2) = F (i+1) (2*r+1))
    (hright : ∀ i r, r < m → F i (2*r+2) = F i (2*r+1))
    (hthree : ∀ i r, r+1 < m → F i (2*r+4) = F i 3 + F (i+3) (2*r+1)) :
    ∀ i r, r < m → F i (2*r+1) = (r : Int) * F 0 3 := by
  have constant : ∀ i r, r < m → F i (2*r+1) = F 0 (2*r+1) := by
    intro i
    induction i with
    | zero => simp
    | succ i ih =>
      intro r hr
      rw [← hleft i r hr, hright i r hr, ih r hr]
  have progression : ∀ r, r < m → F 0 (2*r+1) = (r : Int) * F 0 3 := by
    intro r
    induction r with
    | zero => intro hr; simpa using h1 0
    | succ r ih =>
      intro hr
      have h := hthree 0 r hr
      have h' := hright 0 (r+1) hr
      have he : 2*(r+1)+2 = 2*r+4 := by omega
      rw [he] at h'
      rw [h, constant 3 r (by omega), ih (by omega)] at h'
      rw [Int.natCast_succ, Int.add_mul, Int.one_mul]
      omega
  intro i r hr
  rw [constant i r hr, progression r hr]

theorem winding_zero (m : Nat) (hm : 3 ≤ m) (k h : Int)
    (hk : k = -((m : Int)-1)*h)
    (hb : -(m : Int) ≤ 2*k ∧ 2*k ≤ (m : Int)) : k = 0 ∧ h = 0 := by
  have p : 0 ≤ (m : Int)-1 := by omega
  by_cases hn : h = 0
  · simp [hn] at hk; exact ⟨hk, hn⟩
  · by_cases hp : h > 0
    · have hmul := Int.mul_le_mul_of_nonneg_left (show 1 ≤ h by omega) p
      rw [Int.mul_one] at hmul
      rw [Int.neg_mul] at hk
      omega
    · have hmul := Int.mul_le_mul_of_nonneg_left (show h ≤ -1 by omega) p
      rw [show (-1 : Int) = -(1 : Int) by rfl, Int.mul_neg, Int.mul_one] at hmul
      rw [Int.neg_mul] at hk
      omega

theorem s_period (m : Nat) (q : Nat → Int) (hper : ∀ i, q (i+(2*m+1)) = q i) (i a : Nat) :
    s m q (i+(2*m+1)) a = s m q i a := by
  unfold s
  rw [show i+(2*m+1)+a = (i+a)+(2*m+1) by omega, hper, hper]

theorem U_drift (m : Nat) (q : Nat → Int) (hper : ∀ i, q (i+(2*m+1)) = q i) :
    ∀ i, U m q (i+(2*m+1)) - U m q i = U m q (2*m+1) - U m q 0 := by
  intro i
  induction i with
  | zero => simp
  | succ i ih =>
    have h := U_step m q i
    have h' := U_step m q (i+(2*m+1))
    rw [s_period m q hper] at h'
    rw [show i+(2*m+1)+1 = (i+1)+(2*m+1) by omega] at h'
    change U m q ((i+1)+(2*m+1)) - U m q (i+1) = U m q (2*m+1)-U m q 0
    omega

theorem U_two_bound (m : Nat) (q : Nat → Int)
    (hadd : ∀ i, s m q i 1 + s m q (i+1) 1 = s m q i 2) :
    ∀ r : Nat, -(r : Int)*(m : Int) ≤ U m q (2*r) - U m q 0 ∧
          U m q (2*r) - U m q 0 ≤ (r : Int)*(m : Int) := by
  intro r
  induction r with
  | zero => simp
  | succ r ih =>
    have h := U_step m q (2*r)
    have h' := U_step m q (2*r+1)
    have ha := hadd (2*r)
    have hb := sd_bounds m (q (2*r+2) - q (2*r))
    change -(m : Int) ≤ s m q (2*r) 2 ∧ s m q (2*r) 2 ≤ (m : Int) at hb
    rw [show 2*r+1+1 = 2*(r+1) by omega] at h'
    rw [Int.neg_mul] at ih
    simp only [Int.natCast_succ, Int.neg_mul, Int.add_mul, Int.one_mul]
    omega

theorem cancel_bound (m : Nat) (k : Int)
    (hb : -(modI m)*(m : Int) ≤ 2*(modI m*k) ∧ 2*(modI m*k) ≤ modI m*(m : Int)) :
    -(m : Int) ≤ 2*k ∧ 2*k ≤ (m : Int) := by
  have hp := modI_pos m
  rw [Int.neg_mul, show 2*(modI m*k) = modI m*(2*k) by rw [← Int.mul_assoc, Int.mul_comm 2 (modI m), Int.mul_assoc]] at hb
  constructor
  · apply Classical.byContradiction
    intro hn
    have hh := Int.mul_lt_mul_of_pos_left (show 2*k < -(m : Int) by omega) hp
    rw [Int.mul_neg] at hh
    omega
  · apply Classical.byContradiction
    intro hn
    have hh := Int.mul_lt_mul_of_pos_left (show (m : Int) < 2*k by omega) hp
    omega

-- No omitted numerical cases.  q may be any periodic integer lift of the
-- blue positions; it need only hit three designated residues in one period.
theorem common_short_gap_triangle (m : Nat) (hm : 3 ≤ m) (q : Nat → Int)
    (hper : ∀ i, q (i+(2*m+1)) = q i)
    (h0 : ∃ i, i < 2*m+1 ∧ q i = 0)
    (hM : ∃ i, i < 2*m+1 ∧ q i = (m : Int))
    (h2M : ∃ i, i < 2*m+1 ∧ q i = 2*(m : Int)) :
    ∃ i r t : Nat, r+t < m ∧ (r ≤ 1 ∨ t ≤ 1) ∧
      s m q i (2*r+1) + s m q (i+(2*r+1)) (2*t+1) ≠ s m q i (2*r+1+(2*t+1)) := by
  apply Classical.byContradiction
  intro hn
  have ha : ∀ i r t : Nat, r+t < m → (r ≤ 1 ∨ t ≤ 1) →
      s m q i (2*r+1) + s m q (i+(2*r+1)) (2*t+1) = s m q i (2*r+1+(2*t+1)) := by
    intro i r t hr ht
    apply Classical.byContradiction
    intro hne
    exact hn ⟨i,r,t,hr,ht,hne⟩
  have hl : ∀ i r, r < m → H m q i (2*r+2) = H m q (i+1) (2*r+1) := by
    intro i r hr
    have hh := H_add m q i 1 (2*r+1) (ha i 0 r (by omega) (by omega))
    rw [H_one, Int.zero_add, show 1+(2*r+1) = 2*r+2 by omega] at hh
    exact hh
  have hR : ∀ i r, r < m → H m q i (2*r+2) = H m q i (2*r+1) := by
    intro i r hr
    have hh := H_add m q i (2*r+1) 1 (ha i r 0 (by omega) (by omega))
    rw [H_one, Int.add_zero, show (2*r+1)+1 = 2*r+2 by omega] at hh
    exact hh
  have h3 : ∀ i r, r+1 < m → H m q i (2*r+4) = H m q i 3 + H m q (i+3) (2*r+1) := by
    intro i r hr
    have hh := H_add m q i 3 (2*r+1) (ha i 1 r (by omega) (by omega))
    rw [show 3+(2*r+1) = 2*r+4 by omega] at hh
    exact hh
  have hodd := wrap_progression m hm (H m q) (H_one m q) hl hR h3
  have heven : ∀ i r, r < m → H m q i (2*r+2) = (r : Int)*H m q 0 3 := by
    intro i r hr
    rw [hR i r hr, hodd i r hr]
  let k := pref (fun j => w m q j 1) (2*m+1) - pref (fun j => w m q j 1) 0
  have hk : U m q (2*m+1) - U m q 0 = modI m*k := by
    unfold U k
    rw [show q (2*m+1) = q 0 by simpa using hper 0, Int.mul_sub]
    omega
  have hback : s m q 0 (2*m) + s m q (2*m) 1 = 0 := by
    unfold s
    rw [Nat.zero_add, show q (2*m+1) = q 0 by simpa using hper 0]
    rw [show q 0 - q (2*m) = -(q (2*m)-q 0) by omega, sd_neg]
    omega
  have hrel := s_U_H m q 0 (2*m)
  have hstep := U_step m q (2*m)
  rw [Nat.zero_add] at hrel
  have hK : k = -H m q 0 (2*m) := by
    apply Int.eq_of_mul_eq_mul_left (Int.ne_of_gt (modI_pos m))
    rw [Int.mul_neg]
    omega
  rw [show 2*m = 2*(m-1)+2 by omega, heven 0 (m-1) (by omega)] at hK
  have hmcast : ((m-1 : Nat) : Int) = (m : Int)-1 := by omega
  rw [hmcast, ← Int.neg_mul] at hK
  have hbound := U_two_bound m q (fun i => ha i 0 0 (by omega) (by omega)) (2*m+1)
  have hd := U_drift m q hper (2*m+1)
  have htwice : U m q (2*(2*m+1)) - U m q 0 = 2*(modI m*k) := by
    rw [show 2*(2*m+1) = (2*m+1)+(2*m+1) by omega]
    omega
  rw [htwice, show ((2*m+1 : Nat) : Int) = modI m by unfold modI; omega] at hbound
  have hz := winding_zero m hm k (H m q 0 3) hK (cancel_bound m k hbound)
  have Hzero : ∀ i a : Nat, 0 < a → a ≤ 2*m → H m q i a = 0 := by
    intro i a hpos hle
    by_cases hpar : a % 2 = 0
    · have hA : a = 2*(a/2-1)+2 := by omega
      have hlt : a/2-1 < m := by omega
      rw [hA, heven i (a/2-1) hlt, hz.2, Int.mul_zero]
    · have hA : a = 2*(a/2)+1 := by omega
      have hlt : a/2 < m := by omega
      rw [hA, hodd i (a/2) hlt, hz.2, Int.mul_zero]
  have liftPair : ∀ i j : Nat, i < 2*m+1 → j < 2*m+1 →
      sd m (q j-q i) = U m q j-U m q i := by
    have forward : ∀ i j : Nat, i ≤ j → j < 2*m+1 → sd m (q j-q i) = U m q j-U m q i := by
      intro i j hij hj
      by_cases he : i=j
      · subst j; simp [sd_zero]
      · have hx : i+(j-i)=j := by omega
        have hs := s_U_H m q i (j-i)
        rw [Hzero i (j-i) (by omega) (by omega), Int.mul_zero, Int.add_zero] at hs
        unfold s at hs
        rw [hx] at hs
        exact hs
    intro i j hi hj
    by_cases hij : i ≤ j
    · exact forward i j hij hj
    · have hr := forward j i (by omega) hi
      rw [show q j-q i = -(q i-q j) by omega, sd_neg, hr]
      omega
  obtain ⟨a,ha0,qa⟩ := h0
  obtain ⟨b,hb0,qb⟩ := hM
  obtain ⟨c,hc0,qc⟩ := h2M
  have hab := liftPair a b ha0 hb0
  have hbc := liftPair b c hb0 hc0
  have hca := liftPair c a hc0 ha0
  rw [qa,qb, Int.sub_zero] at hab
  rw [qb,qc, show 2*(m : Int)-(m : Int) = (m : Int) by omega] at hbc
  rw [qa,qc, Int.zero_sub] at hca
  have hsM : sd m (m : Int) = (m : Int) := by
    apply sd_unique m (m : Int) (m : Int) 0
    · simp
    · omega
  have hs1 : sd m (-(2*(m : Int))) = 1 := by
    apply sd_unique m (-(2*(m : Int))) 1 1
    · unfold modI; simp; omega
    · omega
  rw [hsM] at hab hbc
  rw [hs1] at hca
  omega

-- The signed local identity is stronger than the zero-defect case.
def D (m : Nat) (q : Nat → Int) (i a b : Nat) : Int :=
  H m q i a + H m q (i+a) b - H m q i (a+b)

def A (m : Nat) (q : Nat → Int) (i : Nat) : Int :=
  pref (fun r => D m q i 1 (2*r+1)) m

def B (m : Nat) (q : Nat → Int) (i : Nat) : Int :=
  pref (fun r => D m q i (2*r+1) 1) m

theorem D_dist (m : Nat) (q : Nat → Int) (i a b : Nat) :
    s m q i a + s m q (i+a) b - s m q i (a+b) = modI m * D m q i a b := by
  unfold D
  rw [Int.mul_sub, Int.mul_add, s_U_H m q i a, s_U_H m q (i+a) b, s_U_H m q i (a+b), Nat.add_assoc]
  omega

theorem H_zero (m : Nat) (q : Nat → Int) (i : Nat) : H m q i 0 = 0 := by
  unfold H w wc
  simp only [Nat.add_zero, Int.sub_self, Int.zero_add, Int.sub_zero]
  have h : (m : Int) / modI m = 0 := Int.ediv_eq_zero_of_lt (by omega) (by unfold modI; omega)
  simp [h]

theorem D_pair (m : Nat) (q : Nat → Int) (i r : Nat) :
    H m q (i+1) (2*r+1) - H m q i (2*r+1) +
      (H m q (i+1) (2*r+2) - H m q i (2*r+2)) =
      2*D m q i 1 (2*r+1) - D m q i (2*r+1) 1 - D m q (i+1) (2*r+1) 1 := by
  unfold D
  rw [H_one, H_one, H_one]
  rw [show 1+(2*r+1) = 2*r+2 by omega, show 2*r+1+1 = 2*r+2 by omega]
  omega

theorem row_defect_sum (m : Nat) (q : Nat → Int) (i : Nat) :
    ∀ l : Nat,
      pref (fun a => H m q (i+1) a) (2*l+1) - pref (fun a => H m q i a) (2*l+1) =
        2*pref (fun r => D m q i 1 (2*r+1)) l - pref (fun r => D m q i (2*r+1) 1) l -
          pref (fun r => D m q (i+1) (2*r+1) 1) l := by
  intro l
  induction l with
  | zero => simp [pref,H_zero]
  | succ l ih =>
    rw [show 2*(l+1)+1 = (2*l+1)+1+1 by omega]
    simp only [pref]
    simp only [pref] at ih
    have hp := D_pair m q i l
    rw [show 2*l+1+1 = 2*l+2 by omega]
    omega

theorem row_s_sum (m : Nat) (q : Nat → Int) (i : Nat) :
    ∀ l : Nat,
      pref (fun a => s m q i a) l =
        pref (fun a => U m q (i+a)) l - (l : Int)*U m q i + modI m*pref (fun a => H m q i a) l := by
  intro l
  induction l with
  | zero => simp [pref]
  | succ l ih =>
    simp only [pref, Int.natCast_succ, Int.add_mul, Int.one_mul, Int.mul_add]
    rw [ih, s_U_H m q i l]
    omega

theorem shifted_pref (f : Nat → Int) (i : Nat) :
    ∀ l : Nat, pref (fun a => f (i+1+a)) l - pref (fun a => f (i+a)) l = f (i+l)-f i := by
  intro l
  induction l with
  | zero => simp [pref]
  | succ l ih =>
    simp only [pref]
    rw [show i+1+l = i+(l+1) by omega]
    omega

-- hrow is automatic for a permutation of all residues in one period.
theorem exact_rigidity_identity (m : Nat) (q : Nat → Int)
    (hper : ∀ i, q (i+(2*m+1)) = q i)
    (hrow : ∀ i, pref (fun a => s m q i a) (2*m+1) = 0) :
    ∀ i : Nat, s m q i 1 - (pref (fun j => w m q j 1) (2*m+1)) =
      2*A m q i - B m q i - B m q (i+1) := by
  let k := pref (fun j => w m q j 1) (2*m+1)
  have hk : U m q (2*m+1) - U m q 0 = modI m*k := by
    unfold U k
    rw [show q (2*m+1) = q 0 by simpa using hper 0]
    simp [pref]
    omega
  intro i
  have h1 := row_s_sum m q i (2*m+1)
  have h2 := row_s_sum m q (i+1) (2*m+1)
  rw [hrow i] at h1
  rw [hrow (i+1)] at h2
  rw [show ((2*m+1 : Nat) : Int) = modI m by unfold modI; omega] at h1 h2
  have hs := shifted_pref (U m q) i (2*m+1)
  have hd := U_drift m q hper i
  have hstep := U_step m q i
  have hr := row_defect_sum m q i m
  change pref (fun a => H m q (i+1) a) (2*m+1) - pref (fun a => H m q i a) (2*m+1) =
    2*A m q i - B m q i - B m q (i+1) at hr
  change s m q i 1 - k = 2*A m q i - B m q i - B m q (i+1)
  apply Int.eq_of_mul_eq_mul_left (Int.ne_of_gt (modI_pos m))
  rw [← hr, Int.mul_sub, Int.mul_sub]
  have hmul : modI m * (U m q (i+1) - U m q i) = modI m * s m q i 1 := by rw [hstep]
  rw [Int.mul_sub] at hmul
  omega

#print axioms exact_rigidity_identity
#print axioms D_dist
#print axioms common_short_gap_triangle
#print axioms wrap_progression
#print axioms winding_zero
#print axioms sd_unique

end ShortGap80
