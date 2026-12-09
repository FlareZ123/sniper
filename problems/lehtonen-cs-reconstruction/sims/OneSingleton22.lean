import Std

/- Arithmetic cores of the one-forced-singleton elimination theorem. -/
theorem safe_quota (b t h a D q : Nat)
    (hb : 3 ≤ b) (ht : 2 ≤ t) (hh : b*t ≤ h)
    (hs : h = a+D) (ha : 1 ≤ a) (hsmall : a ≤ D)
    (hq : 1 ≤ q) (hqt : q ≤ t) :
    t ≤ D-q + min (q-1) (a-1) := by
  have hbt := Nat.mul_le_mul_right t hb
  have hd : t+1 ≤ D := by omega
  by_cases h : q ≤ a
  · rw [Nat.min_eq_left (by omega)]
    omega
  · rw [Nat.min_eq_right (by omega)]
    omega

theorem forced_one_labels (b t k h h1 n B : Nat)
    (hb : 3 ≤ b) (hk : 1 ≤ k) (hh : h ≤ k)
    (hv : b*t+(b-1)*(k-1) ≤ n)
    (hB : B=n+(b-1)) (hcap : B ≤ (b-1)*h+h1) : b*t ≤ h1 := by
  have hmul := Nat.mul_le_mul_left (b-1) hh
  have he : (b-1)*k = (b-1)*(k-1)+(b-1) := by
    have hk' : k=(k-1)+1 := by omega
    calc
      (b-1)*k = (b-1)*((k-1)+1) := congrArg (fun x => (b-1)*x) hk'
      _ = _ := by simp [Nat.mul_add]
  omega

theorem surplus_if_more (h1 L R l : Nat) (hR : R+L=h1)
    (hl : L<l) (hh : l≤h1) : h1-l < R := by omega

theorem triple_range (k n B : Nat) (hk : k≤10) (hn : 2*k+7≤n)
    (hB : B≤3*k) : B<n+4 := by omega

theorem quadruple_range (k n B : Nat) (hk : k≤18) (hn : 3*k+13≤n)
    (hB : B≤4*k) : B<n+6 := by omega

theorem box_overlap (b n s Z cap : Nat) (hb : 1≤b)
    (hmargin : b*s+(b-1)≤n) (hcap : cap+b*s=n+Z) :
    Z≤cap ∧ Z≤cap-b+1 := by omega

#print axioms safe_quota
#print axioms forced_one_labels
#print axioms surplus_if_more
#print axioms triple_range
#print axioms quadruple_range
#print axioms box_overlap
