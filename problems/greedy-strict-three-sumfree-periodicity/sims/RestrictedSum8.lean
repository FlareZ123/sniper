import Std

namespace RestrictedSum8

/-- A sum of exactly k pairwise distinct natural numbers belonging to S. -/
def StrictSumK (S : Nat → Prop) (k n : Nat) : Prop :=
  ∃ l : List Nat, l.length = k ∧ l.Nodup ∧ (∀ x ∈ l, S x) ∧ l.sum = n

def TailPeriodic (S : Nat → Prop) (t p : Nat) : Prop :=
  ∀ n : Nat, t ≤ n → (S n ↔ S (n+p))

/-- Sum of the first k terms of the arithmetic progression b,b+p,... . -/
def ramp (b p : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => ramp b p k + b + k*p

/-- Sorting by decreasing value does not change length, distinctness, membership or sum. -/
theorem sort_desc (l : List Nat) (hn : l.Nodup) :
    ∃ r : List Nat, r.Perm l ∧ r.Pairwise (fun a b => b < a) := by
  let r := l.mergeSort (fun a b => decide (b ≤ a))
  have hp : r.Perm l := List.mergeSort_perm _ _
  have hnd := List.nodup_iff_pairwise_ne.mp (hp.nodup_iff.mpr hn)
  have hs : r.Pairwise (fun a b : Nat => decide (b ≤ a) = true) := by
    exact List.pairwise_mergeSort (le := fun a b : Nat => decide (b ≤ a))
      (by intro a b c hab hbc; simp at hab hbc ⊢; omega)
      (by intro a b; simp; omega) l
  refine ⟨r,hp,(hs.and hnd).imp ?_⟩
  intro a b h
  have hle : b ≤ a := of_decide_eq_true h.1
  omega

/-- If every possible backward shift collides, all summands have a sharp upper envelope. -/
theorem blocked_bound {t p : Nat} (hp : 0 < p) (l : List Nat)
    (hs : l.Pairwise (fun a b => b < a))
    (hb : ∀ x ∈ l, t+p ≤ x → x-p ∈ l) :
    (∀ x ∈ l, x < t+p*l.length) ∧ l.sum ≤ ramp (t+p-1) p l.length := by
  induction l with
  | nil => simp [ramp]
  | cons a l ih =>
    have hpw := List.pairwise_cons.mp hs
    have hb' : ∀ x ∈ l, t+p ≤ x → x-p ∈ l := by
      intro x hx hxt
      have hm := hb x (List.mem_cons_of_mem _ hx) hxt
      rcases List.mem_cons.mp hm with he|hm
      · have hlt := hpw.1 x hx
        omega
      · exact hm
    have h := ih hpw.2 hb'
    have ha : a < t+p*(l.length+1) := by
      rw [Nat.mul_add, Nat.mul_one]
      by_cases hsmall : a < t+p
      · omega
      · have hm := hb a (by simp) (by omega)
        rcases List.mem_cons.mp hm with he|hm
        · omega
        · have hbnd := h.1 (a-p) hm
          omega
    constructor
    · intro x hx
      rw [List.length_cons]
      rcases List.mem_cons.mp hx with he|hm
      · simpa [he] using ha
      · have hlt := hpw.1 x hm
        omega
    · rw [List.length_cons, ramp, List.sum_cons]
      rw [Nat.mul_add,Nat.mul_one] at ha
      have hm : p*l.length = l.length*p := Nat.mul_comm _ _
      omega

/-- A nonempty tuple entirely below t has sum too small to reach the cutoff. -/
theorem low_bound {t p : Nat} (hp : 0 < p) (l : List Nat)
    (hn : l ≠ []) (hs : ∀ x ∈ l, x < t) :
    l.sum+p ≤ ramp (t+p-1) p l.length := by
  induction l with
  | nil => contradiction
  | cons a l ih =>
    have ha := hs a (by simp)
    rw [List.length_cons, ramp, List.sum_cons]
    by_cases he : l=[]
    · subst l
      simp [ramp]
      omega
    · have h := ih he (fun x hx => hs x (List.mem_cons_of_mem _ hx))
      omega

/-- Replacing one summand by a fresh member preserves distinctness and the exact sum. -/
theorem replace_one {S : Nat → Prop} {l : List Nat} {x y : Nat}
    (hn : l.Nodup) (hs : ∀ z ∈ l, S z) (hx : x∈l) (hy : y∉l) (hsy : S y) :
    ∃ r : List Nat, r.length=l.length ∧ r.Nodup ∧ (∀ z∈r, S z) ∧ r.sum+x=l.sum+y := by
  let r := y :: l.erase x
  have hperm := List.perm_cons_erase hx
  have hlen := hperm.length_eq
  have hsum := hperm.sum_nat
  refine ⟨r,?_,?_,?_,?_⟩
  · simpa [r] using hlen.symm
  · apply List.nodup_cons.mpr
    exact ⟨fun hm => hy (List.mem_of_mem_erase hm),hn.erase x⟩
  · intro z hz
    rcases List.mem_cons.mp hz with he|hm
    · simpa [he] using hsy
    · exact hs z (List.mem_of_mem_erase hm)
  · simp [r] at hsum ⊢
    omega

/-- Optimal universal cutoff, with the progression sum expressed recursively. -/
theorem strict_sum_periodic {S : Nat → Prop} {t p k : Nat}
    (hp : 0 < p) (hk : 0 < k) (hS : TailPeriodic S t p) :
    TailPeriodic (StrictSumK S k) (ramp (t+p-1) p k + 1 - p) p := by
  intro n hn
  have hn' : ramp (t+p-1) p k < n+p := by omega
  constructor
  · rintro ⟨l,hl,hnd,hs,hsum⟩
    obtain ⟨r,hperm,hdesc⟩ := sort_desc l hnd
    have hrl : r.length=k := hperm.length_eq.trans hl
    have hrs : r.sum=n := hperm.sum_nat.trans hsum
    have hrnd := hperm.nodup_iff.mpr hnd
    have hrS : ∀ x ∈ r, S x := fun x hx => hs x (hperm.mem_iff.mp hx)
    cases r with
    | nil => simp at hrl; omega
    | cons a r =>
      have hta : t ≤ a := by
        by_cases h : a<t
        · have hsmall : ∀ x∈a::r, x<t := by
            intro x hx
            rcases List.mem_cons.mp hx with he|hm
            · simpa [he] using h
            · have := (List.pairwise_cons.mp hdesc).1 x hm
              omega
          have hb := low_bound hp (a::r) (by simp) hsmall
          rw [hrl,hrs] at hb
          omega
        · omega
      have hfresh : a+p ∉ a::r := by
        intro hm
        rcases List.mem_cons.mp hm with he|hm
        · omega
        · have := (List.pairwise_cons.mp hdesc).1 (a+p) hm
          omega
      obtain ⟨u,hu,hun,hus,hsum'⟩ := replace_one hrnd hrS (by simp : a∈a::r) hfresh ((hS a hta).mp (hrS a (by simp)))
      exact ⟨u,hu.trans hrl,hun,hus,by omega⟩
  · rintro ⟨l,hl,hnd,hs,hsum⟩
    obtain ⟨r,hperm,hdesc⟩ := sort_desc l hnd
    have hrl : r.length=k := hperm.length_eq.trans hl
    have hrs : r.sum=n+p := hperm.sum_nat.trans hsum
    have hrnd := hperm.nodup_iff.mpr hnd
    have hrS : ∀ x ∈ r, S x := fun x hx => hs x (hperm.mem_iff.mp hx)
    have hmove : ∃ x ∈ r, t+p ≤ x ∧ x-p∉r := by
      apply Classical.byContradiction
      intro hno
      have hb : ∀ x∈r, t+p ≤ x → x-p∈r := by
        intro x hx hxt
        by_cases hm : x-p∈r
        · exact hm
        · exact False.elim (hno ⟨x,hx,hxt,hm⟩)
      have hcap := (blocked_bound hp r hdesc hb).2
      rw [hrl,hrs] at hcap
      omega
    obtain ⟨x,hx,hxt,hfresh⟩ := hmove
    have hback : S (x-p) := (hS (x-p) (by omega)).mpr (by simpa [Nat.sub_add_cancel (by omega : p≤x)] using hrS x hx)
    obtain ⟨u,hu,hun,hus,hsum'⟩ := replace_one hrnd hrS hx hfresh hback
    exact ⟨u,hu.trans hrl,hun,hus,by omega⟩

/-- The arithmetic progression that makes the universal cutoff tight. -/
def Ray (b p : Nat) (x : Nat) : Prop := ∃ i : Nat, x=b+i*p

theorem ray_periodic {t p : Nat} (hp : 0 < p) : TailPeriodic (Ray (t+p-1) p) t p := by
  intro x hx
  constructor
  · rintro ⟨i,hi⟩
    exact ⟨i+1,by rw [Nat.add_mul,Nat.one_mul]; omega⟩
  · rintro ⟨i,hi⟩
    cases i with
    | zero => simp at hi; omega
    | succ i =>
      rw [Nat.succ_mul] at hi
      exact ⟨i,by omega⟩

/-- The least sum of k distinct members of a ray is the initial progression sum. -/
theorem ray_lower_sorted {b p : Nat} (_hp : 0 < p) (l : List Nat)
    (hs : l.Pairwise (fun a c => c<a)) (hr : ∀ x∈l, Ray b p x) :
    (∀ a r, l=a::r → b+r.length*p≤a) ∧ ramp b p l.length ≤ l.sum := by
  induction l with
  | nil => simp [ramp]
  | cons a l ih =>
    have hpw := List.pairwise_cons.mp hs
    have h := ih hpw.2 (fun x hx => hr x (List.mem_cons_of_mem _ hx))
    have hmax : b+l.length*p≤a := by
      obtain ⟨i,hi⟩ := hr a (by simp)
      cases l with
      | nil => simp; omega
      | cons c r =>
        have hc := h.1 c r rfl
        obtain ⟨j,hj⟩ := hr c (by simp)
        have hac := hpw.1 c (by simp)
        have hji : j<i := Nat.lt_of_mul_lt_mul_right (by omega : j*p<i*p)
        have hstep := Nat.mul_le_mul_right p (by omega : j+1≤i)
        rw [Nat.add_mul,Nat.one_mul] at hstep
        rw [List.length_cons,Nat.add_mul,Nat.one_mul]
        omega
    refine ⟨?_,?_⟩
    · intro a' r he
      have he' := List.cons.inj he
      simpa [he'.1,he'.2] using hmax
    · rw [List.length_cons,ramp,List.sum_cons]
      omega

theorem ray_lower {b p k n : Nat} (hp : 0 < p) (h : StrictSumK (Ray b p) k n) :
    ramp b p k ≤ n := by
  obtain ⟨l,hl,hn,hr,hsum⟩ := h
  obtain ⟨r,hperm,hdesc⟩ := sort_desc l hn
  have h := (ray_lower_sorted hp r hdesc (fun x hx => hr x (hperm.mem_iff.mp hx))).2
  rw [hperm.length_eq,hl,hperm.sum_nat,hsum] at h
  exact h

def rayList (b p : Nat) : Nat → List Nat
  | 0 => []
  | k+1 => (b+k*p)::rayList b p k

theorem rayList_facts (b p : Nat) (hp : 0 < p) (k : Nat) :
    (rayList b p k).length=k ∧
    (rayList b p k).Nodup ∧
    (∀ x∈rayList b p k, ∃ i<k, x=b+i*p) ∧
    (rayList b p k).sum=ramp b p k := by
  induction k with
  | zero => simp [rayList,ramp]
  | succ k ih =>
    rw [rayList,ramp]
    refine ⟨by simp [ih.1],?_,?_,?_⟩
    · apply List.nodup_cons.mpr
      refine ⟨?_,ih.2.1⟩
      intro hm
      obtain ⟨i,hi,he⟩ := ih.2.2.1 _ hm
      have hlt := Nat.mul_lt_mul_of_pos_right hi hp
      omega
    · intro x hx
      rcases List.mem_cons.mp hx with he|hm
      · exact ⟨k,by omega,he⟩
      · obtain ⟨i,hi,he⟩ := ih.2.2.1 x hm
        exact ⟨i,by omega,he⟩
    · rw [List.sum_cons,ih.2.2.2]
      omega

theorem ray_minimum {b p k : Nat} (hp : 0 < p) : StrictSumK (Ray b p) k (ramp b p k) := by
  obtain ⟨hl,hn,hm,hs⟩ := rayList_facts b p hp k
  exact ⟨rayList b p k,hl,hn,fun x hx => by obtain ⟨i,_,he⟩ := hm x hx; exact ⟨i,he⟩,hs⟩

/-- Whenever the universal threshold is positive, the preceding point can fail.
Together with strict_sum_periodic, this proves universal sharpness. -/
theorem sharpness {t p k : Nat} (hp : 0 < p)
    (hc : p ≤ ramp (t+p-1) p k) :
    let S := Ray (t+p-1) p
    let n := ramp (t+p-1) p k-p
    TailPeriodic S t p ∧ ¬ StrictSumK S k n ∧ StrictSumK S k (n+p) := by
  dsimp
  refine ⟨ray_periodic hp,?_,?_⟩
  · intro h
    have hl := ray_lower hp h
    omega
  · rw [Nat.sub_add_cancel hc]
    exact ray_minimum hp

/-- The recursive ramp is the usual arithmetic-progression sum. -/
theorem ramp_formula (b p k : Nat) :
    2*ramp b p k = 2*k*b + k*(k-1)*p := by
  induction k with
  | zero => simp [ramp]
  | succ k ih =>
    rw [ramp]
    cases k with
    | zero => simp [ramp]
    | succ j =>
      simp only [Nat.succ_sub_one] at ih ⊢
      simp only [Nat.mul_add, Nat.add_mul, Nat.succ_mul, Nat.mul_succ] at ih ⊢
      omega

/-- The sumset period gives a finite exact greedy-recurrence certificate for any arity. -/
theorem finite_certificate {S : Nat → Prop} {g t p k : Nat}
    (hp : 0 < p) (hk : 0 < k) (hS : TailPeriodic S t p)
    (hcheck : ∀ n, g<n → n < max (g+1) (max t (ramp (t+p-1) p k+1-p))+p →
      (S n ↔ ¬ StrictSumK S k n)) :
    ∀ n, g<n → (S n ↔ ¬ StrictSumK S k n) := by
  let B := max (g+1) (max t (ramp (t+p-1) p k+1-p))
  have hBg : g<B := by dsimp [B]; omega
  have hBt : t≤B := by dsimp [B]; omega
  have hBc : ramp (t+p-1) p k+1-p≤B := by dsimp [B]; omega
  have hcheck' : ∀ n, g<n → n<B+p → (S n ↔ ¬ StrictSumK S k n) := hcheck
  have hT := strict_sum_periodic hp hk hS
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro hgn
    by_cases h : n<B+p
    · exact hcheck' n hgn h
    · have hprev := ih (n-p) (by omega) (by omega)
      have h1 := hS (n-p) (by omega)
      have h2 := hT (n-p) (by omega)
      have hstep := h1.symm.trans (hprev.trans (not_congr h2))
      simpa [Nat.sub_add_cancel (by omega : p≤n)] using hstep

/-- The strict sumset recurrence of positive sets is causal as soon as k≥2. -/
theorem summand_lt_sum {l : List Nat} (hpos : ∀ x∈l, 0<x)
    (hlen : 2≤l.length) {x : Nat} (hx : x∈l) : x<l.sum := by
  have hp := List.perm_cons_erase hx
  have hl := hp.length_eq
  have hs := hp.sum_nat
  cases he : l.erase x with
  | nil => simp [he] at hl; omega
  | cons y r =>
    have hy : y∈l := List.mem_of_mem_erase (by rw [he]; simp)
    have hypos := hpos y hy
    simp [he] at hs
    omega

theorem greedy_unique {S T : Nat → Prop} {g k : Nat} (hk : 2≤k)
    (hs0 : ¬S 0) (ht0 : ¬T 0) (hseed : ∀ n≤g, S n ↔ T n)
    (hs : ∀ n>g, S n ↔ ¬ StrictSumK S k n)
    (ht : ∀ n>g, T n ↔ ¬ StrictSumK T k n) :
    ∀ n, S n ↔ T n := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : n≤g
    · exact hseed n h
    · have hsum : StrictSumK S k n ↔ StrictSumK T k n := by
        constructor
        · rintro ⟨l,hl,hnd,hm,hval⟩
          refine ⟨l,hl,hnd,?_,hval⟩
          intro x hx
          have hp : ∀ y∈l, 0<y := by
            intro y hy
            have := hm y hy
            by_cases he : y=0
            · exact False.elim (hs0 (he ▸ this))
            · omega
          have hlt := summand_lt_sum hp (by omega : 2≤l.length) hx
          exact (ih x (by omega)).mp (hm x hx)
        · rintro ⟨l,hl,hnd,hm,hval⟩
          refine ⟨l,hl,hnd,?_,hval⟩
          intro x hx
          have hp : ∀ y∈l, 0<y := by
            intro y hy
            have := hm y hy
            by_cases he : y=0
            · exact False.elim (ht0 (he ▸ this))
            · omega
          have hlt := summand_lt_sum hp (by omega : 2≤l.length) hx
          exact (ih x (by omega)).mpr (hm x hx)
      exact (hs n (by omega)).trans ((not_congr hsum).trans (ht n (by omega)).symm)

#print axioms sort_desc
#print axioms blocked_bound
#print axioms low_bound
#print axioms replace_one
#print axioms strict_sum_periodic
#print axioms ray_periodic
#print axioms ray_lower
#print axioms ray_minimum
#print axioms sharpness
#print axioms ramp_formula
#print axioms finite_certificate
#print axioms greedy_unique

end RestrictedSum8
