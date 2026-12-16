import Std

set_option warningAsError true
set_option linter.unusedSimpArgs false

namespace FullereneTube104

/-- Layer 0 and k+2 are pentagons; layers 1..k+1 are decagons.
    Vertices are indexed by (layer, cyclic coordinate). -/
abbrev Vertex := Nat × Nat

def width (k l : Nat) : Nat := if l = 0 ∨ l = k+2 then 5 else 10

def valid (k : Nat) (v : Vertex) : Prop := v.1 ≤ k+2 ∧ v.2 < width k v.1

def cw (k : Nat) (v : Vertex) : Vertex := (v.1, (v.2+1) % width k v.1)
def ccw (k : Nat) (v : Vertex) : Vertex := (v.1, (v.2 + width k v.1 - 1) % width k v.1)

/-- Consecutive decagons are joined along the alternating parity of the
    lower layer. Terminal pentagon spokes use the remaining parity. -/
def spoke (k : Nat) (v : Vertex) : Vertex :=
  if v.1 = 0 then (1,2*v.2)
  else if v.1 = k+2 then (k+1, 2*v.2 + (k+1)%2)
  else if v.2%2 = (v.1-1)%2 then
    if v.1 = 1 then (0,v.2/2) else (v.1-1,v.2)
  else if v.1 = k+1 then (k+2,v.2/2) else (v.1+1,v.2)

theorem width_pos (k l : Nat) : 0 < width k l := by
  unfold width; split <;> omega

theorem cw_valid (k : Nat) (v : Vertex) (hv : valid k v) : valid k (cw k v) := by
  exact ⟨hv.1, Nat.mod_lt _ (width_pos _ _)⟩

theorem ccw_valid (k : Nat) (v : Vertex) (hv : valid k v) : valid k (ccw k v) := by
  exact ⟨hv.1, Nat.mod_lt _ (width_pos _ _)⟩

theorem ring_inverse (k : Nat) (v : Vertex) (hv : valid k v) :
    cw k (ccw k v) = v ∧ ccw k (cw k v) = v := by
  rcases v with ⟨l,t⟩
  simp only [valid] at hv
  simp only [cw, ccw, Prod.mk.injEq, true_and]
  unfold width at *
  split at hv <;> simp_all <;> omega

theorem ring_distinct (k : Nat) (v : Vertex) (hv : valid k v) :
    cw k v ≠ v ∧ ccw k v ≠ v ∧ cw k v ≠ ccw k v := by
  rcases v with ⟨l,t⟩
  simp only [valid] at hv
  simp only [cw, ccw, Ne, Prod.mk.injEq, true_and]
  unfold width at *
  split at hv <;> simp_all <;> omega

/-- Generic involution and valid endpoint property: this is not a finite
    check at selected tube lengths. -/
theorem spoke_valid_involutive (k l t : Nat) (hv : valid k (l,t)) :
    valid k (spoke k (l,t)) ∧ spoke k (spoke k (l,t)) = (l,t) := by
  simp only [valid, Prod.fst, Prod.snd] at hv
  unfold width at hv
  by_cases h0 : l = 0
  · subst l
    simp [spoke, valid, width] at hv ⊢
    omega
  by_cases hlast : l = k+2
  · subst l
    simp [spoke, valid, width] at hv ⊢
    split <;> simp_all <;> omega
  have hw : ¬ (l = 0 ∨ l = k+2) := by omega
  simp [hw] at hv
  by_cases hin : t%2 = (l-1)%2
  · by_cases hfirst : l = 1
    · subst l
      simp [spoke, valid, width, hin] at hv ⊢
      omega
    · have hp0 : l-1 ≠ 0 := by omega
      have hplast : l-1 ≠ k+2 := by omega
      have hpfirst : l-1 ≠ k+1 := by omega
      have hflip : t%2 ≠ (l-1-1)%2 := by omega
      simp [spoke, h0, hlast, hin, hfirst, valid, width, hp0, hplast, hpfirst, hflip]
      split <;> simp_all <;> omega
  · by_cases hfinal : l = k+1
    · subst l
      simp [spoke, valid, width, hin] at hv ⊢
      split <;> simp_all <;> omega
    · have hn0 : l+1 ≠ 0 := by omega
      have hnlast : l+1 ≠ k+2 := by omega
      have hnfirst : l+1 ≠ 1 := by omega
      have hflip : t%2 = (l+1-1)%2 := by omega
      simp [spoke, h0, hlast, hin, hfinal, valid, width, hn0, hnlast, hnfirst, hflip]
      split <;> simp_all <;> omega

theorem spoke_layer_ne (k l t : Nat) (hv : valid k (l,t)) :
    (spoke k (l,t)).1 ≠ l := by
  have hbound := hv.1
  by_cases h0 : l = 0
  · rw [show spoke k (l,t) = (1,2*t) by simp [spoke,h0]]
    change 1 ≠ l
    omega
  by_cases hlast : l = k+2
  · rw [show spoke k (l,t) = (k+1, 2*t+(k+1)%2) by simp [spoke,h0,hlast]]
    change k+1 ≠ l
    omega
  by_cases hin : t%2 = (l-1)%2
  · by_cases hf : l = 1
    · rw [show spoke k (l,t) = (0,t/2) by simp [spoke,h0,hlast,hin,hf]]
      change 0 ≠ l
      omega
    · rw [show spoke k (l,t) = (l-1,t) by simp [spoke,h0,hlast,hin,hf]]
      change l-1 ≠ l
      omega
  · by_cases hf : l = k+1
    · rw [show spoke k (l,t) = (k+2,t/2) by simp [spoke,h0,hlast,hin,hf] <;> omega]
      change k+2 ≠ l
      omega
    · rw [show spoke k (l,t) = (l+1,t) by simp [spoke,h0,hlast,hin,hf]]
      change l+1 ≠ l
      omega

/-- Every vertex has three distinct valid non-self neighbors, and all
    three adjacencies are reciprocal (cubic simple undirected graph). -/
theorem cubic_local (k l t : Nat) (hv : valid k (l,t)) :
    let v := (l,t)
    let a := cw k v
    let b := ccw k v
    let c := spoke k v
    valid k a ∧ valid k b ∧ valid k c ∧
    a ≠ v ∧ b ≠ v ∧ c ≠ v ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c ∧
    ccw k a = v ∧ cw k b = v ∧ spoke k c = v := by
  have h := ring_inverse k (l,t) hv
  have hd := ring_distinct k (l,t) hv
  have hs := spoke_valid_involutive k l t hv
  have hl := spoke_layer_ne k l t hv
  have hsne : spoke k (l,t) ≠ (l,t) := by
    intro e; exact hl (congrArg Prod.fst e)
  have h1 : cw k (l,t) ≠ spoke k (l,t) := by
    intro e; exact hl (congrArg Prod.fst e).symm
  have h2 : ccw k (l,t) ≠ spoke k (l,t) := by
    intro e; exact hl (congrArg Prod.fst e).symm
  exact ⟨cw_valid k _ hv, ccw_valid k _ hv, hs.1, hd.1, hd.2.1, hsne, hd.2.2, h1, h2, h.2, h.1, hs.2⟩

/-- A decagon always has a surviving edge after removal of two vertices.
    The endpoints have opposite parity, so this edge connects the two
    neighboring layers through their matching spokes. -/
theorem surviving_bridge : ∀ a b : Fin 10,
    ∃ i j : Fin 10, j.val = (i.val+1)%10 ∧ i.val%2 ≠ j.val%2 ∧
      i ≠ a ∧ i ≠ b ∧ j ≠ a ∧ j ≠ b := by decide

/-- Each coordinate of either adjacent ring is at most one ring step
    from a spoke of the required parity. Together with the diameter-five
    decagon this gives a radius-seven band witness. -/
def cyclicDist (a b : Nat) : Nat := min ((a+10-b)%10) ((b+10-a)%10)

theorem decagon_diameter : ∀ a b : Fin 10, cyclicDist a.val b.val ≤ 5 := by decide

theorem band_radius_seven : ∀ root target : Fin 10, ∀ parity : Fin 2,
    ∃ q : Fin 10, q.val%2 = parity.val ∧ cyclicDist q.val target.val ≤ 1 ∧
      cyclicDist root.val q.val + 1 + cyclicDist q.val target.val ≤ 7 := by decide

/-- The four attachments used in the planar Jordan-arc argument are
    alternating, independently of which side has the even spokes. -/
theorem alternating_attachments : ∀ parity : Fin 2,
    ∃ a b c d : Fin 10, a.val < b.val ∧ b.val < c.val ∧ c.val < d.val ∧
      a.val%2 = parity.val ∧ c.val%2 = parity.val ∧
      b.val%2 ≠ parity.val ∧ d.val%2 ≠ parity.val := by decide

theorem exact_order (k : Nat) : 5 + 10*(k+1) + 5 = 10*(k+2) := by omega

#print axioms ring_inverse
#print axioms ring_distinct
#print axioms spoke_valid_involutive
#print axioms spoke_layer_ne
#print axioms cubic_local
#print axioms surviving_bridge
#print axioms decagon_diameter
#print axioms band_radius_seven
#print axioms alternating_attachments
#print axioms exact_order

end FullereneTube104
