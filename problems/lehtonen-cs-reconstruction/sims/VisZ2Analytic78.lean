import Std

namespace VisZ2Analytic78

-- Exact quotient and remainder after a transfer of b-1 copies.
theorem divModDecomp {b q r : Nat} (hb : 0 < b) (hr : r < b) :
    (b*q+r)/b = q /\ (b*q+r)%b = r := by
  constructor
  · rw [Nat.mul_add_div hb, Nat.div_eq_of_lt hr, Nat.add_zero]
  · rw [Nat.mul_add_mod, Nat.mod_eq_of_lt hr]

theorem donorFull {b a : Nat} (hb : 3 <= b)
    (hr : a % b = b-1) :
    (a-(b-1))/b = a/b /\ (a-(b-1))%b = 0 := by
  have h := Nat.div_add_mod a b
  have hsub : a-(b-1) = b*(a/b)+0 := by omega
  rw [hsub]
  exact divModDecomp (by omega) (by omega)

theorem donorOther {b a : Nat} (hb : 3 <= b) (ha : b+1 <= a)
    (hr : a % b < b-1) :
    (a-(b-1))/b = a/b-1 /\ (a-(b-1))%b = a%b+1 := by
  have hq : 1 <= a/b := (Nat.le_div_iff_mul_le (by omega)).2 (by simp; omega)
  have h := Nat.div_add_mod a b
  have hmul : b*(a/b) = b*(a/b-1)+b := by
    have H := congrArg (b*.) (show a/b=(a/b-1)+1 by omega)
    simpa [Nat.mul_add] using H
  have hsub : a-(b-1) = b*(a/b-1)+(a%b+1) := by omega
  rw [hsub]
  exact divModDecomp (by omega) (by omega)

theorem recvZero {b c : Nat} (hb : 3 <= b) (hr : c % b = 0) :
    (c+(b-1))/b = c/b /\ (c+(b-1))%b = b-1 := by
  have h := Nat.div_add_mod c b
  have H : c+(b-1) = b*(c/b)+(b-1) := by omega
  rw [H]
  exact divModDecomp (by omega) (by omega)

theorem recvPositive {b c : Nat} (hb : 3 <= b) (hr : 0 < c % b) :
    (c+(b-1))/b = c/b+1 /\ (c+(b-1))%b = c%b-1 := by
  have h := Nat.div_add_mod c b
  have hlt := Nat.mod_lt c (show 0 < b by omega)
  have H : c+(b-1) = b*(c/b+1)+(c%b-1) := by
    rw [Nat.mul_add, Nat.mul_one]
    omega
  rw [H]
  exact divModDecomp (by omega) (by omega)

-- Local grouped moves. The untouched coordinates contribute quota R.
def allowed (b t a c R : Nat) : Prop :=
  b+1 <= a /\ 2 <= c /\ t+(if a%b=0 then 1 else 0)+(if c%b<2 then 1 else 0) <= a/b+c/b+R

theorem reserveA {b a : Nat} (hb : 3 <= b) (ha : b+1 <= a) :
    (a-(b+1))/b+1+(if a%b=0 then 1 else 0) = a/b := by
  have h := Nat.div_add_mod a b
  have hq : 1 <= a/b := (Nat.le_div_iff_mul_le (by omega)).2 (by simp; omega)
  have hr := Nat.mod_lt a (show 0 < b by omega)
  by_cases haz : a%b=0
  · have hq2 : 2 <= a/b := by
      by_cases hn : 2 <= a/b
      · exact hn
      · have H : a/b=1 := by omega
        rw [H, haz, Nat.mul_one, Nat.add_zero] at h
        omega
    have H : b*(a/b) = b*(a/b-2)+b+b := by
      have X := congrArg (b*.) (show a/b=(a/b-2)+2 by omega)
      simpa [Nat.mul_add, Nat.mul_succ, Nat.add_assoc] using X
    have hA : a-(b+1)=b*(a/b-2)+(b-1) := by omega
    have qA := (divModDecomp (b:=b) (q:=a/b-2) (r:=b-1) (by omega) (by omega)).1
    rw [hA, qA]
    simp [haz]
    omega
  · have H : b*(a/b) = b*(a/b-1)+b := by
      have X := congrArg (b*.) (show a/b=(a/b-1)+1 by omega)
      simpa [Nat.mul_add] using X
    have hA : a-(b+1)=b*(a/b-1)+(a%b-1) := by omega
    have qA := (divModDecomp (b:=b) (q:=a/b-1) (r:=a%b-1) (by omega) (by omega)).1
    rw [hA, qA]
    simp [haz]
    omega

theorem reserveC {b c : Nat} (hb : 3 <= b) (hc : 2 <= c) :
    (c-2)/b+(if c%b<2 then 1 else 0) = c/b := by
  have h := Nat.div_add_mod c b
  have hr := Nat.mod_lt c (show 0 < b by omega)
  by_cases hcl : c%b<2
  · have hq : 1 <= c/b := by
      by_cases hn : 1 <= c/b
      · exact hn
      · have H : c/b=0 := by have := Nat.zero_le (c/b); omega
        rw [H, Nat.mul_zero, Nat.zero_add] at h
        omega
    have H : b*(c/b) = b*(c/b-1)+b := by
      have X := congrArg (b*.) (show c/b=(c/b-1)+1 by omega)
      simpa [Nat.mul_add] using X
    have hC : c-2=b*(c/b-1)+(b+c%b-2) := by omega
    have qC := (divModDecomp (b:=b) (q:=c/b-1) (r:=b+c%b-2) (by omega) (by omega)).1
    rw [hC, qC]
    simp [hcl]
    omega
  · have hC : c-2=b*(c/b)+(c%b-2) := by omega
    have qC := (divModDecomp (b:=b) (q:=c/b) (r:=c%b-2) (by omega) (by omega)).1
    rw [hC, qC]
    simp [hcl]

theorem reserveLoss {b a c : Nat} (hb : 3 <= b) (ha : b+1 <= a) (hc : 2 <= c) :
    (a-(b+1))/b+(c-2)/b+1+(if a%b=0 then 1 else 0)+(if c%b<2 then 1 else 0) = a/b+c/b := by
  have H := reserveA hb ha
  have J := reserveC hb hc
  omega



-- The grouped move is exactly the reserve condition, not a relaxation.
theorem reserveIff {b t a c R : Nat} (hb : 3 <= b) (ht : 1 <= t)
    (ha : b+1 <= a) (hc : 2 <= c) :
    allowed b t a c R <-> t-1 <= (a-(b+1))/b+(c-2)/b+R := by
  have h := reserveLoss hb ha hc
  unfold allowed
  omega

theorem highAllowed {b t a c R : Nat} (ha : b+1 <= a) (hc : 2 <= c)
    (hQ : t+2 <= a/b+c/b+R) : allowed b t a c R := by
  refine ⟨ha,hc,?_⟩
  split <;> split <;> omega

theorem oneAllowed {b t a c R : Nat} (ha : b+1 <= a) (hc : 2 <= c)
    (hQ : t+1 <= a/b+c/b+R) (hr : Not (a%b=0) \/ 2 <= c%b) :
    allowed b t a c R := by
  refine ⟨ha,hc,?_⟩
  rcases hr with h | h <;> split <;> split <;> omega

theorem lowAllowed {b t a c R : Nat} (ha : b+1 <= a) (hc : 2 <= c)
    (hQ : t <= a/b+c/b+R) (har : Not (a%b=0)) (hcr : 2 <= c%b) :
    allowed b t a c R := by
  refine ⟨ha,hc,?_⟩
  split <;> split <;> omega

theorem remLe {b a : Nat} : a%b <= a := Nat.mod_le _ _

-- A->E, E->C. Works at high quota, and at low quota if A has full remainder.
-- The intermediate quota is at least t+1. E is restored at the endpoint.
theorem viaReceiver {b t a c e R : Nat} (hb : 3 <= b)
    (ha : b+1 <= a) (hc : 2 <= c) (he : 2 <= e%b)
    (hQ : t+1 <= a/b+c/b+e/b+R \/
          (t <= a/b+c/b+e/b+R /\ a%b=b-1)) :
    allowed b t a e (c/b+R) /\
    allowed b t (e+(b-1)) c ((a-(b-1))/b+R) := by
  have he2 : 2 <= e := Nat.le_trans he (Nat.mod_le _ _)
  have hepos : 0 < e%b := by omega
  obtain ⟨heq,her⟩ := recvPositive hb hepos
  have hrem := Nat.mod_lt a (show 0 < b by omega)
  have hd : a%b=b-1 \/ a%b<b-1 := by omega
  have hfirst : allowed b t a e (c/b+R) := by
    rcases hQ with h | ⟨h,har⟩
    · exact oneAllowed ha he2 (by omega) (Or.inr he)
    · exact lowAllowed ha he2 (by omega) (by omega) he
  refine ⟨hfirst,?_⟩
  apply oneAllowed (by omega) hc _ (Or.inl (by omega))
  rcases hd with hd | hd
  · have H := (donorFull hb hd).1
    rcases hQ with h | ⟨h,_⟩ <;> omega
  · have H := (donorOther hb ha hd).1
    have Hpos : 1 <= a/b := (Nat.le_div_iff_mul_le (by omega)).2 (by simp; omega)
    rcases hQ with h | ⟨h,h'⟩ <;> omega

-- E->C, A->E. Unlike the preceding detour, E may have remainder one.
-- This is the new analytic repair of the exceptional high-high edges.
theorem viaDonor {b t a c e R : Nat} (hb : 3 <= b)
    (ha : b+1 <= a) (hc : 2 <= c) (he : b+1 <= e)
    (her : 0 < e%b) (her' : e%b < b-1) (hcr : 0 < c%b)
    (hQ : t+1 <= a/b+c/b+e/b+R) :
    allowed b t e c (a/b+R) /\
    allowed b t a (e-(b-1)) ((c+(b-1))/b+R) := by
  have H := donorOther hb he her'
  have J := recvPositive hb hcr
  have hpos : 1 <= e/b := (Nat.le_div_iff_mul_le (by omega)).2 (by simp; omega)
  constructor
  · exact oneAllowed he hc (by omega) (Or.inl (by omega))
  · exact oneAllowed ha (by omega) (by omega) (Or.inr (by omega))

#print axioms reserveIff
#print axioms viaReceiver
#print axioms viaDonor



-- A profile stores (letter identifier, count) pairs. Perm only changes
-- the storage order: it does not rename letters or their singleton order.
abbrev Entry := Nat × Nat
abbrev Profile := List Entry

def mass (p : Profile) : Nat := (p.map Prod.snd).sum
def quota (b : Nat) (p : Profile) : Nat := (p.map (fun x => x.2/b)).sum
def deficit (b : Nat) (p : Profile) : Nat := (p.map (fun x => (b-1)-x.2%b)).sum
def bad (b : Nat) (p : Profile) : Nat := (p.map (fun x => if x.2=b then 1 else 0)).sum

theorem sumMapPerm {p q : List α} (h : p.Perm q) (f : α -> Nat) :
    (p.map f).sum = (q.map f).sum := by
  induction h with
  | nil => rfl
  | cons x h ih => simp [ih]
  | swap x y l => simp [Nat.add_left_comm]
  | trans h1 h2 ih1 ih2 => exact ih1.trans ih2

theorem sumUpper {p : List α} {f : α -> Nat} {U : Nat}
    (h : forall x, x ∈ p -> f x <= U) : (p.map f).sum <= U*p.length := by
  induction p with
  | nil => simp
  | cons a p ih =>
    have ha := h a (by simp)
    have hp := ih (fun x hx => h x (by simp [hx]))
    simp only [List.map_cons,List.sum_cons,List.length_cons,Nat.mul_succ]
    omega

theorem sumLower {p : List α} {f : α -> Nat} {L : Nat}
    (h : forall x, x ∈ p -> L <= f x) : L*p.length <= (p.map f).sum := by
  induction p with
  | nil => simp
  | cons a p ih =>
    have ha := h a (by simp)
    have hp := ih (fun x hx => h x (by simp [hx]))
    simp only [List.map_cons,List.sum_cons,List.length_cons,Nat.mul_succ]
    omega

theorem memberLeSum {p : List α} {f : α -> Nat} {x : α} (hx : x ∈ p) :
    f x <= (p.map f).sum := by
  induction p with
  | nil => simp at hx
  | cons y p ih =>
    simp only [List.mem_cons] at hx
    simp only [List.map_cons,List.sum_cons]
    rcases hx with rfl | hx
    · omega
    · have h := ih hx; omega

theorem massDeficit {b : Nat} (hb : 3 <= b) (p : Profile) :
    mass p + deficit b p = b * quota b p + (b-1)*p.length := by
  induction p with
  | nil => simp [mass,deficit,quota]
  | cons x p ih =>
    have hx := Nat.div_add_mod x.2 b
    have hr := Nat.mod_lt x.2 (show 0<b by omega)
    simp only [mass,quota,deficit,List.map_cons,List.sum_cons,List.length_cons] at *
    rw [Nat.mul_add,Nat.mul_succ]
    omega

theorem lengthMulSplit {b k : Nat} (hk : 1 <= k) :
    (b-1)*k = (b-1)*(k-1)+(b-1) := by
  have H := congrArg ((b-1)*.) (show k=(k-1)+1 by omega)
  simpa [Nat.mul_add] using H

theorem visibility {b t : Nat} {p : Profile} (hb : 3 <= b) (hk : 1 <= p.length)
    (hn : mass p = b*t+(b-1)*(p.length-1)) : t <= quota b p := by
  have H := massDeficit hb p
  have J := lengthMulSplit (b:=b) hk
  by_cases h : t <= quota b p
  · exact h
  · have K := Nat.mul_le_mul_left b (show quota b p+1 <= t by omega)
    rw [Nat.mul_add,Nat.mul_one] at K
    omega

theorem lowDeficit {b t : Nat} {p : Profile} (hb : 3 <= b) (hk : 1 <= p.length)
    (hn : mass p = b*t+(b-1)*(p.length-1)) (hQ : quota b p=t) :
    deficit b p=b-1 := by
  have H := massDeficit hb p
  have J := lengthMulSplit (b:=b) hk
  rw [hQ] at H
  omega

theorem highDeficit {b t : Nat} {p : Profile} (hb : 3 <= b) (hk : 1 <= p.length)
    (hn : mass p = b*t+(b-1)*(p.length-1)) (hQ : quota b p=t+1) :
    deficit b p=2*(b-1)+1 := by
  have H := massDeficit hb p
  have J := lengthMulSplit (b:=b) hk
  rw [hQ,Nat.mul_add,Nat.mul_one] at H
  omega

-- The exact equality graph on labelled profiles, with storage permutation.
inductive Linked (b t : Nat) : Profile -> Profile -> Prop where
  | refl (p : Profile) : Linked b t p p
  | perm {p q : Profile} : p.Perm q -> Linked b t p q
  | step {i j a c : Nat} {p : Profile} : allowed b t a c (quota b p) ->
      Linked b t ((i,a)::(j,c)::p) ((i,a-(b-1))::(j,c+(b-1))::p)
  | symm {p q : Profile} : Linked b t p q -> Linked b t q p
  | trans {p q r : Profile} : Linked b t p q -> Linked b t q r -> Linked b t p r

theorem Linked.massLength {b t : Nat} {p q : Profile} (h : Linked b t p q) :
    mass p=mass q /\ p.length=q.length := by
  induction h with
  | refl => exact ⟨rfl,rfl⟩
  | perm h => exact ⟨sumMapPerm h Prod.snd,h.length_eq⟩
  | step h =>
    rename_i i j a c p
    have ha := h.1
    have hs : a-(b-1)+(b-1)=a := Nat.sub_add_cancel (by omega)
    simp only [mass,List.map_cons,List.sum_cons,List.length_cons]
    exact And.intro (by omega) trivial
  | symm h ih => exact ⟨ih.1.symm,ih.2.symm⟩
  | trans h1 h2 ih1 ih2 => exact ⟨ih1.1.trans ih2.1,ih1.2.trans ih2.2⟩

theorem Linked.sound {b t : Nat} {D : Type} (F : Profile -> D)
    (hPerm : forall p q, p.Perm q -> F p=F q)
    (hStep : forall i j a c p, allowed b t a c (quota b p) ->
      F ((i,a)::(j,c)::p)=F ((i,a-(b-1))::(j,c+(b-1))::p))
    {p q : Profile} (h : Linked b t p q) : F p=F q := by
  induction h with
  | refl => rfl
  | perm h => exact hPerm _ _ h
  | step h => exact hStep _ _ _ _ _ h
  | symm h ih => exact ih.symm
  | trans h1 h2 ih1 ih2 => exact ih1.trans ih2

theorem rotate3 (x y z : Entry) (p : Profile) :
    (x::y::z::p).Perm (y::z::x::p) :=
  (List.Perm.swap y x (z::p)).trans (List.Perm.cons y (List.Perm.swap z x p))

theorem viaReceiverLink {b t i j h a c e : Nat} {p : Profile} (hb : 3 <= b)
    (ha : b+1 <= a) (hc : 2 <= c) (he : 2 <= e%b)
    (hQ : t+1 <= a/b+c/b+e/b+quota b p \/
          (t <= a/b+c/b+e/b+quota b p /\ a%b=b-1)) :
    Linked b t ((i,a)::(j,c)::(h,e)::p) ((i,a-(b-1))::(j,c+(b-1))::(h,e)::p) := by
  obtain ⟨H,J⟩ := viaReceiver hb ha hc he hQ
  have h1 : Linked b t ((i,a)::(j,c)::(h,e)::p) ((i,a)::(h,e)::(j,c)::p) :=
    Linked.perm (List.Perm.cons _ (List.Perm.swap _ _ _))
  have h2 : Linked b t ((i,a)::(h,e)::(j,c)::p) ((i,a-(b-1))::(h,e+(b-1))::(j,c)::p) :=
    Linked.step H
  have h3 : Linked b t ((i,a-(b-1))::(h,e+(b-1))::(j,c)::p) ((h,e+(b-1))::(j,c)::(i,a-(b-1))::p) :=
    Linked.perm (rotate3 _ _ _ _)
  have h4 : Linked b t ((h,e+(b-1))::(j,c)::(i,a-(b-1))::p) ((h,e)::(j,c+(b-1))::(i,a-(b-1))::p) := by
    have H := Linked.step (i:=h) (j:=j) (p:=(i,a-(b-1))::p) J
    simpa using H
  have h5 : Linked b t ((h,e)::(j,c+(b-1))::(i,a-(b-1))::p) ((i,a-(b-1))::(j,c+(b-1))::(h,e)::p) :=
    Linked.perm ((rotate3 _ _ _ _).trans (List.Perm.swap _ _ _))
  exact h1.trans (h2.trans (h3.trans (h4.trans h5)))

theorem viaDonorLink {b t i j h a c e : Nat} {p : Profile} (hb : 3 <= b)
    (ha : b+1 <= a) (hc : 2 <= c) (he : b+1 <= e)
    (her : 0 < e%b) (her' : e%b < b-1) (hcr : 0 < c%b)
    (hQ : t+1 <= a/b+c/b+e/b+quota b p) :
    Linked b t ((i,a)::(j,c)::(h,e)::p) ((i,a-(b-1))::(j,c+(b-1))::(h,e)::p) := by
  obtain ⟨H,J⟩ := viaDonor hb ha hc he her her' hcr hQ
  have h1 : Linked b t ((i,a)::(j,c)::(h,e)::p) ((h,e)::(j,c)::(i,a)::p) :=
    Linked.perm ((rotate3 _ _ _ _).trans (List.Perm.swap _ _ _))
  have h2 : Linked b t ((h,e)::(j,c)::(i,a)::p) ((h,e-(b-1))::(j,c+(b-1))::(i,a)::p) :=
    Linked.step H
  have h3 : Linked b t ((h,e-(b-1))::(j,c+(b-1))::(i,a)::p) ((i,a)::(h,e-(b-1))::(j,c+(b-1))::p) :=
    Linked.perm (rotate3 _ _ _ _).symm
  have h4 : Linked b t ((i,a)::(h,e-(b-1))::(j,c+(b-1))::p) ((i,a-(b-1))::(h,e)::(j,c+(b-1))::p) := by
    have H := Linked.step (i:=i) (j:=h) (p:=(j,c+(b-1))::p) J
    have He : e-(b-1)+(b-1)=e := by omega
    simpa [He] using H
  have h5 : Linked b t ((i,a-(b-1))::(h,e)::(j,c+(b-1))::p) ((i,a-(b-1))::(j,c+(b-1))::(h,e)::p) :=
    Linked.perm (List.Perm.cons _ (List.Perm.swap _ _ _))
  exact h1.trans (h2.trans (h3.trans (h4.trans h5)))



-- Apply a three-letter detour using an auxiliary letter anywhere in the tail.
theorem viaReceiverTail {b t i j a c : Nat} {p : Profile} {e : Entry} (hb : 3 <= b)
    (ha : b+1 <= a) (hc : 2 <= c) (hem : e ∈ p) (her : 2 <= e.2%b)
    (hQ : t+1 <= a/b+c/b+quota b p \/
          (t <= a/b+c/b+quota b p /\ a%b=b-1)) :
    Linked b t ((i,a)::(j,c)::p) ((i,a-(b-1))::(j,c+(b-1))::p) := by
  obtain ⟨h,e⟩ := e
  let r := p.erase (h,e)
  have P : p.Perm ((h,e)::r) := List.perm_cons_erase hem
  have H := sumMapPerm P (fun x => x.2/b)
  change quota b p = e/b+quota b r at H
  have J := viaReceiverLink (t:=t) (i:=i) (j:=j) (h:=h) (e:=e) (p:=r) hb ha hc her (by rw [H] at hQ; omega)
  exact (Linked.perm (List.Perm.cons _ (List.Perm.cons _ P))).trans
    (J.trans (Linked.perm (List.Perm.cons _ (List.Perm.cons _ P.symm))))

theorem viaDonorTail {b t i j a c : Nat} {p : Profile} {e : Entry} (hb : 3 <= b)
    (ha : b+1 <= a) (hc : 2 <= c) (hem : e ∈ p) (he : b+1 <= e.2)
    (her : 0 < e.2%b) (her' : e.2%b < b-1) (hcr : 0 < c%b)
    (hQ : t+1 <= a/b+c/b+quota b p) :
    Linked b t ((i,a)::(j,c)::p) ((i,a-(b-1))::(j,c+(b-1))::p) := by
  obtain ⟨h,e⟩ := e
  let r := p.erase (h,e)
  have P : p.Perm ((h,e)::r) := List.perm_cons_erase hem
  have H := sumMapPerm P (fun x => x.2/b)
  change quota b p = e/b+quota b r at H
  have J := viaDonorLink (t:=t) (i:=i) (j:=j) (h:=h) (e:=e) (p:=r) hb ha hc he her her' hcr (by rw [H] at hQ; omega)
  exact (Linked.perm (List.Perm.cons _ (List.Perm.cons _ P))).trans
    (J.trans (Linked.perm (List.Perm.cons _ (List.Perm.cons _ P.symm))))

-- A tail with deficit one contains remainder >=2 under the nonternary
-- parameter hypotheses. A tail with deficit two contains a positive remainder.
theorem auxDefOne {b : Nat} {p : Profile} (hb : 3 <= b) (hp : 1 <= p.length)
    (hlarge : 4 <= b \/ 2 <= p.length) (hD : deficit b p=1) :
    exists e, e ∈ p /\ 2 <= e.2%b := by
  rcases hlarge with hb4 | hp2
  · obtain ⟨e,r,he⟩ := List.exists_cons_of_ne_nil (List.ne_nil_of_length_pos (by omega : 0 < p.length))
    have hem : e ∈ p := by simp [he]
    have H := memberLeSum (f:=fun x : Entry => (b-1)-x.2%b) hem
    change (b-1)-e.2%b <= deficit b p at H
    exact ⟨e,hem,by omega⟩
  · by_cases h : exists e, e ∈ p /\ 2 <= e.2%b
    · exact h
    · have hL : forall e, e ∈ p -> 1 <= (b-1)-e.2%b := by
        intro e hem
        by_cases hr : 2 <= e.2%b
        · exact False.elim (h ⟨e,hem,hr⟩)
        · omega
      have H := sumLower hL
      change 1*p.length <= deficit b p at H
      omega

theorem auxDefTwo {b : Nat} {p : Profile} (hb : 3 <= b) (hp : 1 <= p.length)
    (hlarge : 4 <= b \/ 2 <= p.length) (hD : deficit b p=2) :
    exists e, e ∈ p /\ 0 < e.2%b := by
  by_cases h : exists e, e ∈ p /\ 0 < e.2%b
  · exact h
  · have hL : forall e, e ∈ p -> b-1 <= (b-1)-e.2%b := by
      intro e hem
      by_cases hr : 0 < e.2%b
      · exact False.elim (h ⟨e,hem,hr⟩)
      · omega
    have H := sumLower hL
    change (b-1)*p.length <= deficit b p at H
    rcases hlarge with hb4 | hp2
    · have J := Nat.mul_le_mul_left (b-1) hp
      simp at J
      omega
    · have J := Nat.mul_le_mul (show 2 <= b-1 by omega) hp2
      omega

theorem auxDefZero {b : Nat} {p : Profile} (hb : 3 <= b) (hp : 1 <= p.length)
    (hD : deficit b p=0) : exists e, e ∈ p /\ 2 <= e.2%b := by
  obtain ⟨e,r,he⟩ := List.exists_cons_of_ne_nil (List.ne_nil_of_length_pos (by omega : 0 < p.length))
  have hem : e ∈ p := by simp [he]
  have H := memberLeSum (f:=fun x : Entry => (b-1)-x.2%b) hem
  change (b-1)-e.2%b <= deficit b p at H
  exact ⟨e,hem,by omega⟩

-- A count >2b-1 can always donate to a count b, via at most two grouped
-- transfers, under exact visibility (apart from the ternary 3-letter case).
theorem safePair {b t i j a : Nat} {p : Profile} (hb : 3 <= b)
    (ha : 2*b-1 < a) (hp : 1 <= p.length) (hlarge : 4 <= b \/ 2 <= p.length)
    (hn : mass ((i,a)::(j,b)::p) = b*t+(b-1)*(((i,a)::(j,b)::p).length-1)) :
    Linked b t ((i,a)::(j,b)::p) ((i,a-(b-1))::(j,b+(b-1))::p) := by
  have ha' : b+1 <= a := by omega
  have hk : 1 <= ((i,a)::(j,b)::p).length := by simp
  have hQ := visibility hb hk hn
  change t <= a/b+(b/b+quota b p) at hQ
  have hbq : b/b=1 := Nat.div_self (by omega)
  rw [hbq] at hQ
  by_cases hhigh : t+2 <= a/b+1+quota b p
  · apply Linked.step
    exact highAllowed ha' (by omega) (by rw [hbq]; omega)
  by_cases hone : a/b+1+quota b p=t+1
  · by_cases har : a%b=0
    · have hD := highDeficit hb hk hn (by change a/b+(b/b+quota b p)=t+1; rw [hbq]; omega)
      change (b-1)-a%b+((b-1)-b%b+deficit b p)=2*(b-1)+1 at hD
      rw [har,Nat.mod_self] at hD
      have hD' : deficit b p=1 := by omega
      obtain ⟨e,hem,her⟩ := auxDefOne hb hp hlarge hD'
      exact viaReceiverTail hb ha' (by omega) hem her (Or.inl (by rw [hbq]; omega))
    · apply Linked.step
      exact oneAllowed ha' (by omega) (by rw [hbq]; omega) (Or.inl har)
  · have hlow : a/b+1+quota b p=t := by omega
    have hD := lowDeficit hb hk hn (by change a/b+(b/b+quota b p)=t; rw [hbq]; omega)
    change (b-1)-a%b+((b-1)-b%b+deficit b p)=b-1 at hD
    rw [Nat.mod_self] at hD
    have har : a%b=b-1 := by
      have hr := Nat.mod_lt a (show 0<b by omega)
      omega
    have hD' : deficit b p=0 := by omega
    obtain ⟨e,hem,her⟩ := auxDefZero hb hp hD'
    exact viaReceiverTail hb ha' (by omega) hem her (Or.inr ⟨by rw [hbq]; omega,har⟩)

-- Every high-high transfer between repeated-letter profiles is linked.
-- This includes the two formerly exceptional parameter pairs.
theorem highPair {b t i j a c : Nat} {p : Profile} (hb : 3 <= b)
    (ha : b+1 <= a) (hc : 2 <= c) (hp : 1 <= p.length)
    (hlarge : 4 <= b \/ 2 <= p.length)
    (hno : forall e, e ∈ p -> Not (e.2=1))
    (hn : mass ((i,a)::(j,c)::p) = b*t+(b-1)*(((i,a)::(j,c)::p).length-1))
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
    have hD := highDeficit hb hk hn (by change a/b+(c/b+quota b p)=t+1; omega)
    change (b-1)-a%b+((b-1)-c%b+deficit b p)=2*(b-1)+1 at hD
    rw [har,hcr'] at hD
    have hD' : deficit b p=2 := by omega
    obtain ⟨e,hem,her⟩ := auxDefTwo hb hp hlarge hD'
    by_cases h2 : 2<=e.2%b
    · exact viaReceiverTail hb ha hc hem h2 (Or.inl hQ)
    · have he1 : e.2%b=1 := by omega
      have heq : 1 <= e.2/b := by
        have H := Nat.div_add_mod e.2 b
        have H' := hno e hem
        by_cases h : 1 <= e.2/b
        · exact h
        · have hz : e.2/b=0 := by have := Nat.zero_le (e.2/b); omega
          rw [hz,Nat.mul_zero,Nat.zero_add,he1] at H
          exact False.elim (H' H.symm)
      have he : b+1 <= e.2 := by
        have H := Nat.div_add_mod e.2 b
        have J := Nat.mul_le_mul_left b heq
        simp at J
        omega
      exact viaDonorTail hb ha hc hem he her (by omega) (by omega) hQ



theorem bigInTail {b j : Nat} {p : Profile} (hb : 3 <= b)
    (hs : (2*b-1)*((j,b)::p).length <= mass ((j,b)::p)) :
    exists e, e ∈ p /\ 2*b-1 < e.2 := by
  by_cases h : exists e, e ∈ p /\ 2*b-1 < e.2
  · exact h
  · have hU : forall e, e ∈ p -> e.2 <= 2*b-1 := by
      intro e hem
      by_cases he : e.2 <= 2*b-1
      · exact he
      · exact False.elim (h ⟨e,hem,by omega⟩)
    have H := sumUpper hU
    change mass p <= (2*b-1)*p.length at H
    change (2*b-1)*(p.length+1) <= b+mass p at hs
    rw [Nat.mul_add,Nat.mul_one] at hs
    omega

theorem badExists {b : Nat} {p : Profile} (h : 0 < bad b p) :
    exists e, e ∈ p /\ e.2=b := by
  induction p with
  | nil => simp [bad] at h
  | cons e p ih =>
    by_cases he : e.2=b
    · exact ⟨e,by simp,he⟩
    · have h' : 0 < bad b p := by simpa [bad,he] using h
      obtain ⟨f,hf,hfb⟩ := ih h'
      exact ⟨f,by simp [hf],hfb⟩

theorem noBad {b : Nat} {p : Profile} (h : bad b p=0) :
    forall e, e ∈ p -> Not (e.2=b) := by
  intro e hem he
  have H := memberLeSum (f:=fun x : Entry => if x.2=b then 1 else 0) hem
  change (if e.2=b then 1 else 0) <= bad b p at H
  simp [he,h] at H

-- Monotone repair: one fewer coordinate equals b after at most two
-- grouped moves. This requires only the exact visibility and stock bounds.
theorem repairOne {b t : Nat} {p : Profile} (hb : 3 <= b) (hk : 3 <= p.length)
    (hlarge : 4 <= b \/ 4 <= p.length)
    (hn : mass p=b*t+(b-1)*(p.length-1))
    (hs : (2*b-1)*p.length <= mass p) (hbad : 0 < bad b p) :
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
  have hs' : (2*b-1)*((j,b)::r).length <= mass ((j,b)::r) := by rw [←hm,←hl]; exact hs
  obtain ⟨e,hea,hebig⟩ := bigInTail hb hs'
  obtain ⟨i,a⟩ := e
  let w := r.erase (i,a)
  have P' : r.Perm ((i,a)::w) := List.perm_cons_erase hea
  have P'' : p.Perm ((i,a)::(j,b)::w) :=
    P.trans ((List.Perm.cons _ P').trans (List.Perm.swap _ _ _))
  have hm' := sumMapPerm P'' Prod.snd
  change mass p=mass ((i,a)::(j,b)::w) at hm'
  have hl' := P''.length_eq
  have hn' : mass ((i,a)::(j,b)::w)=b*t+(b-1)*(((i,a)::(j,b)::w).length-1) := by
    rw [←hm',←hl']; exact hn
  have hp : 1 <= w.length := by simp at hl'; omega
  have hlarge' : 4 <= b \/ 2 <= w.length := by simp at hl'; omega
  have H := safePair hb hebig hp hlarge' hn'
  refine ⟨_,(Linked.perm P'').trans H,?_⟩
  have hB := sumMapPerm P'' (fun x => if x.2=b then 1 else 0)
  change bad b p=bad b ((i,a)::(j,b)::w) at hB
  have ha : Not (a=b) := by change 2*b-1<a at hebig; omega
  have ha' : Not (a-(b-1)=b) := by change 2*b-1<a at hebig; omega
  have hd : Not (b-1=0) := by omega
  simp [bad,ha,ha',hd] at hB |-
  omega

theorem safeReachableBound (B : Nat) (p : Profile) {b t : Nat}
    (hb : 3 <= b) (hk : 3 <= p.length) (hlarge : 4 <= b \/ 4 <= p.length)
    (hn : mass p=b*t+(b-1)*(p.length-1)) (hs : (2*b-1)*p.length <= mass p)
    (hB : bad b p <= B) : exists q, Linked b t p q /\ bad b q=0 := by
  induction B generalizing p with
  | zero => exact ⟨p,Linked.refl p,by omega⟩
  | succ B ih =>
    by_cases h : bad b p=0
    · exact ⟨p,Linked.refl p,h⟩
    · obtain ⟨q,H,hq⟩ := repairOne hb hk hlarge hn hs (by omega)
      have inv := H.massLength
      have hk' : 3 <= q.length := by omega
      have hl' : 4 <= b \/ 4 <= q.length := by omega
      have hn' : mass q=b*t+(b-1)*(q.length-1) := by rw [←inv.1,←inv.2]; exact hn
      have hs' : (2*b-1)*q.length <= mass q := by rw [←inv.1,←inv.2]; exact hs
      obtain ⟨r,J,hr⟩ := ih q hk' hl' hn' hs' (by omega)
      exact ⟨r,H.trans J,hr⟩

theorem safeReachable {b t : Nat} {p : Profile} (hb : 3 <= b) (hk : 3 <= p.length)
    (hlarge : 4 <= b \/ 4 <= p.length)
    (hn : mass p=b*t+(b-1)*(p.length-1)) (hs : (2*b-1)*p.length <= mass p) :
    exists q, Linked b t p q /\ forall e, e ∈ q -> Not (e.2=b) := by
  obtain ⟨q,H,hq⟩ := safeReachableBound (bad b p) p hb hk hlarge hn hs (by omega)
  exact ⟨q,H,noBad hq⟩

theorem z2Stock {b k t : Nat} (hb : 3 <= b) (hk : 3 <= k)
    (hlarge : 4 <= b \/ 4 <= k) (ht : t+1=(b-1)*(k-1)) :
    (2*b-1)*k <= b*t+(b-1)*(k-1) := by
  by_cases hb3 : b=3
  · subst b; omega
  by_cases hb4 : b=4
  · subst b; omega
  have hb5 : 5 <= b := by omega
  have H := Nat.mul_le_mul_right (k-1) (show 4<=b-1 by omega)
  have Ht : 2*k <= t := by omega
  calc
    (2*b-1)*k <= (2*b)*k := Nat.mul_le_mul_right k (by omega)
    _ = b*(2*k) := by rw [Nat.mul_comm 2 b,Nat.mul_assoc]
    _ <= b*t := Nat.mul_le_mul_left b Ht
    _ <= b*t+(b-1)*(k-1) := Nat.le_add_right _ _

theorem z2SafeReachable {b t : Nat} {p : Profile} (hb : 3 <= b) (hk : 3 <= p.length)
    (hlarge : 4 <= b \/ 4 <= p.length)
    (ht : t+1=(b-1)*(p.length-1))
    (hn : mass p=b*t+(b-1)*(p.length-1)) :
    exists q, Linked b t p q /\ forall e, e ∈ q -> Not (e.2=b) :=
  safeReachable hb hk hlarge hn (by rw [hn]; exact z2Stock hb hk hlarge ht)

#print axioms massDeficit
#print axioms visibility
#print axioms Linked.massLength
#print axioms Linked.sound
#print axioms safePair
#print axioms highPair
#print axioms repairOne
#print axioms safeReachable
#print axioms z2SafeReachable



-- The semantic stratum retains letter IDs, absence, singleton status and
-- positive residue. Storage permutation never permutes letter identities.
def code (b a : Nat) : Nat :=
  if a=0 then 0 else if a=1 then 1 else (a-1)%(b-1)+2

def signature (b : Nat) (p : Profile) : List Entry :=
  p.map (fun e => (e.1,code b e.2))

theorem codeDonor {b a : Nat} (hb : 3 <= b) (ha : b+1 <= a) :
    code b (a-(b-1))=code b a := by
  have hA : a-1=(a-(b-1)-1)+(b-1) := by omega
  have H : (a-1)%(b-1)=(a-(b-1)-1)%(b-1) := by rw [hA,Nat.add_mod_right]
  simp [code,show Not (a=0) by omega,show Not (a=1) by omega,
    show Not (a-(b-1)=0) by omega,show Not (a-(b-1)=1) by omega,H]

theorem codeRecipient {b c : Nat} (hb : 3 <= b) (hc : 2 <= c) :
    code b (c+(b-1))=code b c := by
  have hC : c+(b-1)-1=(c-1)+(b-1) := by omega
  have H : (c+(b-1)-1)%(b-1)=(c-1)%(b-1) := by rw [hC,Nat.add_mod_right]
  simp [code,show Not (c=0) by omega,show Not (c=1) by omega,
    show Not (c+(b-1)=1) by omega,H]

theorem Linked.signaturePreserved {b t : Nat} {p q : Profile} (hb : 3 <= b)
    (h : Linked b t p q) : (signature b p).Perm (signature b q) := by
  induction h with
  | refl => exact List.Perm.refl _
  | perm h => exact h.map _
  | step h =>
    have ha := codeDonor hb h.1
    have hc := codeRecipient hb h.2.1
    simp [signature,ha,hc]
  | symm h ih => exact ih.symm
  | trans h1 h2 ih1 ih2 => exact ih1.trans ih2

#print axioms Linked.signaturePreserved

end VisZ2Analytic78
