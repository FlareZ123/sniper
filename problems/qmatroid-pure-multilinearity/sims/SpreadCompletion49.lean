import Std

namespace SpreadCompletion49

local infixl:65 " ⊻₍₂₎ " => Bool.xor

-- A tensor coordinate of an affine binary plane is independent of its base point.
theorem affineTensor (a b u v x y : Bool) :
    ((a && b) ⊻₍₂₎ ((a ⊻₍₂₎ u) && (b ⊻₍₂₎ v)) ⊻₍₂₎
      ((a ⊻₍₂₎ x) && (b ⊻₍₂₎ y)) ⊻₍₂₎
      ((a ⊻₍₂₎ u ⊻₍₂₎ x) && (b ⊻₍₂₎ v ⊻₍₂₎ y))) =
      ((u && y) ⊻₍₂₎ (x && v)) := by
  cases a <;> cases b <;> cases u <;> cases v <;> cases x <;> cases y <;> decide

theorem affineSum (a u v : Bool) :
    a ⊻₍₂₎ (a ⊻₍₂₎ u) ⊻₍₂₎ (a ⊻₍₂₎ v) ⊻₍₂₎ (a ⊻₍₂₎ u ⊻₍₂₎ v) = false := by
  cases a <;> cases u <;> cases v <;> decide

-- Independent binary vectors are recovered from their alternating tensor's columns.
def tensor {ι : Type} (u v : ι → Bool) (i j : ι) : Bool :=
  (u i && v j) ⊻₍₂₎ (v i && u j)

def inPlane {ι : Type} (u v w : ι → Bool) : Prop :=
  ∃ a b : Bool, ∀ i, w i = ((a && u i) ⊻₍₂₎ (b && v i))

theorem tensorColumn {ι : Type} (u v : ι → Bool) (j : ι) :
    inPlane u v (fun i => tensor u v i j) := by
  refine ⟨v j, u j, ?_⟩
  intro i
  unfold tensor
  simp only [Bool.and_comm (u i), Bool.and_comm (v i)]

theorem coordRecover (ui vi uj vj uk vk : Bool)
    (h : ((uj && vk) ⊻₍₂₎ (vj && uk)) = true) :
    ui = ((uj && ((ui && vk) ⊻₍₂₎ (vi && uk))) ⊻₍₂₎
      (uk && ((ui && vj) ⊻₍₂₎ (vi && uj)))) := by
  cases ui <;> cases vi <;> cases uj <;> cases vj <;> cases uk <;> cases vk <;> simp_all

theorem coordCombine (a b ri si rj sj rk sk : Bool) :
    ((a && ((ri && sk) ⊻₍₂₎ (si && rk))) ⊻₍₂₎
      (b && ((ri && sj) ⊻₍₂₎ (si && rj)))) =
    ((((a && sk) ⊻₍₂₎ (b && sj)) && ri) ⊻₍₂₎
     (((a && rk) ⊻₍₂₎ (b && rj)) && si)) := by
  cases a <;> cases b <;> cases ri <;> cases si <;> cases rj <;> cases sj <;>
    cases rk <;> cases sk <;> decide

theorem recoverFirst {ι : Type} (u v r s : ι → Bool) (j k : ι)
    (hdet : tensor u v j k = true)
    (heq : ∀ i l, tensor u v i l = tensor r s i l) :
    inPlane r s u := by
  refine ⟨(u j && s k) ⊻₍₂₎ (u k && s j),
    (u j && r k) ⊻₍₂₎ (u k && r j), ?_⟩
  intro i
  have h := coordRecover (u i) (v i) (u j) (v j) (u k) (v k) hdet
  change u i = ((u j && tensor u v i k) ⊻₍₂₎ (u k && tensor u v i j)) at h
  rw [h, heq i k, heq i j]
  exact coordCombine (u j) (u k) (r i) (s i) (r j) (s j) (r k) (s k)

theorem recoverSecond {ι : Type} (u v r s : ι → Bool) (j k : ι)
    (hdet : tensor u v j k = true)
    (heq : ∀ i l, tensor u v i l = tensor r s i l) :
    inPlane r s v := by
  apply recoverFirst v u r s j k
  · unfold tensor at hdet ⊢
    rw [Bool.xor_comm]
    exact hdet
  · intro i l
    unfold tensor
    rw [Bool.xor_comm]
    exact heq i l

-- Covering by two kernels implies one kernel is the whole additive domain.
-- No finiteness hypothesis or enumeration is required.
theorem twoKernels {V W : Type} [Add V] [Add W] [Zero W]
    (f g : V → W)
    (hf : ∀ x y, f (x+y) = f x + f y)
    (hg : ∀ x y, g (x+y) = g x + g y)
    (hzl : ∀ w : W, 0 + w = w)
    (hzr : ∀ w : W, w + 0 = w)
    (h : ∀ x, f x = 0 ∨ g x = 0) :
    (∀ x, f x = 0) ∨ (∀ x, g x = 0) := by
  classical
  by_cases hF : ∀ x, f x = 0
  · exact Or.inl hF
  · right
    by_cases hG : ∀ x, g x = 0
    · exact hG
    · exfalso
      have ⟨x, hx⟩ := Classical.not_forall.mp hF
      have ⟨y, hy⟩ := Classical.not_forall.mp hG
      have hxg := (h x).resolve_left hx
      have hyf := (h y).resolve_right hy
      have hfx : f (x+y) = f x := by rw [hf, hyf, hzr]
      have hgy : g (x+y) = g y := by rw [hg, hxg, hzl]
      rcases h (x+y) with h0 | h0
      · exact hx (hfx ▸ h0)
      · exact hy (hgy ▸ h0)

-- Exponents surviving the quadratic-field moment must be (1,1) coordinatewise.
theorem exponentPair (pairs : List (Nat × Nat))
    (h : ∀ p ∈ pairs, p.1 + 2*p.2 = 3)
    (hs : (pairs.map Prod.snd).sum = pairs.length) :
    ∀ p ∈ pairs, p.1 = 1 ∧ p.2 = 1 := by
  have hle : ∀ p ∈ pairs, p.2 ≤ 1 := by
    intro p hp
    have := h p hp
    omega
  have sumLe : ∀ l : List (Nat × Nat), (∀ p ∈ l, p.2 ≤ 1) →
      (l.map Prod.snd).sum ≤ l.length := by
    intro l
    induction l with
    | nil => simp
    | cons a l ih =>
      intro hl
      have ha := hl a (by simp)
      have ht := ih (fun p hp => hl p (by simp [hp]))
      simp only [List.map_cons, List.sum_cons, List.length_cons]
      omega
  have aux : ∀ l : List (Nat × Nat), (∀ p ∈ l, p.2 ≤ 1) →
      (l.map Prod.snd).sum = l.length → ∀ p ∈ l, p.2 = 1 := by
    intro l
    induction l with
    | nil => simp
    | cons a l ih =>
      intro hl hsum p hp
      have ha := hl a (by simp)
      have htl : ∀ p ∈ l, p.2 ≤ 1 := fun p hp => hl p (by simp [hp])
      have ht := sumLe l htl
      simp only [List.map_cons, List.sum_cons, List.length_cons] at hsum
      have ha1 : a.2 = 1 := by omega
      have hsum' : (l.map Prod.snd).sum = l.length := by omega
      rcases List.mem_cons.mp hp with he | hp
      · simpa [he] using ha1
      · exact ih htl hsum' p hp
  intro p hp
  have hb := aux pairs hle hs p hp
  have ha := h p hp
  exact ⟨by omega, hb⟩

theorem bruckBound (n : Nat) (hn : 7 ≤ n) : 81 < 2^n := by
  have h := Nat.pow_le_pow_right (by decide : 0 < 2) hn
  omega

#print axioms affineTensor
#print axioms affineSum
#print axioms recoverFirst
#print axioms recoverSecond
#print axioms twoKernels
#print axioms exponentPair
#print axioms bruckBound

end SpreadCompletion49
