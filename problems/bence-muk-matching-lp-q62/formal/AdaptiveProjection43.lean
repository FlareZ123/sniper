import Std
namespace AdaptiveProjection43

def bit (b : Bool) : Nat := if b then 1 else 0
def step (a t : Nat) : Nat := if a ≤ t then 1 else 0
def ext (a b c : Nat) (u v : Bool) : Nat := if u then a else if v then b else c
def removed (a b c t : Nat) : Nat := step a t + step b t + step c t

theorem threshold_pair (p q r k d : Nat) (hpq : p + q + r ≤ d)
    (hk : d < 2*k) : ¬ (k ≤ p ∧ k ≤ q) := by omega

theorem threshold_triple (p q r k d : Nat) (hpq : p + q + r ≤ d)
    (hk : d < 3*k) : ¬ (k ≤ p ∧ k ≤ q ∧ k ≤ r) := by omega

theorem threshold_nested (p q k : Nat) (h : p ≤ q) (hk : k ≤ p) : k ≤ q := by omega

theorem ext_monotone (a b c : Nat) (hab : a ≤ b) (hbc : b ≤ c)
    (u v u' v' : Bool) (hu : u = true → u' = true) (hv : v = true → v' = true) :
    ext a b c u' v' ≤ ext a b c u v := by
  cases u <;> cases v <;> cases u' <;> cases v' <;> simp_all [ext] <;> omega

theorem step_before (a b c t : Nat) (h : t < a) (hab : a ≤ b) (hbc : b ≤ c)
    (u v : Bool) : step (ext a b c u v) t = 0 := by
  have hb : ¬ b ≤ t := by omega
  have hc : ¬ c ≤ t := by omega
  have ha : ¬ a ≤ t := by omega
  cases u <;> cases v <;> simp [step,ext,ha,hb,hc]

theorem step_first (a b c t : Nat) (ha : a ≤ t) (hb : t < b) (hbc : b ≤ c)
    (u v : Bool) : step (ext a b c u v) t = bit u := by
  have hb' : ¬ b ≤ t := by omega
  have hc : ¬ c ≤ t := by omega
  cases u <;> cases v <;> simp [step,ext,bit,ha,hb',hc]

theorem step_second (a b c t : Nat) (hab : a ≤ b) (hb : b ≤ t) (hc : t < c)
    (u v : Bool) (nested : u = true → v = true) : step (ext a b c u v) t = bit v := by
  have ha : a ≤ t := by omega
  have hc' : ¬ c ≤ t := by omega
  cases u <;> cases v <;> simp_all [step,ext,bit]

theorem step_after (a b c t : Nat) (hab : a ≤ b) (hbc : b ≤ c) (hc : c ≤ t)
    (u v : Bool) : step (ext a b c u v) t = 1 := by
  have ha : a ≤ t := by omega
  have hb : b ≤ t := by omega
  cases u <;> cases v <;> simp [step,ext,ha,hb,hc]

-- All three predecessor deadlines, including repeated lower sets.
theorem adaptive_deadlines (a b c t p q r : Nat) (hab : a ≤ b) (hbc : b ≤ c)
    (u1 u2 u3 v1 v2 v3 : Bool)
    (h1 : bit u1 + bit u2 + bit u3 ≤ 1) (h2 : bit v1 + bit v2 + bit v3 ≤ 2)
    (n1 : u1 = true → v1 = true) (n2 : u2 = true → v2 = true)
    (n3 : u3 = true → v3 = true)
    (hp : p + q + r + removed a b c t ≤ t) :
    p + step (ext a b c u1 v1) t + (q + step (ext a b c u2 v2) t) +
      (r + step (ext a b c u3 v3) t) ≤ t := by
  by_cases ha : a ≤ t
  · by_cases hb : b ≤ t
    · by_cases hc : c ≤ t
      · simp [removed,step,ha,hb,hc] at hp
        rw [step_after a b c t hab hbc hc,step_after a b c t hab hbc hc,
            step_after a b c t hab hbc hc]
        omega
      · have hc' : t < c := by omega
        simp [removed,step,ha,hb,hc] at hp
        rw [step_second a b c t hab hb hc' u1 v1 n1,
            step_second a b c t hab hb hc' u2 v2 n2,
            step_second a b c t hab hb hc' u3 v3 n3]
        omega
    · have hb' : t < b := by omega
      have hc : ¬ c ≤ t := by omega
      simp [removed,step,ha,hb,hc] at hp
      rw [step_first a b c t ha hb' hbc,step_first a b c t ha hb' hbc,
          step_first a b c t ha hb' hbc]
      omega
  · have ha' : t < a := by omega
    have hb : ¬ b ≤ t := by omega
    have hc : ¬ c ≤ t := by omega
    simp [removed,step,ha,hb,hc] at hp
    rw [step_before a b c t ha' hab hbc,step_before a b c t ha' hab hbc,
        step_before a b c t ha' hab hbc]
    omega

theorem quota_one (p q r k d : Nat) (hpq : p+q+r ≤ d) (hk : d < 2*k) :
    (if k ≤ p then 1 else 0 : Nat) + (if k ≤ q then 1 else 0 : Nat) +
    (if k ≤ r then 1 else 0 : Nat) ≤ 1 := by
  split <;> split <;> split <;> omega

theorem quota_two (p q r k d : Nat) (hpq : p+q+r ≤ d) (hk : d < 3*k) :
    (if k ≤ p then 1 else 0 : Nat) + (if k ≤ q then 1 else 0 : Nat) +
    (if k ≤ r then 1 else 0 : Nat) ≤ 2 := by
  split <;> split <;> split <;> omega

-- At a consecutive removed triple, one unchanged prefix count suffices.
theorem consecutive_quota (p q r d : Nat) (h : p+q+r ≤ d) :
    (if d < 2*p then 1 else 0 : Nat) + (if d < 2*q then 1 else 0 : Nat) +
    (if d < 2*r then 1 else 0 : Nat) ≤ 1 ∧
    (if d < 3*p then 1 else 0 : Nat) + (if d < 3*q then 1 else 0 : Nat) +
    (if d < 3*r then 1 else 0 : Nat) ≤ 2 := by
  constructor <;> split <;> split <;> split <;> omega

#print axioms threshold_pair
#print axioms threshold_triple
#print axioms ext_monotone
#print axioms adaptive_deadlines
#print axioms quota_one
#print axioms quota_two
#print axioms consecutive_quota
end AdaptiveProjection43
