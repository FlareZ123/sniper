import Init
import Init.Omega

namespace QuotientCycles119

-- The cyclic layer translation constraints are telescoping; if the offsets
-- are the successive partial sums, the final offset is the total sum.
def finalOffset : List Int → Int → Int
  | [], u => u
  | d :: ds, u => finalOffset ds (u+d)

theorem offsets_last (ds : List Int) (u : Int) :
    finalOffset ds u = u + ds.sum := by
  induction ds generalizing u with
  | nil => simp [finalOffset]
  | cons d ds ih =>
    simp only [finalOffset, ih, List.sum_cons]
    omega

-- Virtual translation edges x -> x+c, y -> y+d. After a common
-- translation t, exchanging their images realizes two reflections.
theorem two_reflections (x y c d b₁ b₂ t : Int)
    (h₁ : d-c = b₁-b₂) (h₂ : 2*t = b₁-x-y-d) :
    b₁-(x+t) = y+t+d ∧ b₂-(y+t) = x+t+c := by omega

theorem two_virtual_sums (S c d b₁ b₂ : Int)
    (hc : 2*c = -S-(b₁-b₂)) (hd : 2*d = -S+(b₁-b₂)) :
    c+d = -S ∧ d-c = b₁-b₂ := by omega

-- Any permutation on right cosets with a chosen parity label on each
-- coset gives a permutation on both members of every coset.
def lift {α : Type} (f : α → α) (e : α → Bool) (x : α × Bool) : α × Bool :=
  (f x.1, x.2 != e x.1)

theorem lift_injective {α : Type} (f : α → α) (e : α → Bool)
    (hf : ∀ a b, f a = f b → a = b) :
    ∀ x y, lift f e x = lift f e y → x = y := by
  rintro ⟨x, b⟩ ⟨y, c⟩ h
  have hxy : x = y := hf x y (congrArg Prod.fst h)
  subst y
  have hb : (b != e x) = (c != e x) := congrArg Prod.snd h
  cases b <;> cases c <;> cases he : e x <;> simp_all [lift]

theorem lift_surjective {α : Type} (f : α → α) (e : α → Bool)
    (hf : ∀ b, ∃ a, f a = b) : ∀ y, ∃ x, lift f e x = y := by
  rintro ⟨y, c⟩
  obtain ⟨x, hx⟩ := hf y
  refine ⟨(x, c != e x), ?_⟩
  cases c <;> cases he : e x <;> simp [lift, hx, he]

#print axioms offsets_last
#print axioms two_reflections
#print axioms two_virtual_sums
#print axioms lift_injective
#print axioms lift_surjective
end QuotientCycles119
