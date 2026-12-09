import Std

/-- Arithmetic core of the sharp positive-excess order theorem.
    d = excess, h = number of witness-path components,
    t = size of a longest witness path. -/
theorem order_lower_bound (d h t n : Nat)
    (hd : 0 < d) (hh : 0 < h) (ht : 2 <= t)
    (hc : d <= (t-1)*h)
    (hn : d+h+t*(d+h+1) <= n) :
    6*d+2 <= n /\ (n = 6*d+2 -> t=2 /\ h=d) := by
  by_cases h2 : t=2
  · subst t
    simp at hc hn
    omega
  by_cases h3 : t=3
  · subst t
    simp at hc hn
    omega
  by_cases h4 : t=4
  · subst t
    simp at hc hn
    omega
  have ht5 : 5 <= t := by omega
  have hm := Nat.mul_le_mul_right (d+h+1) ht5
  omega

/-- If every witness chain has at most t vertices, at most k-h arcs
    can occur when h chains cover k vertices. -/
theorem path_count_bound (d h t : Nat)
    (hc : d+h <= h*t) (ht : 1 <= t) : d <= (t-1)*h := by
  have he : t*h = (t-1)*h + h := by
    have ht' : t = t-1+1 := by omega
    calc
      t*h = (t-1+1)*h := congrArg (fun x => x*h) ht'
      _ = (t-1)*h+h := by simp [Nat.add_mul]
  rw [Nat.mul_comm h t] at hc
  omega

#print axioms order_lower_bound
#print axioms path_count_bound
