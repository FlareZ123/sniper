import Lean

/- Local rainbow augmentation geometry and scalar identities.
   H i b x means a guard of unused colour i hits free point x together
   with endpoint b of one fixed matched pair. -/
namespace RainbowPairs101
variable {I X : Type} (H : I → Bool → X → Prop)
def Compatible : Prop :=
  ∀ i j x y, i ≠ j → H i false x → H j true y → x = y
def Double (i : I) := ∃ x y, H i false x ∧ H i true y ∧ x ≠ y

theorem single_star (i : I) (h : ¬ Double H i) :
    (∀ x, ¬ H i false x) ∨ (∀ y, ¬ H i true y) ∨
    ∃ z, ∀ b x, H i b x → x = z := by
  by_cases a : ∃ x, H i false x
  · obtain ⟨x,hx⟩ := a
    by_cases b : ∃ y, H i true y
    · obtain ⟨y,hy⟩ := b
      have eq : ∀ u v, H i false u → H i true v → u = v := by
        intro u v hu hv
        exact Classical.byContradiction fun ne => h ⟨u,v,hu,hv,ne⟩
      right; right
      refine ⟨x,?_⟩
      intro c z hz
      cases c
      · exact (eq z y hz hy).trans (eq x y hx hy).symm
      · exact (eq x z hx hz).symm
    · exact .inr (.inl fun y hy => b ⟨y,hy⟩)
  · exact .inl fun x hx => a ⟨x,hx⟩

theorem third_empty (ok : Compatible H) (i j k : I)
    (ij : i ≠ j) (ik : i ≠ k) (jk : j ≠ k)
    (f : Double H i) (g : Double H j) :
    ∀ b z, ¬ H k b z := by
  obtain ⟨x,y,hx,hy,hxy⟩ := f
  obtain ⟨u,v,hu,hv,_⟩ := g
  have xv := ok i j x v ij hx hv
  have uy := ok j i u y (Ne.symm ij) hu hy
  intro b z hz
  cases b
  · have zy := ok k i z y (Ne.symm ik) hz hy
    have zv := ok k j z v (Ne.symm jk) hz hv
    exact hxy (xv.trans (zv.symm.trans zy))
  · have xz := ok i k x z ik hx hz
    have uz := ok j k u z jk hu hz
    exact hxy (xz.trans (uz.symm.trans uy))

/-- The used colour can be freed when a crossing exists. Given that
    replacement, any surviving edge in its free-point restriction meets x. -/
theorem released_star (x : X) (edge : X → X → Prop)
    (noAugment : ∀ a b, a ≠ x → b ≠ x → ¬ edge a b) :
    ∀ a b, edge a b → a = x ∨ b = x := by
  intro a b hab
  by_cases h : a = x
  · exact .inl h
  · exact .inr (Classical.byContradiction fun g => noAugment a b h g hab)

def base (l n r : Int) := (l-r)*(n-3*r)
theorem base_diff (l n r p : Int) :
    base l n r - base l n p = (p-r)*(n+3*l-3*(p+r)) := by
  unfold base
  grind only
theorem active_diff (l n r p : Int) :
    base l n r + r*(n-4*r-2) - (base l n p + p*(n-4*p-2)) =
      (p-r)*(3*l+p+r+2) := by
  unfold base
  grind only

theorem activation (l n r p : Int) (hr : 0 ≤ r) (hp : r ≤ p)
    (hl : 2*p ≤ l) (hn : n = l+p+1) :
    base l n p + p*max 0 (n-4*p-2) ≤ base l n r + r*max 0 (n-4*r-2) := by
  by_cases h : 0 ≤ n-4*p-2
  · have e := active_diff l n r p
    have g := Int.mul_nonneg (by omega : 0 ≤ p-r) (by omega : 0 ≤ 3*l+p+r+2)
    rw [Int.max_eq_right h, Int.max_eq_right (by omega : 0 ≤ n-4*r-2)]
    omega
  · have e := base_diff l n r p
    have g := Int.mul_nonneg (by omega : 0 ≤ p-r) (by omega : 0 ≤ n+3*l-3*(p+r))
    have f := Int.mul_nonneg hr (by omega : 0 ≤ max 0 (n-4*r-2))
    rw [Int.max_eq_left (by omega : n-4*p-2 ≤ 0), Int.mul_zero]
    omega

def price (l : Int) := l*(l+1)*(l+1)
theorem phase_identity (l n c h : Int) :
    (n+h*c)*(h * price l+n*c*(n+h*c)) - h*n*price (l+c) =
    c*(h*h*price l+n*n*n-h*n*(3*l*l+4*l+1)+h*n*c*(2*n-3*l-2)+
       h*n*c*c*(h-1)) := by
  unfold price
  grind only
theorem amgm_slack (l : Int) :
    27*l*l*(l+1)^4 - (3*l*l+4*l)^3 =
    l*l*(18*l*l+44*l+27) := by grind only
theorem square_completion (u v c : Int) :
    let l := 2*u+v
    let n := l+u+1
    48*price l + 3*n^3-12*n*(3*l*l+4*l+1)+12*n*c*(2*n-3*l-2)+36*n*c*c =
    n*(6*c+2*n-3*l-2)^2 +
    33*u^3+81*u*u*v+33*u*u+60*u*v*v+54*u*v-9*u+14*v^3+20*v*v-3*v-9 := by
  unfold price
  grind only

theorem finish (l d S : Int) (hs : 3*price l - 7*d ≤ 3*S) (hd : d ≤ 6*(l+1)) :
    l*l*(l+3) ≤ S + 2*d + l*(l+1) + 2 := by
  have e : price l = l*l*(l+3) - l*(l+1)+2*l := by unfold price; grind only
  omega

#print axioms single_star
#print axioms third_empty
#print axioms released_star
#print axioms base_diff
#print axioms active_diff
#print axioms activation
#print axioms phase_identity
#print axioms amgm_slack
#print axioms square_completion
#print axioms finish
end RainbowPairs101
