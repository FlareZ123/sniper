import Std

/- Agent 16, exact first-zero orbit spectrum for powers of two.
   Integer-polynomial syntax represents all Z[X], no degree bound. -/
namespace OrbitPeriod16
inductive P where
  | c : Int → P
  | x : P
  | add : P → P → P
  | mul : P → P → P

def ev : P → Int → Int
  | .c a, _ => a
  | .x, t => t
  | .add p q, t => ev p t + ev q t
  | .mul p q, t => ev p t * ev q t

def sub (p q : P) := P.add p (.mul (.c (-1)) q)
def affine (a b : Int) := P.add (.mul (.c a) .x) (.c b)
@[simp] theorem ev_sub (p q : P) (t : Int) : ev (sub p q) t = ev p t - ev q t := by simp [sub, ev]; omega
@[simp] theorem ev_affine (a b t : Int) : ev (affine a b) t = a*t+b := rfl

def comp (p q : P) : P := match p with
  | .c a => .c a
  | .x => q
  | .add a b => .add (comp a q) (comp b q)
  | .mul a b => .mul (comp a q) (comp b q)
@[simp] theorem ev_comp (p q : P) (t : Int) : ev (comp p q) t = ev p (ev q t) := by
  induction p <;> simp [comp, ev, *]

def quo (p : P) (a : Int) : P := match p with
  | .c _ => .c 0
  | .x => .c 1
  | .add p q => .add (quo p a) (quo q a)
  | .mul p q => .add (.mul (quo p a) q) (.mul (.c (ev p a)) (quo q a))

theorem diff_factor (p : P) (a t : Int) : ev p t - ev p a = (t-a)*ev (quo p a) t := by
  induction p with
  | c v => simp [ev, quo]
  | x => simp [ev, quo]
  | add p q hp hq => simp only [ev, quo]; grind
  | mul p q hp hq => simp only [ev, quo]; grind

theorem congr (p : P) {d a b : Int} (h : d ∣ a-b) : d ∣ ev p a - ev p b := by
  rw [diff_factor]; exact Int.dvd_mul_of_dvd_left h

theorem two_root (p : P) {a b t : Int} (hab : a ≠ b) (ha : ev p a = 0) (hb : ev p b = 0) :
    (t-a)*(t-b) ∣ ev p t := by
  have h := diff_factor p a b
  rw [ha,hb,Int.sub_self] at h
  have hz : ev (quo p a) b = 0 := (Int.mul_eq_zero.mp h.symm).resolve_left (by omega)
  have h1 := diff_factor p a t
  have h2 := diff_factor (quo p a) b t
  rw [ha,Int.sub_zero] at h1
  rw [hz,Int.sub_zero] at h2
  refine ⟨ev (quo (quo p a) b) t, ?_⟩
  grind

theorem two_affine (p : P) (a b x y t : Int) (hxy : x ≠ y)
    (hx : ev p x = a*x+b) (hy : ev p y = a*y+b) :
    (t-x)*(t-y) ∣ ev p t-(a*t+b) := by
  simpa using two_root (sub p (affine a b)) (t:=t) hxy (by simp [hx]) (by simp [hy])

def orbit (p : P) (r : Int) : Nat → Int
  | 0 => r
  | n+1 => ev p (orbit p r n)

def power (p : P) : Nat → P
  | 0 => .x
  | n+1 => comp p (power p n)
@[simp] theorem ev_power (p : P) (n : Nat) (r : Int) : ev (power p n) r = orbit p r n := by
  induction n <;> simp [power, orbit, ev, *]

theorem orbit_add (p : P) (r : Int) (m n : Nat) : orbit p r (m+n) = orbit p (orbit p r m) n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change ev p (orbit p r (m+n))=ev p (orbit p (orbit p r m) n)
    rw [ih]

theorem orbit_congr (p : P) {d a b : Int} (h : d ∣ a-b) (n : Nat) :
    d ∣ orbit p a n - orbit p b n := by
  rw [← ev_power, ← ev_power]
  exact congr _ h

theorem orbit_power (p : P) (l t : Nat) (r : Int) : orbit (power p l) r t = orbit p r (l*t) := by
  induction t with
  | zero => simp [orbit]
  | succ t ih => rw [orbit,ih,ev_power,Nat.mul_succ,orbit_add]

def First (p : P) (r : Int) (m : Nat) : Prop :=
    0 < m ∧ orbit p r m = 0 ∧ ∀ i, i < m → orbit p r i ≠ 0

theorem sub_first (p : P) (l t : Nat) (r : Int) (hl : 0 < l)
    (h : First p r (l*t)) : First (power p l) r t := by
  refine ⟨by cases t with | zero => exact False.elim (Nat.not_lt_zero 0 h.1) | succ t => omega, by rw [orbit_power]; exact h.2.1, ?_⟩
  intro i hi
  rw [orbit_power]
  exact h.2.2 _ (Nat.mul_lt_mul_of_pos_left hi hl)

theorem step_dvd_orbit (p : P) (x : Int) (n : Nat) : (ev p x-x) ∣ (orbit p x n-x) := by
  induction n with
  | zero => simp [orbit]
  | succ n ih =>
    have h := congr p ih
    have h' := Int.dvd_add h (Int.dvd_refl (ev p x-x))
    have he : ev p (orbit p x n)-ev p x+(ev p x-x)=orbit p x (n+1)-x := by simp [orbit]; omega
    rwa [he] at h'

theorem step_dvd (p : P) (x : Int) (n : Nat) (h : orbit p x n=0) : (ev p x-x) ∣ x := by
  simpa [h,Int.dvd_neg] using step_dvd_orbit p x n

theorem step_bounds (p : P) (x : Int) (n : Nat) (hx : 0<x) (h : orbit p x n=0) :
    0 ≤ ev p x ∧ ev p x ≤ 2*x := by
  have hd := Int.natAbs_dvd_natAbs.mpr (step_dvd p x n h)
  have hle := Nat.le_of_dvd (Int.natAbs_pos.mpr (by omega : x≠0)) hd
  omega

theorem tail_hit (p : P) (r : Int) (m i : Nat) (h : orbit p r m=0) (hi : i≤m) :
    orbit p (orbit p r i) (m-i)=0 := by
  rw [← orbit_add, Nat.add_sub_of_le hi, h]

theorem positive_before (p : P) (r : Int) (m : Nat) (hr : 0<r) (h : First p r m) :
    ∀ i, i<m → 0<orbit p r i := by
  intro i hi
  induction i with
  | zero => simpa [orbit] using hr
  | succ i ih =>
    have hb := step_bounds p (orbit p r i) (m-i) (ih (by omega)) (tail_hit p r m i h.2.1 (by omega))
    have hn := h.2.2 (i+1) hi
    simp only [orbit] at hn ⊢
    omega

theorem fixed_iter (p : P) (x : Int) (n : Nat) (h : ev p x=x) : orbit p x n=x := by
  induction n <;> simp [orbit, *]

theorem distinct_before (p : P) (r : Int) (m i j : Nat) (h : First p r m)
    (hij : i<j) (hjm : j≤m) : orbit p r i ≠ orbit p r j := by
  intro he
  have ht := tail_hit p r m j h.2.1 hjm
  rw [← he, ← orbit_add] at ht
  exact h.2.2 _ (by omega) ht

theorem lower_divides_orbit (p : P) {d : Int} (h : d ∣ ev p 0) :
    ∀ n : Nat, ∀ {x : Int}, d ∣ x → d ∣ orbit p x n := by
  intro n x hx
  induction n with
  | zero => exact hx
  | succ n ih =>
    have hc := congr p (show d ∣ orbit p x n - 0 by simpa using ih)
    have hs := Int.dvd_add hc h
    simpa [orbit] using hs

theorem preserves_multiples (p : P) {r : Int} (h : r ∣ ev p r) : r ∣ ev p 0 := by
  have hd := congr p (show r ∣ r-0 by simp)
  have hs := Int.dvd_sub h hd
  have he : ev p r-(ev p r-ev p 0)=ev p 0 := by omega
  rwa [he] at hs

theorem mul_coef_bounds {r c v : Int} (hr : 0<r) (hv : 0<v) (h : v=r*c) (b : Int) (hb : v≤r*b) : 0<c ∧ c≤b := by
  constructor
  · by_cases hc : 0<c
    · exact hc
    have H := Int.mul_nonpos_of_nonneg_of_nonpos (show 0≤r by omega) (show c≤0 by omega)
    omega
  · apply (Int.mul_le_mul_left hr).mp
    omega

theorem near_multiple_zero {d z B : Int} (hd : 0<d) (h : d∣z) (hB : B<d)
    (hz1 : -B≤z) (hz2 : z≤B) : z=0 := by
  by_cases hz : z=0
  · exact hz
  have hL := Nat.le_of_dvd (Int.natAbs_pos.mpr hz) (Int.natAbs_dvd_natAbs.mpr h)
  have he := Int.natAbs_of_nonneg (show 0≤d by omega)
  omega

theorem affine1_gap (r k : Int) (hr : 3≤r) (hk : 3≤k) :
    (k+1)*r < (k*r-r)*(k*r-2*r) := by
  have A : 0<(k-1)*r := Int.mul_pos (by omega) (by omega)
  have B : r≤(k-2)*r := by
    have H := Int.mul_le_mul_of_nonneg_right (show 1≤k-2 by omega) (show 0≤r by omega)
    simpa using H
  have H := Int.mul_le_mul_of_nonneg_left B (show 0≤(k-1)*r by omega)
  have J := Int.mul_lt_mul_of_pos_left (show 2<r by omega) A
  have K := Int.mul_le_mul_of_nonneg_right (show k+1≤2*(k-1) by omega) (show 0≤r by omega)
  have e1 : (k-1)*r*2=2*(k-1)*r := by grind
  have e2 : (k*r-r)*(k*r-2*r)=(k-1)*r*((k-2)*r) := by grind
  omega

theorem affine2_gap (r k : Int) (hr : 3≤r) (hk : 4≤k) :
    2*(k*r) < (k*r-r)*(k*r-2*r) := by
  have A : 0<(k-1)*r := Int.mul_pos (by omega) (by omega)
  have B : 2*r≤(k-2)*r := Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
  have H := Int.mul_le_mul_of_nonneg_left B (show 0≤(k-1)*r by omega)
  have J := Int.mul_lt_mul_of_pos_left (show 4<2*r by omega) A
  have K := Int.mul_le_mul_of_nonneg_right (show 2*k≤4*(k-1) by omega) (show 0≤r by omega)
  have e1 : (k-1)*r*4=4*(k-1)*r := by grind
  have e2 : (k*r-r)*(k*r-2*r)=(k-1)*r*((k-2)*r) := by grind
  have e3 : 2*k*r=2*(k*r) := by grind
  omega

theorem affine1_next (p : P) (r k : Int) (hr : 3≤r) (hk : 3≤k)
    (h1 : ev p r=2*r) (h2 : ev p (2*r)=3*r) (n : Nat) (hn : orbit p (k*r) n=0) :
    ev p (k*r)=(k+1)*r := by
  have hb := step_bounds p (k*r) n (Int.mul_pos (by omega) (by omega)) hn
  have hA := two_affine p 1 r r (2*r) (k*r) (by omega) (by omega) (by omega)
  have he : ev p (k*r)-(1*(k*r)+r)=ev p (k*r)-(k+1)*r := by grind
  rw [he] at hA
  have hgap := affine1_gap r k hr hk
  have hB : 0<(k+1)*r := Int.mul_pos (by omega) (by omega)
  have hC : (k-1)*r>0 := Int.mul_pos (by omega) (by omega)
  have he' : (k+1)*r=k*r+r := by grind
  have hz : ev p (k*r)-(k+1)*r=0 := near_multiple_zero (by omega) hA hgap (by omega) (by omega)
  omega

theorem affine2_next (p : P) (r k : Int) (hr : 3≤r) (hk : 4≤k)
    (h1 : ev p r=2*r) (h2 : ev p (2*r)=4*r) (n : Nat) (hn : orbit p (k*r) n=0) :
    ev p (k*r)=2*(k*r) := by
  have hb := step_bounds p (k*r) n (Int.mul_pos (by omega) (by omega)) hn
  have hA := two_affine p 2 0 r (2*r) (k*r) (by omega) (by omega) (by omega)
  simp only [Int.add_zero] at hA
  have hgap := affine2_gap r k hr hk
  have hB : 0<k*r := Int.mul_pos (by omega) (by omega)
  have hz : ev p (k*r)-2*(k*r)=0 := near_multiple_zero (by omega) hA hgap (by omega) (by omega)
  omega

/- A first-zero orbit sampled at successive returns modulo its start has
   at most two steps as soon as the start is >=3.  This is source-independent. -/
theorem return_length_le_two (p : P) (r : Int) (m : Nat) (hr : 3≤r)
    (h : First p r m) (hmul : r ∣ ev p r) : m≤2 := by
  by_cases hm : m≤2
  · exact hm
  exfalso
  have hm3 : 2<m := by omega
  have hmult := lower_divides_orbit p (preserves_multiples p hmul)
  have b1 := step_bounds p r m (by omega) h.2.1
  obtain ⟨c,hc⟩ := hmul
  have hp := positive_before p r m (by omega) h 1 (by omega)
  change 0<ev p r at hp
  have hcB := mul_coef_bounds (by omega) hp hc 2 (by omega)
  have hne : ev p r ≠ r := by
    intro he
    have hh := fixed_iter p r m he
    have hz := h.2.1
    omega
  have hc2 : c=2 := by
    have H : c=1 ∨ c=2 := by omega
    rcases H with H|H
    · rw [H,Int.mul_one] at hc
      exact False.elim (hne hc)
    · exact H
  have h1 : ev p r=2*r := by rw [hc,hc2,Int.mul_comm]
  have ho1 : orbit p r 1=2*r := h1
  have b2 := step_bounds p (2*r) (m-1) (by omega) (by simpa [ho1] using tail_hit p r m 1 h.2.1 (by omega))
  have h2mul := hmult 2 (show r∣r by simp)
  have ho2 : orbit p r 2=ev p (2*r) := by simp [orbit, h1]
  rw [ho2] at h2mul
  obtain ⟨d,hd⟩ := h2mul
  have hp2 := positive_before p r m (by omega) h 2 hm3
  rw [ho2] at hp2
  have hdB := mul_coef_bounds (by omega) hp2 hd 4 (by omega)
  have d1 : d≠1 := by
    intro hD
    have he : orbit p r 0=orbit p r 2 := by rw [ho2,hd,hD]; simp [orbit]
    exact distinct_before p r m 0 2 h (by omega) (by omega) he
  have d2 : d≠2 := by
    intro hD
    have he : orbit p r 1=orbit p r 2 := by rw [ho1,ho2,hd,hD]; omega
    exact distinct_before p r m 1 2 h (by omega) (by omega) he
  have cases : d=3 ∨ d=4 := by omega
  rcases cases with hc3|hc4
  · have h2 : ev p (2*r)=3*r := by rw [hd,hc3]; omega
    have all : ∀ i : Nat, i≤m → orbit p r i=(↑i+1)*r := by
      intro i hi
      induction i with
      | zero => simp [orbit]
      | succ i ih =>
        have hi' := ih (by omega)
        rw [orbit,hi']
        by_cases H0 : i=0
        · simpa [H0] using h1
        by_cases H1 : i=1
        · simpa [H1] using h2
        have ht := tail_hit p r m i h.2.1 (by omega)
        rw [hi'] at ht
        have hk := affine1_next p r (↑i+1) hr (by omega) h1 h2 (m-i) ht
        simpa [Int.natCast_succ,Int.add_assoc] using hk
    have he := all m (Nat.le_refl _)
    rw [h.2.1] at he
    have H : 0<(↑m+1)*r := Int.mul_pos (by omega) (by omega)
    omega
  · have h2 : ev p (2*r)=4*r := by rw [hd,hc4]; omega
    have all : ∀ i : Nat, i≤m → orbit p r i=(2:Int)^i*r := by
      intro i hi
      induction i with
      | zero => simp [orbit]
      | succ i ih =>
        have hi' := ih (by omega)
        rw [orbit,hi']
        by_cases H0 : i=0
        · simpa [H0] using h1
        by_cases H1 : i=1
        · simpa [H1] using h2
        have hK : (4:Int)≤(2:Int)^i := by
          have ht := Nat.pow_le_pow_right (n:=2) (by decide) (show 2≤i by omega)
          have hcast := Int.ofNat_le.mpr ht
          simpa using hcast
        have ht := tail_hit p r m i h.2.1 (by omega)
        rw [hi'] at ht
        have hk := affine2_next p r ((2:Int)^i) hr hK h1 h2 (m-i) ht
        rw [hk,Int.pow_succ]; grind
    have he := all m (Nat.le_refl _)
    rw [h.2.1] at he
    have hpos : 0 < (2:Int)^m := Int.pow_pos (by decide)
    have H := Int.mul_pos hpos (show 0<r by omega)
    omega


theorem dvd_iff_diff {d a b : Int} (h : d∣a-b) : (d∣a) ↔ (d∣b) := by
  constructor
  · intro ha
    have H := Int.dvd_sub ha h
    have e : a-(a-b)=b := by omega
    rwa [e] at H
  · intro hb
    have H := Int.dvd_add h hb
    have e : a-b+b=a := by omega
    rwa [e] at H

theorem orbit_dvd_iff (p : P) {d a b : Int} (h : d∣a-b) (n : Nat) :
    (d∣orbit p a n) ↔ (d∣orbit p b n) := dvd_iff_diff (orbit_congr p h n)

theorem two_fibre {d x : Int} (_hd : 0<d) (h : d∣x) :
    (2*d∣x) ∨ (2*d∣x-d) := by
  obtain ⟨c,hc⟩ := h
  have H : c % 2=0 ∨ c % 2=1 := by omega
  rcases H with H|H
  · left
    obtain ⟨z,hz⟩ := Int.dvd_of_emod_eq_zero H
    exact ⟨z,by rw [hc,hz]; grind⟩
  · right
    have H' : (c-1)%2=0 := by omega
    obtain ⟨z,hz⟩ := Int.dvd_of_emod_eq_zero H'
    have he : c=1+2*z := by omega
    exact ⟨z,by rw [hc,he]; grind⟩

theorem not_dvd_half {d : Int} (hd : 0<d) : ¬2*d∣d := by
  intro h
  have H := Int.le_of_dvd hd h
  omega

theorem double_period (p : P) (d : Int) (hd : 0<d) (hlo : d∣ev p 0)
    (t : Nat) (ht : 0<t) (hret : 2*d∣orbit p 0 t) :
    (∀ n : Nat, 2*d∣orbit p 0 n) ∨ (∀ n : Nat, (2*d∣orbit p 0 n) ↔ 2∣n) := by
  by_cases h0 : 2*d∣ev p 0
  · left
    intro n
    exact lower_divides_orbit p h0 n (Int.dvd_zero _)
  right
  have hf0 : 2*d∣ev p 0-d := (two_fibre hd hlo).resolve_left h0
  have hdvd : d∣ev p d := by
    have h := congr p (show d∣d-0 by simp)
    exact (dvd_iff_diff h).mpr hlo
  have h1 : 2*d∣ev p d := by
    by_cases h1 : 2*d∣ev p d
    · exact h1
    have hf1 : 2*d∣ev p d-d := (two_fibre hd hdvd).resolve_left h1
    have H : ∀ n : Nat, 2*d∣orbit p 0 (n+1)-d := by
      intro n
      induction n with
      | zero => exact hf0
      | succ n ih =>
        have h := congr p ih
        have hs := Int.dvd_add h hf1
        have he : ev p (orbit p 0 (n+1))-ev p d+(ev p d-d)=orbit p 0 (n+1+1)-d := by simp [orbit]; omega
        rwa [he] at hs
    have Ht := H (t-1)
    have he : t-1+1=t := by omega
    rw [he] at Ht
    exact False.elim (not_dvd_half hd ((dvd_iff_diff Ht).mp hret))
  have h2 : 2*d∣ev (power p 2) 0 := by
    rw [ev_power]
    change 2*d∣ev p (ev p 0)
    exact (dvd_iff_diff (congr p hf0)).mpr h1
  have evens : ∀ n : Nat, 2*d∣orbit p 0 (2*n) := by
    intro n
    rw [← orbit_power]
    exact lower_divides_orbit (power p 2) h2 n (Int.dvd_zero _)
  intro n
  by_cases hn : 2∣n
  · obtain ⟨j,hj⟩ := hn
    rw [hj]
    exact ⟨fun _ => Nat.dvd_mul_right _ _, fun _ => evens j⟩
  · have he : n=2*(n/2)+1 := by omega
    have hdiff := congr p (show 2*d∣orbit p 0 (2*(n/2))-0 by simpa using evens (n/2))
    have hno : ¬2*d∣orbit p 0 n := by
      rw [he]
      change ¬2*d∣ev p (orbit p 0 (2*(n/2)))
      exact fun h => h0 ((dvd_iff_diff hdiff).mp h)
    exact ⟨fun h=>False.elim (hno h), fun h=>False.elim (hn h)⟩

theorem pow2_return (p : P) (v m : Nat) (hm : 0<m)
    (hret : (2:Int)^v∣orbit p 0 m) :
    ∃ k : Nat, k≤v ∧ ∀ n : Nat, ((2:Int)^v∣orbit p 0 n) ↔ (2:Nat)^k∣n := by
  induction v with
  | zero => exact ⟨0,by omega,by intro n; simp⟩
  | succ v ih =>
    let d : Int := (2:Int)^v
    have hd : 0<d := Int.pow_pos (by decide)
    have heq : (2:Int)^(v+1)=2*d := by simp [d,Int.pow_succ,Int.mul_comm]
    have hret' : 2*d∣orbit p 0 m := by rwa [heq] at hret
    have hlo : d∣orbit p 0 m := Int.dvd_trans (Int.dvd_mul_left 2 d) hret'
    obtain ⟨k,hk,hper⟩ := ih hlo
    let l : Nat := 2^k
    have hl : 0<l := Nat.pow_pos (by decide)
    have hml : l∣m := (hper m).mp hlo
    obtain ⟨t,ht⟩ := hml
    have htpos : 0<t := by cases t with | zero => simp at ht; omega | succ _ => omega
    let g := power p l
    have hgl : d∣ev g 0 := by
      simp only [g,ev_power]
      exact (hper l).mpr (Nat.dvd_refl _)
    have hgret : 2*d∣orbit g 0 t := by
      simp only [g,orbit_power]
      rwa [ht] at hret'
    rcases double_period g d hd hgl t htpos hgret with H|H
    · refine ⟨k,by omega,?_⟩
      intro n
      rw [heq]
      constructor
      · intro hn
        exact (hper n).mp (Int.dvd_trans (Int.dvd_mul_left 2 d) hn)
      · intro hn
        obtain ⟨z,hz⟩ := hn
        have h := H z
        simpa [g,orbit_power,← hz,l] using h
    · refine ⟨k+1,by omega,?_⟩
      intro n
      rw [heq,Nat.pow_succ]
      change (2*d∣orbit p 0 n) ↔ l*2∣n
      constructor
      · intro hn
        have hnl : l∣n := (hper n).mp (Int.dvd_trans (Int.dvd_mul_left 2 d) hn)
        obtain ⟨z,hz⟩ := hnl
        have hh : 2*d∣orbit g 0 z := by simpa [g,orbit_power,← hz] using hn
        rw [hz]
        exact (Nat.mul_dvd_mul_iff_left hl).mpr ((H z).mp hh)
      · intro hn
        obtain ⟨z,hz⟩ := hn
        have hh : 2*d∣orbit g 0 (2*z) := (H (2*z)).mpr (Nat.dvd_mul_right 2 z)
        rw [hz]
        simpa [g,orbit_power,Nat.mul_assoc] using hh


theorem two_hit_values (p : P) (r : Int) (hr : 0<r) (h : First p r 2)
    (hmul : r∣ev p r) : ev p r=2*r ∧ ev p (2*r)=0 := by
  have hb := step_bounds p r 2 hr h.2.1
  have hp := positive_before p r 2 hr h 1 (by decide)
  change 0<ev p r at hp
  obtain ⟨c,hc⟩ := hmul
  have hcB := mul_coef_bounds hr hp hc 2 (by omega)
  have he : c=1 ∨ c=2 := by omega
  have h1 : ev p r=2*r := by
    rcases he with he|he
    · have hfix : ev p r=r := by simpa [he] using hc
      have H := fixed_iter p r 2 hfix
      have hz := h.2.1
      omega
    · rw [hc,he,Int.mul_comm]
  refine ⟨h1,?_⟩
  have hz := h.2.1
  change ev p (ev p r)=0 at hz
  rwa [h1] at hz

/- The maximal two-power period cannot be followed by a second exact
   r-multiple step.  The half-modulus residue is fixed by the return map,
   whereas its two-point interpolation forces it to be sent to 0 modulo r. -/
theorem maximal_period_no_double (p : P) (w : Nat)
    (hper : ∀ n : Nat, ((2:Int)^(w+2)∣orbit p 0 n) ↔ (2:Nat)^(w+2)∣n)
    (h : First (power p ((2:Nat)^(w+2))) ((2:Int)^(w+2)) 2) : False := by
  let d : Int := (2:Int)^(w+1)
  let r : Int := (2:Int)^(w+2)
  let dN : Nat := (2:Nat)^(w+1)
  let l : Nat := (2:Nat)^(w+2)
  let g := power p l
  have hd : 0<d := Int.pow_pos (by decide)
  have hrd : r=2*d := by simp [r,d,Int.pow_succ,Int.mul_comm]
  have hr : 0<r := by omega
  have hdN : (dN:Int)=d := by simp [dN,d]
  have hlN : (l:Int)=r := by simp [l,r]
  have hretL : r∣orbit p 0 l := (hper l).mpr (Nat.dvd_refl _)
  have hretLower : d∣orbit p 0 l := by
    rw [hrd] at hretL
    exact Int.dvd_trans (Int.dvd_mul_left 2 d) hretL
  obtain ⟨k,hk,hlo⟩ := pow2_return p (w+1) l (Nat.pow_pos (by decide)) hretLower
  have hhalfLower : d∣orbit p 0 dN := (hlo dN).mpr (Nat.pow_dvd_pow 2 hk)
  have hhalfNot : ¬r∣orbit p 0 dN := by
    intro H
    have H' := (hper dN).mp H
    have hl : 0<dN := Nat.pow_pos (by decide)
    have hb := Nat.le_of_dvd hl H'
    omega
  have hhalf : r∣orbit p 0 dN-d := by
    rw [hrd] at hhalfNot ⊢
    exact (two_fibre hd hhalfLower).resolve_left hhalfNot
  have hgMul : r∣ev g r := by
    simp only [g,ev_power]
    exact (orbit_dvd_iff p (show r∣r-0 by simp) l).mpr hretL
  have hv := two_hit_values g r hr h hgMul
  have hFixOrbit : r∣ev g (orbit p 0 dN)-orbit p 0 dN := by
    have H := orbit_congr p (show r∣orbit p 0 l-0 by simpa using hretL) dN
    rw [← orbit_add,Nat.add_comm,orbit_add] at H
    simpa [g] using H
  have hFixHalf : r∣ev g d-d := by
    have H := congr g hhalf
    have H' := Int.dvd_sub hFixOrbit H
    have H'' := Int.dvd_add H' hhalf
    have he : ev g (orbit p 0 dN)-orbit p 0 dN-(ev g (orbit p 0 dN)-ev g d)+(orbit p 0 dN-d)=ev g d-d := by omega
    rwa [he] at H''
  have hA := two_affine g (-2) (4*r) r (2*r) d (by omega) (by have := hv.1; omega) (by have := hv.2; omega)
  have hdEven : d=2*(2:Int)^w := by simp [d,Int.pow_succ,Int.mul_comm]
  have hFactor : r∣(d-r)*(d-2*r) := by
    refine ⟨3*(2:Int)^w,?_⟩
    rw [hrd,hdEven]
    grind
  have H := Int.dvd_trans hFactor hA
  have he : ev g d-((-2)*d+4*r)=ev g d-3*r := by omega
  rw [he] at H
  have hG : r∣ev g d := by
    have H' := Int.dvd_add H (show r∣3*r by exact Int.dvd_mul_left 3 r)
    have he' : ev g d-3*r+3*r=ev g d := by omega
    rwa [he'] at H'
  have H' := Int.dvd_sub hG hFixHalf
  have he' : ev g d-(ev g d-d)=d := by omega
  rw [he',hrd] at H'
  exact not_dvd_half hd H'

theorem power_two_necessary (p : P) (w m : Nat)
    (h : First p ((2:Int)^(w+2)) m) : m∣(2:Nat)^(w+2) := by
  let r : Int := (2:Int)^(w+2)
  have hr : 3≤r := by
    have H : (4:Nat)≤(2:Nat)^(w+2) := Nat.pow_le_pow_right (by decide : 0 < (2:Nat)) (by omega : 2≤w+2)
    have H' := Int.ofNat_le.mpr H
    simpa [r] using Int.le_trans (by decide : (3:Int)≤4) H'
  have hret : r∣orbit p 0 m := (orbit_dvd_iff p (show r∣r-0 by simp) m).mp (by rw [h.2.1]; exact Int.dvd_zero _)
  obtain ⟨k,hk,hper⟩ := pow2_return p (w+2) m h.1 hret
  let l : Nat := 2^k
  have hl : 0<l := Nat.pow_pos (by decide)
  obtain ⟨t,ht⟩ := (hper m).mp hret
  have hsub : First (power p l) r t := by
    have H := h
    rw [ht] at H
    exact sub_first p l t r hl H
  have hretL : r∣orbit p 0 l := (hper l).mpr (Nat.dvd_refl _)
  have hmul : r∣ev (power p l) r := by
    rw [ev_power]
    exact (orbit_dvd_iff p (show r∣r-0 by simp) l).mpr hretL
  have htwo := return_length_le_two (power p l) r t hr hsub hmul
  have htCases : t=1 ∨ t=2 := by have := hsub.1; omega
  rcases htCases with ht1|ht2
  · rw [ht,ht1,Nat.mul_one]
    exact Nat.pow_dvd_pow 2 hk
  · by_cases hk' : k<w+2
    · rw [ht,ht2,← Nat.pow_succ]
      exact Nat.pow_dvd_pow 2 (by omega)
    · have he : k=w+2 := by omega
      have HH := hper
      rw [he] at HH
      dsimp [l] at hsub
      rw [ht2,he] at hsub
      exact False.elim (maximal_period_no_double p w HH hsub)

theorem decrement_orbit (r d : Int) (n : Nat) : orbit (affine 1 (-d)) r n = r-(n:Int)*d := by
  induction n with
  | zero => simp [orbit]
  | succ n ih => simp only [orbit,ih,ev_affine,Int.natCast_succ]; grind

theorem divisor_sufficient (r m : Nat) (hr : 0<r) (hm : 0<m) (hdiv : m∣r) :
    ∃ p : P, First p (r:Int) m := by
  obtain ⟨d,hd⟩ := hdiv
  have hdpos : 0<d := by cases d with | zero => simp at hd; omega | succ _ => omega
  have he : (r:Int)=(m:Int)*(d:Int) := by exact_mod_cast hd
  refine ⟨affine 1 (-(d:Int)),hm,?_,?_⟩
  · rw [decrement_orbit,he,Int.sub_self]
  · intro i hi
    rw [decrement_orbit,he]
    have H := Int.mul_lt_mul_of_pos_right (Int.ofNat_lt.mpr hi) (show (0:Int)<d by omega)
    omega

/- Source-independent, all powers of two >=4.  The exact set of first-zero
   indices is the set of positive divisors of the starting value. -/
theorem power_two_spectrum (w m : Nat) :
    (∃ p : P, First p ((2:Int)^(w+2)) m) ↔ (0<m ∧ m∣(2:Nat)^(w+2)) := by
  constructor
  · rintro ⟨p,h⟩
    exact ⟨h.1,power_two_necessary p w m h⟩
  · rintro ⟨hm,h⟩
    have H := divisor_sufficient ((2:Nat)^(w+2)) m (Nat.pow_pos (by decide : 0 < (2:Nat))) hm h
    simpa using H

#print axioms two_root
#print axioms return_length_le_two
#print axioms pow2_return
#print axioms maximal_period_no_double
#print axioms power_two_spectrum
end OrbitPeriod16
