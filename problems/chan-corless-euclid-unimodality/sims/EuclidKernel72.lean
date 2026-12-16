import Std

namespace EuclidKernel72
set_option maxHeartbeats 0
set_option maxRecDepth 10000

-- K(u,r) = [x^r](x+x^2)^u; signed r avoids truncated predecessor errors.
def K : Nat → Int → Int
  | 0, r => if r = 0 then 1 else 0
  | u+1, r => K u (r-1) + K u (r-2)

theorem K_nonneg (u : Nat) (r : Int) : 0 ≤ K u r := by
  induction u generalizing r with
  | zero => simp [K]; split <;> omega
  | succ u ih => simp [K]; have h1 := ih (r-1); have h2 := ih (r-2); omega

theorem K_zero (u : Nat) (r : Int) (h : r < (u:Int) ∨ (2*(u:Int)) < r) : K u r = 0 := by
  induction u generalizing r with
  | zero => simp [K]; omega
  | succ u ih =>
    have h1 : K u (r-1)=0 := ih _ (by omega)
    have h2 : K u (r-2)=0 := ih _ (by omega)
    simp [K,h1,h2]

theorem K_pos (u : Nat) (r : Int) (hl : (u:Int) ≤ r) (hr : r ≤ 2*(u:Int)) : 0 < K u r := by
  induction u generalizing r with
  | zero =>
    have e : r=0 := by omega
    simp [K,e]
  | succ u ih =>
    rw [K]
    by_cases h : r ≤ 2*(u:Int)+1
    · have h1 := ih (r-1) (by omega) (by omega)
      have h2 := K_nonneg u (r-2)
      omega
    · have h1 := ih (r-2) (by omega) (by omega)
      have h2 := K_nonneg u (r-1)
      omega

theorem K_support (u : Nat) (r : Int) (h : K u r ≠ 0) : (u:Int) ≤ r ∧ r ≤ 2*(u:Int) := by
  by_cases H : r < (u:Int) ∨ 2*(u:Int) < r
  · exact False.elim (h (K_zero u r H))
  · omega

-- The exact consecutive binomial ratio, valid also at zero support boundaries.
theorem K_ratio (u : Nat) (r : Int) :
    (r-(u:Int)+1)*K u (r+1) = (2*(u:Int)-r)*K u r := by
  induction u generalizing r with
  | zero =>
    by_cases h : r=0
    · simp [K,h]
    · by_cases h' : r+1=0
      · simp [K,h,h']
      · simp [K,h,h']
  | succ u ih =>
    have h1 := ih (r-1)
    have h2 := ih (r-2)
    simp only [K, Int.natCast_succ]
    have e1 : r+1-1=r := by omega
    have e2 : r+1-2=r-1 := by omega
    have e3 : r-1+1=r := by omega
    have e4 : r-2+1=r-1 := by omega
    rw [e1,e2]
    rw [e3] at h1
    rw [e4] at h2
    grind

-- n/u*K(u,n)=K(u,n)+K(u-1,n-2), cross-multiplied.
theorem K_count (u : Nat) (r : Int) :
    (r-(u+1:Int))*K (u+1) r = (u+1:Int)*K u (r-2) := by
  have h := K_ratio u (r-2)
  have e : r-2+1=r-1 := by omega
  rw [e] at h
  simp only [K]
  grind

-- Total positivity of order two for adjacent columns, including support boundaries.
theorem K_TP2 (u v : Nat) (r : Int) (huv : u ≤ v) :
    0 ≤ K u r*K v (r+1)-K v r*K u (r+1) := by
  have ha := K_nonneg u r; have hb := K_nonneg u (r+1)
  have hc := K_nonneg v r; have hd := K_nonneg v (r+1)
  by_cases H : K v r*K u (r+1)=0
  · rw [H, Int.sub_zero]; exact Int.mul_nonneg ha hd
  have hc0 : K v r ≠ 0 := by intro e; rw [e,Int.zero_mul] at H; exact H rfl
  have hb0 : K u (r+1) ≠ 0 := by intro e; rw [e,Int.mul_zero] at H; exact H rfl
  obtain ⟨hlv,hrv⟩ := K_support v r hc0
  obtain ⟨hlu,hru⟩ := K_support u (r+1) hb0
  have hr0 : 0 ≤ r := by omega
  have hp : 0 < r-(u:Int)+1 := by omega
  have hq : 0 < r-(v:Int)+1 := by omega
  have hpq := Int.mul_pos hp hq
  have hUV := Int.mul_nonneg (show 0 ≤ (v:Int)-(u:Int) by omega) (show 0 ≤ r+2 by omega)
  have hRHS := Int.mul_nonneg (Int.mul_nonneg hUV ha) hc
  have h1 := K_ratio u r; have h2 := K_ratio v r
  have he : (r-(u:Int)+1)*(r-(v:Int)+1)*(K u r*K v (r+1)-K v r*K u (r+1)) =
      ((v:Int)-(u:Int))*(r+2)*K u r*K v r := by
    have e1 := congrArg (fun x : Int => x*((r-(v:Int)+1)*K v r)) h1
    have e2 := congrArg (fun x : Int => x*((r-(u:Int)+1)*K u r)) h2
    grind
  by_cases hneg : 0 ≤ K u r*K v (r+1)-K v r*K u (r+1)
  · exact hneg
  have hneg' : 0 < -(K u r*K v (r+1)-K v r*K u (r+1)) := by omega
  have hbad := Int.mul_pos hpq hneg'
  grind

-- Bounded integer sums.  No external library or nonstandard axioms.
def S : Nat → (Nat → Int) → Int
  | 0, _ => 0
  | m+1, f => S m f + f m

theorem S_congr (m : Nat) (f g : Nat → Int) (h : ∀ t, t<m → f t=g t) : S m f=S m g := by
  induction m with
  | zero => rfl
  | succ m ih => rw [S,S,ih (fun t ht=>h t (by omega)),h m (by omega)]

theorem S_add (m : Nat) (f g : Nat → Int) : S m (fun t=>f t+g t)=S m f+S m g := by
  induction m with
  | zero => simp [S]
  | succ m ih => simp only [S,ih]; omega

theorem S_sub (m : Nat) (f g : Nat → Int) : S m (fun t=>f t-g t)=S m f-S m g := by
  induction m with
  | zero => simp [S]
  | succ m ih => simp only [S,ih]; omega

theorem S_zero (m : Nat) : S m (fun _=>0)=0 := by induction m <;> simp_all [S]

theorem S_nonneg (m : Nat) (f : Nat → Int) (h : ∀ t, t<m → 0 ≤ f t) : 0 ≤ S m f := by
  induction m with
  | zero => simp [S]
  | succ m ih =>
    have h1 := ih (fun t ht=>h t (by omega)); have h2 := h m (by omega)
    simp only [S]; omega

theorem S_shift (m : Nat) (f : Nat → Int) : S (m+1) f=f 0+S m (fun t=>f (t+1)) := by
  induction m with
  | zero => simp [S]
  | succ m ih =>
    change S (m+1) f+f (m+1)=f 0+(S m (fun t=>f (t+1))+f (m+1))
    omega

theorem S_telescope (m : Nat) (f : Nat → Int) : S m (fun t=>f (t+1)-f t)=f m-f 0 := by
  induction m with
  | zero => simp [S]
  | succ m ih => simp only [S,ih]; omega

-- The interval [i,i+m] at total parent count 2*i+m.
def Q (i m : Nat) (a b : Int) : Int := S (m+1) (fun t=> K (i+t) a*K (i+m-t) b)
def H (i m : Nat) (a b : Int) : Int := Q i m (a-1) b-Q i m a (b-1)

theorem Q_neg (i m : Nat) (a b : Int) (h : a<0 ∨ b<0) : Q i m a b=0 := by
  unfold Q
  rw [S_congr (m+1) _ (fun _=>0)]
  · exact S_zero _
  · intro t ht
    cases h with
    | inl ha => rw [K_zero (i+t) a (Or.inl (by omega)),Int.zero_mul]
    | inr hb => rw [K_zero (i+m-t) b (Or.inl (by omega)),Int.mul_zero]

theorem H_neg (i m : Nat) (a b : Int) (h : a<0 ∨ b<0) : H i m a b=0 := by
  unfold H
  rw [Q_neg i m (a-1) b (by omega),Q_neg i m a (b-1) (by omega)]
  omega

-- Coefficientwise telescoping form of (1+x+y)(x-y)Q.
theorem H_plus (i m : Nat) (a b : Int) :
    H i m a b+H i m (a-1) b+H i m a (b-1) =
    K (i+m+1) a*K i b-K i a*K (i+m+1) b := by
  let F : Nat → Int := fun t=>K (i+t) a*K (i+m+1-t) b
  have e1 : Q i m (a-1) b+Q i m (a-2) b=S (m+1) (fun t=>K (i+t+1) a*K (i+m-t) b) := by
    unfold Q
    rw [← S_add]
    apply S_congr
    intro t ht
    rw [K]
    grind
  have e2 : Q i m a (b-1)+Q i m a (b-2)=S (m+1) (fun t=>K (i+t) a*K (i+m-t+1) b) := by
    unfold Q
    rw [← S_add]
    apply S_congr
    intro t ht
    rw [K]
    grind
  have e3 : S (m+1) (fun t=>K (i+t+1) a*K (i+m-t) b)-S (m+1) (fun t=>K (i+t) a*K (i+m-t+1) b) = S (m+1) (fun t=>F (t+1)-F t) := by
    rw [← S_sub]
    apply S_congr
    intro t ht
    unfold F
    have h1 : i+(t+1)=i+t+1 := by omega
    have h2 : i+m+1-(t+1)=i+m-t := by omega
    have h3 : i+m+1-t=i+m-t+1 := by omega
    rw [h1,h2,h3]
  have e4 := S_telescope (m+1) F
  have e5 : F (m+1)-F 0=K (i+m+1) a*K i b-K i a*K (i+m+1) b := by
    unfold F
    have h1 : i+(m+1)=i+m+1 := by omega
    have h2 : i+m+1-(m+1)=i := by omega
    simp [h1,h2]
  unfold H
  have z1 : a-1-1=a-2 := by omega
  have z2 : b-1-1=b-2 := by omega
  rw [z1,z2]
  omega

-- Pulling one f(x) and one f(y) out of every summand.
theorem Q_shift (i m : Nat) (a b : Int) :
    Q (i+1) m a b=Q i m (a-1) (b-1)+Q i m (a-1) (b-2)+Q i m (a-2) (b-1)+Q i m (a-2) (b-2) := by
  unfold Q
  rw [← S_add,← S_add,← S_add]
  apply S_congr
  intro t ht
  have h1 : i+1+t=i+t+1 := by omega
  have h2 : i+1+m-t=i+m-t+1 := by omega
  rw [h1,h2,K,K]
  grind

theorem H_shift (i m : Nat) (a b : Int) :
    H (i+1) m a b = K (i+m+1) (a-1)*K i (b-1)-K i (a-1)*K (i+m+1) (b-1)+H i m (a-2) (b-2) := by
  have h := H_plus i m (a-1) (b-1)
  unfold H at *
  rw [Q_shift,Q_shift]
  have h1 : a-1-1=a-2 := by omega
  have h2 : b-1-1=b-2 := by omega
  have h3 : a-1-2=a-2-1 := by omega
  have h4 : b-1-2=b-2-1 := by omega
  simp only [h1,h2,h3,h4,show a-2-1=a-3 by omega,show b-2-1=b-3 by omega] at h ⊢
  omega

-- The full interval has no interior determinant coefficient.
theorem H_base_nat (m a b : Nat) (ha : a ≤ m) (hb : b ≤ m) : H 0 m (a:Int) (b:Int)=0 := by
  have e1 : H 0 m ((a:Int)-1) (b:Int)=0 := by
    by_cases h : a=0
    · exact H_neg 0 m _ _ (Or.inl (by omega))
    · have he : ((a-1:Nat):Int)=(a:Int)-1 := by omega
      rw [← he]
      exact H_base_nat m (a-1) b (by omega) hb
  have e2 : H 0 m (a:Int) ((b:Int)-1)=0 := by
    by_cases h : b=0
    · exact H_neg 0 m _ _ (Or.inr (by omega))
    · have he : ((b-1:Nat):Int)=(b:Int)-1 := by omega
      rw [← he]
      exact H_base_nat m a (b-1) ha (by omega)
  have h := H_plus 0 m (a:Int) (b:Int)
  have za : K (0+m+1) (a:Int)=0 := K_zero _ _ (Or.inl (by omega))
  have zb : K (0+m+1) (b:Int)=0 := K_zero _ _ (Or.inl (by omega))
  rw [e1,e2,za,zb,Int.zero_mul,Int.mul_zero] at h
  omega
termination_by a+b

theorem H_base (m : Nat) (a b : Int) (ha : a ≤ (m:Int)) (hb : b ≤ (m:Int)) : H 0 m a b=0 := by
  by_cases hn : a<0 ∨ b<0
  · exact H_neg 0 m a b hn
  have h1 : (a.toNat:Int)=a := Int.toNat_of_nonneg (by omega)
  have h2 : (b.toNat:Int)=b := Int.toNat_of_nonneg (by omega)
  have h := H_base_nat m a.toNat b.toNat (by omega) (by omega)
  rwa [h1,h2] at h

-- All interior binomial-kernel determinants, with no numerical cutoff.
theorem L_nonneg (i m : Nat) (r : Int) (hr : r < (2*(i:Int)+(m:Int))) : 0 ≤ H i m (r+1) r := by
  induction i generalizing r with
  | zero => rw [H_base m (r+1) r (by omega) (by omega)]
            omega
  | succ i ih =>
    have h := H_shift i m (r+1) r
    have e1 : r+1-1=r := by omega
    have e2 : r+1-2=(r-2)+1 := by omega
    rw [e1,e2] at h
    have h1 := K_TP2 i (i+m+1) (r-1) (by omega)
    have e3 : r-1+1=r := by omega
    rw [e3] at h1
    have h2 := ih (r-2) (by omega)
    rw [Int.mul_comm (K i (r-1)),Int.mul_comm (K (i+m+1) (r-1))] at h1
    omega

-- Explicit first-term lower bound, used to charge the exceptional top boundary.
theorem L_shift_lower (i m : Nat) (r : Int) (hr : r < (2*((i+1:Nat):Int)+(m:Int))) :
    K (i+m+1) r*K i (r-1)-K i r*K (i+m+1) (r-1) ≤ H (i+1) m (r+1) r := by
  have h := H_shift i m (r+1) r
  have e1 : r+1-1=r := by omega
  have e2 : r+1-2=(r-2)+1 := by omega
  rw [e1,e2] at h
  have h2 := L_nonneg i m (r-2) (by omega)
  omega

-- Reversal and coefficient symmetry identify H with the manuscript's L.
theorem S_reverse (m : Nat) (f : Nat → Int) : S (m+1) (fun t=>f (m-t))=S (m+1) f := by
  induction m generalizing f with
  | zero => simp [S]
  | succ m ih =>
    change S (m+1) (fun t=>f (m+1-t))+f (m+1-(m+1))=S (m+1+1) f
    have e : S (m+1) (fun t=>f (m+1-t))=S (m+1) (fun t=>f ((m-t)+1)) := by
      apply S_congr
      intro t ht
      congr 1
      omega
    rw [e,ih (fun t=>f (t+1)),S_shift (m+1) f]
    simp
    omega

theorem Q_symm (i m : Nat) (a b : Int) : Q i m a b=Q i m b a := by
  unfold Q
  rw [← S_reverse m (fun t=>K (i+t) b*K (i+m-t) a)]
  apply S_congr
  intro t ht
  have e1 : i+(m-t)=i+m-t := by omega
  have e2 : i+m-(m-t)=i+t := by omega
  rw [e1,e2,Int.mul_comm]

def L (i m : Nat) (r : Int) : Int := S (m+1) (fun t=> K (i+t) r*K (i+m-t) r-K (i+t) (r-1)*K (i+m-t) (r+1))

theorem L_eq_H (i m : Nat) (r : Int) : L i m r=H i m (r+1) r := by
  unfold L H
  rw [S_sub]
  have e : r+1-1=r := by omega
  rw [e,Q_symm i m (r+1) (r-1)]
  rfl

theorem L_interior (i m : Nat) (r : Int) (hr : r < (2*(i:Int)+(m:Int))) : 0 ≤ L i m r := by
  rw [L_eq_H]
  exact L_nonneg i m r hr

theorem L_full_zero (m : Nat) (r : Int) (hr : r < (m:Int)) : L 0 m r=0 := by
  rw [L_eq_H]
  exact H_base m _ _ (by omega) (by omega)

theorem K_top (u : Nat) : K u (2*(u:Int))=1 := by
  induction u with
  | zero => simp [K]
  | succ u ih =>
    rw [K]
    have e1 : 2*((u+1:Nat):Int)-1=2*(u:Int)+1 := by omega
    have e2 : 2*((u+1:Nat):Int)-2=2*(u:Int) := by omega
    rw [e1,e2, K_zero u _ (Or.inr (by omega)),ih]
    omega

theorem K_low (u : Nat) : K u (u:Int)=1 := by
  induction u with
  | zero => simp [K]
  | succ u ih =>
    rw [K]
    have e1 : ((u+1:Nat):Int)-1=(u:Int) := by omega
    have e2 : ((u+1:Nat):Int)-2=(u:Int)-1 := by omega
    rw [e1,e2,ih,K_zero u _ (Or.inl (by omega))]
    omega

theorem S_single (m j : Nat) (f : Nat → Int) (hj : j<m) (h : ∀ t, t<m → t≠j → f t=0) : S m f=f j := by
  induction m with
  | zero => omega
  | succ m ih =>
    by_cases he : j=m
    · subst j
      rw [S,S_congr m f (fun _=>0) (fun t ht=>h t (by omega) (by omega)),S_zero]
      omega
    · rw [S,ih (by omega) (fun t ht hn=>h t (by omega) hn),h m (by omega) (by omega)]
      omega

theorem Q_above (i m : Nat) (a b : Int) (h : 2*(2*(i:Int)+(m:Int)) < a+b) : Q i m a b=0 := by
  unfold Q
  rw [S_congr (m+1) _ (fun _=>0)]
  · exact S_zero _
  · intro t ht
    by_cases e1 : a≤2*((i+t:Nat):Int)
    · have e2 : 2*((i+m-t:Nat):Int)<b := by omega
      rw [K_zero _ _ (Or.inr e2),Int.mul_zero]
    · rw [K_zero _ _ (Or.inr (by omega)),Int.zero_mul]

-- If the sum of exponents saturates total degree, at most a single summand survives.
theorem Q_top (i m : Nat) (a b : Int) (h : a+b=2*(2*(i:Int)+(m:Int))) :
    Q i m a b = if ∃ t : Nat, t≤m ∧ a=2*((i+t:Nat):Int) then 1 else 0 := by
  classical
  by_cases he : ∃ t : Nat, t≤m ∧ a=2*((i+t:Nat):Int)
  · obtain ⟨j,hj,haj⟩ := he
    rw [ite_eq_left ⟨j,hj,haj⟩]
    unfold Q
    rw [S_single (m+1) j _ (by omega)]
    · have hbj : b=2*((i+m-j:Nat):Int) := by omega
      rw [haj,hbj,K_top,K_top]
      omega
    · intro t ht hne
      by_cases htj : t<j
      · rw [K_zero _ _ (Or.inr (by omega)),Int.zero_mul]
      · rw [K_zero (i+m-t) b (Or.inr (by omega)),Int.mul_zero]
  · rw [ite_eq_right he]
    unfold Q
    rw [S_congr (m+1) _ (fun _=>0)]
    · exact S_zero _
    · intro t ht
      have hne : a≠2*((i+t:Nat):Int) := by intro e; exact he ⟨t,by omega,e⟩
      by_cases ha : a<2*((i+t:Nat):Int)
      · rw [K_zero (i+m-t) b (Or.inr (by omega)),Int.mul_zero]
      · rw [K_zero _ _ (Or.inr (by omega)),Int.zero_mul]

theorem L_above (i m : Nat) (r : Int) (h : 2*(i:Int)+(m:Int)<r) : L i m r=0 := by
  rw [L_eq_H]
  unfold H
  rw [Q_above _ _ _ _ (by omega),Q_above _ _ _ _ (by omega)]
  omega

-- The unique exception is the top-degree parity sign, independent of i.
theorem L_top (i m : Nat) : L i m (2*(i:Int)+(m:Int))=if m%2=0 then 1 else -1 := by
  rw [L_eq_H]
  unfold H
  rw [Q_top _ _ _ _ (by omega),Q_top _ _ _ _ (by omega)]
  by_cases he : m%2=0
  · rw [ite_eq_left he]
    have h1 : ∃ t : Nat, t≤m ∧ 2*(i:Int)+(m:Int)+1-1=2*((i+t:Nat):Int) := ⟨m/2,by omega,by omega⟩
    have h2 : ¬∃ t : Nat, t≤m ∧ 2*(i:Int)+(m:Int)+1=2*((i+t:Nat):Int) := by
      intro ⟨t,ht,heq⟩
      omega
    rw [ite_eq_left h1,ite_eq_right h2]
    omega
  · rw [ite_eq_right he]
    have h1 : ¬∃ t : Nat, t≤m ∧ 2*(i:Int)+(m:Int)+1-1=2*((i+t:Nat):Int) := by
      intro ⟨t,ht,heq⟩
      omega
    have h2 : ∃ t : Nat, t≤m ∧ 2*(i:Int)+(m:Int)+1=2*((i+t:Nat):Int) := ⟨(m+1)/2,by omega,by omega⟩
    rw [ite_eq_right h1,ite_eq_left h2]
    omega

#print axioms K_ratio
#print axioms K_count
#print axioms K_TP2
#print axioms H_plus
#print axioms H_shift
#print axioms H_base
#print axioms L_nonneg
#print axioms L_shift_lower
#print axioms L_eq_H
#print axioms L_interior
#print axioms L_full_zero
#print axioms L_above
#print axioms L_top
end EuclidKernel72
