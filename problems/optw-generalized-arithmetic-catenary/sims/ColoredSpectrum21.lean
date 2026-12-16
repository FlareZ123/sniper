import Std

namespace ColoredSpectrum21

-- The arithmetic-block state is count y, position sum W and base count z.
-- Positions are 0,...,K, unlike the 1,...,k convention in the positive proof.
def Word (K y W : Int) (xs : List Int) : Prop :=
  (xs.length : Int) = y ∧ xs.sum = W ∧ ∀ i ∈ xs, 0 ≤ i ∧ i ≤ K

theorem wordBounds (K y W : Int) (xs : List Int) (h : Word K y W xs) :
    0 ≤ y ∧ 0 ≤ W ∧ W ≤ K*y := by
  obtain ⟨hl, hw, hxs⟩ := h
  have hy : 0 ≤ (xs.length : Int) := by omega
  have aux : ∀ (vs : List Int), (∀ i ∈ vs, 0 ≤ i ∧ i ≤ K) →
      0 ≤ vs.sum ∧ vs.sum ≤ K*(vs.length : Int) := by
    intro vs
    induction vs with
    | nil => simp
    | cons i vs ih =>
      intro hh
      have hi := hh i (by simp)
      have ht := ih (fun j hj => hh j (by simp [hj]))
      simp only [List.length_cons, Int.natCast_succ, List.sum_cons, Int.mul_add, Int.mul_one]
      omega
  have H := aux xs hxs
  grind

theorem wordExists (K y W : Int) (hK : 0 ≤ K)
    (hy : 0 ≤ y) (hw : 0 ≤ W) (hu : W ≤ K*y) : ∃ xs, Word K y W xs := by
  have H : ∀ (n : Nat) (w : Int), 0 ≤ w → w ≤ K*(n : Int) → ∃ xs, Word K (n : Int) w xs := by
    intro n
    induction n with
    | zero =>
      intro w hl hu
      have hw : w = 0 := by simp at hu; omega
      subst w
      exact ⟨[], by simp [Word]⟩
    | succ n ih =>
      intro w hl hu
      let i := min K w
      have hn : 0 ≤ K*(n : Int) := Int.mul_nonneg hK (by omega)
      simp only [Int.natCast_succ, Int.mul_add, Int.mul_one] at hu
      have hi : 0 ≤ i ∧ i ≤ K := by dsimp [i]; omega
      have hw : 0 ≤ w-i := by dsimp [i]; omega
      have hwu : w-i ≤ K*(n : Int) := by dsimp [i]; omega
      obtain ⟨xs,hx,hs,hv⟩ := ih (w-i) hw hwu
      refine ⟨i::xs, ?_, ?_, ?_⟩
      · simp [hx]
      · simp [hs]; omega
      · intro j hj
        simp only [List.mem_cons] at hj
        rcases hj with rfl | hj
        · exact hi
        · exact hv j hj
  simpa [Int.toNat_of_nonneg hy] using H y.toNat W hw
    (by simpa [Int.toNat_of_nonneg hy] using hu)

-- Common positive-index word of count c: the two constraints are exactly
-- the cross inequalities between residual sum intervals.
theorem commonWordsIff (K y Y W V c : Int) (hK : 0 ≤ K)
    (hc : 0 ≤ c) (hcy : c ≤ y) (hcY : c ≤ Y)
    (hw1 : 0 ≤ W) (hw2 : W ≤ K*y) (hv1 : 0 ≤ V) (hv2 : V ≤ K*Y) :
    (∃ J C A B, Word K c J C ∧ Word K (y-c) (W-J) A ∧ Word K (Y-c) (V-J) B) ↔
    (K*c ≤ V-W+K*y ∧ K*c ≤ W-V+K*Y) := by
  constructor
  · rintro ⟨J,C,A,B,hC,hA,hB⟩
    have h1 := wordBounds K c J C hC
    have h2 := wordBounds K (y-c) (W-J) A hA
    have h3 := wordBounds K (Y-c) (V-J) B hB
    simp only [Int.mul_sub] at h2 h3
    omega
  · intro h
    let J := max 0 (max (W-K*(y-c)) (V-K*(Y-c)))
    have Hc : 0 ≤ K*c := Int.mul_nonneg hK hc
    have HA : 0 ≤ K*(y-c) := Int.mul_nonneg hK (by omega)
    have HB : 0 ≤ K*(Y-c) := Int.mul_nonneg hK (by omega)
    have h1 : 0 ≤ J ∧ J ≤ K*c := by
      dsimp [J]
      simp only [Int.mul_sub] at *
      omega
    have h2 : 0 ≤ W-J ∧ W-J ≤ K*(y-c) := by
      dsimp [J]
      simp only [Int.mul_sub] at *
      omega
    have h3 : 0 ≤ V-J ∧ V-J ≤ K*(Y-c) := by
      dsimp [J]
      simp only [Int.mul_sub] at *
      omega
    obtain ⟨C,hC⟩ := wordExists K c J hK hc h1.1 h1.2
    obtain ⟨A,hA⟩ := wordExists K (y-c) (W-J) hK (by omega) h2.1 h2.2
    obtain ⟨B,hB⟩ := wordExists K (Y-c) (V-J) hK (by omega) h3.1 h3.2
    exact ⟨J,C,A,B,hC,hA,hB⟩

def ceilDiv (x K : Int) : Int := -((-x)/K)

theorem ceilDiv_le_iff (x K n : Int) (hK : 0 < K) :
    ceilDiv x K ≤ n ↔ x ≤ n*K := by
  unfold ceilDiv
  rw [show -(-x/K) ≤ n ↔ -n ≤ -x/K by omega]
  rw [Int.le_ediv_iff_mul_le hK, Int.neg_mul]
  omega

def pCost (K dy dw : Int) : Int :=
  max (max 0 (-dy)) (max (ceilDiv (-dw) K) (ceilDiv (dw-K*dy) K))

def zCost (dz dy : Int) : Int := max (max 0 (-dz)) (max dy (dy+dz))

def distance (K dz dy dw : Int) : Int := pCost K dy dw + zCost dz dy

theorem pCost_le_iff (K dy dw p : Int) (hK : 0 < K) :
    pCost K dy dw ≤ p ↔ 0 ≤ p ∧ -dy ≤ p ∧ -dw ≤ K*p ∧ dw-K*dy ≤ K*p := by
  have h1 := ceilDiv_le_iff (-dw) K p hK
  have h2 := ceilDiv_le_iff (dw-K*dy) K p hK
  rw [Int.mul_comm p K] at h1 h2
  unfold pCost
  omega

theorem zCost_eq (dz dy : Int) :
    zCost dz dy = max (max 0 (-dz)) (dy+max 0 dz) := by
  unfold zCost
  omega

-- Realized residual words at threshold N, not just a scalar relaxation.
-- The zero-coordinate common multiplicity is min z Z, with left and right
-- residual counts max(0,z-Z), max(0,Z-z) respectively.
def ResidualEdge (K z Z y Y W V N : Int) : Prop :=
  ∃ c J C A B, 0 ≤ c ∧ c ≤ y ∧ c ≤ Y ∧
    Word K c J C ∧ Word K (y-c) (W-J) A ∧ Word K (Y-c) (V-J) B ∧
    y-c+max 0 (z-Z) ≤ N ∧ Y-c+max 0 (Z-z) ≤ N

theorem exactDistance (K z Z y Y W V N : Int) (hK : 0 < K)
    (hy : 0 ≤ y) (hY : 0 ≤ Y)
    (hw : 0 ≤ W) (hwu : W ≤ K*y) (hv : 0 ≤ V) (hvu : V ≤ K*Y) :
    ResidualEdge K z Z y Y W V N ↔ distance K (Z-z) (Y-y) (V-W) ≤ N := by
  let dy := Y-y
  let dw := V-W
  let dz := Z-z
  let p := pCost K dy dw
  have hp := (pCost_le_iff K dy dw p hK).mp (Int.le_refl p)
  have hpy : p ≤ y := by
    apply (pCost_le_iff K dy dw y hK).mpr
    dsimp [dy,dw]
    simp only [Int.mul_sub]
    omega
  have hz := zCost_eq dz dy
  change ResidualEdge K z Z y Y W V N ↔ p+zCost dz dy ≤ N
  constructor
  · rintro ⟨c,J,C,A,B,hc,hcy,hcY,hC,hA,hB,hL,hR⟩
    have hcommon := (commonWordsIff K y Y W V c (by omega) hc hcy hcY hw hwu hv hvu).mp
      ⟨J,C,A,B,hC,hA,hB⟩
    have hp' : p ≤ y-c := by
      apply (pCost_le_iff K dy dw (y-c) hK).mpr
      dsimp [dy,dw]
      simp only [Int.mul_sub]
      omega
    rw [hz]
    dsimp [dy,dz]
    omega
  · intro H
    let c := y-p
    have hc : 0 ≤ c := by dsimp [c]; omega
    have hcy : c ≤ y := by dsimp [c]; omega
    have hcY : c ≤ Y := by dsimp [c]; dsimp [dy] at hp; omega
    have hh : K*c ≤ V-W+K*y ∧ K*c ≤ W-V+K*Y := by
      dsimp [c]
      dsimp [dy,dw] at hp
      simp only [Int.mul_sub] at hp ⊢
      omega
    obtain ⟨J,C,A,B,hC,hA,hB⟩ :=
      (commonWordsIff K y Y W V c (by omega) hc hcy hcY hw hwu hv hvu).mpr hh
    refine ⟨c,J,C,A,B,hc,hcy,hcY,hC,hA,hB,?_,?_⟩
    all_goals rw [hz] at H; dsimp [dy,dz] at H; dsimp [c]; omega

theorem displacementBound (K dz dy dw N : Int) (hK : 0 < K)
    (h : distance K dz dy dw ≤ N) : -N ≤ dz ∧ dz ≤ N ∧ -N ≤ dy ∧ dy ≤ N := by
  have hp := (pCost_le_iff K dy dw (pCost K dy dw) hK).mp (Int.le_refl _)
  unfold distance zCost at h
  omega

-- Colored terms use three nonnegative coordinates and one position residue.
structure Term where
  z : Int
  p : Int
  q : Int
  r : Int
  deriving DecidableEq

def eps (r : Int) : Int := if r = 0 then 0 else 1

def count (t : Term) : Int := t.p+t.q+eps t.r

def positionSum (K : Int) (t : Term) : Int := K*t.p+t.r

def valid (K : Int) (t : Term) : Prop :=
  0 ≤ t.z ∧ 0 ≤ t.p ∧ 0 ≤ t.q ∧ 0 ≤ t.r ∧ t.r < K

def canon (K z y W : Int) : Term :=
  ⟨z,W/K,y-W/K-eps (W%K),W%K⟩

theorem canonCorrect (K z y W : Int) (hK : 0 < K) (hz : 0 ≤ z)
    (_hy : 0 ≤ y) (hW : 0 ≤ W) (hu : W ≤ K*y) :
    valid K (canon K z y W) ∧ (canon K z y W).z = z ∧
    count (canon K z y W) = y ∧ positionSum K (canon K z y W) = W := by
  have hr := Int.emod_nonneg W (by omega : K ≠ 0)
  have hr' := Int.emod_lt_of_pos W hK
  have hp := Int.ediv_nonneg hW (by omega : 0 ≤ K)
  have he := (Int.ediv_emod_unique (a:=W) (b:=K) (q:=W/K) (r:=W%K) hK).mp ⟨rfl,rfl⟩
  have h1 : W/K ≤ y := by
    apply Int.le_of_mul_le_mul_left _ hK
    omega
  have h2 : W%K ≠ 0 → W/K < y := by
    intro hn
    have H : W/K ≠ y := by
      intro eq
      rw [eq] at he
      omega
    omega
  dsimp [valid,canon,count,positionSum]
  unfold eps
  split <;> omega

theorem canonUnique (K : Int) (t : Term) (hK : 0 < K) (ht : valid K t) :
    canon K t.z (count t) (positionSum K t) = t := by
  obtain ⟨hz,hp,hq,hr,hr'⟩ := ht
  have H := (Int.ediv_emod_unique (a:=positionSum K t) (b:=K) (q:=t.p) (r:=t.r) hK).mpr
      ⟨by unfold positionSum; omega,hr,hr'⟩
  rcases t with ⟨z,p,q,r⟩
  simp only [canon,count,positionSum] at H ⊢
  simp [H.1,H.2]
  omega

def termWeight (a B b K : Int) (t : Term) : Int :=
  a*t.z+(B+K*b)*t.p+B*t.q+B*eps t.r+b*t.r

theorem canonWeight (a B b K : Int) (t : Term) :
    termWeight a B b K t = a*t.z+B*count t+b*positionSum K t := by
  unfold termWeight count positionSum
  simp only [Int.mul_add,Int.add_mul]
  grind

def translate (t : Term) (x y z : Int) : Term := ⟨t.z+x,t.p+y,t.q+z,t.r⟩

theorem translateWeight (a B b K : Int) (t : Term) (x y z : Int) :
    termWeight a B b K (translate t x y z) =
      termWeight a B b K t + a*x+(B+K*b)*y+B*z := by
  simp only [termWeight,translate,Int.mul_add]
  omega

theorem translateDifference (K : Int) (s t : Term) (x y z : Int) :
    (translate t x y z).z-(translate s x y z).z = t.z-s.z ∧
    count (translate t x y z)-count (translate s x y z) = count t-count s ∧
    positionSum K (translate t x y z)-positionSum K (translate s x y z) =
      positionSum K t-positionSum K s := by
  simp only [translate,count,positionSum,Int.mul_add]
  omega

-- Any two nonnegative coordinate triples differ by one minimal pair and
-- a common translation; the color coordinates are unchanged.
def minLeft (s t : Term) : Term :=
  ⟨max 0 (s.z-t.z),max 0 (s.p-t.p),max 0 (s.q-t.q),s.r⟩
def minRight (s t : Term) : Term := minLeft t s

theorem minimalPair (s t : Term) :
    translate (minLeft s t) (min s.z t.z) (min s.p t.p) (min s.q t.q) = s ∧
    translate (minRight s t) (min s.z t.z) (min s.p t.p) (min s.q t.q) = t := by
  rcases s with ⟨sz,sp,sq,sr⟩
  rcases t with ⟨tz,tp,tq,tr⟩
  simp [minLeft,minRight,translate]
  omega

theorem minimalPairValid (K : Int) (s t : Term) (hs : valid K s) (ht : valid K t) :
    valid K (minLeft s t) ∧ valid K (minRight s t) ∧
    0 ≤ min s.z t.z ∧ 0 ≤ min s.p t.p ∧ 0 ≤ min s.q t.q := by
  simp only [valid,minLeft,minRight] at *
  omega

-- Literal finite seed list. Each dz,dy is bounded by N; dw is uniquely
-- determined by the homogeneous value relation when b>0.
def seedLeft (K dz dy dw r : Int) : Term :=
  let r' := (r+dw)%K
  let dp := (r+dw)/K
  let dq := dy-dp-eps r'+eps r
  ⟨max 0 (-dz),max 0 (-dp),max 0 (-dq),r⟩

def seedRight (K dz dy dw r : Int) : Term :=
  let r' := (r+dw)%K
  let dp := (r+dw)/K
  let dq := dy-dp-eps r'+eps r
  ⟨max 0 dz,max 0 dp,max 0 dq,r'⟩

theorem seedValid (K dz dy dw r : Int) (hK : 0 < K) (hr : 0 ≤ r) (hr' : r < K) :
    valid K (seedLeft K dz dy dw r) ∧ valid K (seedRight K dz dy dw r) := by
  have h1 := Int.emod_nonneg (r+dw) (by omega : K ≠ 0)
  have h2 := Int.emod_lt_of_pos (r+dw) hK
  dsimp [seedLeft,seedRight,valid]
  omega

theorem seedDifference (K dz dy dw r : Int) (hK : 0 < K) :
    (seedRight K dz dy dw r).z-(seedLeft K dz dy dw r).z = dz ∧
    count (seedRight K dz dy dw r)-count (seedLeft K dz dy dw r) = dy ∧
    positionSum K (seedRight K dz dy dw r)-positionSum K (seedLeft K dz dy dw r) = dw := by
  have he := (Int.ediv_emod_unique (a:=r+dw) (b:=K) (q:=(r+dw)/K) (r:=(r+dw)%K) hK).mp ⟨rfl,rfl⟩
  dsimp [seedLeft,seedRight,count,positionSum]
  have hd : max 0 ((r+dw)/K)-max 0 (-((r+dw)/K)) = (r+dw)/K := by omega
  have he' : K*max 0 ((r+dw)/K)-K*max 0 (-((r+dw)/K)) = K*((r+dw)/K) := by
    rw [← Int.mul_sub,hd]
  omega

theorem seedsAreMinimal (K : Int) (s t : Term) (hK : 0 < K)
    (hs : valid K s) (ht : valid K t) :
    let dz := t.z-s.z
    let dy := count t-count s
    let dw := positionSum K t-positionSum K s
    minLeft s t = seedLeft K dz dy dw s.r ∧ minRight s t = seedRight K dz dy dw s.r := by
  dsimp only
  have H := (Int.ediv_emod_unique (a:=s.r+(positionSum K t-positionSum K s)) (b:=K)
    (q:=t.p-s.p) (r:=t.r) hK).mpr
    ⟨by unfold positionSum; rw [Int.mul_sub]; omega,ht.2.2.2.1,ht.2.2.2.2⟩
  rcases s with ⟨sz,sp,sq,sr⟩
  rcases t with ⟨tz,tp,tq,tr⟩
  dsimp [seedLeft,seedRight,minLeft,minRight,count,positionSum] at H ⊢
  rw [H.1,H.2]
  have hq : tp+tq+eps tr-(sp+sq+eps sr)-(tp-sp)-eps tr+eps sr = tq-sq := by omega
  have hz : -(tz-sz) = sz-tz := by omega
  have hp : -(tp-sp) = sp-tp := by omega
  have hq' : -(tq-sq) = sq-tq := by omega
  simp [hq,hz,hp,hq']

def Edge (a B b K N : Int) (s t : Term) : Prop :=
  valid K s ∧ valid K t ∧ termWeight a B b K s = termWeight a B b K t ∧
    distance K (t.z-s.z) (count t-count s) (positionSum K t-positionSum K s) ≤ N

def Seed (a B b K N dz dy dw r : Int) : Prop :=
  -N ≤ dz ∧ dz ≤ N ∧ -N ≤ dy ∧ dy ≤ N ∧ 0 ≤ r ∧ r < K ∧
    a*dz+B*dy+b*dw = 0 ∧ distance K dz dy dw ≤ N

-- Exact edge equivalence with the finite seed list and nonnegative translates.
-- Self-edges are harmless and included in this specification.
theorem edgeSeedIff (a B b K N : Int) (s t : Term) (hK : 0 < K) :
    Edge a B b K N s t ↔
    ∃ dz dy dw r x y z, Seed a B b K N dz dy dw r ∧
      0 ≤ x ∧ 0 ≤ y ∧ 0 ≤ z ∧
      s = translate (seedLeft K dz dy dw r) x y z ∧
      t = translate (seedRight K dz dy dw r) x y z := by
  constructor
  · rintro ⟨hs,ht,hw,hd⟩
    have hb := displacementBound K _ _ _ N hK hd
    have H := seedsAreMinimal K s t hK hs ht
    have Hm := minimalPair s t
    have Hv := minimalPairValid K s t hs ht
    refine ⟨t.z-s.z,count t-count s,positionSum K t-positionSum K s,s.r,
      min s.z t.z,min s.p t.p,min s.q t.q,?_,Hv.2.2.1,Hv.2.2.2.1,Hv.2.2.2.2,?_,?_⟩
    · refine ⟨hb.1,hb.2.1,hb.2.2.1,hb.2.2.2,hs.2.2.2.1,hs.2.2.2.2,?_,hd⟩
      rw [canonWeight,canonWeight] at hw
      simp only [Int.mul_sub]
      omega
    · rw [← H.1,Hm.1]
    · rw [← H.2,Hm.2]
  · rintro ⟨dz,dy,dw,r,x,y,z,hseed,hx,hy,hz,rfl,rfl⟩
    obtain ⟨_,_,_,_,hr,hr',hw,hd⟩ := hseed
    have Hv := seedValid K dz dy dw r hK hr hr'
    have Hd := seedDifference K dz dy dw r hK
    have Ht := translateDifference K (seedLeft K dz dy dw r) (seedRight K dz dy dw r) x y z
    refine ⟨?_,?_,?_,?_⟩
    · dsimp [valid,translate] at Hv ⊢
      omega
    · dsimp [valid,translate] at Hv ⊢
      omega
    · rw [translateWeight,translateWeight,canonWeight,canonWeight]
      have H1 : a*((seedRight K dz dy dw r).z-(seedLeft K dz dy dw r).z)+
          B*(count (seedRight K dz dy dw r)-count (seedLeft K dz dy dw r))+
          b*(positionSum K (seedRight K dz dy dw r)-positionSum K (seedLeft K dz dy dw r)) = 0 := by
        rw [Hd.1,Hd.2.1,Hd.2.2,hw]
      simp only [Int.mul_sub] at H1
      omega
    · rw [Ht.1,Ht.2.1,Ht.2.2,Hd.1,Hd.2.1,Hd.2.2]
      exact hd

theorem seedDwUnique (a B b dz dy dw : Int) (hb : 0 < b)
    (h : a*dz+B*dy+b*dw=0) : (-a*dz-B*dy)/b = dw := by
  have H := (Int.ediv_emod_unique (a:= -a*dz-B*dy) (b:=b) (q:=dw) (r:=0) hb).mpr
    ⟨by rw [Int.neg_mul]; omega,by omega,by omega⟩
  exact H.1

#print axioms wordExists
#print axioms commonWordsIff
#print axioms exactDistance
#print axioms displacementBound
#print axioms canonCorrect
#print axioms canonUnique
#print axioms canonWeight
#print axioms translateWeight
#print axioms translateDifference
#print axioms minimalPair
#print axioms minimalPairValid
#print axioms seedValid
#print axioms seedDifference
#print axioms seedsAreMinimal
#print axioms edgeSeedIff
#print axioms seedDwUnique

end ColoredSpectrum21
