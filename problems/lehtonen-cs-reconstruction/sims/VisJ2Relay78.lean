import VisZ2Analytic78

namespace VisJ2Relay78
open VisZ2Analytic78

-- A literal b/1,1/1 transfer in a 2/2 adjacent merge. Reserve b on
-- the donor, one on the recipient, then 2b on one residual label.
def residualQuota (b a c : Nat) (p : Profile) : Nat :=
  (a-b)/b + (c-1)/b + quota b p

def doubleStock (b a c : Nat) (p : Profile) : Prop :=
  2 <= (a-b)/b \/ 2 <= (c-1)/b \/ exists e, e ∈ p /\ 2 <= e.2/b

def allowed (b t a c : Nat) (p : Profile) : Prop :=
  b <= a /\ 1 <= c /\ (b < a \/ 1 < c) /\
  t-1 <= residualQuota b a c p /\ doubleStock b a c p

theorem reserveDonor {b a : Nat} (hb : 0 < b) (ha : b <= a) :
    (a-b)/b+1=a/b := by
  have H := Nat.div_add_mod a b
  have hr := Nat.mod_lt a hb
  have hq : 1 <= a/b := (Nat.le_div_iff_mul_le hb).2 (by simpa using ha)
  have he : b*(a/b)=b*(a/b-1)+b := by
    have X := congrArg (b*.) (show a/b=(a/b-1)+1 by omega)
    simpa [Nat.mul_add] using X
  have hA : a-b=b*(a/b-1)+a%b := by omega
  rw [hA, (divModDecomp hb hr).1]
  omega

theorem reserveRecipient {b c : Nat} (hb : 0 < b) (hc : 1 <= c) :
    (c-1)/b+(if c%b=0 then 1 else 0)=c/b := by
  have H := Nat.div_add_mod c b
  have hr := Nat.mod_lt c hb
  by_cases hz : c%b=0
  · have hq : 1 <= c/b := by
      by_cases hn : 1 <= c/b
      · exact hn
      · have hzero : c/b=0 := Nat.eq_zero_of_not_pos hn
        rw [hzero,hz,Nat.mul_zero,Nat.zero_add] at H
        omega
    have he : b*(c/b)=b*(c/b-1)+b := by
      have X := congrArg (b*.) (show c/b=(c/b-1)+1 by omega)
      simpa [Nat.mul_add] using X
    have hC : c-1=b*(c/b-1)+(b-1) := by omega
    rw [hC,(divModDecomp hb (show b-1 < b by omega)).1]
    simp [hz]
    omega
  · have hC : c-1=b*(c/b)+(c%b-1) := by omega
    rw [hC,(divModDecomp hb (show c%b-1<b by omega)).1]
    simp [hz]

theorem reserveIdentity {b a c : Nat} {p : Profile} (hb : 0 < b)
    (ha : b <= a) (hc : 1 <= c) :
    residualQuota b a c p + 1 + (if c%b=0 then 1 else 0)
      = a/b+c/b+quota b p := by
  have H := reserveDonor hb ha
  have J := reserveRecipient hb hc
  unfold residualQuota
  omega

-- When every summand is <=1 and their total equals the number of
-- summands, each summand is one. This prevents a hidden zero-quota label.
theorem allOne {p : List α} {f : α -> Nat}
    (hu : forall x, x ∈ p -> f x <= 1)
    (hs : (p.map f).sum=p.length) : forall x, x ∈ p -> f x=1 := by
  induction p with
  | nil => simp
  | cons a p ih =>
    have ha := hu a (by simp)
    have hp : forall x, x ∈ p -> f x<=1 := fun x hx => hu x (by simp [hx])
    have hsum := sumUpper hp
    simp only [List.map_cons,List.sum_cons,List.length_cons] at hs
    have he : f a=1 := by omega
    have hseq : (p.map f).sum=p.length := by omega
    intro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    · exact he
    · exact ih hp hseq x hx

-- An unavailable double reserve at t>=k+1 is completely rigid.
theorem rigidFailure {b t a c : Nat} {p : Profile} (hb : 0 < b)
    (ha : b <= a) (hc : 1 <= c)
    (ht : p.length+3 <= t) (hQ : t-1 <= residualQuota b a c p)
    (hbad : Not (doubleStock b a c p)) :
    t=p.length+3 /\ (a-b)/b=1 /\ (c-1)/b=1 /\
      a/b=2 /\ c/b=1+(if c%b=0 then 1 else 0) /\
      (forall e, e ∈ p -> e.2/b=1) := by
  have hA : (a-b)/b <= 1 := by
    by_cases h : (a-b)/b <= 1
    · exact h
    · exact False.elim (hbad (Or.inl (by omega)))
  have hC : (c-1)/b <= 1 := by
    by_cases h : (c-1)/b <= 1
    · exact h
    · exact False.elim (hbad (Or.inr (Or.inl (by omega))))
  have hp : forall e, e ∈ p -> e.2/b <= 1 := by
    intro e he
    by_cases h : e.2/b <= 1
    · exact h
    · exact False.elim (hbad (Or.inr (Or.inr ⟨e,he,by omega⟩)))
  have hsum := sumUpper hp
  change 1*p.length >= quota b p at hsum
  unfold residualQuota at hQ
  have hs : quota b p=p.length := by omega
  have hra := reserveDonor hb ha
  have hrc := reserveRecipient hb hc
  exact ⟨by omega,by omega,by omega,by omega,by omega,allOne hp hs⟩

-- The auxiliary donor may initially have count b, which means it
-- temporarily becomes a unique singleton, but A still has count >=2b.
-- Crucial cancellation: both relay steps have exactly the original
-- residual quota, independently of the remainders of C and E.
theorem relayArithmetic {b a c e : Nat} {p : Profile} (hb : 3 <= b)
    (ha : b <= a) (hc : 1 <= c) (he : b <= e) :
    residualQuota b e c ((0,a)::p)=residualQuota b a c ((0,e)::p) /\
    residualQuota b a (e-(b-1)) ((0,c+(b-1))::p)=
      residualQuota b a c ((0,e)::p) := by
  have hda := reserveDonor (by omega) ha
  have hde := reserveDonor (by omega) he
  constructor
  · simp only [residualQuota,quota,List.map_cons,List.sum_cons]
    omega
  · have heq : e-(b-1)-1=e-b := by omega
    have hcq : (c+(b-1))/b=(c-1)/b+1 := by
      have H : c+(b-1)=b+(c-1) := by omega
      have J := reserveDonor (b:=b) (a:=c+(b-1)) (by omega) (by omega)
      have K : c+(b-1)-b=c-1 := by omega
      rw [K] at J
      exact J.symm
    simp only [residualQuota,quota,List.map_cons,List.sum_cons]
    rw [heq,hcq]
    omega

-- Generalized two-step repair: it works for every b>=3 and t>=k+1,
-- not merely the exceptional ternary visibility shape.
theorem relaySteps {b t a c e : Nat} {p : Profile} (hb : 3 <= b)
    (ha : a/b=2) (hc : (c-1)/b=1) (hcpos : 1 <= c)
    (he : e/b=1)
    (hQ : t-1 <= residualQuota b a c ((0,e)::p)) :
    allowed b t e c ((0,a)::p) /\
    allowed b t a (e-(b-1)) ((0,c+(b-1))::p) := by
  have ha2 : 2*b <= a := (Nat.le_div_iff_mul_le (by omega)).1 (by omega : 2<=a/b)
  have hc2 : b <= c-1 := by
    simpa using (Nat.le_div_iff_mul_le (by omega : 0<b)).1 (by omega : 1<=(c-1)/b)
  have he1 : b <= e := by
    simpa using (Nat.le_div_iff_mul_le (by omega : 0<b)).1 (by omega : 1<=e/b)
  have H := relayArithmetic (b:=b) (a:=a) (c:=c) (e:=e) (p:=p) hb (by omega) hcpos he1
  have hCQ : (c+(b-1))/b=2 := by
    have J := reserveDonor (b:=b) (a:=c+(b-1)) (by omega) (by omega)
    have K : c+(b-1)-b=c-1 := by omega
    rw [K,hc] at J
    omega
  constructor
  · exact ⟨he1,hcpos,Or.inr (by omega),by omega,
      Or.inr (Or.inr ⟨(0,a),by simp,by simp [ha]⟩)⟩
  · exact ⟨by omega,by omega,Or.inl (by omega),by omega,
      Or.inr (Or.inr ⟨(0,c+(b-1)),by simp,by simp [hCQ]⟩)⟩

-- Literal labelled-profile equality graph; Perm only changes storage order.
inductive Linked (b t : Nat) : Profile -> Profile -> Prop where
  | refl (p : Profile) : Linked b t p p
  | perm {p q : Profile} : p.Perm q -> Linked b t p q
  | step {i j a c : Nat} {p : Profile} : allowed b t a c p ->
      Linked b t ((i,a)::(j,c)::p) ((i,a-(b-1))::(j,c+(b-1))::p)
  | symm {p q : Profile} : Linked b t p q -> Linked b t q p
  | trans {p q r : Profile} : Linked b t p q -> Linked b t q r -> Linked b t p r

theorem Linked.sound {b t : Nat} {D : Type} (F : Profile -> D)
    (hPerm : forall p q, p.Perm q -> F p=F q)
    (hStep : forall i j a c p, allowed b t a c p ->
      F ((i,a)::(j,c)::p)=F ((i,a-(b-1))::(j,c+(b-1))::p))
    {p q : Profile} (h : Linked b t p q) : F p=F q := by
  induction h with
  | refl => rfl
  | perm h => exact hPerm _ _ h
  | step h => exact hStep _ _ _ _ _ h
  | symm h ih => exact ih.symm
  | trans h1 h2 ih1 ih2 => exact ih1.trans ih2

-- The legal move depends only on counts, not on letter identifiers.
theorem idIrrelevant {b t a c x i j : Nat} {p : Profile} :
    allowed b t a c ((i,x)::p) <-> allowed b t a c ((j,x)::p) := by
  simp [allowed,residualQuota,doubleStock,quota,List.mem_cons]

-- If the direct stock check fails, the rigid failure guarantees an
-- auxiliary count with quota one and makes both relay steps available.
theorem relayComplete {b t i j a c : Nat} {p : Profile} (hb : 3 <= b)
    (hk : 1 <= p.length) (ht : p.length+3 <= t)
    (ha : b <= a) (hc : 1 <= c) (hs : b < a \/ 1 < c)
    (hQ : t-1 <= residualQuota b a c p) :
    Linked b t ((i,a)::(j,c)::p) ((i,a-(b-1))::(j,c+(b-1))::p) := by
  by_cases h : doubleStock b a c p
  · exact Linked.step ⟨ha,hc,hs,hQ,h⟩
  · obtain ⟨_,_,hC,hA,_,hAll⟩ := rigidFailure (by omega) ha hc ht hQ h
    obtain ⟨x,r,hr⟩ := List.exists_cons_of_ne_nil (List.ne_nil_of_length_pos (by omega : 0 < p.length))
    rcases x with ⟨u,e⟩
    subst p
    have he : e/b=1 := hAll (u,e) (by simp)
    have hQ0 : t-1 <= residualQuota b a c ((0,e)::r) := hQ
    obtain ⟨h1,h2⟩ := relaySteps hb hA hC hc he hQ0
    have h1' : allowed b t e c ((i,a)::r) := idIrrelevant.mp h1
    have h2' : allowed b t a (e-(b-1)) ((j,c+(b-1))::r) := idIrrelevant.mp h2
    have P1 : Linked b t ((i,a)::(j,c)::(u,e)::r) ((u,e)::(j,c)::(i,a)::r) :=
      Linked.perm ((rotate3 _ _ _ _).trans (List.Perm.swap _ _ _))
    have P2 : Linked b t ((u,e)::(j,c)::(i,a)::r)
        ((u,e-(b-1))::(j,c+(b-1))::(i,a)::r) := Linked.step h1'
    have P3 : Linked b t ((u,e-(b-1))::(j,c+(b-1))::(i,a)::r)
        ((i,a)::(u,e-(b-1))::(j,c+(b-1))::r) := Linked.perm (rotate3 _ _ _ _).symm
    have P4 : Linked b t ((i,a)::(u,e-(b-1))::(j,c+(b-1))::r)
        ((i,a-(b-1))::(u,e)::(j,c+(b-1))::r) := by
      have he1 : b<=e := by simpa using (Nat.le_div_iff_mul_le (by omega : 0<b)).1 (by omega : 1<=e/b)
      have H : e-(b-1)+(b-1)=e := by omega
      have J := Linked.step (i:=i) (j:=u) (p:=(j,c+(b-1))::r) h2'
      simpa [H] using J
    have P5 : Linked b t ((i,a-(b-1))::(u,e)::(j,c+(b-1))::r)
        ((i,a-(b-1))::(j,c+(b-1))::(u,e)::r) := Linked.perm (List.Perm.cons _ (List.Perm.swap _ _ _))
    exact P1.trans (P2.trans (P3.trans (P4.trans P5)))

-- The failure case has no pre-existing singleton in the full profile;
-- after the first move only the auxiliary can possibly be a singleton.
theorem rigidNoSingleton {b t a c : Nat} {p : Profile} (hb : 3 <= b)
    (ha : b <= a) (hc : 1 <= c) (ht : p.length+3 <= t)
    (hQ : t-1 <= residualQuota b a c p)
    (hbad : Not (doubleStock b a c p)) :
    b <= a /\ b <= c /\ (forall e, e ∈ p -> b <= e.2) := by
  obtain ⟨_,_,hC,_,_,hAll⟩ := rigidFailure (by omega) ha hc ht hQ hbad
  have hc' : b <= c-1 := by
    simpa using (Nat.le_div_iff_mul_le (by omega : 0<b)).1 (by omega : 1<=(c-1)/b)
  refine ⟨ha,by omega,?_⟩
  intro e he
  have H := hAll e he
  simpa using (Nat.le_div_iff_mul_le (by omega : 0<b)).1 (by omega : 1<=e.2/b)

-- At the visibility boundary, if t<k+1 a common-free bypass is always
-- possible: m-1 common free vertices outnumber the 2(t-2) marked ones.
theorem bypassRoom {b k t : Nat} (hb : 3 <= b) (hk : 3 <= k)
    (ht : 2 <= t) (hsmall : t<=k) :
    2*(t-2) < (b-1)*(k-1)-1 := by
  have H := Nat.mul_le_mul_right (k-1) (show 2 <= b-1 by omega)
  omega

#print axioms reserveIdentity
#print axioms rigidFailure
#print axioms relayArithmetic
#print axioms relaySteps
#print axioms relayComplete
#print axioms rigidNoSingleton
#print axioms bypassRoom
#print axioms Linked.sound

end VisJ2Relay78
