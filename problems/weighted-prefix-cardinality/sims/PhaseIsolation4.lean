import Std
namespace PhaseIsolation4
def Safe {P W : Type} (D : P → P → Prop) (src dst : W → P) : Prop :=
  ∀ u v, (src u = src v ∨ D (src u) (src v)) → u ≠ v → D (dst u) (dst v)
def Joined {P U V : Type} (out : U → P) (inp : V → P) (shift : P → P) :=
  {w : U × V // inp w.2 = shift (out w.1)}
theorem safe_join {P U V : Type} (D : P → P → Prop) (hD : ∀ p, ¬ D p p)
    (s : U → P) (t : U → P) (s' : V → P) (t' : V → P) (shift : P → P)
    (hshift : ∀ p q, D p q → D (shift p) (shift q))
    (hu : Safe D s t) (hv : Safe D s' t') :
    Safe D (fun w : Joined t s' shift => s w.val.1)
      (fun w : Joined t s' shift => t' w.val.2) := by
  intro u v hin hne
  by_cases h : u.val.1 = v.val.1
  · have h2 : u.val.2 ≠ v.val.2 := by
      intro h2
      apply hne
      apply Subtype.ext
      exact Prod.ext h h2
    apply hv _ _ _ h2
    left
    rw [u.property, v.property, h]
  · have ho := hshift _ _ (hu _ _ hin h)
    have hp : D (s' u.val.2) (s' v.val.2) := by
      rw [u.property, v.property]
      exact ho
    have h2 : u.val.2 ≠ v.val.2 := by
      intro h2
      rw [h2] at hp
      exact hD _ hp
    exact hv _ _ (Or.inr hp) h2
theorem safe_restrict {P W : Type} (D : P → P → Prop) (s t : W → P)
    (Q : W → Prop) (h : Safe D s t) :
    Safe D (fun w : {w : W // Q w} => s w.val) (fun w : {w : W // Q w} => t w.val) := by
  intro u v hi hn
  apply h _ _ hi
  intro he
  exact hn (Subtype.ext he)
theorem endpoint_unique {P W : Type} (D : P → P → Prop) (hD : ∀ p, ¬ D p p)
    (s t : W → P) (h : Safe D s t) (u v : W)
    (hs : s u = s v) (ht : t u = t v) : u = v := by
  classical
  by_cases he : u = v
  · exact he
  · have hd := h u v (Or.inl hs) he
    rw [ht] at hd
    exact False.elim (hD _ hd)
theorem safe_adjoin {P W : Type} (D : P → P → Prop) (s t : W → P)
    (i j : P) (h : Safe D s t)
    (hleft : ∀ w, (s w = i ∨ D (s w) i) → D (t w) j)
    (hright : ∀ w, (i = s w ∨ D i (s w)) → D j (t w)) :
    Safe D (Sum.elim s (fun _ : Unit => i)) (Sum.elim t (fun _ : Unit => j)) := by
  intro u v hi hn
  cases u with
  | inl u =>
    cases v with
    | inl v =>
      exact h u v hi (fun he => hn (congrArg Sum.inl he))
    | inr v => exact hleft u hi
  | inr u =>
    cases v with
    | inl v => exact hright v hi
    | inr v => cases u; cases v; exact False.elim (hn rfl)
theorem safe_row {P W : Type} (s t : W → P) (hs : Function.Injective s) :
    Safe (fun _ _ => False) s t := by
  intro u v hi hn
  rcases hi with he | hf
  · exact hn (hs he)
  · exact hf
theorem gap_padding (m l r g : Nat) (hle : l+r ≤ g)
    (hmod : g % m = (l+r) % m) : ∃ k, g = l+r+m*k := by
  have hdiv : (l+r)/m ≤ g/m := Nat.div_le_div_right hle
  refine ⟨g/m-(l+r)/m, ?_⟩
  have h1 := Nat.mod_add_div g m
  have h2 := Nat.mod_add_div (l+r) m
  have hd : (l+r)/m + (g/m-(l+r)/m) = g/m := by omega
  calc
    g = g % m + m*(g/m) := h1.symm
    _ = (l+r)%m + m*((l+r)/m + (g/m-(l+r)/m)) := by rw [hmod, hd]
    _ = l+r+m*(g/m-(l+r)/m) := by rw [Nat.mul_add, ← Nat.add_assoc, h2]
#print axioms safe_join
#print axioms safe_restrict
#print axioms endpoint_unique
#print axioms safe_adjoin
#print axioms safe_row
#print axioms gap_padding
end PhaseIsolation4
