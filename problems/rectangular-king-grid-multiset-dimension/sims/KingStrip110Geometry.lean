import KingStrip110Core

set_option linter.unusedSimpArgs false
set_option maxHeartbeats 2000000

namespace KingStrip110

def reflectX (B : Int) (a : Point) : Point := (B-a.1,a.2)

theorem reflect_distance (B : Int) (a b : Point) :
    distance (reflectX B a) (reflectX B b) = distance a b := by
  rcases a with ⟨x,y⟩; rcases b with ⟨A,C⟩
  simp [reflectX,distance,absI]; omega

theorem reflect_involution (B : Int) (a : Point) : reflectX B (reflectX B a)=a := by
  rcases a with ⟨x,y⟩; simp [reflectX]; omega

theorem reflect_profile (B : Int) (s : List Point) (a : Point) :
    profile (s.map (reflectX B)) (reflectX B a)=profile s a := by
  simp only [profile,List.map_map]
  apply List.map_congr_left
  intro b _
  exact reflect_distance B a b

theorem reflect_local {B L : Int} {s : List Point} (h : locallyResolves B L s) :
    locallyResolves B L (s.map (reflectX B)) := by
  intro x y z hx hX hy hY hz hZ hn hp
  apply h (B-x) y z (by omega) (by omega) hy hY hz hZ hn
  have h1 := reflect_profile B s (B-x,y)
  have h2 := reflect_profile B s (B-x,z)
  simp [reflectX,show B-(B-x)=x by omega] at h1 h2
  rwa [←h1,←h2]

def reverseReflect (B : Int) (m : Nat) (p : Nat → Point) (i : Nat) : Point :=
  reflectX B (p (m-1-i))

theorem reversed_indexed (B : Int) (m : Nat) (p : Nat → Point) :
    indexedMarks m (reverseReflect B m p) = (indexedMarks m p).reverse.map (reflectX B) := by
  apply List.ext_getElem
  · simp [indexedMarks]
  · intro i hi hj
    simp [indexedMarks,reverseReflect,List.getElem_reverse]

theorem StripData.reflect {B L : Int} {m : Nat} {p : Nat → Point} (h : StripData B L m p) :
    StripData B L m (reverseReflect B m p) := by
  constructor
  · intro i hi
    have hb := h.bounds (m-1-i) (by omega)
    simp [box,reverseReflect,reflectX,col,row] at *; omega
  · intro i j hi hj hij hp
    have hn := h.distinct (m-1-i) (m-1-j) (by omega) (by omega) (by omega)
    apply hn
    have he := congrArg (reflectX B) hp
    simpa [reverseReflect,reflect_involution] using he
  · intro i j hij hj
    have hs := h.sorted (m-1-j) (m-1-i) (by omega) (by omega)
    simp [reverseReflect,reflectX]; omega
  · rw [reversed_indexed]
    exact reflect_local (local_of_perm (List.reverse_perm _).symm h.locally)

-- A central row at the endpoint forces a landmark within horizontal radius r-1.
theorem StripData.left_margin_odd {B r : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B (2*r-1) m p) (hB : 0≤B) (hr : 1≤r) : col p 0≤r-1 := by
  obtain ⟨a,ha,hd⟩ := central_odd_covered (x:=0) hr ⟨by omega,hB⟩ h.list_box h.locally
  obtain ⟨i,hi,rfl⟩ := indexed_mem.mp ha
  have hs := h.sorted 0 i (by omega) hi
  simp [absI,col] at *; omega

theorem StripData.left_margin_even {B r : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B (2*r) m p) (hB : 0≤B) (hr : 2≤r) : col p 0≤r-1 := by
  by_cases he : col p 0≤r-1
  · exact he
  · exfalso
    apply even_central_one_column_impossible (x:=0) (A:=r) hr ⟨by omega,hB⟩ h.list_box h.list_nodup h.locally
    · intro a ha
      obtain ⟨i,hi,rfl⟩ := indexed_mem.mp ha
      have hs := h.sorted 0 i (by omega) hi
      simp [absI,col] at *; omega
    · intro a ha hd
      obtain ⟨i,hi,rfl⟩ := indexed_mem.mp ha
      have hb := h.bounds i hi
      simp [absI,col] at *; omega

theorem StripData.right_margin_odd {B r : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B (2*r-1) m p) (hB : 0≤B) (hr : 1≤r) : B-col p (m-1)≤r-1 := by
  simpa [reverseReflect,reflectX,col] using h.reflect.left_margin_odd hB hr

theorem StripData.right_margin_even {B r : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B (2*r) m p) (hB : 0≤B) (hr : 2≤r) : B-col p (m-1)≤r-1 := by
  simpa [reverseReflect,reflectX,col] using h.reflect.left_margin_even hB hr

theorem StripData.gap_bound_odd {B r : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B (2*r-1) m p) (hr : 1≤r) {i : Nat} (hi : i+1<m) : gap p i≤2*r-1 := by
  by_cases he : gap p i≤2*r-1
  · exact he
  · exfalso
    have hb := h.bounds i (by omega)
    have hc := h.bounds (i+1) hi
    have hx : 0≤col p i+r ∧ col p i+r≤B := by unfold gap at he; omega
    obtain ⟨a,ha,hd⟩ := central_odd_covered hr hx h.list_box h.locally
    obtain ⟨j,hj,rfl⟩ := indexed_mem.mp ha
    by_cases hj' : j≤i
    · have hs := h.sorted j i hj' (by omega)
      simp [absI,col] at *; omega
    · have hs := h.sorted (i+1) j (by omega) hj
      simp [gap,absI,col] at *; omega

theorem StripData.gap_bound_even {B r : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B (2*r) m p) (hr : 2≤r) {i : Nat} (hi : i+1<m) : gap p i≤2*r := by
  by_cases he : gap p i≤2*r
  · exact he
  · exfalso
    have hb := h.bounds i (by omega)
    have hc := h.bounds (i+1) hi
    have hx : 0≤col p i+r ∧ col p i+r≤B := by unfold gap at he; omega
    apply even_central_one_column_impossible (A:=col p i) hr hx h.list_box h.list_nodup h.locally
    · intro a ha
      obtain ⟨j,hj,rfl⟩ := indexed_mem.mp ha
      by_cases hj' : j≤i
      · have hs := h.sorted j i hj' (by omega)
        simp [absI,col] at *; omega
      · have hs := h.sorted (i+1) j (by omega) hj
        simp [gap,absI,col] at *; omega
    · intro a ha hd
      obtain ⟨j,hj,rfl⟩ := indexed_mem.mp ha
      by_cases hj' : j≤i
      · have hs := h.sorted j i hj' (by omega)
        simp [absI,col] at *; omega
      · have hs := h.sorted (i+1) j (by omega) hj
        simp [gap,absI,col] at *; omega

theorem StripData.long_gap_zero_neighbor {B r : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B (2*r) m p) (hr : 2≤r) {i : Nat} (hi : i+1<m)
    (hd : gap p i=2*r) : (0<i ∧ gap p (i-1)=0) ∨ (i+2<m ∧ gap p (i+1)=0) := by
  by_cases he : (0<i ∧ gap p (i-1)=0) ∨ (i+2<m ∧ gap p (i+1)=0)
  · exact he
  · exfalso
    have hb := h.bounds i (by omega)
    have hc := h.bounds (i+1) hi
    have hx : 0≤col p i+r ∧ col p i+r≤B := by unfold gap at hd; omega
    have hfar : ∀ a ∈ indexedMarks m p, r≤absI (col p i+r-a.1) := by
      intro a ha
      obtain ⟨j,hj,rfl⟩ := indexed_mem.mp ha
      by_cases hj' : j≤i
      · have hs := h.sorted j i hj' (by omega)
        simp [absI,col] at *; omega
      · have hs := h.sorted (i+1) j (by omega) hj
        simp [gap,absI,col] at *; omega
    have h3 := central_even_three hr hx h.list_box h.locally hfar
    have h2 : ((indexedMarks m p).filter (isExtreme r (col p i+r))).length≤2 := by
      apply two_points_length (a:=p i) (b:=p (i+1)) (h.list_nodup.sublist List.filter_sublist)
      intro a ha
      have hs := List.mem_filter.mp ha
      obtain ⟨j,hj,rfl⟩ := indexed_mem.mp hs.1
      have hd' : absI (col p i+r-col p j)=r := (by simpa [isExtreme] using hs.2 : _ ∧ _).1
      by_cases hj' : j<i
      · exfalso
        have hg := h.gap_nonnegative (i:=i-1) (by omega)
        have hn : gap p (i-1)≠0 := by intro hh; exact he (Or.inl ⟨by omega,hh⟩)
        have hs := h.sorted j (i-1) (by omega) (by omega)
        have hie : i-1+1=i := by omega
        simp [gap,hie,absI,col] at *; omega
      · by_cases hj'' : i+1<j
        · exfalso
          have hg := h.gap_nonnegative (i:=i+1) (by omega)
          have hn : gap p (i+1)≠0 := by intro hh; exact he (Or.inr ⟨by omega,hh⟩)
          have hs := h.sorted (i+1+1) j (by omega) hj
          simp [gap,absI,col] at *; omega
        · have hh : j=i ∨ j=i+1 := by omega
          rcases hh with rfl|rfl <;> simp
    omega

theorem StripData.left_visibility {B L : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B L m p) (hm : 2≤m) (hL : 1≤L) (ha : 1≤col p 0) : col p 1≤L-1 := by
  by_cases he : col p 1≤L-1
  · exact he
  · exfalso
    have hb := h.bounds 0 (by omega)
    apply h.single_plateau (i:=0) (by omega) (x:=0) ⟨by omega,by omega⟩ hL (by simp [absI]; omega)
    intro j hj hne
    have hs := h.sorted 1 j (by omega) hj
    simp [absI,col] at *; omega

theorem StripData.right_visibility {B L : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B L m p) (hm : 2≤m) (hL : 1≤L) (ha : 1≤B-col p (m-1)) : B-col p (m-2)≤L-1 := by
  have hh := h.reflect.left_visibility hm hL (by simpa [reverseReflect,reflectX,col] using ha)
  have he : m-1-1=m-2 := by omega
  simpa [reverseReflect,reflectX,col,he] using hh


-- Integer finite sums, with explicit domain rather than an implicit infinite sequence.
def sumN (f : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => sumN f n + f n

theorem sumN_mono {f g : Nat → Int} {n : Nat} (h : ∀ i<n, f i≤g i) : sumN f n≤sumN g n := by
  induction n with
  | zero => simp [sumN]
  | succ n ih =>
    have he := ih (fun i hi => h i (by omega))
    have hn := h n (by omega)
    simp [sumN]; omega

theorem sumN_zero (n : Nat) : sumN (fun _ => 0) n=0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [sumN,ih]

theorem sumN_nonneg {f : Nat → Int} {n : Nat} (h : ∀ i<n, 0≤f i) : 0≤sumN f n := by
  have he := sumN_mono (f:=fun _ => 0) h
  rwa [sumN_zero] at he

theorem sumN_add (f g : Nat → Int) (n : Nat) : sumN (fun i => f i+g i) n = sumN f n + sumN g n := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp [sumN,ih]; omega

theorem sumN_sub (f g : Nat → Int) (n : Nat) : sumN (fun i => f i-g i) n = sumN f n - sumN g n := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp [sumN,ih]; omega

theorem sumN_mul (g : Int) (f : Nat → Int) (n : Nat) : sumN (fun i => g*f i) n = g*sumN f n := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp [sumN,ih,Int.mul_add]

theorem sumN_const (g : Int) (n : Nat) : sumN (fun _ => g) n = g*(n:Int) := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp [sumN,ih,Int.mul_add]

theorem sumN_congr {f g : Nat → Int} {n : Nat} (h : ∀ i<n, f i=g i) : sumN f n=sumN g n := by
  exact Int.le_antisymm (sumN_mono (fun i hi => by rw [h i hi]; exact Int.le_refl _)) (sumN_mono (fun i hi => by rw [h i hi]; exact Int.le_refl _))

theorem sumN_gap (p : Nat → Point) (n : Nat) : sumN (gap p) n = col p n-col p 0 := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp [sumN,ih,gap]; omega

theorem sumN_shift (f : Nat → Int) (n : Nat) : sumN (fun i => f (i+1)) n = sumN f (n+1)-f 0 := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp [sumN,ih]; omega

theorem sumN_prev (f : Nat → Int) (n : Nat) : sumN (fun i => if i=0 then 0 else f (i-1)) (n+1) = sumN f n := by
  induction n with
  | zero => simp [sumN]
  | succ n ih =>
    rw [sumN,ih]
    simp [sumN]

theorem sumN_next (f : Nat → Int) (n : Nat) : sumN (fun i => if i+1<n+1 then f (i+1) else 0) (n+1) = sumN f (n+1)-f 0 := by
  have he : sumN (fun i => if i+1<n+1 then f (i+1) else 0) n = sumN (fun i => f (i+1)) n := by
    apply sumN_congr
    intro i hi; simp [show i+1<n+1 by omega]
  rw [sumN,he,sumN_shift]
  simp

theorem sumN_ind (a : Int) (j n : Nat) : sumN (fun i => if i=j then a else 0) n = if j<n then a else 0 := by
  induction n with
  | zero => simp [sumN]
  | succ n ih =>
    simp only [sumN,ih]
    by_cases h : j<n
    · simp [h,show j<n+1 by omega,show n≠j by omega]
    · by_cases he : j=n
      · simp [he]
      · simp [h,he,Ne.symm he,show ¬j<n+1 by omega]

theorem sumN_at_le {f : Nat → Int} {n j : Nat} (hn : ∀ i<n, 0≤f i) (hj : j<n) : f j≤sumN f n := by
  have he := sumN_mono (f:=fun i => if i=j then f j else 0) (g:=f) (n:=n) (by
    intro i hi; by_cases h : i=j <;> simp [h,hn i hi])
  simpa [sumN_ind,hj] using he

theorem sumN_two_le {f : Nat → Int} {n i j : Nat} (hn : ∀ k<n, 0≤f k) (hi : i<n) (hj : j<n) (hne : i≠j) : f i+f j≤sumN f n := by
  have he := sumN_mono (f:=fun k => (if k=i then f i else 0)+(if k=j then f j else 0)) (g:=f) (n:=n) (by
    intro k hk; by_cases hki : k=i
    · subst k; simp [hne]
    · by_cases hkj : k=j
      · subst k; simp [hki]
      · simp [hki,hkj,hn k hk])
  simpa [sumN_add,sumN_ind,hi,hj] using he

theorem sumN_positive_at {f : Nat → Int} {n : Nat} (h : 0<sumN f n) : ∃ i<n, 0<f i := by
  induction n with
  | zero => simp [sumN] at h
  | succ n ih =>
    simp only [sumN] at h
    by_cases hn : 0<f n
    · exact ⟨n,by omega,hn⟩
    · obtain ⟨i,hi,he⟩ := ih (by omega)
      exact ⟨i,by omega,he⟩

-- The endpoint constraints prevent fewer than three landmarks in the long band.
theorem StripData.three_marks {B L g : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B L m p) (hg : 3≤g) (hgL : g≤L ∧ L≤g+1) (hgo : g%2=1)
    (hB : 2*g+2≤B) : 3≤m := by
  let r := (g+1)/2
  have hr : 2≤r := by dsimp [r]; omega
  have hgr : g=2*r-1 := by dsimp [r]; omega
  have hL : L=2*r-1 ∨ L=2*r := by omega
  have hm := h.positive (by omega) (by omega)
  have he : col p 0≤r-1 ∧ B-col p (m-1)≤r-1 ∧ ∀ i, i+1<m → gap p i≤2*r := by
    rcases hL with he|he
    · have h' : StripData B (2*r-1) m p := he ▸ h
      exact ⟨h'.left_margin_odd (by omega) (by omega),h'.right_margin_odd (by omega) (by omega),fun i hi => Int.le_trans (h'.gap_bound_odd (by omega) hi) (by omega)⟩
    · have h' : StripData B (2*r) m p := he ▸ h
      exact ⟨h'.left_margin_even (by omega) hr,h'.right_margin_even (by omega) hr,fun i hi => h'.gap_bound_even hr hi⟩
  by_cases hn : 3≤m
  · exact hn
  · have hh : m=1 ∨ m=2 := by omega
    rcases hh with rfl|rfl
    · simp at he; omega
    · have hd := he.2.2 0 (by decide)
      simp [gap] at hd he; omega

-- A monotone defect potential pays both endpoint margins if all gaps are ≤g.
def defect (g B : Int) (m : Nat) : Int := g*((m:Int)-1)-B

def potential (g : Int) (p : Nat → Point) (i : Nat) : Int := g*(i:Int)-col p i

theorem potential_step (g : Int) (p : Nat → Point) (i : Nat) : potential g p (i+1)-potential g p i = g-gap p i := by
  simp [potential,gap,Int.mul_add]; omega

theorem potential_mono {g : Int} {p : Nat → Point} {m : Nat} (hg : ∀ i, i+1<m → gap p i≤g)
    {i j : Nat} (hij : i≤j) (hj : j<m) : potential g p i≤potential g p j := by
  induction j with
  | zero =>
    have he : i=0 := by omega
    subst i; exact Int.le_refl _
  | succ j ih =>
    by_cases he : i=j+1
    · simp [he]
    · have he' := ih (by omega) (by omega)
      have hs := potential_step g p j
      have hh := hg j (by omega)
      omega

theorem potential_last (g B : Int) {m : Nat} (hm : 1≤m) (p : Nat → Point) :
    potential g p (m-1)=defect g B m+(B-col p (m-1)) := by
  have he : ((m-1:Nat):Int)=(m:Int)-1 := by omega
  simp [potential,defect,he]; omega

theorem potential_prelast (g B : Int) {m : Nat} (hm : 2≤m) (p : Nat → Point) :
    potential g p (m-2)=defect g B m+(B-col p (m-2))-g := by
  have he : ((m-2:Nat):Int)=(m:Int)-2 := by omega
  simp [potential,defect,he,Int.mul_sub,Int.mul_add]; omega

theorem StripData.small_gap_potential {B L g : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B L m p) (hm : 3≤m) (hgL : g≤L ∧ L≤g+1) (hg : 3≤g)
    (hgap : ∀ i, i+1<m → gap p i≤g) :
    0≤potential g p 1 ∧ potential g p (m-2)≤defect g B m ∧ 0≤defect g B m := by
  have hb := h.bounds 0 (by omega)
  have hlast := h.bounds (m-1) (by omega)
  have hleft : 0≤potential g p 1 := by
    by_cases ha : col p 0=0
    · have hd := hgap 0 (by omega); simp [potential,gap,ha] at *; omega
    · have hh := h.left_visibility (by omega) (by omega) (by omega)
      simp [potential]; omega
  have hright : potential g p (m-2)≤defect g B m := by
    by_cases ha : B-col p (m-1)=0
    · have hmon := potential_mono hgap (i:=m-2) (j:=m-1) (by omega) (by omega)
      rw [potential_last g B (by omega) p,ha] at hmon; omega
    · have hh := h.right_visibility (by omega) (by omega) (by omega)
      rw [potential_prelast g B (by omega) p]; omega
  have hmono := potential_mono hgap (i:=1) (j:=m-2) (by omega) (by omega)
  exact ⟨hleft,hright,by omega⟩

theorem StripData.small_gap_endpoints {B L g : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B L m p) (hm : 4≤m) (hgL : g≤L ∧ L≤g+1) (hg : 3≤g)
    (hgap : ∀ i, i+1<m → gap p i≤g) (hD : defect g B m≤2*g-L-1) :
    col p 0=0 ∧ col p (m-1)=B := by
  have left (p : Nat → Point) (h : StripData B L m p) (hgap : ∀ i, i+1<m → gap p i≤g) : col p 0=0 := by
    have hb := h.bounds 0 (by omega)
    by_cases ha : col p 0=0
    · exact ha
    · exfalso
      have hp := h.small_gap_potential (by omega) hgL hg hgap
      have hmon := potential_mono hgap (i:=2) (j:=m-2) (by omega) (by omega)
      have h2eq : potential g p 2=2*g-col p 2 := by simp [potential,Int.mul_comm g]
      have h2 : L+1≤col p 2 := by rw [h2eq] at hmon; omega
      apply h.boundary_two (by omega) (by omega) (by omega)
      intro i hi h2i
      have hs := h.sorted 2 i h2i hi
      exact Int.le_trans h2 hs
  refine ⟨left p h hgap,?_⟩
  have href : ∀ i, i+1<m → gap (reverseReflect B m p) i≤g := by
    intro i hi
    have he : m-1-(i+1)+1=m-1-i := by omega
    have hh := hgap (m-1-(i+1)) (by omega)
    simp [gap,reverseReflect,reflectX,col,he] at *; omega
  have he := left (reverseReflect B m p) h.reflect href
  change B-col p (m-1-0)=0 at he
  simp at he; omega


theorem StripData.small_gap_structure {B L g : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B L m p) (hm : 4≤m) (hgL : g≤L ∧ L≤g+1) (hg : 3≤g) (hgo : g%2=1)
    (hgap : ∀ i, i+1<m → gap p i≤g) (hD : defect g B m≤2*g-L-1) :
    col p 0=0 ∧ col p (m-1)=B ∧ (∀ i, i+1<m → 1≤gap p i ∧ gap p i%2=1) ∧ defect g B m%2=0 := by
  obtain ⟨ha,hb⟩ := h.small_gap_endpoints hm hgL hg hgap hD
  have hf0 : potential g p 0=0 := by simp [potential,ha]
  have hfl : potential g p (m-1)=defect g B m := by rw [potential_last g B (by omega) p,hb]; omega
  have hf (i : Nat) (hi : i<m) : 0≤potential g p i ∧ potential g p i≤defect g B m := by
    have hl := potential_mono hgap (i:=0) (j:=i) (by omega) hi
    have hr := potential_mono hgap (i:=i) (j:=m-1) (by omega) (by omega)
    omega
  have hgp (i : Nat) (hi : i+1<m) : 1≤gap p i := by
    have he := potential_step g p i
    have hh := hf i (by omega)
    have hh' := hf (i+1) hi
    omega
  have htwo (i : Nat) (hi : i+2<m) : L+1≤gap p i+gap p (i+1) := by
    have he := potential_step g p i
    have he' := potential_step g p (i+1)
    have hh := hf i (by omega)
    have hh' := hf (i+1+1) (by omega)
    omega
  have hpar (i : Nat) (hi : i+1<m) : gap p i%2=1 := by
    by_cases he : gap p i%2=1
    · exact he
    · exfalso
      let s := gap p i/2
      have hs : 1≤s := by dsimp [s]; have hh := hgp i hi; omega
      have hd : gap p i=2*s := by dsimp [s]; omega
      have hsg := hgap i hi
      apply h.even_gap_collision hi hs (by omega) hd
      intro j hj hji hjj
      by_cases hjl : j<i
      · have ht := htwo (i-1) (by omega)
        have hie : i-1+1=i := by omega
        rw [hie] at ht
        have hs' := h.sorted j (i-1) (by omega) (by omega)
        simp [gap,hie,absI,col] at ht hd hs' ⊢
        omega
      · have ht := htwo i (by omega)
        have hs' := h.sorted (i+1+1) j (by omega) hj
        simp [gap,absI,col] at ht hd hs' ⊢
        omega
  have hmod (i : Nat) (hi : i<m) : col p i%2=(i:Int)%2 := by
    induction i with
    | zero => simp [ha]
    | succ i ih =>
      have hh := hpar i hi
      have he := ih (by omega)
      simp [gap] at hh
      simp; omega
  have hp := hmod (m-1) (by omega)
  have hgprod : (g*((m:Int)-1))%2=((m:Int)-1)%2 := by rw [Int.mul_emod,hgo]; simp
  refine ⟨ha,hb,fun i hi => ⟨hgp i hi,hpar i hi⟩,?_⟩
  unfold defect
  rw [hb] at hp
  omega

-- The zero-defect configuration, if locally resolving, always has a global collision.
theorem interior_near {L y : Int} (hL : 4≤L) (hy : 0≤y ∧ y≤L) :
    ∃ z, 1≤z ∧ z≤L-1 ∧ absI (z-y)=1 := by
  by_cases he : y≤1
  · exact ⟨y+1,by omega,by omega,by simp [absI]; omega⟩
  · exact ⟨y-1,by omega,by omega,by simp [absI]; omega⟩

theorem StripData.zero_defect_collision {B L g : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B L m p) (hm : 4≤m) (hgL : g≤L ∧ L≤g+1) (hg : 3≤g)
    (hgap : ∀ i, i+1<m → gap p i≤g) (hD : defect g B m=0) : ¬ resolves B L (indexedMarks m p) := by
  intro hres
  obtain ⟨ha,hb⟩ := h.small_gap_endpoints hm hgL hg hgap (by omega)
  have hf0 : potential g p 0=0 := by simp [potential,ha]
  have hfl : potential g p (m-1)=0 := by rw [potential_last g B (by omega) p,hb,hD]; omega
  have hc (i : Nat) (hi : i<m) : col p i=g*(i:Int) := by
    have hl := potential_mono hgap (i:=0) (j:=i) (by omega) hi
    have hr := potential_mono hgap (i:=i) (j:=m-1) (by omega) (by omega)
    have hz : potential g p i=0 := by omega
    simp [potential] at hz; omega
  have hB := hc (m-1) (by omega)
  rw [hb] at hB
  have h0 := h.bounds 0 (by omega)
  have h1 := h.bounds (m-1) (by omega)
  have hneB : 0<B := by
    have hp := Int.mul_pos (a:=g) (b:=((m-1:Nat):Int)) (by omega) (by omega)
    omega
  have hy : ∃ y z c, 0≤y ∧ y≤L ∧ 0≤z ∧ z≤L ∧
      absI (y-row p 0)=c ∧ absI (z-row p (m-1))=c ∧
      (∀ a, 0≤a → a≤L → absI (y-a)≤g ∧ absI (z-a)≤g) := by
    by_cases he : L=g
    · exact ⟨row p 0,row p (m-1),0,h0.2.2.1,h0.2.2.2,h1.2.2.1,h1.2.2.2,by simp [absI],by simp [absI],by intro a ha hA; simp [absI]; omega⟩
    · obtain ⟨y,hy,hY,hd⟩ := interior_near (by omega) h0.2.2
      obtain ⟨z,hz,hZ,hd'⟩ := interior_near (by omega) h1.2.2
      exact ⟨y,z,1,by omega,by omega,by omega,by omega,hd,hd',by intro a ha hA; simp [absI]; omega⟩
  obtain ⟨y,z,c,hy,hY,hz,hZ,hd,hd',hyz⟩ := hy
  apply hres (0,y) (B,z) ⟨by omega,by omega,hy,hY⟩ ⟨by omega,by omega,hz,hZ⟩ (by simp; omega)
  have hrev : (profile (indexedMarks m p) (B,z)).reverse.Perm (profile (indexedMarks m p) (B,z)) := List.reverse_perm _
  apply List.Perm.trans _ hrev
  apply List.Perm.of_eq
  apply List.ext_getElem
  · simp [profile,indexedMarks]
  · intro i hi hj
    have him : i<m := by simpa [profile,indexedMarks] using hi
    have hji : m-1-i<m := by omega
    simp only [profile,indexedMarks,List.getElem_map,List.getElem_range,List.getElem_reverse,List.length_map,List.length_range]
    have he : m-1-i=m-1-i := rfl
    have hci := hc i him
    have hcj := hc (m-1-i) hji
    have hvi := (hyz (row p i) (h.bounds i him).2.2.1 (h.bounds i him).2.2.2).1
    have hvj := (hyz (row p (m-1-i)) (h.bounds (m-1-i) hji).2.2.1 (h.bounds (m-1-i) hji).2.2.2).2
    have hmul : g*((m-1:Nat):Int)-g*((m-1-i:Nat):Int)=g*(i:Int) := by
      rw [←Int.mul_sub]
      congr 1; omega
    have hd'': B-col p (m-1-i)=g*(i:Int) := by omega
    by_cases hi0 : i=0
    · subst i
      change max (absI (0-col p 0)) (absI (y-row p 0)) = max (absI (B-col p (m-1-(0:Nat)))) (absI (z-row p (m-1-(0:Nat))))
      simp only [Nat.sub_zero,ha,hb,Int.sub_self,hd,hd']
    · have hgi : g≤g*(i:Int) := by
        have hm := Int.mul_le_mul_of_nonneg_left (a:=1) (b:=(i:Int)) (by omega) (by omega : 0≤g)
        simpa using hm
      simp [distance,absI,col,row] at hci hd'' hvi hvj ⊢
      omega


end KingStrip110
