import Std

set_option warningAsError true

namespace TrackPair1

/-- The ordered-pair cap controls total internal run coverage. -/
theorem pairToAngle (r q a b T C W E : Nat)
    (hb : b <= a) (hc : C = q + 2*b + T)
    (hw : W = r*a+b) (hp : W <= C+E)
    (he : E+a <= a*a) : r*a <= a*a+q+T := by
  omega

/-- The coverage inequality per occurrence, without division. -/
theorem runPair (w : Int) (hw : w>=0) : 2*w <= 2+w*(w-1) := by
  by_cases h : w<=1
  · have h' : w=0 \/ w=1 := by omega
    rcases h' with h'|h' <;> subst w <;> decide
  · have h1 := Int.mul_nonneg (show w-1>=0 by omega) (show w-2>=0 by omega)
    have he : (w-1)*(w-2) = w*(w-1)-2*w+2 := by grind
    omega

/-- For positive entries 2ab >= a+b. -/
theorem positivePair (a b : Int) (ha : a>=1) (hb : b>=1) : 2*a*b>=a+b := by
  have h := Int.mul_nonneg (show a-1>=0 by omega) (show b-1>=0 by omega)
  grind

/-- Two occupied angles, summed square bound. -/
theorem twoSquare (q a b : Int) (ha : a>=1) (hb : b>=1) (hq : q=a+b) :
    a*a+b*b+2*q <= q*q+q := by
  have h := positivePair a b ha hb
  subst q
  have he : (a+b)*(a+b) = a*a+b*b+2*a*b := by grind
  have h' : 2*a*b=2*(a*b) := by grind
  omega

/-- Three occupied angles, summed square bound. -/
theorem threeSquare (q a b c : Int) (ha : a>=1) (hb : b>=1) (hc : c>=1)
    (hq : q=a+b+c) : a*a+b*b+c*c+3*q <= q*q+q := by
  have h1 := positivePair a b ha hb
  have h2 := positivePair a c ha hc
  have h3 := positivePair b c hb hc
  subst q
  have he : (a+b+c)*(a+b+c) = a*a+b*b+c*c+2*(a*b)+2*(a*c)+2*(b*c) := by grind
  have h4 : 2*a*b=2*(a*b) := by grind
  have h5 : 2*a*c=2*(a*c) := by grind
  have h6 : 2*b*c=2*(b*c) := by grind
  omega

/-- Even positive angles have a sharper two-angle bound. -/
theorem twoEven (q a b : Int) (ha : a>=2) (hb : b>=2) (hq : q=a+b) :
    a*a+b*b+2*q <= q*q-2*q+8 := by
  have h := Int.mul_nonneg (show a-2>=0 by omega) (show b-2>=0 by omega)
  subst q
  have he : (a+b)*(a+b) = a*a+b*b+2*(a*b) := by grind
  have h' : (a-2)*(b-2)=a*b-2*a-2*b+4 := by grind
  omega

/-- Three positive angles: concentrate all excess in one entry. -/
theorem threePositive (q a b c : Int) (ha : a>=1) (hb : b>=1) (hc : c>=1)
    (hq : q=a+b+c) : a*a+b*b+c*c+3*q <= q*q-q+6 := by
  have h1 := Int.mul_nonneg (show a-1>=0 by omega) (show b-1>=0 by omega)
  have h2 := Int.mul_nonneg (show a-1>=0 by omega) (show c-1>=0 by omega)
  have h3 := Int.mul_nonneg (show b-1>=0 by omega) (show c-1>=0 by omega)
  subst q
  have he : (a+b+c)*(a+b+c)=a*a+b*b+c*c+2*(a*b)+2*(a*c)+2*(b*c) := by grind
  have h4 : (a-1)*(b-1)=a*b-a-b+1 := by grind
  have h5 : (a-1)*(c-1)=a*c-a-c+1 := by grind
  have h6 : (b-1)*(c-1)=b*c-b-c+1 := by grind
  omega

/-- Every positive low root forces r <= k+3. -/
theorem lowBound (r k q : Int) (_hk : k>=2) (hq : 2<=q) (hlo : q<=k)
    (h : r*q<=q*q+q+2*k) : r<=k+3 := by
  have h1 := Int.mul_nonpos_of_nonneg_of_nonpos (show q-2>=0 by omega) (show q-k<=0 by omega)
  have h2 : (k+3)*q>=q*q+q+2*k := by grind
  by_cases hn : r<=k+3
  · exact hn
  · have h3 := Int.mul_lt_mul_of_pos_right (show k+3<r by omega) (show q>0 by omega)
    omega

/-- At the equality boundary, only endpoint low counts survive. -/
theorem lowEquality (r k q : Int) (_hk : k>=4) (hq : 2<=q) (hlo : q<=k)
    (hr : r>=k+3) (h : r*q<=q*q+q+2*k) : q=2 \/ q=k := by
  by_cases hn : q=2 \/ q=k
  · exact hn
  · have h1 := Int.mul_neg_of_pos_of_neg (show q-2>0 by omega) (show q-k<0 by omega)
    have h2 := Int.mul_le_mul_of_nonneg_right hr (show q>=0 by omega)
    have he : (q-2)*(q-k) = q*q+q+2*k-(k+3)*q := by grind
    omega

/-- At r >= k+2 and k >= 8, intermediate positive low counts fail. -/
theorem lowRestricted (r k q : Int) (hk : k>=8) (hq : 2<=q) (hlo : q<=k)
    (hr : r>=k+2) (h : r*q<=q*q+q+2*k) : q=2 \/ q=k-1 \/ q=k := by
  by_cases hn : q=2 \/ q=k-1 \/ q=k
  · exact hn
  · have h1 := Int.mul_nonpos_of_nonneg_of_nonpos (show q-3>=0 by omega) (show q-(k-2)<=0 by omega)
    have h2 := Int.mul_le_mul_of_nonneg_right hr (show q>=0 by omega)
    have he : (q-3)*(q-(k-2))+(6-k)=q*q+q+2*k-(k+2)*q := by grind
    omega

/-- Multiple occupied angles at q=k-1 or k cannot meet the high-r bound. -/
theorem twoRestricted (r k q : Int) (hk : k>=8) (hq : q=k-1 \/ q=k)
    (hr : r>=k+2) (h : r*q<=q*q-2*q+8+2*k) : False := by
  have hq0 : q>=0 := by omega
  have h1 := Int.mul_le_mul_of_nonneg_right hr hq0
  rcases hq with hq | hq
  · subst q
    have he : (k+2)*(k-1)-((k-1)*(k-1)-2*(k-1)+8+2*k)=3*k-13 := by grind
    omega
  · subst q
    have he : (k+2)*k-(k*k-2*k+8+2*k)=2*k-8 := by grind
    omega

theorem threeRestricted (r k q : Int) (hk : k>=8) (hq : q=k-1 \/ q=k)
    (hr : r>=k+2) (h : r*q<=q*q-q+6+2*k) : False := by
  have hq0 : q>=0 := by omega
  have h1 := Int.mul_le_mul_of_nonneg_right hr hq0
  rcases hq with hq | hq
  · subst q
    have he : (k+2)*(k-1)-((k-1)*(k-1)-(k-1)+6+2*k)=2*k-10 := by grind
    omega
  · subst q
    have he : (k+2)*k-(k*k-k+6+2*k)=k-6 := by grind
    omega

/-- A one-angle root transports to a small zero-edge neighbour. -/
theorem smallNeighbour (r k q t : Int) (hk : k>=4) (hq : q=2 \/ q=k-1)
    (hr : r>=k+2) (h : r*q<=q*q+q+2*k-2*t) : t<=1 := by
  have hq0 : q>=0 := by omega
  have h1 := Int.mul_le_mul_of_nonneg_right hr hq0
  rcases hq with hq | hq
  · subst q; omega
  · subst q
    have he : (k-1)*(k-1)+(k-1)+2*k-(k+2)*(k-1)=2 := by grind
    omega

theorem equalNeighbour (r k t : Int) (hk : k>=4) (hr : r>=k+2)
    (h : r*k<=k*k+k+2*k-2*t) : 2*t<=k := by
  have h1 := Int.mul_le_mul_of_nonneg_right hr (show k>=0 by omega)
  grind

/-- At a zero root, when k>6, exactly one neighbour has q=k. -/
theorem zeroNeighbours (k a b c : Nat) (hk : k>=8)
    (ha : a=0 \/ a=2 \/ a=k) (hb : b=0 \/ b=2 \/ b=k)
    (hc : c=0 \/ c=2 \/ c=k) (hs : a+b+c=k) :
    (a=k /\ b=0 /\ c=0) \/ (a=0 /\ b=k /\ c=0) \/ (a=0 /\ b=0 /\ c=k) := by
  rcases ha with ha|ha|ha <;> rcases hb with hb|hb|hb <;> rcases hc with hc|hc|hc <;> omega

/-- Sorted three odd entries with at least two >=3, one >=1. -/
theorem nonExtreme (k a b c : Int) (ha : a>=3) (hb : b>=3) (hc : c>=1)
    (hq : a+b+c=k+1) : a*a+b*b+c*c <= (k-3)*(k-3)+10 := by
  have h1 := Int.mul_nonneg (show a-3>=0 by omega) (show b-3>=0 by omega)
  have h2 := Int.mul_nonneg (show a-3>=0 by omega) (show c-1>=0 by omega)
  have h3 := Int.mul_nonneg (show b-3>=0 by omega) (show c-1>=0 by omega)
  have hk : k=a+b+c-1 := by omega
  rw [hk]
  have he : (a+b+c-1-3)*(a+b+c-1-3)+10-(a*a+b*b+c*c) =
    2*((a-3)*(b-3))+2*((a-3)*(c-1))+2*((b-3)*(c-1))+4*(c-1) := by grind
  omega

/-- At q=k+1, a nonextreme odd triple violates the pair cap. -/
theorem highNonExtreme (r k q E : Int) (hk : k>=8) (hq : q=k+1)
    (hr : r>=k+2) (he : E<=(k-3)*(k-3)+10)
    (h : r*q<=E+3*q+2*k) : False := by
  have h1 := Int.mul_le_mul_of_nonneg_right hr (show q>=0 by omega)
  subst q
  have he' : (k+2)*(k+1)-((k-3)*(k-3)+10+3*(k+1)+2*k)=4*k-20 := by grind
  omega

/-- The large angle of an extreme triple forces neighbour count in [2,4]. -/
theorem highExtreme (r k T t : Int) (hk : k>=8) (hr : r>=k+2)
    (ht : T+2*t<=2*k) (h : r*(k-1)<=(k-1)*(k-1)+(k+1)+T) : t<=2 := by
  have h1 := Int.mul_le_mul_of_nonneg_right hr (show k-1>=0 by omega)
  grind

/-- Run length charge: L >=5u, with extra L-5 for each one-run cycle. -/
theorem runCharge (L Q U N1 : Nat) (h : 5*U+(L-5)*N1<=L*Q)
    (h2 : L*Q<=7*U) : (L-5)*N1<=2*U := by omega

/-- Even-k global capacity contradiction, in division-free form. -/
theorem evenGlobal (k r n z N : Int) (hk : k>=8) (hr : r>=k+2)
    (hz : z>0) (hn : N>=k*z) (hN : (r-1)*N<=k*n)
    (hcount : 2*n<=(k+4)*z) : False := by
  have hk0 : k>=0 := by omega
  have hN0 : N>=0 := by
    have := Int.mul_nonneg hk0 (show z>=0 by omega)
    omega
  have h1 := Int.mul_le_mul_of_nonneg_right (show k+1<=r-1 by omega) hN0
  have h2 := Int.mul_le_mul_of_nonneg_left hn (show k+1>=0 by omega)
  have h3 := Int.mul_le_mul_of_nonneg_left hcount hk0
  have h4 := Int.mul_pos (show k-2>0 by omega) (Int.mul_pos (show k>0 by omega) hz)
  grind

/-- L=23 cannot have a positive sum of odd run counts with 5u<=L and LQ<=7U. -/
theorem noL23 (Q U : Nat) (hu : U>0) (h1 : U<=3*Q) (h2 : 23*Q<=7*U) : False := by omega

/-- At L=21 all run counts are three and there are no F1 cycles. -/
theorem L21Equality (Q Q1 U : Nat) (h1 : U<=3*Q) (h2 : 21*(Q+2*Q1)=7*U) :
    U=3*Q /\ Q1=0 := by omega

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem r8Small : ∀ d : Fin 193, ∀ k : Fin 8,
    (k.val=6 \/ k.val=7) ->
    (d.val+2*k.val)%3=0 ->
    let n := 1534-2*(d.val+k.val)
    (n*(192-k.val))%17=0 -> (7*n*k.val)%19=0 -> False := by decide

/-- No positive low root with three positive angles at r=9,k<=7. -/
theorem r9Low : ∀ q : Fin 8, ∀ k : Fin 8, 3<=q.val -> q.val<=k.val ->
    9*q.val+q.val<=q.val*q.val+6+2*k.val -> False := by decide

#print axioms pairToAngle
#print axioms runPair
#print axioms positivePair
#print axioms twoSquare
#print axioms threeSquare
#print axioms twoEven
#print axioms threePositive
#print axioms lowBound
#print axioms lowEquality
#print axioms lowRestricted
#print axioms twoRestricted
#print axioms threeRestricted
#print axioms smallNeighbour
#print axioms equalNeighbour
#print axioms zeroNeighbours
#print axioms nonExtreme
#print axioms highNonExtreme
#print axioms highExtreme
#print axioms runCharge
#print axioms evenGlobal
#print axioms noL23
#print axioms L21Equality
#print axioms r8Small
#print axioms r9Low

end TrackPair1
