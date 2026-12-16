import Std

namespace UpperSpectrum2

-- Literal local line costs, with saturation at occupancies 0,1,2.
def phi (t : Nat) : Nat := (t-1)*(t-2)/2
def c2 (t : Nat) : Nat := t*(t-1)/2
def full (t r : Nat) : Nat := if t > 0 ∧ r=t then 1 else 0
def correction (t r : Nat) : Nat := c2 r - full t r

theorem deletionFinite : forall t r : Fin 7,
    (t.val=2 ∨ t.val=4 ∨ t.val=6) -> r.val<=t.val ->
    phi (t.val-r.val)+r.val*(t.val-2)=phi t.val+correction t.val r.val := by decide

theorem local_deletion (t r : Nat) (ht:t=2 ∨ t=4 ∨ t=6) (hr:r<=t) :
    phi (t-r)+r*(t-2)=phi t+correction t r := by
  have h1:t<7 := by omega
  have h2:r<7 := by omega
  exact deletionFinite ⟨t,h1⟩ ⟨r,h2⟩ ht hr

-- Sum the actual cost identity over the affected lines, not just over a
-- scalar lower bound. Incidence counting supplies the removed weight.
theorem total_deletion (ls : List (Nat×Nat))
    (h : forall p, p ∈ ls -> (p.1=2 ∨ p.1=4 ∨ p.1=6) ∧ p.2<=p.1) :
    (ls.map (fun p=>phi (p.1-p.2))).sum + (ls.map (fun p=>p.2*(p.1-2))).sum =
    (ls.map (fun p=>phi p.1)).sum + (ls.map (fun p=>correction p.1 p.2)).sum := by
  induction ls with
  | nil => rfl
  | cons p ps ih =>
    have hp := h p (by simp)
    have H := local_deletion p.1 p.2 hp.1 hp.2
    have Hs := ih (fun q hq=>h q (by simp [hq]))
    simp only [List.map_cons,List.sum_cons]
    omega

-- A pencil of a point outside a KM arc: baseline contribution t-1 for
-- t>0; fully deleted nonempty pencil lines reimburse one deletion.
def long4 (t:Nat) : Nat := if t=4 then 1 else 0

theorem additionFinite : forall t r:Fin 5,
    (t.val=0 ∨ t.val=2 ∨ t.val=4) -> r.val<=t.val ->
    phi (t.val-r.val+1)+r.val=phi (t.val-r.val)+t.val/2+long4 t.val+full t.val r.val := by decide

theorem local_addition (t r:Nat) (ht:t=0 ∨ t=2 ∨ t=4) (hr:r<=t) :
    phi (t-r+1)+r=phi (t-r)+t/2+long4 t+full t r := by
  exact additionFinite ⟨t,by omega⟩ ⟨r,by omega⟩ ht hr

theorem total_addition (ls:List (Nat×Nat))
    (h:forall p, p∈ls -> (p.1=0 ∨ p.1=2 ∨ p.1=4) ∧ p.2<=p.1) :
    (ls.map (fun p=>phi (p.1-p.2+1))).sum + (ls.map Prod.snd).sum =
    (ls.map (fun p=>phi (p.1-p.2))).sum + (ls.map (fun p=>p.1/2)).sum +
    (ls.map (fun p=>long4 p.1)).sum + (ls.map (fun p=>full p.1 p.2)).sum := by
  induction ls with
  | nil => rfl
  | cons p ps ih =>
    have hp:=h p (by simp)
    have H:=local_addition p.1 p.2 hp.1 hp.2
    have Hs:=ih (fun q hq=>h q (by simp [hq]))
    simp only [List.map_cons,List.sum_cons]
    omega

-- Three external additions to a hyperoval.  The residual occupancy t is
-- 0,1,2. For t>0 the interaction is one per pair; for t=0 only a triple
-- on one line creates a new excess cost.
def interaction (t s:Nat) : Nat := if t=0 then (if s=3 then 1 else 0) else c2 s

theorem interactionFinite : forall t:Fin 3, forall s:Fin 4,
    phi (t.val+s.val)=phi t.val+s.val*(phi (t.val+1)-phi t.val)+interaction t.val s.val := by decide

theorem local_interaction (t s:Nat) (ht:t<=2) (hs:s<=3) :
    phi (t+s)=phi t+s*(phi (t+1)-phi t)+interaction t s := by
  exact interactionFinite ⟨t,by omega⟩ ⟨s,by omega⟩

-- The exact deletion loss from the four-point blocks of a KM arc.
theorem KM_block_loss (n1 n2 n3 n4 L:Int)
    (h1:0<=n1) (h2:0<=n2) (h3:0<=n3) (h4:0<=n4)
    (hs:n1+2*n2+3*n3+4*n4=4) (hl:L=2*n1+3*n2+3*n3+3*n4) :
    (L=3 ∨ L=5 ∨ L=6 ∨ L=7 ∨ L=8) ∧ (L=3 ↔ n4=1) := by omega

theorem KM_nonnucleus_range (m j L X D:Int)
    (hj:j=0 ∨ j=1) (hL:L=3 ∨ L=5 ∨ L=6 ∨ L=7 ∨ L=8)
    (hx:0<=X) (hx2:X<=2) (hfull:L=3 -> X<=j)
    (hD:D=5*m+1+j-L+X) : 5*m-7<=D ∧ D<=5*m := by omega

theorem KM_nucleus_range (m L X D:Int)
    (hL:L=3 ∨ L=5 ∨ L=6 ∨ L=7 ∨ L=8)
    (hx:(L=3 ∧ X=1) ∨ (L≠3 ∧ X=0)) (hD:D=6*m+2-L+X) :
    6*m-9<=D ∧ D<=6*m := by omega

theorem hyperoval_three_range (m X Y D:Int)
    (hx:0<=X) (hx6:X<=6) (hy:0<=Y) (hy3:Y<=3) (hD:D=6*m-9+X+Y) :
    6*m-9<=D ∧ D<=6*m := by omega

-- Stability budget: q=4m>=64. The Weiner-Szonyi threshold is at least
-- 9(q-7) once floor(sqrt q)>=8 and q>=floor(sqrt q)+8.
theorem stability_threshold (q s delta:Int) (hq:64<=q) (hs:8<=s)
    (hsq:s+8<=q) (hd:delta<=8*q-55) : delta<(s+1)*(q+1-s) := by
  have p := Int.mul_nonneg (show 0<=s-8 by omega) (show 0<=q-s-8 by omega)
  grind

theorem parity_budget (e:Int) (he:0<=e) (h8:e<=8) (ho:e%2=1) : e<=7 := by omega

def EditCases (t r a:Int) : Prop :=
    (t=0 ∧ r=1 ∧ a=0) ∨ (t=0 ∧ r=2 ∧ a=1) ∨
    (t=0 ∧ r=3 ∧ a=2) ∨ (t=0 ∧ r=4 ∧ a=3) ∨
    (t=1 ∧ r=3 ∧ a=0) ∨ (t=1 ∧ r=4 ∧ a=1) ∨
    (t=1 ∧ r=5 ∧ a=2) ∨ (t=2 ∧ r=5 ∧ a=0) ∨
    (t=2 ∧ r=6 ∧ a=1) ∨ (t=3 ∧ r=7 ∧ a=0)

theorem edit_budget (t r a:Int) (ht:0<=t) (hr:0<=r) (ha:0<=a)
    (h:r-a=2*t+1) (hb:r+a<=7) : EditCases t r a := by
  have ht4 : t<=3 := by omega
  have ha4 : a<=3 := by omega
  by_cases H0:t=0
  · by_cases A0:a=0
    · exact Or.inl ⟨H0,by omega,A0⟩
    by_cases A1:a=1
    · exact Or.inr (Or.inl ⟨H0,by omega,A1⟩)
    by_cases A2:a=2
    · exact Or.inr (Or.inr (Or.inl ⟨H0,by omega,A2⟩))
    exact Or.inr (Or.inr (Or.inr (Or.inl ⟨H0,by omega,by omega⟩)))
  by_cases H1:t=1
  · by_cases A0:a=0
    · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨H1,by omega,A0⟩))))
    by_cases A1:a=1
    · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨H1,by omega,A1⟩)))))
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨H1,by omega,by omega⟩))))))
  by_cases H2:t=2
  · by_cases A0:a=0
    · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨H2,by omega,A0⟩)))))))
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨H2,by omega,by omega⟩))))))))
  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨by omega,by omega,by omega⟩))))))))

def SmallEditCases (t r a:Int) : Prop :=
    (t=0 ∧ r=1 ∧ a=0) ∨ (t=0 ∧ r=2 ∧ a=1) ∨
    (t=0 ∧ r=3 ∧ a=2) ∨ (t=0 ∧ r=4 ∧ a=3) ∨
    (t=1 ∧ r=3 ∧ a=0) ∨ (t=1 ∧ r=4 ∧ a=1) ∨
    (t=2 ∧ r=5 ∧ a=0)

-- C(E)>=3t|E|/4, each deletion costs at most 2t, and each addition
-- costs at least |E|/2-r. This is the exact scaled lower bound.
theorem prune_edits (m t r a D:Int) (hm:16<=m)
    (hD:D<=7*m-14) (he:EditCases t r a)
    (hc:4*D>=3*t*(4*m+2+2*t)-8*t*r+4*a*(2*m+1+t-r)) :
    SmallEditCases t r a := by
  unfold EditCases at he
  unfold SmallEditCases
  rcases he with h|h|h|h|h|h|h|h|h|h
  all_goals rcases h with ⟨rfl,rfl,rfl⟩
  all_goals first | omega | (simp at hc; omega) | grind

-- Exact weight of a q+6 even set: points on six-secants contribute one
-- incidence, other points two incidences with four-secants.
theorem q6_base (m h b C:Int) (hh:0<=h) (hb:0<=b)
    (hi:6*h+2*b=4*m+6) (hc:C=10*h+3*b) : C=6*m+9+h := by omega

theorem q6_after_five (m h C c D:Int) (hC:C=6*m+9+h)
    (hD:D+20=C+c) : D=6*m-11+h+c := by omega

-- Degree profile of a simple graph with at most five selected edges.
-- All hypotheses below follow from the elementary edge-union arguments
-- in the manuscript: two vertex stars share at most one edge, three
-- share at most three pair overlaps, and degree d requires d+1 vertices.
def graphScore (n2 n3 n4:Int) : Int := n2+3*n3+5*n4

theorem graph_score (e n1 n2 n3 n4:Int)
    (he:0<=e ∧ e<=5) (hn:0<=n1 ∧ 0<=n2 ∧ 0<=n3 ∧ 0<=n4)
    (hs:n1+2*n2+3*n3+4*n4=2*e)
    (h2:n2>0 -> 2<=e ∧ 3<=n1+n2+n3+n4)
    (h3:n3>0 -> 3<=e ∧ 4<=n1+n2+n3+n4)
    (h4:n4>0 -> 4<=e ∧ 5<=n1+n2+n3+n4 ∧ n4=1 ∧ n3=0)
    (h33:n3>=2 -> n3=2 ∧ e=5) :
    let c:=graphScore n2 n3 n4
    0<=c ∧ c<=8 ∧
    (e<=1 -> c=0) ∧ (e=2 -> c<=1) ∧ (e=3 -> c<=3) ∧ (e=4 -> c<=5) ∧
    (c=7 -> (n4=1 ∧ n2=2 ∧ n3=0) ∨ (n4=0 ∧ n3=2 ∧ n2=1)) ∧
    (c=8 -> n4=0 ∧ n3=2 ∧ n2=2) := by
  dsimp [graphScore]
  by_cases H4:n4>0
  · have H:=h4 H4
    omega
  by_cases H3:n3>=2
  · have H:=h33 H3
    omega
  by_cases H31:n3>0
  · have H:=h3 H31
    by_cases H2:n2>0
    · have H':=h2 H2
      omega
    · omega
  by_cases H2:n2>0
  · have H:=h2 H2
    omega
  · omega

-- For 5 selected edges, a score at least 7 forces one of the two
-- high-degree shapes above. Including selected points in 6-blocks,
-- these bounds rule out score 9. Block contribution is binomial(k,2).
theorem mixed_score (e k g b c:Int)
    (he:0<=e ∧ e<=5) (hk:k=5-e) (hg:0<=g ∧ g<=8)
    (hb:0<=b) (hc:c=g+b)
    (hg0:e<=1 -> g=0) (hg2:e=2 -> g<=1) (hg3:e=3 -> g<=3) (hg4:e=4 -> g<=5)
    (hb0:k<=1 -> b=0) (hb2:k=2 -> b<=1) (hb3:k=3 -> b<=3)
    (hb4:k=4 -> b<=6) (hb5:k=5 -> b<=6 ∨ b=10) :
    0<=c ∧ (c<=8 ∨ c=10) ∧ (c=7 ∨ c=8 -> k=0) ∧ (c=10 -> k=5) := by
  by_cases h0:e=0
  · have H:=hg0 (by omega)
    have H':=hb5 (by omega)
    omega
  by_cases h1:e=1
  · have H:=hg0 (by omega)
    have H':=hb4 (by omega)
    omega
  by_cases h2:e=2
  · have H:=hg2 h2
    have H':=hb3 (by omega)
    omega
  by_cases h3:e=3
  · have H:=hg3 h3
    have H':=hb2 (by omega)
    omega
  by_cases h4:e=4
  · have H:=hg4 h4
    have H':=hb0 (by omega)
    omega
  have H:=hb0 (by omega)
  omega

-- Exact small partition bounds for numbers of selected points from
-- six-secants. n_i counts blocks receiving i of the five deletions.
theorem six_block_score (k n1 n2 n3 n4 n5 b:Int)
    (hk:0<=k ∧ k<=5) (hn:0<=n1 ∧ 0<=n2 ∧ 0<=n3 ∧ 0<=n4 ∧ 0<=n5)
    (hs:n1+2*n2+3*n3+4*n4+5*n5=k)
    (hb:b=n2+3*n3+6*n4+10*n5) :
    0<=b ∧ (k<=1 -> b=0) ∧ (k=2 -> b<=1) ∧ (k=3 -> b<=3) ∧
    (k=4 -> b<=6) ∧ (k=5 -> b<=6 ∨ b=10) := by
  rcases hk with ⟨hk0,hk5⟩
  rcases hn with ⟨h1,h2,h3,h4,h5⟩
  by_cases H5:n5>0
  · have H : n5=1 ∧ n1=0 ∧ n2=0 ∧ n3=0 ∧ n4=0 ∧ k=5 := by omega
    omega
  have Z5 : n5=0 := by omega
  by_cases H4:n4>0
  · have H : n4=1 ∧ n2=0 ∧ n3=0 ∧ 4<=k := by omega
    omega
  have Z4 : n4=0 := by omega
  by_cases H3:n3>0
  · have H : n3=1 ∧ n2<=1 ∧ 3<=k := by omega
    omega
  have Z3 : n3=0 := by omega
  omega

-- Endpoint of the new spectrum, and disjointness of the unconditional
-- and KM-dependent bands before the q+6 branch can start.
theorem bands_separated (m:Int) (hm:16<=m) :
    0<2*m-1 ∧ 2*m+1<3*m-3 ∧ 3*m+1<4*m-4 ∧
    4*m<5*m-7 ∧ 5*m+1<6*m-11 ∧ 6*m<=7*m-14 := by omega

#print axioms local_deletion
#print axioms total_deletion
#print axioms local_addition
#print axioms total_addition
#print axioms local_interaction
#print axioms KM_block_loss
#print axioms KM_nonnucleus_range
#print axioms KM_nucleus_range
#print axioms hyperoval_three_range
#print axioms stability_threshold
#print axioms parity_budget
#print axioms edit_budget
#print axioms prune_edits
#print axioms q6_base
#print axioms q6_after_five
#print axioms graph_score
#print axioms mixed_score
#print axioms six_block_score
#print axioms bands_separated

end UpperSpectrum2
