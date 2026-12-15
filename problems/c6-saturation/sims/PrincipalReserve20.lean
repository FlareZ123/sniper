import Std

namespace PrincipalReserve20

/-- The extra charged-spoke term is paid by effective anchor weight. -/
theorem extended_defect (d B U Q K eps nf nl x : Int)
    (hd : d = B + U + Q + K - eps - nf - nl + x) (bad : d < 4) :
    B + (U+x-4) + Q + K <= eps + nf + nl - 1 := by omega

theorem anchor_weight (a l y w : Int) (ha : a >= 2) (hl : l >= 1)
    (hy : 0 <= y /\ y <= l) (hw : w = 2*a+2*l-y) :
    w >= 5 := by omega

/-- Exhaustive effective anchor weights for the only possible two-unit reserve. -/
theorem anchor_shapes (a l y w : Int) (ha : a >= 2) (hl : l >= 1)
    (hy : 0 <= y /\ y <= l) (hw : w = 2*a+2*l-y) (h7 : w <= 7) :
    (w=5 /\ a=2 /\ l=1 /\ y=1) \/
    (w=6 /\ a=2 /\ ((l=1 /\ y=0) \/ (l=2 /\ y=2))) \/
    (w=7 /\ ((a=3 /\ l=1 /\ y=1) \/
      (a=2 /\ ((l=2 /\ y=1) \/ (l=3 /\ y=3))))) := by omega

/-- Actual contact edges and subdivided F doubles give the resource/rank margin. -/
theorem f_contact (Ue Q n w m : Int)
    (hu : Ue >= n+2*w-1+4) (hq : Q >= n+w-2*m+1) :
    Ue+Q-n >= n+3*w-2*m+4 := by omega

theorem many_f_margin (n m w : Int) (hn : n >= 3) (hm : m >= 1)
    (h1 : m=1 -> w>=1) (h2 : m=2 -> w>=2)
    (h3 : m>=3 -> w>=2*m-3) : n+3*w-2*m+4 >= 8 := by
  by_cases a : m=1
  · have := h1 a; omega
  by_cases b : m=2
  · have := h2 b; omega
  · have := h3 (by omega); omega

/-- The two surviving F-F equality data are disjoint pairs, one marked edge,
    and (before graph elimination) exactly one possible L. -/
theorem two_f_budget (B Ue Q K eps nl m w : Int)
    (hb : B>=0) (hk : K>=0) (he : eps<=2) (hl : 0<=nl /\ nl<=1)
    (hm : 1<=m /\ m<=2) (hw : w>=1)
    (hc : Ue+Q-2 >= 2+3*w-2*m+4)
    (bad : B+K+(Ue+Q-2)<=eps+nl+3) : m=2 /\ w=1 := by omega

theorem two_f_no_l_equality (B Ue Q K eps : Int)
    (hb : B>=0) (hq : Q>=0) (hk : K>=0) (he : eps<=2)
    (hu : Ue>=7) (bad : B+K+(Ue+Q-2)<=eps+3) :
    B=0 /\ Ue=7 /\ Q=0 /\ K=0 /\ eps=2 := by omega

theorem shared_f_l_equality (B Ue Q K eps : Int)
    (hb : B>=0) (hk : K>=0) (he : eps<=2) (hu : Ue>=6) (hq : Q>=1)
    (bad : B+Ue+Q+K<=eps+5) :
    B=0 /\ Ue=6 /\ Q=1 /\ K=0 /\ eps=2 := by omega

/-- With one negative local term and the anchor's extra unit, there are
    only the stated positive/resource lanes. -/
theorem residual (B V Q K eps N : Int)
    (hb : B>=0) (hv : V>=1) (hq : Q>=0) (hk : K>=0)
    (he : 0<=eps /\ eps<=2) (hn : 0<=N /\ N<=1)
    (bad : B+V+Q+K<=eps+N-1) :
    (V=1 /\ B=0) \/
    (V=1 /\ B=1 /\ N=1 /\ eps=2 /\ Q=0 /\ K=0) \/
    (V=2 /\ B=0 /\ N=1 /\ eps=2 /\ Q=0 /\ K=0) := by omega

theorem no_y_on_v1 (B V Q K eps N : Int)
    (hb : B=0) (hv : V=1) (hq : Q>=0) (hk : K>=0)
    (he : eps<=1) (hn : N<=1) (bad : B+V+Q+K<=eps+N-1) :
    N=1 /\ eps=1 /\ Q=0 /\ K=0 := by omega

theorem one_positive_params (r s t h : Int)
    (hr : r>=0) (ht : t>=1) (hh : h>=0) (hs : s>=2*h)
    (he : r+s+t=h+2) :
    (h=0 /\ r=0 /\ s=0 /\ t=2) \/
    (h=0 /\ r=1 /\ s=0 /\ t=1) \/
    (h=0 /\ r=0 /\ s=1 /\ t=1) \/
    (h=1 /\ r=0 /\ s=2 /\ t=1) := by omega

/-- A far leaf with empty length-three terminals and no marked contact
    cannot contact both reflected L profiles unless both L labels are ports. -/
theorem two_terminal_obstruction (e f : Nat) (P : Nat -> Prop)
    (notBoth : Not (P e /\ P f))
    (nearE : P f) (nearF : P e) : False := by exact notBoth ⟨nearF, nearE⟩

/-- Two Y labels cannot both be reached from one leafed X spoke in the
    two complementary short-terminal patterns at an isolated (2,1) anchor. -/
theorem spoke_y_obstruction (e f b0 b1 : Nat) (hef : Not (e=f)) (hb : Not (b0=b1))
    (h1 : e=b1 \/ f=b0) (h2 : f=b1 \/ e=b0) : False := by
  rcases h1 with h1|h1 <;> rcases h2 with h2|h2 <;> omega

/-- Two clean links at a charge-active BB edge force leafed outer labels,
    even when each X spoke is allowed the distinguished-center contact. -/
theorem outer_labels (a b c d center : Nat) (hab : Not (a=b))
    (hac : Not (a=center)) (hbc : Not (b=center))
    (h1 : d=a \/ c=b) (h2 : d=c \/ d=b \/ d=center)
    (h3 : c=d \/ c=a \/ c=center) : c=d /\ (c=a \/ c=b) := by
  rcases h1 with h1|h1 <;> rcases h2 with h2|h2|h2 <;>
    rcases h3 with h3|h3|h3 <;> omega

/-- Additive exterior defect: hub edge contributes -2. -/
theorem total_defect (d dP dRest : Int) (hp : dP>=4) (hr : dRest>=0)
    (he : d=dP+dRest-2) : d>=2 := by omega

theorem offsets (n e D : Int) (hD : D=3*e-4*n+3) (hd : D>=2) :
    (n%3=0 -> D>=3) /\ (n%3=1 -> D>=2) /\ (n%3=2 -> D>=4) := by omega

end PrincipalReserve20

#print axioms PrincipalReserve20.extended_defect
#print axioms PrincipalReserve20.anchor_weight
#print axioms PrincipalReserve20.anchor_shapes
#print axioms PrincipalReserve20.f_contact
#print axioms PrincipalReserve20.many_f_margin
#print axioms PrincipalReserve20.two_f_budget
#print axioms PrincipalReserve20.two_f_no_l_equality
#print axioms PrincipalReserve20.shared_f_l_equality
#print axioms PrincipalReserve20.residual
#print axioms PrincipalReserve20.no_y_on_v1
#print axioms PrincipalReserve20.one_positive_params
#print axioms PrincipalReserve20.two_terminal_obstruction
#print axioms PrincipalReserve20.spoke_y_obstruction
#print axioms PrincipalReserve20.outer_labels
#print axioms PrincipalReserve20.total_defect
#print axioms PrincipalReserve20.offsets
