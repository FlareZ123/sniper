import Std

namespace GroupedDeficit67

def nsum (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => nsum f n + f n

theorem nsum_mono (f g : Nat → Nat) (n : Nat)
    (h : ∀ i, i < n → f i ≤ g i) : nsum f n ≤ nsum g n := by
  induction n with
  | zero => simp [nsum]
  | succ n ih =>
    simp only [nsum]
    exact Nat.add_le_add (ih (fun j hj => h j (by omega))) (h n (by omega))

theorem nsum_congr (f g : Nat → Nat) (n : Nat)
    (h : ∀ i, i < n → f i = g i) : nsum f n = nsum g n := by
  apply Nat.le_antisymm
  · exact nsum_mono _ _ _ (fun j hj => Nat.le_of_eq (h j hj))
  · exact nsum_mono _ _ _ (fun j hj => Nat.le_of_eq (h j hj).symm)

theorem nsum_zero (n : Nat) : nsum (fun _ => 0) n = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [nsum, ih]

theorem nsum_add (f g : Nat → Nat) (n : Nat) :
    nsum (fun i => f i + g i) n = nsum f n + nsum g n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [nsum, ih]; omega

/-- Mechanical positive baseline, of total z on a complete n-period. -/
def mech (n z i : Nat) : Nat := ((i+1)*z)/n - (i*z)/n

theorem mech_tel (n z j l : Nat) :
    nsum (fun i => mech n z (j+i)) l + j*z/n = (j+l)*z/n := by
  induction l with
  | zero => simp [nsum]
  | succ l ih =>
    have h : (j+l)*z/n ≤ (j+l+1)*z/n :=
      Nat.div_le_div_right (Nat.mul_le_mul_right z (by omega))
    rw [nsum]
    change nsum (fun i => mech n z (j+i)) l + mech n z (j+l) + j*z/n = (j+(l+1))*z/n
    unfold mech at *
    rw [show j+(l+1)=j+l+1 by omega]
    omega

theorem mech_lower (n z j l lo : Nat) (hn : 0 < n)
    (hl : n*lo ≤ l*z) : lo ≤ nsum (fun i => mech n z (j+i)) l := by
  have ht := mech_tel n z j l
  have ha : j*z+n*lo ≤ (j+l)*z := by rw [Nat.add_mul]; omega
  have hla := Nat.div_le_div_right (c := n) ha
  rw [Nat.add_mul_div_left _ _ hn] at hla
  omega

theorem mech_upper (n z j l hi : Nat) (hn : 0 < n)
    (hu : l*z ≤ n*hi) : nsum (fun i => mech n z (j+i)) l ≤ hi := by
  have ht := mech_tel n z j l
  have hb : (j+l)*z ≤ j*z+n*hi := by rw [Nat.add_mul]; omega
  have hub := Nat.div_le_div_right (c := n) hb
  rw [Nat.add_mul_div_left _ _ hn] at hub
  omega

def inWin (h u a x : Nat) : Prop := (x+(h-u))%h < a
instance (h u a x : Nat) : Decidable (inWin h u a x) := inferInstanceAs (Decidable ((x+(h-u))%h<a))

/-- Separation of two points by r and h-r. -/
theorem separated (h u a x r : Nat) (ha : a ≤ r) (hr : a+r ≤ h) :
    inWin h u a x → ¬ inWin h u a (x+r) := by
  unfold inWin
  intro hx hy
  have he : (x+r+(h-u))%h = (((x+(h-u))%h)+r)%h := by
    rw [Nat.mod_add_mod]
    rw [show x+r+(h-u)=x+(h-u)+r by omega]
  rw [he, Nat.mod_eq_of_lt (by omega : (x+(h-u))%h+r<h)] at hy
  omega

/-- General equally spaced group: any a-window contains at most one
    of the ell points, including windows crossing the circular seam. -/
theorem spaced_exclusive (h u a n ell x j k : Nat)
    (ha : a ≤ n) (hh : ell*n ≤ h) (hjk : j<k) (hk : k<ell) :
    inWin h u a (x+j*n) → ¬ inWin h u a (x+k*n) := by
  have h1 : n ≤ (k-j)*n := by
    simpa using Nat.mul_le_mul_right n (show 1≤k-j by omega)
  have h2 : (k-j)*n+n ≤ ell*n := by
    have H := Nat.mul_le_mul_right n (show k-j+1≤ell by omega)
    simpa only [Nat.add_mul, Nat.one_mul] using H
  have he : x+j*n+(k-j)*n=x+k*n := by
    rw [Nat.add_assoc, ← Nat.add_mul, Nat.add_sub_of_le (Nat.le_of_lt hjk)]
  rw [← he]
  exact separated h u a (x+j*n) ((k-j)*n) (by omega) (by omega)

theorem at_most_one (f : Nat → Prop) [∀ i, Decidable (f i)] (n : Nat)
    (hf : ∀ i j, i<j → j<n → f i → ¬ f j) :
    nsum (fun i => if f i then 1 else 0) n ≤ 1 := by
  induction n with
  | zero => simp [nsum]
  | succ n ih =>
    by_cases h : f n
    · have hzero : nsum (fun i => if f i then 1 else 0) n=0 := by
        calc
          _ = nsum (fun _ => 0) n := by
            apply nsum_congr
            intro i hi
            have hn : ¬ f i := fun H => hf i n hi (by omega) H h
            simp [hn]
          _ = 0 := nsum_zero n
      simp [nsum, h, hzero]
    · have hprev := ih (fun i j hij hj => hf i j hij (by omega))
      simpa [nsum, h] using hprev

def groupCount (h u a n ell x : Nat) : Nat :=
    nsum (fun j => if inWin h u a (x+j*n) then 1 else 0) ell

theorem groupCount_le (h u a n ell x : Nat)
    (ha : a≤n) (hh : ell*n≤h) : groupCount h u a n ell x≤1 := by
  apply at_most_one
  intro j k hjk hk
  exact spaced_exclusive h u a n ell x j k ha hh hjk hk

theorem weighted_group_window (h u a n ell groups : Nat) (x w : Nat→Nat)
    (ha : a≤n) (hh : ell*n≤h) :
    nsum (fun i => w i * groupCount h u a n ell (x i)) groups ≤ nsum w groups := by
  apply nsum_mono
  intro i _
  simpa only [Nat.mul_one] using Nat.mul_le_mul_left (w i) (groupCount_le h u a n ell (x i) ha hh)

/-- Capacity-constrained allocation, including zero minima and empty lists. -/
theorem allocate (lo hi : Nat→Nat) (n P : Nat)
    (hpt : ∀ i, i<n → lo i≤hi i) (hl : nsum lo n≤P) (hu : P≤nsum hi n) :
    ∃ w : Nat→Nat, (∀ i, i<n → lo i≤w i ∧ w i≤hi i) ∧ nsum w n=P := by
  induction n generalizing P with
  | zero =>
    refine ⟨fun _ => 0, ?_, ?_⟩
    · intro i h; omega
    · simp [nsum] at hu ⊢; omega
  | succ n ih =>
    let v := max (lo n) (P-nsum hi n)
    have hln : lo n≤hi n := hpt n (by omega)
    have hn : nsum lo n≤nsum hi n := nsum_mono _ _ _ (fun i h => hpt i (by omega))
    simp only [nsum] at hl hu
    have hvlo : lo n≤v := by dsimp [v]; omega
    have hvhi : v≤hi n := by dsimp [v]; omega
    have hvP : v≤P := by dsimp [v]; omega
    have hlow : nsum lo n≤P-v := by dsimp [v]; omega
    have hhigh : P-v≤nsum hi n := by dsimp [v]; omega
    obtain ⟨w, hw, hs⟩ := ih (P-v) (fun i h => hpt i (by omega)) hlow hhigh
    let z := fun i => if i=n then v else w i
    refine ⟨z, ?_, ?_⟩
    · intro i hi'
      by_cases he : i=n
      · subst i; simpa [z] using And.intro hvlo hvhi
      · simpa [z,he] using hw i (by omega)
    · have hsum : nsum z n=nsum w n := nsum_congr _ _ _ (fun i h => by simp [z,show i≠n by omega])
      simp only [nsum,hsum,hs,z,ite_eq_left rfl]
      omega

/-- Two distinct marked gaps can share a required extra deficit T. -/
theorem minima_even (T C P : Nat) (ht : T≤2*C) (hp : T≤P) :
    let e := min T C
    let r := T-e
    e≤C ∧ r≤C ∧ e+r=T ∧ e+r≤P := by
  dsimp; omega

/-- A red distinguished color requires positive room at gap 0, and both
    neighbors must supply the residual marked-window deficit. -/
theorem minima_odd (T C P : Nat) (hc : 1≤C) (ht : T+1≤2*C)
    (hp : T≤P) (hp2 : 2*T+1≤P+C) :
    let e := min T (C-1)
    let r := T-e
    e+1≤C ∧ r≤C ∧ e+r=T ∧ e+2*r≤P := by
  dsimp; omega

/-- Eliminate baseline quotient using the exact cross-multiplied lower
    window inequality. Here h=ell*a+k, total baseline m+ell*P+R. -/
theorem lower_budget (h a m J ell P R delta k : Nat)
    (hs : h=ell*a+k)
    (ha : h*J+k*P+h*delta≤a*m+a*R) :
    h*(J+P+delta)≤a*(m+ell*P+R) := by
  have he : h*P=a*(ell*P)+k*P := by
    rw [hs, Nat.add_mul, Nat.mul_comm ell a, Nat.mul_assoc]
  rw [Nat.mul_add, Nat.mul_add h J P, Nat.mul_add, Nat.mul_add a m (ell*P), he]
  omega

theorem lower_gap (h a m J ell P R delta j : Nat) (gap extra : Nat→Nat)
    (hn : 0<h) (hcap : h*(J+P+delta)≤a*(m+ell*P+R))
    (hpt : ∀ i, i<a → gap i+extra i=mech h (m+ell*P+R) (j+i))
    (he : nsum extra a≤P+delta) : J≤nsum gap a := by
  have hb := mech_lower h (m+ell*P+R) j a (J+P+delta) hn hcap
  have heq : nsum gap a+nsum extra a=nsum (fun i => mech h (m+ell*P+R) (j+i)) a := by
    rw [← nsum_add]; exact nsum_congr _ _ _ hpt
  omega

theorem upper_gap (h b m H ell P R T j : Nat) (gap extra : Nat→Nat)
    (hn : 0<h) (hcap : b*(m+ell*P+R)≤h*(H+T))
    (hpt : ∀ i, i<b → gap i+extra i=mech h (m+ell*P+R) (j+i))
    (he : T≤nsum extra b) : nsum gap b≤H := by
  have hb := mech_upper h (m+ell*P+R) j b (H+T) hn hcap
  have heq : nsum gap b+nsum extra b=nsum (fun i => mech h (m+ell*P+R) (j+i)) b := by
    rw [← nsum_add]; exact nsum_congr _ _ _ hpt
  omega

#print axioms spaced_exclusive
#print axioms groupCount_le
#print axioms weighted_group_window
#print axioms allocate
#print axioms minima_even
#print axioms minima_odd
#print axioms lower_budget
#print axioms lower_gap
#print axioms upper_gap

end GroupedDeficit67
