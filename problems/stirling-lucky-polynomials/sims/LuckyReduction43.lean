
import Std
namespace LuckyReduction43

abbrev Sizes := Nat → Nat

-- Sum of the first j entries, at indices 0,...,j-1.
def mass (s : Sizes) : Nat → Nat
  | 0 => 0
  | j+1 => mass s j + s j

def rankBefore (s : Sizes) (j : Nat) : Nat := j + mass s j
def rankThrough (s : Sizes) (j : Nat) : Nat := j + mass s (j+1)

def merge (s : Sizes) (j i : Nat) : Nat :=
  if i < j then s i
  else if i = j then s j + s (j+1) + s (j+2)
  else s (i+2)

def dec (s : Sizes) (j i : Nat) : Nat :=
  if i = j then s i - 1 else s i

def clear (s : Sizes) (j i : Nat) : Nat :=
  if i = j then 0 else s i

def Supported (e : Nat) (s : Sizes) : Prop :=
  ∀ i, 2*e < i → s i = 0

def FirstAt (s : Sizes) (r : Nat) : Prop :=
  0 < r ∧ 0 < s r ∧ ∀ i, 0 < i → i < r → s i = 0

-- Either there are no positive entries after b, or the first
-- positive entry after b has even index.
def AfterEven (s : Sizes) (b : Nat) : Prop :=
  ∀ i, b < i → i % 2 = 1 → 0 < s i →
    ∃ t, b < t ∧ t < i ∧ t % 2 = 0 ∧ 0 < s t

-- The odd run starts at r, ends at q, and is followed by an even
-- positive entry or no further positives.
def OddRun (s : Sizes) (r q : Nat) : Prop :=
  FirstAt s r ∧ r % 2 = 1 ∧ r ≤ q ∧ q % 2 = 1 ∧ 0 < s q ∧
  (∀ i, r < i → i < q → i % 2 = 0 → s i = 0) ∧ AfterEven s q

def Good (e : Nat) (s : Sizes) : Prop :=
  2 ≤ s 0 ∨
  (s 0 = 1 ∧ (AfterEven s 0 ∨ ∃ r q, OddRun s r q ∧ r+q+2 ≤ 2*e))

def ShapeLegal (s : Sizes) (j : Nat) : Prop :=
  0 < s j ∨ s (j+1) = 0

-- The two literal canonical reverse-B operations:
-- delete the final X of D_j and its separator, or two consecutive separators.
def MergeLegal (e : Nat) (s : Sizes) (j : Nat) : Prop :=
  0 < e ∧ j+2 ≤ 2*e ∧
  ((0 < s j ∧ e < rankThrough s j) ∨
   (s (j+1) = 0 ∧ e < rankThrough s j + 1))

-- Reverse-A deletes the first peak of the factor whose first X
-- is the first H in the canonical coloring.
def PeakLegal (e : Nat) (s : Sizes) (j : Nat) : Prop :=
  j ≤ 2*e ∧ 0 < s j ∧ rankBefore s j = e

inductive Reduces : Nat → Sizes → Prop where
  | zero (s : Sizes) : (∀ i, s i = 0) → Reduces 0 s
  | B (e : Nat) (s : Sizes) (j : Nat) :
      MergeLegal e s j → Reduces (e-1) (merge s j) → Reduces e s
  | A (e : Nat) (s : Sizes) (j : Nat) :
      PeakLegal e s j → Reduces e (dec s j) → Reduces e s

theorem merge_lt (s : Sizes) {j i : Nat} (h : i < j) :
    merge s j i = s i := by simp [merge,h]

@[simp] theorem merge_eq (s : Sizes) (j : Nat) :
    merge s j j = s j + s (j+1) + s (j+2) := by simp [merge]

theorem merge_gt (s : Sizes) {j i : Nat} (h : j < i) :
    merge s j i = s (i+2) := by
  simp [merge, show ¬i<j by omega, show i≠j by omega]

theorem merge_supported {e j : Nat} {s : Sizes}
    (hs : Supported e s) (h : j+2 ≤ 2*e) (he : 0<e) :
    Supported (e-1) (merge s j) := by
  intro i hi
  rw [merge_gt _ (by omega : j<i)]
  apply hs
  omega

theorem merge_shape {e j : Nat} {s : Sizes} (h : MergeLegal e s j) :
    ShapeLegal s j := by
  rcases h.2.2 with h|h
  · exact Or.inl h.1
  · exact Or.inr h.1

theorem mass_mono (s : Sizes) {i j : Nat} (h : i≤j) : mass s i ≤ mass s j := by
  induction j with
  | zero =>
    have hz : i=0 := by omega
    subst i
    exact Nat.le_refl _
  | succ j ih =>
    by_cases h' : i≤j
    · have h'' := ih h'
      simp only [mass]
      omega
    · have : i=j+1 := by omega
      subst i
      exact Nat.le_refl _

theorem mass_ge_entry (s : Sizes) {i j : Nat} (h : i<j) :
    s i ≤ mass s j := by
  have h' := mass_mono s (show i+1≤j by omega)
  simp only [mass] at h'
  omega

theorem mass_ge_two (s : Sizes) {i j k : Nat} (hij : i<j) (hjk : j<k) :
    s i + s j ≤ mass s k := by
  have h1 := mass_ge_entry s hij
  have h2 := mass_mono s (show j+1≤k by omega)
  simp only [mass] at h2
  omega

-- The basic parity stability property. This is the key local
-- improvement over reasoning about a prescribed entire tail schedule.
theorem afterEven_merge {s : Sizes} {b j : Nat}
    (ha : AfterEven s b) (hb : b<j) (hl : ShapeLegal s j) :
    AfterEven (merge s j) b := by
  intro i hbi hodd hpos
  rcases Nat.lt_trichotomy i j with hij | hij | hij
  · rw [merge_lt _ hij] at hpos
    obtain ⟨t, hbt, hti, htpar, htpos⟩ := ha i hbi hodd hpos
    exact ⟨t, hbt, hti, htpar, by rwa [merge_lt _ (by omega : t<j)]⟩
  · subst i
    rw [merge_eq] at hpos
    by_cases hj : 0 < s j
    · obtain ⟨t, hbt, htj, htpar, htpos⟩ := ha j hb hodd hj
      exact ⟨t,hbt,htj,htpar,by rwa [merge_lt _ htj]⟩
    · have hz : s (j+1)=0 := hl.resolve_left hj
      have hlast : 0 < s (j+2) := by omega
      obtain ⟨t,hbt,htj,htpar,htpos⟩ := ha (j+2) (by omega) (by omega) hlast
      have hlt : t<j := by
        by_cases hn : t<j
        · exact hn
        · have ht : t=j+1 := by omega
          rw [ht,hz] at htpos
          omega
      exact ⟨t,hbt,hlt,htpar,by rwa [merge_lt _ hlt]⟩
  · rw [merge_gt _ hij] at hpos
    obtain ⟨t,hbt,hti,htpar,htpos⟩ := ha (i+2) (by omega) (by omega) hpos
    by_cases hlt : t<j
    · exact ⟨t,hbt,by omega,htpar,by rwa [merge_lt _ hlt]⟩
    · by_cases hgt : j+2<t
      · exact ⟨t-2,by omega,by omega,by omega,by
          rw [merge_gt _ (by omega : j<t-2)]
          simpa [show t-2+2=t by omega] using htpos⟩
      · by_cases hje : j%2=0
        · refine ⟨j,hb,hij,hje,?_⟩
          rw [merge_eq]
          have hc : t=j ∨ t=j+1 ∨ t=j+2 := by omega
          rcases hc with h|h|h <;> subst t <;> omega
        · have hjo : j%2=1 := by omega
          have ht : t=j+1 := by omega
          rw [ht] at htpos
          have hj : 0<s j := hl.resolve_right (by omega)
          obtain ⟨u,hbu,huj,hupar,hupos⟩ := ha j hb hjo hj
          exact ⟨u,hbu,by omega,hupar,by rwa [merge_lt _ huj]⟩

theorem oddRun_merge_after {s : Sizes} {r q j : Nat}
    (h : OddRun s r q) (hj : q<j) (hl : ShapeLegal s j) :
    OddRun (merge s j) r q := by
  rcases h with ⟨⟨hr,hrpos,hfirst⟩,hro,hrq,hqo,hqpos,hbetween,ha⟩
  refine ⟨⟨hr,by rwa [merge_lt _ (by omega : r<j)],?_⟩,hro,hrq,hqo,
    by rwa [merge_lt _ hj],?_,afterEven_merge ha hj hl⟩
  · intro i hi hir
    rw [merge_lt _ (by omega : i<j)]
    exact hfirst i hi hir
  · intro i hir hiq hie
    rw [merge_lt _ (by omega : i<j)]
    exact hbetween i hir hiq hie


theorem oddRun_merge_end {s : Sizes} {r q : Nat}
    (h : OddRun s r q) (hrq : r<q) :
    OddRun (merge s (q-2)) r (q-2) := by
  rcases h with ⟨⟨hr,hrpos,hfirst⟩,hro,hrq',hqo,hqpos,hbetween,ha⟩
  have hrj : r≤q-2 := by omega
  have hjpos : 0 < merge s (q-2) (q-2) := by
    rw [merge_eq,show q-2+2=q by omega]
    omega
  have hrpos' : 0 < merge s (q-2) r := by
    by_cases h : r=q-2
    · rwa [h]
    · rwa [merge_lt _ (by omega : r<q-2)]
  refine ⟨⟨hr,hrpos',?_⟩,hro,hrj,by omega,hjpos,?_,?_⟩
  · intro i hi hir
    rw [merge_lt _ (by omega : i<q-2)]
    exact hfirst i hi hir
  · intro i hir hij hie
    rw [merge_lt _ hij]
    exact hbetween i hir (by omega) hie
  · intro i hji hio hip
    rw [merge_gt _ hji] at hip
    obtain ⟨t,hqt,hti,hpar,hpos⟩ := ha (i+2) (by omega) (by omega) hip
    refine ⟨t-2,by omega,by omega,by omega,?_⟩
    rw [merge_gt _ (by omega : q-2<t-2)]
    simpa [show t-2+2=t by omega] using hpos

theorem clear_same (s : Sizes) (j : Nat) : clear s j j = 0 := by simp [clear]

theorem clear_other (s : Sizes) {j i : Nat} (h : i≠j) :
    clear s j i = s i := by simp [clear,h]

theorem clear_supported {e j : Nat} {s : Sizes} (hs : Supported e s) :
    Supported e (clear s j) := by
  intro i hi
  by_cases h : i=j
  · simp [clear,h]
  · simpa [clear,h] using hs i hi

theorem clear_single_odd {s : Sizes} {r : Nat} (h : OddRun s r r) :
    AfterEven (clear s r) 0 := by
  rcases h with ⟨⟨hr,hrpos,hfirst⟩,hro,hrq,hqo,hqpos,hbetween,ha⟩
  intro i hi hio hpos
  have hir : r<i := by
    rcases Nat.lt_trichotomy i r with h|h|h
    · rw [clear_other _ (by omega : i≠r),hfirst i hi h] at hpos
      omega
    · subst i
      simp [clear] at hpos
    · exact h
  rw [clear_other _ (by omega : i≠r)] at hpos
  obtain ⟨t,hrt,hti,hte,htpos⟩ := ha i hir hio hpos
  exact ⟨t,by omega,hti,hte,by rwa [clear_other _ (by omega : t≠r)]⟩

theorem mass_first {s : Sizes} {r : Nat} (hr : 0<r)
    (hfirst : ∀ i, 0<i → i<r → s i=0) :
    mass s r=s 0 := by
  induction r with
  | zero => omega
  | succ r ih =>
    cases r with
    | zero => simp [mass]
    | succ r =>
      have h := ih (by omega) (fun i hi hj => hfirst i hi (by omega))
      simp only [mass] at h ⊢
      rw [hfirst (r+1) (by omega) (by omega)]
      omega

theorem mass_dec_before (s : Sizes) {i j : Nat} (h : i≤j) :
    mass (dec s j) i = mass s i := by
  induction i with
  | zero => rfl
  | succ i ih =>
    simp only [mass]
    rw [ih (by omega)]
    simp [dec,show i≠j by omega]

theorem dec_rankBefore (s : Sizes) (j : Nat) :
    rankBefore (dec s j) j = rankBefore s j := by
  simp [rankBefore,mass_dec_before s (Nat.le_refl j)]

theorem clear_dec (s : Sizes) (j : Nat) : clear (dec s j) j = clear s j := by
  funext i
  by_cases h : i=j <;> simp [clear,dec,h]

theorem reduce_clear_aux (m : Nat) : ∀ (s : Sizes) (j e : Nat),
    s j=m → j≤2*e → rankBefore s j=e →
    Reduces e (clear s j) → Reduces e s := by
  induction m with
  | zero =>
    intro s j e hm hj hr h
    have hc : clear s j=s := by
      funext i
      by_cases hi : i=j
      · subst i; simp [clear,hm]
      · simp [clear,hi]
    rwa [hc] at h
  | succ m ih =>
    intro s j e hm hj hr h
    apply Reduces.A e s j ⟨hj,by omega,hr⟩
    apply ih (dec s j) j e
    · simp [dec,hm]
    · exact hj
    · simpa [dec_rankBefore] using hr
    · rwa [clear_dec]

theorem reduce_clear {s : Sizes} {j e : Nat} (hj : j≤2*e)
    (hr : rankBefore s j=e) (h : Reduces e (clear s j)) :
    Reduces e s := reduce_clear_aux (s j) s j e rfl hj hr h

theorem supported_zero_reduces {s : Sizes} (hs : Supported 0 s) :
    Reduces 0 s := by
  apply reduce_clear (j:=0) (by omega) (by rfl)
  apply Reduces.zero
  intro i
  by_cases h : i=0
  · simp [clear,h]
  · rw [clear_other _ h]
    apply hs
    omega

theorem tail_legal {s : Sizes} {e : Nat} (he : 2≤e) (hs : 0<s 0) :
    ∃ j, (j=2*e-2 ∨ j=2*e-3) ∧ 0<j ∧ MergeLegal e s j := by
  let j := 2*e-2
  have hj : 0<j := by dsimp [j]; omega
  have hj2 : j+2=2*e := by dsimp [j]; omega
  by_cases hp : 0<s j
  · refine ⟨j,Or.inl rfl,hj,by omega,by omega,Or.inl ⟨hp,?_⟩⟩
    have hm := mass_ge_two s (show 0<j from hj) (show j<j+1 by omega)
    simp only [rankThrough]
    omega
  · by_cases hm : s (j+1)=0
    · refine ⟨j,Or.inl rfl,hj,by omega,by omega,Or.inr ⟨hm,?_⟩⟩
      have hh := mass_ge_entry s (show 0<j+1 by omega)
      simp only [rankThrough]
      omega
    · have hzero : s j=0 := by omega
      refine ⟨j-1,Or.inr (by dsimp [j]; omega),by omega,by omega,by omega,Or.inr ⟨?_,?_⟩⟩
      · simpa [show j-1+1=j by omega] using hzero
      · have hh := mass_ge_entry s (show 0<j-1+1 by omega)
        simp only [rankThrough]
        omega

def Easy (s : Sizes) : Prop :=
  2≤s 0 ∨ (s 0=1 ∧ AfterEven s 0)

theorem easy_pos {s : Sizes} (h : Easy s) : 0<s 0 := by
  rcases h with h|h
  · omega
  · omega

theorem easy_good {s : Sizes} {e : Nat} (h : Easy s) : Good e s := by
  rcases h with h|⟨h,ha⟩
  · exact Or.inl h
  · exact Or.inr ⟨h,Or.inl ha⟩

theorem easy_merge {s : Sizes} {j : Nat} (h : Easy s) (hj : 0<j)
    (hl : ShapeLegal s j) : Easy (merge s j) := by
  rcases h with h|⟨h,ha⟩
  · exact Or.inl (by rwa [merge_lt _ hj])
  · exact Or.inr ⟨by rwa [merge_lt _ hj],afterEven_merge ha hj hl⟩

theorem easy_reduces {e : Nat} {s : Sizes}
    (he : 0<e) (hs : Supported e s) (h : Easy s)
    (ih : ∀ t, Supported (e-1) t → Good (e-1) t → Reduces (e-1) t) :
    Reduces e s := by
  by_cases he2 : 2≤e
  · obtain ⟨j,_,hj,hlegal⟩ := tail_legal he2 (easy_pos h)
    exact Reduces.B e s j hlegal
      (ih _ (merge_supported hs hlegal.2.1 he)
        (easy_good (easy_merge h hj (merge_shape hlegal))))
  · have he1 : e=1 := by omega
    subst e
    have hlegal : MergeLegal 1 s 0 := by
      refine ⟨by omega,by omega,?_⟩
      rcases h with h|⟨h,ha⟩
      · exact Or.inl ⟨by omega,by simp [rankThrough,mass]; omega⟩
      · have hz : s 1=0 := by
          by_cases hp : 0<s 1
          · obtain ⟨t,ht0,ht1,_,_⟩ := ha 1 (by omega) (by omega) hp
            omega
          · omega
        exact Or.inr ⟨hz,by simp [rankThrough,mass,h]⟩
    exact Reduces.B 1 s 0 hlegal
      (supported_zero_reduces (merge_supported hs hlegal.2.1 (by omega)))

-- Main all-order reduction theorem for arbitrary factor sizes.
theorem good_reduces (e : Nat) (s : Sizes) (hs : Supported e s)
    (hg : Good e s) : Reduces e s := by
  induction e generalizing s with
  | zero => exact supported_zero_reduces hs
  | succ e ih =>
    have ih' : ∀ t, Supported (e+1-1) t → Good (e+1-1) t → Reduces (e+1-1) t := by
      simpa using ih
    rcases hg with h|⟨h0,ha|⟨r,q,hodd,hbound⟩⟩
    · exact easy_reduces (by omega) hs (Or.inl h) ih'
    · exact easy_reduces (by omega) hs (Or.inr ⟨h0,ha⟩) ih'
    · have hr : 0<r := hodd.1.1
      have hrpos : 0<s r := hodd.1.2.1
      have hro : r%2=1 := hodd.2.1
      have hrq : r≤q := hodd.2.2.1
      have hqo : q%2=1 := hodd.2.2.2.1
      have hqpos : 0<s q := hodd.2.2.2.2.1
      by_cases hslack : r+q+2≤2*e
      · have he2 : 2≤e+1 := by omega
        obtain ⟨j,hj,hjp,hlegal⟩ := tail_legal he2 (show 0<s 0 by omega)
        have hqj : q<j := by
          rcases hj with hj|hj <;> omega
        apply Reduces.B (e+1) s j hlegal
        apply ih' _ (merge_supported hs hlegal.2.1 (by omega))
        refine Or.inr ⟨by rwa [merge_lt _ hjp],Or.inr ⟨r,q,?_,by omega⟩⟩
        exact oddRun_merge_after hodd hqj (merge_shape hlegal)
      · have htight : r+q+2=2*(e+1) := by omega
        by_cases hrq' : r<q
        · let j := q-2
          have hrj : r≤j := by dsimp [j]; omega
          have hjp : 0<j := by omega
          have hj2 : j+2=q := by dsimp [j]; omega
          have hmid : s (j+1)=0 :=
            hodd.2.2.2.2.2.1 (j+1) (by omega) (by omega)
              (by dsimp [j]; omega)
          have hm := mass_ge_two s hr (show r<j+1 by omega)
          have hlegal : MergeLegal (e+1) s j := by
            refine ⟨by omega,by omega,Or.inr ⟨hmid,?_⟩⟩
            simp only [rankThrough]
            omega
          apply Reduces.B (e+1) s j hlegal
          apply ih' _ (merge_supported hs hlegal.2.1 (by omega))
          refine Or.inr ⟨by rwa [merge_lt _ hjp],Or.inr ⟨r,j,?_,by omega⟩⟩
          exact oddRun_merge_end hodd hrq'
        · have heq : r=q := by omega
          subst q
          have hmass := mass_first hr hodd.1.2.2
          have hclear : Easy (clear s r) := Or.inr
            ⟨by rwa [clear_other _ (by omega : 0≠r)],clear_single_odd hodd⟩
          have hred : Reduces (e+1) (clear s r) :=
            easy_reduces (by omega) (clear_supported hs) hclear ih'
          apply reduce_clear (j:=r) (by omega) ?_ hred
          simp only [rankBefore]
          omega

#print axioms afterEven_merge
#print axioms good_reduces

end LuckyReduction43
