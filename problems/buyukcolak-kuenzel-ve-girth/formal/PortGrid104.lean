import Std

namespace PortGrid104
set_option maxHeartbeats 0

/-- A finite grid covered by marks with at most one left mark in each
column and at most one right mark in each row. -/
theorem grid_bound (m n : Nat) (hn : 0 < n)
    (red : Fin m → Fin n → Prop) [DecidableRel red]
    (oneRed : ∀ i i' j, red i j → red i' j → i = i')
    (oneBlue : ∀ i j j', ¬ red i j → ¬ red i j' → j = j') :
    m*n ≤ m+n := by
  let row : Fin (m*n) → Fin m := fun q => ⟨q.val / n, (Nat.div_lt_iff_lt_mul hn).2 q.isLt⟩
  let col : Fin (m*n) → Fin n := fun q => ⟨q.val % n, Nat.mod_lt _ hn⟩
  let f : Fin (m*n) → Nat := fun q => if red (row q) (col q) then m + (col q).val else (row q).val
  have rangeF : ∀ q, f q < m+n := by
    intro q
    dsimp [f]
    split
    · have h := (col q).isLt
      omega
    · have h := (row q).isLt
      omega
  have inj : ∀ q q', f q = f q' → q = q' := by
    intro q q' heq
    have reconstruct : row q = row q' → col q = col q' → q = q' := by
      intro hr hc
      have hr' := congrArg Fin.val hr
      have hc' := congrArg Fin.val hc
      change q.val / n = q'.val / n at hr'
      change q.val % n = q'.val % n at hc'
      apply Fin.ext
      calc
        q.val = n*(q.val/n)+q.val%n := (Nat.div_add_mod _ _).symm
        _ = n*(q'.val/n)+q'.val%n := by rw [hr',hc']
        _ = q'.val := Nat.div_add_mod _ _
    by_cases h : red (row q) (col q) <;> by_cases h' : red (row q') (col q')
    · have hc : col q = col q' := by
        apply Fin.ext
        simp [f,h,h'] at heq
        omega
      have hr := oneRed (row q) (row q') (col q) h (by simpa [hc] using h')
      exact reconstruct hr hc
    · have hlt := (row q').isLt
      simp [f,h,h'] at heq
      omega
    · have hlt := (row q).isLt
      simp [f,h,h'] at heq
      omega
    · have hr : row q = row q' := by
        apply Fin.ext
        simpa [f,h,h'] using heq
      have hc := oneBlue (row q) (col q) (col q') h (by simpa [hr] using h')
      exact reconstruct hr hc
  have nd : ((List.finRange (m*n)).map f).Nodup := by
    rw [List.Nodup, List.pairwise_map]
    exact (List.nodup_finRange (m*n)).imp (fun hneq heq => hneq (inj _ _ heq))
  have sub : (List.finRange (m*n)).map f ⊆ List.range (m+n) := by
    intro x hx
    obtain ⟨q,_,hq⟩ := List.mem_map.mp hx
    rw [← hq]
    exact List.mem_range.mpr (rangeF q)
  simpa using nd.length_le_of_subset sub

theorem grid_rigidity (m n : Nat) (hm : 2 ≤ m) (hn : 2 ≤ n)
    (h : m*n ≤ m+n) : m=2 ∧ n=2 := by
  let a := m-2
  let b := n-2
  have hma : m = a+2 := by dsimp [a]; omega
  have hnb : n = b+2 := by dsimp [b]; omega
  rw [hma,hnb,Nat.add_mul,Nat.mul_add,Nat.mul_add] at h
  omega

/-- A color is the unique owner (center) of a leaf. Only leaf edges and
center--leaf incidence are relevant to the short-cycle obstruction. -/
def NoFour {L : Type} (E : L → L → Prop) : Prop :=
  ∀ a x u y : L, [a,x,u,y].Nodup → E a x → E x u → E u y → E y a → False

def NoSixThroughCenter {L C : Type} (owner : L → C) (E : L → L → Prop) : Prop :=
  ∀ a x u u' y : L, [a,x,u,u',y].Nodup → owner u = owner u' →
    E a x → E x u → E u' y → E y a → False

/-- Two length-two leaf paths from one leaf into the same foreign block
via different intermediate blocks create a 4-cycle or a 6-cycle. -/
theorem one_mark_column {L C : Type} (owner : L → C) (E : L → L → Prop)
    (sym : ∀ a b, E a b → E b a)
    (nf : NoFour E) (ns : NoSixThroughCenter owner E)
    (a x y u v : L)
    (hax : owner a ≠ owner x) (hay : owner a ≠ owner y)
    (hau : owner a ≠ owner u) (hxy : owner x ≠ owner y)
    (hxu : owner x ≠ owner u) (hyu : owner y ≠ owner u)
    (huv : owner u = owner v)
    (ax : E a x) (ay : E a y) (xu : E x u) (yv : E y v) : False := by
  have axn : a ≠ x := fun h => hax (congrArg owner h)
  have ayn : a ≠ y := fun h => hay (congrArg owner h)
  have aun : a ≠ u := fun h => hau (congrArg owner h)
  have xyn : x ≠ y := fun h => hxy (congrArg owner h)
  have xun : x ≠ u := fun h => hxu (congrArg owner h)
  have yun : y ≠ u := fun h => hyu (congrArg owner h)
  have avn : a ≠ v := fun h => hau ((congrArg owner h).trans huv.symm)
  have xvn : x ≠ v := fun h => hxu ((congrArg owner h).trans huv.symm)
  have yvn : y ≠ v := fun h => hyu ((congrArg owner h).trans huv.symm)
  by_cases he : u = v
  · subst v
    exact nf a x u y (by simp [axn,aun,ayn,xun,xyn,Ne.symm yun]) ax xu (sym _ _ yv) (sym _ _ ay)
  · exact ns a x u v y (by simp [axn,aun,avn,ayn,xun,xvn,xyn,he,Ne.symm yun,Ne.symm yvn]) huv ax xu (sym _ _ yv) (sym _ _ ay)

/-- If every port has two edges, r ports have 4 * choose(r,2)
cross-port wedges. Each neighbor can mark at most one wedge. -/
theorem two_port_count (r : Nat) (hr : 3 ≤ r) : 2*r < 2*r*(r-1) := by
  have hp : 1 < r-1 := by omega
  have hz : 0 < 2*r := by omega
  have h := Nat.mul_lt_mul_of_pos_left hp hz
  simpa using h

#print axioms grid_bound
#print axioms grid_rigidity
#print axioms one_mark_column
#print axioms two_port_count
end PortGrid104
