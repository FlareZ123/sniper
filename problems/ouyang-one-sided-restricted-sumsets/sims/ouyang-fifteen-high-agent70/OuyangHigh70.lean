import Std
set_option maxRecDepth 20000
set_option maxHeartbeats 0
namespace OuyangHigh70

def ch (s : Nat) : Nat := s*(s-1)/2
def balanced (a k : Nat) : Nat := k*ch (a/k)+(a%k)*(a/k)

theorem fullMFinite : ∀ i : Fin 12,
    balanced (15*(14+i.val)) (26+i.val) ≤ 1470 → i.val ≤ 8 := by decide

theorem fullMCap (m : Nat) (hm : 15 ≤ m ∧ m ≤ 26)
    (h : balanced (15*(m-1)) (m+11) ≤ 1470) : m ≤ 23 := by
  let i : Fin 12 := ⟨m-15, by omega⟩
  have he : 14+i.val=m-1 := by simp [i]; omega
  have hf : 26+i.val=m+11 := by simp [i]; omega
  have hi := fullMFinite i (by rwa [he,hf])
  simp [i] at hi
  omega

theorem noFullFinite : ∀ i : Fin 10, 168 < (3+i.val)*(59-i.val) := by decide

theorem noFullMCap (m p : Nat) (hm : 15 ≤ m ∧ m ≤ 26) (hp : 101 ≤ p)
    (h : (m-14)*(p-m-25) ≤ 168) : m ≤ 16 := by
  by_cases hs : m ≤ 16
  · exact hs
  · let i : Fin 10 := ⟨m-17, by omega⟩
    have he : 3+i.val=m-14 := by simp [i]; omega
    have hf : 59-i.val=101-m-25 := by simp [i]; omega
    have hv : 168 < (m-14)*(101-m-25) := by simpa only [he,hf] using noFullFinite i
    have hmono : (m-14)*(101-m-25) ≤ (m-14)*(p-m-25) := Nat.mul_le_mul_left _ (by omega)
    omega

theorem noFullM16PrimeBound (p : Nat) (h : 2*(p-41) ≤ 168) : p ≤ 125 := by omega

theorem support25 (r : Nat) (h : 26+26*r ≤ 676) : r ≤ 25 := by omega

-- A block of g+1 sites is fully within the charged radius g.
-- q full blocks and a final remainder block of occupied count t.
def blockCost (g t : Nat) : Nat := 2*(balanced (15-t) (27/(g+1)) + ch t)
def residueCost (g : Nat) : Nat := if 13 ≤ g then 15*(g-12) else 0
def edgeCost (g : Nat) : Nat := if g=1 then 3 else 0

def lineCheck (g t : Nat) : Prop :=
  t ≤ 27%(g+1) → 95*g ≤ 17*max (max (blockCost g t) (residueCost g)) (edgeCost g)+44
instance (g t : Nat) : Decidable (lineCheck g t) := by unfold lineCheck; infer_instance

theorem finiteGapLine : ∀ (i : Fin 25) (t : Fin 16), lineCheck (i.val+1) t.val := by decide

theorem literalGapLine (g t F : Nat) (hg : 1 ≤ g ∧ g ≤ 25)
    (ht : t ≤ 15 ∧ t ≤ 27%(g+1))
    (hb : blockCost g t ≤ F) (hr : residueCost g ≤ F) (he : edgeCost g ≤ F) :
    95*g ≤ 17*F+44 := by
  let i : Fin 25 := ⟨g-1, by omega⟩
  let j : Fin 16 := ⟨t, by omega⟩
  have hgi : i.val+1=g := by simp [i]; omega
  have hj : j.val=t := rfl
  have h := finiteGapLine i j
  unfold lineCheck at h
  rw [hgi,hj] at h
  have hh := h ht.2
  have hmax : max (max (blockCost g t) (residueCost g)) (edgeCost g) ≤ F :=
    Nat.max_le.mpr ⟨Nat.max_le.mpr ⟨hb,hr⟩,he⟩
  have hm := Nat.mul_le_mul_left 17 hmax
  omega

-- A list of actual positive gap lengths and associated nonnegative costs.
theorem sumGapLine (xs : List (Nat × Nat))
    (h : ∀ x ∈ xs, 95*x.1 ≤ 17*x.2+44) :
    95*(xs.map Prod.fst).sum ≤ 17*(xs.map Prod.snd).sum+44*xs.length := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hb := ih (fun x hx => h x (by simp [hx]))
    simp only [List.map_cons,List.sum_cons,List.length_cons]
    omega

theorem shortSpanPrime98 (xs : List (Nat × Nat)) (m p : Nat)
    (h : ∀ x ∈ xs, 95*x.1 ≤ 17*x.2+44)
    (hk : xs.length ≤ 13) (hc : (xs.map Prod.snd).sum ≤ 390)
    (hm : m ≤ 23) (hp : p=m+(xs.map Prod.fst).sum) : p ≤ 98 := by
  have hsum := sumGapLine xs h
  omega

-- Integer determinant cutoff once a strict rank drop is established in the
-- run-compressed signed-difference equality matrix. No rank theorem is assumed here.
theorem rankCutoff : ∀ w : Fin 15, 8 ≤ w.val → w.val*2^(15-w.val) ≤ 1024 := by decide

#print axioms fullMCap
#print axioms noFullMCap
#print axioms noFullM16PrimeBound
#print axioms support25
#print axioms finiteGapLine
#print axioms literalGapLine
#print axioms shortSpanPrime98
#print axioms rankCutoff
end OuyangHigh70
