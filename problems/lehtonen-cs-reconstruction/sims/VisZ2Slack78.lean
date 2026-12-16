import VisZ2Analytic78

namespace VisZ2Slack78
open VisZ2Analytic78

-- At least one unit of visibility slack: no ternary exceptions.
def above (b t : Nat) (p : Profile) : Prop :=
  b*t+(b-1)*(p.length-1)+1 <= mass p

theorem quotaLower {b t : Nat} {p : Profile} (hb : 3 <= b) (hk : 1 <= p.length)
    (hn : above b t p) : t <= quota b p := by
  have H := massDeficit hb p
  have J := lengthMulSplit (b:=b) hk
  unfold above at hn
  by_cases h : t <= quota b p
  · exact h
  · have K := Nat.mul_le_mul_left b (show quota b p+1<=t by omega)
    rw [Nat.mul_add,Nat.mul_one] at K
    omega

theorem lowDef {b t : Nat} {p : Profile} (hb : 3 <= b) (hk : 1 <= p.length)
    (hn : above b t p) (hQ : quota b p=t) : deficit b p <= b-2 := by
  have H := massDeficit hb p
  have J := lengthMulSplit (b:=b) hk
  unfold above at hn
  rw [hQ] at H
  omega

theorem highDef {b t : Nat} {p : Profile} (hb : 3 <= b) (hk : 1 <= p.length)
    (hn : above b t p) (hQ : quota b p=t+1) : deficit b p <= 2*(b-1) := by
  have H := massDeficit hb p
  have J := lengthMulSplit (b:=b) hk
  unfold above at hn
  rw [hQ,Nat.mul_add,Nat.mul_one] at H
  omega

theorem auxDefAtMostOne {b : Nat} {p : Profile} (hb : 3 <= b) (hp : 1 <= p.length)
    (hD : deficit b p <= 1) : exists e, e ∈ p /\ 0 < e.2%b := by
  obtain ⟨e,r,he⟩ := List.exists_cons_of_ne_nil (List.ne_nil_of_length_pos (by omega : 0 < p.length))
  have hem : e ∈ p := by simp [he]
  have H := memberLeSum (f:=fun x : Entry => (b-1)-x.2%b) hem
  change (b-1)-e.2%b <= deficit b p at H
  exact ⟨e,hem,by omega⟩

-- All high-high repeated transfers, including b=k=3 and arbitrary slack.
theorem highPair {b t i j a c : Nat} {p : Profile} (hb : 3 <= b)
    (ha : b+1 <= a) (hc : 2 <= c) (hp : 1 <= p.length)
    (hno : forall e, e ∈ p -> Not (e.2=1))
    (hn : above b t ((i,a)::(j,c)::p))
    (hQ : t+1 <= a/b+c/b+quota b p)
    (hQ' : t+1 <= (a-(b-1))/b+(c+(b-1))/b+quota b p) :
    Linked b t ((i,a)::(j,c)::p) ((i,a-(b-1))::(j,c+(b-1))::p) := by
  by_cases hh : t+2 <= a/b+c/b+quota b p
  · exact Linked.step (highAllowed ha hc hh)
  by_cases hr : Not (a%b=0) \/ 2 <= c%b
  · exact Linked.step (oneAllowed ha hc hQ hr)
  · have har : a%b=0 := by
      by_cases H : a%b=0
      · exact H
      · exact False.elim (hr (Or.inl H))
    have hcr : c%b<2 := by
      by_cases H : 2<=c%b
      · exact False.elim (hr (Or.inr H))
      · omega
    have hcr' : c%b=1 := by
      by_cases H : c%b=0
      · have HA := (donorOther hb ha (by omega : a%b<b-1)).1
        have HC := (recvZero hb H).1
        have HQ : 1 <= a/b := (Nat.le_div_iff_mul_le (by omega)).2 (by simp; omega)
        omega
      · omega
    have hk : 1 <= ((i,a)::(j,c)::p).length := by simp
    have hD := highDef hb hk hn (by change a/b+(c/b+quota b p)=t+1; omega)
    change (b-1)-a%b+((b-1)-c%b+deficit b p)<=2*(b-1) at hD
    rw [har,hcr'] at hD
    have hD' : deficit b p<=1 := by omega
    obtain ⟨e,hem,her⟩ := auxDefAtMostOne hb hp hD'
    by_cases h2 : 2<=e.2%b
    · exact viaReceiverTail hb ha hc hem h2 (Or.inl hQ)
    · have he1 : e.2%b=1 := by omega
      have heq : 1 <= e.2/b := by
        have H := Nat.div_add_mod e.2 b
        have H' := hno e hem
        by_cases h : 1 <= e.2/b
        · exact h
        · have hz : e.2/b=0 := Nat.eq_zero_of_not_pos h
          rw [hz,Nat.mul_zero,Nat.zero_add,he1] at H
          exact False.elim (H' H.symm)
      have he : b+1 <= e.2 := by
        have H := Nat.div_add_mod e.2 b
        have J := Nat.mul_le_mul_left b heq
        simp at J
        omega
      exact viaDonorTail hb ha hc hem he her (by omega) (by omega) hQ

-- Every low repeated transfer is available: the only bad recipient has
-- remainder one, exhausting the deficit; a full-remainder relay works.
theorem lowPair {b t i j a c : Nat} {p : Profile} (hb : 3 <= b)
    (ha : b+1 <= a) (hc : 2 <= c) (hp : 1 <= p.length)
    (hn : above b t ((i,a)::(j,c)::p))
    (hQ : a/b+c/b+quota b p=t) :
    Linked b t ((i,a)::(j,c)::p) ((i,a-(b-1))::(j,c+(b-1))::p) := by
  have hk : 1<=((i,a)::(j,c)::p).length := by simp
  have hD := lowDef hb hk hn (by change a/b+(c/b+quota b p)=t; omega)
  change (b-1)-a%b+((b-1)-c%b+deficit b p)<=b-2 at hD
  have har : Not (a%b=0) := by omega
  have hcr : 0<c%b := by omega
  by_cases h : 2<=c%b
  · exact Linked.step (lowAllowed ha hc (by omega) har h)
  · have hc1 : c%b=1 := by omega
    have har' : a%b=b-1 := by have H := Nat.mod_lt a (show 0<b by omega); omega
    have hd0 : deficit b p=0 := by omega
    obtain ⟨e,hem,her⟩ := auxDefZero hb hp hd0
    exact viaReceiverTail hb ha hc hem her (Or.inr ⟨by omega,har'⟩)

-- All repeated edges at positive slack, since an edge ending low can
-- be evaluated in reverse and the low theorem has no tail restriction.
theorem pair {b t i j a c : Nat} {p : Profile} (hb : 3 <= b)
    (ha : b+1<=a) (hc : 2<=c) (hp : 1<=p.length)
    (hno : forall e, e ∈ p -> Not (e.2=1))
    (hn : above b t ((i,a)::(j,c)::p)) :
    Linked b t ((i,a)::(j,c)::p) ((i,a-(b-1))::(j,c+(b-1))::p) := by
  have hQ := quotaLower hb (by simp : 1<=((i,a)::(j,c)::p).length) hn
  change t<=a/b+(c/b+quota b p) at hQ
  by_cases hl : a/b+c/b+quota b p=t
  · exact lowPair hb ha hc hp hn hl
  have hmass : mass ((j,c+(b-1))::(i,a-(b-1))::p)=mass ((i,a)::(j,c)::p) := by
    simp only [mass,List.map_cons,List.sum_cons]; omega
  have hn' : above b t ((j,c+(b-1))::(i,a-(b-1))::p) := by
    unfold above at *; rw [hmass]; exact hn
  have hQ' := quotaLower hb (by simp : 1<=((j,c+(b-1))::(i,a-(b-1))::p).length) hn'
  change t<=(c+(b-1))/b+((a-(b-1))/b+quota b p) at hQ'
  by_cases hl' : (a-(b-1))/b+(c+(b-1))/b+quota b p=t
  · have H := lowPair (i:=j) (j:=i) (p:=p) hb (by omega : b+1<=c+(b-1))
        (by omega : 2<=a-(b-1)) hp hn' (by omega)
    have HA : a-(b-1)+(b-1)=a := by omega
    have HC : c+(b-1)-(b-1)=c := by omega
    rw [HA,HC] at H
    exact (Linked.perm (List.Perm.swap _ _ _)).trans (H.symm.trans (Linked.perm (List.Perm.swap _ _ _)))
  · exact highPair hb ha hc hp hno hn (by omega) (by omega)

-- A count b can never appear at low quota at positive slack. The
-- high-quota bad donor case uses only a zero-deficit auxiliary.
theorem safePair {b t i j a : Nat} {p : Profile} (hb : 3 <= b)
    (ha : 2*b-1<a) (hp : 1<=p.length) (hn : above b t ((i,a)::(j,b)::p)) :
    Linked b t ((i,a)::(j,b)::p) ((i,a-(b-1))::(j,b+(b-1))::p) := by
  have ha' : b+1<=a := by omega
  have hk : 1<=((i,a)::(j,b)::p).length := by simp
  have hQ := quotaLower hb hk hn
  change t<=a/b+(b/b+quota b p) at hQ
  have hbq : b/b=1 := Nat.div_self (by omega)
  rw [hbq] at hQ
  have hh : t+1<=a/b+1+quota b p := by
    by_cases h : a/b+1+quota b p=t
    · have H := lowDef hb hk hn (by change a/b+(b/b+quota b p)=t; rw [hbq]; omega)
      change (b-1)-a%b+((b-1)-b%b+deficit b p)<=b-2 at H
      rw [Nat.mod_self] at H
      omega
    · omega
  by_cases hhigh : t+2<=a/b+1+quota b p
  · exact Linked.step (highAllowed ha' (by omega) (by rw [hbq]; omega))
  by_cases har : a%b=0
  · have H := highDef hb hk hn (by change a/b+(b/b+quota b p)=t+1; rw [hbq]; omega)
    change (b-1)-a%b+((b-1)-b%b+deficit b p)<=2*(b-1) at H
    rw [har,Nat.mod_self] at H
    have hD : deficit b p=0 := by omega
    obtain ⟨e,hem,her⟩ := auxDefZero hb hp hD
    exact viaReceiverTail hb ha' (by omega) hem her (Or.inl (by rw [hbq]; omega))
  · exact Linked.step (oneAllowed ha' (by omega) (by rw [hbq]; omega) (Or.inl har))

-- Monotone safe reachability, now without a shape exclusion.
theorem repairOne {b t : Nat} {p : Profile} (hb : 3 <= b) (hk : 3<=p.length)
    (hn : above b t p) (hs : (2*b-1)*p.length<=mass p) (hbad : 0<bad b p) :
    exists q, Linked b t p q /\ bad b q+1=bad b p := by
  obtain ⟨e,hem,heb⟩ := badExists hbad
  obtain ⟨j,c⟩ := e
  change c=b at heb
  subst c
  let r := p.erase (j,b)
  have P : p.Perm ((j,b)::r) := List.perm_cons_erase hem
  have hm := sumMapPerm P Prod.snd
  change mass p=mass ((j,b)::r) at hm
  have hl := P.length_eq
  have hs' : (2*b-1)*((j,b)::r).length<=mass ((j,b)::r) := by rw [←hm,←hl]; exact hs
  obtain ⟨e,hea,hebig⟩ := bigInTail hb hs'
  obtain ⟨i,a⟩ := e
  let w := r.erase (i,a)
  have P' : r.Perm ((i,a)::w) := List.perm_cons_erase hea
  have P'' : p.Perm ((i,a)::(j,b)::w) := P.trans ((List.Perm.cons _ P').trans (List.Perm.swap _ _ _))
  have hm' := sumMapPerm P'' Prod.snd
  change mass p=mass ((i,a)::(j,b)::w) at hm'
  have hl' := P''.length_eq
  have hn' : above b t ((i,a)::(j,b)::w) := by unfold above at *; rw [←hm',←hl']; exact hn
  have hp : 1<=w.length := by simp at hl'; omega
  have H := safePair hb hebig hp hn'
  refine ⟨_,(Linked.perm P'').trans H,?_⟩
  have hB := sumMapPerm P'' (fun x => if x.2=b then 1 else 0)
  change bad b p=bad b ((i,a)::(j,b)::w) at hB
  have ha : Not (a=b) := by change 2*b-1<a at hebig; omega
  have ha' : Not (a-(b-1)=b) := by change 2*b-1<a at hebig; omega
  have hd : Not (b-1=0) := by omega
  simp [bad,ha,ha',hd] at hB |-
  omega

theorem safeReachableBound (B : Nat) (p : Profile) {b t : Nat}
    (hb : 3<=b) (hk : 3<=p.length) (hn : above b t p)
    (hs : (2*b-1)*p.length<=mass p) (hB : bad b p<=B) :
    exists q, Linked b t p q /\ bad b q=0 := by
  induction B generalizing p with
  | zero => exact ⟨p,Linked.refl p,by omega⟩
  | succ B ih =>
    by_cases h : bad b p=0
    · exact ⟨p,Linked.refl p,h⟩
    · obtain ⟨q,H,hq⟩ := repairOne hb hk hn hs (by omega)
      have inv := H.massLength
      have hk' : 3<=q.length := by omega
      have hn' : above b t q := by unfold above at *; rw [←inv.1,←inv.2]; exact hn
      have hs' : (2*b-1)*q.length<=mass q := by rw [←inv.1,←inv.2]; exact hs
      obtain ⟨r,J,hr⟩ := ih q hk' hn' hs' (by omega)
      exact ⟨r,H.trans J,hr⟩

theorem safeReachable {b t : Nat} {p : Profile} (hb : 3<=b) (hk : 3<=p.length)
    (hn : above b t p) (hs : (2*b-1)*p.length<=mass p) :
    exists q, Linked b t p q /\ forall e, e ∈ q -> Not (e.2=b) := by
  obtain ⟨q,H,hq⟩ := safeReachableBound (bad b p) p hb hk hn hs (by omega)
  exact ⟨q,H,noBad hq⟩

-- Z2 has m=t+1; any positive slack implies t>=d(k-1).
theorem z2StockSlack {b k t : Nat} (hb : 3<=b) (hk : 3<=k)
    (ht : (b-1)*(k-1)<=t) : (2*b-1)*k <= b*t+t+1 := by
  by_cases hb3 : b=3
  · subst b; omega
  by_cases hb4 : b=4
  · subst b; omega
  have hb5 : 5<=b := by omega
  have H := Nat.mul_le_mul_right (k-1) (show 4<=b-1 by omega)
  have Ht : 2*k<=t := by omega
  calc
    (2*b-1)*k <= (2*b)*k := Nat.mul_le_mul_right k (by omega)
    _ = b*(2*k) := by rw [Nat.mul_comm 2 b,Nat.mul_assoc]
    _ <= b*t := Nat.mul_le_mul_left b Ht
    _ <= b*t+t+1 := by omega

theorem z2SafeReachable {b t : Nat} {p : Profile} (hb : 3<=b) (hk : 3<=p.length)
    (ht : (b-1)*(p.length-1)<=t) (hn : mass p=b*t+t+1) :
    exists q, Linked b t p q /\ forall e, e ∈ q -> Not (e.2=b) :=
  safeReachable hb hk (by unfold above; rw [hn]; omega) (by rw [hn]; exact z2StockSlack hb hk ht)

-- Alignment keeps each letter ID fixed. In each triple the middle
-- count is the current one and the last count is its target.
abbrev PairEntry := Nat × Nat × Nat
abbrev Paired := List PairEntry

def src (p : Paired) : Profile := p.map (fun x => (x.1,x.2.1))
def dst (p : Paired) : Profile := p.map (fun x => (x.1,x.2.2))
def distance (p : Paired) : Nat := (p.map (fun x => x.2.1-x.2.2)).sum

def matched (b : Nat) (p : Paired) : Prop :=
  forall x, x ∈ p -> code b x.2.1=code b x.2.2 /\
    Not (x.2.1=1) /\ Not (x.2.2=1)

theorem sameCodeGap {b a c : Nat} (hb : 3<=b)
    (ha : Not (a=1)) (hc : Not (c=1)) (he : code b a=code b c)
    (hlt : c<a) : 2<=c /\ c+(b-1)<=a := by
  have ha2 : 2<=a := by omega
  have hc2 : 2<=c := by
    by_cases h : c=0
    · simp [code,show Not (a=0) by omega,ha,h] at he
    · omega
  have hr : (a-1)%(b-1)=(c-1)%(b-1) := by
    simp [code,show Not (a=0) by omega,show Not (c=0) by omega,ha,hc] at he
    omega
  have H := Nat.div_add_mod (a-1) (b-1)
  have J := Nat.div_add_mod (c-1) (b-1)
  have hq : (c-1)/(b-1)+1 <= (a-1)/(b-1) := by
    by_cases h : (c-1)/(b-1)+1 <= (a-1)/(b-1)
    · exact h
    · have h' : (a-1)/(b-1) <= (c-1)/(b-1) := by omega
      have hm := Nat.mul_le_mul_left (b-1) h'
      omega
  have hm := Nat.mul_le_mul_left (b-1) hq
  rw [Nat.mul_add,Nat.mul_one] at hm
  exact ⟨hc2,by omega⟩

-- If all coordinates are weakly ordered, so are their total masses;
-- equality of masses forces equality coordinate by coordinate.
theorem massLeOfLe {p : Paired} (h : forall x, x ∈ p -> x.2.1<=x.2.2) :
    mass (src p)<=mass (dst p) := by
  induction p with
  | nil => simp [src,dst,mass]
  | cons x p ih =>
    have hx := h x (by simp)
    have hp := ih (fun y hy => h y (by simp [hy]))
    change x.2.1+mass (src p)<=x.2.2+mass (dst p)
    omega

theorem equalOfLe {p : Paired} (h : forall x, x ∈ p -> x.2.1<=x.2.2)
    (hm : mass (src p)=mass (dst p)) : src p=dst p := by
  induction p with
  | nil => rfl
  | cons x p ih =>
    have hx := h x (by simp)
    have hp : forall y, y ∈ p -> y.2.1<=y.2.2 := fun y hy => h y (by simp [hy])
    have hl := massLeOfLe hp
    change x.2.1+mass (src p)=x.2.2+mass (dst p) at hm
    have he : x.2.1=x.2.2 := by omega
    have he' : mass (src p)=mass (dst p) := by omega
    have J := ih hp he'
    change (x.1,x.2.1)::src p=(x.1,x.2.2)::dst p
    rw [he,J]

theorem reverseMassLeOfLe {p : Paired} (h : forall x, x ∈ p -> x.2.2<=x.2.1) :
    mass (dst p)<=mass (src p) := by
  induction p with
  | nil => simp [src,dst,mass]
  | cons x p ih =>
    have hx := h x (by simp)
    have hp := ih (fun y hy => h y (by simp [hy]))
    change x.2.2+mass (dst p)<=x.2.1+mass (src p)
    omega

theorem equalOfGe {p : Paired} (h : forall x, x ∈ p -> x.2.2<=x.2.1)
    (hm : mass (src p)=mass (dst p)) : src p=dst p := by
  induction p with
  | nil => rfl
  | cons x p ih =>
    have hx := h x (by simp)
    have hp : forall y, y ∈ p -> y.2.2<=y.2.1 := fun y hy => h y (by simp [hy])
    have hl := reverseMassLeOfLe hp
    change x.2.1+mass (src p)=x.2.2+mass (dst p) at hm
    have he : x.2.1=x.2.2 := by omega
    have he' : mass (src p)=mass (dst p) := by omega
    have J := ih hp he'
    change (x.1,x.2.1)::src p=(x.1,x.2.2)::dst p
    rw [he,J]

theorem surplusDeficit {p : Paired} (hm : mass (src p)=mass (dst p))
    (hne : Not (src p=dst p)) :
    (exists x, x ∈ p /\ x.2.2<x.2.1) /\
    (exists y, y ∈ p /\ y.2.1<y.2.2) := by
  constructor
  · by_cases h : exists x, x ∈ p /\ x.2.2<x.2.1
    · exact h
    · have hle : forall x, x ∈ p -> x.2.1<=x.2.2 := by
        intro x hx
        by_cases H : x.2.1<=x.2.2
        · exact H
        · exact False.elim (h ⟨x,hx,by omega⟩)
      exact False.elim (hne (equalOfLe hle hm))
  · by_cases h : exists x, x ∈ p /\ x.2.1<x.2.2
    · exact h
    · have hle : forall x, x ∈ p -> x.2.2<=x.2.1 := by
        intro x hx
        by_cases H : x.2.2<=x.2.1
        · exact H
        · exact False.elim (h ⟨x,hx,by omega⟩)
      exact False.elim (hne (equalOfGe hle hm))

-- Strong induction on excess mass. Every chosen surplus and deficit
-- differ by at least b-1 from their targets, so both remain repeated.
-- All fixed letters (including absent ones) retain their actual IDs.
theorem connectedBound (B : Nat) (p : Paired) {b t : Nat} (hb : 3<=b)
    (hk : 3<=p.length) (hn : above b t (src p))
    (hm : mass (src p)=mass (dst p)) (hg : matched b p) (hB : distance p<=B) :
    Linked b t (src p) (dst p) := by
  induction B generalizing p with
  | zero =>
    have hle : forall x, x ∈ p -> x.2.1<=x.2.2 := by
      intro x hx
      have H := memberLeSum (f:=fun y : PairEntry => y.2.1-y.2.2) hx
      change x.2.1-x.2.2<=distance p at H
      omega
    rw [equalOfLe hle hm]
    exact Linked.refl _
  | succ B ih =>
    by_cases he : src p=dst p
    · rw [he]; exact Linked.refl _
    obtain ⟨⟨x,hx,hxs⟩,⟨y,hy,hys⟩⟩ := surplusDeficit hm he
    have hxy : Not (y=x) := by intro H; rw [H] at hys; omega
    let r := p.erase x
    have P : p.Perm (x::r) := List.perm_cons_erase hx
    have hy' : y ∈ r := by
      have H := P.mem_iff.mp hy
      rcases List.mem_cons.mp H with H | H
      · exact False.elim (hxy H)
      · exact H
    let w := r.erase y
    have P' : r.Perm (y::w) := List.perm_cons_erase hy'
    have P'' : p.Perm (x::y::w) := P.trans (List.Perm.cons _ P')
    rcases x with ⟨i,a,A⟩
    rcases y with ⟨j,c,C⟩
    obtain ⟨hxa,hxno,hAno⟩ := hg (i,a,A) hx
    obtain ⟨hyc,hyno,hCno⟩ := hg (j,c,C) hy
    obtain ⟨hA2,hgapA⟩ := sameCodeGap hb hxno hAno hxa hxs
    obtain ⟨hc2,hgapC⟩ := sameCodeGap hb hCno hyno hyc.symm hys
    change A<a at hxs
    change c<C at hys
    change 2<=A at hA2
    change A+(b-1)<=a at hgapA
    change 2<=c at hc2
    change c+(b-1)<=C at hgapC
    have ha : b+1<=a := by omega
    let q : Paired := (i,a-(b-1),A)::(j,c+(b-1),C)::w
    have hsP : (src p).Perm (src ((i,a,A)::(j,c,C)::w)) := P''.map _
    have hdP : (dst p).Perm (dst ((i,a,A)::(j,c,C)::w)) := P''.map _
    have hsm := sumMapPerm hsP Prod.snd
    change mass (src p)=mass (src ((i,a,A)::(j,c,C)::w)) at hsm
    have hdm := sumMapPerm hdP Prod.snd
    change mass (dst p)=mass (dst ((i,a,A)::(j,c,C)::w)) at hdm
    have hl := P''.length_eq
    have hw : 1<=w.length := by simp at hl; omega
    have hlen : (src w).length=w.length := by simp [src]
    have hn' : above b t ((i,a)::(j,c)::src w) := by
      change above b t (src ((i,a,A)::(j,c,C)::w))
      unfold above at *
      rw [←hsm]
      have H := hsP.length_eq
      rw [←H]
      exact hn
    have hno : forall e, e ∈ src w -> Not (e.2=1) := by
      intro e he
      rcases List.mem_map.mp he with ⟨v,hv,rfl⟩
      exact (hg v (P''.mem_iff.mpr (by simp [hv]))).2.1
    have J := pair (i:=i) (j:=j) (p:=src w) hb ha hc2 (by omega) hno hn'
    have JP : Linked b t (src p) (src q) :=
      (Linked.perm hsP).trans J
    have inv := JP.massLength
    have hkq : 3<=q.length := by simp [q] at *; omega
    have hnq : above b t (src q) := by unfold above at *; rw [←inv.1,←inv.2]; exact hn
    have hdq : dst q=dst ((i,a,A)::(j,c,C)::w) := rfl
    have hmq : mass (src q)=mass (dst q) := by rw [←inv.1,hdq,←hdm]; exact hm
    have hgq : matched b q := by
      intro v hv
      change v ∈ (i,a-(b-1),A)::(j,c+(b-1),C)::w at hv
      rcases List.mem_cons.mp hv with rfl | hv
      · exact ⟨(codeDonor hb ha).trans hxa,by change Not (a-(b-1)=1); omega,hAno⟩
      rcases List.mem_cons.mp hv with rfl | hv
      · exact ⟨(codeRecipient hb hc2).trans hyc,by change Not (c+(b-1)=1); omega,hCno⟩
      · exact hg v (P''.mem_iff.mpr (by simp [hv]))
    have hdist := sumMapPerm P'' (fun v => v.2.1-v.2.2)
    change distance p=distance ((i,a,A)::(j,c,C)::w) at hdist
    have hd : distance q+(b-1)=distance p := by
      rw [hdist]
      simp only [q,distance,List.map_cons,List.sum_cons]
      omega
    have K := ih q hkq hnq hmq hgq (by omega)
    exact JP.trans (K.trans (Linked.perm (by rw [hdq]; exact hdP.symm)))

theorem noSingletonConnected {b t : Nat} {p : Paired} (hb : 3<=b)
    (hk : 3<=p.length) (hn : above b t (src p))
    (hm : mass (src p)=mass (dst p)) (hg : matched b p) :
    Linked b t (src p) (dst p) :=
  connectedBound (distance p) p hb hk hn hm hg (by omega)

#print axioms highPair
#print axioms lowPair
#print axioms pair
#print axioms safePair
#print axioms repairOne
#print axioms safeReachable
#print axioms z2SafeReachable
#print axioms noSingletonConnected

end VisZ2Slack78
