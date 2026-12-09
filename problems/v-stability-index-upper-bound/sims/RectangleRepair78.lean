import Std

namespace RectangleRepair78

-- Exact remainder bookkeeping at the last possible descent power.
theorem top_overrun (P Q a b g e e0 f f0 : Int)
    (hpq : Q≤P) (ha : a≤g-1) (hab : a+b=g)
    (he : e<e0) (he0 : e0<P) (hf : f<f0) (hf0 : f0<Q)
    (hs : g*P+Q-2+(Q-2)≤P*a+Q*b+e+f) :
    e=P-2 ∧ e0=P-1 ∧ f=Q-2 ∧ f0=Q-1 := by
  have hh := Int.mul_nonneg (show 0≤P-Q by omega) (show 0≤g-1-a by omega)
  simp only [Int.sub_mul, Int.mul_sub, Int.mul_one] at hh
  have hqb : Q*b=Q*g-Q*a := by
    rw [show b=g-a by omega, Int.mul_sub]
  rw [Int.mul_comm g P] at hs
  omega

-- An overrun of one unit can be exchanged against the inward movement.
theorem lex_repair (S T s X Y t : Int)
    (_hs : s<S) (hx : X=S-s+1) (hy : Y=T-t+1) :
    S-X=s-1 ∧ t+Y=T+1 := by omega

theorem lex_decrease (S T S' T' : Int)
    (hs : S'≤S-1) (ht : T'≤T+1) :
    S'+T'<S+T ∨ (S'+T'=S+T ∧ S'<S) := by omega

-- Gains are length minus total cap. If deleting one factor drops two
-- ordinary caps, a feasible gain-gamma count contradicts optimality.
theorem two_cap_repair (l c c' gamma : Int)
    (hg : l-c=gamma) (hdrop : c'≤c-2) : gamma+1≤l-1-c' := by omega
theorem one_cap_repair (l c c' gamma : Int)
    (hg : gamma+1≤l-c) (hdrop : c'≤c-1) : gamma+1≤l-1-c' := by omega

-- The trim m is the least nonnegative integer for which
-- m*P+e-e0 >= E (E is the excess above the first private blocker).
-- Its range and its cost in endpoint remainder are independent of g.
theorem trim_cost (P E e e0 m : Int)
    (hp : 2≤P) (hE : 0≤E ∧ E<P) (he : 0≤e ∧ e<P) (he0 : 0≤e0 ∧ e0<P)
    (hm : 0≤m) (hsafe : E≤m*P+e-e0)
    (hmin : m=0 ∨ (m-1)*P+e-e0<E) :
    m≤2 ∧ (m=2 → e≤P-3) := by
  constructor
  · by_cases hc : m≤2
    · exact hc
    · exfalso
      have hh := Int.mul_nonneg (show 0≤m-3 by omega) (show 0≤P by omega)
      simp only [Int.sub_mul] at hh
      rcases hmin with h|h
      · omega
      · rw [Int.sub_mul, Int.one_mul] at h
        omega
  · intro hm2
    subst m
    rcases hmin with h|h
    · omega
    · simp only [show (2:Int)-1=1 by decide, Int.one_mul] at h
      omega

-- If the sum of the two minimal trims exceeds c, the lost remainder
-- budget reduces the all-blocker surplus to 4Q-4 (and 2Q or 3Q-2 in
-- the smaller cases). Q is at least two.
theorem blocker_surplus (Q c mu mv du dv D : Int)
    (hq : 2≤Q) (hc : 0≤c) (hm : c<mu+mv)
    (hu : 0≤mu ∧ mu≤2) (hv : 0≤mv ∧ mv≤2)
    (hdu : 0≤du) (hdv : 0≤dv)
    (hcu : mu=2 → 2≤du) (hcv : mv=2 → 2≤dv)
    (hD : D≤Q*(c+1)-du-dv) : D≤4*Q-4 := by
  have hc3 : c≤3 := by omega
  have hcase : c=0 ∨ c=1 ∨ c=2 ∨ c=3 := by omega
  rcases hcase with rfl|rfl|rfl|rfl
  · simp only [Int.zero_add, Int.mul_one] at hD
    omega
  · rw [show (1:Int)+1=2 by decide, Int.mul_comm Q 2] at hD
    omega
  · rw [show (2:Int)+1=3 by decide, Int.mul_comm Q 3] at hD
    have ht : mu=2 ∨ mv=2 := by omega
    rcases ht with h|h
    · have := hcu h; omega
    · have := hcv h; omega
  · rw [show (3:Int)+1=4 by decide, Int.mul_comm Q 4] at hD
    have h1 := hcu (by omega)
    have h2 := hcv (by omega)
    omega

theorem improved_threshold (k R Q n S T : Int)
    (h : k+2*n≤S+T+1) (h' : S+T≤R+4*Q-4) :
    k<R+4*Q-2*n-2 := by omega

theorem three_block_five_rows (R n : Int) (hn : 5≤n) :
    R+4*3-2*n-2≤R := by omega

end RectangleRepair78

#print axioms RectangleRepair78.top_overrun
#print axioms RectangleRepair78.lex_repair
#print axioms RectangleRepair78.lex_decrease
#print axioms RectangleRepair78.two_cap_repair
#print axioms RectangleRepair78.one_cap_repair
#print axioms RectangleRepair78.trim_cost
#print axioms RectangleRepair78.blocker_surplus
#print axioms RectangleRepair78.improved_threshold
#print axioms RectangleRepair78.three_block_five_rows
