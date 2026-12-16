import Std

namespace ParityFlow6

-- A prefix walk in the unit band must alternate its signs.
def Walk (lo hi : Int) : Int -> List Int -> Int -> Prop
  | s, [], t => lo <= s ∧ s <= hi ∧ t = s
  | s, z :: zs, t => lo <= s ∧ s <= hi ∧ (z = 1 ∨ z = -1) ∧ Walk lo hi (s + z) zs t

def Alternates : Int -> List Int -> Prop
  | _, [] => True
  | s, z :: zs => z = s ∧ Alternates (-s) zs

theorem walk_unit_alternates (zs : List Int) (s t : Int)
    (h : Walk 0 1 s zs t) : Alternates (1 - 2*s) zs := by
  induction zs generalizing s with
  | nil => simp [Alternates]
  | cons z zs ih =>
    rcases h with ⟨hl,hu,hz,hw⟩
    have hnext : 0 <= s+z ∧ s+z <= 1 := by
      cases zs <;> simp only [Walk] at hw <;> exact ⟨hw.1,hw.2.1⟩
    have hz' : z = 1-2*s := by omega
    simp only [Alternates]
    refine ⟨hz', ?_⟩
    have heq : -(1-2*s) = 1-2*(s+z) := by omega
    rw [heq]
    exact ih (s+z) hw

theorem walk_unit_length (zs : List Int) (s t : Int)
    (h : Walk 0 1 s zs t) : (zs.length : Int) % 2 = (t-s) % 2 := by
  induction zs generalizing s with
  | nil => simp [Walk] at h; simp [h.2.2]
  | cons z zs ih =>
    rcases h with ⟨_,_,hz,hw⟩
    have h1 := ih (s+z) hw
    simp only [List.length_cons, Int.natCast_succ]
    omega

-- The balanced narrow-band model has consecutive opposite-sign pairs.
def Paired : List Int -> Prop
  | [] => True
  | [_] => False
  | x :: y :: zs => (x=1 ∨ x= -1) ∧ y = -x ∧ Paired zs

theorem narrow_balanced_pairs : (zs : List Int) -> Walk (-1) 1 0 zs 0 -> Paired zs
  | [], _ => by simp [Paired]
  | [z], h => by simp [Walk,Paired] at h ⊢; omega
  | x :: y :: zs, h => by
    rcases h with ⟨_,_,hx,_,_,hy,hw⟩
    have hb : -1 <= 0+x+y ∧ 0+x+y <= 1 := by
      cases zs <;> simp only [Walk] at hw <;> exact ⟨hw.1,hw.2.1⟩
    have hxy : y = -x := by omega
    simp only [Paired]
    refine ⟨hx,hxy,narrow_balanced_pairs zs ?_⟩
    have hs : 0+x+y=0 := by omega
    simpa only [hs] using hw

-- Positive aggregate and negative complement are exactly the indicated band.
theorem aggregate_band (S U a b : Int) :
    (0 <= U ∧ U <= a ∧ -b <= S-U ∧ S-U <= 0) ↔
    (max 0 S <= U ∧ U <= min a (S+b)) := by
  omega

theorem residual_bounds (f g h : Nat) (hh : 0 < h)
    (hf : f <= h) (hg : g <= 1) (hg' : g <= f)
    (hs : f=h -> g=1) : f-g <= h-1 := by omega

theorem singleton_shift (S J b : Int) (hS : 0 <= S ∧ S <= 1)
    (hJ : 0 <= J ∧ J <= b) : 0 <= S+J ∧ S+J <= b+1 := by omega

theorem absorber_shift (S T : Int) (hS : 0 <= S ∧ S <= 1)
    (hT : -1 <= T ∧ T <= 0) : 0 <= S-T ∧ S-T <= 2 := by omega

theorem absorber_balanced (S T : Int) (hS : 0 <= S ∧ S <= 1)
    (hT : 0 <= T ∧ T <= 1) : -1 <= S-T ∧ S-T <= 1 := by omega

-- A Boolean path with equal endpoints has an even number of changes.
def changesFrom : Bool -> List Bool -> Nat
  | _, [] => 0
  | b, c::cs => (if b=c then 0 else 1) + changesFrom c cs

def lastFrom : Bool -> List Bool -> Bool
  | b, [] => b
  | _, c::cs => lastFrom c cs

theorem changes_parity (cs : List Bool) (b : Bool) :
    changesFrom b cs % 2 = (if b=lastFrom b cs then 0 else 1) := by
  induction cs generalizing b with
  | nil => simp [changesFrom,lastFrom]
  | cons c cs ih =>
    simp only [changesFrom,lastFrom]
    have h := ih c
    cases b <;> cases c <;> simp at h ⊢ <;>
      split at h <;> simp_all <;> omega

theorem changes_zero (cs : List Bool) (b : Bool)
    (h : changesFrom b cs=0) : ∀ c ∈ cs, c=b := by
  induction cs generalizing b with
  | nil => simp
  | cons c cs ih =>
    simp only [changesFrom] at h
    have hc : b=c := by split at h <;> omega
    have hrest : changesFrom c cs=0 := by simp [hc] at h; exact h
    intro d hd
    simp only [List.mem_cons] at hd
    rcases hd with hd|hd
    · simpa [hc] using hd
    · exact (ih c hrest d hd).trans hc.symm

-- Cut arithmetic: internal pair edges and label edges are singly directed,
-- while interpair path edges occur in both directions.  When both blue
-- endpoints are inside and both red endpoints outside, the path crossing
-- counts are even.  The last three assumptions express consistency of label
-- copies in the zero-label-crossing case and the all-label-crossing case.
theorem balanced_cut_four (ri rb bi bb l m : Nat)
    (hr : (ri+rb)%2=0) (hb : (bi+bb)%2=0) (hm : 4<=m)
    (h0 : ri+rb=0 -> bi+bb=0 -> l=m)
    (hr0 : ri+rb=0 -> l=0 -> False)
    (hb0 : bi+bb=0 -> l=0 -> False) :
    4 <= ri+bi+2*rb+2*bb+l ∨ (ri+bi+2*rb+2*bb+l)%2=1 := by
  by_cases h4 : 4 <= ri+bi+2*rb+2*bb+l
  · exact Or.inl h4
  right
  by_cases ho : (ri+bi+2*rb+2*bb+l)%2=1
  · exact ho
  exfalso
  have ht : ri+bi+2*rb+2*bb+l<=2 := by omega
  by_cases hrr : ri+rb=0
  · by_cases hbb : bi+bb=0
    · have h := h0 hrr hbb; omega
    · have hl : l=0 := by omega
      exact hr0 hrr hl
  · have hbb : bi+bb=0 := by omega
    have hl : l=0 := by omega
    exact hb0 hbb hl

#print axioms walk_unit_alternates
#print axioms walk_unit_length
#print axioms narrow_balanced_pairs
#print axioms aggregate_band
#print axioms residual_bounds
#print axioms singleton_shift
#print axioms absorber_shift
#print axioms absorber_balanced
#print axioms changes_parity
#print axioms changes_zero
#print axioms balanced_cut_four

end ParityFlow6
