import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace CostFourAgent7

abbrev V := Fin 32

def connections : List V := [1,4,5,6,11,13,15,16,19,23,26,27,28,29]
def adj (u v : V) : Bool := connections.contains (Fin.xor u v)
def vertices : List V := List.finRange 32
def cn (v : V) : Nat := vertices.countP (fun w => adj 0 w && adj v w)

def cnTable : List Nat := [14,6,4,4,6,2,6,8,4,6,8,8,6,6,6,4,4,8,6,4,4,6,10,6,8,4,6,6,8,6,6,6]
def cnFast (v : V) : Nat := cnTable[v.val]!
theorem cn_table : ∀ v : V, cn v = cnFast v := by decide

def sig1 (v : V) := (v == 0, adj 0 v, cnFast v)
def anchors2 : List V := [0,5,22]
def sig2 (v : V) := (sig1 v, anchors2.map (adj v))
def anchors3 : List V := [0,1,4,5,9,10,11,12,15,18,22,24,25,26,28]
def sig3 (v : V) := (sig1 v, anchors3.map (adj v))

theorem xor_val (u v : V) : (Fin.xor u v).val = (u.val ^^^ v.val) :=
  Fin.xor_val_of_two_pow (w := 5) u v

theorem translation_preserves (t u v : V) : adj (Fin.xor t u) (Fin.xor t v) = adj u v := by
  have h : Fin.xor (Fin.xor t u) (Fin.xor t v) = Fin.xor u v := by
    apply Fin.ext
    simp only [xor_val]
    rw [Nat.xor_assoc t.val u.val (t.val ^^^ v.val), ← Nat.xor_assoc u.val t.val v.val,
      Nat.xor_comm u.val t.val, Nat.xor_assoc t.val u.val v.val,
      ← Nat.xor_assoc t.val t.val (u.val ^^^ v.val), Nat.xor_self, Nat.zero_xor]
  simp [adj, h]

theorem xor_inverse (t u : V) : Fin.xor t (Fin.xor t u) = u := by
  apply Fin.ext
  simp only [xor_val, ← Nat.xor_assoc, Nat.xor_self, Nat.zero_xor]

theorem xor_zero (t : V) : Fin.xor t t = 0 := by
  apply Fin.ext
  simp [xor_val, Nat.xor_self]

theorem xor_right_zero (t : V) : Fin.xor t 0 = t := by
  apply Fin.ext
  simp [xor_val]

theorem signature1_unique : ∀ x y : V, x ∈ anchors2 → sig1 x = sig1 y → x = y := by decide

theorem signature2_unique : ∀ x y : V, x ∈ anchors3 → sig2 x = sig2 y → x = y := by decide

theorem signature3_unique : ∀ x y : V, sig3 x = sig3 y → x = y := by decide

theorem vertices_perm (f : V → V) (inj : ∀ x y, f x = f y → x = y)
    (surj : ∀ y, ∃ x, f x = y) : (vertices.map f).Perm vertices := by
  have hn : (vertices.map f).Nodup := by
    change List.Pairwise (fun a b => a ≠ b) (vertices.map f)
    rw [List.pairwise_map]
    apply List.Pairwise.imp (R := fun a b : V => a ≠ b) (fun h he => h (inj _ _ he))
    exact List.nodup_finRange 32
  apply (List.perm_ext_iff_of_nodup hn (List.nodup_finRange 32)).mpr
  intro a
  constructor
  · intro _
    exact List.mem_finRange a
  · intro _
    obtain ⟨x,hx⟩ := surj a
    exact List.mem_map.mpr ⟨x,List.mem_finRange x,hx⟩

theorem cn_invariant (f : V → V) (inj : ∀ x y, f x = f y → x = y)
    (surj : ∀ y, ∃ x, f x = y) (h0 : f 0 = 0)
    (pres : ∀ x y, adj (f x) (f y) = adj x y) (v : V) : cn (f v) = cn v := by
  unfold cn
  rw [← (vertices_perm f inj surj).countP_eq (fun w => adj 0 w && adj (f v) w)]
  rw [List.countP_map]
  apply List.countP_congr
  intro w _
  simp only [Function.comp_apply]
  have he : adj 0 (f w) = adj 0 w := by simpa only [h0] using pres 0 w
  rw [he, pres]

theorem rooted_rigid (f : V → V) (inj : ∀ x y, f x = f y → x = y)
    (surj : ∀ y, ∃ x, f x = y) (h0 : f 0 = 0)
    (pres : ∀ x y, adj (f x) (f y) = adj x y) : ∀ v, f v = v := by
  have h1 : ∀ v, sig1 (f v) = sig1 v := by
    intro v
    have hb : (f v == 0) = (v == 0) := by
      by_cases hv : v = 0
      · simp [hv, h0]
      · have hf : f v ≠ 0 := fun h => hv (inj _ _ (h.trans h0.symm))
        rw [beq_eq_false_iff_ne.mpr hf, beq_eq_false_iff_ne.mpr hv]
    have ha : adj 0 (f v) = adj 0 v := by simpa only [h0] using pres 0 v
    simp only [sig1, hb, ha, ← cn_table, cn_invariant f inj surj h0 pres]
  have fix2 : ∀ v ∈ anchors2, f v = v := by
    intro v hv
    exact (signature1_unique v (f v) hv (h1 v).symm).symm
  have h2 : ∀ v, sig2 (f v) = sig2 v := by
    intro v
    unfold sig2
    rw [h1]
    congr 1
    apply List.map_congr_left
    intro a ha
    simpa only [fix2 a ha] using pres v a
  have fix3 : ∀ v ∈ anchors3, f v = v := by
    intro v hv
    exact (signature2_unique v (f v) hv (h2 v).symm).symm
  have h3 : ∀ v, sig3 (f v) = sig3 v := by
    intro v
    unfold sig3
    rw [h1]
    congr 1
    apply List.map_congr_left
    intro a ha
    simpa only [fix3 a ha] using pres v a
  intro v
  exact signature3_unique (f v) v (h3 v)

theorem all_automorphisms_translation (f : V → V) (inj : ∀ x y, f x = f y → x = y)
    (surj : ∀ y, ∃ x, f x = y) (pres : ∀ x y, adj (f x) (f y) = adj x y) :
    ∀ v, f v = Fin.xor (f 0) v := by
  let g : V → V := fun x => Fin.xor (f 0) (f x)
  have gi : ∀ x y, g x = g y → x = y := by
    intro x y he
    apply inj x y
    have h := congrArg (Fin.xor (f 0)) he
    simpa [g,xor_inverse] using h
  have gs : ∀ y, ∃ x, g x = y := by
    intro y
    obtain ⟨x,hx⟩ := surj (Fin.xor (f 0) y)
    exact ⟨x, by simp [g,hx,xor_inverse]⟩
  have g0 : g 0 = 0 := xor_zero (f 0)
  have gp : ∀ x y, adj (g x) (g y) = adj x y := by
    intro x y
    simp [g,translation_preserves,pres]
  intro v
  have h := congrArg (Fin.xor (f 0)) (rooted_rigid g gi gs g0 gp v)
  simpa [g,xor_inverse] using h

#print axioms rooted_rigid
#print axioms all_automorphisms_translation
end CostFourAgent7
