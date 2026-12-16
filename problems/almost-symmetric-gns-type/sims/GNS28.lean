import Std

/-! Independent verification of the normalized one-missing-unit planar
case of Bhardwaj--Cisto Conjecture 3.5.  All statements are uniform in the
axial numerical semigroup and the generator parameters.  The three-generator
axial pseudo-Frobenius bound is an explicit hypothesis, not a local axiom. -/
namespace GNS28

abbrev NS := Nat -> Prop

def pfNat (T : NS) (p : Nat) : Prop :=
  Not (T p) ∧ forall s, 0 < s -> T s -> T (p+s)

def atMostTwo (P : Nat -> Prop) : Prop :=
  forall p q r, P p -> P q -> P r -> p=q ∨ p=r ∨ q=r

def axialDouble (T : NS) (F n : Nat) : Prop :=
  n <= F ∧ Not (T n) ∧ Not (T (F-n))

structure Axis where
  T : NS
  F : Nat
  m : Nat
  zero : T 0
  add : forall a b, T a -> T b -> T (a+b)
  gapF : Not (T F)
  beyond : forall n, F < n -> T n
  mPos : 0 < m
  memM : T m
  least : forall n, 0 < n -> T n -> m <= n

theorem Axis.gapBound (A : Axis) {n : Nat} (h : Not (A.T n)) : n <= A.F := by
  apply Classical.byContradiction
  intro hn
  exact h (A.beyond n (by omega))

theorem Axis.smallGap (A : Axis) {n : Nat} (h0 : 0 < n) (hm : n < A.m) : Not (A.T n) := by
  intro ht
  have := A.least n h0 ht
  omega

theorem Axis.multMem (A : Axis) (k : Nat) : A.T (k*A.m) := by
  induction k with
  | zero => simpa using A.zero
  | succ k ih =>
    rw [Nat.succ_mul]
    exact A.add _ _ ih A.memM

theorem Axis.pfF (A : Axis) : pfNat A.T A.F := by
  refine ⟨A.gapF, ?_⟩
  intro s hs _
  exact A.beyond _ (by omega)

theorem Axis.nearPF (A : Axis) {n : Nat} (h : Not (A.T n))
    (dist : A.F < n+A.m) : pfNat A.T n := by
  refine ⟨h, ?_⟩
  intro s hs ht
  have := A.least s hs ht
  exact A.beyond _ (by omega)

theorem Axis.dominates (A : Axis) : forall n, Not (A.T n) ->
    exists p, pfNat A.T p ∧ n <= p ∧ A.T (p-n) := by
  have aux : forall k n, n+k=A.F -> Not (A.T n) ->
      exists p, pfNat A.T p ∧ n <= p ∧ A.T (p-n) := by
    intro k
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro n hsum hn
      by_cases hp : pfNat A.T n
      · exact ⟨n,hp,Nat.le_refl _,by simpa using A.zero⟩
      · have hs : exists s, 0<s ∧ A.T s ∧ Not (A.T (n+s)) := by
          apply Classical.byContradiction
          intro h
          apply hp
          refine ⟨hn, ?_⟩
          intro s hs ht
          apply Classical.byContradiction
          intro hh
          exact h ⟨s,hs,ht,hh⟩
        obtain ⟨s,hs,ht,hg⟩ := hs
        have hbound := A.gapBound hg
        obtain ⟨p,hp,hpn,hmem⟩ := ih (k-s) (by omega) (n+s) (by omega) hg
        refine ⟨p,hp,by omega,?_⟩
        rw [show p-n=(p-(n+s))+s by omega]
        exact A.add _ _ hmem ht
  intro n hn
  exact aux (A.F-n) n (by have := A.gapBound hn; omega) hn

-- A threshold profile encodes exactly the membership S(n,y) iff L(n)<=y.
structure Profile where
  A : Axis
  L : Nat -> Nat
  zero : L 0=0
  subadd : forall n m, L (n+m)<=L n+L m
  axial : forall n, L n=0 ↔ A.T n
  K : Nat
  top : K=L A.F
  cap : forall n, L n<=K

def Profile.pf (P : Profile) (n y : Nat) : Prop :=
  y < P.L n ∧ forall a z, (0<a ∨ 0<z) -> P.L a<=z -> P.L (n+a)<=y+z

def Profile.paired (P : Profile) (n y : Nat) : Prop :=
  n<=P.A.F ∧ y<P.K ∧ y<P.L n ∧ P.K-1-y<P.L (P.A.F-n)

def Profile.almostSym (P : Profile) : Prop :=
  forall n y, P.pf n y -> (n ≠ P.A.F ∨ y ≠ P.K-1) ->
    P.pf (P.A.F-n) (P.K-1-y)

def Profile.typeLeTwo (P : Profile) : Prop :=
  forall n y n' y', P.pf n y -> P.pf n' y' ->
    (n ≠ P.A.F ∨ y ≠ P.K-1) -> (n' ≠ P.A.F ∨ y' ≠ P.K-1) ->
    n=n' ∧ y=y'

theorem Profile.Kpos (P : Profile) : 0<P.K := by
  have h : P.L P.A.F ≠ 0 := by
    intro h
    exact P.A.gapF ((P.axial _).mp h)
  have := P.top
  omega

theorem Profile.gapBound (P : Profile) {n y : Nat} (h : y<P.L n) : n<=P.A.F ∧ y<P.K := by
  have hn : Not (P.A.T n) := by
    intro ht
    have := (P.axial n).mpr ht
    omega
  exact ⟨P.A.gapBound hn,by have := P.cap n; omega⟩

theorem Profile.pfTop (P : Profile) {n y : Nat} (h : P.pf n y) : y+1=P.L n := by
  have := h.2 0 1 (Or.inr (by decide)) (by rw [P.zero]; decide)
  rw [Nat.add_zero] at this
  have := h.1
  omega

theorem Profile.dominate (P : Profile) : forall n y, y<P.L n ->
    exists p q, P.pf p q ∧ n<=p ∧ y<=q ∧ P.L (p-n)<=q-y := by
  have aux : forall k n y, n+y+k=P.A.F+(P.K-1) -> y<P.L n ->
      exists p q, P.pf p q ∧ n<=p ∧ y<=q ∧ P.L (p-n)<=q-y := by
    intro k
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro n y hsum hg
      by_cases hp : P.pf n y
      · exact ⟨n,y,hp,Nat.le_refl _,Nat.le_refl _,by simp [P.zero]⟩
      · have hs : exists a z, (0<a ∨ 0<z) ∧ P.L a<=z ∧ y+z<P.L (n+a) := by
          apply Classical.byContradiction
          intro h
          apply hp
          refine ⟨hg, ?_⟩
          intro a z hpos hmem
          apply Classical.byContradiction
          intro hh
          exact h ⟨a,z,hpos,hmem,by omega⟩
        obtain ⟨a,z,hpos,hmem,hg'⟩ := hs
        have hb := P.gapBound hg'
        have hpK := P.Kpos
        have hpos' : 0<a+z := by omega
        obtain ⟨p,q,hpf,hn,hy,hmem'⟩ := ih (k-a-z) (by omega) (n+a) (y+z) (by omega) hg'
        refine ⟨p,q,hpf,by omega,by omega,?_⟩
        have hsub := P.subadd (p-(n+a)) a
        rw [show p-(n+a)+a=p-n by omega] at hsub
        omega
  intro n y hg
  have hb := P.gapBound hg
  exact aux (P.A.F+(P.K-1)-n-y) n y (by omega) hg

theorem Profile.pairedPF (P : Profile) (AS : P.almostSym) {n y : Nat}
    (h : P.paired n y) : P.pf n y := by
  obtain ⟨hn,hy,hg,href⟩ := h
  obtain ⟨p,q,hpf,hpn,hqy,hmem⟩ := P.dominate n y hg
  apply Classical.byContradiction
  intro hnot
  have he : n ≠ p ∨ y ≠ q := by
    apply Classical.byContradiction
    intro hsame
    have hp : n=p := by omega
    have hq : y=q := by omega
    subst p; subst q
    exact hnot hpf
  have hb := P.gapBound hpf.1
  by_cases ht : p=P.A.F ∧ q=P.K-1
  · obtain ⟨hp,hq⟩ := ht
    rw [hp,hq] at hmem
    omega
  · have hnotTop : p ≠ P.A.F ∨ q ≠ P.K-1 := by omega
    have hpr := AS p q hpf hnotTop
    have hh := hpr.2 (p-n) (q-y) (by omega) hmem
    rw [show P.A.F-p+(p-n)=P.A.F-n by omega] at hh
    omega

theorem Profile.pfPaired (P : Profile) (AS : P.almostSym) {n y : Nat}
    (hp : P.pf n y) (hne : n ≠ P.A.F ∨ y ≠ P.K-1) : P.paired n y := by
  have hb := P.gapBound hp.1
  exact ⟨hb.1,hb.2,hp.1,(AS _ _ hp hne).1⟩

theorem Profile.pairedAxial (P : Profile) {n y : Nat} (h : P.paired n y) : axialDouble P.A.T P.A.F n := by
  refine ⟨h.1, ?_, ?_⟩
  · intro hn
    have := (P.axial n).mpr hn
    have := h.2.2.1
    omega
  · intro hn
    have := (P.axial (P.A.F-n)).mpr hn
    have := h.2.2.2
    omega

theorem Profile.fullHeight (P : Profile) {n : Nat} (hn : n<=P.A.F) (ht : P.A.T (P.A.F-n)) : P.L n=P.K := by
  have hs := P.subadd n (P.A.F-n)
  rw [show n+(P.A.F-n)=P.A.F by omega, (P.axial _).mpr ht] at hs
  have := P.cap n
  have := P.top
  omega

theorem Profile.typeFromPaired (P : Profile) (AS : P.almostSym)
    (h : forall n y n' y', P.paired n y -> P.paired n' y' -> n=n' ∧ y=y') : P.typeLeTwo := by
  intro n y n' y' hn hn' hd hd'
  exact h _ _ _ _ (P.pfPaired AS hn hd) (P.pfPaired AS hn' hd')

end GNS28

namespace GNS28

theorem Axis.adjacentPF (A : Axis) (hm : 3<=A.m)
    (ht : atMostTwo (pfNat A.T)) (h : Not (A.T (A.F-1))) :
    A.T (A.F-2) ∧ (forall p, pfNat A.T p -> p=A.F ∨ p=A.F-1) := by
  have h2 := A.gapBound (A.smallGap (n:=2) (by decide) (by omega))
  have h1pf := A.nearPF h (by omega)
  constructor
  · apply Classical.byContradiction
    intro hgap
    have h2pf := A.nearPF hgap (by omega)
    have he := ht A.F (A.F-1) (A.F-2) A.pfF h1pf h2pf
    omega
  · intro p hp
    have he := ht A.F (A.F-1) p A.pfF h1pf hp
    omega

theorem Axis.adjacentDouble (A : Axis) (hm : 3<=A.m)
    (ht : atMostTwo (pfNat A.T)) (h : Not (A.T (A.F-1))) {n : Nat}
    (hd : axialDouble A.T A.F n) :
    A.T (n-1) ∧ A.T (A.F-n-1) ∧ n<=A.F-1 := by
  obtain ⟨hn,hg,hg'⟩ := hd
  have hcases := (A.adjacentPF hm ht h).2
  obtain ⟨p,hp,hpn,hmem⟩ := A.dominates n hg
  obtain ⟨q,hq,hqn,hmem'⟩ := A.dominates (A.F-n) hg'
  have hp' : p=A.F-1 := by
    rcases hcases p hp with hF | hF
    · subst p
      exact False.elim (hg' hmem)
    · exact hF
  have hq' : q=A.F-1 := by
    rcases hcases q hq with hF | hF
    · subst q
      rw [show A.F-(A.F-n)=n by omega] at hmem'
      exact False.elim (hg hmem')
    · exact hF
  rw [hp', show A.F-1-n=A.F-n-1 by omega] at hmem
  rw [hq', show A.F-1-(A.F-n)=n-1 by omega] at hmem'
  exact ⟨hmem',hmem,by omega⟩

structure Mixed (P : Profile) where
  b : Nat
  u : Nat
  c : Nat
  bpos : 0<b
  cpos : 0<c
  uge : 2<=u
  minimal2 : u=2 -> c<2*b
  rep : forall n y, P.L n<=y ↔ exists a k l, P.A.T a ∧
    n=a+k+l*u ∧ k*b+l*c<=y

theorem Mixed.cost (M : Mixed P) {a k l : Nat} (ha : P.A.T a) :
    P.L (a+k+l*M.u)<=k*M.b+l*M.c :=
  (M.rep _ _).mpr ⟨a,k,l,ha,rfl,Nat.le_refl _⟩

theorem Mixed.single (M : Mixed P) {a : Nat} (ha : P.A.T a) : P.L (a+1)<=M.b := by
  simpa using M.cost (k:=1) (l:=0) ha

theorem Mixed.extra (M : Mixed P) {a : Nat} (ha : P.A.T a) : P.L (a+M.u)<=M.c := by
  simpa using M.cost (k:=0) (l:=1) ha

theorem Mixed.L1 (M : Mixed P) (hm : 3<=P.A.m) : P.L 1=M.b := by
  have hi := M.single P.A.zero
  simp at hi
  obtain ⟨a,k,l,ha,he,hcost⟩ := (M.rep 1 (P.L 1)).mp (Nat.le_refl _)
  have hl : l=0 := by
    by_cases hz : l=0
    · exact hz
    · have h := Nat.mul_le_mul_right M.u (show 1<=l by omega)
      simp at h
      have := M.uge
      omega
  have hA : a=0 := by
    by_cases hz : a=0
    · exact hz
    · have h := P.A.least a (by omega) ha
      omega
  simp [hl,hA] at he hcost
  rw [show k=1 by omega] at hcost
  simp at hcost
  omega

theorem Mixed.L2_large (M : Mixed P) (hm : 3<=P.A.m) (hu : 3<=M.u) : P.L 2=2*M.b := by
  have hi := M.cost (k:=2) (l:=0) P.A.zero
  simp at hi
  obtain ⟨a,k,l,ha,he,hcost⟩ := (M.rep 2 (P.L 2)).mp (Nat.le_refl _)
  have hl : l=0 := by
    by_cases hz : l=0
    · exact hz
    · have h := Nat.mul_le_mul_right M.u (show 1<=l by omega)
      simp at h
      omega
  have hA : a=0 := by
    by_cases hz : a=0
    · exact hz
    · have h := P.A.least a (by omega) ha
      omega
  simp [hl,hA] at he hcost
  rw [show k=2 by omega] at hcost
  omega

theorem Mixed.L2_small (M : Mixed P) (hm : 3<=P.A.m) (hu : M.u=2) : P.L 2=M.c := by
  have hi := M.extra P.A.zero
  simp [hu] at hi
  have hmin := M.minimal2 hu
  obtain ⟨a,k,l,ha,he,hcost⟩ := (M.rep 2 (P.L 2)).mp (Nat.le_refl _)
  have hA : a=0 := by
    by_cases hz : a=0
    · exact hz
    · have h := P.A.least a (by omega) ha
      omega
  simp [hu,hA] at he
  have hcases : (k=2 ∧ l=0) ∨ (k=0 ∧ l=1) := by omega
  rcases hcases with hh | hh
  · simp [hh.1,hh.2] at hcost
    omega
  · simp [hh.1,hh.2] at hcost
    omega

theorem Mixed.lowerGap (M : Mixed P) {n : Nat} (hg : Not (P.A.T n)) (B : Nat)
    (hb : B<=M.b) (hc : B<=M.c) : B<=P.L n := by
  obtain ⟨a,k,l,ha,he,hcost⟩ := (M.rep n (P.L n)).mp (Nat.le_refl _)
  by_cases hk : k=0
  · have hl : 1<=l := by
      by_cases hz : l=0
      · simp [hk,hz] at he
        subst n
        exact False.elim (hg ha)
      · omega
    have h := Nat.mul_le_mul_right M.c hl
    simp at h
    omega
  · have h := Nat.mul_le_mul_right M.b (show 1<=k by omega)
    simp at h
    omega

theorem Profile.pairedOfHeight (P : Profile) {n B : Nat} (hn : n<=P.A.F)
    (h1 : P.L n=B) (h2 : P.L (P.A.F-n)=B) (ht : P.K<2*B) :
    P.paired n (B-1) := by
  have hcap := P.cap n
  refine ⟨hn,by omega,by omega,by omega⟩

theorem Profile.noPairedIfSmall (P : Profile) {n y B : Nat} (h : P.paired n y)
    (h1 : P.L n<=B) (h2 : P.L (P.A.F-n)<=B) (hk : 2*B<=P.K) : False := by
  obtain ⟨_,hy,ha,hb⟩ := h
  omega

theorem Profile.onlyPairedAt (P : Profile) (AS : P.almostSym) (n0 : Nat)
    (h : forall n y, P.paired n y -> n=n0) : P.typeLeTwo := by
  apply P.typeFromPaired AS
  intro n y n' y' hp hp'
  have hn := h _ _ hp
  have hn' := h _ _ hp'
  have hy := P.pfTop (P.pairedPF AS hp)
  have hy' := P.pfTop (P.pairedPF AS hp')
  have he : n=n' := by omega
  rw [he] at hy
  exact ⟨he,by omega⟩

theorem Mixed.adjacent_case (M : Mixed P) (hm : 3<=P.A.m)
    (ht : atMostTwo (pfNat P.A.T)) (AS : P.almostSym)
    (hF : Not (P.A.T (P.A.F-1))) : P.typeLeTwo := by
  have hFm2 := (P.A.adjacentPF hm ht hF).1
  have hF2 : 2<=P.A.F := P.A.gapBound (P.A.smallGap (n:=2) (by decide) (by omega))
  have hK2 := P.fullHeight (n:=2) hF2 hFm2
  have hB := M.L1 hm
  have hBcap := P.cap 1
  have doubleUpper : forall n, axialDouble P.A.T P.A.F n -> P.L n<=M.b := by
    intro n hd
    have hm' := (P.A.adjacentDouble hm ht hF hd).1
    have hs := M.single hm'
    have hn0 : 0<n := by
      by_cases hz : n=0
      · subst n; exact False.elim (hd.2.1 P.A.zero)
      · omega
    rw [show n-1+1=n by omega] at hs
    exact hs
  by_cases hu : M.u=2
  · have hc := M.L2_small hm hu
    have hmin := M.minimal2 hu
    have hbc : M.b<=M.c := by omega
    have heights : forall n, axialDouble P.A.T P.A.F n -> P.L n=M.b := by
      intro n hd
      have hlo := M.lowerGap hd.2.1 M.b (Nat.le_refl _) hbc
      have hhi := doubleUpper n hd
      omega
    apply P.onlyPairedAt AS (P.A.F-1)
    intro n y hp
    have hd := P.pairedAxial hp
    have ha := P.A.adjacentDouble hm ht hF hd
    have hFn : axialDouble P.A.T P.A.F (P.A.F-n) := by
      refine ⟨by omega, hd.2.2, ?_⟩
      rw [show P.A.F-(P.A.F-n)=n by have := hd.1; omega]
      exact hd.2.1
    have hln := heights n hd
    have hln' := heights (P.A.F-n) hFn
    have hpf := P.pairedPF AS hp
    have htop := P.pfTop hpf
    have hDlast : axialDouble P.A.T P.A.F (P.A.F-1) := by
      refine ⟨by omega,hF,?_⟩
      rw [show P.A.F-(P.A.F-1)=1 by omega]
      exact P.A.smallGap (by decide) (by omega)
    have hlast := heights _ hDlast
    by_cases he : n=P.A.F-1
    · exact he
    · have hs : 0<P.A.F-1-n := by omega
      have hmem := (P.axial _).mpr ha.2.1
      rw [show P.A.F-n-1=P.A.F-1-n by omega] at hmem
      have hreach := hpf.2 (P.A.F-1-n) 0 (Or.inl hs) (by omega)
      rw [show n+(P.A.F-1-n)=P.A.F-1 by omega] at hreach
      omega
  · have hlarge := M.L2_large hm (by have := M.uge; omega)
    apply P.onlyPairedAt AS 0
    intro n y hp
    have hd := P.pairedAxial hp
    have hFn : axialDouble P.A.T P.A.F (P.A.F-n) := by
      refine ⟨by omega,hd.2.2,?_⟩
      rw [show P.A.F-(P.A.F-n)=n by have := hd.1; omega]
      exact hd.2.1
    exact False.elim (P.noPairedIfSmall hp (doubleUpper _ hd) (doubleUpper _ hFn) (by omega))

end GNS28

namespace GNS28

theorem Mixed.predecessor_core (M : Mixed P) (hm : 3<=P.A.m)
    (hF : P.A.T (P.A.F-1)) : M.u=2 ∧ P.K=M.b ∧ M.c<=M.b ∧ P.A.m=3 := by
  have hF2 : 2<=P.A.F := P.A.gapBound (P.A.smallGap (n:=2) (by decide) (by omega))
  have hB := M.L1 hm
  have hcap := P.cap 1
  have hhi := M.single hF
  rw [show P.A.F-1+1=P.A.F by omega] at hhi
  have ht := P.top
  have hb : P.K=M.b := by omega
  have hbpos := M.bpos
  have h2cap := P.cap 2
  have hu : M.u=2 := by
    apply Classical.byContradiction
    intro hne
    have hl := M.L2_large hm (by have := M.uge; omega)
    omega
  have hc := M.L2_small hm hu
  have hcm : M.c<=M.b := by omega
  have hm3 : P.A.m=3 := by
    apply Classical.byContradiction
    intro hne
    have hcap3 := P.cap 3
    obtain ⟨a,k,l,ha,he,hcost⟩ := (M.rep 3 (P.L 3)).mp (Nat.le_refl _)
    have hA : a=0 := by
      by_cases hz : a=0
      · exact hz
      · have h := P.A.least a (by omega) ha
        omega
    simp [hu,hA] at he
    have hcases : (k=3 ∧ l=0) ∨ (k=1 ∧ l=1) := by omega
    rcases hcases with hh | hh
    · simp [hh.1,hh.2] at hcost
      omega
    · simp [hh.1,hh.2] at hcost
      have := M.cpos
      omega
  exact ⟨hu,hb,hcm,hm3⟩

theorem Mixed.equal_cost_case (M : Mixed P) (ht : atMostTwo (pfNat P.A.T))
    (AS : P.almostSym) (hK : P.K=M.b) (hc : M.c=M.b) : P.typeLeTwo := by
  have heights : forall n, Not (P.A.T n) -> P.L n=M.b := by
    intro n hn
    have hlow := M.lowerGap hn M.b (Nat.le_refl _) (by omega)
    have hcap := P.cap n
    omega
  by_cases hex : exists n y, P.paired n y
  · obtain ⟨n,y,hp⟩ := hex
    have hd := P.pairedAxial hp
    have hL := heights n hd.2.1
    have hL' := heights (P.A.F-n) hd.2.2
    have hbpos := M.bpos
    have hp0 : P.paired n 0 := by
      refine ⟨hd.1,by omega,by omega,by omega⟩
    have hb1 := P.pfTop (P.pairedPF AS hp0)
    have hk : P.K=1 := by omega
    have transfer : forall n y, P.pf n y -> pfNat P.A.T n ∧ y=0 := by
      intro n y hpf
      have hcap := P.cap n
      have hg := hpf.1
      have hy : y=0 := by omega
      refine ⟨?_,hy⟩
      constructor
      · intro ht
        have hz := (P.axial n).mpr ht
        omega
      · intro s hs ht
        have hz := (P.axial s).mpr ht
        have hreach := hpf.2 s 0 (Or.inl hs) (by omega)
        exact (P.axial _).mp (by omega)
    intro n y n' y' hpf hpf' hn hn'
    obtain ⟨hNat,hy⟩ := transfer n y hpf
    obtain ⟨hNat',hy'⟩ := transfer n' y' hpf'
    have hdist : n ≠ P.A.F := by omega
    have hdist' : n' ≠ P.A.F := by omega
    have hcases := ht P.A.F n n' P.A.pfF hNat hNat'
    exact ⟨by omega,by omega⟩
  · apply P.onlyPairedAt AS 0
    intro n y hp
    exact False.elim (hex ⟨n,y,hp⟩)

theorem Axis.memMultiple (A : Axis) {n : Nat} (h : n%A.m=0) : A.T n := by
  have he := Nat.mod_add_div n A.m
  rw [h,Nat.zero_add,Nat.mul_comm] at he
  rw [<- he]
  exact A.multMem _

theorem Axis.memMultiple3 (A : Axis) (hm : A.m=3) {n : Nat} (h : n%3=0) : A.T n := by
  apply A.memMultiple
  simpa [hm] using h

theorem Mixed.less_cost_case (M : Mixed P) (AS : P.almostSym)
    (hu : M.u=2) (hm : P.A.m=3) (hK : P.K=M.b) (hc : M.c<M.b)
    (hF1 : P.A.T (P.A.F-1)) : P.typeLeTwo := by
  have hF2 : 2<=P.A.F := P.A.gapBound (P.A.smallGap (n:=2) (by decide) (by omega))
  have hF4 : 4<=P.A.F := by
    have h := P.A.least (P.A.F-1) (by omega) hF1
    omega
  have hF2gap : Not (P.A.T (P.A.F-2)) := by
    intro ht
    have he := M.extra ht
    rw [hu,show P.A.F-2+2=P.A.F by omega] at he
    have := P.top
    omega
  have hFres : P.A.F%3=1 := by
    by_cases hz : P.A.F%3=0
    · exact False.elim (P.A.gapF (P.A.memMultiple3 hm hz))
    · by_cases htwo : P.A.F%3=2
      · exact False.elim (hF2gap (P.A.memMultiple3 hm (by omega)))
      · omega
  have gapRes : forall n, n<=P.A.F -> (Not (P.A.T n) ↔ n%3 ≠ 0) := by
    intro n hn
    constructor
    · intro hg hz
      exact hg (P.A.memMultiple3 hm hz)
    · intro hz hmem
      by_cases h1 : n%3=1
      · have hd : P.A.T (P.A.F-n) := P.A.memMultiple3 hm (by omega)
        have h := P.A.add _ _ hmem hd
        rw [show n+(P.A.F-n)=P.A.F by omega] at h
        exact P.A.gapF h
      · have h2 : n%3=2 := by omega
        have hn2 : n<=P.A.F-2 := by omega
        have hd : P.A.T (P.A.F-2-n) := P.A.memMultiple3 hm (by omega)
        have h := P.A.add _ _ hmem hd
        rw [show n+(P.A.F-2-n)=P.A.F-2 by omega] at h
        exact hF2gap h
  have height2 : forall n, n<=P.A.F -> n%3=2 -> P.L n=M.c := by
    intro n hn hr
    have hg := (gapRes n hn).mpr (by omega)
    have hlo := M.lowerGap hg M.c (by omega) (Nat.le_refl _)
    have ha := P.A.memMultiple3 hm (n:=n-2) (by omega)
    have hhi := M.extra ha
    rw [hu,show n-2+2=n by omega] at hhi
    omega
  apply P.onlyPairedAt AS (P.A.F-2)
  intro n y hp
  have hd := P.pairedAxial hp
  have hn := hd.1
  have hres := (gapRes n hn).mp hd.2.1
  have hres' := (gapRes (P.A.F-n) (by omega)).mp hd.2.2
  have hr : n%3=2 := by omega
  have hn2 : n<=P.A.F-2 := by omega
  have hL := height2 n hn hr
  have hlast := height2 (P.A.F-2) (by omega) (by omega)
  have hpf := P.pairedPF AS hp
  have htop := P.pfTop hpf
  by_cases he : n=P.A.F-2
  · exact he
  · have hs : 0<P.A.F-2-n := by omega
    have ha := P.A.memMultiple3 hm (n:=P.A.F-2-n) (by omega)
    have hzero := (P.axial _).mpr ha
    have hreach := hpf.2 (P.A.F-2-n) 0 (Or.inl hs) (by omega)
    rw [show n+(P.A.F-2-n)=P.A.F-2 by omega] at hreach
    omega

theorem Mixed.predecessor_case (M : Mixed P) (hm : 3<=P.A.m)
    (ht : atMostTwo (pfNat P.A.T)) (AS : P.almostSym)
    (hF : P.A.T (P.A.F-1)) : P.typeLeTwo := by
  obtain ⟨hu,hK,hc,hm3⟩ := M.predecessor_core hm hF
  by_cases he : M.c=M.b
  · exact M.equal_cost_case ht AS hK he
  · exact M.less_cost_case AS hu hm3 hK (by omega) hF

/-- All one-extra planar cases, with explicit exact mixed-generation formula. -/
theorem oneExtraTypeLeTwo (P : Profile) (M : Mixed P) (hm : 3<=P.A.m)
    (ht : atMostTwo (pfNat P.A.T)) (AS : P.almostSym) : P.typeLeTwo := by
  by_cases h : P.A.T (P.A.F-1)
  · exact M.predecessor_case hm ht AS h
  · exact M.adjacent_case hm ht AS h

end GNS28

namespace GNS28

def Profile.typeOne (P : Profile) : Prop :=
  forall n y, P.pf n y -> n=P.A.F ∧ y=P.K-1

theorem Profile.typeOneOfNoPaired (P : Profile)
    (h : forall n y, Not (P.paired n y)) : P.typeOne := by
  intro n y hp
  have hb := P.gapBound hp.1
  have href : P.L (P.A.F-n)<=P.K-1-y := by
    apply Classical.byContradiction
    intro hne
    exact h n y ⟨hb.1,hb.2,hp.1,by omega⟩
  by_cases he : n=P.A.F ∧ y=P.K-1
  · exact he
  · have hpos : 0<P.A.F-n ∨ 0<P.K-1-y := by omega
    have hh := hp.2 (P.A.F-n) (P.K-1-y) hpos href
    rw [show n+(P.A.F-n)=P.A.F by omega] at hh
    have := P.top
    have := P.Kpos
    omega

theorem Profile.topPF (P : Profile) : P.pf P.A.F (P.K-1) := by
  have hk := P.Kpos
  have ht := P.top
  refine ⟨by omega,?_⟩
  intro a z hpos _
  by_cases ha : a=0
  · rw [ha,Nat.add_zero]
    omega
  · have h := (P.axial _).mpr (P.A.beyond (P.A.F+a) (by omega))
    omega

theorem Profile.symmetricAxis (P : Profile)
    (hs : forall n, n<=P.A.F -> Not (P.A.T n) -> P.A.T (P.A.F-n)) : P.typeOne := by
  apply P.typeOneOfNoPaired
  intro n y hp
  have hd := P.pairedAxial hp
  exact hd.2.2 (hs n hd.1 hd.2.1)

structure OnlyMixed (P : Profile) where
  b : Nat
  bpos : 0<b
  rep : forall n y, P.L n<=y ↔ exists a k, P.A.T a ∧ n=a+k ∧ k*b<=y

theorem OnlyMixed.residueUpper (M : OnlyMixed P) (n : Nat) : P.L n<=(n%P.A.m)*M.b := by
  have h := P.A.multMem (n/P.A.m)
  apply (M.rep _ _).mpr
  refine ⟨(n/P.A.m)*P.A.m,n%P.A.m,h,?_,Nat.le_refl _⟩
  have he := Nat.mod_add_div n P.A.m
  rw [Nat.mul_comm P.A.m] at he
  omega

theorem OnlyMixed.smallLower (M : OnlyMixed P) : (P.A.m-1)*M.b<=P.L (P.A.m-1) := by
  obtain ⟨a,k,ha,he,hcost⟩ := (M.rep _ _).mp (Nat.le_refl (P.L (P.A.m-1)))
  have ha0 : a=0 := by
    by_cases hz : a=0
    · exact hz
    · have h := P.A.least a (by omega) ha
      have := P.A.mPos
      omega
  have hk : k=P.A.m-1 := by omega
  simpa [hk] using hcost

theorem OnlyMixed.topResidue (M : OnlyMixed P) : P.A.F%P.A.m=P.A.m-1 ∧ P.K=(P.A.m-1)*M.b := by
  have hlo := M.smallLower
  have hcap := P.cap (P.A.m-1)
  have hhi := M.residueUpper P.A.F
  have hr := Nat.mod_lt P.A.F P.A.mPos
  have ht := P.top
  have hpos := M.bpos
  have hs : P.A.m-1<=P.A.F%P.A.m := Nat.le_of_mul_le_mul_right (by omega) hpos
  have he : P.A.F%P.A.m=P.A.m-1 := by omega
  rw [he] at hhi
  exact ⟨he,by omega⟩

theorem mirroredResidues (m F n : Nat) (hm : 0<m) (hn : n<=F) (hf : F%m=m-1) :
    n%m+(F-n)%m=m-1 := by
  have ha := Nat.mod_lt n hm
  have hb := Nat.mod_lt (F-n) hm
  have hsum := Nat.add_mod n (F-n) m
  rw [show n+(F-n)=F by omega,hf] at hsum
  by_cases hlt : n%m+(F-n)%m<m
  · rw [Nat.mod_eq_of_lt hlt] at hsum
    omega
  · have hge : m<=n%m+(F-n)%m := by omega
    have hlt' : n%m+(F-n)%m-m<m := by omega
    rw [Nat.mod_eq_sub_mod hge,Nat.mod_eq_of_lt hlt'] at hsum
    omega

/-- The no-extra one-missing-unit planar case, requiring only a maximum gap.
No symmetry or type bound on the axial numerical semigroup is assumed. -/
theorem noExtraTypeOne (P : Profile) (M : OnlyMixed P) : P.typeOne := by
  obtain ⟨hres,hK⟩ := M.topResidue
  apply P.typeOneOfNoPaired
  intro n y hp
  have hs := mirroredResidues P.A.m P.A.F n P.A.mPos hp.1 hres
  have h1 := M.residueUpper n
  have h2 := M.residueUpper (P.A.F-n)
  have he : (n%P.A.m)*M.b+((P.A.F-n)%P.A.m)*M.b=P.K := by
    rw [<- Nat.add_mul,hs,<- hK]
  obtain ⟨_,hy,ha,hb⟩ := hp
  omega

end GNS28

namespace GNS28

-- Two missing coordinate units. The representation is literal: a,b are
-- axial members; k,l are multiplicities of the two mixed generators.
structure TwoAxes where
  X : Axis
  Y : Axis
  S : Nat -> Nat -> Prop
  oneX : Not (X.T 1)
  oneY : Not (Y.T 1)
  product : forall x y, X.T x -> Y.T y -> S x y

def TwoAxes.maxGap (B : TwoAxes) (f g : Nat) : Prop :=
  Not (B.S f g) ∧ forall x y, Not (B.S x y) -> x<=f ∧ y<=g

def TwoAxes.symmetricAt (B : TwoAxes) (f g : Nat) : Prop :=
  forall x y, Not (B.S x y) -> B.S (f-x) (g-y)

def Axis.symmetric (A : Axis) : Prop :=
  forall n, n<=A.F -> Not (A.T n) -> A.T (A.F-n)

theorem TwoAxes.cornerObstruction (B : TwoAxes) {a b f g : Nat}
    (ha : 0<a) (hb : 0<b) (hg1 : Not (B.S (B.X.F+a) 1))
    (hg2 : Not (B.S 1 (B.Y.F+b))) : Not (B.maxGap f g) := by
  intro hmax
  have h1 := (hmax.2 _ _ hg1).1
  have h2 := (hmax.2 _ _ hg2).2
  exact hmax.1 (B.product _ _ (B.X.beyond _ (by omega)) (B.Y.beyond _ (by omega)))

-- Row and column with coordinate one, for a sole diagonal generator.
theorem soleDiagonalNoMaximum (B : TwoAxes)
    (rep : forall x y, B.S x y ↔ exists a b k, B.X.T a ∧ B.Y.T b ∧ x=a+k ∧ y=b+k)
    (f g : Nat) : Not (B.maxGap f g) := by
  apply B.cornerObstruction (a:=1) (b:=1) (by decide) (by decide)
  · intro hs
    obtain ⟨a,b,k,ha,hb,hx,hy⟩ := (rep _ _).mp hs
    have hb0 : b=0 := by
      by_cases he : b=0
      · exact he
      · have hb1 : b=1 := by omega
        rw [hb1] at hb
        exact False.elim (B.oneY hb)
    have he : a=B.X.F := by omega
    rw [he] at ha
    exact B.X.gapF ha
  · intro hs
    obtain ⟨a,b,k,ha,hb,hx,hy⟩ := (rep _ _).mp hs
    have ha0 : a=0 := by
      by_cases he : a=0
      · exact he
      · have ha1 : a=1 := by omega
        rw [ha1] at ha
        exact False.elim (B.oneX ha)
    have he : b=B.Y.F := by omega
    rw [he] at hb
    exact B.Y.gapF hb

structure TwoMixed (B : TwoAxes) where
  p : Nat
  q : Nat
  r : Nat
  s : Nat
  ppos : 0<p
  qpos : 0<q
  rpos : 0<r
  spos : 0<s
  rep : forall x y, B.S x y ↔ exists a b k l, B.X.T a ∧ B.Y.T b ∧
    x=a+k*p+l*r ∧ y=b+k*q+l*s

theorem TwoMixed.cost (M : TwoMixed B) {a b k l : Nat} (ha : B.X.T a) (hb : B.Y.T b) :
    B.S (a+k*M.p+l*M.r) (b+k*M.q+l*M.s) :=
  (M.rep _ _).mpr ⟨a,b,k,l,ha,hb,rfl,rfl⟩

theorem TwoMixed.rowOne (M : TwoMixed B) (hq : M.q=1) (hs : 2<=M.s) :
    Not (B.S (B.X.F+M.p) 1) := by
  intro h
  obtain ⟨a,b,k,l,ha,hb,hx,hy⟩ := (M.rep _ _).mp h
  have hl : l=0 := by
    by_cases hz : l=0
    · exact hz
    · have h := Nat.mul_le_mul_right M.s (show 1<=l by omega)
      simp at h
      omega
  have hb0 : b=0 := by
    by_cases he : b=0
    · exact he
    · have hb1 : b=1 := by omega
      rw [hb1] at hb
      exact False.elim (B.oneY hb)
  simp [hq,hl,hb0] at hy
  have hk : k=1 := by omega
  simp [hk,hl] at hx
  have he : a=B.X.F := by omega
  rw [he] at ha
  exact B.X.gapF ha

theorem TwoMixed.colOne (M : TwoMixed B) (hp : M.p=1) (hr : 2<=M.r) :
    Not (B.S 1 (B.Y.F+M.q)) := by
  intro h
  obtain ⟨a,b,k,l,ha,hb,hx,hy⟩ := (M.rep _ _).mp h
  have hl : l=0 := by
    by_cases hz : l=0
    · exact hz
    · have h := Nat.mul_le_mul_right M.r (show 1<=l by omega)
      simp at h
      omega
  have ha0 : a=0 := by
    by_cases he : a=0
    · exact he
    · have ha1 : a=1 := by omega
      rw [ha1] at ha
      exact False.elim (B.oneX ha)
  simp [hp,hl,ha0] at hx
  have hk : k=1 := by omega
  simp [hk,hl] at hy
  have he : b=B.Y.F := by omega
  rw [he] at hb
  exact B.Y.gapF hb

theorem TwoMixed.swapRowOne (M : TwoMixed B) (hs : M.s=1) (hq : 2<=M.q) :
    Not (B.S (B.X.F+M.r) 1) := by
  let N : TwoMixed B := {
    p:=M.r,q:=M.s,r:=M.p,s:=M.q,
    ppos:=M.rpos,qpos:=M.spos,rpos:=M.ppos,spos:=M.qpos,
    rep:=by
      intro x y
      constructor <;> intro h
      · obtain ⟨a,b,k,l,ha,hb,hx,hy⟩ := (M.rep _ _).mp h
        exact ⟨a,b,l,k,ha,hb,by omega,by omega⟩
      · obtain ⟨a,b,k,l,ha,hb,hx,hy⟩ := h
        exact (M.rep _ _).mpr ⟨a,b,l,k,ha,hb,by omega,by omega⟩ }
  exact N.rowOne hs hq

theorem TwoMixed.swapColOne (M : TwoMixed B) (hr : M.r=1) (hp : 2<=M.p) :
    Not (B.S 1 (B.Y.F+M.s)) := by
  let N : TwoMixed B := {
    p:=M.r,q:=M.s,r:=M.p,s:=M.q,
    ppos:=M.rpos,qpos:=M.spos,rpos:=M.ppos,spos:=M.qpos,
    rep:=by
      intro x y
      constructor <;> intro h
      · obtain ⟨a,b,k,l,ha,hb,hx,hy⟩ := (M.rep _ _).mp h
        exact ⟨a,b,l,k,ha,hb,by omega,by omega⟩
      · obtain ⟨a,b,k,l,ha,hb,hx,hy⟩ := h
        exact (M.rep _ _).mpr ⟨a,b,l,k,ha,hb,by omega,by omega⟩ }
  exact N.colOne hr hp

theorem separateMixedNoMaximum (B : TwoAxes) (M : TwoMixed B)
    (hp : 2<=M.p) (hq : M.q=1) (hr : M.r=1) (hs : 2<=M.s) (f g : Nat) :
    Not (B.maxGap f g) := by
  exact B.cornerObstruction M.ppos M.spos (M.rowOne hq hs) (M.swapColOne hr hp)

theorem interiorMixedNoMaximum (B : TwoAxes) (M : TwoMixed B)
    (hp : M.p=1) (hq : M.q=1) (hr : 2<=M.r) (hs : 2<=M.s) (f g : Nat) :
    Not (B.maxGap f g) := by
  exact B.cornerObstruction M.ppos M.qpos (M.rowOne hq hs) (M.colOne hp hr)

theorem Axis.evenMem (A : Axis) (h2 : A.T 2) {n : Nat} (he : n%2=0) : A.T n := by
  have h : forall k, A.T (2*k) := by
    intro k
    induction k with
    | zero => simpa using A.zero
    | succ k ih =>
      rw [Nat.mul_succ]
      exact A.add _ _ ih h2
  have hd := Nat.mod_add_div n 2
  rw [he,Nat.zero_add] at hd
  rw [<- hd]
  exact h _

/-- The remaining two-axis case.  Only sufficient membership using the
axial even numbers and the diagonal is needed; no parity classification
of the second axis, nor any additional hypothesis about it, is necessary. -/
theorem diagonalMixedSymmetric (B : TwoAxes) (M : TwoMixed B)
    (hp : M.p=1) (hq : M.q=1) (hr : 2<=M.r) (hs : M.s=1)
    (sx : B.X.symmetric) (sy : B.Y.symmetric) (f g : Nat)
    (hmax : B.maxGap f g) : B.symmetricAt f g := by
  have hX1 := B.X.gapBound B.oneX
  have hY1 := B.Y.gapBound B.oneY
  have hXgap : Not (B.S B.X.F 0) := by
    intro h
    obtain ⟨a,b,k,l,ha,hb,hx,hy⟩ := (M.rep _ _).mp h
    simp [hq,hs] at hy
    have hk : k=0 := by omega
    have hl : l=0 := by omega
    simp [hk,hl] at hx
    rw [<- hx] at ha
    exact B.X.gapF ha
  have hYgap := M.colOne hp hr
  rw [hq] at hYgap
  have hF := (hmax.2 _ _ hXgap).1
  have hG := (hmax.2 _ _ hYgap).2
  have hf : f=B.X.F := by
    by_cases he : f=B.X.F
    · exact he
    · exact False.elim (hmax.1 (B.product _ _ (B.X.beyond _ (by omega)) (B.Y.beyond _ (by omega))))
  have hg : g=B.Y.F+1 := by
    by_cases he : g=B.Y.F+1
    · exact he
    · have hx := sx 1 hX1 B.oneX
      have hy := B.Y.beyond (g-1) (by omega)
      have hh := M.cost (k:=1) (l:=0) hx hy
      simp [hp,hq] at hh
      rw [show B.X.F-1+1=f by omega,show g-1+1=g by omega] at hh
      exact False.elim (hmax.1 hh)
  have h2 : B.X.T 2 := by
    apply Classical.byContradiction
    intro hgap
    have hf2 := B.X.gapBound hgap
    have hx := sx 2 hf2 hgap
    have hy := sy 1 hY1 B.oneY
    have hh := M.cost (k:=2) (l:=0) hx hy
    simp [hp,hq] at hh
    rw [show B.X.F-2+2=f by omega,show B.Y.F-1+2=g by omega] at hh
    exact hmax.1 hh
  have hFodd : B.X.F%2=1 := by
    by_cases he : B.X.F%2=0
    · exact False.elim (B.X.gapF (B.X.evenMem h2 he))
    · omega
  intro x y hgap
  obtain ⟨hx,hy⟩ := hmax.2 x y hgap
  by_cases he : x%2=0
  · have hxmem := B.X.evenMem h2 he
    have hygap : Not (B.Y.T y) := fun hmem => hgap (B.product _ _ hxmem hmem)
    have hyF := B.Y.gapBound hygap
    have hymem := sy y hyF hygap
    have hx' : B.X.T (f-x-1) := B.X.evenMem h2 (by omega)
    have hh := M.cost (k:=1) (l:=0) hx' hymem
    simp [hp,hq] at hh
    rw [show f-x-1+1=f-x by omega,show B.Y.F-y+1=g-y by omega] at hh
    exact hh
  · have hx' : B.X.T (f-x) := B.X.evenMem h2 (by omega)
    by_cases hz : y=0
    · have hy' := B.Y.beyond (g-y) (by omega)
      exact B.product _ _ hx' hy'
    · have hxmem : B.X.T (x-1) := B.X.evenMem h2 (by omega)
      have hygap : Not (B.Y.T (y-1)) := by
        intro ht
        have hh := M.cost (k:=1) (l:=0) hxmem ht
        simp [hp,hq] at hh
        rw [show x-1+1=x by omega,show y-1+1=y by omega] at hh
        exact hgap hh
      have hyF := B.Y.gapBound hygap
      have hy' := sy (y-1) hyF hygap
      rw [show B.Y.F-(y-1)=g-y by omega] at hy'
      exact B.product _ _ hx' hy'

end GNS28

namespace GNS28

abbrev Vec (d : Nat) := Fin d -> Nat

def zeroV : Vec d := fun _ => 0
def addV (v w : Vec d) : Vec d := fun i => v i+w i
def subV (v w : Vec d) : Vec d := fun i => v i-w i
def unitV (i : Fin d) (n : Nat) : Vec d := fun j => if j=i then n else 0
def planeV (i j : Fin d) (n y : Nat) : Vec d := addV (unitV i n) (unitV j y)
def maskV (l : List (Fin d)) (v : Vec d) : Vec d := fun j => if j ∈ l then v j else 0

structure VecMonoid (d : Nat) where
  mem : Vec d -> Prop
  zero : mem zeroV
  add : forall v w, mem v -> mem w -> mem (addV v w)

def VecMonoid.pf (S : VecMonoid d) (v : Vec d) : Prop :=
  Not (S.mem v) ∧ forall w, w ≠ zeroV -> S.mem w -> S.mem (addV v w)

def VecMonoid.maxGap (S : VecMonoid d) (f : Vec d) : Prop :=
  Not (S.mem f) ∧ forall h, Not (S.mem h) -> forall i, h i<=f i

theorem VecMonoid.unitMem (S : VecMonoid d) (i : Fin d) (h : S.mem (unitV i 1)) (n : Nat) :
    S.mem (unitV i n) := by
  induction n with
  | zero =>
    have he : unitV i 0 = zeroV := by funext j; simp [unitV,zeroV]
    rw [he]
    exact S.zero
  | succ n ih =>
    have he : addV (unitV i n) (unitV i 1) = unitV i (n+1) := by
      funext j
      by_cases hj : j=i <;> simp [addV,unitV,hj]
    rw [<- he]
    exact S.add _ _ ih h

theorem VecMonoid.maskMem (S : VecMonoid d) (l : List (Fin d)) (v : Vec d)
    (h : forall i, i ∈ l -> S.mem (unitV i 1)) : S.mem (maskV l v) := by
  induction l with
  | nil =>
    have he : maskV [] v = zeroV := by funext j; simp [maskV,zeroV]
    rw [he]
    exact S.zero
  | cons i l ih =>
    have ht := ih (fun j hj => h j (List.mem_cons_of_mem _ hj))
    by_cases hi : i ∈ l
    · have he : maskV (i::l) v = maskV l v := by
        funext j
        by_cases hj : j=i
        · subst j; simp [maskV,hi]
        · simp [maskV,hj]
      rw [he]
      exact ht
    · have he : addV (unitV i (v i)) (maskV l v) = maskV (i::l) v := by
        funext j
        by_cases hj : j=i
        · subst j; simp [addV,unitV,maskV,hi]
        · simp [addV,unitV,maskV,hj]
      rw [<- he]
      exact S.add _ _ (S.unitMem i (h i (List.mem_cons_self ..)) _) ht

theorem VecMonoid.fillPlane (S : VecMonoid d) (i j : Fin d) (hne : i ≠ j)
    (outside : forall k, k ≠ i -> k ≠ j -> S.mem (unitV k 1)) (v : Vec d)
    (hv : S.mem (planeV i j (v i) (v j))) : S.mem v := by
  let l := (List.finRange d).filter (fun k => k != i && k != j)
  have hl : forall k, k ∈ l ↔ k ≠ i ∧ k ≠ j := by
    intro k
    simp [l,List.mem_filter,List.mem_finRange,Bool.and_eq_true,bne_iff_ne]
  have ht := S.maskMem l v (fun k hk => outside k ((hl k).mp hk).1 ((hl k).mp hk).2)
  have he : addV (planeV i j (v i) (v j)) (maskV l v) = v := by
    funext k
    by_cases hi : k=i
    · subst k
      simp [addV,planeV,unitV,maskV,hl,hne]
    · by_cases hj : k=j
      · subst k
        simp [addV,planeV,unitV,maskV,hl,hi]
      · simp [addV,planeV,unitV,maskV,hl,hi,hj]
  rw [<- he]
  exact S.add _ _ hv ht

theorem OnlyMixed.noPaired (M : OnlyMixed P) (n y : Nat) : Not (P.paired n y) := by
  obtain ⟨hres,hK⟩ := M.topResidue
  intro hp
  have hs := mirroredResidues P.A.m P.A.F n P.A.mPos hp.1 hres
  have h1 := M.residueUpper n
  have h2 := M.residueUpper (P.A.F-n)
  have he : (n%P.A.m)*M.b+((P.A.F-n)%P.A.m)*M.b=P.K := by
    rw [<- Nat.add_mul,hs,<- hK]
  obtain ⟨_,hy,ha,hb⟩ := hp
  omega

/-- A symmetric plane containing the single missing unit forces symmetry
in every dimension: adding the other coordinate units lifts reflection. -/
theorem VecMonoid.cleanPlaneSymmetric (S : VecMonoid d) (i j : Fin d) (hne : i ≠ j)
    (outside : forall k, k ≠ i -> k ≠ j -> S.mem (unitV k 1))
    (P : Profile) (M : OnlyMixed P)
    (plane : forall n y, S.mem (planeV i j n y) ↔ P.L n<=y)
    (f : Vec d) (hmax : S.maxGap f) :
    forall h, Not (S.mem h) -> S.mem (subV f h) := by
  have fg : f j<P.L (f i) := by
    apply Classical.byContradiction
    intro h
    exact hmax.1 (S.fillPlane i j hne outside f ((plane _ _).mpr (by omega)))
  have fbound := P.gapBound fg
  have htop : Not (S.mem (planeV i j P.A.F (P.K-1))) := by
    intro h
    have hl := (plane _ _).mp h
    have := P.Kpos
    have := P.top
    omega
  have hi := hmax.2 _ htop i
  have hj := hmax.2 _ htop j
  simp [planeV,addV,unitV,hne,Ne.symm hne] at hi hj
  have hf : f i=P.A.F := by omega
  have hg : f j=P.K-1 := by omega
  intro h hh
  have hgap : h j<P.L (h i) := by
    apply Classical.byContradiction
    intro hp
    exact hh (S.fillPlane i j hne outside h ((plane _ _).mpr (by omega)))
  have hb := P.gapBound hgap
  have hr : P.L (P.A.F-h i)<=P.K-1-h j := by
    apply Classical.byContradiction
    intro hr
    exact M.noPaired (h i) (h j) ⟨hb.1,hb.2,hgap,by omega⟩
  apply S.fillPlane i j hne outside (subV f h)
  apply (plane _ _).mpr
  simpa [subV,hf,hg] using hr

theorem VecMonoid.uniquePF_of_reflection (S : VecMonoid d) (f : Vec d)
    (hmax : S.maxGap f) (sym : forall h, Not (S.mem h) -> S.mem (subV f h)) :
    S.pf f ∧ forall h, S.pf h -> h=f := by
  constructor
  · refine ⟨hmax.1,?_⟩
    intro w hne _
    apply Classical.byContradiction
    intro hg
    have hb := hmax.2 _ hg
    apply hne
    funext i
    have hi := hb i
    simp [addV] at hi
    simp [zeroV]
    omega
  · intro h hp
    by_cases he : h=f
    · exact he
    · have hw : subV f h ≠ zeroV := by
        intro hh
        apply he
        funext i
        have hi := congrFun hh i
        have hle := hmax.2 h hp.1 i
        simp [subV,zeroV] at hi
        omega
      have hm := hp.2 _ hw (sym h hp.1)
      have heq : addV h (subV f h)=f := by
        funext i
        have hi := hmax.2 h hp.1 i
        simp [addV,subV]
        omega
      rw [heq] at hm
      exact False.elim (hmax.1 hm)

end GNS28

#print axioms GNS28.oneExtraTypeLeTwo
#print axioms GNS28.noExtraTypeOne
#print axioms GNS28.Profile.symmetricAxis
#print axioms GNS28.Profile.topPF
#print axioms GNS28.soleDiagonalNoMaximum
#print axioms GNS28.separateMixedNoMaximum
#print axioms GNS28.interiorMixedNoMaximum
#print axioms GNS28.diagonalMixedSymmetric
#print axioms GNS28.VecMonoid.cleanPlaneSymmetric
#print axioms GNS28.VecMonoid.uniquePF_of_reflection
