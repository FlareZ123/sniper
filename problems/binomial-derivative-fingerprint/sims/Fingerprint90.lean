import Std

namespace Fingerprint90

def rise (q : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => rise q n * (q+n+1)

def fac (n : Nat) : Nat := rise 0 n

theorem rise_pos (q n : Nat) : 0 < rise q n := by
  induction n with
  | zero => simp [rise]
  | succ n ih =>
    rw [rise]
    exact Nat.mul_pos ih (by omega)

theorem rise_add (q m n : Nat) : rise q (m+n) = rise q m * rise (q+m) n := by
  induction n with
  | zero => simp [rise]
  | succ n ih =>
    rw [Nat.add_succ, rise, rise, ih, Nat.mul_assoc]
    congr 2
    omega

theorem fac_add (m n : Nat) : fac (m+n) = fac m * rise m n := by
  simpa [fac] using rise_add 0 m n

theorem rise_mono {q Q : Nat} (h : q ≤ Q) (n : Nat) : rise q n ≤ rise Q n := by
  induction n with
  | zero => simp [rise]
  | succ n ih =>
    rw [rise, rise]
    exact Nat.mul_le_mul ih (by omega)

theorem rise_strict {q Q n : Nat} (h : q < Q) (hn : 0 < n) : rise q n < rise Q n := by
  cases n with
  | zero => omega
  | succ n =>
    rw [rise, rise]
    exact Nat.mul_lt_mul_of_le_of_lt (rise_mono (Nat.le_of_lt h) n) (by omega) (rise_pos Q n)

theorem pair_cross_le {u v l : Nat} (h : u ≤ v) : u * (v+l) ≤ v * (u+l) := by
  rw [Nat.mul_add, Nat.mul_add, Nat.mul_comm v u]
  exact Nat.add_le_add_left (Nat.mul_le_mul_right l h) _

theorem rise_cross_le {q Q : Nat} (hq : q ≤ Q) (l h : Nat) :
    rise q h * rise (Q+l) h ≤ rise Q h * rise (q+l) h := by
  induction h with
  | zero => simp [rise]
  | succ h ih =>
    have hp : (q+h+1)*(Q+l+h+1) ≤ (Q+h+1)*(q+l+h+1) := by
      have z := pair_cross_le (l:=l) (u:=q+h+1) (v:=Q+h+1) (by omega)
      have a : Q+h+1+l=Q+l+h+1 := by omega
      have b : q+h+1+l=q+l+h+1 := by omega
      simpa only [a,b] using z
    simp only [rise]
    calc
      _ = (rise q h * rise (Q+l) h) * ((q+h+1)*(Q+l+h+1)) := by ac_rfl
      _ ≤ (rise Q h * rise (q+l) h) * ((Q+h+1)*(q+l+h+1)) := Nat.mul_le_mul ih hp
      _ = _ := by ac_rfl

-- The exact cross-multiplied monotonicity needed for integer root bracketing.
theorem crossing_strict {q Q e h : Nat} (hq : q < Q) (he : h < e) (l : Nat) :
    rise q e * rise (Q+l) h < rise Q e * rise (q+l) h := by
  have ee : e = h+(e-h) := by omega
  have a : rise q e = rise q h * rise (q+h) (e-h) := by
    rw [ee, rise_add]
    have z : h+(e-h)-h=e-h := by omega
    rw [z]
  have b : rise Q e = rise Q h * rise (Q+h) (e-h) := by
    rw [ee, rise_add]
    have z : h+(e-h)-h=e-h := by omega
    rw [z]
  rw [a,b]
  calc
    _ = (rise q h * rise (Q+l) h)*rise (q+h) (e-h) := by ac_rfl
    _ < (rise Q h * rise (q+l) h)*rise (Q+h) (e-h) :=
      Nat.mul_lt_mul_of_le_of_lt (rise_cross_le (Nat.le_of_lt hq) l h)
        (rise_strict (by omega) (by omega)) (Nat.mul_pos (rise_pos Q h) (rise_pos (q+l) h))
    _ = _ := by ac_rfl

theorem at_most_one_root {q Q e h l T : Nat} (he : h < e)
    (a : rise q e = T*rise (q+l) h) (b : rise Q e = T*rise (Q+l) h) : q = Q := by
  rcases Nat.lt_trichotomy q Q with hq | hq | hq
  · have z := crossing_strict hq he l
    rw [a,b] at z
    have zz : T * rise (q+l) h * rise (Q+l) h = T * rise (Q+l) h * rise (q+l) h := by ac_rfl
    omega
  · exact hq
  · have z := crossing_strict hq he l
    rw [a,b] at z
    have zz : T * rise (q+l) h * rise (Q+l) h = T * rise (Q+l) h * rise (q+l) h := by ac_rfl
    omega

-- Literal Pascal grid. pairChoose m n = (m+n choose m).
def pairChoose : Nat → Nat → Nat
  | 0, _ => 1
  | _+1, 0 => 1
  | m+1,n+1 => pairChoose m (n+1) + pairChoose (m+1) n
termination_by m n => m+n

theorem pairChoose_pos (m n : Nat) : 0 < pairChoose m n := by
  induction m,n using pairChoose.induct with
  | case1 => simp [pairChoose]
  | case2 => simp [pairChoose]
  | case3 m n ih1 ih2 => simp [pairChoose]; omega

theorem pairChoose_factorial (m n : Nat) : pairChoose m n * fac m * fac n = fac (m+n) := by
  induction m,n using pairChoose.induct with
  | case1 => simp [pairChoose, fac, rise]
  | case2 => simp [pairChoose, fac, rise]
  | case3 m n ih1 ih2 =>
    rw [pairChoose]
    have fm : fac (m+1)=fac m*(m+1) := by simp [fac,rise]
    have fn : fac (n+1)=fac n*(n+1) := by simp [fac,rise]
    have fs : fac (m+1+(n+1))=fac (m+(n+1))*(m+n+2) := by
      have z : m+1+(n+1)=m+(n+1)+1 := by omega
      rw [z]
      change rise 0 (m+(n+1)+1) = rise 0 (m+(n+1))*(m+n+2)
      rw [rise]
      congr 1 <;> omega
    have w : m+1+n=m+(n+1) := by omega
    rw [w] at ih2
    calc
      _ = (pairChoose m (n+1)*fac m*fac (n+1))*(m+1)
          +(pairChoose (m+1) n*fac (m+1)*fac n)*(n+1) := by
            rw [Nat.add_mul,Nat.add_mul,fm,fn]
            ac_rfl
      _ = _ := by
        rw [ih1,ih2,fs,←Nat.mul_add]
        congr 1 <;> omega

def binom (n k : Nat) : Nat := if k≤n then pairChoose k (n-k) else 0

def fingerprint (k r : Nat) : Int :=
  if (k-1-r)%2=0 then Int.ofNat (k*binom (k-1) r) else -Int.ofNat (k*binom (k-1) r)

-- Formalization of the literal counterexample, including every source guard.
theorem literal_counterexample :
    0 < (3:Nat) ∧ 0 < (6:Nat) ∧ 1 < 3 ∧ 0 < 6 ∧ 3 ≠ 6 ∧ 0 < (1:Nat) ∧
    fingerprint 3 1 = fingerprint 6 0 ∧ binom (1+1) 3 = binom (1+0) 6 ∧
    ¬ (6=3+1 ∧ 0=1-1) := by simp [fingerprint, binom, pairChoose]

theorem zero_with_nonadjacent_tops :
    fingerprint 4 2 = fingerprint 12 0 ∧ binom (1+2) 4 = binom (1+0) 12 ∧
    ¬ ((1+2:Nat)=(1+0)+1 ∨ (1+0:Nat)=(1+2)+1) := by simp [fingerprint, binom, pairChoose]

-- Algebraic reduction from actual Pascal coefficients to the rising-factorial equation.
theorem binomial_cross_identity (k d h q : Nat) :
    pairChoose k (q+(d+h)) * rise q (d+h) =
      pairChoose (k+d) q * (rise k d * rise (q+k+d) h) := by
  have a := pairChoose_factorial k (q+(d+h))
  have b := pairChoose_factorial (k+d) q
  have fs : fac (k+(q+(d+h)))=fac ((k+d)+q)*rise ((k+d)+q) h := by
    have z : k+(q+(d+h))=(k+d)+q+h := by omega
    rw [z,fac_add]
  rw [fac_add q (d+h),fs] at a
  rw [fac_add k d] at b
  have w : (k+d)+q=q+k+d := by omega
  rw [w] at a
  have w2 : k+d+q=q+k+d := by omega
  rw [w2] at b
  rw [←b] at a
  have eq : (fac k*fac q)*(pairChoose k (q+(d+h))*rise q (d+h)) =
     (fac k*fac q)*(pairChoose (k+d) q*(rise k d*rise (q+k+d) h)) := by
    calc
      _ = pairChoose k (q+(d+h))*fac k*(fac q*rise q (d+h)) := by ac_rfl
      _ = _ := by rw [a]; ac_rfl
  exact Nat.mul_left_cancel (Nat.mul_pos (rise_pos 0 k) (rise_pos 0 q)) eq

theorem binomial_cross_iff (k d h q : Nat) :
    pairChoose k (q+(d+h)) = pairChoose (k+d) q ↔
    rise q (d+h) = rise k d * rise (q+k+d) h := by
  have z := binomial_cross_identity k d h q
  constructor
  · intro he
    rw [he] at z
    exact Nat.mul_left_cancel (pairChoose_pos (k+d) q) z
  · intro he
    rw [he] at z
    exact Nat.mul_right_cancel (Nat.mul_pos (rise_pos k d) (rise_pos (q+k+d) h)) z

theorem unique_pascal_crossing (k d h q Q : Nat) (hd : 0 < d)
    (a : pairChoose k (q+(d+h)) = pairChoose (k+d) q)
    (b : pairChoose k (Q+(d+h)) = pairChoose (k+d) Q) : q=Q := by
  apply at_most_one_root (e:=d+h) (h:=h) (l:=k+d) (T:=rise k d) (by omega)
  · have z := (binomial_cross_iff k d h q).mp a
    have w : q+k+d=q+(k+d) := by omega
    simpa only [w] using z
  · have z := (binomial_cross_iff k d h Q).mp b
    have w : Q+k+d=Q+(k+d) := by omega
    simpa only [w] using z

-- Monotonicity and symmetry of the Pascal grid, without using a library axiom.
theorem pairChoose_symm (m n : Nat) : pairChoose m n = pairChoose n m := by
  induction m,n using pairChoose.induct with
  | case1 n => cases n <;> simp [pairChoose]
  | case2 m => simp [pairChoose]
  | case3 m n ih1 ih2 =>
    rw [pairChoose.eq_3, pairChoose.eq_3, ih1, ih2, Nat.add_comm]

theorem pairChoose_step_right (m n : Nat) (hm : 0 < m) :
    pairChoose m n < pairChoose m (n+1) := by
  cases m with
  | zero => omega
  | succ m =>
    rw [pairChoose.eq_3]
    have hp := pairChoose_pos m (n+1)
    omega

theorem pairChoose_strict_right (m u v : Nat) (hm : 0 < m) (huv : u < v) :
    pairChoose m u < pairChoose m v := by
  have z : v = u + (v-u) := by omega
  have a : ∀ t, 0 < t → pairChoose m u < pairChoose m (u+t) := by
    intro t ht
    induction t with
    | zero => omega
    | succ t ih =>
      by_cases h : t=0
      · subst t
        simpa using pairChoose_step_right m u hm
      · exact Nat.lt_trans (ih (by omega)) (by simpa only [Nat.add_succ] using pairChoose_step_right m (u+t) hm)
  rw [z]
  exact a (v-u) (by omega)

theorem pairChoose_one_right (m : Nat) : pairChoose m 1 = m+1 := by
  induction m with
  | zero => simp [pairChoose]
  | succ m ih => rw [pairChoose, ih, pairChoose]

theorem pairChoose_interior_lb (m n : Nat) (hm : 0 < m) (hn : 0 < n) :
    m+n ≤ pairChoose m n := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases hz : n=0
    · subst n; simp [pairChoose_one_right]
    · have h := ih (by omega)
      have g := pairChoose_step_right m n hm
      omega

theorem binom_pair (m n : Nat) : binom (m+n) m = pairChoose m n := by
  unfold binom
  rw [ite_eq_left (by omega : m ≤ m+n)]
  congr 1
  omega

theorem binom_pos_iff (n k : Nat) : 0 < binom n k ↔ k≤n := by
  unfold binom
  split
  · rename_i h; simp [h, pairChoose_pos]
  · rename_i h; simp [h]

theorem binom_zero_lower (n : Nat) : binom n 0 = 1 := by simp [binom,pairChoose]

theorem binom_diagonal (n : Nat) : binom n n = 1 := by
  have h := binom_pair n 0
  simp at h
  cases n <;> simpa [pairChoose] using h

theorem fingerprint_abs (k r : Nat) : (fingerprint k r).natAbs = k*binom (k-1) r := by
  unfold fingerprint
  split <;> simp [Int.natAbs_mul]

theorem binomial_cross_lt_iff (k d h q : Nat) :
    pairChoose k (q+(d+h)) < pairChoose (k+d) q ↔
    rise k d * rise (q+k+d) h < rise q (d+h) := by
  have z := binomial_cross_identity k d h q
  have hp := rise_pos q (d+h)
  have hc := pairChoose_pos (k+d) q
  constructor
  · intro hlt
    have g := Nat.mul_lt_mul_of_pos_right hlt hp
    rw [z] at g
    exact (Nat.mul_lt_mul_left hc).mp g
  · intro hlt
    have g := Nat.mul_lt_mul_of_pos_left hlt hc
    rw [←z] at g
    exact (Nat.mul_lt_mul_right hp).mp g

theorem binomial_cross_gt_iff (k d h q : Nat) :
    pairChoose (k+d) q < pairChoose k (q+(d+h)) ↔
    rise q (d+h) < rise k d * rise (q+k+d) h := by
  have z := binomial_cross_identity k d h q
  have hp := rise_pos q (d+h)
  have hc := pairChoose_pos (k+d) q
  constructor
  · intro hlt
    have g := Nat.mul_lt_mul_of_pos_right hlt hp
    rw [z] at g
    exact (Nat.mul_lt_mul_left hc).mp g
  · intro hlt
    have g := Nat.mul_lt_mul_of_pos_left hlt hc
    rw [←z] at g
    exact (Nat.mul_lt_mul_right hp).mp g

-- A universal exact adjacent-bracket certificate; no numerical root approximation.
theorem adjacent_bracket_excludes (e h l T j q : Nat) (he : h < e)
    (a : rise j e < T*rise (j+l) h)
    (b : T*rise (j+1+l) h < rise (j+1) e) :
    rise q e ≠ T*rise (q+l) h := by
  intro eq
  by_cases hq : q ≤ j
  · rcases Nat.lt_or_eq_of_le hq with hlt | heq
    · have z := crossing_strict hlt he l
      rw [eq] at z
      have w : (T*rise (j+l) h)*rise (q+l) h < rise j e*rise (q+l) h := by
        simpa only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using z
      have w2 := (Nat.mul_lt_mul_right (rise_pos (q+l) h)).mp w
      omega
    · subst q; omega
  · have hq2 : j+1 ≤ q := by omega
    rcases Nat.lt_or_eq_of_le hq2 with hlt | heq
    · have z := crossing_strict hlt he l
      rw [eq] at z
      have w : rise (j+1) e*rise (q+l) h < (T*rise (j+1+l) h)*rise (q+l) h := by
        simpa only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using z
      have w2 := (Nat.mul_lt_mul_right (rise_pos (q+l) h)).mp w
      omega
    · subst q; omega

-- Integer-only Bernoulli-type estimate for the actual rising products.
theorem product_loss (l k h : Nat) :
    (l+k+2)*rise (l+1) h + h*k*rise (l+k+1) h ≥
      (l+k+2)*rise (l+k+1) h := by
  induction h with
  | zero => simp [rise]
  | succ h ih =>
    let A := l+1+h+1
    let B := l+k+1+h+1
    let U := l+k+2
    have hAB : A+k=B := by dsimp [A,B]; omega
    have hUB : U≤B := by dsimp [U,B]; omega
    have hA : A≤B := by omega
    have h1 := Nat.mul_le_mul_right A ih
    have h2 := Nat.mul_le_mul_left (h*k*rise (l+k+1) h) hA
    have h3 := Nat.mul_le_mul_left (k*rise (l+k+1) h) hUB
    change U*rise (l+1) h + h*k*rise (l+k+1) h ≥ U*rise (l+k+1) h at ih
    change U*(rise (l+1) h*A)+(h+1)*k*(rise (l+k+1) h*B) ≥ U*(rise (l+k+1) h*B)
    calc
      U*(rise (l+k+1) h*B) = (U*rise (l+k+1) h)*A + (k*rise (l+k+1) h)*U := by
        rw [←hAB,Nat.mul_add,Nat.mul_add]; ac_rfl
      _ ≤ (U*rise (l+1) h+h*k*rise (l+k+1) h)*A + (k*rise (l+k+1) h)*B := Nat.add_le_add h1 h3
      _ = U*(rise (l+1) h*A)+(h*k*rise (l+k+1) h)*A+(k*rise (l+k+1) h)*B := by
        rw [Nat.add_mul]; ac_rfl
      _ ≤ U*(rise (l+1) h*A)+(h*k*rise (l+k+1) h)*B+(k*rise (l+k+1) h)*B := Nat.add_le_add_right (Nat.add_le_add_left h2 _) _
      _ = _ := by
        have hs : (h+1)*k*(rise (l+k+1) h*B) =
            (h*k*rise (l+k+1) h)*B+(k*rise (l+k+1) h)*B := by
          rw [Nat.add_mul,Nat.one_mul,Nat.add_mul]
          ac_rfl
        rw [hs,Nat.add_assoc]

-- Exact identity comparing the adjacent complement q=k+1.
theorem adjacent_complement_identity (k l h : Nat) :
    pairChoose k (l+1+h)*((l+1)*rise (l+1) h) =
      pairChoose (k+1) l*((k+1)*rise (l+k+1) h) := by
  have a := pairChoose_factorial k (l+1+h)
  have b := pairChoose_factorial (k+1) l
  have f1 : fac (l+1+h) = fac l*((l+1)*rise (l+1) h) := by
    rw [fac_add (l+1) h, fac_add l 1]
    simp [rise,Nat.mul_assoc]
  have f2 : fac (k+1)=fac k*(k+1) := by rw [fac_add k 1]; simp [rise]
  have f3 : fac (k+(l+1+h))=fac (k+1+l)*rise (l+k+1) h := by
    have w : k+(l+1+h)=k+1+l+h := by omega
    rw [w,fac_add]
    congr 2 <;> omega
  rw [f1,f3,←b,f2] at a
  have z : (fac k*fac l)*(pairChoose k (l+1+h)*((l+1)*rise (l+1) h)) =
      (fac k*fac l)*(pairChoose (k+1) l*((k+1)*rise (l+k+1) h)) := by
    calc
      _ = pairChoose k (l+1+h)*fac k*(fac l*((l+1)*rise (l+1) h)) := by ac_rfl
      _ = _ := by rw [a]; ac_rfl
  exact Nat.mul_left_cancel (Nat.mul_pos (rise_pos 0 k) (rise_pos 0 l)) z

-- Sufficient general large-gap condition, independent of any fingerprint premise.
theorem adjacent_complement_test (k l h : Nat)
    (hg : (l+1)*(h*k)+(k+1)*(l+k+2) < (l+1)*(l+k+2)) :
    pairChoose k (l+1+h) < pairChoose (k+1) l := by
  let U := l+k+2
  let A := rise (l+1) h
  let B := rise (l+k+1) h
  have hp := product_loss l k h
  change U*A+h*k*B≥U*B at hp
  have h1 := Nat.mul_le_mul_left (l+1) hp
  rw [Nat.mul_add] at h1
  have hh := Nat.mul_lt_mul_of_pos_right hg (rise_pos (l+k+1) h)
  change ((l+1)*(h*k)+(k+1)*U)*B < ((l+1)*U)*B at hh
  rw [Nat.add_mul] at hh
  have h2 : U*((k+1)*B) < U*((l+1)*A) := by
    have x : (l+1)*(U*B) = (l+1)*U*B := by ac_rfl
    have y : (l+1)*(h*k*B) = (l+1)*(h*k)*B := by ac_rfl
    have z : (l+1)*(U*A) = U*((l+1)*A) := by ac_rfl
    have w : (k+1)*U*B = U*((k+1)*B) := by ac_rfl
    rw [x,y,z] at h1
    rw [w] at hh
    omega
  have h3 := (Nat.mul_lt_mul_left (by dsimp [U]; omega : 0<U)).mp h2
  have z := adjacent_complement_identity k l h
  change pairChoose k (l+1+h)*((l+1)*A) = pairChoose (k+1) l*((k+1)*B) at z
  have v := Nat.mul_lt_mul_of_pos_left h3 (pairChoose_pos (k+1) l)
  rw [←z] at v
  exact (Nat.mul_lt_mul_right (Nat.mul_pos (by omega) (rise_pos (l+1) h))).mp v

theorem general_gap_no_pascal_crossing (k d h q : Nat) (hk : 0<k) (hd : 0<d) (hh : 0<h)
    (hg : (k+d+1)*(h*k)+(k+1)*(k+d+k+2) < (k+d+1)*(k+d+k+2)) :
    pairChoose k (q+(d+h)) ≠ pairChoose (k+d) q := by
  have a : pairChoose (k+d) k < pairChoose k (k+(d+h)) := by
    rw [pairChoose_symm (k+d) k]
    exact pairChoose_strict_right k (k+d) (k+(d+h)) hk (by omega)
  have b : pairChoose k (k+1+(d+h)) < pairChoose (k+d) (k+1) := by
    have g := adjacent_complement_test k (k+d) h hg
    rw [pairChoose_symm (k+1) (k+d)] at g
    have w : k+1+(d+h)=k+d+1+h := by omega
    simpa only [w] using g
  have a' := (binomial_cross_gt_iff k d h k).mp a
  have b' := (binomial_cross_lt_iff k d h (k+1)).mp b
  intro eq
  have eq' := (binomial_cross_iff k d h q).mp eq
  apply adjacent_bracket_excludes (d+h) h (k+d) (rise k d) k q (by omega) _ _ _
  · simpa only [Nat.add_assoc] using a'
  · simpa only [Nat.add_assoc] using b'
  · simpa only [Nat.add_assoc] using eq'

theorem gap_test_of_degree (k l h : Nat) (hk : 0<k) (hh : 0<h) (hl : k*(h+1)≤l) :
    (l+1)*(h*k)+(k+1)*(l+k+2) < (l+1)*(l+k+2) := by
  have kl : k<l := by
    have w : 2≤h+1 := by omega
    have z := Nat.mul_le_mul_left k w
    rw [Nat.mul_comm k 2] at z
    omega
  have he : h*k + 2*(k+1) ≤ l+k+2 := by
    rw [Nat.mul_add,Nat.mul_one,Nat.mul_comm k h] at hl
    omega
  have h1 := Nat.mul_le_mul_left (l+1) he
  rw [Nat.mul_add] at h1
  have h2 := Nat.mul_lt_mul_of_pos_left (by omega : l+k+2 < 2*(l+1)) (by omega : 0<k+1)
  have z : (k+1)*(2*(l+1))=(l+1)*(2*(k+1)) := by ac_rfl
  rw [z] at h2
  omega

theorem large_gap_no_pascal_crossing (k d h q : Nat) (hk : 3≤k) (hh : 0<h)
    (hmax : h≤k-2) (hl : k*(k-1)≤k+d) :
    pairChoose k (q+(d+h)) ≠ pairChoose (k+d) q := by
  have hg : k*(h+1)≤k+d := by
    exact Nat.le_trans (Nat.mul_le_mul_left k (by omega)) hl
  have hd : 0<d := by
    have w : 2≤h+1 := by omega
    have z := Nat.mul_le_mul_left k w
    rw [Nat.mul_comm k 2] at z
    omega
  exact general_gap_no_pascal_crossing k d h q (by omega) hd hh
    (gap_test_of_degree k (k+d) h (by omega) hh hg)

-- The literal endpoint source implication, with the intended positive-value guard.
theorem endpoint_fingerprint_exclusion (k l r x : Nat) (hk : 0<k) (hkl : k<l)
    (hr : r<k) (hf : fingerprint k r = fingerprint l 0) (hp : 0<binom x l) :
    binom (x+r) k ≠ binom x l := by
  have f := congrArg Int.natAbs hf
  rw [fingerprint_abs,fingerprint_abs,binom_zero_lower,Nat.mul_one] at f
  have rpos : 0<r := by
    by_cases h : 0<r
    · exact h
    · have z : r=0 := by omega
      rw [z,binom_zero_lower,Nat.mul_one] at f
      omega
  have rmax : r≤k-2 := by
    by_cases h : r≤k-2
    · exact h
    · have z : r=k-1 := by omega
      rw [z,binom_diagonal,Nat.mul_one] at f
      omega
  have k3 : 3≤k := by omega
  have hbin : k-1≤binom (k-1) r := by
    have z : k-1=r+(k-1-r) := by omega
    have a : binom (k-1) r=pairChoose r (k-1-r) := by
      unfold binom
      rw [ite_eq_left (by omega : r≤k-1)]
    rw [a]
    have g := pairChoose_interior_lb r (k-1-r) rpos (by omega)
    omega
  have gap : k*(k-1)≤l := by rw [←f]; exact Nat.mul_le_mul_left k hbin
  have xl := (binom_pos_iff x l).mp hp
  let q := x-l
  let d := l-k
  have h1 : k+d=l := by dsimp [d]; omega
  have h2 : x=l+q := by dsimp [q]; omega
  have a : x+r=k+(q+(d+r)) := by omega
  have b : x=(k+d)+q := by omega
  have a' : binom (x+r) k=pairChoose k (q+(d+r)) := by rw [a,binom_pair]
  have b' : binom x l=pairChoose (k+d) q := by rw [←h1,b,binom_pair]
  rw [a',b']
  exact large_gap_no_pascal_crossing k d r q k3 rpos rmax (by rw [h1]; exact gap)

#print axioms literal_counterexample
#print axioms zero_with_nonadjacent_tops
#print axioms crossing_strict
#print axioms pairChoose_factorial
#print axioms binomial_cross_iff
#print axioms unique_pascal_crossing
#print axioms adjacent_bracket_excludes
#print axioms product_loss
#print axioms adjacent_complement_identity
#print axioms general_gap_no_pascal_crossing
#print axioms gap_test_of_degree
#print axioms large_gap_no_pascal_crossing
#print axioms endpoint_fingerprint_exclusion
end Fingerprint90
