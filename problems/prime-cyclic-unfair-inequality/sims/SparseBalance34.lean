import Std

namespace SparseBalance34

theorem fractional_step {a b c K x y z : Nat}
    (hb : 0 < b) (hdom : b + c ≤ a)
    (hx : 0 < a*x ∧ a*x < K) (hz : a*z ≤ K)
    (heq : a*y + b*x + c*z = K) : 0 < a*y ∧ a*y < K := by
  have hxp : 0 < x := by
    apply Classical.byContradiction
    intro h
    have hx0 : x = 0 := by omega
    simp [hx0] at hx
  have hbx : 0 < b*x := Nat.mul_pos hb hxp
  constructor
  · apply Classical.byContradiction
    intro hn
    have hy0 : a*y = 0 := by omega
    have hmult : a*K = b*(a*x) + c*(a*z) := by
      calc
        a*K = a*(a*y + b*x + c*z) := by rw [heq]
        _ = b*(a*x) + c*(a*z) := by
          rw [hy0]
          simp [Nat.mul_add, Nat.mul_left_comm]
    have hbnd := Nat.mul_lt_mul_of_pos_left hx.2 hb
    have hcnd := Nat.mul_le_mul_left c hz
    have hs : (b+c)*K ≤ a*K := Nat.mul_le_mul_right K hdom
    rw [Nat.add_mul] at hs
    omega
  · omega

theorem binary_step {a b c K x y z : Nat}
    (_ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hK : 0 < K)
    (hdom : b+c ≤ a) (hx : a*x = K)
    (hy : a*y = 0 ∨ a*y = K) (hz : a*z ≤ K)
    (heq : a*y + b*x + c*z = K) : a*y = 0 ∧ a*z = K := by
  have hxp : 0 < x := by
    apply Classical.byContradiction
    intro h
    have hx0 : x = 0 := by omega
    simp [hx0] at hx
    omega
  have hbx : 0 < b*x := Nat.mul_pos hb hxp
  have hy0 : a*y = 0 := by omega
  have hmult : a*K = b*K + c*(a*z) := by
    calc
      a*K = a*(a*y + b*x + c*z) := by rw [heq]
      _ = b*(a*x) + c*(a*z) := by
        rw [hy0]
        simp [Nat.mul_add, Nat.mul_left_comm]
      _ = b*K + c*(a*z) := by rw [hx]
  have hs : (b+c)*K ≤ a*K := Nat.mul_le_mul_right K hdom
  rw [Nat.add_mul] at hs
  refine ⟨hy0, ?_⟩
  apply Classical.byContradiction
  intro h
  have hlt : a*z < K := by omega
  have hclt := Nat.mul_lt_mul_of_pos_left hlt hc
  omega

def iter {ι : Type} (f : ι → ι) : Nat → ι → ι
  | 0, i => i
  | n+1, i => f (iter f n i)

theorem iter_closed {ι : Type} {f : ι → ι} {P : ι → Prop}
    (step : ∀ i, P i → P (f i)) {i : ι} (hi : P i) : ∀ n, P (iter f n i) := by
  intro n
  induction n with
  | zero => exact hi
  | succ n ih => exact step _ ih

theorem no_dominant {ι : Type} (P Q U : ι → ι) (Y : ι → Nat)
    (a b c K : Nat) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hK : 0 < K)
    (inv : ∀ i, P (U i) = i)
    (reachU : ∀ i j, ∃ n, iter U n i = j)
    (reachW : ∀ i j, ∃ n, iter (fun i => Q (U i)) n i = j)
    (flat : ∀ i, a*Y i+b*Y (P i)+c*Y (Q i)=0 ∨ a*Y i+b*Y (P i)+c*Y (Q i)=K)
    (hole : ∃ i, a*Y i+b*Y (P i)+c*Y (Q i)=0)
    (positive : ∃ i, a*Y i+b*Y (P i)+c*Y (Q i)=K) : a < b+c := by
  apply Classical.byContradiction
  intro hdom
  have hdom' : b+c ≤ a := by omega
  obtain ⟨i0, h0⟩ := hole
  have zero0 : a*Y i0 = 0 := by omega
  have bound : ∀ i, a*Y i ≤ K := by
    intro i
    rcases flat i with h | h <;> omega
  have rowU : ∀ i, 0 < Y i → a*Y (U i)+b*Y i+c*Y (Q (U i))=K := by
    intro i hi
    have hp := Nat.mul_pos hb hi
    have h := flat (U i)
    rw [inv] at h
    omega
  have nofrac : ∀ i, ¬ (0 < a*Y i ∧ a*Y i < K) := by
    intro i hi
    have step : ∀ j, (0 < a*Y j ∧ a*Y j < K) → (0 < a*Y (U j) ∧ a*Y (U j) < K) := by
      intro j hj
      have hp : 0 < Y j := by
        apply Classical.byContradiction
        intro hn
        have hz : Y j=0 := by omega
        simp [hz] at hj
      exact fractional_step hb hdom' hj (bound (Q (U j))) (rowU j hp)
    obtain ⟨n, hn⟩ := reachU i i0
    have h := iter_closed (f:=U) (P:=fun j => 0 < a*Y j ∧ a*Y j < K) step hi n
    rw [hn] at h
    omega
  have binary : ∀ i, a*Y i=0 ∨ a*Y i=K := by
    intro i
    have hn := nofrac i
    have hb' := bound i
    omega
  obtain ⟨ip, hp⟩ := positive
  have hsome : ∃ i, 0 < Y i := by
    apply Classical.byContradiction
    intro hn
    have hzero : ∀ i, Y i=0 := by
      intro i
      apply Classical.byContradiction
      intro hne
      exact hn ⟨i, by omega⟩
    rw [hzero ip, hzero (P ip), hzero (Q ip)] at hp
    simp at hp
    omega
  obtain ⟨i, hi⟩ := hsome
  have hfull : a*Y i=K := by
    have h := binary i
    have hpos := Nat.mul_pos ha hi
    omega
  have step : ∀ j, a*Y j=K → a*Y (Q (U j))=K := by
    intro j hj
    have hp : 0 < Y j := by
      apply Classical.byContradiction
      intro hn
      have hz : Y j=0 := by omega
      simp [hz] at hj
      omega
    exact (binary_step ha hb hc hK hdom' hj (binary (U j)) (bound (Q (U j))) (rowU j hp)).2
  obtain ⟨n, hn⟩ := reachW i i0
  have hf := iter_closed (f:=fun i => Q (U i)) (P:=fun j => a*Y j=K) step hfull n
  rw [hn] at hf
  omega

theorem degree_three_core {a b c K t u v y1 y2 : Nat}
    (hcK : Nat.Coprime c K) (haK : Nat.Coprime a K)
    (_hc : 0 < c)
    (hbal1 : a < b+c) (hbal2 : b < a+c) (hbal3 : c < a+b)
    (h1 : a*t+c*u=K) (h2 : b*t+c*v=K)
    (h3 : a*y2+b*y1=K) : a=1 ∧ b=1 ∧ c=1 := by
  have hct : Nat.Coprime c t := by
    apply Nat.gcd_eq_one_iff.mpr
    intro d hdc hdt
    have hdK : d ∣ K := by
      rw [← h1]
      exact Nat.dvd_add (Nat.dvd_trans hdt (Nat.dvd_mul_left t a))
        (Nat.dvd_trans hdc (Nat.dvd_mul_right c u))
    exact Nat.gcd_eq_one_iff.mp hcK d hdc hdK
  have hab : a=b := by
    apply Classical.byContradiction
    intro hne
    rcases Nat.lt_or_gt_of_ne hne with hlt | hgt
    · have hdiv : c ∣ (b-a)*t := by
        rw [Nat.sub_mul]
        have he : b*t-a*t=c*(u-v) := by
          rw [Nat.mul_sub]
          omega
        rw [he]
        exact Nat.dvd_mul_right c (u-v)
      have hd := hct.dvd_of_dvd_mul_right hdiv
      have hl := Nat.le_of_dvd (show 0 < b-a by omega) hd
      omega
    · have hdiv : c ∣ (a-b)*t := by
        rw [Nat.sub_mul]
        have he : a*t-b*t=c*(v-u) := by
          rw [Nat.mul_sub]
          omega
        rw [he]
        exact Nat.dvd_mul_right c (v-u)
      have hd := hct.dvd_of_dvd_mul_right hdiv
      have hl := Nat.le_of_dvd (show 0 < a-b by omega) hd
      omega
  have haD : a ∣ K := by
    rw [← h3, ← hab, ← Nat.mul_add]
    exact Nat.dvd_mul_right a (y2+y1)
  have ha1 : a=1 := Nat.gcd_eq_one_iff.mp haK a (Nat.dvd_refl a) haD
  omega

theorem quadratic_triangle_bound {u v s : Nat}
    (hu : 0 < u) (huv : u ≤ v) (hs : s < u) :
    (v-u)*(v-u)+(v-u)*s+s*s < v*v := by
  have h1 := Nat.mul_le_mul_left (v-u) (show s ≤ u by omega)
  have h2 := Nat.mul_le_mul_right s (show s ≤ u by omega)
  have h3 := Nat.mul_lt_mul_of_pos_left hs hu
  have hsum : v-u+u=v := by omega
  have h4 : (v-u)*(v-u)+(v-u)*u+u*u ≤ (v-u+u)*(v-u+u) := by
    rw [Nat.add_mul, Nat.mul_add, Nat.mul_add]
    omega
  rw [hsum] at h4
  omega

#print axioms fractional_step
#print axioms binary_step
#print axioms no_dominant
#print axioms degree_three_core
#print axioms quadratic_triangle_bound

end SparseBalance34
