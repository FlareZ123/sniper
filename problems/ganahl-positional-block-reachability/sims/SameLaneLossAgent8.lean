import Std

namespace SameLaneLoss8

-- D = K-1; signed integers avoid hidden truncated subtraction in the
-- relaxed full transition. Only actual prefix positions are nonnegative.
def Cong (D x y : Int) : Prop := ∃ z : Int, x = y + D*z

def Bounds (D : Int) (S : Int → Int) : Prop :=
  S 0 = 0 ∧ ∀ j k : Int, 0 ≤ j → j ≤ k →
    k-j ≤ S k-S j ∧ S k-S j ≤ D*(k-j)

def Inv (D : Int) (S : Int → Int) (T : Int) (R : Int → Int → Prop) : Prop :=
  ∀ j p, R j p → 0 ≤ j ∧ 0 ≤ p ∧ Cong D (S j) (T+p)

def Trunc (D : Int) (S : Int → Int) (T : Int) (R : Int → Int → Prop) : Prop :=
  ∀ j p, R j p → ∀ k q, 0 ≤ k → k ≤ j → 0 ≤ q → q+(j-k) ≤ p →
    Cong D (S k) (T+q) → R k q

-- Exact arithmetic version of the established prefix-certificate P/F steps.
def MassAdvance (D : Int) (S : Int → Int) (R : Int → Int → Prop)
    (t k q : Int) : Prop :=
  0 ≤ k ∧ 0 ≤ q ∧
  ((∃ p g, R k p ∧ 0 ≤ g ∧ p = q+t+D*g) ∨
    (∃ j p h, j ≤ k ∧ R j p ∧ 0 ≤ h ∧ p+S k-S j = t+(D+1)*q+D*h))

-- Equivalently, test the output residue once and just the mass inequalities.
def Advance (D : Int) (S : Int → Int) (T : Int) (R : Int → Int → Prop)
    (t k q : Int) : Prop :=
  0 ≤ k ∧ 0 ≤ q ∧ Cong D (S k) (T+t+q) ∧
  ((∃ p, R k p ∧ t+q ≤ p) ∨
    (∃ j p, j ≤ k ∧ R j p ∧ t+(D+1)*q ≤ p+S k-S j))

-- The apparent predecessor to a full transition can be to the RIGHT of k.
-- The truncation theorem turns this relaxed branch into a genuine partial step.
def Relaxed (D : Int) (S : Int → Int) (T : Int) (R : Int → Int → Prop)
    (t k q : Int) : Prop :=
  0 ≤ k ∧ 0 ≤ q ∧ Cong D (S k) (T+t+q) ∧
  ((∃ p, R k p ∧ t+q ≤ p) ∨
    (∃ j p, R j p ∧ t+(D+1)*q ≤ p+S k-S j))

theorem mass_iff (D : Int) (S : Int → Int) (T : Int) (R : Int → Int → Prop)
    (t k q : Int) (hD : 0 < D) (hI : Inv D S T R) :
    MassAdvance D S R t k q ↔ Advance D S T R t k q := by
  constructor
  · rintro ⟨hk,hq,h⟩
    refine ⟨hk,hq,?_,?_⟩
    · rcases h with ⟨p,g,hR,hg,he⟩ | ⟨j,p,h,hjk,hR,hh,he⟩
      · obtain ⟨_,_,z,hz⟩ := hI k p hR
        refine ⟨z+g,?_⟩
        rw [Int.mul_add]
        omega
      · obtain ⟨_,_,z,hz⟩ := hI j p hR
        refine ⟨z+q+h,?_⟩
        simp only [Int.mul_add,Int.add_mul,Int.one_mul] at he ⊢
        omega
    · rcases h with ⟨p,g,hR,hg,he⟩ | ⟨j,p,h,hjk,hR,hh,he⟩
      · exact Or.inl ⟨p,hR,by have := Int.mul_nonneg (by omega : 0 ≤ D) hg; omega⟩
      · exact Or.inr ⟨j,p,hjk,hR,by have := Int.mul_nonneg (by omega : 0 ≤ D) hh; omega⟩
  · rintro ⟨hk,hq,⟨z,hz⟩,h⟩
    refine ⟨hk,hq,?_⟩
    rcases h with ⟨p,hR,hb⟩ | ⟨j,p,hjk,hR,hb⟩
    · obtain ⟨_,_,l,hl⟩ := hI k p hR
      have he : p=q+t+D*(z-l) := by rw [Int.mul_sub]; omega
      have hm : D*0 ≤ D*(z-l) := by simp only [Int.mul_zero]; omega
      exact Or.inl ⟨p,z-l,hR,Int.le_of_mul_le_mul_left hm hD,he⟩
    · obtain ⟨_,_,l,hl⟩ := hI j p hR
      have he : p+S k-S j=t+(D+1)*q+D*(z-l-q) := by
        simp only [Int.mul_sub,Int.add_mul,Int.one_mul]
        omega
      have hm : D*0 ≤ D*(z-l-q) := by simp only [Int.mul_zero]; omega
      exact Or.inr ⟨j,p,z-l-q,hjk,hR,Int.le_of_mul_le_mul_left hm hD,he⟩

theorem advance_inv (D : Int) (S : Int → Int) (T : Int) (R : Int → Int → Prop)
    (t : Int) : Inv D S (T+t) (Advance D S T R t) := by
  intro j p h
  exact ⟨h.1,h.2.1,h.2.2.1⟩

theorem advance_trunc (D : Int) (S : Int → Int) (T : Int) (R : Int → Int → Prop)
    (t : Int) (hD : 0 < D) (ht : 1 ≤ t) (hB : Bounds D S)
    (hI : Inv D S T R) (hTr : Trunc D S T R) :
    Trunc D S (T+t) (Advance D S T R t) := by
  intro j p h k q hk hkj hq hcap hc
  refine ⟨hk,hq,hc,?_⟩
  have hc' : Cong D (S k) (T+(q+t)) := by
    obtain ⟨z,hz⟩ := hc
    exact ⟨z,by omega⟩
  rcases h.2.2.2 with ⟨p0,hR,hP⟩ | ⟨j0,p0,hj0,hR,hF⟩
  · have hR' := hTr j p0 hR k (q+t) hk hkj (by omega) (by omega) hc'
    exact Or.inl ⟨q+t,hR',by omega⟩
  · have hj0pos := (hI j0 p0 hR).1
    by_cases hj0k : j0≤k
    · have hmass := (hB.2 k j hk hkj).2
      have hm := Int.mul_le_mul_of_nonneg_left hcap (by omega : 0 ≤ D+1)
      simp only [Int.mul_add,Int.mul_sub,Int.add_mul,Int.one_mul] at hm hF hmass ⊢
      exact Or.inr ⟨j0,p0,hj0k,hR,by omega⟩
    · have hmass := (hB.2 j0 j hj0pos hj0).2
      have hm := Int.mul_le_mul_of_nonneg_left hcap (by omega : 0 ≤ D+1)
      have hm2 := Int.mul_le_mul_of_nonneg_left (by omega : 0 ≤ j0-k) (by omega : 0 ≤ D)
      have hm3 := Int.mul_nonneg (by omega : 0 ≤ D) hq
      simp only [Int.mul_add,Int.mul_sub,Int.add_mul,Int.one_mul] at hm hm2 hmass hF
      have hcap' : q+t+(j0-k) ≤ p0 := by omega
      exact Or.inl ⟨q+t,hTr j0 p0 hR k (q+t) hk (by omega) (by omega) hcap' hc',by omega⟩

theorem relaxed_iff (D : Int) (S : Int → Int) (T : Int) (R : Int → Int → Prop)
    (t k q : Int) (hD : 0 < D) (ht : 1 ≤ t) (hB : Bounds D S)
    (hTr : Trunc D S T R) : Relaxed D S T R t k q ↔ Advance D S T R t k q := by
  constructor
  · rintro ⟨hk,hq,hc,h⟩
    refine ⟨hk,hq,hc,?_⟩
    rcases h with h | ⟨j,p,hR,hF⟩
    · exact Or.inl h
    · by_cases hjk : j≤k
      · exact Or.inr ⟨j,p,hjk,hR,hF⟩
      · have hb := (hB.2 k j hk (by omega)).1
        have hm := Int.mul_nonneg (by omega : 0 ≤ D) hq
        simp only [Int.add_mul,Int.one_mul] at hF
        have hc' : Cong D (S k) (T+(q+t)) := by
          obtain ⟨z,hz⟩ := hc
          exact ⟨z,by omega⟩
        have hR' := hTr j p hR k (q+t) hk (by omega) (by omega) (by omega) hc'
        exact Or.inl ⟨q+t,hR',by omega⟩
  · rintro ⟨hk,hq,hc,h⟩
    refine ⟨hk,hq,hc,?_⟩
    rcases h with h | ⟨j,p,_,hR,hF⟩
    · exact Or.inl h
    · exact Or.inr ⟨j,p,hR,hF⟩

-- Reachable states by successive compressed certificate steps. New target
-- digits are prepended to the list of already-frozen digits (reverse order).
def Reach (D : Int) (S : Int → Int) : List Int → Int → Int → Prop
| [], j, p => j=0 ∧ p=0
| t::ts, k, q => 1 ≤ t ∧ t ≤ D ∧ MassAdvance D S (Reach D S ts) t k q

theorem reach_inv_trunc (D : Int) (S : Int → Int) (hD : 0 < D) (hB : Bounds D S)
    (ts : List Int) : Inv D S ts.sum (Reach D S ts) ∧ Trunc D S ts.sum (Reach D S ts) := by
  induction ts with
  | nil =>
    refine ⟨?_,?_⟩
    · rintro j p ⟨rfl,rfl⟩
      exact ⟨by omega,by omega,0,by simp [hB.1]⟩
    · rintro j p ⟨rfl,rfl⟩ k q hk hkj hq hcap hc
      exact ⟨by omega,by omega⟩
  | cons t ts ih =>
    have he (k q : Int) : Reach D S (t::ts) k q ↔
        1≤t ∧ t≤D ∧ Advance D S ts.sum (Reach D S ts) t k q := by
      simp only [Reach,mass_iff D S ts.sum (Reach D S ts) t k q hD ih.1]
    refine ⟨?_,?_⟩
    · intro k q h
      have hh := (he k q).mp h
      have hi := advance_inv D S ts.sum (Reach D S ts) t k q hh.2.2
      simpa [List.sum_cons,Int.add_comm t] using hi
    · intro j p h k q hk hkj hq hcap hc
      have hh := (he j p).mp h
      have hc' : Cong D (S k) (ts.sum+t+q) := by simpa [List.sum_cons,Int.add_comm t] using hc
      have ht := advance_trunc D S ts.sum (Reach D S ts) t hD hh.1 hB ih.1 ih.2
      exact (he k q).mpr ⟨hh.1,hh.2.1,ht j p hh.2.2 k q hk hkj hq hcap hc'⟩

-- Length-loss monotonicity of the exact mass transitions.
theorem advance_loss_mono (D : Int) (S : Int → Int) (R : Int → Int → Prop)
    (i t k q : Int) (hD : 0 < D) (ht : 1 ≤ t) (hB : Bounds D S)
    (hRpos : ∀ j p, R j p → 0≤j ∧ 0≤p)
    (h : MassAdvance D S R t k q) :
    ∃ j p, R j p ∧ j-i-p ≤ k-(i+1)-q := by
  obtain ⟨hk,hq,h⟩ := h
  rcases h with ⟨p,g,hR,hg,he⟩ | ⟨j,p,a,hjk,hR,ha,he⟩
  · have hm := Int.mul_nonneg (by omega : 0≤D) hg
    exact ⟨k,p,hR,by omega⟩
  · obtain ⟨hj,hp⟩ := hRpos j p hR
    have hb := (hB.2 j k hj hjk).2
    have hm := Int.mul_nonneg (by omega : 0≤D) ha
    refine ⟨j,p,hR,?_⟩
    by_cases hle : j-i-p ≤ k-(i+1)-q
    · exact hle
    · have hqge : p+(k-j) ≤ q := by omega
      have hm2 := Int.mul_le_mul_of_nonneg_left hqge (by omega : 0≤D)
      have hm3 := Int.mul_nonneg (by omega : 0≤D) hp
      simp only [Int.mul_add,Int.mul_sub,Int.add_mul,Int.one_mul] at hm2 he hb
      omega

-- One exact-loss class is an initial segment in its congruence bucket.
theorem loss_segment (D : Int) (S : Int → Int) (T i d M k : Int)
    (R : Int → Int → Prop) (hI : Inv D S T R) (hTr : Trunc D S T R)
    (hM : R M (M-i-d)) (hMax : ∀ j, R j (j-i-d) → j≤M)
    (hi : 0≤i) (hd : 0≤d) :
    R k (k-i-d) ↔ i+d≤k ∧ k≤M ∧ Cong D (S k-k) (T-i-d) := by
  constructor
  · intro h
    obtain ⟨_,hp,z,hz⟩ := hI k (k-i-d) h
    exact ⟨by omega,hMax k h,z,by omega⟩
  · rintro ⟨hlo,hhi,z,hz⟩
    exact hTr M (M-i-d) hM k (k-i-d) (by omega) hhi (by omega) (by omega) ⟨z,by omega⟩

-- Algebra behind the unrestricted full transition sweep. The source
-- prefix cost U_j=S_j-j is nondecreasing, so the earliest legal predecessor
-- for each exact loss is the best one, without a j<=k guard.
theorem full_cost_iff (D : Int) (S : Int → Int) (i t a d j k : Int) :
    t+(D+1)*(k-(i+1)-d) ≤ (j-i-a)+S k-S j ↔
      (D+1)*k-S k ≤ (D+1)*(i+1+d)-t-i-(a+(S j-j)) := by
  simp only [Int.mul_sub,Int.mul_add]
  omega

theorem earliest_cost (D : Int) (S : Int → Int) (a j0 j : Int)
    (hB : Bounds D S) (hj0 : 0≤j0) (hle : j0≤j) :
    a+(S j0-j0) ≤ a+(S j-j) := by
  have := (hB.2 j0 j hj0 hle).1
  omega

theorem partial_loss_iff (D i t a d k : Int) :
    (∃ g : Int, 0≤g ∧ k-i-a=(k-(i+1)-d)+t+D*g) ↔
    ∃ g : Int, 0≤g ∧ d=a+t-1+D*g := by
  constructor <;> rintro ⟨g,hg,he⟩ <;> exact ⟨g,hg,by omega⟩

-- Exact-loss representations with no reliance on a finite numeric base
-- array. The executable sweep takes these finite extrema by binary search.
def MaxRep (D : Int) (S : Int → Int) (T i : Int) (R : Int → Int → Prop)
    (M : Int → Option Int) : Prop :=
  ∀ a j, 0≤a → (R j (j-i-a) ↔
    ∃ m, M a=some m ∧ i+a≤j ∧ j≤m ∧ Cong D (S j-j) (T-i-a))

def FirstRep (i : Int) (R : Int → Int → Prop) (M F : Int → Option Int) : Prop :=
  ∀ a, 0≤a →
    (∀ j, F a=some j → R j (j-i-a) ∧ ∀ k, R k (k-i-a) → j≤k) ∧
    (∀ m, M a=some m → ∃ j, F a=some j)

def PartialCandidate (D t d k : Int) (M : Int → Option Int) : Prop :=
  ∃ a m g, 0≤a ∧ a≤d ∧ M a=some m ∧ 0≤g ∧ d=a+t-1+D*g ∧ k≤m

def FullCandidate (D : Int) (S : Int → Int) (i t d k : Int) (F : Int → Option Int) : Prop :=
  ∃ a j, 0≤a ∧ a≤d ∧ F a=some j ∧
    (D+1)*k-S k ≤ (D+1)*(i+1+d)-t-i-(a+(S j-j))

theorem reach_loss_nonneg (D : Int) (S : Int → Int) (hD : 0<D) (hB : Bounds D S)
    (ts : List Int) : ∀ j p, Reach D S ts j p → 0≤j-(ts.length : Int)-p := by
  induction ts with
  | nil => rintro j p ⟨rfl,rfl⟩; simp
  | cons t ts ih =>
    intro k q h
    have hI := (reach_inv_trunc D S hD hB ts).1
    obtain ⟨j,p,hR,hm⟩ := advance_loss_mono D S (Reach D S ts) (ts.length : Int) t k q hD h.1 hB
      (fun j p h => ⟨(hI j p h).1,(hI j p h).2.1⟩) h.2.2
    have hn := ih j p hR
    simp only [List.length_cons, Int.natCast_succ]
    omega

theorem loss_sweep_iff (D : Int) (S : Int → Int) (T i t d k : Int)
    (R : Int → Int → Prop) (M F : Int → Option Int)
    (hD : 0<D) (ht : 1≤t) (hB : Bounds D S) (hi : 0≤i) (hd : 0≤d)
    (hI : Inv D S T R) (hTr : Trunc D S T R)
    (hLoss : ∀ j p, R j p → 0≤j-i-p)
    (hM : MaxRep D S T i R M) (hF : FirstRep i R M F) :
    MassAdvance D S R t k (k-(i+1)-d) ↔
      i+1+d≤k ∧ Cong D (S k-k) (T+t-(i+1)-d) ∧
      (PartialCandidate D t d k M ∨ FullCandidate D S i t d k F) := by
  let q := k-(i+1)-d
  change MassAdvance D S R t k q ↔ _
  constructor
  · intro hm
    have ha := (mass_iff D S T R t k q hD hI).mp hm
    obtain ⟨z,hz⟩ := ha.2.2.1
    refine ⟨by have := hm.2.1; dsimp [q] at *; omega,⟨z,by dsimp [q] at hz; omega⟩,?_⟩
    rcases hm.2.2 with ⟨p,g,hR,hg,he⟩ | ⟨j,p,h,hjk,hR,hh,he⟩
    · let a := k-i-p
      have ha0 : 0≤a := hLoss k p hR
      have he' : d=a+t-1+D*g := by dsimp [a,q] at *; omega
      have hle : a≤d := by have := Int.mul_nonneg (by omega : 0≤D) hg; omega
      have hR' : R k (k-i-a) := by
        have heq : k-i-a=p := by dsimp [a]; omega
        rw [heq]; exact hR
      obtain ⟨m,hm,_,hkm,_⟩ := (hM a k ha0).mp hR'
      exact Or.inl ⟨a,m,g,ha0,hle,hm,hg,he',hkm⟩
    · let a := j-i-p
      have ha0 : 0≤a := hLoss j p hR
      obtain ⟨hj,hp,_⟩ := hI j p hR
      have hb := (hB.2 j k hj hjk).2
      have hm0 := Int.mul_nonneg (by omega : 0≤D) hh
      have hle : a≤d := by
        by_cases hle : a≤d
        · exact hle
        · have hqge : p+(k-j) ≤ q := by dsimp [a,q] at *; omega
          have hm2 := Int.mul_le_mul_of_nonneg_left hqge (by omega : 0≤D)
          have hm3 := Int.mul_nonneg (by omega : 0≤D) hp
          simp only [Int.mul_add,Int.mul_sub,Int.add_mul,Int.one_mul] at hm2 he hb
          omega
      have hR' : R j (j-i-a) := by
        have heq : j-i-a=p := by dsimp [a]; omega
        rw [heq]; exact hR
      obtain ⟨m,hm,_,_,_⟩ := (hM a j ha0).mp hR'
      obtain ⟨j0,hj0⟩ := (hF a ha0).2 m hm
      have hf := (hF a ha0).1 j0 hj0
      have hj0pos := (hI j0 (j0-i-a) hf.1).1
      have hcost := earliest_cost D S a j0 j hB hj0pos (hf.2 j hR')
      have hbound : t+(D+1)*q ≤ (j-i-a)+S k-S j := by
        have heq : j-i-a=p := by dsimp [a]; omega
        rw [heq]; omega
      have hb' := (full_cost_iff D S i t a d j k).mp hbound
      exact Or.inr ⟨a,j0,ha0,hle,hj0,by omega⟩
  · rintro ⟨hk,⟨z,hz⟩,h⟩
    have hk0 : 0≤k := by omega
    have hq : 0≤q := by dsimp [q]; omega
    have hc : Cong D (S k) (T+t+q) := ⟨z,by dsimp [q]; omega⟩
    apply (mass_iff D S T R t k q hD hI).mpr
    apply (relaxed_iff D S T R t k q hD ht hB hTr).mp
    refine ⟨hk0,hq,hc,?_⟩
    rcases h with ⟨a,m,g,ha,had,hm,hg,he,hkm⟩ | ⟨a,j,ha,had,hj,hb⟩
    · have hco : Cong D (S k-k) (T-i-a) := by
        refine ⟨z-g,?_⟩
        rw [Int.mul_sub]
        omega
      have hR := (hM a k ha).mpr ⟨m,hm,by omega,hkm,hco⟩
      exact Or.inl ⟨k-i-a,hR,by have := Int.mul_nonneg (by omega : 0≤D) hg; dsimp [q]; omega⟩
    · have hR := ((hF a ha).1 j hj).1
      exact Or.inr ⟨j,j-i-a,hR,(full_cost_iff D S i t a d j k).mpr hb⟩

-- Running extrema are sufficient, not merely heuristic summaries.
theorem minimum_bound (C : Int → Prop) (m A V : Int) (hm : C m)
    (hmin : ∀ c, C c → m≤c) : (∃ c, C c ∧ V≤A-c) ↔ V≤A-m := by
  constructor
  · rintro ⟨c,hc,hv⟩; have := hmin c hc; omega
  · intro h; exact ⟨m,hm,h⟩

theorem maximum_bound (C : Int → Prop) (m k : Int) (hm : C m)
    (hmax : ∀ c, C c → c≤m) : (∃ c, C c ∧ k≤c) ↔ k≤m := by
  constructor
  · rintro ⟨c,hc,hk⟩; exact Int.le_trans hk (hmax c hc)
  · intro h; exact ⟨m,hm,h⟩

#print axioms mass_iff
#print axioms advance_trunc
#print axioms relaxed_iff
#print axioms reach_inv_trunc
#print axioms advance_loss_mono
#print axioms loss_segment
#print axioms full_cost_iff
#print axioms earliest_cost
#print axioms partial_loss_iff
#print axioms reach_loss_nonneg
#print axioms loss_sweep_iff
#print axioms minimum_bound
#print axioms maximum_bound

end SameLaneLoss8
