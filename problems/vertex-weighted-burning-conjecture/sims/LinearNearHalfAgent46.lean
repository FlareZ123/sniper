import Std

/-! Linear near-half weighted-path cover: new exact integer inequalities and
    two-threshold counting lemma. Geometry, phase matching and literal
    departure walks are in NearHalfTerminalAgent46.lean. -/
namespace LinearNearHalfAgent46
set_option maxHeartbeats 3000000
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false

-- A bad pair above v pays its extra v-u beyond the baseline u+1.
def countLE (u : Nat) (xs : List Nat) : Nat := xs.countP (fun p => p<=u)
def countGT (v : Nat) (xs : List Nat) : Nat := xs.countP (fun p => v<p)

theorem two_threshold (u v : Nat) (huv : u<=v) (xs : List Nat) :
    (u+1)*xs.length+(v-u)*countGT v xs <= xs.sum+(u+1)*countLE u xs := by
  induction xs with
  | nil => simp [countLE,countGT]
  | cons a xs ih =>
    simp only [countLE,countGT,List.countP_cons,List.length_cons,List.sum_cons,
      Nat.mul_add,Nat.mul_one] at *
    by_cases h : a<=u
    · have h' : ¬ v<a := by omega
      simp [h,h']; omega
    · by_cases h' : v<a
      · simp [h,h']; omega
      · simp [h,h']; omega

theorem bad_mass (v : Nat) (xs : List Nat) :
    (v+1)*countGT v xs <= xs.sum := by
  induction xs with
  | nil => simp [countGT]
  | cons a xs ih =>
    simp only [countGT,List.countP_cons,List.sum_cons,Nat.mul_add,Nat.mul_one] at *
    by_cases h : v<a <;> simp [h] <;> omega

-- The exact prefix-mass inequality forces an order limit even when c^2>L.
theorem order_limit (L c x E : Int) (hc : 1<=c) (hL : 256*c<=L)
    (hE : 0<=E) (hMass : L*(4*L+2*c+x-1)+E<=(2*L+c)*(2*L+c)-1) :
    E<=L*(2*c-x+1)+c*c-1 ∧ 256*(x-2*c-1)<=c ∧ x<=3*c := by
  have hmass' : E<=L*(2*c-x+1)+c*c-1 := by grind
  have hx : 256*(x-2*c-1)<=c := by
    by_cases hn : 256*(x-2*c-1)<=c
    · exact hn
    have hp : 0<=x-2*c-1 := by omega
    have h1 := Int.mul_nonneg (by omega : 0<=L-256*c) hp
    have h2 := Int.mul_pos (by omega : 0<c) (by omega : 0<256*(x-2*c-1)-c)
    grind
  refine ⟨hmass',hx,?_⟩
  omega

theorem small_q (L c x q E : Int) (hc : 1<=c) (hL : 256*c<=L)
    (hx : 2<=x ∧ x<64) (hq : 2*q<=x ∧ x<=2*q+1)
    (hE : 0<=E) (hMass : E<=L*(2*c-x+1)+c*c-1) : 1<=q ∧ q<=31 ∧ q<=c := by
  have hq1 : 1<=q := by omega
  have hq2 : q<=31 := by omega
  refine ⟨hq1,hq2,?_⟩
  by_cases hn : q<=c
  · exact hn
  have h1 := Int.mul_nonneg (by omega : 0<=L) (by omega : 0<=x-2*c-2)
  have h2 := Int.mul_nonneg (by omega : 0<=c) (by omega : 0<=256-c)
  grind

theorem small_even_pack (L c q u E : Int) (hc : 1<=c) (hL : 256*c<=L)
    (hq : 1<=q ∧ q<=31) (hu : 0<=u) (hcu : c=q+u)
    (hE : E<=L*(2*u+1)+c*c-1)
    (hFail : (u+1)*(4*L+2*u+1)<=2*E) : False := by
  have h1 := Int.mul_nonneg (by omega : 0<=q) (by omega : 0<=2*c-(c+u))
  have hd : c*c-u*u=q*(c+u) := by grind
  have hb : c*c-u*u<=2*c*q := by grind
  have h3 := Int.mul_nonneg (by omega : 0<=c) (by omega : 0<=124-4*q)
  have h4 : 4*c*q<=124*c := by grind
  grind

theorem small_odd_bad (L c q u E h : Int) (hc : 1<=c) (hL : 256*c<=L)
    (hq : 1<=q ∧ q<=31) (hu : 0<=u) (hcu : c=q+u)
    (hE : E<=2*L*u+c*c-1) (hFail : u*(4*L+2*u-2)+h<=2*E) :
    h<=126*c ∧ 5*q<=4*L+2*c+2*q-3-2*h := by
  have h1 := Int.mul_nonneg (by omega : 0<=q) (by omega : 0<=2*c-(c+u))
  have hd : c*c-u*u=q*(c+u) := by grind
  have hb : c*c-u*u<=2*c*q := by grind
  have h2 := Int.mul_nonneg (by omega : 0<=c) (by omega : 0<=124-4*q)
  have h3 : 4*c*q<=124*c := by grind
  have hh : h<=126*c := by grind
  exact ⟨hh,by omega⟩

-- Large x: exact ceil definitions and feasibility of quint allocation.
theorem large_rounding (c x m4 m5 : Int) (hc : 1<=c)
    (hx : 64<=x) (horder : 256*(x-2*c-1)<=c) (horder' : x<=3*c)
    (hr4 : 9*x<=16*m4 ∧ 16*m4<9*x+16)
    (hr5 : 3*x<=8*m5 ∧ 8*m5<3*x+8) :
    16<=c ∧ 1<=m5 ∧ m5<=c ∧ m5<=x ∧ 1<=m4 ∧ m4<=x ∧
    0<=2*m4-x ∧ 2*m4-x<=m4 ∧ x<=8*(2*m4-x) ∧
    0<=3*m5-x ∧ 3*m5-x<=m5 ∧ x<=8*(3*m5-x) ∧
    11*x<=64*(m4-m5) := by omega

-- Failure to pack m4 disjoint quads. Each p>v contributes m4-m5
-- above the baseline for p>u. The 39/22 bound is stronger than 9/5.
theorem large_failed_quads (L c x m4 m5 u E h : Int)
    (hc : 1<=c) (hL : 256*c<=L) (hx : 64<=x)
    (hm4 : 1<=m4 ∧ m4<=x ∧ m4<=c) (hu : u=c-m4)
    (hr4 : 9*x<=16*m4 ∧ 16*m4<9*x+16)
    (hr5 : 3*x<=8*m5 ∧ 8*m5<3*x+8) (hh : 0<=h)
    (hE : E<=L*(2*c-x+1)+c*c-1)
    (hFail : (u+1)*(4*L+2*c+x-4*m4+1)+(m4-m5)*h<=2*E) :
    22*h<=39*L ∧ 5*h<=9*L := by
  let s := 2*m4-x
  have hs : 0<=s ∧ s<=x := by dsimp [s]; omega
  have h0 := Int.mul_nonneg (by omega : 0<=m4) (by omega : 0<=2*c-(c+u))
  have h1 := Int.mul_nonneg (by omega : 0<=c) (by omega : 0<=x-m4)
  have h2 := Int.mul_nonneg (by omega : 0<=u+1) (by omega : 0<=x-s)
  have h3 := Int.mul_nonneg (by omega : 0<=x) (by omega : 0<=2*c-(u+1))
  have hd : c*c-u*u=m4*(c+u) := by grind
  have hd1 : c*c-u*u<=2*c*m4 := by grind
  have hd2 : c*c-u*u<=2*c*x := by grind
  have hps : (u+1)*s<=2*c*x := by
    dsimp [s] at *; grind
  have hbudget : 2*c*c-(u+1)*(2*u-s+1)<=6*c*x := by
    dsimp [s] at *; grind
  have hid : 2*c+x-4*m4+1=2*u-s+1 := by dsimp [s]; omega
  have hD : (m4-m5)*h<=L*(4*m4-2*x-2)+6*c*x := by
    rw [show 4*L+2*c+x-4*m4+1=4*L+(2*u-s+1) by dsimp [s]; omega] at hFail
    have he : (u+1)*(4*L+(2*u-s+1))=4*L*(u+1)+(u+1)*(2*u-s+1) := by grind
    rw [he] at hFail
    have he2 : L*(4*m4-2*x-2)+4*L*(u+1)=2*L*(2*c-x+1) := by grind
    dsimp [s] at *
    grind
  have h4 := Int.mul_nonneg (by omega : 0<=L) (by omega : 0<=x+8-4*(4*m4-2*x-2))
  have h5 := Int.mul_nonneg (by omega : 0<=L) (by omega : 0<=x-64)
  have h6 := Int.mul_nonneg (by omega : 0<=x) (by omega : 0<=L-256*c)
  have h7 : 128*(m4-m5)*h<=39*L*x := by grind
  have hgap : 11*x<=64*(m4-m5) := by omega
  have h8 := Int.mul_nonneg hh (by omega : 0<=64*(m4-m5)-11*x)
  have h9 : 22*h*x<=39*L*x := by grind
  have h10 : 22*h<=39*L := by
    by_cases hn : 22*h<=39*L
    · exact hn
    have hp := Int.mul_pos (by omega : 0<x) (by omega : 0<22*h-39*L)
    grind
  exact ⟨h10,by omega⟩

-- If the quad attempt needs more than all c high slots, the mass
-- condition alone forces almost all pairs below the quint threshold.
theorem large_too_many_quads (L c x m5 v E h : Int)
    (hc : 16<=c) (hL : 256*c<=L) (hx : 64<=x) (hx' : 16*c<9*x)
    (hm : 1<=m5 ∧ m5<=c) (hr5 : 3*x<=8*m5 ∧ 8*m5<3*x+8)
    (hv : v=c-m5) (hh : 0<=h)
    (hE : E<=L*(2*c-x+1)+c*c-1) (hBad : h*(v+1)<=2*E) :
    5*h<=9*L := by
  have h53 : 94*c<53*x := by omega
  have h0 := Int.mul_nonneg (by omega : 0<=L) (by omega : 0<=53*x-94*c)
  have h1 := Int.mul_nonneg (by omega : 0<=L) (by omega : 0<=5*c-80)
  have h2 := Int.mul_nonneg (by omega : 0<=c) (by omega : 0<=L-80*c)
  have h3 := Int.mul_nonneg (by omega : 0<=L) (by omega : 0<=8*(v+1)-(8*c-3*x))
  have h4 : 10*E<=9*L*(v+1) := by grind
  have h5 : 5*h*(v+1)<=9*L*(v+1) := by grind
  by_cases hn : 5*h<=9*L
  · exact hn
  have hp := Int.mul_pos (by omega : 0<v+1) (by omega : 0<5*h-9*L)
  grind

theorem large_quint_count (L c x m h : Int) (hc : 1<=c) (hL : 256*c<=L)
    (hx : 64<=x) (hm : 1<=m ∧ m<=c) (hh : 5*h<=9*L) :
    5*m<=4*L+2*c+x-4-2*h := by omega

-- Residual hall theorem: s is deficit from 2(B-m); we retain u=c-m.
-- x-2*m+s counts the extra vertices removed beyond 4m. This can be 0
-- (quads), 1 (small odd mixed packing), or m (quints).
theorem residual_count (L c x m u s a e N : Int)
    (hc : 1<=c) (hL : 256*c<=L) (hx : 2<=x)
    (hm : 1<=m ∧ m<=c) (hu : u=c-m) (hs : 0<=s ∧ s<=m)
    (he : 0<=e ∧ e<=1) (hpar : 2*a=u-s+e)
    (hN : 4*L+2*u-s-2*m-2+e<=N) :
    1<=L+a ∧ L+a<=L+u ∧ 3*(L+a)<=N ∧ L-2*c-1<=N-3*(L+a)+3 := by omega

theorem residual_hall_A (L c x m u s a e N E : Int)
    (hc : 1<=c) (hL : 256*c<=L) (hx : 2<=x)
    (hm : 1<=m ∧ m<=c) (hu : u=c-m) (hs : 0<=s ∧ s<=m)
    (he : 0<=e ∧ e<=1) (hpar : 2*a=u-s+e)
    (hN : 4*L+2*u-s-2*m-2+e<=N)
    (hE : E<=L*(2*c-x+1)+c*c-1) :
    E<(L+u)*(N-3*(L+a)+3) := by
  obtain ⟨_,_,_,hn⟩ := residual_count L c x m u s a e N hc hL hx hm hu hs he hpar hN
  have h1 := Int.mul_nonneg (by omega : 0<=L+u) (by omega : 0<=N-3*(L+a)+3-(L-2*c-1))
  have h2 := Int.mul_nonneg (by omega : 0<=u) (by omega : 0<=L-2*c-1)
  have h3 := Int.mul_nonneg (by omega : 0<=L) (by omega : 0<=L-5*c-2)
  have h4 := Int.mul_nonneg (by omega : 0<=c) (by omega : 0<=L-c)
  have h5 := Int.mul_nonneg (by omega : 0<=L) (by omega : 0<=x)
  grind

theorem residual_hall_C (L c x m u s a e N E : Int)
    (hc : 1<=c) (hL : 256*c<=L) (hx : 2<=x)
    (hm : 1<=m ∧ m<=c) (hu : u=c-m) (hs : 0<=s ∧ s<=m)
    (he : 0<=e ∧ e<=1) (hpar : 2*a=u-s+e)
    (hremove : 0<=x-2*m+s)
    (hbranch : (x<64 ∧ m<=32) ∨ (64<=x ∧ m<=x ∧ x<=8*s))
    (hN : 4*L+2*u-s-2*m-2+e<=N)
    (hE : E<=L*(2*c-x+1)+c*c-1) :
    E<(u-a+1)*N := by
  let p := u-a+1
  have hp : 1<=p ∧ p<=c ∧ u<=2*p ∧ 2*(u+s+1)<=4*p := by dsimp [p]; omega
  have h1 := Int.mul_nonneg (by omega : 0<=p) (by omega : 0<=N-(4*L+2*u-s-2*m-2))
  have h2 := Int.mul_nonneg (by omega : 0<=u) (by omega : 0<=2*p-u)
  have h3 := Int.mul_nonneg (by omega : 0<=L) (by omega : 0<=4*p-2*(u+s+1))
  have h4 := Int.mul_nonneg (by omega : 0<=p) (by omega : 0<=m-s)
  have h5 := Int.mul_nonneg (by omega : 0<=3*m+2) (by omega : 0<=c-p)
  have h6 := Int.mul_nonneg (by omega : 0<=m) (by omega : 0<=2*c-(c+u))
  have h7 := Int.mul_nonneg (by omega : 0<=L) hremove
  have hbound : c*(5*m+2)<=L*(s+1) := by
    have h8 := Int.mul_nonneg (by omega : 0<=s+1) (by omega : 0<=L-256*c)
    have hb : 5*m+2<=256*(s+1) := by rcases hbranch with hh|hh <;> omega
    have h9 := Int.mul_nonneg (by omega : 0<=c) (by omega : 0<=256*(s+1)-(5*m+2))
    grind
  have hd : c*c-u*u=m*(c+u) := by grind
  have hd1 : c*c-u*u<=2*c*m := by grind
  have hnp : p*N>=2*L*(u+s+1)+u*u-c*(3*m+2) := by
    dsimp [p] at *; grind
  have hl : 2*L*(u+s+1)>=L*(2*c-x+1)+L*(s+1) := by
    have heq : 2*L*(u+s+1)=L*(2*c-x+1)+L*(s+1)+L*(x-2*m+s) := by grind
    omega
  have ha0 : c*(5*m+2)=2*c*m+c*(3*m+2) := by grind
  change E<p*N
  omega

#print axioms two_threshold
#print axioms bad_mass
#print axioms order_limit
#print axioms small_q
#print axioms small_even_pack
#print axioms small_odd_bad
#print axioms large_rounding
#print axioms large_failed_quads
#print axioms large_too_many_quads
#print axioms large_quint_count
#print axioms residual_count
#print axioms residual_hall_A
#print axioms residual_hall_C
end LinearNearHalfAgent46
