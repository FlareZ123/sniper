import Std

namespace IsolationDeficitCritic

-- All numbers are cardinalities or nonnegative integer deficits.
-- The graph decomposition and fractional-color averaging are proved in prose.

def Outcome (k L n d : Nat) : Prop :=
  n ≤ L*d ∨ k*(k-3)+(k-3) ≤ d ∨ (k*(k-3) ≤ d ∧ n % 2 = k % 2)

def mass : List (Nat × Nat) → Nat
  | [] => 0
  | p :: ps => p.1 + mass ps

def debt : List (Nat × Nat) → Nat
  | [] => 0
  | p :: ps => p.2 + debt ps

theorem mass_le (L : Nat) (ps : List (Nat × Nat))
    (h : ∀ p ∈ ps, p.1 ≤ L*p.2) : mass ps ≤ L*debt ps := by
  induction ps with
  | nil => simp [mass, debt]
  | cons p ps ih =>
    have hp := h p (by simp)
    have ht := ih (fun q hq => h q (by simp [hq]))
    simp only [mass, debt, Nat.mul_add]
    omega

theorem debt_ge_of_mem (ps : List (Nat × Nat)) (p : Nat × Nat)
    (hp : p ∈ ps) : p.2 ≤ debt ps := by
  induction ps with
  | nil => simp at hp
  | cons q qs ih =>
    simp only [List.mem_cons] at hp
    simp only [debt]
    rcases hp with h | h
    · subst q; omega
    · have := ih h; omega

theorem ordinary_step (k L n d m g : Nat) (ps : List (Nat × Nat))
    (hm : m ≤ L*g) (hg : k-3 ≤ g)
    (hn : n = m + mass ps) (hd : g + debt ps ≤ d)
    (h : ∀ p ∈ ps, Outcome k L p.1 p.2) : Outcome k L n d := by
  by_cases big : ∃ p ∈ ps, k*(k-3) ≤ p.2
  · obtain ⟨p,hp,hb⟩ := big
    have hb' := debt_ge_of_mem ps p hp
    exact Or.inr (Or.inl (by omega))
  · have allsmall : ∀ p ∈ ps, p.1 ≤ L*p.2 := by
      intro p hp
      have hnp : ¬ k*(k-3) ≤ p.2 := fun hh => big ⟨p,hp,hh⟩
      rcases h p hp with h1 | h2 | h3
      · exact h1
      · omega
      · omega
    have hs := mass_le L ps allsmall
    have hd' := Nat.mul_le_mul_left L hd
    rw [Nat.mul_add] at hd'
    exact Or.inl (by omega)

theorem pure_budget (k L d g b : Nat) (hk : 5 ≤ k) (hL : 24 ≤ L)
    (hd : 4 ≤ d) (hg : g + k + 1 = (k-3)*d) (hb : b ≤ 11*d+1) :
    k-3 ≤ g ∧ b ≤ L*g := by
  have h1 : (k-3)*4 ≤ (k-3)*d := Nat.mul_le_mul_left _ hd
  have h2 : (k-3)*d = 2*d + (k-5)*d := by
    have e : k-3 = 2+(k-5) := by omega
    rw [e, Nat.add_mul]
  have h3 : 4*(k-5) ≤ (k-5)*d := by
    rw [Nat.mul_comm 4]; exact Nat.mul_le_mul_left _ hd
  have h4 : d ≤ 2*g := by omega
  have h5 : 24*g ≤ L*g := Nat.mul_le_mul_right _ hL
  omega

theorem low_good_budget (k L a m x s h g b : Nat)
    (hk : 5 ≤ k) (hL : 24 ≤ L) (hLk : k-1 ≤ L)
    (ha : 1 ≤ a) (hak : a < k) (hh : s ≤ a*h)
    (hg : g = (k-3)*(a+m+x)+2*h)
    (hb : b ≤ 3*a+3*m+11*x+2*s) : k-3 ≤ g ∧ b ≤ L*g := by
  have h1 : k-3 ≤ (k-3)*(a+m+x) := by
    have hn : 1 ≤ a+m+x := by omega
    simpa using Nat.mul_le_mul_left (k-3) hn
  have haL : a ≤ L := by omega
  have h2 : a*h ≤ L*h := Nat.mul_le_mul_right h haL
  have h3 : 11 ≤ L*(k-3) := by
    have hpos : 1 ≤ k-3 := by omega
    have h' := Nat.mul_le_mul_left L hpos
    simp at h'; omega
  have h4 := Nat.mul_le_mul_right (a+m+x) h3
  rw [Nat.mul_assoc, Nat.mul_add, Nat.mul_add] at h4
  have h5 : 11*(a+m+x) = 11*a+11*m+11*x := by simp [Nat.mul_add]
  have h6 : L*g = L*((k-3)*(a+m+x)) + 2*(L*h) := by
    rw [hg,Nat.mul_add, ← Nat.mul_assoc L 2 h, Nat.mul_comm L 2, Nat.mul_assoc]
  have h7 : L*((k-3)*(a+m+x)) = (L*(k-3))*a+(L*(k-3))*m+(L*(k-3))*x := by
    rw [← Nat.mul_assoc, Nat.mul_add, Nat.mul_add]
  omega

theorem high_good (k L n d a e m x q2 q5 g : Nat) (ps : List (Nat × Nat))
    (hk : 5 ≤ k) (ha : k ≤ a)
    (hg : (k-3)*(a+m+x) ≤ g) (hd : g + debt ps ≤ d)
    (hchild : ∀ p ∈ ps, k-3 ≤ p.2)
    (hp : 2*q2+q5 ≤ 2*x)
    (hn : n = a+2*e+5*m+x+2*q2+5*q5+mass ps) :
    k*(k-3) ≤ d ∧ Outcome k L n d := by
  have h1 : (k-3)*k ≤ (k-3)*(a+m+x) := Nat.mul_le_mul_left _ (by omega)
  rw [Nat.mul_comm (k-3) k] at h1
  constructor
  · omega
  · by_cases big : k*(k-3)+(k-3) ≤ d
    · exact Or.inr (Or.inl big)
    · have hamx : a+m+x ≤ k := by
        apply Nat.le_of_not_gt; intro hn
        have hh : k+1 ≤ a+m+x := by omega
        have ht := Nat.mul_le_mul_left (k-3) hh
        rw [Nat.mul_add, Nat.mul_one, Nat.mul_comm (k-3) k] at ht
        omega
      have hnil : ps = [] := by
        cases ps with
        | nil => rfl
        | cons p qs =>
          have hpp := hchild p (by simp)
          simp only [debt] at hd
          omega
      subst ps
      have haz : a = k ∧ m = 0 ∧ x = 0 := by omega
      rcases haz with ⟨rfl,rfl,rfl⟩
      have hq : q2 = 0 ∧ q5 = 0 := by omega
      rcases hq with ⟨rfl,rfl⟩
      simp [mass] at hn
      exact Or.inr (Or.inr ⟨by omega, by omega⟩)

theorem eventual (k L n d : Nat) (h : Outcome k L n d)
    (hn : L*(k*(k-3)+(k-3)-1) < n) :
    k*(k-3) ≤ d ∧ (n % 2 ≠ k % 2 → k*(k-3)+(k-3) ≤ d) := by
  rcases h with hs | hb | hp
  · have hb : k*(k-3)+(k-3) ≤ d := by
      apply Nat.le_of_not_gt; intro hneg
      have h' : d ≤ k*(k-3)+(k-3)-1 := by omega
      have hh := Nat.mul_le_mul_left L h'
      omega
    exact ⟨by omega, fun _ => hb⟩
  · exact ⟨by omega, fun _ => hb⟩
  · exact ⟨hp.1, fun hne => False.elim (hne hp.2)⟩


theorem ceil_le (k R z : Nat) (hk : 0 < k) (h : R ≤ k*z) :
    (R+k-1)/k ≤ z := by
  apply (Nat.div_le_iff_le_mul_add_pred hk).2
  omega

theorem rounding (k R t n v delta D : Nat)
    (hk : 5 ≤ k) (_ht : t ≤ 1) (hR : t ≤ R)
    (hn : n = k+t+2*R) (hv : delta+2*v=n)
    (hD : D+n=k*delta) (hbound : (k+t)*(k-3) ≤ D) :
    v + (R-t+k-1)/k ≤ R+1 := by
  have h1 := congrArg (fun x => k*x) hv
  rw [Nat.mul_add, ← Nat.mul_assoc k 2 v, Nat.mul_comm k 2, Nat.mul_assoc] at h1
  have h2 := congrArg (fun x => k*x) hn
  rw [Nat.mul_add, Nat.mul_add, ← Nat.mul_assoc k 2 R, Nat.mul_comm k 2, Nat.mul_assoc] at h2
  have h3 : k*(k-3)+3*k = k*k := by
    have he : k-3+3=k := by omega
    have hh := congrArg (fun x => k*x) he
    rw [Nat.mul_add, Nat.mul_comm k 3] at hh
    exact hh
  have h4 : t*(k-3)+3*t = k*t := by
    have he : k-3+3=k := by omega
    have hh := congrArg (fun x => t*x) he
    rw [Nat.mul_add, Nat.mul_comm t 3, Nat.mul_comm t k] at hh
    exact hh
  rw [Nat.add_mul] at hbound
  have h5 : R-t+k*v ≤ k*R+k := by omega
  have h6 : k*v ≤ k*(R+1) := by rw [Nat.mul_add, Nat.mul_one]; omega
  have h7 : v ≤ R+1 := Nat.le_of_mul_le_mul_left h6 (by omega)
  have h8 : R-t ≤ k*(R+1-v) := by
    rw [Nat.mul_sub_left_distrib,Nat.mul_add,Nat.mul_one]
    omega
  have hh := ceil_le k (R-t) (R+1-v) (by omega) h8
  omega

theorem good_accounting (k a e m x touch w s h n Hn delta dh D sum p : Int)
    (hk : 0 ≤ k) (hn : n = a+2*e+5*m+x+Hn)
    (hs : s = e+m-a) (hh : h = k*(touch-w)-s)
    (hv : a+m+2*(touch-w)+x+dh ≤ delta)
    (hD : D+n=k*delta) (hH : Hn+sum-p ≤ k*dh) (hp : p ≤ 2*x) :
    (k-3)*(a+m+x)+2*h+sum ≤ D := by
  have h1 := Int.mul_le_mul_of_nonneg_left hv hk
  rw [Int.mul_add, Int.mul_add, Int.mul_add, Int.mul_add, ← Int.mul_assoc k 2,
      Int.mul_comm k 2, Int.mul_assoc] at h1
  rw [Int.sub_mul, Int.mul_add, Int.mul_add]
  omega

theorem pure_accounting (k deg delta dh D Hn n sum p : Int)
    (hk : 0 ≤ k) (hn : n = deg+1+Hn)
    (hv : deg-1+dh ≤ delta) (hD : D+n=k*delta)
    (hH : Hn+sum-p ≤ k*dh) (hp : p ≤ 2*deg) :
    (k-3)*deg-k-1+sum ≤ D := by
  have h1 := Int.mul_le_mul_of_nonneg_left hv hk
  rw [Int.mul_add, Int.mul_sub, Int.mul_one] at h1
  rw [Int.sub_mul]
  omega

theorem low_average (k a s h z : Nat) (ha : a < k)
    (hz : s ≤ a*z) (hh : h+s=k*z) : s ≤ a*h := by
  have h1 := Nat.mul_le_mul_right z ha
  have e : k = a+(k-a) := by omega
  have h2 : k*z=a*z+(k-a)*z := by rw [e, Nat.add_mul, Nat.add_sub_cancel_left]
  have h3 : z ≤ (k-a)*z := by
    have ht : 1 ≤ k-a := by omega
    simpa using Nat.mul_le_mul_right z ht
  have h4 : z ≤ h := by omega
  exact Nat.le_trans hz (Nat.mul_le_mul_left a h4)

#print axioms mass_le
#print axioms debt_ge_of_mem
#print axioms ordinary_step
#print axioms pure_budget
#print axioms low_good_budget
#print axioms high_good
#print axioms eventual
#print axioms ceil_le
#print axioms rounding
#print axioms good_accounting
#print axioms pure_accounting
#print axioms low_average
end IsolationDeficitCritic
