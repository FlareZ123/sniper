import PLRSSignedFinite120
import PLRSSignedSource120
import PLRSSignedBound120

namespace SignedBridge120
open SignedEndpoint120 SignedSource120 SignedBound120

def pairsFor (c b : Nat → Nat) (j : Nat) : List Pair := (List.range j).map (fun i => (c (i+1),b (i+1)))
def natSum (f : Nat → Nat) (k : Nat) : Nat := ((List.range k).map f).sum

theorem natSum_succ (f : Nat → Nat) (k : Nat) : natSum f (k+1)=natSum f k+f k := by
  simp [natSum,List.range_succ,List.map_append,List.sum_append]

theorem natSum_add (f g : Nat → Nat) (k : Nat) : natSum (fun i => f i+g i) k=natSum f k+natSum g k := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [natSum_succ,ih]; omega

theorem natSum_mono (f g : Nat → Nat) (k : Nat) (h : ∀ i, i<k → f i≤g i) : natSum f k≤natSum g k := by
  induction k with
  | zero => exact Nat.le_refl 0
  | succ k ih =>
    rw [natSum_succ,natSum_succ]
    have hp := ih (fun i hi => h i (by omega))
    have hc := h k (by omega)
    omega

theorem natSum_congr (f g : Nat → Nat) (k : Nat) (h : ∀ i, i<k → f i=g i) : natSum f k=natSum g k := by
  unfold natSum
  rw [List.map_congr_left (fun i hi => h i (List.mem_range.mp hi))]

theorem natSum_single (f : Nat → Nat) (k a : Nat) :
    natSum (fun i => if i=a then f i else 0) k = if a<k then f a else 0 := by
  induction k with
  | zero => simp [natSum]
  | succ k ih =>
    rw [natSum_succ,ih]
    by_cases h : a<k
    · simp [h,show a<k+1 by omega,show k≠a by omega]
    · by_cases he : k=a
      · subst a; simp
      · simp [h,he,show ¬a<k+1 by omega]

theorem pairs_length (c b : Nat → Nat) (j : Nat) : (pairsFor c b j).length=j := by simp [pairsFor]

theorem pairs_succ (c b : Nat → Nat) (j : Nat) :
    pairsFor c b (j+1)=pairsFor c b j++[(c (j+1),b (j+1))] := by
  simp [pairsFor,List.range_succ,List.map_append]

theorem pairs_at (c b : Nat → Nat) (j i : Nat) (hi : 0<i) (hj : i≤j) :
    pairAt (pairsFor c b j) i=(c i,b i) := by
  unfold pairAt pairsFor
  rw [if_neg (by omega),List.getElem?_map,List.getElem?_range (by omega)]
  simp [show i-1+1=i by omega]

theorem pairs_total (c b : Nat → Nat) (j : Nat) :
    total (pairsFor c b j)=natSum (fun i=>c (i+1)) j := by
  simp [total,pairsFor,natSum,List.map_map,Function.comp_def]

theorem pairs_conv (c b : Nat → Nat) (j : Nat) :
    conv (pairsFor c b j)=natSum (fun i=>c (i+1)*b (j-i)) j := by
  unfold conv natSum
  congr 1
  apply List.ext_getElem
  · simp [List.length_zipWith,pairs_length]
  · intro i h1 h2
    simp only [List.getElem_zipWith,List.getElem_reverse,pairsFor,List.getElem_map,List.getElem_range,List.length_map,List.length_range]
    have hi : i<j := by simpa using h2
    rw [show j-1-i+1=j-i by omega]

-- All reflected contributions with both indices already present, including zero endpoints.
def refTerm (c b : Nat → Nat) (m j i : Nat) : Nat := if i≤j ∧ m-i≤j then c i*b (m-i) else 0
def refl (c b : Nat → Nat) (m j : Nat) : Nat := natSum (refTerm c b m j) (m+1)

theorem refl_mono (c b : Nat → Nat) (m j : Nat) (hj : j≤m) : refl c b m j≤refl c b m m := by
  unfold refl
  apply natSum_mono
  intro i hi
  unfold refTerm
  have him : i≤m := by omega
  simp [him,show m-i≤m by omega]; split <;> omega

theorem refl_one (c b : Nat → Nat) (m : Nat) (hm : 2≤m) (hb1 : b 1=0) : refl c b m 1=0 := by
  unfold refl
  rw [natSum_congr _ (fun _=>0) _]
  · have hz : ∀ k, natSum (fun _=>0) k=0 := by
      intro k; induction k with
      | zero => rfl
      | succ k ih => simp [natSum_succ,ih]
    exact hz _
  · intro i hi
    unfold refTerm
    split
    · rename_i h
      have he : i=1 ∧ m-i=1 := by omega
      rw [he.2,hb1,Nat.mul_zero]
    · rfl

theorem refl_succ (c b : Nat → Nat) (m j : Nat) (hj : j+1≤m)
    (hc0 : c 0=0) (hb0 : b 0=0) :
    refl c b m (j+1)=refl c b m j+extra m (pairsFor c b j) (c (j+1)) (b (j+1)) := by
  unfold refl extra
  rw [pairs_length]
  by_cases hlt : 2*(j+1)<m
  · simp [hlt]
    apply natSum_congr
    intro i hi
    unfold refTerm
    simp only [show ¬(i≤j+1 ∧ m-i≤j+1) by omega,show ¬(i≤j ∧ m-i≤j) by omega,ite_false]
  · by_cases heq : 2*(j+1)=m
    · simp [hlt,heq]
      have hterms : ∀ i, i<m+1 → refTerm c b m (j+1) i =
          refTerm c b m j i+(if i=j+1 then c i*b (m-i) else 0) := by
        intro i hi
        unfold refTerm
        by_cases he : i=j+1
        · subst i; simp [show m-(j+1)=j+1 by omega,show ¬j+1≤j by omega]
        · simp only [he,show ¬(i≤j+1 ∧ m-i≤j+1) by omega,show ¬(i≤j ∧ m-i≤j) by omega,ite_false,Nat.add_zero]
      rw [natSum_congr _ _ _ hterms,natSum_add,natSum_single]
      simp [show j+1<m+1 by omega,show m-(j+1)=j+1 by omega]
    · simp only [hlt,heq,if_false]
      have hterms : ∀ i, i<m+1 → refTerm c b m (j+1) i =
          refTerm c b m j i+(if i=j+1 then c i*b (m-i) else 0)+
            (if i=m-(j+1) then c i*b (m-i) else 0) := by
        intro i hi
        unfold refTerm
        by_cases h1 : i=j+1
        · subst i
          simp [show m-(j+1)≤j+1 by omega,show j+1≠m-(j+1) by omega,show ¬j+1≤j by omega]
        · by_cases h2 : i=m-(j+1)
          · subst i
            simp [h1,show m-(m-(j+1))=j+1 by omega,show m-(j+1)≤j+1 by omega,show ¬j+1≤j by omega]
          · have hc : (i≤j+1 ∧ m-i≤j+1) ↔ (i≤j ∧ m-i≤j) := by omega
            simp only [h1,h2,hc,ite_false,Nat.add_zero]
      rw [natSum_congr _ _ _ hterms,natSum_add,natSum_add,natSum_single,natSum_single]
      simp [show j+1<m+1 by omega,show m-(j+1)<m+1 by omega,show m-(m-(j+1))=j+1 by omega]
      by_cases hz : m-(j+1)=0
      · simp [hz,hc0,hb0,pairAt]
      · rw [pairs_at _ _ _ _ (by omega) (by omega)]
        simp [Nat.add_assoc]

theorem natSum_shift (f : Nat → Nat) (k : Nat) :
    natSum f (k+1)=f 0+natSum (fun i => f (i+1)) k := by
  simp [natSum,List.range_succ_eq_map,List.map_map,Function.comp_def,Nat.succ_eq_add_one]

theorem natSum_prefix_le (f : Nat → Nat) (j m : Nat) (hj : j≤m) : natSum f j≤natSum f m := by
  induction m with
  | zero =>
    have he : j=0 := by omega
    rw [he]
    exact Nat.le_refl _
  | succ m ih =>
    by_cases h : j≤m
    · have hp := ih h
      rw [natSum_succ]
      omega
    · have he : j=m+1 := by omega
      subst j; exact Nat.le_refl _

theorem refl_full (c b : Nat → Nat) (m : Nat) (hm : 0<m) (hc0 : c 0=0) (hb0 : b 0=0) :
    refl c b m m=natSum (fun i => c (i+1)*b (m-(i+1))) (m-1) := by
  unfold refl
  rw [natSum_congr _ (fun i=>c i*b (m-i)) _ (by
    intro i hi; unfold refTerm; simp [show i≤m by omega,show m-i≤m by omega])]
  rw [natSum_shift]
  simp [hc0]
  have h := natSum_succ (fun i=>c (i+1)*b (m-(i+1))) (m-1)
  simp [show m-1+1=m by omega,hb0] at h
  exact h

def stateFor (c b : Nat → Nat) (m j : Nat) : State := ⟨pairsFor c b j,refl c b m j⟩

theorem stateFor_succ (c b : Nat → Nat) (m j : Nat) (hj : j+1≤m) (hc0 : c 0=0) (hb0 : b 0=0) :
    stateFor c b m (j+1)=nextState m (stateFor c b m j) (c (j+1)) (b (j+1)) := by
  simp only [stateFor,nextState,pairs_succ,refl_succ c b m j hj hc0 hb0]

theorem path_append {m ell n k : Nat} {s t u : State} (h1 : Path m ell n s t)
    (h2 : Path m ell k t u) : Path m ell (n+k) s u := by
  induction h1 with
  | nil => simpa using h2
  | @cons n s t c b hstep hp ih =>
    have he : n+1+k=n+k+1 := by omega
    rw [he]
    exact Path.cons hstep (ih h2)

-- A literal integer prefix satisfying the necessary conditions yields a legal path.
theorem path_from_prefix (c b : Nat → Nat) (m ell : Nat) (hm : 2≤m) (hell : 2≤ell) (hell' : ell≤m)
    (hc0 : c 0=0) (hb0 : b 0=0) (hc1 : c 1=1) (hb1 : b 1=0) (hbm : b m=0)
    (hsum : natSum (fun i=>c (i+1)) m≤m+1)
    (hrec : ∀ j, 1≤j → j≤m → natSum (fun i=>c (i+1)) j+b j = j+natSum (fun i=>c (i+1)*b (j-(i+1))) (j-1))
    (hbefore : ∀ j, 2≤j → j<ell → c j=0) (hat : 0<c ell)
    (hcap : ∀ j, j≤m → b j≤min ell (m-j)) :
    Path m ell (m-1) start (stateFor c b m m) := by
  have hrefl : refl c b m m≤1 := by
    rw [refl_full _ _ _ (by omega) hc0 hb0]
    have h := hrec m (by omega) (by omega)
    rw [hbm] at h
    omega
  have hstart : stateFor c b m 1=start := by
    simp [stateFor,start,pairsFor,hc1,hb1,refl_one c b m hm hb1]
  have hstep : ∀ j, 1≤j → j+1≤m → StepOK m ell (stateFor c b m j) (c (j+1)) (b (j+1)) := by
    intro j hj hjm
    unfold StepOK
    simp only [stateFor,pairs_length,pairs_total,pairs_conv]
    refine ⟨hjm,?_,hcap _ hjm,fun h => hbefore _ (by omega) h,fun h=>by rw [h]; exact hat,?_,?_⟩
    · have h := natSum_prefix_le (fun i=>c (i+1)) (j+1) m hjm
      rw [natSum_succ] at h
      omega
    · have h := hrec (j+1) (by omega) hjm
      rw [natSum_succ] at h
      have he : natSum (fun i => c (i+1)*b (j+1-(i+1))) (j+1-1) = natSum (fun i => c (i+1)*b (j-i)) j := by
        simp only [Nat.add_sub_cancel]
        apply natSum_congr
        intro i hi
        rw [show j+1-(i+1)=j-i by omega]
      rw [he] at h
      exact h
    · rw [← refl_succ c b m j hjm hc0 hb0]
      exact Nat.le_trans (refl_mono c b m (j+1) hjm) hrefl
  have hall : ∀ j, 1≤j → j≤m → Path m ell (j-1) start (stateFor c b m j) := by
    intro j
    induction j with
    | zero => omega
    | succ j ih =>
      intro hj hjm
      by_cases hz : j=0
      · subst j; rw [hstart]; exact Path.nil start
      · have hp := ih (by omega) (by omega)
        have hs : Path m ell 1 (stateFor c b m j) (stateFor c b m (j+1)) := by
          rw [stateFor_succ c b m j hjm hc0 hb0]
          exact Path.cons (hstep j (by omega) hjm) (Path.nil _)
        have ha := path_append hp hs
        have he : j-1+1=j+1-1 := by omega
        rw [he] at ha
        exact ha
  exact hall m (by omega) (by omega)

def intSum (f : Nat → Int) (k : Nat) : Int := ((List.range k).map f).sum

theorem intSum_succ (f : Nat → Int) (k : Nat) : intSum f (k+1)=intSum f k+f k := by
  simp [intSum,List.range_succ,List.map_append,List.sum_append]

theorem intSum_congr (f g : Nat → Int) (k : Nat) (h : ∀ i, i<k → f i=g i) : intSum f k=intSum g k := by
  unfold intSum
  rw [List.map_congr_left (fun i hi => h i (List.mem_range.mp hi))]

theorem natSum_cast (f : Nat → Nat) (k : Nat) : (natSum f k:Int)=intSum (fun i=>(f i:Int)) k := by
  induction k with
  | zero => rfl
  | succ k ih => rw [natSum_succ,Int.natCast_add,intSum_succ,ih]

theorem prefix_rec_nat (c : Nat → Nat) (B : Nat → Int) (m j : Nat)
    (hj : 1≤j) (hjm : j≤m) (hb0 : B 0=0) (hnonneg : ∀ i, i≤m → 0≤B i)
    (hrec : B j=dot c B j (j-1)+(j:Int)-csum c j) :
    natSum (fun i=>c (i+1)) j+(B j).toNat = j+natSum (fun i=>c (i+1)*(B (j-(i+1))).toNat) (j-1) := by
  have hcast := natSum_cast (fun i=>c (i+1)) j
  change (natSum (fun i=>c (i+1)) j:Int)=csum c j at hcast
  have hdot := natSum_cast (fun i=>c (i+1)*(B (j-(i+1))).toNat) (j-1)
  have he : intSum (fun i=>((c (i+1)*(B (j-(i+1))).toNat:Nat):Int)) (j-1)=dot c B j (j-1) := by
    change intSum _ _=intSum _ _
    apply intSum_congr
    intro i hi
    rw [Int.natCast_mul,Int.toNat_of_nonneg (hnonneg _ (by omega))]
  rw [he] at hdot
  have hjcast := Int.toNat_of_nonneg (hnonneg j hjm)
  omega

def revGaps (B : Nat → Int) (n : Nat) : List Int := (List.range n).reverse.map B

theorem revGaps_succ (B : Nat → Int) (n : Nat) : revGaps B (n+1)=B n::revGaps B n := by
  simp [revGaps,List.range_succ,List.reverse_append]

theorem initGaps_eq (c : Nat → Nat) (B : Nat → Int) (m : Nat)
    (hb0 : B 0=0) (hnonneg : ∀ i, i≤m → 0≤B i) :
    initGaps (pairsFor c (fun i=>(B i).toNat) m)=revGaps B (m+1) := by
  apply List.ext_getElem?
  intro i
  unfold initGaps revGaps
  by_cases hi : i<m
  · rw [List.getElem?_append_left (by simp [pairs_length]; omega)]
    rw [List.getElem?_map,List.getElem?_reverse (by simp [pairs_length]; omega)]
    rw [pairs_length]
    unfold pairsFor
    rw [List.getElem?_map,List.getElem?_range (by omega)]
    rw [List.getElem?_map (f:=B),List.getElem?_reverse (l:=List.range (m+1)) (i:=i) (by simp; omega),List.length_range,List.getElem?_range (by omega)]
    simp [show m-1-i+1=m-i by omega,show m+1-1-i=m-i by omega]
    have hp := hnonneg (m-i) (by omega)
    omega
  · rw [List.getElem?_append_right (by simp [pairs_length]; omega)]
    simp only [List.length_map,List.length_reverse,pairs_length]
    by_cases he : i=m
    · subst i
      simp only [Nat.sub_self,List.getElem?_cons_zero]
      rw [List.getElem?_map,List.getElem?_reverse (by simp),List.length_range,List.getElem?_range (by omega)]
      simp [hb0]
    · have hbig : m+1≤i := by omega
      rw [List.getElem?_eq_none (by simp; omega)]
      rw [List.getElem?_eq_none (by simp; omega)]

theorem nextGap_eq (c b : Nat → Nat) (B : Nat → Int) (m n N : Nat) (hn : m+1≤n) :
    nextGap (pairsFor c b m) N (revGaps B n)=dot c B n m+(N:Int)*B (n-(m+1))+(m:Int)-csum c m+2-(N:Int) := by
  unfold nextGap
  have hsum : (total (pairsFor c b m):Int)=csum c m := by
    rw [pairs_total,natSum_cast]
    rfl
  have hzip : (List.zipWith (fun c b => (c.1:Int)*b) (pairsFor c b m) (revGaps B n)).sum=dot c B n m := by
    unfold dot
    congr 1
    apply List.ext_getElem
    · simp [List.length_zipWith,pairs_length,revGaps,show m≤n by omega]
    · intro i h1 h2
      simp only [List.getElem_zipWith,pairsFor,revGaps,List.getElem_map,List.getElem_reverse,List.length_range,List.length_map,List.getElem_range]
      rw [show n-1-i=n-(i+1) by omega]
  have hget : (revGaps B n)[m]?.getD 0=B (n-(m+1)) := by
    unfold revGaps
    rw [List.getElem?_map,List.getElem?_reverse (by simp; omega),List.length_range,List.getElem?_range (by omega)]
    simp [show n-1-m=n-(m+1) by omega]
  rw [hzip,hsum,pairs_length,hget]

-- If the literal signed recurrence has nonnegative values up to the penultimate
-- index and a negative final value, the executable tail relation records it.
theorem badTail_from_rec (c b : Nat → Nat) (B : Nat → Int) (m N n k : Nat) (hn : m+1≤n) (hk : 0<k)
    (hrec : ∀ j, m+1≤j → j<n+k → B j=dot c B j m+(N:Int)*B (j-(m+1))+(m:Int)-csum c m+2-(N:Int))
    (hpos : ∀ j, n≤j → j<n+k-1 → 0≤B j) (hbad : B (n+k-1)<0) :
    BadTail (pairsFor c b m) N k (revGaps B n) := by
  induction k generalizing n with
  | zero => omega
  | succ k ih =>
    cases k with
    | zero =>
      simp only [BadTail]
      rw [nextGap_eq c b B m n N hn,← hrec n hn (by omega)]
      simpa using hbad
    | succ k =>
      simp only [BadTail]
      rw [nextGap_eq c b B m n N hn,← hrec n hn (by omega)]
      refine ⟨hpos n (by omega) (by omega),?_⟩
      rw [← revGaps_succ]
      apply ih (n+1) (by omega) (by omega)
      · intro j hj hjk; exact hrec j hj (by omega)
      · intro j hj hjk; exact hpos j (by omega) (by omega)
      · have he : n+1+(k+1)-1=n+(k+1+1)-1 := by omega
        rw [he]
        exact hbad

theorem intSum_mono (f g : Nat → Int) (k : Nat) (h : ∀ i, i<k → f i≤g i) : intSum f k≤intSum g k := by
  induction k with
  | zero => simp [intSum]
  | succ k ih =>
    rw [intSum_succ,intSum_succ]
    have hp := ih (fun i hi=>h i (by omega))
    have hc := h k (by omega)
    omega

theorem intSum_single (f : Nat → Int) (k a : Nat) : intSum (fun i=>if i=a then f i else 0) k=if a<k then f a else 0 := by
  induction k with
  | zero => simp [intSum]
  | succ k ih =>
    rw [intSum_succ,ih]
    by_cases h : a<k
    · simp [h,show a<k+1 by omega,show k≠a by omega]
    · by_cases he : k=a
      · subst a; simp
      · simp [h,he,show ¬a<k+1 by omega]

theorem intSum_add (f g : Nat → Int) (k : Nat) : intSum (fun i=>f i+g i) k=intSum f k+intSum g k := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [intSum_succ,ih]; omega

theorem intSum_nonneg (f : Nat → Int) (k : Nat) (h : ∀ i, i<k → 0≤f i) : 0≤intSum f k := by
  induction k with
  | zero => simp [intSum]
  | succ k ih =>
    rw [intSum_succ]
    have hp := ih (fun i hi=>h i (by omega))
    have hc := h k (by omega)
    omega

theorem dot_nonneg (c : Nat → Nat) (B : Nat → Int) (n k : Nat) (h : ∀ j, j<n → 0≤B j) (hn : 0<n) :
    0≤dot c B n k := by
  apply intSum_nonneg
  intro i hi
  exact Int.mul_nonneg (Int.ofNat_nonneg _) (h _ (by omega))

theorem dot_first (c : Nat → Nat) (B : Nat → Int) (n k : Nat) (hk : 0<k) (hn : 0<n) (hc1 : c 1=1)
    (h : ∀ j, j<n → 0≤B j) : B (n-1)≤dot c B n k := by
  let f := fun i : Nat => (c (i+1):Int)*B (n-(i+1))
  have hs := intSum_mono (fun i=>if i=0 then f i else 0) f k (by
    intro i hi; by_cases he : i=0
    · simp [he]
    · simp [he,f]; exact Int.mul_nonneg (Int.ofNat_nonneg _) (h _ (by omega)))
  rw [intSum_single] at hs
  simp [hk,f,hc1] at hs
  exact hs

theorem dot_two (c : Nat → Nat) (B : Nat → Int) (n k ell : Nat) (hell : 2≤ell) (hell' : ell≤k)
    (hn : 0<n) (hc1 : c 1=1) (hcell : 0<c ell) (h : ∀ j, j<n → 0≤B j) :
    B (n-1)+B (n-ell)≤dot c B n k := by
  let f := fun i : Nat => (c (i+1):Int)*B (n-(i+1))
  have hs := intSum_mono (fun i=> (if i=0 then f i else 0)+(if i=ell-1 then f i else 0)) f k (by
    intro i hi
    by_cases h1 : i=0
    · simp [h1,show ¬0=ell-1 by omega]
    · by_cases h2 : i=ell-1
      · simp [h2,show ell-1≠0 by omega]
      · simp [h1,h2,f]; exact Int.mul_nonneg (Int.ofNat_nonneg _) (h _ (by omega)))
  rw [intSum_add,intSum_single,intSum_single] at hs
  simp [show 0<k by omega,show ell-1<k by omega,f,hc1,show ell-1+1=ell by omega] at hs
  have hmul := Int.mul_le_mul_of_nonneg_right (show (1:Int)≤(c ell:Int) by omega) (h (n-ell) (by omega))
  rw [Int.one_mul] at hmul
  change _≤dot c B n k at hs
  omega

theorem least_positive (c : Nat → Nat) (ell : Nat) (hell : 2≤ell) (hpos : 0<c ell) :
    ∃ i, 2≤i ∧ i≤ell ∧ 0<c i ∧ ∀ j, 2≤j → j<i → c j=0 := by
  induction ell using Nat.strongRecOn with
  | ind ell ih =>
    by_cases he : ∃ j, 2≤j ∧ j<ell ∧ 0<c j
    · obtain ⟨j,hj,hjl,hjc⟩ := he
      obtain ⟨i,hi,hij,hic,hmin⟩ := ih j hjl hj hjc
      exact ⟨i,hi,by omega,hic,hmin⟩
    · refine ⟨ell,hell,by omega,hpos,?_⟩
      intro j hj hjl
      by_cases hjc : 0<c j
      · exact False.elim (he ⟨j,hj,hjl,hjc⟩)
      · omega

-- The literal source equation produces the exact finite prefix and tail relations.
theorem small_source_reduction (c : Nat → Nat) (h : Nat → Int) (m : Nat) (hm : 2≤m)
    (hp : IsPLRS (m+1) c h) (hc0 : c 0=0) (hc1 : c 1=1) (hsum : csum c m≤(m:Int)+1)
    (hpos : ∀ j, j≤2*m → 0≤brown h j) (hzero : brown h m=0) (hbad : brown h (2*m+1)<0) :
    ∃ ell t, 2≤ell ∧ ell≤m ∧ ell≤4 ∧ Path m ell (m-1) start t ∧
      BadTail t.pairs (c (m+1)) (t.pairs.length+1) (initGaps t.pairs) := by
  let B := brown h
  let N := c (m+1)
  let s : Int := csum c m-(m:Int)-2+(N:Int)
  have hN : 0<N := hp.2.2.1
  have h0 : h 0=1 := by
    have hr := hp.2.2.2 0
    simpa [dot,forcing,show 0<m+1 by omega] using hr
  have b0 : B 0=0 := by simp [B,brown,h0]
  have b1 : B 1=0 := by
    have hr := signed_recurrence hp 1
    have hm1 : min 1 (m+1)=1 := by omega
    have hm2 : min 1 (m+1-1)=1 := by omega
    simp [q,hm1,hm2,show ¬m+1≤1 by omega,csum,dot,hc1,show brown h 0=0 from b0] at hr
    simp [show min 1 m=1 by omega,show min (1:Int) (m:Int)=1 by omega,hc1] at hr
    exact hr
  have hpre : ∀ j, 1≤j → j≤m → B j=dot c B j (j-1)+(j:Int)-csum c j := by
    intro j hj hjm
    have hr := signed_recurrence hp j
    have hm1 : min j (m+1)=j := by omega
    have hm2 : min j (m+1-1)=j := by omega
    rw [hm1] at hr
    have hsplit : dot c B j j=dot c B j (j-1) := by
      have hd := dot_succ c B j (j-1)
      rw [show j-1+1=j by omega, Nat.sub_self,b0,Int.mul_zero,Int.add_zero] at hd
      exact hd
    change B j=dot c B j j+q (m+1) c j at hr
    rw [hsplit] at hr
    simp [q,hm2,show ¬m+1≤j by omega,show min j m=j by omega,show min (j:Int) (m:Int)=(j:Int) by omega] at hr
    omega
  have htail : ∀ j, m+1≤j → B j=dot c B j m+(N:Int)*B (j-(m+1))-s := by
    intro j hj
    have hr := signed_recurrence hp j
    have hm1 : min j (m+1)=m+1 := by omega
    have hm2 : min j (m+1-1)=m := by omega
    rw [hm1] at hr
    change B j=dot c B j (m+1)+q (m+1) c j at hr
    rw [dot_succ] at hr
    unfold s N
    simp only [q,hm2,if_pos hj] at hr
    omega
  have hdpos : 0≤dot c B m (m-1) := dot_nonneg _ _ _ _ (fun j hj=>hpos j (by omega)) (by omega)
  have hsumlow : (m:Int)≤csum c m := by
    have hh := hpre m (by omega) (by omega)
    change B m=0 at hzero
    omega
  have hex : ∃ ell, 2≤ell ∧ ell≤m ∧ 0<c ell := by
    by_cases he : ∃ ell, 2≤ell ∧ ell≤m ∧ 0<c ell
    · exact he
    · have hsum1 : csum c m=1 := by
        change intSum (fun i=>(c (i+1):Int)) m=1
        rw [intSum_congr _ (fun i=>if i=0 then (c (i+1):Int) else 0) _ (by
          intro i hi; by_cases h : i=0
          · simp [h]
          · have hc : c (i+1)=0 := by
              by_cases hc : 0<c (i+1)
              · exact False.elim (he ⟨i+1,by omega,by omega,hc⟩)
              · omega
            simp [h,hc]),intSum_single]
        simp [show 0<m by omega,hc1]
      omega
  obtain ⟨ell0,hell0,hell0m,hell0c⟩ := hex
  obtain ⟨ell,hell,hell0',hellc,hmin⟩ := least_positive c ell0 hell0 hell0c
  have hellm : ell≤m := by omega
  have hsN : s<(N:Int) := by unfold s; omega
  have hs : 0<s := by
    have hh := htail (2*m+1) (by omega)
    have hd := dot_nonneg c B (2*m+1) m (fun j hj=>hpos j (by omega)) (by omega)
    have hn := Int.mul_nonneg (Int.ofNat_nonneg N) (hpos (2*m+1-(m+1)) (by omega))
    change B (2*m+1)<0 at hbad
    change 0≤(N:Int)*B (2*m+1-(m+1)) at hn
    omega
  let x := fun t : Nat => B (m+1+t)
  have xbad : x m<0 := by
    unfold x
    rw [show m+1+m=2*m+1 by omega]
    exact hbad
  have xstep : ∀ j, j<m → x (j+1)≥x j-s := by
    intro j hj
    have hh := htail (m+1+(j+1)) (by omega)
    have hd := dot_first c B (m+1+(j+1)) m (by omega) (by omega) hc1 (fun t ht=>hpos t (by omega))
    have hmul := Int.mul_nonneg (Int.ofNat_nonneg N) (hpos (m+1+(j+1)-(m+1)) (by omega))
    change 0≤(N:Int)*B (m+1+(j+1)-(m+1)) at hmul
    unfold x
    rw [show m+1+(j+1)-1=m+1+j by omega] at hd
    omega
  have xlag : ∀ j, ell≤j → j≤m → x j≥x (j-1)+x (j-ell)-s := by
    intro j hj hjm
    have hh := htail (m+1+j) (by omega)
    have hd := dot_two c B (m+1+j) m ell hell hellm (by omega) hc1 hellc (fun t ht=>hpos t (by omega))
    have hmul := Int.mul_nonneg (Int.ofNat_nonneg N) (hpos (m+1+j-(m+1)) (by omega))
    change 0≤(N:Int)*B (m+1+j-(m+1)) at hmul
    unfold x
    rw [show m+1+j-1=m+1+(j-1) by omega,show m+1+j-ell=m+1+(j-ell) by omega] at hd
    omega
  have bcap : ∀ j, j≤m → (B j).toNat≤min ell (m-j) := by
    intro j hj
    have hx1 := linear_cap x s m xstep xbad j hj
    have hx2 := second_lag_cap x s m ell hs (by omega) xstep xlag xbad j hj
    have hh := htail (m+1+j) (by omega)
    have hd := dot_nonneg c B (m+1+j) m (fun t ht=>hpos t (by omega)) (by omega)
    rw [show m+1+j-(m+1)=j by omega] at hh
    have hlow : (N:Int)*B j-s≤x j := by unfold x; omega
    have hc1 := cap_from_tail (N:Int) s (B j) (x j) (m-j) hs hsN hx1 hlow
    have hc2 := cap_from_tail (N:Int) s (B j) (x j) ell hs hsN hx2 hlow
    exact Nat.le_min.mpr ⟨Int.toNat_le.mpr hc2,Int.toNat_le.mpr hc1⟩
  have hell4 : ell≤4 := by
    by_cases hsmall : ell≤4
    · exact hsmall
    · have hstep : ∀ j, 1≤j → j+1<ell → B (j+1)=B j+(j:Int) := by
        intro j hj hjell
        have hs1 : csum c (j+1)=1 := by
          change intSum (fun i=>(c (i+1):Int)) (j+1)=1
          rw [intSum_congr _ (fun i=>if i=0 then (c (i+1):Int) else 0) _ (by
            intro i hi; by_cases h : i=0
            · simp [h]
            · have hc := hmin (i+1) (by omega) (by omega)
              simp [h,hc]),intSum_single]
          simp [hc1]
        have hd : dot c B (j+1) j=B j := by
          change intSum (fun i=>(c (i+1):Int)*B (j+1-(i+1))) j=B j
          rw [intSum_congr _ (fun i=>if i=0 then (c (i+1):Int)*B (j+1-(i+1)) else 0) _ (by
            intro i hi; by_cases h : i=0
            · simp [h]
            · have hc := hmin (i+1) (by omega) (by omega)
              simp [h,hc]),intSum_single]
          simp [show 0<j by omega,hc1]
        have hr := hpre (j+1) (by omega) (by omega)
        rw [show j+1-1=j by omega,hd,hs1] at hr
        omega
      have hb2 := hstep 1 (by omega) (by omega)
      have hb3 := hstep 2 (by omega) (by omega)
      have hb4 := hstep 3 (by omega) (by omega)
      change B 2=B 1+1 at hb2
      change B 3=B 2+2 at hb3
      change B 4=B 3+3 at hb4
      have hlarge : ∀ j, 4≤j → j<ell → (j:Int)+2≤B j := by
        intro j
        induction j with
        | zero => omega
        | succ j ih =>
          intro hj hjell
          by_cases hbase : j+1=4
          · have he : j=3 := by omega
            subst j
            change (4:Int)+2≤B 4
            omega
          · have hp := ih (by omega) (by omega)
            have hn := hstep j (by omega) hjell
            omega
      have hl := hlarge (ell-1) (by omega) (by omega)
      have hc := bcap (ell-1) (by omega)
      have hcc : (B (ell-1)).toNat≤ell := Nat.le_trans hc (Nat.min_le_left _ _)
      have hcc' := Int.toNat_le.mp hcc
      omega
  let b := fun i : Nat => (B i).toNat
  have hcast := natSum_cast (fun i=>c (i+1)) m
  change (natSum (fun i=>c (i+1)) m:Int)=csum c m at hcast
  have hpfx := path_from_prefix c b m ell hm hell hellm hc0 (by simp [b,b0]) hc1 (by simp [b,b1])
    (by simp [b,show B m=0 from hzero]) (by omega)
    (fun j hj hjm=>prefix_rec_nat c B m j hj hjm b0 (fun i hi=>hpos i (by omega)) (hpre j hj hjm)) hmin hellc bcap
  refine ⟨ell,stateFor c b m m,hell,hellm,hell4,hpfx,?_⟩
  simp only [stateFor,pairs_length]
  rw [show initGaps (pairsFor c b m)=revGaps B (m+1) from initGaps_eq c B m b0 (fun i hi=>hpos i (by omega))]
  apply badTail_from_rec c b B m N (m+1) (m+1) (by omega) (by omega)
  · intro j hj hj'
    have hh := htail j hj
    unfold s at hh
    omega
  · intro j hj hj'; exact hpos j (by omega)
  · rw [show m+1+(m+1)-1=2*m+1 by omega]
    exact hbad

theorem source_endpoint_from_certificate (c : Nat → Nat) (h : Nat → Int) (m : Nat) (hm : 2≤m)
    (hp : IsPLRS (m+1) c h) (hc0 : c 0=0) (hc1 : c 1=1) (hsum : csum c m≤(m:Int)+1)
    (hpos : ∀ j, j≤2*m → 0≤brown h j) (hzero : brown h m=0)
    (hcert : ∀ ell, 2≤ell → ell≤m → search m ell (m-1) start=true) : 0≤brown h (2*m+1) := by
  by_cases hbad : brown h (2*m+1)<0
  · obtain ⟨ell,t,hell,hellm,hell4,hpath,hbadTail⟩ := small_source_reduction c h m hm hp hc0 hc1 hsum hpos hzero hbad
    have hl := path_length hpath
    have hl' : 0<t.pairs.length := by simp [start] at hl; omega
    exact False.elim (leafSafe_sound _ _ hp.2.2.1 hl' (search_sound hpath (hcert ell hell hellm)) hbadTail)
  · omega

#print axioms refl_succ
#print axioms path_from_prefix
#print axioms prefix_rec_nat
#print axioms initGaps_eq
#print axioms nextGap_eq
#print axioms badTail_from_rec
#print axioms small_source_reduction
#print axioms source_endpoint_from_certificate

theorem small_literal_endpoint (c : Nat → Nat) (h : Nat → Int) (m : Nat)
    (hm : 2≤m) (hm14 : m≤14)
    (hp : IsPLRS (m+1) c h) (hc0 : c 0=0) (hc1 : c 1=1) (hsum : csum c m≤(m:Int)+1)
    (hpos : ∀ j, j≤2*m → 0≤brown h j) (hzero : brown h m=0) :
    0≤brown h (2*m+1) := by
  apply source_endpoint_from_certificate c h m hm hp hc0 hc1 hsum hpos hzero
  intro ell hell hellm
  have hc := finite_certificate m hm hm14
  unfold searchAll at hc
  have hs := List.all_eq_true.mp hc (ell-2) (List.mem_range.mpr (by omega))
  have he : ell-2+2=ell := by omega
  rw [he] at hs
  exact hs
#print axioms small_literal_endpoint

end SignedBridge120
