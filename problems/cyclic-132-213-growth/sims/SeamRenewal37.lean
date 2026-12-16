import Balanced37

namespace SeamRenewal37
open Balanced37

def swap (a b x : Nat) : Nat := if x=a then b else if x=b then a else x

def segmentCycle (f : Nat → Nat) (l r : Nat) : Prop :=
  ∀ x, l ≤ x → x < r → ∀ y, l ≤ y → y < r → Reach f x y

-- A swap across a cut of a block-diagonal function. The following theorem
-- proves both directions, including that splitting a cyclic product is valid.
theorem swap_cut_iff (f : Nat → Nat) (k n u v : Nat)
    (hu : u<k) (hv : k≤v) (hvn : v<n)
    (hfL : ∀ i<k, f i<k)
    (hfR : ∀ i, k≤i → i<n → k≤f i ∧ f i<n)
    (hpL : ∃ i<k, f i=u)
    (hpR : ∃ i, k≤i ∧ i<n ∧ f i=v) :
    oneCycle (fun x => swap u v (f x)) n ↔
      segmentCycle f 0 k ∧ segmentCycle f k n := by
  let g := fun x => swap u v (f x)
  have huk : u<n := by omega
  have huv : u≠v := by omega
  have gL : ∀ i<k, g i = (if f i=u then v else f i) := by
    intro i hi
    have hb := hfL i hi
    have hne : f i≠v := by omega
    simp [g,swap,hne]
  have gR : ∀ i, k≤i → i<n → g i = (if f i=v then u else f i) := by
    intro i hi hin
    have hb := hfR i hi hin
    have hne : f i≠u := by omega
    simp [g,swap,hne]
  have gb : ∀ i<n, g i<n := by
    intro i hi
    by_cases h : i<k
    · rw [gL i h]; split <;> (have := hfL i h; omega)
    · have h' : k≤i := by omega
      rw [gR i h' hi]; split <;> (have := hfR i h' hi; omega)
  change oneCycle g n ↔ _
  constructor
  · intro hc
    -- An old orbit from its own anchor contains every point visited on
    -- that side of a new walk started at either anchor.
    have anc : ∀ y, Reach g u y → y<n ∧
        (y<k → Reach f u y) ∧ (k≤y → Reach f v y) := by
      intro y h
      induction h with
      | refl => exact ⟨huk,fun _ => Reach.refl _,fun h => False.elim (by omega)⟩
      | @next y h ih =>
        refine ⟨gb y ih.1,?_,?_⟩
        · intro hy
          by_cases hside : y<k
          · rw [gL y hside] at hy ⊢
            by_cases he : f y=u <;> simp only [he,ite_true,ite_false] at hy ⊢
            · omega
            · exact Reach.next (ih.2.1 hside)
          · have hs : k≤y := by omega
            rw [gR y hs ih.1] at hy ⊢
            by_cases he : f y=v <;> simp only [he,ite_true,ite_false] at hy ⊢
            · exact Reach.refl _
            · have := hfR y hs ih.1; omega
        · intro hy
          by_cases hside : y<k
          · rw [gL y hside] at hy ⊢
            by_cases he : f y=u <;> simp only [he,ite_true,ite_false] at hy ⊢
            · exact Reach.refl _
            · have := hfL y hside; omega
          · have hs : k≤y := by omega
            rw [gR y hs ih.1] at hy ⊢
            by_cases he : f y=v <;> simp only [he,ite_true,ite_false] at hy ⊢
            · omega
            · exact Reach.next (ih.2.2 hs)
    have backL : ∀ x<k, ∀ y, Reach g x y → Reach f x u ∨ (y<k ∧ Reach f x y) := by
      intro x hx y h
      induction h with
      | refl => exact Or.inr ⟨hx,Reach.refl _⟩
      | @next y h ih =>
        rcases ih with hxu | ⟨hy,hxy⟩
        · exact Or.inl hxu
        · rw [gL y hy]
          split
          · rename_i hfu
            exact Or.inl (hfu ▸ Reach.next hxy)
          · exact Or.inr ⟨hfL y hy,Reach.next hxy⟩
    have backR : ∀ x, k≤x → x<n → ∀ y, Reach g x y →
        Reach f x v ∨ (k≤y ∧ y<n ∧ Reach f x y) := by
      intro x hx hxn y h
      induction h with
      | refl => exact Or.inr ⟨hx,hxn,Reach.refl _⟩
      | @next y h ih =>
        rcases ih with hxv | ⟨hy,hyn,hxy⟩
        · exact Or.inl hxv
        · rw [gR y hy hyn]
          split
          · rename_i hfv
            exact Or.inl (hfv ▸ Reach.next hxy)
          · exact Or.inr ⟨(hfR y hy hyn).1,(hfR y hy hyn).2,Reach.next hxy⟩
    refine ⟨?_,?_⟩
    · intro x _ hx y _ hy
      have hxv := backL x hx v (hc x (by omega) v hvn)
      have hxu : Reach f x u := hxv.resolve_right (by omega)
      exact reach_trans hxu ((anc y (hc u huk y (by omega))).2.1 hy)
    · intro x hx hxn y hy hyn
      have hxu := backR x hx hxn u (hc x hxn u huk)
      have hxv : Reach f x v := hxu.resolve_right (by omega)
      exact reach_trans hxv ((anc y (hc u huk y hyn)).2.2 hy)
  · rintro ⟨hL,hR⟩
    have leftFrom : ∀ y, Reach f u y → y<k ∧ Reach g u y := by
      intro y h
      induction h with
      | refl => exact ⟨hu,Reach.refl _⟩
      | @next y h ih =>
        refine ⟨hfL y ih.1,?_⟩
        by_cases he : f y=u
        · rw [he]; exact Reach.refl _
        · have hh := Reach.next ih.2
          rw [gL y ih.1,if_neg he] at hh
          exact hh
    have rightFrom : ∀ y, Reach f v y → k≤y ∧ y<n ∧ Reach g v y := by
      intro y h
      induction h with
      | refl => exact ⟨hv,hvn,Reach.refl _⟩
      | @next y h ih =>
        refine ⟨(hfR y ih.1 ih.2.1).1,(hfR y ih.1 ih.2.1).2,?_⟩
        by_cases he : f y=v
        · rw [he]; exact Reach.refl _
        · have hh := Reach.next ih.2.2
          rw [gR y ih.1 ih.2.1,if_neg he] at hh
          exact hh
    have uv : Reach g u v := by
      obtain ⟨i,hi,he⟩ := hpL
      have hh := Reach.next (leftFrom i (hL u (by omega) hu i (by omega) hi)).2
      rw [gL i hi,if_pos he] at hh
      exact hh
    have vu : Reach g v u := by
      obtain ⟨i,hi,hin,he⟩ := hpR
      have hh := Reach.next (rightFrom i (hR v hv hvn i hi hin)).2.2
      rw [gR i hi hin,if_pos he] at hh
      exact hh
    have leftBack : ∀ x<k, ∀ y, Reach f x y →
        y<k ∧ (Reach g x v ∨ Reach g x y) := by
      intro x hx y h
      induction h with
      | refl => exact ⟨hx,Or.inr (Reach.refl _)⟩
      | @next y h ih =>
        refine ⟨hfL y ih.1,?_⟩
        rcases ih.2 with hv'|hy
        · exact Or.inl hv'
        · have hh := Reach.next hy
          rw [gL y ih.1] at hh
          split at hh
          · exact Or.inl hh
          · exact Or.inr hh
    have rightBack : ∀ x, k≤x → x<n → ∀ y, Reach f x y →
        k≤y ∧ y<n ∧ (Reach g x u ∨ Reach g x y) := by
      intro x hx hxn y h
      induction h with
      | refl => exact ⟨hx,hxn,Or.inr (Reach.refl _)⟩
      | @next y h ih =>
        refine ⟨(hfR y ih.1 ih.2.1).1,(hfR y ih.1 ih.2.1).2,?_⟩
        rcases ih.2.2 with hu'|hy
        · exact Or.inl hu'
        · have hh := Reach.next hy
          rw [gR y ih.1 ih.2.1] at hh
          split at hh
          · exact Or.inl hh
          · exact Or.inr hh
    intro x hx y hy
    have xu : Reach g x u := by
      by_cases h : x<k
      · rcases (leftBack x h u (hL x (by omega) h u (by omega) hu)).2 with h1|h2
        · exact reach_trans h1 vu
        · exact h2
      · have hk : k≤x := by omega
        rcases (rightBack x hk hx v (hR x hk hx v hv hvn)).2.2 with h1|h2
        · exact h1
        · exact reach_trans h2 vu
    have uy : Reach g u y := by
      by_cases h : y<k
      · exact (leftFrom y (hL u (by omega) hu y (by omega) h)).2
      · exact reach_trans uv (rightFrom y (hR v hv hvn y (by omega) hy)).2.2
    exact reach_trans xu uy

#print axioms swap_cut_iff

-- Exact finite lower-bound polynomial (the combinatorial coefficients
-- are reproduced by seam_renewal37.py, not asserted by kernel computation).
def hCoeffs : List Nat := [0, 1, 0, 0, 0, 1, 0, 3, 0, 5, 2, 19, 4, 32, 18, 108, 50, 235, 132, 621, 430, 1564, 1062, 3886, 3158, 10095, 8272, 25020, 22754, 64837, 61334]
def polyNumerator (h : List Nat) (p q d : Nat) : Nat :=
  ((List.range h.length).map fun i => h[i]! * q^i * p^(d-i)).sum

theorem lower_certificate : 17333^30 < polyNumerator hCoeffs 17333 10000 30 := by decide
#print axioms lower_certificate

/-- Within-block reversal of the literal composition permutation. -/
def br (p : List Nat) (i : Nat) : Nat := p.sum-1-rp p i

theorem br_bound (p : List Nat) (i : Nat) (hi : i<p.sum) : br p i<p.sum := by
  have := rp_bound p i hi
  unfold br
  omega

theorem br_cons (a : Nat) (p : List Nat) (i : Nat) (hi : i<(a::p).sum) :
    br (a::p) i = if i<a then a-1-i else a+br p (i-a) := by
  simp only [br,List.sum_cons,rp] at hi ⊢
  split
  · omega
  · have hb := rp_bound p (i-a) (by omega)
    omega

theorem br_invol (p : List Nat) (i : Nat) (hi : i<p.sum) : br p (br p i)=i := by
  induction p generalizing i with
  | nil => simp at hi
  | cons a p ih =>
    rw [br_cons a p i hi]
    by_cases h : i<a
    · simp only [ite_eq_left h]
      have hb : a-1-i<(a::p).sum := by simp; omega
      rw [br_cons a p (a-1-i) hb]
      have hc : a-1-i<a := by omega
      simp only [ite_eq_left hc]
      omega
    · simp only [ite_eq_right h]
      have hh : i-a<p.sum := by simp at hi; omega
      have hb := br_bound p (i-a) hh
      have hc : a+br p (i-a)<(a::p).sum := by simp; omega
      rw [br_cons a p _ hc]
      have hd : ¬ a+br p (i-a)<a := by omega
      simp only [ite_eq_right hd,Nat.add_sub_cancel_left]
      rw [ih (i-a) hh]
      omega

theorem br_append (p q : List Nat) (i : Nat) (hi : i<(p++q).sum) :
    br (p++q) i = if i<p.sum then br p i else p.sum+br q (i-p.sum) := by
  simp only [br,List.sum_append,rp_append] at hi ⊢
  split
  · have := rp_bound p i (by assumption)
    omega
  · have := rp_bound q (i-p.sum) (by omega)
    omega

theorem br_middle (p q : List Nat) (a i : Nat) (hi : i<(p++[a]++q).sum) :
    br (p++[a]++q) i = if i<p.sum then br p i else if i<p.sum+a then
      p.sum+(a-1-(i-p.sum)) else p.sum+a+br q (i-(p.sum+a)) := by
  simp only [br,List.sum_append,List.sum_cons,List.sum_nil,Nat.add_zero,rp_middle] at hi ⊢
  by_cases h : i<p.sum
  · simp only [ite_eq_left h]
    have := rp_bound p i h
    omega
  · simp only [ite_eq_right h]
    by_cases h' : i<p.sum+a
    · simp only [ite_eq_left h']
      omega
    · simp only [ite_eq_right h']
      have := rp_bound q (i-(p.sum+a)) (by omega)
      omega

/-- Replacing adjacent singleton blocks by one length-two block is exactly
    a transposition of the two vertices. -/
theorem br_merge (p q : List Nat) (i : Nat) (hi : i<(p++[2]++q).sum) :
    br (p++[2]++q) i = swap p.sum (p.sum+1) (br (p++[1,1]++q) i) := by
  have hi' : i<(p++[1,1]++q).sum := by simp at hi ⊢; omega
  rw [br_middle p q 2 i hi]
  rw [List.append_assoc, br_append p ([1,1]++q) i (by simpa [List.append_assoc] using hi')]
  by_cases h : i<p.sum
  · simp only [ite_eq_left h]
    have hb := br_bound p i h
    have h1 : br p i≠p.sum := by omega
    have h2 : br p i≠p.sum+1 := by omega
    simp [swap,h1,h2]
  · simp only [ite_eq_right h]
    have hb : i-p.sum<([1,1]++q).sum := by simp at hi'; simp; omega
    rw [br_append [1,1] q (i-p.sum) hb]
    simp only [List.sum_cons,List.sum_nil,Nat.add_zero,show (1+1:Nat)=2 by decide]
    by_cases hm : i<p.sum+2
    · have hh : i-p.sum<2 := by omega
      simp only [ite_eq_left hm,ite_eq_left hh]
      have he : br [1,1] (i-p.sum)=i-p.sum := by
        have hs : i-p.sum=0 ∨ i-p.sum=1 := by omega
        rcases hs with e|e <;> simp [e,br,rp]
      rw [he]
      by_cases h0 : i=p.sum
      · simp [swap,h0]
      · have h1 : i=p.sum+1 := by omega
        rw [h1]
        have hne : p.sum+(p.sum+1-p.sum) ≠ p.sum := by omega
        simp [swap,hne,show p.sum+1-p.sum=1 by omega]
    · have hh : ¬ i-p.sum<2 := by omega
      simp only [ite_eq_right hm,ite_eq_right hh]
      have he : i-p.sum-2=i-(p.sum+2) := by omega
      rw [he]
      have hn : p.sum+(2+br q (i-(p.sum+2)))≠p.sum := by omega
      have hn' : p.sum+(2+br q (i-(p.sum+2)))≠p.sum+1 := by omega
      have hz : 2+br q (i-(p.sum+2)) ≠ 0 := by omega
      have ho : 2+br q (i-(p.sum+2)) ≠ 1 := by omega
      simp [swap,hn,hn',hz,ho]
      omega

#print axioms br_invol
#print axioms br_merge

/-- Transport reachability by a map intertwining the two functions. -/
theorem reach_map {f g : Nat → Nat} {n x y : Nat} (phi : Nat → Nat)
    (hf : ∀ i<n, f i<n) (hx : x<n)
    (he : ∀ i<n, phi (f i)=g (phi i)) (h : Reach f x y) :
    Reach g (phi x) (phi y) := by
  induction h with
  | refl => exact Reach.refl _
  | @next z hz ih =>
    rw [he z (reach_bound hf hx hz)]
    exact Reach.next ih

theorem oneCycle_congr {f g : Nat → Nat} {n : Nat}
    (hf : ∀ i<n, f i<n) (he : ∀ i<n, f i=g i) :
    oneCycle f n ↔ oneCycle g n := by
  have hg : ∀ i<n, g i<n := fun i hi => he i hi ▸ hf i hi
  constructor <;> intro hc x hx y hy
  · exact reach_map id hf hx he (hc x hx y hy)
  · exact reach_map id hg hx (fun i hi => (he i hi).symm) (hc x hx y hy)

def sumPerm (m : Nat) (f g : Nat → Nat) (x : Nat) : Nat :=
  if x<m then f x else m+g (x-m)

theorem segments_sumPerm (f g : Nat → Nat) (m n : Nat)
    (hf : ∀ i<m, f i<m) (hg : ∀ i<n, g i<n) :
    (segmentCycle (sumPerm m f g) 0 m ∧ segmentCycle (sumPerm m f g) m (m+n)) ↔
    (oneCycle f m ∧ oneCycle g n) := by
  let h := sumPerm m f g
  have hl : ∀ i<m, h i=f i := fun i hi => by simp [h,sumPerm,hi]
  have hL : ∀ i<m, h i<m := fun i hi => hl i hi ▸ hf i hi
  have hr : ∀ i<n, h (m+i)=m+g i := by
    intro i hi
    have hn : ¬ m+i<m := by omega
    simp [h,sumPerm,hn]
  have hb : ∀ i<m+n, h i<m+n := by
    intro i hi
    by_cases hs : i<m
    · have := hL i hs; omega
    · have he : i=m+(i-m) := by omega
      have hh := hr (i-m) (by omega)
      have hg' := hg (i-m) (by omega)
      rw [he,hh]; omega
  have low : ∀ i, m≤i → i<m+n → m≤h i := by
    intro i hi hin
    have he : i=m+(i-m) := by omega
    rw [he,hr (i-m) (by omega)]; omega
  constructor
  · rintro ⟨hlc,hrc⟩
    refine ⟨?_,?_⟩
    · intro x hx y hy
      exact reach_map id hL hx hl (hlc x (by omega) hx y (by omega) hy)
    · intro x hx y hy
      have he := hrc (m+x) (by omega) (by omega) (m+y) (by omega) (by omega)
      have tr : ∀ z, Reach h (m+x) z → m≤z ∧ z<m+n ∧ Reach g x (z-m) := by
        intro z hz
        induction hz with
        | refl => exact ⟨by omega,by omega,by simpa using Reach.refl (f:=g) x⟩
        | @next z hz ih =>
          refine ⟨low z ih.1 ih.2.1,hb z ih.2.1,?_⟩
          have hz' : z=m+(z-m) := by omega
          have hh : h z-m=g (z-m) := by
            calc
              h z-m = h (m+(z-m))-m := congrArg (fun w => h w-m) hz'
              _ = g (z-m) := by rw [hr (z-m) (by omega)]; omega
          rw [hh]
          exact Reach.next ih.2.2
      have res := (tr _ he).2.2
      simpa using res
  · rintro ⟨hlc,hrc⟩
    refine ⟨?_,?_⟩
    · intro x _ hx y _ hy
      exact reach_map id hf hx (fun i hi => (hl i hi).symm) (hlc x hx y hy)
    · intro x hx hxn y hy hyn
      have res := reach_map (m+·) hg (show x-m<n by omega)
        (fun i hi => (hr i hi).symm) (hrc (x-m) (by omega) (y-m) (by omega))
      have h1 : m+(x-m)=x := by omega
      have h2 : m+(y-m)=y := by omega
      simpa only [h1,h2] using res

/-- Literal beta-seam decomposition for arbitrary two positive-size
    composition pairs. Both directions are proved, not just gluing. -/
theorem beta_seam_iff (p q r s : List Nat)
    (hl : p.sum=r.sum+1) (hr : q.sum=1+s.sum) :
    oneCycle (fun i => br (r++[2]++s) (br (p++q) i)) (p.sum+q.sum) ↔
      oneCycle (fun i => br (r++[1]) (br p i)) p.sum ∧
      oneCycle (fun i => br ([1]++s) (br q i)) q.sum := by
  let m := p.sum
  let n := q.sum
  let f := fun i => br (r++[1]) (br p i)
  let g := fun i => br ([1]++s) (br q i)
  let F := sumPerm m f g
  have hm : 0<m := by omega
  have hn : 0<n := by omega
  have hleft : (r++[1]).sum=m := by simp [m]; omega
  have hright : ([1]++s).sum=n := by simp [n]; omega
  have hsum : (p++q).sum=m+n := by simp [m,n]
  have hbSum : (r++[1,1]++s).sum=m+n := by simp [m,n]; omega
  have hcSum : (r++[2]++s).sum=m+n := by simp [m,n]; omega
  have hf : ∀ i<m, f i<m := by
    intro i hi
    have hb := br_bound p i hi
    have h := br_bound (r++[1]) (br p i) (by rw [hleft]; exact hb)
    simpa [f,hleft] using h
  have hg : ∀ i<n, g i<n := by
    intro i hi
    have hb := br_bound q i hi
    have h := br_bound ([1]++s) (br q i) (by rw [hright]; exact hb)
    change br ([1]++s) (br q i)<n
    rw [←hright]; exact h
  have hpreL : ∃ i<m, F i=r.sum := by
    have hu : r.sum<m := by omega
    let j := br (r++[1]) r.sum
    have hj : j<m := by have := br_bound (r++[1]) r.sum (by rw [hleft]; exact hu); simpa [j,hleft] using this
    refine ⟨br p j, br_bound p j hj,?_⟩
    have hb : br p j<m := br_bound p j hj
    simp only [F,sumPerm,ite_eq_left hb,f,br_invol p j hj]
    exact br_invol (r++[1]) r.sum (by rw [hleft]; exact hu)
  have hpreR : ∃ i, m≤i ∧ i<m+n ∧ F i=r.sum+1 := by
    let j := br ([1]++s) 0
    have hj : j<n := by
      rw [←hright]
      exact br_bound ([1]++s) 0 (by rw [hright]; exact hn)
    have hb := br_bound q j hj
    refine ⟨m+br q j,by omega,by omega,?_⟩
    have hnm : ¬ m+br q j<m := by omega
    simp only [F,sumPerm,ite_eq_right hnm,Nat.add_sub_cancel_left,g,br_invol q j hj]
    have he := br_invol ([1]++s) 0 (by rw [hright]; exact hn)
    change m+br ([1]++s) j=r.sum+1
    rw [show br ([1]++s) j=0 from he]
    omega
  have hFL : ∀ i<m, F i<m := by intro i hi; simpa [F,sumPerm,hi] using hf i hi
  have hFR : ∀ i, m≤i → i<m+n → m≤F i ∧ F i<m+n := by
    intro i hi hin
    have he : ¬ i<m := by omega
    have hh := hg (i-m) (by omega)
    simp only [F,sumPerm,ite_eq_right he]; omega
  have eqprod : ∀ i<m+n, br (r++[1,1]++s) (br (p++q) i)=F i := by
    intro i hi
    have hb := br_bound (p++q) i (by rwa [hsum])
    have he : r++[1,1]++s=(r++[1])++([1]++s) := by simp [List.append_assoc]
    rw [he,br_append (r++[1]) ([1]++s) _ (by rw [List.sum_append,hleft,hright]; simpa [hsum] using hb)]
    rw [hleft,br_append p q i (by rwa [hsum])]
    by_cases hs : i<m
    · have hbp : br p i<m := br_bound p i hs
      simp [F,sumPerm,hs,hbp,f,m]
    · have hbp : ¬ m+br q (i-m)<m := by omega
      have hs' : ¬ i<p.sum := hs
      simp only [F,sumPerm,ite_eq_right hs,ite_eq_right hs',m] at hbp ⊢
      simp only [ite_eq_right hbp,Nat.add_sub_cancel_left,g]
  have hsw : ∀ i<m+n, br (r++[2]++s) (br (p++q) i)=swap r.sum (r.sum+1) (F i) := by
    intro i hi
    rw [br_merge r s _ (by rw [hcSum]; have hb := br_bound (p++q) i (by rwa [hsum]); rwa [hsum] at hb),eqprod i hi]
  have hbd : ∀ i<m+n, br (r++[2]++s) (br (p++q) i)<m+n := by
    intro i hi
    have hb := br_bound (p++q) i (by rwa [hsum])
    have hh := br_bound (r++[2]++s) (br (p++q) i) (by rwa [hcSum,←hsum])
    rwa [hcSum] at hh
  change oneCycle _ (m+n) ↔ oneCycle f m ∧ oneCycle g n
  rw [oneCycle_congr hbd hsw]
  exact (swap_cut_iff F m (m+n) r.sum (r.sum+1) (by omega) (by omega) (by omega) hFL hFR hpreL hpreR).trans
    (segments_sumPerm f g m n hf hg)

/-- Exchanging the two block-reversal colors preserves cyclicity. -/
theorem color_swap (p q : List Nat) (h : p.sum=q.sum) :
    oneCycle (fun i=>br q (br p i)) p.sum ↔ oneCycle (fun i=>br p (br q i)) p.sum := by
  have bp : ∀ i<p.sum, br p i<p.sum := br_bound p
  have bq : ∀ i<p.sum, br q i<p.sum := fun i hi => h.symm ▸ br_bound q i (h ▸ hi)
  have hf : ∀ i<p.sum, br q (br p i)<p.sum := fun i hi => bq _ (bp i hi)
  have hg : ∀ i<p.sum, br p (br q i)<p.sum := fun i hi => bp _ (bq i hi)
  constructor <;> intro hc x hx y hy
  · have hh := reach_map (g:=fun i=>br p (br q i)) (br p) hf (bp x hx) (fun _ _ => rfl) (hc (br p x) (bp x hx) (br p y) (bp y hy))
    rwa [br_invol p x hx,br_invol p y hy] at hh
  · have hh := reach_map (g:=fun i=>br q (br p i)) (br q) hg (bq x hx) (fun _ _ => rfl) (hc (br q x) (bq x hx) (br q y) (bq y hy))
    rwa [br_invol q x (h ▸ hx),br_invol q y (h ▸ hy)] at hh

#print axioms segments_sumPerm
#print axioms beta_seam_iff
#print axioms color_swap

/-- Reflection identity relating the literal reverse-layered permutation
    to the block-reversal of the reversed composition. -/
theorem br_reflect (p : List Nat) (i : Nat) (hi : i<p.sum) :
    br p.reverse (p.sum-1-i)=rp p i := by
  have hb := br_bound p i hi
  have h := rp_reverse_inverse p (br p i) hb
  have hi' := br_invol p i hi
  have he : rp p (br p i)=p.sum-1-i := by
    have hb' := rp_bound p (br p i) hb
    change p.sum-1-rp p (br p i)=i at hi'
    omega
  rw [he] at h
  unfold br
  rw [List.sum_reverse,h]
  have hri := rp_bound p i hi
  unfold br
  omega

/-- The actual square of a balanced reverse-layered permutation on its
    first half is precisely the product of the two block reversals. -/
theorem balanced_square (p q : List Nat) (h : p.sum=q.sum) (i : Nat) (hi : i<p.sum) :
    rp (p++q) (rp (p++q) i)=br q.reverse (br p i) := by
  have hb := rp_bound p i hi
  rw [rp_append p q i,ite_eq_left hi,rp_append p q]
  have hnot : ¬ q.sum+rp p i<p.sum := by omega
  rw [ite_eq_right hnot]
  have he : q.sum+rp p i-p.sum=rp p i := by omega
  rw [he]
  have hbr : br p i=q.sum-1-rp p i := by unfold br; rw [h]
  rw [hbr,br_reflect q (rp p i) (by omega)]

#print axioms balanced_square
end SeamRenewal37
