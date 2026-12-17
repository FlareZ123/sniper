import Std

namespace MPFCycle134

/-- Integer period; no finiteness or analytic prerequisites. -/
def Per (f : Int → Int) (p : Int) : Prop := ∀ i, f (i + p) = f i

theorem per_add {f : Int → Int} {p q : Int} (hp : Per f p) (hq : Per f q) : Per f (p + q) := by
  intro i
  rw [← Int.add_assoc, hq, hp]

theorem per_neg {f : Int → Int} {p : Int} (hp : Per f p) : Per f (-p) := by
  intro i
  have h := hp (i - p)
  have he : i - p + p = i := by omega
  rw [he] at h
  have he2 : i + -p = i - p := by omega
  rw [he2]
  exact h.symm

theorem per_mul_nat {f : Int → Int} {p : Int} (hp : Per f p) (k : Nat) : Per f ((k : Int) * p) := by
  induction k with
  | zero => intro i; simp
  | succ k ih =>
    have he : ((k+1 : Nat) : Int) * p = (k : Int) * p + p := by
      simp [Int.add_mul]
    rw [he]
    exact per_add ih hp

theorem per_mod {f : Int → Int} {a b : Nat} (ha : Per f (a : Int)) (hb : Per f (b : Int)) :
    Per f ((a % b : Nat) : Int) := by
  have h := per_add ha (per_neg (per_mul_nat hb (a / b)))
  have he : ((a % b : Nat) : Int) = (a : Int) + -(((a / b : Nat) : Int) * (b : Int)) := by
    have hn : ((a % b : Nat) : Int) + (b : Int) * ((a / b : Nat) : Int) = (a : Int) := by
      exact congrArg Int.ofNat (Nat.mod_add_div a b)
    rw [Int.mul_comm ((a / b : Nat) : Int) (b : Int)]
    omega
  rw [he]
  exact h

theorem per_gcd (f : Int → Int) (a b : Nat) (ha : Per f (a : Int)) (hb : Per f (b : Int)) :
    Per f (Nat.gcd a b : Int) := by
  by_cases hz : a = 0
  · subst a; simpa using hb
  · rw [Nat.gcd_rec]
    exact per_gcd f (b % a) a (per_mod hb ha) ha
termination_by a
decreasing_by exact Nat.mod_lt _ (Nat.pos_of_ne_zero hz)

/-- Iteration of a simultaneous diagonal period. -/
theorem diagonal_iter (D : Int → Int → Int) (q : Int)
    (h : ∀ i j, D (i+1) (j+q) = D i j) (k : Nat) :
    ∀ i j, D (i+(k:Int)) (j+(k:Int)*q) = D i j := by
  induction k with
  | zero => intro i j; simp
  | succ k ih =>
    intro i j
    have he1 : i + ((k+1 : Nat) : Int) = i+(k:Int)+1 := by omega
    have he2 : j + ((k+1 : Nat) : Int)*q = j+(k:Int)*q+q := by
      simp [Int.add_mul, Int.add_assoc]
    rw [he1, he2, h, ih]

def RowPer (X : Int → Int → Int) (p : Int) : Prop := ∀ i j, X (i+p) j = X i j

def ColPer (X : Int → Int → Int) (p : Int) : Prop := ∀ i j, X i (j+p) = X i j

def Wave (X : Int → Int → Int) : Prop :=
  ∀ i j, X (i+1) j + X (i-1) j = X i (j+1) + X i (j-1)

/-- A diagonal-invariant integer matrix transfers a column period to a row period. -/
theorem transfer_diag (D : Int → Int → Int) (t : Nat)
    (h : ∀ i j, D (i+1) (j+1) = D i j) (ht : ColPer D (t:Int)) : RowPer D (t:Int) := by
  intro i j
  calc
    D (i+(t:Int)) j = D (i+(t:Int)) (j+(t:Int)) := (ht _ _).symm
    _ = D i j := by simpa using diagonal_iter D 1 h t i j

/-- Same transfer along the opposite diagonal. -/
theorem transfer_anti (D : Int → Int → Int) (t : Nat)
    (h : ∀ i j, D (i+1) (j-1) = D i j) (ht : ColPer D (t:Int)) : RowPer D (t:Int) := by
  intro i j
  have hh : ∀ i j, D (i+1) (j+(-1)) = D i j := by
    intro i j; simpa [Int.sub_eq_add_neg] using h i j
  calc
    D (i+(t:Int)) j = D (i+(t:Int)) (j-(t:Int)) := by
      have z := ht (i+(t:Int)) (j-(t:Int))
      have he : j-(t:Int)+(t:Int) = j := by omega
      rwa [he] at z
    _ = D i j := by simpa [Int.sub_eq_add_neg] using diagonal_iter D (-1) hh t i j

/-- Core discrete wave lemma: rectangular periodicity collapses to gcd periodicity. -/
theorem wave_row_gcd (X : Int → Int → Int) (s t : Nat) (hs0 : 0 < s)
    (hs : RowPer X (s:Int)) (ht : ColPer X (t:Int)) (hw : Wave X) :
    RowPer X (Nat.gcd s t : Int) := by
  let g : Nat := Nat.gcd s t
  let D : Int → Int → Int := fun i j => X (i+1) j - X i (j+1)
  have hdiag : ∀ i j, D (i+1) (j+1) = D i j := by
    intro i j
    unfold D
    have h := hw (i+1) (j+1)
    have hi : i+1-1 = i := by omega
    have hj : j+1-1 = j := by omega
    rw [hi, hj] at h
    omega
  have hDs : RowPer D (s:Int) := by
    intro i j; unfold D
    have he : i+(s:Int)+1 = i+1+(s:Int) := by omega
    rw [he, hs, hs]
  have hDt : ColPer D (t:Int) := by
    intro i j; unfold D
    have he : j+(t:Int)+1 = j+1+(t:Int) := by omega
    rw [he, ht, ht]
  have hDrt := transfer_diag D t hdiag hDt
  have hDg : RowPer D (g:Int) := by
    intro i j
    exact per_gcd (fun x => D x j) s t (fun x => hDs x j) (fun x => hDrt x j) i
  let Y : Int → Int → Int := fun i j => X (i+(g:Int)) j - X i j
  have hyanti : ∀ i j, Y (i+1) (j-1) = Y i j := by
    intro i j
    have h := hDg i (j-1)
    unfold D at h
    unfold Y
    have hi : i+(g:Int)+1 = i+1+(g:Int) := by omega
    have hj : j-1+1 = j := by omega
    rw [hi, hj] at h
    omega
  have hYs : RowPer Y (s:Int) := by
    intro i j; unfold Y
    have he : i+(s:Int)+(g:Int) = i+(g:Int)+(s:Int) := by omega
    rw [he, hs, hs]
  have hYt : ColPer Y (t:Int) := by
    intro i j; unfold Y; rw [ht, ht]
  have hYrt := transfer_anti Y t hyanti hYt
  have hYg : RowPer Y (g:Int) := by
    intro i j
    exact per_gcd (fun x => Y x j) s t (fun x => hYs x j) (fun x => hYrt x j) i
  have hyrepeat (k : Nat) : ∀ i j, Y (i+(k:Int)*(g:Int)) j = Y i j := by
    intro i j
    exact per_mul_nat (f := fun x => Y x j) (p := (g:Int)) (fun x => hYg x j) k i
  have htel (k : Nat) : ∀ i j, X (i+(k:Int)*(g:Int)) j - X i j = (k:Int)*Y i j := by
    induction k with
    | zero => intro i j; simp
    | succ k ih =>
      intro i j
      have he : i+((k+1:Nat):Int)*(g:Int) = i+(k:Int)*(g:Int)+(g:Int) := by
        simp [Int.add_mul, Int.add_assoc]
      rw [he]
      have h := hyrepeat k i j
      change X (i+(k:Int)*(g:Int)+(g:Int)) j - X (i+(k:Int)*(g:Int)) j = Y i j at h
      have h' := ih i j
      simp [Int.add_mul]
      omega
  have hdvd : g ∣ s := Nat.gcd_dvd_left s t
  obtain ⟨k,hk⟩ := hdvd
  have hk0 : k ≠ 0 := by intro hz; subst k; simp at hk; omega
  have he : (k:Int)*(g:Int) = (s:Int) := by
    rw [hk]; simp [Int.mul_comm]
  intro i j
  have h := htel k i j
  rw [he, hs] at h
  have hz : (k:Int)*Y i j = 0 := by omega
  have hy : Y i j = 0 := by
    rcases Int.mul_eq_zero.mp hz with h0 | h0
    · have : k = 0 := by omega
      contradiction
    · exact h0
  change X (i+(g:Int)) j = X i j
  unfold Y at hy
  omega

/-- Column periodicity follows by transposition; both directions are kernel checked. -/
theorem wave_col_gcd (X : Int → Int → Int) (s t : Nat) (ht0 : 0 < t)
    (hs : RowPer X (s:Int)) (ht : ColPer X (t:Int)) (hw : Wave X) :
    ColPer X (Nat.gcd s t : Int) := by
  let XT : Int → Int → Int := fun i j => X j i
  have hs' : RowPer XT (t:Int) := fun i j => ht j i
  have ht' : ColPer XT (s:Int) := fun i j => hs j i
  have hw' : Wave XT := fun i j => (hw j i).symm
  have h := wave_row_gcd XT t s ht0 hs' ht' hw'
  intro i j
  rw [Nat.gcd_comm]
  exact h j i

theorem per_of_dvd {f : Int → Int} {p q : Nat} (hp : Per f (p:Int)) (h : p ∣ q) :
    Per f (q:Int) := by
  obtain ⟨k,hk⟩ := h
  have he : (k:Int)*(p:Int) = (q:Int) := by rw [hk]; simp [Int.mul_comm]
  rw [← he]
  exact per_mul_nat hp k

/-- A positive proper divisor period is incompatible with a unique nonzero witness. -/
theorem unique_period_full (f : Int → Int) (L p : Nat) (hL : 0 < L) (hp : 0 < p)
    (hdiv : p ∣ L) (hper : Per f (p:Int))
    (w : Nat) (hw : w < L) (hone : f (w:Int) = 1)
    (huniq : ∀ i j : Nat, i < L → j < L → f (i:Int) = 1 → f (j:Int) = 1 → i = j) : p = L := by
  have hple := Nat.le_of_dvd hL hdiv
  by_cases heq : p = L
  · exact heq
  exfalso
  obtain ⟨k,hk⟩ := hdiv
  have hk2 : 2 ≤ k := by
    by_cases hn : 2 ≤ k
    · exact hn
    have hor : k = 0 ∨ k = 1 := by omega
    rcases hor with hz | ho
    · simp [hz] at hk; omega
    · simp [ho] at hk; omega
  have hp2 : p+p ≤ L := by
    have h := Nat.mul_le_mul_left p hk2
    rw [Nat.mul_two] at h
    omega
  by_cases hwplus : w+p < L
  · have h2 : f ((w+p:Nat):Int) = 1 := by
      simpa [hone] using hper (w:Int)
    have he := huniq w (w+p) hw hwplus hone h2
    omega
  · have hwp : p ≤ w := by omega
    have hsub : w-p < L := by omega
    have he : ((w-p:Nat):Int)+(p:Int) = (w:Int) := by omega
    have h := hper ((w-p:Nat):Int)
    rw [he, hone] at h
    have heq := huniq w (w-p) hw hsub hone h.symm
    omega

/-- Unique mixed path through a cycle forces the cycle length to divide the lcm
of its two endpoint cycle lengths. The periods are the conclusions of wave_row_gcd. -/
theorem mixed_path_divides (L j k : Nat) (hL : 0 < L)
    (f g : Int → Int) (hf : Per f (Nat.gcd j L : Int)) (hg : Per g (Nat.gcd k L : Int))
    (w : Nat) (hw : w < L) (hone : f (w:Int) * g (w:Int) = 1)
    (huniq : ∀ u v : Nat, u < L → v < L → f (u:Int)*g (u:Int)=1 → f (v:Int)*g (v:Int)=1 → u=v) :
    L ∣ Nat.lcm j k := by
  let p := Nat.lcm (Nat.gcd j L) (Nat.gcd k L)
  have hp : 0 < p := Nat.lcm_pos (Nat.gcd_pos_of_pos_right j hL) (Nat.gcd_pos_of_pos_right k hL)
  have hpd : p ∣ L := Nat.lcm_dvd (Nat.gcd_dvd_right j L) (Nat.gcd_dvd_right k L)
  have hfp : Per f (p:Int) := per_of_dvd hf (Nat.dvd_lcm_left _ _)
  have hgp : Per g (p:Int) := per_of_dvd hg (Nat.dvd_lcm_right _ _)
  have hfg : Per (fun i => f i*g i) (p:Int) := by
    intro i; simp only [hfp i, hgp i]
  have hEq : p = L := unique_period_full (fun i => f i*g i) L p hL hp hpd hfg w hw hone huniq
  have hd : p ∣ Nat.lcm j k := Nat.lcm_dvd
    (Nat.dvd_trans (Nat.gcd_dvd_left j L) (Nat.dvd_lcm_left j k))
    (Nat.dvd_trans (Nat.gcd_dvd_left k L) (Nat.dvd_lcm_right j k))
  rwa [hEq] at hd

end MPFCycle134

#print axioms MPFCycle134.wave_row_gcd
#print axioms MPFCycle134.wave_col_gcd

#print axioms MPFCycle134.unique_period_full
#print axioms MPFCycle134.mixed_path_divides
