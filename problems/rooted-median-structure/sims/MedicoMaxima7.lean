import MedicoTop7

namespace MedicoMaxima7
open MedicoTop7
variable {n : Nat}

-- Only the upper layer, not the entire family, needs a greatest member.
theorem upper_square_local (F : Family n) (h : AM F) (nb : NoBad F) (v : Bits n)
    (hv : F v) (a : Fin n) (ha : v a = true) (hva : F (MedicoTop7.flip v a))
    (top : ∀ x, F x → x a = true → incl x v) : SquareFill (Layer F a true) (Boundary F a true) := by
  let P := Layer F a true
  let Q := Boundary F a true
  have up : ∀ x z, Q x → P z → incl x z → Q z := by
    intro x z hx hz hle
    exact middle_convex P Q (layer_am F h a true) (h.2 a true) (fun u hu => ⟨hu.1,hu.2.1⟩)
      (upper_middle F nb a) x v hx ⟨hv,ha,hva⟩ (top x hx.1 hx.2.1) z hz hle (top z hz.1 hz.2)
  intro z i j hij hz h1 h2 h3
  cases e : z i
  · exact mate_fill F nb a z i j hij hz e h1 h2 h3
  · exact up (MedicoTop7.flip z i) z h1 hz (down_step e)

theorem delete_upper_top (F : Family n) (h : AM F) (nb : NoBad F) (pv : PairViable F)
    (v : Bits n) (hv : F v) (i : Fin n) (vi : v i = true) (hvi : F (MedicoTop7.flip v i))
    (top : ∀ x, F x → x i = true → incl x v) : ∀ x, F x → x i = true → F (MedicoTop7.flip x i) := by
  let P := Layer F i true
  let Q := Boundary F i true
  have ha := layer_am F h i true
  have sub : ∀ x, Q x → P x := fun x hx => ⟨hx.1,hx.2.1⟩
  have cv := square_convex P Q ha (h.2 i true) sub (upper_square_local F h nb v hv i vi hvi top)
  have cov : ∀ y, P y → ∀ j, ∃ z, Q z ∧ z j = y j := by
    intro y hy j
    by_cases e : v j = y j
    · exact ⟨v,⟨hv,vi,hvi⟩,e⟩
    · have yj : y j = false := (up_bits (top y hy.1 hy.2) (Ne.symm e)).1
      obtain ⟨t,ht,ti,tj⟩ := pv i j
      obtain ⟨z,hz⟩ := cross_down (Layer F j false) (layer_am F h j false).1 i y t ⟨hy.1,yj⟩ ⟨ht,tj⟩ hy.2 ti
      exact ⟨z,⟨hz.1.1,hz.2.1,hz.2.2.1⟩,hz.1.2.trans yj.symm⟩
  intro x hx xi
  exact (convex_full P Q ha.1 cv sub cov v x ⟨hv,vi,hvi⟩ ⟨hx,xi⟩).2.2

-- A cover consists of actual supports containing every actual support.
def Cover (F : Family n) (vs : List (Bits n)) : Prop :=
    (∀ v, v ∈ vs → F v) ∧ (∀ x, F x → ∃ v, v ∈ vs ∧ incl x v)
def Leaf (v w : Bits n) (vs : List (Bits n)) : Prop :=
    ∀ u, u ∈ vs → ∀ i, v i = true → u i = true → w i = true

-- Running intersection: eliminate a leaf whose overlaps with all remaining
-- bags are contained in a single remaining bag. This includes join trees.
inductive RunningIntersection : List (Bits n) → Prop where
  | single (v : Bits n) : RunningIntersection [v]
  | cons (v w : Bits n) (vs : List (Bits n)) (hw : w ∈ vs) (leaf : Leaf v w vs)
      (h : RunningIntersection vs) : RunningIntersection (v :: vs)

theorem peel_leaf (F : Family n) (h : AM F) (nb : NoBad F) (pv : PairViable F)
    (v w : Bits n) (vs : List (Bits n)) (hw : w ∈ vs) (leaf : Leaf v w vs)
    (cover : Cover F (v :: vs)) :
    ∃ G : Family n, AM G ∧ NoBad G ∧ PairViable G ∧ Cover G vs ∧ (∀ x, G x → F x) := by
  generalize hd : wt v = d
  induction d using Nat.strongRecOn generalizing F v with
  | ind d ih =>
    by_cases le : incl v w
    · refine ⟨F,h,nb,pv,⟨?_,?_⟩,fun _ e => e⟩
      · intro u hu; exact cover.1 u (List.mem_cons_of_mem _ hu)
      · intro x hx
        obtain ⟨u,hu,hxu⟩ := cover.2 x hx
        rcases List.mem_cons.mp hu with e | e
        · subst u; exact ⟨w,hw,incl_trans hxu le⟩
        · exact ⟨u,e,hxu⟩
    have hv : F v := cover.1 v (by simp)
    have hw' : F w := cover.1 w (List.mem_cons_of_mem _ hw)
    have hne : v ≠ w := fun e => le (e ▸ incl_refl v)
    obtain ⟨i,hi,hvi⟩ := h.1 v w hv hw' hne
    have vi : v i = true := by
      cases e : v i
      · have ve : incl v (MedicoTop7.flip v i) := by
          intro j hj; by_cases q : j=i
          · subst j; simp_all
          · simpa [MedicoTop7.flip,q] using hj
        obtain ⟨u,hu,hvu⟩ := cover.2 (MedicoTop7.flip v i) hvi
        rcases List.mem_cons.mp hu with he | he
        · subst u; have eq := hvu i; simp [MedicoTop7.flip,e] at eq
        · exact False.elim (le (fun j hj => leaf u he j hj (hvu j (ve j hj))))
      · rfl
    have wi : w i = false := by cases e : w i <;> simp_all
    have priv : ∀ u, u ∈ vs → u i = false := by
      intro u hu; cases e : u i
      · rfl
      · have t := leaf u hu i vi e; simp_all
    have top : ∀ x, F x → x i = true → incl x v := by
      intro x hx xi
      obtain ⟨u,hu,hxu⟩ := cover.2 x hx
      rcases List.mem_cons.mp hu with e | e
      · simpa [e] using hxu
      · have t := hxu i xi; simp_all
    have del := delete_upper_top F h nb pv v hv i vi hvi top
    let F' := Layer F i false
    let v' := MedicoTop7.flip v i
    have cv' : Cover F' (v' :: vs) := by
      constructor
      · intro u hu
        rcases List.mem_cons.mp hu with e | e
        · subst u; exact ⟨hvi,by simp [v',MedicoTop7.flip,vi]⟩
        · exact ⟨cover.1 u (List.mem_cons_of_mem _ e),priv u e⟩
      · intro x hx
        obtain ⟨u,hu,hxu⟩ := cover.2 x hx.1
        rcases List.mem_cons.mp hu with e | e
        · subst u; refine ⟨v',by simp,?_⟩
          intro j hj; by_cases q : j=i
          · subst j; simp_all [Layer,F']
          · simpa [v',MedicoTop7.flip,q] using hxu j hj
        · exact ⟨u,List.mem_cons_of_mem _ e,hxu⟩
    have down : incl v' v := down_step vi
    have leaf' : Leaf v' w vs := fun u hu j hj huj => leaf u hu j (down j hj) huj
    have lt : wt v' < d := by rw [← hd]; exact wt_lt down (flip_ne _ _)
    obtain ⟨G,gh,gn,gp,gc,gs⟩ := ih _ lt F' (layer_am F h i false) (layer_nobad F nb i false)
      (layer_viable F pv i del) v' leaf' cv' rfl
    exact ⟨G,gh,gn,gp,gc,fun x gx => (gs x gx).1⟩

-- End-to-end membership theorem for a running-intersection cover.
theorem running_intersection_present (F : Family n) (h : AM F) (nb : NoBad F) (pv : PairViable F)
    (vs : List (Bits n)) (ri : RunningIntersection vs) (cover : Cover F vs) : F zero := by
  induction ri generalizing F with
  | single v =>
    apply top_pair_puncture_present F h nb pv v (cover.1 v (by simp))
    intro x hx
    obtain ⟨u,hu,le⟩ := cover.2 x hx
    simpa using (List.mem_singleton.mp hu) ▸ le
  | cons v w vs hw leaf ri ih =>
    obtain ⟨G,gh,gn,gp,gc,gs⟩ := peel_leaf F h nb pv v w vs hw leaf cover
    exact gs zero (ih G gh gn gp gc)

theorem two_maxima_present (F : Family n) (h : AM F) (nb : NoBad F) (pv : PairViable F)
    (v w : Bits n) (hv : F v) (hw : F w) (cover : ∀ x, F x → incl x v ∨ incl x w) : F zero := by
  apply running_intersection_present F h nb pv [v,w]
  · apply RunningIntersection.cons v w [w] (by simp) _ (RunningIntersection.single w)
    intro u hu i vi ui; have e := List.mem_singleton.mp hu; simpa [e] using ui
  · constructor
    · intro u hu; simp at hu
      rcases hu with e | e <;> subst u <;> assumption
    · intro x hx
      rcases cover x hx with e | e
      · exact ⟨v,by simp,e⟩
      · exact ⟨w,by simp,e⟩

#print axioms delete_upper_top
#print axioms peel_leaf
#print axioms running_intersection_present
#print axioms two_maxima_present
end MedicoMaxima7
