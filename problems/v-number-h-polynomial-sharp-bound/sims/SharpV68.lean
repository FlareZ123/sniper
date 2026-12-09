import Std

-- Only scalar consequences; the graph decomposition is proved in the manuscript.
set_option maxHeartbeats 1000000

theorem deltaIdentity (n s k m i v D e : Int)
    (hn : n = s+k+2*m+i) (hk : k=s+D) (he : e=s+m-v) :
    n-2*v = D+i+2*e := by omega

theorem deficitBudget (δ D e i s k h L : Int)
    (hδ : δ = D+i+2*e) (hi : 0 ≤ i) (he : 0 ≤ e)
    (hs : s ≤ D) (hk : k=s+D) (hh : h*L ≤ D) :
    s+k+i ≤ 3*δ ∧ h*L ≤ δ := by omega

theorem combinePrune (n m m1 δ D L s k i : Int)
    (hn : n=s+k+2*m+i) (hcore : s+k+i≤3*δ)
    (hD : D≤δ) (hL : 0≤L) (hbad : m-m1≤3*L*D) :
    n≤2*m1+6*L*δ+3*δ := by
  have h := Int.mul_le_mul_of_nonneg_left hD hL
  grind

theorem rectangularMaximum (p q : Int) : 4*p*q ≤ (p+q)*(p+q) := by
  have h : 0 ≤ (p-q)*(p-q) := by
    rcases Int.le_total 0 (p-q) with hp | hp
    · exact Int.mul_nonneg hp hp
    · exact Int.mul_nonneg_of_nonpos_of_nonpos hp hp
  grind

theorem finiteDeficit (n m1 δ h L p q : Int)
    (hq : p+q=δ+h+2) (hm : 2*m1≤p*q)
    (hn : n≤2*m1+6*L*δ+3*δ) :
    4*n≤(δ+h+2)*(δ+h+2)+24*L*δ+12*δ := by
  have hr := rectangularMaximum p q
  rw [hq] at hr
  grind

theorem amgmSquare (x y : Int) : 4*x*y≤(x+y)*(x+y) := rectangularMaximum x y

-- λ=a/b>1, and F is twice b times the weighted deficit.
-- q is the average assigned load in the analytic proof (rational version
-- follows by multiplying by the positive denominator).
theorem weightedLoad (a b δ κ p q h ap F : Int)
    (hab : b≤a) (hb : 0≤b) (hδ : p+2*q-h-2≤δ)
    (hk : p+q-ap-h-1≤κ) (hF : (a-b)*δ+2*b*κ≤F) :
    (a+b)*p+2*a*q-(a+b)*h-2*b*ap-2*a≤F := by
  have h₁ := Int.mul_le_mul_of_nonneg_left hδ (show 0≤a-b by omega)
  have h₂ := Int.mul_le_mul_of_nonneg_left hk (show 0≤2*b by omega)
  grind

theorem weightedSquare (a b p q : Int) :
    8*a*(a+b)*p*q≤((a+b)*p+2*a*q)*((a+b)*p+2*a*q) := by
  have h := amgmSquare ((a+b)*p) (2*a*q)
  grind

#print axioms deltaIdentity
#print axioms deficitBudget
#print axioms combinePrune
#print axioms rectangularMaximum
#print axioms finiteDeficit
#print axioms weightedLoad
#print axioms weightedSquare
