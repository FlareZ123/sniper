import GreedyCertificate116

namespace GreedyCertificate116

-- The source is an infinite increasing enumeration with two seeds.
def Increasing (e : Nat → Nat) : Prop := ∀ i j, i < j → e i < e j

def Range (e : Nat → Nat) (n : Nat) : Prop := ∃ i, e i = n

def EarlierSum (e : Nat → Nat) (k n : Nat) : Prop :=
  ∃ a b, a < b ∧ b < k ∧ e a + e b = n

def SourceGreedy (f g : Nat) (e : Nat → Nat) : Prop :=
  Increasing e ∧ e 0 = f ∧ e 1 = g ∧
  ∀ k, 1 ≤ k →
    ¬ EarlierSum e (k+1) (e (k+1)) ∧
    ∀ n, e k < n → n < e (k+1) → EarlierSum e (k+1) n

def GapPeriod (e : Nat → Nat) (k p : Nat) : Prop :=
  ∀ i, k ≤ i → e (i+p+1) - e (i+p) = e (i+1) - e i

def EventualMembershipPeriod (S : Nat → Prop) (p : Nat) : Prop :=
  0 < p ∧ ∃ t, PeriodicFrom S t p

def EventualGapPeriod (e : Nat → Nat) (p : Nat) : Prop :=
  0 < p ∧ ∃ k, GapPeriod e k p

theorem increasing_le {e : Nat → Nat} (he : Increasing e) {i j : Nat} (h : i ≤ j) : e i ≤ e j := by
  rcases Nat.lt_or_eq_of_le h with hh | hh
  · exact Nat.le_of_lt (he i j hh)
  · exact hh ▸ Nat.le_refl _

theorem index_le {e : Nat → Nat} (he : Increasing e) {i j : Nat} (h : e i ≤ e j) : i ≤ j := by
  by_cases hij : i ≤ j
  · exact hij
  · have hh := he j i (by omega)
    omega

theorem index_lt {e : Nat → Nat} (he : Increasing e) {i j : Nat} (h : e i < e j) : i < j := by
  by_cases hij : i < j
  · exact hij
  · have hh := increasing_le he (show j ≤ i by omega)
    omega

theorem enumeration_unbounded {e : Nat → Nat} (he : Increasing e) : ∀ i, i ≤ e i := by
  intro i
  induction i with
  | zero => omega
  | succ i ih => have h := he i (i+1) (by omega); omega

-- Every threshold has a first index, with all earlier entries below it.
theorem first_at_least {e : Nat → Nat} (he : Increasing e) (t : Nat) :
    ∃ k, t ≤ e k ∧ ∀ i, i < k → e i < t := by
  have h : ∀ N, t ≤ e N → ∃ k, k ≤ N ∧ t ≤ e k ∧ ∀ i, i<k → e i<t := by
    intro N
    induction N with
    | zero =>
      intro hN
      exact ⟨0,by omega,hN,by intro i hi; omega⟩
    | succ N ih =>
      intro hN
      by_cases hh : t ≤ e N
      · obtain ⟨k,hk,h1,h2⟩ := ih hh
        exact ⟨k,by omega,h1,h2⟩
      · refine ⟨N+1,by omega,hN,?_⟩
        intro i hi
        have hle := increasing_le he (show i≤N by omega)
        omega
  obtain ⟨k,hk,ht,hprev⟩ := h t (enumeration_unbounded he t)
  exact ⟨k,ht,hprev⟩

-- If a positive strict sum is at most e k, its summands precede k.
theorem earlierSum_iff {e : Nat → Nat} (he : Increasing e) (h0 : 0 < e 0)
    {k n : Nat} (hn : n ≤ e k) :
    StrictSum (Range e) n ↔ EarlierSum e k n := by
  constructor
  · rintro ⟨a,b,ha,hab,⟨ia,hia⟩,⟨ib,hib⟩,hs⟩
    have hlt : ia<ib := index_lt he (by omega)
    have hb : e ib < e k := by omega
    exact ⟨ia,ib,hlt,index_lt he hb,by omega⟩
  · rintro ⟨a,b,hab,hbk,hs⟩
    have ha := increasing_le he (show 0≤a by omega)
    exact ⟨e a,e b,by omega,he a b hab,⟨a,rfl⟩,⟨b,rfl⟩,hs⟩

-- Exact correspondence with the paper's least-next-entry definition.
theorem source_rule_equivalence {f g : Nat} {e : Nat → Nat}
    (hf : 0<f) (hfg : f<g) (he : Increasing e) (hfirst : e 0=f) (hsecond : e 1=g) :
    SourceGreedy f g e ↔ Greedy f g (Range e) := by
  have h0 : 0 < e 0 := by omega
  constructor
  · intro hs
    refine ⟨?_,?_⟩
    · intro n hn
      constructor
      · rintro ⟨i,hi⟩
        have hle : i≤1 := index_le he (by omega)
        have : i=0 ∨ i=1 := by omega
        rcases this with hh | hh
        · left; rw [hh] at hi; omega
        · right; rw [hh] at hi; omega
      · intro hh
        rcases hh with hh | hh
        · exact ⟨0,by omega⟩
        · exact ⟨1,by omega⟩
    · intro n hn
      constructor
      · rintro ⟨i,hi⟩ hsum
        have hi2 : 1<i := index_lt he (by omega)
        have hh := (hs.2.2.2 (i-1) (by omega)).1
        have eqi : i-1+1=i := by omega
        rw [eqi] at hh
        apply hh
        rw [hi]
        exact (earlierSum_iff he h0 (show n≤e i by omega)).mp hsum
      · intro hnot
        obtain ⟨k,hk,hprev⟩ := first_at_least he n
        by_cases hkn : e k=n
        · exact ⟨k,hkn⟩
        · have hk2 : 1<k := index_lt he (by omega)
          have hpre := hprev (k-1) (by omega)
          have hk1 := hs.2.2.2 (k-1) (by omega)
          have eqi : k-1+1=k := by omega
          rw [eqi] at hk1
          exact False.elim (hnot ((earlierSum_iff he h0 (show n≤e k by omega)).mpr (hk1.2 n hpre (by omega))))
  · intro hs
    refine ⟨he,hfirst,hsecond,?_⟩
    intro k hk
    have hgt : g<e (k+1) := by
      have hh := he 1 (k+1) (by omega)
      omega
    have hmem : Range e (e (k+1)) := ⟨k+1,rfl⟩
    refine ⟨?_,?_⟩
    · intro hsum
      exact (hs.2 _ hgt).mp hmem ((earlierSum_iff he h0 (Nat.le_refl _)).mpr hsum)
    · intro n hn1 hn2
      have hgek := increasing_le he hk
      have hgn : g<n := by omega
      have hnmem : ¬ Range e n := by
        rintro ⟨i,hi⟩
        have h1 : k<i := index_lt he (by omega)
        have h2 : i<k+1 := index_lt he (by omega)
        omega
      have hsum : StrictSum (Range e) n := by
        apply Classical.byContradiction
        intro hh
        exact hnmem ((hs.2 n hgn).mpr hh)
      exact (earlierSum_iff he h0 (by omega)).mp hsum

-- Gap period yields an exact positive translation of the enumerating map.
theorem gap_translation {e : Nat → Nat} (he : Increasing e) {k p : Nat}
    (hp : 0<p) (hgap : GapPeriod e k p) :
    ∃ m, 0<m ∧ ∀ i, k≤i → e (i+p)=e i+m := by
  let m := e (k+p)-e k
  have hkp : e k<e (k+p) := he k (k+p) (by omega)
  have hm : 0<m := by dsimp [m]; omega
  refine ⟨m,hm,?_⟩
  intro i hi
  have aux : ∀ d, e (k+d+p)=e (k+d)+m := by
    intro d
    induction d with
    | zero => simp [m]; omega
    | succ d ih =>
      have hg := hgap (k+d) (by omega)
      have h1 := he (k+d) (k+d+1) (by omega)
      have h2 := he (k+d+p) (k+d+p+1) (by omega)
      have eqi : k+(d+1)+p=k+d+p+1 := by omega
      rw [eqi]
      have eqj : k+(d+1)=k+d+1 := by omega
      rw [eqj]
      omega
  have hh := aux (i-k)
  have eqi : k+(i-k)=i := by omega
  rwa [eqi] at hh

theorem translation_to_membership {e : Nat → Nat} (he : Increasing e) {k p m : Nat}
    (ht : ∀ i, k≤i → e (i+p)=e i+m) : PeriodicFrom (Range e) (e k) m := by
  intro n hn
  constructor
  · rintro ⟨i,hi⟩
    have hik : k≤i := index_le he (by omega)
    exact ⟨i+p,by rw [ht i hik,hi]⟩
  · rintro ⟨j,hj⟩
    have hjk : k+p≤j := index_le he (by rw [ht k (by omega)]; omega)
    have hh := ht (j-p) (by omega)
    have eqj : j-p+p=j := by omega
    rw [eqj] at hh
    exact ⟨j-p,by omega⟩

-- Membership period yields a constant number of entries per repeated block.
-- The chosen index k may be any entry in the periodic tail.
theorem membership_translation {e : Nat → Nat} (he : Increasing e) {t m k : Nat}
    (hm : 0<m) (hper : PeriodicFrom (Range e) t m) (hk : t≤e k) :
    ∃ p, 0<p ∧ ∀ i, k≤i → e (i+p)=e i+m := by
  obtain ⟨j,hj⟩ := (hper (e k) hk).mp ⟨k,rfl⟩
  have hjk : k<j := index_lt he (by omega)
  let p:=j-k
  have hp : 0<p := by dsimp [p]; omega
  refine ⟨p,hp,?_⟩
  have hbase : e (k+p)=e k+m := by
    have eqj : k+p=j := by dsimp [p]; omega
    rw [eqj,hj]
  have aux : ∀ d, e (k+d+p)=e (k+d)+m := by
    intro d
    induction d with
    | zero => simpa using hbase
    | succ d ih =>
      let i:=k+d
      have hih : e (i+p)=e i+m := ih
      have hnext : e i<e (i+1) := he i (i+1) (by omega)
      have hi : t≤e i := Nat.le_trans hk (increasing_le he (show k≤i by dsimp [i]; omega))
      obtain ⟨l,hl⟩ := (hper (e (i+1)) (by omega)).mp ⟨i+1,rfl⟩
      have hli : i+p<l := index_lt he (by omega)
      have hle : e (i+p+1)≤e l := increasing_le he (by omega)
      have hlt : e (i+p)<e (i+p+1) := he _ _ (by omega)
      by_cases hEq : e (i+p+1)=e (i+1)+m
      · have eqi : k+(d+1)+p=i+p+1 := by dsimp [i]; omega
        have eqj : k+(d+1)=i+1 := by dsimp [i]; omega
        rwa [eqi,eqj]
      · have hlt2 : e (i+p+1)<e (i+1)+m := by omega
        let n:=e (i+p+1)-m
        have hn1 : e i<n := by dsimp [n]; omega
        have hn2 : n<e (i+1) := by dsimp [n]; omega
        have eqn : n+m=e (i+p+1) := by dsimp [n]; omega
        have hmem : Range e (n+m) := ⟨i+p+1,eqn.symm⟩
        obtain ⟨l',hl'⟩ := (hper n (by omega)).mpr hmem
        have h1 : i<l' := index_lt he (by omega)
        have h2 : l'<i+1 := index_lt he (by omega)
        omega
  intro i hi
  have hh := aux (i-k)
  have eqi : k+(i-k)=i := by omega
  rwa [eqi] at hh

theorem translation_to_gap {e : Nat → Nat} {k p m : Nat}
    (ht : ∀ i, k≤i → e (i+p)=e i+m) : GapPeriod e k p := by
  intro i hi
  have h1:=ht i hi
  have h2:=ht (i+1) (by omega)
  have eqi : i+p+1=i+1+p := by omega
  rw [eqi,h2,h1]
  omega

theorem eventual_equivalence {e : Nat → Nat} (he : Increasing e) :
    (∃ p, EventualGapPeriod e p) ↔ ∃ m, EventualMembershipPeriod (Range e) m := by
  constructor
  · rintro ⟨p,hp,k,hgap⟩
    obtain ⟨m,hm,ht⟩ := gap_translation he hp hgap
    exact ⟨m,hm,e k,translation_to_membership he ht⟩
  · rintro ⟨m,hm,t,hper⟩
    obtain ⟨k,hk,_⟩ := first_at_least he t
    obtain ⟨p,hp,ht⟩ := membership_translation he hm hper hk
    exact ⟨p,hp,k,translation_to_gap ht⟩

-- Multiples of an eventual period work throughout the same tail.
theorem period_multiple {S : Nat → Prop} {t p : Nat} (hper : PeriodicFrom S t p) :
    ∀ q n, t≤n → (S n ↔ S (n+q*p)) := by
  intro q
  induction q with
  | zero => intro n hn; simp
  | succ q ih =>
    intro n hn
    have h1 := ih n hn
    have h2 := hper (n+q*p) (by omega)
    have he : n+(q+1)*p=n+q*p+p := by rw [Nat.add_mul]; simp; omega
    rw [he]
    exact h1.trans h2

-- A second positive eventual period cannot permit an earlier onset than the
-- first period: shifting both points far enough by that second period moves
-- them into the first one's certified tail.
theorem earlier_period_transfer {S : Nat → Prop} {t u m p : Nat}
    (hp : 0<p) (h1 : PeriodicFrom S t m) (h2 : PeriodicFrom S u p) :
    PeriodicFrom S u m := by
  intro n hn
  let q := t+1
  have hq : q≤q*p := Nat.le_mul_of_pos_right q hp
  have hnt : t≤n+q*p := by
    have hqt : t < q := by dsimp [q]; omega
    omega
  have hm1 := period_multiple h2 q n hn
  have hm2 := period_multiple h2 q (n+m) (by omega)
  have h := h1 (n+q*p) hnt
  have he : n+q*p+m=n+m+q*p := by omega
  rw [he] at h
  exact hm1.trans (h.trans hm2.symm)

-- Euclidean division proves minimal characteristic period divides all others.
theorem least_membership_period_dvd {S : Nat → Prop} {m p : Nat}
    (hm : EventualMembershipPeriod S m)
    (hmin : ∀ r, EventualMembershipPeriod S r → m≤r)
    (hp : EventualMembershipPeriod S p) : m ∣ p := by
  obtain ⟨hmpos,t,ht⟩ := hm
  obtain ⟨hppos,u,hu⟩ := hp
  let r:=p%m
  let q:=p/m
  have hrlt : r<m := Nat.mod_lt p hmpos
  have he : p=q*m+r := by
    have hh := Nat.div_add_mod p m
    rw [Nat.mul_comm m] at hh
    exact hh.symm
  by_cases hr : r=0
  · exact Nat.dvd_of_mod_eq_zero hr
  · have hper : PeriodicFrom S (max t u) r := by
      intro n hn
      have hnt : t≤n := Nat.le_trans (Nat.le_max_left _ _) hn
      have hnu : u≤n := Nat.le_trans (Nat.le_max_right _ _) hn
      have h1 := hu n hnu
      have h2 := period_multiple ht q (n+r) (by omega)
      have hh : n+r+q*m=n+p := by omega
      rw [hh] at h2
      exact h1.trans h2.symm
    have h := hmin r ⟨by omega,max t u,hper⟩
    omega

-- The number p of entries in one least-modulus tail block is the least gap
-- period, and the index k of the first entry at or above the minimal
-- characteristic onset is the least gap onset, even allowing larger periods.
theorem exact_gap_minima {e : Nat → Nat} (he : Increasing e) {t m k p : Nat}
    (hm : 0<m) (hp : 0<p) (hper : PeriodicFrom (Range e) t m)
    (hmmin : ∀ r, EventualMembershipPeriod (Range e) r → m≤r)
    (htmin : ∀ u, PeriodicFrom (Range e) u m → t≤u)
    (hk : t≤e k) (hprev : ∀ i, i<k → e i<t)
    (htranslate : ∀ i, k≤i → e (i+p)=e i+m) :
    GapPeriod e k p ∧
    (∀ p', EventualGapPeriod e p' → p≤p') ∧
    (∀ k' p', 0<p' → GapPeriod e k' p' → k≤k') := by
  refine ⟨translation_to_gap htranslate,?_,?_⟩
  · intro p' hp'
    obtain ⟨hp'pos,k',hg⟩ := hp'
    obtain ⟨m',hm',ht'⟩ := gap_translation he hp'pos hg
    have hper' := translation_to_membership he ht'
    have hml := hmmin m' ⟨hm',e k',hper'⟩
    let i:=max k k'
    have h1 := htranslate i (Nat.le_max_left _ _)
    have h2 := ht' i (Nat.le_max_right _ _)
    by_cases hpp : p≤p'
    · exact hpp
    · have hlt := he (i+p') (i+p) (by omega)
      omega
  · intro k' p' hp' hg
    obtain ⟨m',hm',ht'⟩ := gap_translation he hp' hg
    have hper' := translation_to_membership he ht'
    have h := earlier_period_transfer hm' hper hper'
    have htk' := htmin (e k') h
    by_cases hkk : k≤k'
    · exact hkk
    · have hh := hprev k' (by omega)
      omega

#print axioms source_rule_equivalence
#print axioms eventual_equivalence
#print axioms least_membership_period_dvd
#print axioms exact_gap_minima
end GreedyCertificate116
