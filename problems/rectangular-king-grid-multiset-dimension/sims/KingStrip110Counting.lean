import KingStrip110Geometry

set_option linter.unusedSimpArgs false
set_option maxHeartbeats 2000000

namespace KingStrip110

-- Extra marks are precisely zero individual gaps. A long gap consumes a
-- neighboring zero gap, which yields an incidence budget without grouping columns.
def zeroGap (p : Nat → Point) (i : Nat) : Int := if gap p i=0 then 1 else 0
def longGap (g : Int) (p : Nat → Point) (i : Nat) : Int := if gap p i=g+1 then 1 else 0
def shortDef (g : Int) (p : Nat → Point) (i : Nat) : Int :=
  if gap p i=0 ∨ gap p i=g+1 then 0 else g-gap p i

theorem zeroGap_range (p : Nat → Point) (i : Nat) : 0≤zeroGap p i ∧ zeroGap p i≤1 := by
  unfold zeroGap; split <;> omega

theorem longGap_range (g : Int) (p : Nat → Point) (i : Nat) : 0≤longGap g p i ∧ longGap g p i≤1 := by
  unfold longGap; split <;> omega

theorem shortDef_nonneg {g : Int} {p : Nat → Point} {i : Nat} (h : gap p i≤g+1) : 0≤shortDef g p i := by
  unfold shortDef; split <;> omega

theorem gap_account {g : Int} (hg : 3≤g) (p : Nat → Point) (i : Nat) :
    g-gap p i=g*zeroGap p i+shortDef g p i-longGap g p i := by
  unfold zeroGap shortDef longGap
  by_cases h0 : gap p i=0
  · simp [h0,show 0≠g+1 by omega]
  · by_cases h1 : gap p i=g+1
    · simp [h1,h0,show g+1≠0 by omega]; omega
    · simp [h0,h1]

theorem defect_account {g B : Int} {m : Nat} (hg : 3≤g) (hm : 1≤m) (p : Nat → Point) :
    defect g B m = g*sumN (zeroGap p) (m-1)+sumN (shortDef g p) (m-1)-sumN (longGap g p) (m-1)-col p 0-(B-col p (m-1)) := by
  have he : sumN (fun i => g-gap p i) (m-1)=sumN (fun i => g*zeroGap p i+shortDef g p i-longGap g p i) (m-1) :=
    sumN_congr (fun i _ => gap_account hg p i)
  rw [sumN_sub,sumN_const,sumN_gap,sumN_sub,sumN_add,sumN_mul] at he
  have hm' : ((m-1:Nat):Int)=(m:Int)-1 := by omega
  rw [hm'] at he
  unfold defect; omega

theorem StripData.long_budget {B r : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B (2*r) m p) (hr : 2≤r) (hm : 3≤m) :
    sumN (longGap (2*r-1) p) (m-1) ≤ 2*sumN (zeroGap p) (m-1)-zeroGap p 0-zeroGap p (m-2) := by
  let n := m-1
  have hh : ∀ i<n, longGap (2*r-1) p i ≤ (if i=0 then 0 else zeroGap p (i-1)) + (if i+1<n then zeroGap p (i+1) else 0) := by
    intro i hi
    by_cases he : gap p i=2*r
    · obtain he'|he' := h.long_gap_zero_neighbor hr (by dsimp [n] at hi; omega) he
      · have hh := zeroGap_range p (i+1)
        simp [longGap,he,zeroGap,show i≠0 by omega,he'.2] at *
        by_cases hn : i+1<n <;> simp [hn] <;> split <;> omega
      · have hh := zeroGap_range p (i-1)
        have hni : i+1<n := by dsimp [n]; omega
        simp [longGap,he,zeroGap,he'.2,hni] at *
        by_cases hn : i=0 <;> simp [hn] <;> split <;> omega
    · have h1 := zeroGap_range p (i-1)
      have h2 := zeroGap_range p (i+1)
      have hnr : gap p i≠2*r-1+1 := by omega
      simp [longGap,hnr]
      split <;> split <;> omega
  have hsum := sumN_mono hh
  rw [sumN_add] at hsum
  have hn : n=(n-1)+1 := by dsimp [n]; omega
  have hprev : sumN (fun i => if i=0 then 0 else zeroGap p (i-1)) n=sumN (zeroGap p) (n-1) := by
    conv => lhs; rw [hn]
    exact sumN_prev _ _
  have hnext : sumN (fun i => if i+1<n then zeroGap p (i+1) else 0) n=sumN (zeroGap p) n-zeroGap p 0 := by
    have he := sumN_next (zeroGap p) (n-1)
    rwa [←hn] at he
  rw [hprev,hnext] at hsum
  have hsplit : sumN (zeroGap p) n=sumN (zeroGap p) (n-1)+zeroGap p (n-1) := by
    conv => lhs; rw [hn]
    rfl
  have hn' : n-1=m-2 := by dsimp [n]; omega
  rw [hn'] at hsum hsplit
  change sumN (longGap (2*r-1) p) n ≤ 2*sumN (zeroGap p) n-zeroGap p 0-zeroGap p (m-2)
  omega

theorem StripData.endpoint_charge_left {B r : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B (2*r) m p) (hr : 2≤r) (hB : 0≤B) (hm : 3≤m) :
    col p 0 ≤ shortDef (2*r-1) p 0+(r-1)*zeroGap p 0 := by
  have hg := h.gap_bound_even hr (i:=0) (by omega)
  have hnn := h.gap_nonnegative (i:=0) (by omega)
  have hmar := h.left_margin_even hB hr
  by_cases he : gap p 0=0
  · simp [shortDef,zeroGap,he]; omega
  · by_cases ha : col p 0≤0
    · have hsd := shortDef_nonneg (g:=2*r-1) (p:=p) (i:=0) (by omega)
      simp [zeroGap,he]; omega
    · have hv := h.left_visibility (by omega) (by omega) (by omega)
      have hd : gap p 0≠2*r-1+1 := by simp [gap]; omega
      simp [shortDef,zeroGap,he,hd]
      have hgap0 : gap p 0=col p 1-col p 0 := rfl
      omega

theorem StripData.endpoint_charge_right {B r : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B (2*r) m p) (hr : 2≤r) (hB : 0≤B) (hm : 3≤m) :
    B-col p (m-1) ≤ shortDef (2*r-1) p (m-2)+(r-1)*zeroGap p (m-2) := by
  have hg := h.gap_bound_even hr (i:=m-2) (by omega)
  have hnn := h.gap_nonnegative (i:=m-2) (by omega)
  have hmar := h.right_margin_even hB hr
  by_cases he : gap p (m-2)=0
  · simp [shortDef,zeroGap,he]; omega
  · by_cases ha : B-col p (m-1)≤0
    · have hsd := shortDef_nonneg (g:=2*r-1) (p:=p) (i:=m-2) (by omega)
      simp [zeroGap,he]; omega
    · have hv := h.right_visibility (by omega) (by omega) (by omega)
      have hm' : m-2+1=m-1 := by omega
      have hd : gap p (m-2)≠2*r-1+1 := by simp [gap,hm']; omega
      simp [shortDef,zeroGap,he,hd]
      simp [gap,hm'] at he hg hnn ⊢
      omega

theorem StripData.even_defect_budget {B r : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B (2*r) m p) (hr : 2≤r) (hB : 0≤B) (hm : 3≤m) :
    let g := 2*r-1
    let E := sumN (zeroGap p) (m-1)
    let e := zeroGap p 0+zeroGap p (m-2)
    0≤E ∧ 0≤e ∧ e≤2 ∧ e≤E ∧ defect g B m≥(g-2)*E-(r-2)*e := by
  dsimp
  have hE := sumN_nonneg (n:=m-1) (f:=zeroGap p) (fun i _ => (zeroGap_range p i).1)
  have hz0 := zeroGap_range p 0
  have hz1 := zeroGap_range p (m-2)
  have he := sumN_two_le (f:=zeroGap p) (n:=m-1) (i:=0) (j:=m-2) (fun i _ => (zeroGap_range p i).1) (by omega) (by omega) (by omega)
  have hO := sumN_two_le (f:=shortDef (2*r-1) p) (n:=m-1) (i:=0) (j:=m-2) (fun i hi => shortDef_nonneg (Int.le_trans (h.gap_bound_even hr (by omega)) (by omega))) (by omega) (by omega) (by omega)
  have hlong := h.long_budget hr hm
  have hleft := h.endpoint_charge_left hr hB hm
  have hright := h.endpoint_charge_right hr hB hm
  have hd := defect_account (g:=2*r-1) (B:=B) (by omega) (by omega : 1≤m) p
  simp [Int.mul_sub,Int.mul_add,Int.sub_mul] at hleft hright hd ⊢
  omega

-- The incidence lower bound is nonnegative, and two extra marks already cost g-1.
theorem StripData.even_defect_nonneg {B r : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B (2*r) m p) (hr : 2≤r) (hB : 0≤B) (hm : 3≤m) :
    0≤defect (2*r-1) B m ∧ (2≤sumN (zeroGap p) (m-1) → 2*r-2≤defect (2*r-1) B m) := by
  obtain ⟨hE,he,he2,heE,hd⟩ := h.even_defect_budget hr hB hm
  let E := sumN (zeroGap p) (m-1)
  let e := zeroGap p 0+zeroGap p (m-2)
  change 0≤E at hE; change 0≤e at he; change e≤2 at he2; change e≤E at heE
  change defect (2*r-1) B m≥(2*r-1-2)*E-(r-2)*e at hd
  have hp := Int.mul_le_mul_of_nonneg_left heE (by omega : 0≤r-2)
  have hq := Int.mul_nonneg (a:=r-1) (b:=E) (by omega) hE
  have hnon : 0≤defect (2*r-1) B m := by
    have heq : (2*r-1-2)*E-(r-2)*e = (r-1)*E + ((r-2)*E-(r-2)*e) := by
      rw [show 2*r-1-2=(r-1)+(r-2) by omega,Int.add_mul]; omega
    rw [heq] at hd
    omega
  refine ⟨hnon,?_⟩
  intro hE2
  change 2≤E at hE2
  have h1 := Int.mul_le_mul_of_nonneg_left hE2 (by omega : 0≤2*r-3)
  have h2 := Int.mul_le_mul_of_nonneg_left he2 (by omega : 0≤r-2)
  have h1' : (2*r-3)*2 ≤ (2*r-1-2)*E := by simpa [show 2*r-1-2=2*r-3 by omega] using h1
  have heq : (2*r-3)*2-(r-2)*2=2*r-2 := by omega
  omega


theorem sumN_zero_of_no_positive {f : Nat → Int} {n : Nat}
    (hn : ∀ i<n, 0≤f i) (h : ¬∃ i<n, 0<f i) : sumN f n=0 := by
  have he : sumN f n=sumN (fun _ => 0) n := by
    apply sumN_congr
    intro i hi
    have he := hn i hi
    by_cases hz : 0<f i
    · exact False.elim (h ⟨i,hi,hz⟩)
    · omega
  rwa [sumN_zero] at he

theorem zeroGap_eq_one {p : Nat → Point} {i : Nat} : zeroGap p i=1 ↔ gap p i=0 := by
  unfold zeroGap; split <;> simp_all

theorem zeroGap_eq_zero {p : Nat → Point} {i : Nat} : zeroGap p i=0 ↔ gap p i≠0 := by
  unfold zeroGap; split <;> simp_all

theorem longGap_eq_one {g : Int} {p : Nat → Point} {i : Nat} : longGap g p i=1 ↔ gap p i=g+1 := by
  unfold longGap; split <;> simp_all

theorem longGap_eq_zero {g : Int} {p : Nat → Point} {i : Nat} : longGap g p i=0 ↔ gap p i≠g+1 := by
  unfold longGap; split <;> simp_all

theorem unique_zero_gap {p : Nat → Point} {n : Nat} (h : sumN (zeroGap p) n=1) :
    ∃ k<n, gap p k=0 ∧ ∀ i<n, gap p i=0 → i=k := by
  obtain ⟨k,hk,hz⟩ := sumN_positive_at (f:=zeroGap p) (n:=n) (by omega)
  have hz1 := (zeroGap_range p k).2
  have he := zeroGap_eq_one.mp (show zeroGap p k=1 by omega)
  refine ⟨k,hk,he,?_⟩
  intro i hi hi0
  by_cases hne : i=k
  · exact hne
  · have hh := sumN_two_le (f:=zeroGap p) (n:=n) (i:=i) (j:=k) (fun j _ => (zeroGap_range p j).1) hi hk hne
    have h1 := zeroGap_eq_one.mpr hi0
    omega

-- A long gap adjacent to the unique zero gap is necessarily on its left or right.
theorem StripData.long_near_zero {B r : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B (2*r) m p) (hr : 2≤r) {k : Nat} (hk : k+1<m)
    (huni : ∀ i<m-1, gap p i=0 → i=k)
    {i : Nat} (hi : i+1<m) (hd : gap p i=2*r) : i+1=k ∨ i=k+1 := by
  rcases h.long_gap_zero_neighbor hr hi hd with ⟨hpos,hz⟩|⟨hs,hz⟩
  · right
    have he := huni (i-1) (by omega) hz
    omega
  · left
    exact huni (i+1) (by omega) hz

theorem StripData.double_isolated {B L : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B L m p) (hL : 1≤L) {k : Nat} (hk : k+1<m) (hz : gap p k=0)
    (hl : k=0 ∨ L≤gap p (k-1)) (hr : k+2≥m ∨ L≤gap p (k+1)) : False := by
  have hbox := h.bounds k (by omega)
  apply h.isolated_pair (i:=k) (j:=k+1) (by omega) hk (by omega) (x:=col p k) ⟨hbox.1,hbox.2.1⟩ hL
  · simp [gap] at hz; have he : col p (k+1)=col p k := by omega
    simp [he]
  · intro j hj hjk hjk'
    by_cases he : j<k
    · have hleft := hl.resolve_left (by omega)
      have hs := h.sorted j (k-1) (by omega) (by omega)
      have hk' : k-1+1=k := by omega
      simp [gap,hk',absI,col] at hleft hs ⊢
      omega
    · have hright := hr.resolve_left (by omega)
      have hs := h.sorted (k+1+1) j (by omega) hj
      simp [gap,absI,col] at hright hs hz ⊢
      omega

-- With a repeated first column and no other landmarks before L, the two
-- repeated-column landmarks collide at the left endpoint's own rows.
theorem StripData.double_left_visibility {B L : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B L m p) (hm : 3≤m) (hL : 1≤L) (hz : gap p 0=0) : col p 2≤L-1 := by
  by_cases he : col p 2≤L-1
  · exact he
  · exfalso
    have hbox := h.bounds 0 (by omega)
    apply h.isolated_pair (i:=0) (j:=1) (by omega) (by omega) (by omega) (x:=0) ⟨by omega,by omega⟩ hL
    · simp [gap] at hz; have he : col p 1=col p 0 := by omega
      simp [he]
    · intro j hj h0 h1
      have hs := h.sorted 2 j (by omega) hj
      simp [absI,col] at *; omega

theorem StripData.double_right_visibility {B L : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B L m p) (hm : 3≤m) (hL : 1≤L) (hz : gap p (m-2)=0) : B-col p (m-3)≤L-1 := by
  have hgap : gap (reverseReflect B m p) 0=0 := by
    have he : m-1-1=m-2 := by omega
    have he' : m-2+1=m-1 := by omega
    simp [gap,reverseReflect,reflectX,col,he,he'] at hz ⊢
    omega
  have hh := h.reflect.double_left_visibility hm hL hgap
  have he : m-1-2=m-3 := by omega
  simpa [reverseReflect,reflectX,col,he] using hh

-- A single zero gap is also too expensive if the defect is below g-1.
theorem StripData.single_zero_excluded {B r : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B (2*r) m p) (hr : 2≤r) (hB : 0≤B) (hm : 4≤m)
    (hD : defect (2*r-1) B m≤2*r-3) : sumN (zeroGap p) (m-1)≠1 := by
  intro hE
  obtain ⟨k,hk,hz,huni⟩ := unique_zero_gap hE
  let g := 2*r-1
  let ell := sumN (longGap g p) (m-1)
  let O := sumN (shortDef g p) (m-1)
  let a := col p 0
  let b := B-col p (m-1)
  have hd := defect_account (g:=g) (B:=B) (by dsimp [g]; omega) (by omega : 1≤m) p
  rw [hE,Int.mul_one] at hd
  change defect g B m=g+O-ell-a-b at hd
  have hD' : defect g B m≤g-2 := by dsimp [g]; omega
  have hnon : ∀ i<m-1, 0≤shortDef g p i := by
    intro i hi; apply shortDef_nonneg
    have he := h.gap_bound_even hr (by omega : i+1<m)
    dsimp [g]; omega
  have hlong (i : Nat) (hi : i<m-1) (hl : longGap g p i≠0) : i+1=k ∨ i=k+1 := by
    have h1 := longGap_range g p i
    have he := longGap_eq_one.mp (show longGap g p i=1 by omega)
    exact h.long_near_zero hr (by omega) huni (by omega) (by dsimp [g] at he; omega)
  have hleft := h.endpoint_charge_left hr hB (by omega)
  have hright := h.endpoint_charge_right hr hB (by omega)
  change a≤shortDef g p 0+(r-1)*zeroGap p 0 at hleft
  change b≤shortDef g p (m-2)+(r-1)*zeroGap p (m-2) at hright
  have hkleft : k=0 ∨ 0<k := by omega
  rcases hkleft with rfl|hkleft
  · -- At the left endpoint, the only possible long gap isolates the double mark.
    have he : ∀ i<m-1, longGap g p i=0 := by
      intro i hi
      by_cases hh : longGap g p i=0
      · exact hh
      · exfalso
        have he := hlong i hi hh
        have hi1 : i=1 := by omega
        subst i
        have hg1 := longGap_eq_one.mp (show longGap g p 1=1 by have he := longGap_range g p 1; omega)
        exact h.double_isolated (k:=0) (by omega) (by omega) hz (Or.inl rfl) (Or.inr (by change 2*r≤gap p 1; dsimp [g] at hg1; omega))
    have hell0 : ell=0 := by unfold ell; exact (sumN_congr he).trans (sumN_zero _)
    have hn0 : gap p 1≠0 := fun h1 => by have h2 := huni 1 (by omega) h1; omega
    have hzlast : zeroGap p (m-2)=0 := zeroGap_eq_zero.mpr (fun hh => by have he := huni (m-2) (by omega) hh; omega)
    rw [hzlast,Int.mul_zero,Int.add_zero] at hright
    have hv := h.double_left_visibility (by omega) (by omega) hz
    have h1 : shortDef g p 1≥a := by
      have he1 := longGap_eq_zero.mp (he 1 (by omega))
      simp [shortDef,hn0,he1]
      have hgap1 : gap p 1=col p 2-col p 1 := rfl
      have hgap0 : gap p 0=col p 1-col p 0 := rfl
      dsimp [a,g]; omega
    have hsum := sumN_two_le hnon (i:=1) (j:=m-2) (by omega) (by omega) (by omega)
    change shortDef g p 1+shortDef g p (m-2)≤O at hsum
    omega
  · by_cases hkright : k=m-2
    · -- Symmetric endpoint case, made explicit to keep the sum indexing transparent.
      subst k
      have he : ∀ i<m-1, longGap g p i=0 := by
        intro i hi
        by_cases hh : longGap g p i=0
        · exact hh
        · exfalso
          have he := hlong i hi hh
          have hi1 : i=m-3 := by omega
          subst i
          have hg1 := longGap_eq_one.mp (show longGap g p (m-3)=1 by have he := longGap_range g p (m-3); omega)
          have hidx : m-2-1=m-3 := by omega
          exact h.double_isolated (k:=m-2) (by omega) (by omega) hz (Or.inr (by rw [hidx]; dsimp [g] at hg1; omega)) (Or.inl (by omega))
      have hell0 : ell=0 := by unfold ell; exact (sumN_congr he).trans (sumN_zero _)
      have hn0 : gap p (m-3)≠0 := fun h1 => by have h2 := huni (m-3) (by omega) h1; omega
      have hzfirst : zeroGap p 0=0 := zeroGap_eq_zero.mpr (fun hh => by have he := huni 0 (by omega) hh; omega)
      rw [hzfirst,Int.mul_zero,Int.add_zero] at hleft
      have hv := h.double_right_visibility (by omega) (by omega) hz
      have h1 : shortDef g p (m-3)≥b := by
        have he1 := longGap_eq_zero.mp (he (m-3) (by omega))
        simp [shortDef,hn0,he1]
        have hgap1 : gap p (m-3)=col p (m-2)-col p (m-3) := by unfold gap; rw [show m-3+1=m-2 by omega]
        have hgap0 : gap p (m-2)=col p (m-1)-col p (m-2) := by unfold gap; rw [show m-2+1=m-1 by omega]
        dsimp [b,g]; omega
      have hsum := sumN_two_le hnon (i:=0) (j:=m-3) (by omega) (by omega) (by omega)
      change shortDef g p 0+shortDef g p (m-3)≤O at hsum
      omega
    · -- Interior: the two single endpoints pay their margins. Then two long
      -- gaps are forced, one on either side of the unique double column.
      have hzfirst : zeroGap p 0=0 := zeroGap_eq_zero.mpr (fun hh => by have he := huni 0 (by omega) hh; omega)
      have hzlast : zeroGap p (m-2)=0 := zeroGap_eq_zero.mpr (fun hh => by have he := huni (m-2) (by omega) hh; omega)
      rw [hzfirst,Int.mul_zero,Int.add_zero] at hleft
      rw [hzlast,Int.mul_zero,Int.add_zero] at hright
      have hsum := sumN_two_le hnon (i:=0) (j:=m-2) (by omega) (by omega) (by omega)
      change shortDef g p 0+shortDef g p (m-2)≤O at hsum
      have hell : 2≤ell := by omega
      have hsupport : ∀ i<m-1, longGap g p i=(if i=k-1 then longGap g p (k-1) else 0)+(if i=k+1 then longGap g p (k+1) else 0) := by
        intro i hi
        by_cases h1 : i=k-1
        · subst i; simp [show k-1≠k+1 by omega]
        · by_cases h2 : i=k+1
          · subst i; simp [h1]
          · have he : longGap g p i=0 := by
              by_cases hh : longGap g p i=0
              · exact hh
              · have he := hlong i hi hh; omega
            simp [he,h1,h2]
      have he := sumN_congr hsupport
      rw [sumN_add,sumN_ind,sumN_ind] at he
      simp [show k-1<m-1 by omega,show k+1<m-1 by omega] at he
      change ell=longGap g p (k-1)+longGap g p (k+1) at he
      have hh1 := longGap_range g p (k-1)
      have hh2 := longGap_range g p (k+1)
      have hl := longGap_eq_one.mp (show longGap g p (k-1)=1 by omega)
      have hr' := longGap_eq_one.mp (show longGap g p (k+1)=1 by omega)
      exact h.double_isolated (by omega) (by omega) hz (Or.inr (by dsimp [g] at hl; omega)) (Or.inr (by dsimp [g] at hr'; omega))


theorem StripData.even_small_no_zero {B r : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B (2*r) m p) (hr : 2≤r) (hB : 0≤B) (hm : 4≤m)
    (hD : defect (2*r-1) B m≤2*r-3) : ∀ i, i+1<m → gap p i≠0 ∧ gap p i≤2*r-1 := by
  have hnon := h.even_defect_nonneg hr hB (by omega)
  have hne := h.single_zero_excluded hr hB hm hD
  have hE : sumN (zeroGap p) (m-1)=0 := by
    have hp := sumN_nonneg (n:=m-1) (f:=zeroGap p) (fun i _ => (zeroGap_range p i).1)
    by_cases he : 2≤sumN (zeroGap p) (m-1)
    · have hD' := hnon.2 he; omega
    · omega
  have hzero (i : Nat) (hi : i+1<m) : gap p i≠0 := by
    apply zeroGap_eq_zero.mp
    have he := sumN_at_le (f:=zeroGap p) (n:=m-1) (j:=i) (fun i _ => (zeroGap_range p i).1) (by omega)
    have hp := zeroGap_range p i
    omega
  intro i hi
  refine ⟨hzero i hi,?_⟩
  have hd := h.gap_bound_even hr hi
  by_cases he : gap p i=2*r
  · exfalso
    rcases h.long_gap_zero_neighbor hr hi he with hl|hr'
    · exact hzero (i-1) (by omega) hl.2
    · exact hzero (i+1) (by omega) hr'.2
  · omega

-- All heights at least four, in the long band, satisfy the capacity lower bound.
theorem StripData.capacity {B L g : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B L m p) (hg : 3≤g) (hgL : g≤L ∧ L≤g+1) (hgo : g%2=1) (hB : 2*g+2≤B) :
    4≤m ∧ 0≤defect g B m := by
  have hm := h.three_marks hg hgL hgo hB
  let r := (g+1)/2
  have hr : 2≤r := by dsimp [r]; omega
  have hgr : g=2*r-1 := by dsimp [r]; omega
  have hnon : 0≤defect g B m := by
    by_cases hL : L=g
    · have h' : StripData B (2*r-1) m p := by simpa [←hgr,←hL] using h
      have hgap : ∀ i, i+1<m → gap p i≤g := by
        intro i hi; rw [hgr]; exact h'.gap_bound_odd (by omega) hi
      exact (h.small_gap_potential hm hgL hg hgap).2.2
    · have h' : StripData B (2*r) m p := by
        have he : L=2*r := by omega
        rw [←he]; exact h
      rw [hgr]; exact (h'.even_defect_nonneg hr (by omega) hm).1
  refine ⟨?_,hnon⟩
  by_cases h4 : 4≤m
  · exact h4
  · have he : m=3 := by omega
    subst m; simp [defect] at hnon; omega

theorem StripData.small_defect_structure {B L g : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B L m p) (hg : 3≤g) (hgL : g≤L ∧ L≤g+1) (hgo : g%2=1) (hB : 2*g+2≤B)
    (hD : defect g B m≤2*g-L-1) :
    col p 0=0 ∧ col p (m-1)=B ∧ (∀ i, i+1<m → 1≤gap p i ∧ gap p i≤g ∧ gap p i%2=1) ∧ defect g B m%2=0 := by
  obtain ⟨hm,hnon⟩ := h.capacity hg hgL hgo hB
  let r := (g+1)/2
  have hr : 2≤r := by dsimp [r]; omega
  have hgr : g=2*r-1 := by dsimp [r]; omega
  have hgap : ∀ i, i+1<m → gap p i≤g := by
    by_cases hL : L=g
    · have h' : StripData B (2*r-1) m p := by simpa [←hgr,←hL] using h
      intro i hi; rw [hgr]; exact h'.gap_bound_odd (by omega) hi
    · have h' : StripData B (2*r) m p := by
        have he : L=2*r := by omega
        rw [←he]; exact h
      have hd : defect (2*r-1) B m≤2*r-3 := by rw [←hgr]; omega
      intro i hi; rw [hgr]; exact (h'.even_small_no_zero hr (by omega) hm hd i hi).2
  obtain ⟨ha,hb,hp,hpar⟩ := h.small_gap_structure hm hgL hg hgo hgap hD
  exact ⟨ha,hb,fun i hi => ⟨(hp i hi).1,hgap i hi,(hp i hi).2⟩,hpar⟩

-- Zero and the small odd defects cannot occur in a globally resolving set.
theorem StripData.defect_obstruction {B L g : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B L m p) (hg : 3≤g) (hgL : g≤L ∧ L≤g+1) (hgo : g%2=1) (hB : 2*g+2≤B)
    (hres : resolves B L (indexedMarks m p)) :
    0<defect g B m ∧ (defect g B m<g → defect g B m%2=0) := by
  obtain ⟨hm,hnon⟩ := h.capacity hg hgL hgo hB
  have hpos : 0<defect g B m := by
    by_cases he : defect g B m=0
    · exfalso
      have hstruct := h.small_defect_structure hg hgL hgo hB (by omega)
      exact h.zero_defect_collision hm hgL hg (fun i hi => (hstruct.2.2.1 i hi).2.1) he hres
    · omega
  refine ⟨hpos,?_⟩
  intro hd
  by_cases he : defect g B m%2=0
  · exact he
  · have hsmall : defect g B m≤2*g-L-1 := by omega
    have hstruct := h.small_defect_structure hg hgL hgo hB hsmall
    exact hstruct.2.2.2

end KingStrip110
