import Std
/- Selected steps of the strict cubic gap. The hypotheses here expose
   the actual graph inputs that each abstract implication needs. -/
namespace StrictPairs101

section Rotation
variable {A B C I : Type}
-- A is the new vacant clique, B the old one, I indexes the other guards.
-- A vertex x which a free guard can enter forbids the point a if
-- all replies from a avoiding x can be covered by the remaining guards.
def covered (move : C → A → Prop) (bad : A → A → Prop) (g : C) (a : A) :=
  ∃ x, move g x ∧ bad a x

theorem enlarged_noncover (D : A → Prop) (move : C → A → Prop)
    (bad : A → A → Prop) (adj : A → B → Prop)
    (loss : (I → C) → A → Prop) (blocks : I → (B → Prop) → Prop)
    (ordinary : ∀ f, ∃ a, D a ∧ loss f a)
    (rotate : ∀ f a i x, loss f a → move (f i) x →
      ∀ P, blocks i P → ∃ z, adj a z ∧ ¬adj x z ∧ ¬P z)
    (enough : ∀ i a x, bad a x → ∃ P, blocks i P ∧ ∀ z, adj a z → ¬adj x z → P z)
    (f : I → C) : ∃ a, D a ∧ ∀ i, ¬covered move bad (f i) a := by
  obtain ⟨a,da,la⟩ := ordinary f
  refine ⟨a,da,?_⟩
  intro i h
  obtain ⟨x,m,b⟩ := h
  obtain ⟨P,p,c⟩ := enough i a x b
  obtain ⟨z,e,hx,hp⟩ := rotate f a i x la m P p
  exact hp (c z e hx)

theorem no_bad_pair (T : A → Prop) (move : C → A → Prop)
    (bad : A → A → Prop) (self : ∀ a, bad a a)
    (positive : ∀ a, ∃ g, move g a)
    (unused : ∀ g a x, T a → T x → covered move bad g a →
                         covered move bad g x → a = x)
    (a x : A) (ha : T a) (hx : T x) (hne : a ≠ x) : ¬bad a x := by
  obtain ⟨g,m⟩ := positive x
  intro b
  exact hne (unused g a x ha hx ⟨x,m,b⟩ ⟨x,m,self x⟩)

theorem reverse_cap (p q e common : Nat) (size : p=q+1+e)
    (remain : q ≤ p-common) (pos : 0<q) : common ≤ 1+e := by omega
end Rotation

theorem extraction (q e removed used : Nat)
    (saves : 2*used ≤ removed) (avail : used ≤ q)
    (survives : q-used < q+1+e-removed) :
    removed ≤ used+e ∧ used ≤ e ∧ q+1-e ≤ q+1+e-removed := by omega

theorem mark_count (q e : Nat) :
    q*q ≤ (q-e)*(q-e) + 2*q*e := by
  by_cases h : q ≤ e
  · have t := Nat.mul_le_mul_left q h
    rw [Nat.mul_assoc 2]
    omega
  · have t : q = (q-e) + e := by omega
    have u : q*q+e*e = (q-e)*(q-e)+2*q*e := by
      generalize q-e = a at *
      rw [t]
      grind only
    omega

-- Inject a counted first row into its parent index at a fixed point.
theorem parent_unique {A B C : Type} (src : B → A) (hit : B → C → Prop)
    (disjoint : ∀ y z x, src y = src z → hit y x → hit z x → y = z)
    (x : C) (y z : {w : B // hit w x}) (h : src y.val = src z.val) : y=z :=
  Subtype.ext (disjoint _ _ x h y.property z.property)

theorem different_sources (lambda : Nat) (sizes : List Nat)
    (bound : ∀ b ∈ sizes, b ≤ lambda) :
    (sizes.map fun b => b*(b-1)).sum ≤ sizes.sum * (lambda-1) := by
  induction sizes with
  | nil => simp
  | cons b sizes ih =>
    simp only [List.map_cons,List.sum_cons,Nat.add_mul]
    exact Nat.add_le_add (Nat.mul_le_mul_left b (Nat.sub_le_sub_right
      (bound b (by simp)) 1)) (ih fun n h => bound n (by simp [h]))

theorem phase_gain (h l m c : Int) :
    (m+h*c)*(h*l^3+m*c*(m+h*c)) - h*m*(l+c)^3 =
    c*(h^2*l^3+m^3-3*h*m*l^2+h*m*c*(2*m-3*l)+h*m*c^2*(h-1)) := by
  grind only

theorem cap_gain (h l m c : Int) :
    (l+c)^2*(m+h*c-l-c)-l^2*(m-l) =
    c*((h+1)*l^2+(2*h-1)*l*c+(h-1)*c^2-(2*l-m)*(2*l+c)) := by
  grind only

-- b represents twice a color's saving, C twice the connector charge.
-- An unused color with a connector may replace the corresponding edge.
theorem exchange (cost : Int) (savingIn savingOut : Int)
    (chosen : cost ≤ cost-savingIn+savingOut) : savingIn ≤ savingOut := by omega

theorem many_colors (a z r p b C : Int)
    (ha : 3 ≤ a) (hz : a ≤ z) (hr : r ≤ z) (hp : r ≤ p)
    (av : a*b ≤ 3*a*r+r) (con : C ≤ a+1) :
    b+C ≤ 3*p+z+2 := by
  have t := Int.mul_nonneg (by omega : 0 ≤ z-a) (by omega : 0 ≤ a-1)
  have g : a*(b+a+1)-a*(3*r+z+2) =
      a*b-3*a*r-r + (r-z) - (z-a)*(a-1) := by grind only
  have u : a*(b+a+1) ≤ a*(3*r+z+2) := by omega
  by_cases k : b+a+1 ≤ 3*r+z+2
  · omega
  · have v := Int.mul_lt_mul_of_pos_left (by omega : 3*r+z+2 < b+a+1)
        (by omega : 0<a)
    omega

theorem total_saving (l r p z : Int) (hp : r ≤ p)
    (hz : 0 ≤ z) (part : z+r=l) :
    2*r*z+r*(3*p+z+4) ≤ 3*p*l+4*p := by
  subst l
  have t := Int.mul_nonneg (by omega : 0 ≤ p-r) (by omega : 0 ≤ 3*z+4)
  have eq : 3*p*(z+r)+4*p-(2*r*z+r*(3*p+z+4))=(p-r)*(3*z+4) := by
    grind only
  omega

theorem min_height (h : Int) (hh : 5 ≤ h) :
    h*(227+30*(h-5)) ≤ 40*h*h+135 := by
  have t := Int.mul_nonneg (by omega : 0 ≤ h-5) (by omega : 0 ≤ 10*h-27)
  have he : 40*h*h+135-h*(227+30*(h-5))=(h-5)*(10*h-27) := by grind only
  omega

theorem quadratic_slack (l c : Int) :
    0 ≤ 2*l^2-13*l*c+30*c^2 ∧ 0 ≤ 3*l^2-l*c+7*c^2 := by
  have h1 : 8*(2*l^2-13*l*c+30*c^2) = (4*l-13*c)^2+71*c^2 := by grind only
  have h2 : 12*(3*l^2-l*c+7*c^2) = (6*l-c)^2+83*c^2 := by grind only
  have sq (x : Int) : 0 ≤ x^2 := by
    rw [show x^2=x*x by grind only]
    by_cases h : 0 ≤ x
    · exact Int.mul_nonneg h h
    · have h1 := Int.mul_nonneg (by omega : 0 ≤ -x) (by omega : 0 ≤ -x)
      rw [Int.neg_mul_neg] at h1
      exact h1
  have a := sq (4*l-13*c)
  have b := sq (6*l-c)
  have d := sq c
  omega

#print axioms enlarged_noncover
#print axioms no_bad_pair
#print axioms reverse_cap
#print axioms extraction
#print axioms mark_count
#print axioms parent_unique
#print axioms different_sources
#print axioms phase_gain
#print axioms cap_gain
#print axioms exchange
#print axioms many_colors
#print axioms total_saving
#print axioms min_height
#print axioms quadratic_slack

end StrictPairs101
