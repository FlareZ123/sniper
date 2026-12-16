import Std

namespace SquareQuotient84

/- The exact two-copy quotient in the parity-switch case. -/
abbrev G10 := Fin 2 × Fin 5

def core (a k y : Fin 5) : Prop :=
  y = 0 ∨ y = a ∨ y = k*a ∨ y = a+k*a

instance (a k y : Fin 5) : Decidable (core a k y) :=
  inferInstanceAs (Decidable (y = 0 ∨ y = a ∨ y = k*a ∨ y = a+k*a))

def missing (a k : Fin 5) : Fin 5 := 3*(a+k*a)

def first (a k v : Fin 5) (x : G10) : Prop :=
  (x.1 = 0 ∧ core a k x.2) ∨ (x.1 = 1 ∧ x.2 = v)

def second (a k v : Fin 5) (x : G10) : Prop :=
  let t := v - missing a k
  (x.1 = 1 ∧ core a k (x.2-t)) ∨ (x.1 = 0 ∧ x.2 = t+(a+k*a-v))

instance (a k v : Fin 5) (x : G10) : Decidable (first a k v x) := by
  unfold first; infer_instance
instance (a k v : Fin 5) (x : G10) : Decidable (second a k v x) := by
  unfold second; infer_instance

set_option maxHeartbeats 0 in
theorem ten_cell_partition : ∀ a k v : Fin 5, a ≠ 0 → (k=2 ∨ k=3) →
    ∀ x : Fin 2, ∀ y : Fin 5,
      (first a k v (x,y) ∨ second a k v (x,y)) ∧
      ¬ (first a k v (x,y) ∧ second a k v (x,y)) := by decide

/- Abstract fiber/star assembly for the other two cases.
   No finiteness hypothesis is used on the block or point space. -/
section Star
variable {X B : Type}

def offset (donor : B → Fin 4 → B) (c : B) (k : Fin 5) : B :=
  if h : k.val < 4 then donor c ⟨k.val,h⟩ else c

def arm (j : Fin 4) : Fin 5 := ⟨j.val, by omega⟩
def hub : Fin 5 := ⟨4, by decide⟩

theorem off_arm (donor : B → Fin 4 → B) (c : B) (j : Fin 4) :
    offset donor c (arm j) = donor c j := by
  unfold offset arm
  simp

theorem off_hub (donor : B → Fin 4 → B) (c : B) : offset donor c hub = c := by
  unfold offset
  have h : ¬ hub.val < 4 := by decide
  rw [dite_eq_right h]

theorem arm_ne_hub (j : Fin 4) : arm j ≠ hub := by
  intro h
  have h' := congrArg Fin.val h
  simp [arm,hub] at h'
  omega

theorem arm_injective (i j : Fin 4) (h : arm i = arm j) : i=j := by
  apply Fin.ext
  exact congrArg (fun (z : Fin 5) => z.val) h

def tile (fiber : X → B) (donor : B → Fin 4 → B) (hit : B → Fin 4 → X)
    (c : B) (j : Fin 4) (x : X) : Prop := fiber x = donor c j ∨ x = hit c j

theorem star_partition (fiber : X → B) (donor : B → Fin 4 → B)
    (hit : B → Fin 4 → X) (C : B → Prop)
    (hstar : ∀ b : B, ∃ c : B, ∃ k : Fin 5, C c ∧ b = offset donor c k ∧
      ∀ c' : B, ∀ k' : Fin 5, C c' → b = offset donor c' k' → c'=c ∧ k'=k)
    (hhit : ∀ c : B, C c → ∀ j : Fin 4, fiber (hit c j) = c)
    (hcover : ∀ c : B, C c → ∀ x : X, fiber x=c →
      ∃ j : Fin 4, x=hit c j ∧ ∀ j' : Fin 4, x=hit c j' → j'=j) :
    ∀ x : X, ∃ c : B, ∃ j : Fin 4, C c ∧ tile fiber donor hit c j x ∧
      ∀ c' : B, ∀ j' : Fin 4, C c' → tile fiber donor hit c' j' x → c'=c ∧ j'=j := by
  intro x
  obtain ⟨c,k,hC,hb,hu⟩ := hstar (fiber x)
  by_cases hk : k.val < 4
  · let j : Fin 4 := ⟨k.val,hk⟩
    have he : arm j = k := by apply Fin.ext; rfl
    have hb' : fiber x = donor c j := by rw [←off_arm donor c j,he]; exact hb
    refine ⟨c,j,hC,Or.inl hb',?_⟩
    intro c' j' hC' ht
    rcases ht with hx | hx
    · have h' : fiber x = offset donor c' (arm j') := by rw [off_arm]; exact hx
      obtain ⟨hc',hj'⟩ := hu c' (arm j') hC' h'
      exact ⟨hc',arm_injective j' j (hj'.trans he.symm)⟩
    · have h' : fiber x = offset donor c' hub := by rw [off_hub,hx,hhit c' hC' j']
      obtain ⟨_,hj'⟩ := hu c' hub hC' h'
      exact False.elim (arm_ne_hub j (he.trans hj'.symm))
  · have he : k = hub := by apply Fin.ext; simp [hub]; omega
    have hb' : fiber x=c := by rw [he,off_hub] at hb; exact hb
    obtain ⟨j,hj,hju⟩ := hcover c hC x hb'
    refine ⟨c,j,hC,Or.inr hj,?_⟩
    intro c' j' hC' ht
    rcases ht with hx | hx
    · have h' : fiber x = offset donor c' (arm j') := by rw [off_arm]; exact hx
      obtain ⟨_,hj'⟩ := hu c' (arm j') hC' h'
      exact False.elim (arm_ne_hub j' (hj'.trans he))
    · have hc' : c'=c := (hhit c' hC' j').symm.trans ((congrArg fiber hx).symm.trans hb')
      subst c'
      exact ⟨rfl,hju j' hx⟩
end Star

#print axioms ten_cell_partition
#print axioms star_partition
end SquareQuotient84
