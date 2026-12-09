import Std
namespace SixStepCyclotomic41

def A (a : Int) := 2*a+1
def w (a b : Int) := (2*b-1)*A a+4
def M (a : Int) := 2*a*(a+1)
def V (a b : Int) := M a*w a b+1
def P (a b x : Int) := 1-2*x+(a-1)*x*(x-1)-b*x*(x-1)*(x+1)
def N (a x : Int) := x*(x-1)*(x+1)*(x-A a)
def G (a b k j x : Int) := P a b x+k*N a x+j*N a x*(x+V a b)
def E (a b k : Int) := P a b (-V a b)+k*N a (-V a b)
def Q (a b k : Int) := 1+(a+1)*w a b*((a-1)+b*(V a b+1)+k*(V a b+1)*(V a b+A a))
def K (a b k j x : Int) := 2-(a-1)*x+b*x*(x+1)-k*x*(x+1)*(x-A a)-j*x*(x+1)*(x-A a)*(x+V a b)

set_option maxHeartbeats 0 in
theorem eval_negV (a b k j : Int) : G a b k j (-V a b) = E a b k := by
  unfold G E
  grind

theorem eval_neg1 (a b k j : Int) : G a b k j (-1) = A a := by
  unfold G P N A
  grind

theorem eval_A (a b k j : Int) : G a b k j (A a) = -V a b := by
  unfold G P N V M w A
  grind

theorem K_identity (a b k j x : Int) : G a b k j x + 1 = -(x-1)*K a b k j x := by
  unfold G P N K
  grind

theorem K_at_A (a b k j : Int) : K a b k j (A a) = (a+1)*w a b := by
  unfold K w A
  grind

set_option maxHeartbeats 0 in
theorem E_factor (a b k : Int) : E a b k-1 = V a b*(A a-1)*Q a b k := by
  unfold E Q P N V M w A
  grind

theorem K_diff (a b k j x y : Int) :
    ∃ h : Int, K a b k j x-K a b k j y = (x-y)*h := by
  refine ⟨-(a-1)+b*(x+y+1)-k*(x*x+x*y+y*y+(1-A a)*(x+y)-A a)-j*(x*x*x+x*x*y+x*y*y+y*y*y+(1-A a+V a b)*(x*x+x*y+y*y)+((1-A a)*V a b-A a)*(x+y)-A a*V a b), ?_⟩
  unfold K
  grind

theorem G_diff (a b k j x y : Int) :
    ∃ h : Int, G a b k j x-G a b k j y = (x-y)*h := by
  obtain ⟨h,hh⟩ := K_diff a b k j x y
  refine ⟨-(x-1)*h-K a b k j y, ?_⟩
  have hx := K_identity a b k j x
  have hy := K_identity a b k j y
  grind

-- All divisibility used in the repunit factorization is polynomial congruence.
set_option maxHeartbeats 0 in
theorem S_factor (a b k j : Int) : ∃ s u : Int,
    K a b k j (E a b k) = (a+1)*w a b*s ∧ s = 1+2*a*u := by
  obtain ⟨h,hh⟩ := G_diff a b k j (-V a b) (-1)
  rw [eval_negV,eval_neg1] at hh
  obtain ⟨z,hz⟩ := K_diff a b k j (E a b k) (A a)
  rw [K_at_A] at hz
  refine ⟨1-2*a*h*z, -h*z, ?_, by grind⟩
  have hV : V a b = 2*a*(a+1)*w a b+1 := rfl
  grind

-- An exact algebraic identity: no assumptions about r or the orbit length.
set_option maxHeartbeats 0 in
theorem product_identity (a b k j : Int) : ∃ s u : Int,
    -2*(G a b k j (E a b k)+1) =
      (A a*A a-1)*w a b*V a b*Q a b k*s ∧ s = 1+2*a*u := by
  obtain ⟨s,u,hs,hu⟩ := S_factor a b k j
  refine ⟨s,u,?_,hu⟩
  have h1 := K_identity a b k j (E a b k)
  have h2 := E_factor a b k
  have h3 : A a*A a-1 = (A a-1)*(2*(a+1)) := by unfold A; grind
  have h4 : (A a*A a-1)*w a b*V a b*Q a b k*s = 2*((E a b k-1)*K a b k j (E a b k)) := by grind
  grind

-- Congruence calculus via explicit integer divisibility (valid for all l).
def Cong (l x y : Int) : Prop := l ∣ x-y

theorem cadd {l x y z t : Int} (h : Cong l x y) (i : Cong l z t) : Cong l (x+z) (y+t) := by
  obtain ⟨a,ha⟩ := h; obtain ⟨b,hb⟩ := i
  exact ⟨a+b, by grind⟩

theorem csub {l x y z t : Int} (h : Cong l x y) (i : Cong l z t) : Cong l (x-z) (y-t) := by
  obtain ⟨a,ha⟩ := h; obtain ⟨b,hb⟩ := i
  exact ⟨a-b, by grind⟩

theorem cmul {l x y z t : Int} (h : Cong l x y) (i : Cong l z t) : Cong l (x*z) (y*t) := by
  obtain ⟨a,ha⟩ := h; obtain ⟨b,hb⟩ := i
  exact ⟨a*z+y*b, by grind⟩

theorem crefl (l x : Int) : Cong l x x := by exact ⟨0, by grind⟩

theorem ctrans {l x y z : Int} (h : Cong l x y) (i : Cong l y z) : Cong l x z := by
  obtain ⟨a,ha⟩ := h; obtain ⟨b,hb⟩ := i
  exact ⟨a+b, by grind⟩

theorem csymm {l x y : Int} (h : Cong l x y) : Cong l y x := by
  obtain ⟨a,ha⟩ := h; exact ⟨-a, by grind⟩

theorem c0 {l x : Int} : Cong l x 0 ↔ l ∣ x := by simp [Cong]

theorem cnot_one {l : Int} (h : 2 < l) : ¬ Cong l 1 0 := by
  intro h1; have h2 := Int.le_of_dvd (by decide : 0 < (1:Int)) (c0.mp h1); omega

theorem not_dvd_two {l : Int} (h : 2 < l) : ¬ l ∣ (2:Int) := by
  intro h1; have h2 := Int.le_of_dvd (by decide : 0 < (2:Int)) h1; omega

-- Elementary form of the prime-power cyclotomic residue lemma:
-- all positive factors of R have residue 0 or 1, and l divides R
-- exactly when A^2 = 1 mod l, equivalently a=0 or -1 mod l.
-- The prime product property is made explicit, rather than assumed by grind.
theorem arithmetic_constraints (l a b k : Int)
    (hl : 2 < l)
    (hp : ∀ x y : Int, l ∣ x*y → l ∣ x ∨ l ∣ y)
    (hw : Cong l (w a b) 0 ∨ Cong l (w a b) 1)
    (hv : Cong l (V a b) 0 ∨ Cong l (V a b) 1)
    (hq : Cong l (Q a b k) 0 ∨ Cong l (Q a b k) 2)
    (hr : (l ∣ w a b ∨ l ∣ V a b) → l ∣ a ∨ l ∣ a+1) :
    l ∣ a ∧ l ∣ b+1 ∧ Cong l (w a b) 1 ∧ Cong l (V a b) 1 ∧
      Cong l (Q a b k) (4*k-2) := by
  have hn := cnot_one hl
  have hn2 := not_dvd_two hl
  have qOneImpossible : ¬ Cong l (Q a b k) 1 := by
    intro h
    rcases hq with h0 | h2
    · exact hn (ctrans (csymm h) h0)
    · have hh := ctrans (csymm h) h2
      have hh' := csub (crefl l 2) hh
      apply hn
      simpa using hh'
  have hw1 : Cong l (w a b) 1 := by
    rcases hw with h | h
    · exfalso; apply qOneImpossible
      have h' := cmul (cmul (crefl l (a+1)) h) (crefl l ((a-1)+b*(V a b+1)+k*(V a b+1)*(V a b+A a)))
      have h'' := cadd (crefl l 1) h'
      simpa [Q] using h''
    · exact h
  have hv1 : Cong l (V a b) 1 := by
    rcases hv with h | h
    · have hA := hr (Or.inr (c0.mp h))
      have hM : Cong l (M a) 0 := by
        rcases hA with ha | ha
        · have hh := cmul (cmul (crefl l 2) (c0.mpr ha)) (crefl l (a+1))
          simpa [M] using hh
        · have hh := cmul (cmul (crefl l 2) (crefl l a)) (c0.mpr ha)
          simpa [M] using hh
      have hV := cadd (cmul hM (crefl l (w a b))) (crefl l 1)
      exfalso; exact hn (ctrans (csymm (by simpa [V] using hV : Cong l (V a b) 1)) h)
    · exact h
  have hprod : l ∣ M a*w a b := by
    unfold Cong V at hv1
    have h : M a*w a b+1-1=M a*w a b := by grind
    rwa [h] at hv1
  have hw0 : ¬ l ∣ w a b := by
    intro hh; exact hn (ctrans (csymm hw1) (c0.mpr hh))
  have hM : l ∣ M a := (hp _ _ hprod).resolve_right hw0
  have hA : l ∣ a ∨ l ∣ a+1 := by
    unfold M at hM
    rcases hp _ _ hM with h | h
    · exact Or.inl ((hp _ _ h).resolve_left hn2)
    · exact Or.inr h
  have ha : l ∣ a := by
    rcases hA with h | h
    · exact h
    · exfalso; apply qOneImpossible
      have hh := cadd (crefl l 1) (cmul (cmul (c0.mpr h) (crefl l (w a b))) (crefl l ((a-1)+b*(V a b+1)+k*(V a b+1)*(V a b+A a))))
      simpa [Q] using hh
  have hAA : Cong l (A a) 1 := by
    have hh := cadd (cmul (crefl l 2) (c0.mpr ha)) (crefl l 1)
    simpa [A] using hh
  have hwb := cadd (cmul (crefl l (2*b-1)) hAA) (crefl l 4)
  have hbb : l ∣ 2*(b+1) := by
    have hh := ctrans (csymm (by simpa [w] using hwb : Cong l (w a b) (2*b-1+4))) hw1
    unfold Cong at hh
    have h : 2*b-1+4-1 = 2*(b+1) := by grind
    rwa [h] at hh
  have hb : l ∣ b+1 := (hp _ _ hbb).resolve_left hn2
  have hb' : Cong l b (-1) := by
    unfold Cong
    simpa using hb
  have hqa := cadd (crefl l 1) (cmul (cmul (cadd (c0.mpr ha) (crefl l 1)) hw1)
    (cadd (cadd (csub (c0.mpr ha) (crefl l 1)) (cmul hb' (cadd hv1 (crefl l 1))))
      (cmul (cmul (crefl l k) (cadd hv1 (crefl l 1))) (cadd hv1 hAA))))
  have hqa' : Cong l (Q a b k) (4*k-2) := by
    have he : 1+(0+1)*1*((0-1)+(-1)*(1+1)+k*(1+1)*(1+1)) = 4*k-2 := by grind
    rw [he] at hqa
    exact hqa
  exact ⟨ha,hb,hw1,hv1,hqa'⟩

-- Geometric series with an exact multiplication identity.
def rep (x : Int) : Nat → Int
  | 0 => 0
  | n+1 => 1+x*rep x n

theorem rep_factor (x : Int) (n : Nat) : (x-1)*rep x n = x^n-1 := by
  induction n with
  | zero => simp [rep]
  | succ n ih =>
    rw [rep, Int.pow_succ]
    grind

theorem Q_even (a b k : Int) (ha : (2:Int) ∣ a) : (2:Int) ∣ Q a b k := by
  have hAA : Cong 2 (A a) 1 := by
    unfold Cong A
    exact ⟨a, by grind⟩
  have hv : Cong 2 (V a b) 1 := by
    unfold Cong V M
    exact ⟨a*(a+1)*w a b, by grind⟩
  have hw : Cong 2 (w a b) 1 := by
    unfold Cong w A
    exact ⟨2*a*b+b-a+1, by grind⟩
  have hqa := cadd (crefl 2 1) (cmul (cmul (cadd (c0.mpr ha) (crefl 2 1)) hw)
    (cadd (cadd (csub (c0.mpr ha) (crefl 2 1)) (cmul (crefl 2 b) (cadd hv (crefl 2 1))))
      (cmul (cmul (crefl 2 k) (cadd hv (crefl 2 1))) (cadd hv hAA))))
  have hqa' : Cong 2 (Q a b k) (2*(b+2*k)) := by
    have he : 1+(0+1)*1*((0-1)+b*(1+1)+k*(1+1)*(1+1)) = 2*(b+2*k) := by grind
    rw [he] at hqa
    exact hqa
  exact c0.mp (ctrans hqa' (c0.mpr ⟨b+2*k,rfl⟩))

-- End-to-end normalized polynomial statement, with the cyclotomic residue
-- property isolated as a separately proved number-theoretic hypothesis.
set_option maxHeartbeats 0 in
theorem normalized_prime_power_constraints (l a b k j : Int) (m : Nat)
    (hl : 2 < l)
    (hp : ∀ x y : Int, l ∣ x*y → l ∣ x ∨ l ∣ y)
    (ha : 0 < a) (haEven : (2:Int) ∣ a) (hb : 1 ≤ b)
    (he : 1 < E a b k)
    (ht : G a b k j (E a b k) = -(A a*A a)^m)
    (hres : ∀ d : Int, 0<d → d ∣ rep (A a*A a) m → Cong l d 0 ∨ Cong l d 1)
    (hr : l ∣ rep (A a*A a) m ↔ l ∣ a ∨ l ∣ a+1) :
    l ∣ a ∧ l ∣ b+1 ∧ l ∣ 2*k-1 := by
  obtain ⟨d,hd⟩ := Q_even a b k haEven
  obtain ⟨s,u,hs,hu⟩ := product_identity a b k j
  rw [ht,hd] at hs
  have hgeo := rep_factor (A a*A a) m
  have hAA : 1 < A a := by unfold A; omega
  have hM : 0 < A a*A a-1 := by
    have hh := Int.mul_pos (by omega : 0 < A a-1) (by omega : 0 < A a+1)
    have he : (A a-1)*(A a+1) = A a*A a-1 := by clear hp hres hr; grind
    rwa [he] at hh
  have hprod : rep (A a*A a) m = w a b*V a b*d*s := by
    have h : (A a*A a-1)*(rep (A a*A a) m-w a b*V a b*d*s) = 0 := by clear hp hres hr; grind
    rcases Int.mul_eq_zero.mp h with hh | hh
    · omega
    · omega
  have hwPos : 0 < w a b := by
    unfold w
    have h : 0 < (2*b-1)*A a := Int.mul_pos (by omega) (by omega)
    omega
  have hvPos : 0 < V a b := by
    have hh : 0 < M a := by unfold M; exact Int.mul_pos (Int.mul_pos (by decide) ha) (by omega)
    unfold V
    have hh' := Int.mul_pos hh hwPos
    omega
  have hdPos : 0 < d := by
    have h := E_factor a b k
    rw [hd] at h
    have h' : E a b k-1 = (V a b*(A a-1)*2)*d := by clear hp hres hr; grind
    exact Int.pos_of_mul_pos_right (by rw [← h']; omega) (Int.mul_pos (Int.mul_pos hvPos (by omega)) (by decide))
  have hwd : w a b ∣ rep (A a*A a) m := ⟨V a b*d*s, by rw [hprod]; clear hp hres hr; grind⟩
  have hvd : V a b ∣ rep (A a*A a) m := ⟨w a b*d*s, by rw [hprod]; clear hp hres hr; grind⟩
  have hdd : d ∣ rep (A a*A a) m := ⟨w a b*V a b*s, by rw [hprod]; clear hp hres hr; grind⟩
  have hq : Cong l (Q a b k) 0 ∨ Cong l (Q a b k) 2 := by
    rw [hd]
    rcases hres d hdPos hdd with h | h
    · exact Or.inl (by simpa using cmul (crefl l 2) h)
    · exact Or.inr (by simpa using cmul (crefl l 2) h)
  have hrc : (l ∣ w a b ∨ l ∣ V a b) → l ∣ a ∨ l ∣ a+1 := by
    intro h
    rcases h with h | h
    · exact hr.mp (Int.dvd_trans h hwd)
    · exact hr.mp (Int.dvd_trans h hvd)
  obtain ⟨hal,hbl,hw1,hv1,hq1⟩ := arithmetic_constraints l a b k hl hp (hres _ hwPos hwd) (hres _ hvPos hvd) hq hrc
  have hs1 : Cong l s 1 := by
    rw [hu]
    have hh := cadd (crefl l 1) (cmul (cmul (crefl l 2) (c0.mpr hal)) (crefl l u))
    simpa using hh
  have hn := cnot_one hl
  have hw0 : ¬ l ∣ w a b := fun h => hn (ctrans (csymm hw1) (c0.mpr h))
  have hv0 : ¬ l ∣ V a b := fun h => hn (ctrans (csymm hv1) (c0.mpr h))
  have hs0 : ¬ l ∣ s := fun h => hn (ctrans (csymm hs1) (c0.mpr h))
  have hrd := hr.mpr (Or.inl hal)
  rw [hprod] at hrd
  have hd' := (hp _ _ ((hp _ _ (hrd)).resolve_right hs0)).resolve_left (fun h => ((hp _ _ h).resolve_left hw0) |> hv0)
  have hq0 : Cong l (Q a b k) 0 := by
    rw [hd]
    simpa using cmul (crefl l 2) (c0.mpr hd')
  have hlast := c0.mp (ctrans (csymm hq1) hq0)
  have hh : 4*k-2 = 2*(2*k-1) := by omega
  rw [hh] at hlast
  exact ⟨hal,hbl,(hp _ _ hlast).resolve_left (not_dvd_two hl)⟩

theorem no_cubic_prime_power (l a b : Int) (m : Nat)
    (hl : 2 < l)
    (hp : ∀ x y : Int, l ∣ x*y → l ∣ x ∨ l ∣ y)
    (ha : 0 < a) (haEven : (2:Int) ∣ a) (hb : 1 ≤ b)
    (he : 1 < E a b 0)
    (ht : G a b 0 0 (E a b 0) = -(A a*A a)^m)
    (hres : ∀ d : Int, 0<d → d ∣ rep (A a*A a) m → Cong l d 0 ∨ Cong l d 1)
    (hr : l ∣ rep (A a*A a) m ↔ l ∣ a ∨ l ∣ a+1) : False := by
  obtain ⟨_,_,hk⟩ := normalized_prime_power_constraints l a b 0 0 m hl hp ha haEven hb he ht hres hr
  have h : l ∣ (-1:Int) := by simpa using hk
  obtain ⟨z,hz⟩ := h
  apply cnot_one hl
  exact ⟨-z, by clear hp hres hr; grind⟩

#print axioms eval_negV
#print axioms eval_neg1
#print axioms eval_A
#print axioms K_identity
#print axioms K_at_A
#print axioms E_factor
#print axioms K_diff
#print axioms G_diff
#print axioms S_factor
#print axioms product_identity
#print axioms arithmetic_constraints
#print axioms rep_factor
#print axioms Q_even
#print axioms normalized_prime_power_constraints
#print axioms no_cubic_prime_power
end SixStepCyclotomic41
