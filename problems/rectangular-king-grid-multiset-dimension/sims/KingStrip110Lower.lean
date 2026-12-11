import KingStrip110Counting

set_option linter.unusedSimpArgs false
set_option maxHeartbeats 2000000

namespace KingStrip110

-- An ordered two-landmark transition lemma. If two neighboring columns are
-- each injective as ordered pairs, their row profile images must intersect.
def orderedPair (i j U V y : Int) : Int × Int := (max i (absI (y-U)),max j (absI (y-V)))

theorem transition_pair {L i j U V : Int} (hL : 1≤L) (hi : 0≤i) (hj : 1≤j)
    (hU : 0≤U ∧ U≤L) (hV : 0≤V ∧ V≤L)
    (hP : ∀ y z, 0≤y → y≤L → 0≤z → z≤L → orderedPair i j U V y=orderedPair i j U V z → y=z)
    (hQ : ∀ y z, 0≤y → y≤L → 0≤z → z≤L → orderedPair (i+1) (j-1) U V y=orderedPair (i+1) (j-1) U V z → y=z) :
    ∃ y z, 0≤y ∧ y≤L ∧ 0≤z ∧ z≤L ∧ orderedPair i j U V y=orderedPair (i+1) (j-1) U V z := by
  by_cases he : ∃ y, 0≤y ∧ y≤L ∧ i<absI (y-U) ∧ j-1<absI (y-V)
  · obtain ⟨y,hy,hY,ha,hb⟩ := he
    exact ⟨y,y,hy,hY,hy,hY,by simp [orderedPair,absI] at *; omega⟩
  · have hc (y : Int) (hy : 0≤y) (hY : y≤L) : absI (y-U)≤i ∨ absI (y-V)≤j-1 := by
      by_cases h1 : absI (y-U)≤i
      · exact Or.inl h1
      · right
        by_cases h2 : absI (y-V)≤j-1
        · exact h2
        · exact False.elim (he ⟨y,hy,hY,by omega,by omega⟩)
    have hI : ¬(absI (0-U)≤i ∧ absI (L-U)≤i) := by
      intro hI
      let z := if V=0 then 1 else V-1
      have hz : 0≤z ∧ z≤L ∧ z≠V ∧ absI (z-V)≤1 := by dsimp [z,absI]; split <;> omega
      have hEq : orderedPair i j U V V=orderedPair i j U V z := by
        simp [orderedPair,absI] at *; omega
      have he := hP V z hV.1 hV.2 hz.1 hz.2.1 hEq
      omega
    have hJ : ¬(absI (0-V)≤j-1 ∧ absI (L-V)≤j-1) := by
      intro hJ
      let z := if U=0 then 1 else U-1
      have hz : 0≤z ∧ z≤L ∧ z≠U ∧ absI (z-U)≤1 := by dsimp [z,absI]; split <;> omega
      have hEq : orderedPair (i+1) (j-1) U V U=orderedPair (i+1) (j-1) U V z := by
        simp [orderedPair,absI] at *; omega
      have he := hQ U z hU.1 hU.2 hz.1 hz.2.1 hEq
      omega
    have h0 := hc 0 (by omega) (by omega)
    have h1 := hc L (by omega) (by omega)
    -- Directly treat both orientations of the two clipped intervals.
    rcases h0 with h0|h0
    · have hJend : absI (L-V)≤j-1 := by rcases h1 with h1|h1; exact False.elim (hI ⟨h0,h1⟩); exact h1
      have hp : U+i<L := by simp [absI] at *; omega
      have hq : 0<V-(j-1) := by simp [absI] at *; omega
      let p := U+i
      let q := V-(j-1)
      have hp0 : 0≤p := by dsimp [p]; omega
      have hqL : q≤L := by dsimp [q]; omega
      have hcover := hc (p+1) (by omega) (by dsimp [p] at *; omega)
      have htouch : q≤p+1 := by simp [absI,p,q] at *; omega
      have hsep : p<q := by
        by_cases he : p<q
        · exact he
        · exfalso
          have heq : orderedPair i j U V (q-1)=orderedPair i j U V q := by
            simp [orderedPair,absI,p,q] at *; omega
          have hc := hP (q-1) q (by dsimp [q] at *; omega) (by omega) (by omega) hqL heq
          omega
      have hEq : orderedPair i j U V q=orderedPair (i+1) (j-1) U V p := by
        simp [orderedPair,absI,p,q] at *; omega
      exact ⟨q,p,by omega,hqL,hp0,by dsimp [p]; omega,hEq⟩
    · have hIend : absI (L-U)≤i := by rcases h1 with h1|h1; exact h1; exact False.elim (hJ ⟨h0,h1⟩)
      have hp : V+(j-1)<L := by simp [absI] at *; omega
      have hq : 0<U-i := by simp [absI] at *; omega
      let p := V+(j-1)
      let q := U-i
      have hp0 : 0≤p := by dsimp [p]; omega
      have hqL : q≤L := by dsimp [q]; omega
      have hcover := hc (p+1) (by omega) (by dsimp [p] at *; omega)
      have htouch : q≤p+1 := by simp [absI,p,q] at *; omega
      have hsep : p<q := by
        by_cases he : p<q
        · exact he
        · exfalso
          have heq : orderedPair i j U V p=orderedPair i j U V (p+1) := by
            simp [orderedPair,absI,p,q] at *; omega
          have hc := hP p (p+1) hp0 (by dsimp [p]; omega) (by omega) (by dsimp [p]; omega) heq
          omega
      have hEq : orderedPair i j U V p=orderedPair (i+1) (j-1) U V q := by
        simp [orderedPair,absI,p,q] at *; omega
      exact ⟨p,q,hp0,by dsimp [p]; omega,by omega,hqL,hEq⟩


theorem StripData.four_impossible {B L g : Int} {p : Nat → Point}
    (h : StripData B L 4 p) (hg : 3≤g) (hgL : g≤L ∧ L≤g+1) (hgo : g%2=1) (hB : 2*g+2≤B)
    (hres : resolves B L (indexedMarks 4 p)) : False := by
  obtain ⟨hpos,hpar⟩ := h.defect_obstruction hg hgL hgo hB hres
  have hd : defect g B 4=3*g-B := by simp [defect,Int.mul_comm]
  have hsmall : defect g B 4≤2*g-L-1 := by omega
  obtain ⟨ha,hb,hgap,hmod⟩ := h.small_defect_structure hg hgL hgo hB hsmall
  have hb' : col p 3=B := hb
  have h1 := hgap 0 (by decide)
  have h2 := hgap 2 (by decide)
  have h1' : col p 1≤g := by simp [gap,ha] at h1; omega
  have h2' : B-g≤col p 2 := by simp [gap,hb'] at h2; omega
  have hodd : B%2=1 := by omega
  let x := (B-1)/2
  have hxb : B=2*x+1 := by dsimp [x]; omega
  have hxL : L≤x := by omega
  have hx1 : col p 1≤x := by omega
  have hx2 : x+1≤col p 2 := by omega
  let i := x-col p 1
  let j := col p 2-x
  let U := row p 1
  let V := row p 2
  have hi : 0≤i := by dsimp [i]; omega
  have hj : 1≤j := by dsimp [j]; omega
  have hU : 0≤U ∧ U≤L := (h.bounds 1 (by decide)).2.2
  have hV : 0≤V ∧ V≤L := (h.bounds 2 (by decide)).2.2
  have h0 := h.bounds 0 (by decide)
  have h3 := h.bounds 3 (by decide)
  have heq : indexedMarks 4 p = [p 0,p 1,p 2,p 3] := rfl
  have hprofile (y : Int) (hy : 0≤y) (hY : y≤L) :
      profile (indexedMarks 4 p) (x,y) = [x,(orderedPair i j U V y).1,(orderedPair i j U V y).2,x+1] := by
    rw [heq]
    have hd0 : distance (x,y) (p 0)=x := by
      simp [distance,absI,col,row] at ha h0 ⊢; omega
    have hd3 : distance (x,y) (p 3)=x+1 := by
      simp [distance,absI,col,row] at hb' h3 ⊢; omega
    have hd1 : distance (x,y) (p 1)=(orderedPair i j U V y).1 := by
      simp [distance,orderedPair,i,j,U,V,absI,col,row] at hx1 ⊢; omega
    have hd2 : distance (x,y) (p 2)=(orderedPair i j U V y).2 := by
      simp [distance,orderedPair,i,j,U,V,absI,col,row] at hx2 ⊢; omega
    simp [profile,hd0,hd3,hd1,hd2]
  have hprofile' (y : Int) (hy : 0≤y) (hY : y≤L) :
      profile (indexedMarks 4 p) (x+1,y) = [x+1,(orderedPair (i+1) (j-1) U V y).1,(orderedPair (i+1) (j-1) U V y).2,x] := by
    rw [heq]
    have hd0 : distance (x+1,y) (p 0)=x+1 := by
      simp [distance,absI,col,row] at ha h0 ⊢; omega
    have hd3 : distance (x+1,y) (p 3)=x := by
      simp [distance,absI,col,row] at hb' h3 ⊢; omega
    have hd1 : distance (x+1,y) (p 1)=(orderedPair (i+1) (j-1) U V y).1 := by
      simp [distance,orderedPair,i,j,U,V,absI,col,row] at hx1 ⊢; omega
    have hd2 : distance (x+1,y) (p 2)=(orderedPair (i+1) (j-1) U V y).2 := by
      simp [distance,orderedPair,i,j,U,V,absI,col,row] at hx2 ⊢; omega
    simp [profile,hd0,hd3,hd1,hd2]
  have hP (y z : Int) (hy : 0≤y) (hY : y≤L) (hz : 0≤z) (hZ : z≤L)
      (he : orderedPair i j U V y=orderedPair i j U V z) : y=z := by
    by_cases hn : y=z
    · exact hn
    · exfalso
      apply h.locally x y z (by omega) (by omega) hy hY hz hZ hn
      rw [hprofile y hy hY,hprofile z hz hZ,he]
  have hQ (y z : Int) (hy : 0≤y) (hY : y≤L) (hz : 0≤z) (hZ : z≤L)
      (he : orderedPair (i+1) (j-1) U V y=orderedPair (i+1) (j-1) U V z) : y=z := by
    by_cases hn : y=z
    · exact hn
    · exfalso
      apply h.locally (x+1) y z (by omega) (by omega) hy hY hz hZ hn
      rw [hprofile' y hy hY,hprofile' z hz hZ,he]
  obtain ⟨y,z,hy,hY,hz,hZ,hcross⟩ := transition_pair (by omega) hi hj hU hV hP hQ
  apply hres (x,y) (x+1,z) ⟨by omega,by omega,hy,hY⟩ ⟨by omega,by omega,hz,hZ⟩ (by simp; omega)
  rw [hprofile y hy hY,hprofile' z hz hZ,←hcross]
  let A := (orderedPair i j U V y).1
  let C := (orderedPair i j U V y).2
  change [x,A,C,x+1].Perm [x+1,A,C,x]
  exact (List.perm_append_comm (l₁:=[x]) (l₂:=[A,C,x+1])).trans
    ((List.perm_append_comm (l₁:=[A,C]) (l₂:=[x+1])).append_right [x])

-- Convert positive, even small defect into the desired quotient/remainder bound.
def lowerFormula (g B : Int) : Int := max 5 (B/g+2+(if B%g>0 ∧ B%g%2=0 then 1 else 0))

theorem quotient_defect_bound {g B m : Int} (hg : 3≤g) (hgo : g%2=1)
    (hpos : 0<g*(m-1)-B) (hpar : g*(m-1)-B<g → (g*(m-1)-B)%2=0) :
    B/g+2+(if B%g>0 ∧ B%g%2=0 then 1 else 0)≤m := by
  let k := B/g
  let t := B%g
  have ht0 : 0≤t := Int.emod_nonneg B (by omega)
  have ht1 : t<g := Int.emod_lt_of_pos B (by omega)
  have hB : B=g*k+t := by
    have he := Int.mul_ediv_add_emod B g
    dsimp [k,t]; omega
  have hk : k+2≤m := by
    by_cases he : k+2≤m
    · exact he
    · have hmul := Int.mul_le_mul_of_nonneg_left (show m-1≤k by omega) (show 0≤g by omega)
      omega
  change k+2+(if t>0 ∧ t%2=0 then 1 else 0)≤m
  split
  · rename_i ht
    have ht' : 0<t ∧ t%2=0 := ht
    by_cases he : m=k+2
    · have hm : g*(m-1)-B=g-t := by rw [he,show k+2-1=k+1 by omega,Int.mul_add,Int.mul_one]; omega
      have hp := hpar (by omega)
      rw [hm] at hp; omega
    · omega
  · omega

theorem StripData.lower_long {B L g : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B L m p) (hg : 3≤g) (hgL : g≤L ∧ L≤g+1) (hgo : g%2=1) (hB : 2*g+2≤B)
    (hres : resolves B L (indexedMarks m p)) : lowerFormula g B≤(m:Int) := by
  have hc := h.capacity hg hgL hgo hB
  have h5 : 5≤m := by
    by_cases he : 5≤m
    · exact he
    · have hm : m=4 := by omega
      subst m; exact False.elim (h.four_impossible hg hgL hgo hB hres)
  obtain ⟨hpos,hpar⟩ := h.defect_obstruction hg hgL hgo hB hres
  have hbound := quotient_defect_bound (m:=(m:Int)) hg hgo hpos hpar
  unfold lowerFormula; omega


-- Remove the sorted-indexed representation from the theorem statement.
def colLE (a b : Point) : Bool := decide (a.1≤b.1)

def listPoint (s : List Point) (i : Nat) : Point := s[i]?.getD (0,0)

theorem listPoint_in (s : List Point) {i : Nat} (hi : i<s.length) : listPoint s i=s[i] := by
  simp [listPoint,List.getElem?_eq_getElem hi]

theorem listPoint_indexed (s : List Point) : indexedMarks s.length (listPoint s)=s := by
  apply List.ext_getElem
  · simp [indexedMarks]
  · intro i hi hj
    simp [indexedMarks,listPoint_in s hj]

theorem sort_strip {B L : Int} {s : List Point} (hn : s.Nodup) (hb : ∀ a∈s, box B L a)
    (hr : resolves B L s) : ∃ p : Nat → Point, StripData B L s.length p ∧ resolves B L (indexedMarks s.length p) := by
  let t := s.mergeSort colLE
  have hperm : t.Perm s := List.mergeSort_perm _ _
  have hlen := hperm.length_eq
  have hnd := hperm.nodup_iff.mpr hn
  have hbox (a : Point) (ha : a∈t) : box B L a := hb a (hperm.mem_iff.mp ha)
  have hres := resolves_of_perm hperm.symm hr
  have hsorted : t.Pairwise (fun a b => a.1≤b.1) := by
    have he := List.pairwise_mergeSort (le:=colLE) (fun a b c hab hbc => by simp [colLE] at *; omega)
      (fun a b => by simp [colLE]; omega) s
    simpa [t,colLE] using he
  let p := listPoint t
  have hp : indexedMarks s.length p=t := by rw [←hlen]; exact listPoint_indexed t
  refine ⟨p,?_,by rw [hp]; exact hres⟩
  constructor
  · intro i hi
    have hi' : i<t.length := by omega
    dsimp [p]; rw [listPoint_in t hi']; exact hbox _ (List.getElem_mem hi')
  · intro i j hi hj hij
    have hi' : i<t.length := by omega
    have hj' : j<t.length := by omega
    dsimp [p]; rw [listPoint_in t hi',listPoint_in t hj']
    by_cases hlt : i<j
    · exact List.pairwise_iff_getElem.mp hnd i j hi' hj' hlt
    · exact Ne.symm (List.pairwise_iff_getElem.mp hnd j i hj' hi' (by omega))
  · intro i j hij hj
    have hi' : i<t.length := by omega
    have hj' : j<t.length := by omega
    dsimp [p]; rw [listPoint_in t hi',listPoint_in t hj']
    by_cases he : i=j
    · subst i; exact Int.le_refl _
    · exact List.pairwise_iff_getElem.mp hsorted i j hi' hj' (by omega)
  · rw [hp]; exact resolves_local hres

/-- The all-height long/intermediate strip lower bound for arbitrary distinct
    landmark lists, using literal multiset profiles and the Chebyshev metric. -/
theorem long_strip_lower {B L g : Int} {s : List Point} (hg : 3≤g) (hgL : g≤L ∧ L≤g+1)
    (hgo : g%2=1) (hB : 2*g+2≤B) (hn : s.Nodup) (hb : ∀ a∈s, box B L a)
    (hr : resolves B L s) : lowerFormula g B≤(s.length:Int) := by
  obtain ⟨p,hdata,hres⟩ := sort_strip hn hb hr
  exact hdata.lower_long hg hgL hgo hB hres

#print axioms long_strip_lower
#print axioms transition_pair
#print axioms StripData.defect_obstruction

end KingStrip110
