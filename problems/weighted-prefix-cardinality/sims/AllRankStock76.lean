import Std

namespace AllRankStock76

def cum (h : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => cum h n + h n

def stock (h : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => 2 * stock h n + h n

def lower : Nat → Nat
  | 0 => 2
  | k+1 => 2*lower k + 4*3^k

theorem stock_shift (h : Nat → Nat) (b k : Nat) :
    2^k * stock h b ≤ stock h (b+k) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.pow_succ, Nat.mul_assoc]
    rw [show b + (k+1) = (b+k)+1 by omega, stock]
    rw [← Nat.mul_assoc, Nat.mul_comm (2^k) 2, Nat.mul_assoc]
    omega

theorem cum_growth (h : Nat → Nat) (e k : Nat) (a : Nat)
    (he : a ≤ h e)
    (hD : ∀ i, i < k → 2*cum h (e+1+i) ≤ h (e+1+i)) :
    a*3^k ≤ cum h (e+1+k) := by
  induction k with
  | zero => simp only [Nat.pow_zero, Nat.mul_one, cum]; omega
  | succ k ih =>
    have hi := ih (fun i hi => hD i (by omega))
    have hd := hD k (by omega)
    rw [show e+1+(k+1)=(e+1+k)+1 by omega, cum, Nat.pow_succ, ← Nat.mul_assoc]
    omega

theorem truncated_stock (h : Nat → Nat) (e k a : Nat)
    (he : a ≤ h e)
    (hD : ∀ i, i < k → 2*cum h (e+1+i) ≤ h (e+1+i)) :
    a*lower k ≤ 2*stock h (e+1+k) := by
  induction k with
  | zero => simp only [lower, stock]; omega
  | succ k ih =>
    have hi := ih (fun i hi => hD i (by omega))
    have hc := cum_growth h e k a he (fun i hi => hD i (by omega))
    have hd := hD k (by omega)
    rw [show e+1+(k+1)=(e+1+k)+1 by omega, stock, lower]
    rw [Nat.mul_add, ← Nat.mul_assoc, Nat.mul_comm a 2, Nat.mul_assoc]
    have hx : a*(4*3^k)=4*(a*3^k) := by ac_rfl
    rw [hx]
    omega

theorem lower_closed (k : Nat) : lower k + 2^(k+1) = 4*3^k := by
  induction k with
  | zero => decide
  | succ k ih =>
    rw [lower, Nat.pow_succ (2 : Nat) (k+1), Nat.pow_succ (3 : Nat) k]
    omega

-- A stock at s excluding its last K terms, weighted as at index s.
def omitStock (h : Nat → Nat) (s K : Nat) : Nat := 2^K * stock h (s-K)

theorem omitStock_monotone (h : Nat → Nat) (s k K : Nat)
    (hk : k ≤ K) (hs : K ≤ s) : omitStock h s K ≤ omitStock h s k := by
  have p := stock_shift h (s-K) (K-k)
  rw [show s-K+(K-k)=s-k by omega] at p
  have hp := Nat.mul_le_mul_left (2^k) p
  unfold omitStock
  rw [← Nat.mul_assoc, ← Nat.pow_add, show k+(K-k)=K by omega] at hp
  exact hp

theorem doubling_propagate (B : Nat → Nat) (b n : Nat)
    (hB : ∀ s, b ≤ s → B (s+1) ≤ 2*B s) : B (b+n) ≤ 2^n * B b := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hp := hB (b+n) (by omega)
    rw [show b+(n+1)=b+n+1 by omega, Nat.pow_succ]
    rw [Nat.mul_comm (2^n) 2, Nat.mul_assoc]
    omega

theorem generic_early_stock (h : Nat → Nat) (e S K a : Nat)
    (hK : 1 ≤ K) (he : K+1 ≤ e) (hS : 2*e ≤ S) (ha : a ≤ h e)
    (hD : ∀ i, i < e-K-1 → 2*cum h (e+1+i) ≤ h (e+1+i)) :
    2^(S-2*e) * (2^(K-1) * (a*lower (e-K-1))) ≤ omitStock h S K := by
  have ht := truncated_stock h e (e-K-1) a ha hD
  rw [show e+1+(e-K-1)=2*e-K by omega] at ht
  have hm := Nat.mul_le_mul_left (2^(K-1)) ht
  have hkpow : 2^(K-1)*2 = 2^K := by
    rw [← Nat.pow_succ, show (K-1).succ=K by omega]
  have hm0 : 2^(K-1)*(a*lower (e-K-1)) ≤ 2^K*stock h (2*e-K) := calc
    _ ≤ 2^(K-1)*(2*stock h (2*e-K)) := hm
    _ = _ := by rw [← Nat.mul_assoc, hkpow]
  have hp := stock_shift h (2*e-K) (S-2*e)
  rw [show 2*e-K+(S-2*e)=S-K by omega] at hp
  have hm' := Nat.mul_le_mul_left (2^(S-2*e)) hm0
  have hp' := Nat.mul_le_mul_left (2^K) hp
  unfold omitStock
  rw [← Nat.mul_assoc, Nat.mul_comm (2^K) (2^(S-2*e)), Nat.mul_assoc] at hp'
  exact Nat.le_trans hm' hp'

theorem generic_first_bad_excluded (h B : Nat → Nat) (e S K a : Nat)
    (hK : 1 ≤ K) (he : K+1 ≤ e) (hS : 2*e ≤ S) (ha : a ≤ h e)
    (hD : ∀ i, i < e-K-1 → 2*cum h (e+1+i) ≤ h (e+1+i))
    (hB : ∀ s, 2*e ≤ s → B (s+1) ≤ 2*B s)
    (hBase : B (2*e) ≤ 2^(K-1) * (a*lower (e-K-1))) :
    B S ≤ omitStock h S K := by
  have hp := doubling_propagate B (2*e) (S-2*e) hB
  rw [show 2*e+(S-2*e)=S by omega] at hp
  exact Nat.le_trans hp (Nat.le_trans (Nat.mul_le_mul_left _ hBase)
    (generic_early_stock h e S K a hK he hS ha hD))

def B2 (s : Nat) : Nat := s*s + 7*s + 14

theorem B2_step (s : Nat) : B2 (s+1) ≤ 2*B2 s := by
  simp only [B2, Nat.add_mul, Nat.mul_add]; omega

-- For e=1,2,3,4, the early good block alone suffices at s=9.
theorem rank4_cutoff_base (h : Nat → Nat) (e : Nat)
    (he : 1 ≤ e) (he4 : e ≤ 4) (ha : 1 ≤ h e)
    (hD : ∀ i, i < e-1 → 2*cum h (e+1+i) ≤ h (e+1+i)) :
    B2 9 ≤ 4*stock h 8 := by
  have ht := truncated_stock h e (e-1) 1 ha hD
  rw [Nat.one_mul, show e+1+(e-1)=2*e by omega] at ht
  have hp := stock_shift h (2*e) (8-2*e)
  rw [show 2*e+(8-2*e)=8 by omega] at hp
  have hl := Nat.mul_le_mul_left (2^(8-2*e)) ht
  rw [← Nat.mul_assoc, Nat.mul_comm (2^(8-2*e)) 2, Nat.mul_assoc] at hl
  have hnum : B2 9 ≤ 2 * (2^(8-2*e)*lower (e-1)) := by
    have hcases : e=1 ∨ e=2 ∨ e=3 ∨ e=4 := by omega
    rcases hcases with h1 | h2 | h3 | h4 <;> subst e <;> decide
  omega

theorem rank4_cutoff_nine (h : Nat → Nat) (e S : Nat)
    (he : 1 ≤ e) (he4 : e ≤ 4) (hs : 9 ≤ S) (ha : 1 ≤ h e)
    (hD : ∀ i, i < e-1 → 2*cum h (e+1+i) ≤ h (e+1+i)) :
    B2 S ≤ 4*stock h (S-1) := by
  have hb := rank4_cutoff_base h e he he4 ha hD
  have hp := doubling_propagate B2 9 (S-9) (fun s _ => B2_step s)
  rw [show 9+(S-9)=S by omega] at hp
  have hh := stock_shift h 8 (S-9)
  rw [show 8+(S-9)=S-1 by omega] at hh
  have hm := Nat.mul_le_mul_left (2^(S-9)) hb
  rw [show 2^(S-9)*(4*stock h 8)=4*(2^(S-9)*stock h 8) by ac_rfl] at hm
  omega

-- Coefficientwise operators on signed sequences, with integer indices.
-- In the application the source series are extended by zero to negative indices.
def diff (k : Nat) (f : Int → Int) (n : Int) : Int :=
  match k with
  | 0 => f n
  | k+1 => diff k f n - diff k f (n-1)

def incr (f : Int → Int) (n : Int) : Int := f n - 3*f (n-1)

-- Polynomial P_m(z)=sum_{l=0}^m (1-z)^l (2z)^(m-l) acting on f.
def comp (m : Nat) (f : Int → Int) (n : Int) : Int :=
  match m with
  | 0 => f n
  | m+1 => comp m f n - comp m f (n-1) + (2:Int)^(m+1)*f (n-(m+1:Nat))

theorem comp_incr (m : Nat) (f : Int → Int) (n : Int) :
    comp m (incr f) n = diff (m+1) f n - (2:Int)^(m+1)*f (n-(m+1:Nat)) := by
  induction m generalizing n with
  | zero => simp [comp, incr, diff]; omega
  | succ m ih =>
    rw [comp, ih, ih]
    rw [show diff (m+1+1) f n = diff (m+1) f n - diff (m+1) f (n-1) by rfl]
    unfold incr
    rw [show n-(m+1:Nat)-1 = n-(m+2:Nat) by omega]
    rw [show n-1-(m+1:Nat)=n-(m+2:Nat) by omega]
    rw [show n-(m+2:Nat) = n-(m+1+1:Nat) by omega]
    rw [Int.mul_sub, ← Int.mul_assoc, Int.pow_succ (2:Int) (m+1)]
    rw [show (2:Int)^(m+1)*3 = (2:Int)^(m+1)*2+(2:Int)^(m+1) by omega, Int.add_mul]
    omega

-- The k most recent terms of the geometric stock, not including f n.
def recent (k : Nat) (f : Int → Int) (n : Int) : Int :=
  match k with
  | 0 => 0
  | k+1 => recent k f n + (2:Int)^k*f (n-(k+1:Nat))

-- C_0=C_1=0, C_(k+1)=C_k+z P_(k-1) for k>=1.
def corr (k : Nat) (f : Int → Int) (n : Int) : Int :=
  match k with
  | 0 => 0
  | 1 => 0
  | k+2 => corr (k+1) f n + comp k f (n-1)

theorem finite_difference_stock (k : Nat) (f : Int → Int) (n : Int) :
    f n - recent k f n = diff k f n + corr k (incr f) n := by
  cases k with
  | zero => simp [recent, diff, corr]
  | succ k =>
    induction k with
    | zero => simp [recent, diff, corr]
    | succ k ih =>
      rw [recent, corr, diff, comp_incr]
      rw [show n-1-(k+1:Nat)=n-(k+1+1:Nat) by omega]
      omega


-- Integer-scaled Kraft partial sum; no evaluation of the possibly divergent H.
def scaledD (f : Int → Int) : Nat → Int
  | 0 => incr f 0
  | s+1 => 2*scaledD f s + incr f (s+1:Nat)

def signedStock (f : Int → Int) : Nat → Int
  | 0 => 0
  | s+1 => 2*signedStock f s + f s

theorem kraft_telescoping (f : Int → Int) (s : Nat) (hf : f (-1)=0) :
    scaledD f s = f s - signedStock f s := by
  induction s with
  | zero => simp [scaledD, incr, signedStock, hf]
  | succ s ih =>
    rw [scaledD, ih, signedStock]
    unfold incr
    rw [show (↑(s+1:Nat):Int)-1 = s by omega]
    omega

theorem recent_add (f : Int → Int) (k l : Nat) (n : Int) :
    recent (k+l) f n = recent k f n + (2:Int)^k * recent l f (n-k) := by
  induction l with
  | zero => simp [recent]
  | succ l ih =>
    rw [show k+(l+1)=k+l+1 by omega, recent, ih, recent, Int.mul_add, Int.pow_add]
    have he : n-(k+l+1:Nat)=n-k-(l+1:Nat) := by omega
    rw [he, Int.mul_assoc]
    omega

theorem signedStock_recent (f : Int → Int) (s : Nat) :
    signedStock f s = recent s f s := by
  induction s with
  | zero => simp [signedStock, recent]
  | succ s ih =>
    rw [signedStock, ih, show s+1=1+s by omega, recent_add]
    simp [recent]
    rw [show 1+(↑s:Int)-1=↑s by omega]
    omega

-- The exact first-bad inequality used for every rank.  'compensation' is
-- sum V_i P_(i-j-1) at degree s. T bounds the future Kraft tail.
theorem first_bad_upper (f : Int → Int) (s k : Nat) (compensation T C1 C2 : Int)
    (hk : k ≤ s) (h0 : f (-1)=0)
    (hK : 0 ≤ scaledD f s + T)
    (hbad : diff k f s + compensation ≤ -1)
    (hc1 : -C1 ≤ compensation) (hc2 : corr k (incr f) s ≤ C2) :
    (2:Int)^k * signedStock f (s-k) ≤ T+C1+C2-1 := by
  rw [kraft_telescoping f s h0] at hK
  have hr := recent_add f k (s-k) s
  rw [show k+(s-k)=s by omega] at hr
  rw [show (↑s:Int)-k=↑(s-k) by omega, ← signedStock_recent f (s-k)] at hr
  rw [signedStock_recent f s, hr] at hK
  have hd := finite_difference_stock k f s
  omega

-- A conservative operator L1 bound, proved directly on arbitrary sequences.
def cbound : Nat → Nat
  | 0 => 1
  | m+1 => 2*cbound m + 2^(m+1)

theorem cbound_closed (m : Nat) : cbound m = (m+1)*2^m := by
  induction m with
  | zero => decide
  | succ m ih =>
    rw [cbound, ih, Nat.pow_succ]
    have h : 2*((m+1)*2^m)=(m+1)*(2^m*2) := by ac_rfl
    rw [h, show (m+1+1)*(2^m*2)=(m+1)*(2^m*2)+2^m*2 by rw [Nat.add_mul, Nat.one_mul]]

theorem comp_bound (m : Nat) (f : Int → Int) (n : Int) (M : Nat)
    (hM : ∀ i, i ≤ n → (f i).natAbs ≤ M) :
    (comp m f n).natAbs ≤ cbound m*M := by
  induction m generalizing n with
  | zero => simp [comp, cbound]; exact hM n (by omega)
  | succ m ih =>
    have h1 := ih n hM
    have h2 := ih (n-1) (fun i hi => hM i (by omega))
    have h3 := hM (n-(m+1:Nat)) (by omega)
    have h4 := Nat.mul_le_mul_left (2^(m+1)) h3
    rw [comp]
    have ha := Int.natAbs_add_le (comp m f n-comp m f (n-1)) ((2:Int)^(m+1)*f (n-(m+1:Nat)))
    have hb := Int.natAbs_sub_le (comp m f n) (comp m f (n-1))
    rw [Int.natAbs_mul, Int.natAbs_pow] at ha
    rw [show (2:Int).natAbs=2 by decide] at ha
    rw [cbound, Nat.add_mul, Nat.mul_assoc]
    omega

#print axioms kraft_telescoping
#print axioms recent_add
#print axioms first_bad_upper
#print axioms cbound_closed
#print axioms comp_bound

#print axioms comp_incr
#print axioms finite_difference_stock
#print axioms omitStock_monotone
#print axioms generic_early_stock
#print axioms generic_first_bad_excluded
#print axioms rank4_cutoff_nine
end AllRankStock76
