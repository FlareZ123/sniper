import EvenRatioXray48

namespace IntegerRatioXray48
open AllEvenXray48 EvenRatioXray48

-- Number of nonnegative integers of parity r below z, for r=0 or 1.
def halfCount (z r : Int) : Int := (z+1-r)/2

theorem halfCount_spec (z r w : Int) (hr : r=0 ∨ r=1) :
    w < halfCount z r ↔ 2*w+r < z := by
  rcases hr with h|h <;> simp [halfCount,h] <;> omega

theorem half_range (L A G e j : Int) (Y S : Int → Int)
    (h : Good L A G e Y S) (hj : 0 ≤ j ∧ j<L) (hpar : (L+e)%2=1) :
    Y j % 2 = if j%2=0 then 1-L%2 else L%2 := by
  have hh := h.1 j hj
  split <;> omega

-- Exact parity split of the two allowed intervals.
theorem parity_range (L A G r w : Int) (hr : r=0 ∨ r=1) :
    inY L A G (2*w+r) ↔
    (0 ≤ w ∧ w<halfCount A r) ∨
    (halfCount (A+G) r ≤ w ∧ w<halfCount (L+G) r) := by
  unfold inY
  have hA := halfCount_spec A r w hr
  have hB := halfCount_spec (A+G) r w hr
  have hN := halfCount_spec (L+G) r w hr
  omega

-- Split low ranks by the parity of the index; the two high-coordinate
-- intervals left behind consist of one hole and one terminal interval.
def lowA (L : Int) (Y : Int → Int) (j : Int) : Int :=
  if j%2=0 then j/2 else (L+1)/2+Y j/2

def lowB (L : Int) (Y : Int → Int) (j : Int) : Int :=
  if j%2=0 then L/2+Y j/2 else j/2

def holeA (L A : Int) : Int := (L+1)/2 + halfCount A (L%2)
def holeB (L A : Int) : Int := L/2 + halfCount A (1-L%2)
def endA (L A G : Int) : Int := (L+1)/2 + halfCount (A+G) (L%2)
def endB (L A G : Int) : Int := L/2 + halfCount (A+G) (1-L%2)
def topA (L G : Int) : Int := (L+1)/2 + halfCount (L+G) (L%2)
def topB (L G : Int) : Int := L/2 + halfCount (L+G) (1-L%2)

def lowUsed (h q t x : Int) : Prop := (0≤x ∧ x<h) ∨ (q≤x ∧ x<t)
def highUsed (h q t n x : Int) : Prop := (h≤x ∧ x<q) ∨ (t≤x ∧ x<n)

-- All interval orderings and parity-specific lengths. The two high pairs
-- start at successive sums, with the longer progression starting first.
theorem high_lengths (L A G : Int) (hL : 0≤L) (hA : 0≤A ∧ A≤L)
    (hG : 0≤G) (hpar : (L+G+A)%2=1) :
    let n := L+G
    let b := (n-1+A)/2
    let hA0 := holeA L A
    let hB0 := holeB L A
    let aEnd := endA L A G
    let bEnd := endB L A G
    let aTop := topA L G
    let bTop := topB L G
    (0≤hA0 ∧ hA0≤aEnd ∧ aEnd≤aTop ∧ aTop≤n) ∧
    (0≤hB0 ∧ hB0≤bEnd ∧ bEnd≤bTop ∧ bTop≤n) ∧
    aEnd-hA0 = n-bTop ∧ bEnd-hB0 = n-aTop ∧
    (hA0+bTop = L+b ∧ hB0+aTop = L+b+1 ∧ aEnd-hA0=(G+1)/2 ∧ bEnd-hB0=G/2 ∨
     hB0+aTop = L+b ∧ hA0+bTop = L+b+1 ∧ bEnd-hB0=(G+1)/2 ∧ aEnd-hA0=G/2) := by
  simp only [holeA,holeB,endA,endB,topA,topB,halfCount]
  omega

theorem low_sum (L A G e : Int) (Y S : Int → Int) (h : Good L A G e Y S)
    (hpar : (L+e)%2=1) (j : Int) (hj : 0≤j ∧ j<L) :
    lowA L Y j + lowB L Y j = (L+e-1)/2 + S j := by
  have hh := h.1 j hj
  simp only [lowA,lowB]
  split <;> omega


theorem lowA_range (L A G e : Int) (Y S : Int → Int) (h : Good L A G e Y S)
    (hA : 0≤A) (hpar : (L+e)%2=1) (j : Int) (hj : 0≤j ∧ j<L) :
    lowUsed (holeA L A) (endA L A G) (topA L G) (lowA L Y j) := by
  have hh := h.1 j hj
  have hy := half_range L A G e j Y S h hj hpar
  by_cases hp : j%2=0
  · simp [lowA,hp,lowUsed,holeA,halfCount]
    omega
  · simp [hp] at hy
    have hr : L%2=0 ∨ L%2=1 := by omega
    have hz : Y j=2*(Y j/2)+L%2 := by omega
    have hw := (parity_range L A G (L%2) (Y j/2) hr).mp (hz ▸ hh.1)
    simp [lowA,hp,lowUsed,holeA,endA,topA]
    omega

theorem lowB_range (L A G e : Int) (Y S : Int → Int) (h : Good L A G e Y S)
    (hA : 0≤A) (hpar : (L+e)%2=1) (j : Int) (hj : 0≤j ∧ j<L) :
    lowUsed (holeB L A) (endB L A G) (topB L G) (lowB L Y j) := by
  have hh := h.1 j hj
  have hy := half_range L A G e j Y S h hj hpar
  by_cases hp : j%2=0
  · simp [hp] at hy
    have hr : 1-L%2=0 ∨ 1-L%2=1 := by omega
    have hz : Y j=2*(Y j/2)+(1-L%2) := by omega
    have hw := (parity_range L A G (1-L%2) (Y j/2) hr).mp (hz ▸ hh.1)
    simp [lowB,hp,lowUsed,holeB,endB,topB]
    omega
  · simp [lowB,hp,lowUsed,holeB,halfCount]
    omega


theorem lowA_surj (L A G e : Int) (Y S : Int → Int) (h : Good L A G e Y S)
    (hA : 0≤A) (hG : 0≤G) (hpar : (L+e)%2=1) (x : Int)
    (hx : lowUsed (holeA L A) (endA L A G) (topA L G) x) :
    ∃ j, (0≤j ∧ j<L) ∧ lowA L Y j=x := by
  by_cases hp : x<(L+1)/2
  · refine ⟨2*x,?_⟩
    simp [lowA]
    unfold lowUsed at hx
    unfold endA topA at hx
    have hG0 : 0≤halfCount (A+G) (L%2) := by unfold halfCount; omega
    omega
  · let w := x-(L+1)/2
    have hr : L%2=0 ∨ L%2=1 := by omega
    have hy : inY L A G (2*w+L%2) := by
      apply (parity_range L A G (L%2) w hr).mpr
      unfold lowUsed holeA endA topA at hx
      dsimp [w]
      omega
    obtain ⟨j,hj,hjy⟩ := h.2.1 (2*w+L%2) hy
    have hodd : ¬ j%2=0 := by
      intro hz
      have hh := half_range L A G e j Y S h hj hpar
      simp [hz,hjy] at hh
      omega
    refine ⟨j,hj,?_⟩
    simp [lowA,hodd,hjy,w]
    omega

theorem lowB_surj (L A G e : Int) (Y S : Int → Int) (h : Good L A G e Y S)
    (hA : 0≤A) (hG : 0≤G) (hpar : (L+e)%2=1) (x : Int)
    (hx : lowUsed (holeB L A) (endB L A G) (topB L G) x) :
    ∃ j, (0≤j ∧ j<L) ∧ lowB L Y j=x := by
  by_cases hp : x<L/2
  · refine ⟨2*x+1,?_⟩
    simp [lowB]
    unfold lowUsed at hx
    unfold endB topB at hx
    have hG0 : 0≤halfCount (A+G) (1-L%2) := by unfold halfCount; omega
    omega
  · let w := x-L/2
    have hr : 1-L%2=0 ∨ 1-L%2=1 := by omega
    have hy : inY L A G (2*w+(1-L%2)) := by
      apply (parity_range L A G (1-L%2) w hr).mpr
      unfold lowUsed holeB endB topB at hx
      dsimp [w]
      omega
    obtain ⟨j,hj,hjy⟩ := h.2.1 (2*w+(1-L%2)) hy
    have heven : j%2=0 := by
      have hh := half_range L A G e j Y S h hj hpar
      by_cases hz : j%2=0
      · exact hz
      · simp [hz,hjy] at hh
        omega
    refine ⟨j,hj,?_⟩
    simp [lowB,heven,hjy,w]
    omega


-- Given the two complementary holes and tails, pair increasing ranks crosswise.
def highA (L A G : Int) (i : Int) : Int :=
  if i<endA L A G-holeA L A then holeA L A+i else
    topA L G+i-(endA L A G-holeA L A)
def highB (L A G : Int) (i : Int) : Int :=
  if i<endA L A G-holeA L A then topB L G+i else
    holeB L A+i-(endA L A G-holeA L A)

def fullA (L A G : Int) (Y : Int → Int) (j : Int) : Int :=
  if j<L then lowA L Y j else highA L A G (j-L)
def fullB (L A G : Int) (Y : Int → Int) (j : Int) : Int :=
  if j<L then lowB L Y j else highB L A G (j-L)
def fullT (L A G : Int) (S : Int → Int) (j : Int) : Int :=
  if j<L then S j else highA L A G (j-L)+highB L A G (j-L)-(L+G-1+A)/2

theorem high_range (L A G : Int) (hL : 0≤L) (hA : 0≤A ∧ A≤L)
    (hG : 0≤G) (hpar : (L+G+A)%2=1) (i : Int) (hi : 0≤i ∧ i<G) :
    highUsed (holeA L A) (endA L A G) (topA L G) (L+G) (highA L A G i) ∧
    highUsed (holeB L A) (endB L A G) (topB L G) (L+G) (highB L A G i) ∧
    L ≤ highA L A G i+highB L A G i-(L+G-1+A)/2 ∧
    highA L A G i+highB L A G i-(L+G-1+A)/2 < L+G := by
  have hh := high_lengths L A G hL hA hG hpar
  dsimp only at hh
  simp only [highA,highB,highUsed]
  split <;> omega

theorem highA_surj (L A G : Int) (hL : 0≤L) (hA : 0≤A ∧ A≤L)
    (hG : 0≤G) (hpar : (L+G+A)%2=1) (x : Int)
    (hx : highUsed (holeA L A) (endA L A G) (topA L G) (L+G) x) :
    ∃ i, (0≤i ∧ i<G) ∧ highA L A G i=x := by
  have hh := high_lengths L A G hL hA hG hpar
  dsimp only at hh
  rcases hx with hx|hx
  · refine ⟨x-holeA L A,?_⟩
    have hp : x-holeA L A < endA L A G-holeA L A := by omega
    simp [highA,hp]
    omega
  · refine ⟨x-topA L G+endA L A G-holeA L A,?_⟩
    have hp : ¬ x-topA L G+endA L A G-holeA L A < endA L A G-holeA L A := by omega
    simp [highA,hp]
    omega

theorem highB_surj (L A G : Int) (hL : 0≤L) (hA : 0≤A ∧ A≤L)
    (hG : 0≤G) (hpar : (L+G+A)%2=1) (x : Int)
    (hx : highUsed (holeB L A) (endB L A G) (topB L G) (L+G) x) :
    ∃ i, (0≤i ∧ i<G) ∧ highB L A G i=x := by
  have hh := high_lengths L A G hL hA hG hpar
  dsimp only at hh
  rcases hx with hx|hx
  · refine ⟨x-holeB L A+endA L A G-holeA L A,?_⟩
    have hp : ¬ x-holeB L A+endA L A G-holeA L A < endA L A G-holeA L A := by omega
    simp [highB,hp]
    omega
  · refine ⟨x-topB L G,?_⟩
    have hp : x-topB L G < endA L A G-holeA L A := by omega
    simp [highB,hp]
    omega

theorem highT_surj (L A G : Int) (hL : 0≤L) (hA : 0≤A ∧ A≤L)
    (hG : 0≤G) (hpar : (L+G+A)%2=1) (x : Int)
    (hx : L≤x ∧ x<L+G) :
    ∃ i, (0≤i ∧ i<G) ∧ highA L A G i+highB L A G i-(L+G-1+A)/2=x := by
  have hh := high_lengths L A G hL hA hG hpar
  dsimp only at hh
  obtain ⟨_,_,_,_,hc⟩ := hh
  rcases hc with hc|hc
  · by_cases hp : (x-L)%2=0
    · refine ⟨(x-L)/2,?_⟩
      have hn : (x-L)/2 < endA L A G-holeA L A := by omega
      simp [highA,highB,hn]
      omega
    · refine ⟨(x-L)/2+endA L A G-holeA L A,?_⟩
      have hn : ¬ (x-L)/2+endA L A G-holeA L A < endA L A G-holeA L A := by omega
      simp [highA,highB,hn]
      omega
  · by_cases hp : (x-L)%2=0
    · refine ⟨(x-L)/2+endA L A G-holeA L A,?_⟩
      have hn : ¬ (x-L)/2+endA L A G-holeA L A < endA L A G-holeA L A := by omega
      simp [highA,highB,hn]
      omega
    · refine ⟨(x-L)/2,?_⟩
      have hn : (x-L)/2 < endA L A G-holeA L A := by omega
      simp [highA,highB,hn]
      omega


-- A general reduction: any one-hole matching of the specified parity
-- gives a two-level X-ray. No divisibility of L by G is used here.
theorem one_hole_to_xray (L A G e : Int) (hL : 0≤L) (hA : 0≤A ∧ A≤L)
    (hG : 0≤G) (he : (L+e)%2=1) (ha : (L+G+A)%2=1)
    (Y S : Int → Int) (h : Good L A G e Y S) :
    XRay (L+G) L ((L+e-1)/2) ((L+G-1+A)/2)
      (fullA L A G Y) (fullB L A G Y) (fullT L A G S) := by
  have hh := high_lengths L A G hL hA hG ha
  dsimp only at hh
  constructor
  · intro j hj
    by_cases hp : j<L
    · have hJ : 0≤j ∧ j<L := by omega
      have hRa := lowA_range L A G e Y S h hA.1 he j hJ
      have hRb := lowB_range L A G e Y S h hA.1 he j hJ
      have hSum := low_sum L A G e Y S h he j hJ
      have hS := (h.1 j hJ).2.1
      have hT : S j<L := hS.2
      simp [fullA,fullB,fullT,hp,hT]
      unfold lowUsed at hRa hRb
      omega
    · have hJ : 0≤j-L ∧ j-L<G := by omega
      have hR := high_range L A G hL hA hG ha (j-L) hJ
      unfold highUsed at hR
      have hT : ¬ highA L A G (j-L)+highB L A G (j-L)-(L+G-1+A)/2<L := by omega
      simp [fullA,fullB,fullT,hp,hT]
      omega
  constructor
  · intro x hx
    by_cases hp : lowUsed (holeA L A) (endA L A G) (topA L G) x
    · obtain ⟨j,hj,hjx⟩ := lowA_surj L A G e Y S h hA.1 hG he x hp
      exact ⟨j,by omega,by simp [fullA,hj.2,hjx]⟩
    · have hHigh : highUsed (holeA L A) (endA L A G) (topA L G) (L+G) x := by
        unfold lowUsed at hp; unfold highUsed; omega
      obtain ⟨i,hi,hix⟩ := highA_surj L A G hL hA hG ha x hHigh
      refine ⟨L+i,by omega,?_⟩
      have hn : ¬ L+i<L := by omega
      have hz : L+i-L=i := by omega
      simp [fullA,hn,hz,hix]
  constructor
  · intro x hx
    by_cases hp : lowUsed (holeB L A) (endB L A G) (topB L G) x
    · obtain ⟨j,hj,hjx⟩ := lowB_surj L A G e Y S h hA.1 hG he x hp
      exact ⟨j,by omega,by simp [fullB,hj.2,hjx]⟩
    · have hHigh : highUsed (holeB L A) (endB L A G) (topB L G) (L+G) x := by
        unfold lowUsed at hp; unfold highUsed; omega
      obtain ⟨i,hi,hix⟩ := highB_surj L A G hL hA hG ha x hHigh
      refine ⟨L+i,by omega,?_⟩
      have hn : ¬ L+i<L := by omega
      have hz : L+i-L=i := by omega
      simp [fullB,hn,hz,hix]
  · intro x hx
    by_cases hp : x<L
    · obtain ⟨j,hj,hjx⟩ := h.2.2 x (by omega)
      exact ⟨j,by omega,by simp [fullT,hj.2,hjx]⟩
    · obtain ⟨i,hi,hix⟩ := highT_surj L A G hL hA hG ha x (by omega)
      refine ⟨L+i,by omega,?_⟩
      have hn : ¬ L+i<L := by omega
      have hz : L+i-L=i := by omega
      simp [fullT,hn,hz,hix]

-- For p:1 the required one-hole matching is supplied by the integer-k theorem.
-- u is twice the centered low-score decrement; 0<=u<=g is exactly Landau.
theorem all_integer_ratio (p : Nat) (g u : Int) (hu : 0≤u ∧ u≤g)
    (ha : ((p:Int)*g+g-u)%2=1) (hb : ((p:Int)*g+g+(p:Int)*u)%2=1) :
    let L := (p:Int)*g
    let n := L+g
    ∃ P Q T : Int → Int, XRay n L ((n-1-u)/2) ((n-1+(p:Int)*u)/2) P Q T := by
  let L : Int := (p:Int)*g
  let A : Int := (p:Int)*u
  have hp : 0≤(p:Int) := by omega
  have hg : 0≤g := by omega
  have hL : 0≤L := Int.mul_nonneg hp hg
  have hA : 0≤A ∧ A≤L := ⟨Int.mul_nonneg hp hu.1,Int.mul_le_mul_of_nonneg_left hu.2 hp⟩
  obtain ⟨Y,S,h⟩ := middle_exists p (g-u) u (by omega) hu.1
  have hEq : g-u+u=g := by omega
  rw [hEq] at h
  have he : (L+(g-u))%2=1 := by dsimp [L]; omega
  have hpar : (L+g+A)%2=1 := hb
  refine ⟨fullA L A g Y,fullB L A g Y,fullT L A g S,?_⟩
  have hR := one_hole_to_xray L A g (g-u) hL hA hg he hpar Y S h
  have hScore : (L+(g-u)-1)/2=(L+g-1-u)/2 := by omega
  rw [hScore] at hR
  exact hR

#print axioms one_hole_to_xray
#print axioms all_integer_ratio

-- A finite certificate of subtractive Euclidean termination within d steps.
inductive Budget : Nat → Int → Int → Prop where
  | zeroLeft (d : Nat) (w : Int) : Budget d 0 w
  | zeroRight (d : Nat) (v : Int) : Budget d v 0
  | left (d : Nat) (v w : Int) (h : w≤v) : Budget d (v-w) w → Budget (d+1) v w
  | right (d : Nat) (v w : Int) (h : v≤w) : Budget d v (w-v) → Budget (d+1) v w

theorem general_middle (d : Nat) (v w : Int) (h : Budget d v w)
    (hv : 0≤v) (hw : 0≤w) (p q : Int) (hq : 0≤q) (hp : (d:Int)*q≤p) :
    ∃ Y S : Int → Int, Good (p*(v+w)) (p*w) (q*(v+w)) (q*v) Y S := by
  induction h generalizing p q with
  | zeroLeft d w =>
    have hp0 : 0≤p := Int.le_trans (Int.mul_nonneg (by omega) hq) hp
    have H0 : 0≤p*w := Int.mul_nonneg hp0 hw
    have G0 : 0≤q*w := Int.mul_nonneg hq hw
    refine ⟨fun j=>j,fun j=>j,?_⟩
    simp only [Int.zero_add,Int.mul_zero,Good,inY]
    constructor
    · intro j hj; omega
    constructor
    · intro y hy; exact ⟨y,by omega,rfl⟩
    · intro s hs; exact ⟨s,hs,rfl⟩
  | zeroRight d v =>
    have hp0 : 0≤p := Int.le_trans (Int.mul_nonneg (by omega) hq) hp
    have H0 : 0≤p*v := Int.mul_nonneg hp0 hv
    have G0 : 0≤q*v := Int.mul_nonneg hq hv
    refine ⟨fun j=>q*v+j,fun j=>j,?_⟩
    simp only [Int.add_zero,Int.mul_zero,Int.zero_add,Good,inY]
    constructor
    · intro j hj; omega
    constructor
    · intro y hy; refine ⟨y-q*v,?_⟩; omega
    · intro s hs; exact ⟨s,hs,rfl⟩
  | left d v w hle h ih =>
    have hp1 : (d:Int)*q≤p-q := by rw [Int.natCast_succ,Int.add_mul,Int.one_mul] at hp; omega
    have hp0 : 0≤p-q := Int.le_trans (Int.mul_nonneg (by omega) hq) hp1
    have hp2 : 0≤p := by omega
    obtain ⟨Y,S,hh⟩ := ih (by omega) hw (p-q) q hq hp1
    have hz : v-w+w=v := by omega
    rw [hz] at hh
    have hD : 0≤(p-q)*w := Int.mul_nonneg hp0 hw
    have hH : (p-q)*w≤(p-q)*v := Int.mul_le_mul_of_nonneg_left hle hp0
    have hA : 0≤p*w := Int.mul_nonneg hp2 hw
    have he : 0≤q*v := Int.mul_nonneg hq hv
    have hf : 0≤q*w := Int.mul_nonneg hq hw
    have hsub : (p-q)*w+q*w=p*w := by simp [Int.sub_mul]
    have hz1 : q*(v-w)=q*v-q*w := by rw [Int.mul_sub]
    rw [hz1] at hh
    have hext := extend ((p-q)*v) (p*w) ((p-q)*w) (q*v) (q*w) hA hD hH he hf hsub Y S hh
    have heq : (p-q)*v+q*v+p*w=p*(v+w) := by simp [Int.sub_mul,Int.mul_add]
    rw [heq,←Int.mul_add] at hext
    exact ⟨_,_,hext⟩
  | right d v w hle h ih =>
    have hp1 : (d:Int)*q≤p-q := by rw [Int.natCast_succ,Int.add_mul,Int.one_mul] at hp; omega
    have hp0 : 0≤p-q := Int.le_trans (Int.mul_nonneg (by omega) hq) hp1
    have hp2 : 0≤p := by omega
    obtain ⟨Y,S,hh⟩ := ih hv (by omega) (p-q) q hq hp1
    have hz : v+(w-v)=w := by omega
    rw [hz] at hh
    have hLow : (p-q)*w-(p-q)*v=(p-q)*(w-v) := by rw [Int.mul_sub]
    have hD : 0≤(p-q)*v := Int.mul_nonneg hp0 hv
    have hH : (p-q)*v≤(p-q)*w := Int.mul_le_mul_of_nonneg_left hle hp0
    have hqv : 0≤q*v := Int.mul_nonneg hq hv
    have hqw : 0≤q*w := Int.mul_nonneg hq hw
    have hh1 : Good ((p-q)*w) ((p-q)*w-(p-q)*v) (q*v+q*(w-v)) (q*v) Y S := by rw [hLow,←Int.mul_add,hz]; exact hh
    have hR := reflect ((p-q)*w) ((p-q)*v) (q*(w-v)) (q*v) hD hH Y S
      (by rw [Int.add_comm (q*(w-v)) (q*v)]; exact hh1)
    have hG : q*(w-v)+q*v=q*w := by simp [Int.mul_sub]
    rw [hG,Int.mul_sub] at hR
    have hA : 0≤p*v := Int.mul_nonneg hp2 hv
    have hsub : (p-q)*v+q*v=p*v := by simp [Int.sub_mul]
    have hext := extend ((p-q)*w) (p*v) ((p-q)*v) (q*w) (q*v) hA hD hH hqw hqv hsub _ _ hR
    have heq : (p-q)*w+q*w+p*v=p*(v+w) := by simp [Int.sub_mul,Int.mul_add]; omega
    rw [heq,←Int.mul_add,Int.add_comm w v] at hext
    have hA2 : 0≤p*w := Int.mul_nonneg hp2 hw
    have hH2 : p*w≤p*(v+w) := by rw [Int.mul_add]; have := Int.mul_nonneg hp2 hv; omega
    have hLow2 : p*(v+w)-p*w=p*v := by rw [Int.mul_add]; omega
    have hh2 : Good (p*(v+w)) (p*(v+w)-p*w) (q*v+q*w) (q*w)
      (extendY (p*v) (q*w) (q*v) (reflectY ((p-q)*w) (q*w) Y))
      (extendS (p*v) (q*w) (reflectS ((p-q)*w) S)) := by
      rw [hLow2,←Int.mul_add]
      exact hext
    have hfin := reflect (p*(v+w)) (p*w) (q*v) (q*w) hA2 hH2 _ _ hh2
    rw [←Int.mul_add] at hfin
    exact ⟨_,_,hfin⟩

#print axioms general_middle
end IntegerRatioXray48
