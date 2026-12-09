import ProfileArithmetic105

namespace SixWall105
open ProfileArithmetic105

-- The first transfer does not require either label to be absent.
-- It preserves every radius and leaves only labels s,t; coordinates already
-- on s stay on s, all other nonzero coordinates move to t.
theorem transfer_two_labels (x : Star) (s t : Nat) (M : Rat)
    (hst : s ≠ t) (hp : positive x) (hM : radius x < M) (hMp : 0 < M) :
    addStar (addStar x (same s M)) (same t M) =
      match x with
      | none => none
      | some (b,r) => if b=s then same s r else same t r := by
  have hM0 : M ≠ 0 := by grind
  cases x with
  | none => simp [addStar, same, radius, hM0, hst, Rat.sub_self]
  | some p =>
    rcases p with ⟨b,r⟩
    have hr := hp b r rfl
    have hMr : r < M := hM
    have hr0 : r ≠ 0 := by grind
    by_cases hbs : b=s
    · subst b
      have hsum : r+M ≠ 0 := by grind
      have hn : ¬ r+M < M := by grind
      have he : r+M-M=r := by grind
      simp [addStar,same,radius,hM0,hst,hsum,hn,he,hr0]
    · have hsub : M-r ≠ 0 := by grind
      have hlt : M-r < M := by grind
      have he : M-(M-r)=r := by grind
      simp [addStar,same,radius,hM0,hbs,hst,hMr,hsub,hlt,he,hr0]

-- Exact edge path arithmetic in any number of factors, using vertex labels.
abbrev Point := Nat → Star

def plus (x y : Point) : Point := fun a => addStar (x a) (y a)
def edge (i j : Nat) : Point := fun a => if a=i then same j 1 else if a=j then same i 1 else none
def path2 (i j k : Nat) : Point := fun a => if a=i ∨ a=k then same j 1 else none
def path3 (i j k l : Nat) : Point := fun a => if a=i then same j 1 else if a=l then same k 1 else none
def axis2 (i j : Nat) : Point := fun a => if a=i then same j 2 else none

theorem path_two (i j k : Nat) (hij : i≠j) (hik : i≠k) (hjk : j≠k) :
    plus (edge i j) (edge j k) = path2 i j k := by
  funext a
  by_cases ai : a=i
  · subst a; simp [plus,edge,path2,addStar,same,hij,hik]
  · by_cases aj : a=j
    · subst a; simp [plus,edge,path2,addStar,same,Ne.symm hij,hik,hjk,Rat.sub_self]
    · by_cases ak : a=k
      · subst a; simp [plus,edge,path2,addStar,same,Ne.symm hik,Ne.symm hjk]
      · simp [plus,edge,path2,ai,aj,ak,addStar]

theorem path_three (i j k l : Nat) (hil : i≠l) (hik : i≠k) (hkl : k≠l) (hjl : j≠l) :
    plus (path2 i j k) (edge k l) = path3 i j k l := by
  funext a
  by_cases ai : a=i
  · subst a; simp [plus,path2,path3,edge,addStar,same,hik,hil]
  · by_cases ak : a=k
    · subst a; simp [plus,path2,path3,edge,addStar,same,Ne.symm hik,hkl,hjl,Rat.sub_self]
    · by_cases al : a=l
      · subst a; simp [plus,path2,path3,edge,addStar,same,Ne.symm hil,Ne.symm hkl]
      · simp [plus,path2,path3,edge,addStar,ai,ak,al]

theorem paths_force_axis (i j k k' l : Nat) (hkl : k≠k') (hil : i≠l) :
    plus (path3 i j k l) (path3 i j k' l) = axis2 i j := by
  funext a
  by_cases ai : a=i
  · subst a; simp [plus,path3,axis2,addStar,same]
    grind
  · by_cases al : a=l
    · subst a; simp [plus,path3,axis2,addStar,same,Ne.symm hil,hkl,Rat.sub_self]
    · simp [plus,path3,axis2,addStar,ai,al]

-- Sound closure implication for an arbitrary set K of points, not a sampled
-- path. All six edge hypotheses are explicit; the two paths have common
-- first edge, and their two intermediate vertices differ.
theorem edge_closure_axis {K : Point → Prop} (hc : ∀ x y, K x → K y → K (plus x y))
    (i j k k' l : Nat)
    (hij : i≠j) (hik : i≠k) (hik' : i≠k') (hil : i≠l)
    (hjk : j≠k) (hjk' : j≠k') (hjl : j≠l) (hkk' : k≠k') (hkl : k≠l) (hk'l : k'≠l)
    (eij : K (edge i j)) (ejk : K (edge j k)) (ekl : K (edge k l))
    (ejk' : K (edge j k')) (ek'l : K (edge k' l)) : K (axis2 i j) := by
  have h1 := hc _ _ eij ejk
  rw [path_two i j k hij hik hjk] at h1
  have h2 := hc _ _ h1 ekl
  rw [path_three i j k l hil hik hkl hjl] at h2
  have h3 := hc _ _ eij ejk'
  rw [path_two i j k' hij hik' hjk'] at h3
  have h4 := hc _ _ h3 ek'l
  rw [path_three i j k' l hil hik' hk'l hjl] at h4
  have h5 := hc _ _ h2 h4
  rwa [paths_force_axis i j k k' l hkk' hil] at h5

#print axioms transfer_two_labels
#print axioms path_two
#print axioms path_three
#print axioms paths_force_axis
#print axioms edge_closure_axis
end SixWall105
