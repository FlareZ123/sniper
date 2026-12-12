import Std

namespace GolombAdaptive25

/-- An abstract integer run-start function. The exact source run law is
    explicitly a hypothesis, and is used only at labels at least three. -/
def RunLaw (a S : Int → Int) : Prop :=
  ∀ x m : Int, 3 ≤ m → (m ≤ a x ↔ S m ≤ x)

/-- A one-step event fixes the actual boundary position. -/
theorem eventBoundary (a S : Int → Int) (law : RunLaw a S)
    (t : Int) (hm : 3 ≤ a (t+1)) (h : a (t+1) = a t+1) :
    S (a (t+1)) = t+1 := by
  have h1 := (law (t+1) (a (t+1)) hm).mp (Int.le_refl _)
  have h2 : t < S (a (t+1)) := by
    by_cases hn : t < S (a (t+1))
    · exact hn
    · have hl := (law t (a (t+1)) hm).mpr (by omega)
      omega
  omega

/-- Two consecutive events are separated by the intervening run length. -/
theorem eventGap (a S : Int → Int) (law : RunLaw a S)
    (p z : Int) (hm : 3 ≤ a (p+1))
    (hp : a (p+1)=a p+1) (hz : a (z+1)=a z+1)
    (hflat : a z=a (p+1)) :
    z-p = S (a (p+1)+1)-S (a (p+1)) := by
  have hp' := eventBoundary a S law p hm hp
  have hz' := eventBoundary a S law z (by omega) hz
  have he : a (z+1)=a (p+1)+1 := by omega
  rw [he] at hz'
  omega

/-- Telescoping bounded lengths on an arbitrary signed interval. -/
theorem offsetBounds (S : Int → Int) (m L U : Int) (k : Nat)
    (h : ∀ i : Nat, i<k → L ≤ S (m+(i : Int)+1)-S (m+i) ∧
      S (m+(i : Int)+1)-S (m+i) ≤ U) :
    (k : Int)*L ≤ S (m+k)-S m ∧ S (m+k)-S m ≤ (k : Int)*U := by
  induction k with
  | zero => simp
  | succ k ih =>
    have hb := ih (fun i hi => h i (by omega))
    have he := h k (by omega)
    simp only [Int.natCast_succ, Int.add_mul, Int.one_mul]
    have heq : m+((k : Int)+1)=m+k+1 := by omega
    rw [heq]
    omega

/-- The interval from the first to the last run has the v+1 upper bound
    and v-1 lower bound, including boundary endpoints. -/
theorem runCover (a S : Int → Int) (law : RunLaw a S)
    (x y m : Int) (v : Nat) (L U : Int)
    (hm : 3 ≤ m) (hv : 1 ≤ v) (hx : a x=m) (hy : a y=m+v)
    (h : ∀ i : Nat, i≤v → L ≤ S (m+(i : Int)+1)-S (m+i) ∧
      S (m+(i : Int)+1)-S (m+i) ≤ U) :
    ((v : Int)-1)*L ≤ y-x ∧ y-x ≤ ((v : Int)+1)*U := by
  have hx0 := (law x m hm).mp (by omega)
  have hx1 : x < S (m+1) := by
    by_cases hn : x < S (m+1)
    · exact hn
    · have hh := (law x (m+1) (by omega)).mpr (by omega)
      omega
  have hy0 := (law y (m+v) (by omega)).mp (by omega)
  have hy1 : y < S (m+(v : Int)+1) := by
    by_cases hn : y < S (m+(v : Int)+1)
    · exact hn
    · have hh := (law y (m+(v : Int)+1) (by omega)).mpr (by omega)
      omega
  have hu := (offsetBounds S m L U (v+1) (fun i hi => h i (by omega))).2
  simp only [Int.natCast_succ] at hu
  have eqU : m+((v : Int)+1)=m+v+1 := by omega
  rw [eqU] at hu
  have hl := (offsetBounds S (m+1) L U (v-1) (fun i hi => by
    have hh := h (i+1) (by omega)
    simp only [Int.natCast_succ] at hh
    have e1 : m+1+(i : Int)=m+((i : Int)+1) := by omega
    rw [e1]
    exact hh)).1
  have e : ((v-1 : Nat) : Int)=(v : Int)-1 := by omega
  rw [e] at hl
  have e2 : m+1+((v : Int)-1)=m+v := by omega
  rw [e2] at hl
  omega

/-- Difference of two nonnegative increment counts has no factor of two. -/
theorem variationFromCounts (A B C D H : Int)
    (hp : 0 ≤ A-B ∧ A-B ≤ H) (hq : 0 ≤ C-D ∧ C-D ≤ H) :
    -H ≤ (A-C)-(B-D) ∧ (A-C)-(B-D) ≤ H := by omega

/-- Signed offsets are exact and close to linear if every intervening
    length is within J of v. -/
theorem positiveOffset (S : Int → Int) (c v J : Int) (b : Nat)
    (h : ∀ i : Nat, i<b → v-J ≤ S (c+(i : Int)+1)-S (c+i) ∧
      S (c+(i : Int)+1)-S (c+i) ≤ v+J) :
    v*(b : Int)-J*(b : Int) ≤ S (c+b)-S c ∧
    S (c+b)-S c ≤ v*(b : Int)+J*(b : Int) := by
  have hh := offsetBounds S c (v-J) (v+J) b h
  simp only [Int.mul_sub, Int.mul_add] at hh
  simpa only [Int.mul_comm] using hh

theorem negativeOffset (S : Int → Int) (c v J : Int) (b : Nat)
    (h : ∀ i : Nat, i<b → v-J ≤ S (c-(i : Int))-S (c-i-1) ∧
      S (c-(i : Int))-S (c-i-1) ≤ v+J) :
    -(v*(b : Int))-J*(b : Int) ≤ S (c-b)-S c ∧
    S (c-b)-S c ≤ -(v*(b : Int))+J*(b : Int) := by
  let R : Int → Int := fun x => -S (c-x)
  have hh := positiveOffset R 0 v J b (fun i hi => by
    have hh := h i hi
    dsimp [R]
    have e : c-(0+(i : Int)+1)=c-i-1 := by omega
    rw [e]
    simp only [Int.zero_add]
    omega)
  dsimp [R] at hh
  simp only [Int.zero_add, Int.sub_zero] at hh
  omega

/-- Local exact inverse brackets, with a pre-proved coarse bound on the
    run label, give a uniform error B=v+J*b in scaled integer units. -/
theorem inverseError (S : Int → Int) (c v J b s k : Int)
    (hv : 0 ≤ v)
    (hlo : v*k-J*b ≤ S (c+k)-S c)
    (hhi : S (c+k+1)-S c ≤ v*(k+1)+J*b)
    (hinv : S (c+k)-S c ≤ s ∧ s < S (c+k+1)-S c) :
    -(v+J*b) ≤ v*k-s ∧ v*k-s ≤ v+J*b := by
  rw [Int.mul_add, Int.mul_one] at hhi
  omega

/-- If local offsets agree, the narrowed inverse test gives an identical
    label on both sequences. This formulation retains half-open endpoints. -/
theorem inverseUnique (B C : Int → Int) (k l s K : Int)
    (hl : -K ≤ l ∧ l+1 ≤ K)
    (heq : ∀ i : Int, -K ≤ i → i ≤ K → B i=C i)
    (mono : ∀ i j : Int, i≤j → B i≤B j)
    (h1 : B k≤s ∧ s<B (k+1)) (h2 : C l≤s ∧ s<C (l+1)) : k=l := by
  rw [← heq l (by omega) (by omega), ← heq (l+1) (by omega) (by omega)] at h2
  by_cases h : k<l
  · have hh := mono (k+1) l (by omega)
    omega
  · by_cases h' : l<k
    · have hh := mono (l+1) k (by omega)
      omega
    · omega

/-- List-based exact signed window. -/
def win (h : Int → Int) (r : Nat) (t : Int) : Int :=
  ((List.range r).map (fun (j : Nat) => h (t-(j : Int)))).sum

/-- Twice the linear first moment; no division or rounding. -/
theorem firstMoment (r : Nat) (t : Int) :
    2*win (fun s => s) r t=(r : Int)*(2*t-((r : Int)-1)) := by
  induction r with
  | zero => simp [win]
  | succ r ih =>
    have hh : win (fun s => s) (r+1) t=win (fun s => s) r t+(t-r) := by
      simp [win, List.range_succ]
    rw [hh]
    simp only [Int.natCast_succ, Int.mul_add, Int.add_mul, Int.mul_sub,
      Int.mul_one, Int.one_mul] at ih ⊢
    omega

/-- A pointwise scaled error sums to exactly rB. -/
theorem windowError (h : Int → Int) (r : Nat) (t v B : Int)
    (err : ∀ j : Nat, j<r → -B ≤ v*h (t-(j : Int))-(t-j) ∧
      v*h (t-(j : Int))-(t-j) ≤ B) :
    -(r : Int)*B ≤ v*win h r t-win (fun s => s) r t ∧
    v*win h r t-win (fun s => s) r t ≤ (r : Int)*B := by
  induction r with
  | zero => simp [win]
  | succ r ih =>
    have hp := ih (fun j hj => err j (by omega))
    have hn := err r (by omega)
    have hh : win h (r+1) t=win h r t+h (t-r) := by simp [win,List.range_succ]
    have hl : win (fun s => s) (r+1) t=win (fun s => s) r t+(t-r) := by
      simp [win,List.range_succ]
    simp only [hh,hl, Int.natCast_succ, Int.neg_add, Int.add_mul, Int.one_mul,
      Int.neg_mul, Int.mul_add] at *
    omega

/-- Combining the scaled error and first moment gives the exact doubled
    centered-window enclosure. -/
theorem centeredError (h : Int → Int) (r : Nat) (t v B : Int)
    (err : ∀ j : Nat, j<r → -B ≤ v*h (t-(j : Int))-(t-j) ∧
      v*h (t-(j : Int))-(t-j) ≤ B) :
    -2*((r : Int)*B) ≤ 2*(v*win h r t)-(r : Int)*(2*t-((r : Int)-1)) ∧
    2*(v*win h r t)-(r : Int)*(2*t-((r : Int)-1)) ≤ 2*((r : Int)*B) := by
  have hh := windowError h r t v B err
  have hm := firstMoment r t
  rw [Int.neg_mul] at hh
  omega

/-- If a correction is the integer threshold inverse, the two narrowed
    endpoint tests really bound every possible output. -/
theorem thresholdBounds (W : Int → Int) (E r i lo hi : Int)
    (hi0 : 0 ≤ i) (hir : i≤r) (hlo : 1≤lo)
    (horder : lo≤hi) (hl : W lo≤0) (hh : r≤W hi)
    (strict : ∀ x y, 1≤x → x<y → W x<W y)
    (inv : ∀ t, 1≤t → (t≤E ↔ W t≤i)) : lo≤E ∧ E≤hi := by
  have h1 := (inv lo hlo).mpr (by omega)
  constructor
  · exact h1
  · by_cases h2 : E≤hi
    · exact h2
    · have he := (inv E (by omega)).mp (Int.le_refl _)
      have hs := strict hi E (by omega) (by omega)
      omega

/-- Exact recovery from a narrowed interval: equality on this interval
    suffices, not equality on the entire original inverse search range. -/
theorem narrowedCorrection (W V : Int → Int) (E F lo hi i : Int)
    (hE : lo≤E ∧ E≤hi) (hF : lo≤F ∧ F≤hi)
    (hlo : 1≤lo)
    (eq : ∀ t, lo≤t → t≤hi → W t=V t)
    (invW : ∀ t, 1≤t → (t≤E ↔ W t≤i))
    (invV : ∀ t, 1≤t → (t≤F ↔ V t≤i)) : E=F := by
  have h1 := (invW E (by omega)).mp (Int.le_refl _)
  rw [eq E hE.1 hE.2] at h1
  have h2 := (invV E (by omega)).mpr h1
  have h3 := (invV F (by omega)).mp (Int.le_refl _)
  rw [← eq F hF.1 hF.2] at h3
  have h4 := (invW F (by omega)).mpr h3
  omega

/-- The support of an ordered binary event word with minimum gap g.
    A three-event support would span at least 2g. -/
def Spaced (xs : List Nat) (N g : Nat) : Prop :=
  (∀ p ∈ xs, p<N) ∧ xs.Pairwise (fun p z => p+g≤z)

theorem atMostTwo (xs : List Nat) (N g : Nat)
    (h : Spaced xs N g) (hN : N≤2*g) : xs.length≤2 := by
  cases xs with
  | nil => simp
  | cons p xs =>
    cases xs with
    | nil => simp
    | cons z xs =>
      cases xs with
      | nil => simp
      | cons q xs =>
        have hp := (List.pairwise_cons.mp h.2).1 z (by simp)
        have ht := (List.pairwise_cons.mp h.2).2
        have hz := (List.pairwise_cons.mp ht).1 q (by simp)
        have hq := h.1 q (by simp)
        omega

/-- A two-event support encodes into the two strips of length N-g,
    one at each endpoint. The actual pair is recoverable from the code. -/
theorem pairStrips (N g p z : Nat) (hp : p+g≤z) (hz : z<N) :
    p<N-g ∧ N-1-z<N-g ∧ z=N-1-(N-1-z) := by omega

/-- Exact finite encoding: empty, singleton in Fin N, or pair in the
    product of the two narrow endpoint strips. -/
def Code (N g : Nat) := Option (Sum (Fin N) (Fin (N-g) × Fin (N-g)))

def decode (N g : Nat) (c : Code N g) : List Nat :=
  match c with
  | none => []
  | some (.inl p) => [p.val]
  | some (.inr (p,z)) => [p.val,N-1-z.val]

theorem supportCode (xs : List Nat) (N g : Nat) (h : Spaced xs N g)
    (hN : N≤2*g) : ∃ c : Code N g, decode N g c=xs := by
  have hb := atMostTwo xs N g h hN
  cases xs with
  | nil => exact ⟨none,rfl⟩
  | cons p xs =>
    cases xs with
    | nil =>
      exact ⟨some (.inl ⟨p,h.1 p (by simp)⟩),rfl⟩
    | cons z xs =>
      have he : xs=[] := by
        have he : xs.length=0 := by simp only [List.length_cons] at hb; omega
        exact List.length_eq_zero_iff.mp he
      subst xs
      have hp := (List.pairwise_cons.mp h.2).1 z (by simp)
      have hz := h.1 z (by simp)
      have hs := pairStrips N g p z hp hz
      exact ⟨some (.inr (⟨p,hs.1⟩,⟨N-1-z,hs.2.1⟩)),by simp [decode,← hs.2.2]⟩

/-- The coarse forward and backward start tests bound the inverse label. -/
theorem coarseLabelBound (a S : Int → Int) (law : RunLaw a S)
    (c b s R : Int) (hc : 3≤c-b) (hb : 0≤b)
    (hs : -R≤s ∧ s≤R)
    (hneg : S (c-b)-S c≤-R) (hpos : R<S (c+b)-S c) :
    -b≤a (S c+s)-c ∧ a (S c+s)-c<b := by
  have hl := (law (S c+s) (c-b) hc).mpr (by omega)
  have hu : a (S c+s)<c+b := by
    by_cases h : a (S c+s)<c+b
    · exact h
    · have hp := (law (S c+s) (c+b) (by omega)).mp (by omega)
      omega
  omega

/-- Narrowing from an integer scaled error preserves the signed bound. -/
theorem narrowedLabelBound (v k s A B H : Int)
    (hv : 0<v) (hs : -A≤s ∧ s≤A) (he : -B≤v*k-s ∧ v*k-s≤B)
    (hH : A+B≤v*H) : -H≤k ∧ k≤H := by
  constructor
  · by_cases h : -H≤k
    · exact h
    · have hp := Int.mul_lt_mul_of_pos_left (show k< -H by omega) hv
      rw [Int.mul_neg] at hp
      omega
  · by_cases h : k≤H
    · exact h
    · have hp := Int.mul_lt_mul_of_pos_left (show H<k by omega) hv
      omega

/-- Equal anchored length words give equal signed start offsets. -/
theorem anchoredOffsets (B C : Int → Int) (K : Nat)
    (h0 : B 0=C 0)
    (hl : ∀ i : Int, -(K : Int)≤i → i<K → B (i+1)-B i=C (i+1)-C i) :
    ∀ q : Int, -(K : Int)≤q → q≤K → B q=C q := by
  have hp : ∀ j : Nat, j≤K → B j=C j := by
    intro j
    induction j with
    | zero => simpa using h0
    | succ j ih =>
      intro hj
      have he := hl j (by omega) (by omega)
      have hi := ih (by omega)
      simp only [Int.natCast_succ]
      omega
  have hn : ∀ j : Nat, j≤K → B (-(j : Int))=C (-(j : Int)) := by
    intro j
    induction j with
    | zero => simpa using h0
    | succ j ih =>
      intro hj
      have he := hl (-(j : Int)-1) (by omega) (by omega)
      have hi := ih (by omega)
      have e : -(j : Int)-1+1= -(j : Int) := by omega
      rw [e] at he
      simp only [Int.natCast_succ]
      have e' : -((j : Int)+1)= -(j : Int)-1 := by omega
      rw [e']
      omega
  intro q hq hq'
  by_cases h : 0≤q
  · have hh := hp q.toNat (by omega)
    have he : (q.toNat : Int)=q := by omega
    simpa only [he] using hh
  · have hh := hn (-q).toNat (by omega)
    have he : -(((-q).toNat : Nat) : Int)=q := by omega
    simpa only [he] using hh

/-- Pointwise equality on the narrow argument interval gives exact window equality. -/
theorem equalWindow (h g : Int → Int) (r : Nat) (t lo hi : Int)
    (ht : lo≤t ∧ t≤hi)
    (eq : ∀ s : Int, lo-((r : Int)-1)≤s → s≤hi → h s=g s) :
    win h r t=win g r t := by
  unfold win
  congr 1
  apply List.map_congr_left
  intro j hj
  have hj' := List.mem_range.mp hj
  exact eq (t-(j : Int)) (by omega) (by omega)

/-- The doubled first-moment enclosure implies the lower endpoint test. -/
theorem leftThreshold (r v B t W : Int) (hr : 0≤r) (hv : 0<v)
    (ht : 2*t≤r-1-2*B)
    (he : 2*(v*W)-r*(2*t-(r-1))≤2*(r*B)) : W≤0 := by
  have hm := Int.mul_le_mul_of_nonneg_left (show 2*t-(r-1)≤ -(2*B) by omega) hr
  have heq : r*(-(2*B))= -2*(r*B) := by
    simp only [Int.mul_neg,Int.neg_mul]
    rw [← Int.mul_assoc, Int.mul_comm r 2, Int.mul_assoc]
  rw [heq] at hm
  by_cases h : W≤0
  · exact h
  · have hp := Int.mul_pos hv (show 0<W by omega)
    omega

/-- The doubled first-moment enclosure implies the upper endpoint test. -/
theorem rightThreshold (r v B t W : Int) (hr : 0≤r) (hv : 0<v)
    (ht : r-1+2*B+2*v≤2*t)
    (he : -2*(r*B)≤2*(v*W)-r*(2*t-(r-1))) : r≤W := by
  have hm := Int.mul_le_mul_of_nonneg_left (show 2*B+2*v≤2*t-(r-1) by omega) hr
  have heq : r*(2*B+2*v)=2*(r*B)+2*(v*r) := by
    simp only [Int.mul_add]
    rw [← Int.mul_assoc r 2 B, Int.mul_comm r 2, Int.mul_assoc,
      ← Int.mul_assoc r 2 v, Int.mul_comm r 2, Int.mul_assoc, Int.mul_comm r v]
  rw [heq] at hm
  by_cases h : r≤W
  · exact h
  · have hp := Int.mul_lt_mul_of_pos_left (show W<r by omega) hv
    omega

/-- For K<r the child length window uses only parent blocks -2..1. -/
theorem digitCoverage (r K j t s : Int) (hr : 0<r)
    (hK : 0≤K ∧ K<r) (hj : 0≤j ∧ j<r)
    (ht : -K≤t ∧ t≤K) (hs : 0≤s ∧ s<r) :
    -2≤(j+t-s)/r ∧ (j+t-s)/r≤1 ∧
    0≤(j+t-s)%r ∧ (j+t-s)%r<r ∧
    r*((j+t-s)/r)+(j+t-s)%r=j+t-s := by
  have hlo : (-2 : Int)*r≤j+t-s := by omega
  have hl := Int.le_ediv_of_mul_le hr hlo
  have hh : (j+t-s)/r<2 := Int.ediv_lt_of_lt_mul hr (by omega)
  exact ⟨hl,by omega,Int.emod_nonneg _ (by omega),Int.emod_lt_of_pos _ hr,
    Int.mul_ediv_add_emod _ _⟩

#print axioms eventBoundary
#print axioms eventGap
#print axioms offsetBounds
#print axioms runCover
#print axioms variationFromCounts
#print axioms positiveOffset
#print axioms negativeOffset
#print axioms inverseError
#print axioms inverseUnique
#print axioms firstMoment
#print axioms windowError
#print axioms centeredError
#print axioms thresholdBounds
#print axioms narrowedCorrection
#print axioms atMostTwo
#print axioms pairStrips
#print axioms supportCode
#print axioms coarseLabelBound
#print axioms narrowedLabelBound
#print axioms anchoredOffsets
#print axioms equalWindow
#print axioms leftThreshold
#print axioms rightThreshold
#print axioms digitCoverage

end GolombAdaptive25
