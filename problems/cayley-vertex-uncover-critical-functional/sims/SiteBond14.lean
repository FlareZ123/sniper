import Std

/-! Core of the site/bond coupling on rooted trees represented by child-index words.
`cut p` records removal of vertex p and deletion of its parent edge (except root).
`heavy p` names the designated largest child at p. The actual subtree-size
assignment is positive, nonincreasing down edges, and halves on light edges.
The two connection predicates recursively find the longest common prefix;
`siteConn` excludes that vertex too, whereas `bondConn` does not. -/
namespace SiteBond14

abbrev Address := List Nat
abbrev Cut := Address → Prop
abbrev Heavy := Address → Nat
abbrev Sizes := Address → Nat

def down (p : Address) (a : Nat) : Address := p ++ [a]

def uncutAfter (cut : Cut) (p : Address) : Address → Prop
  | [] => True
  | a :: xs => ¬ cut (down p a) ∧ uncutAfter cut (down p a) xs

def good (cut : Cut) (heavy : Heavy) (p : Address) : Address → Prop
  | [] => ¬ cut p
  | a :: xs => (cut p → a = heavy p) ∧ good cut heavy (down p a) xs

def bondConn (cut : Cut) (p : Address) : Address → Address → Prop
  | [], ys => uncutAfter cut p ys
  | a :: xs, [] => uncutAfter cut p (a :: xs)
  | a :: xs, b :: ys =>
      if a = b then bondConn cut (down p a) xs ys
      else uncutAfter cut p (a :: xs) ∧ uncutAfter cut p (b :: ys)

def siteConn (cut : Cut) (p : Address) : Address → Address → Prop
  | [], ys => ¬ cut p ∧ uncutAfter cut p ys
  | a :: xs, [] => ¬ cut p ∧ uncutAfter cut p (a :: xs)
  | a :: xs, b :: ys =>
      if a = b then siteConn cut (down p a) xs ys
      else ¬ cut p ∧ uncutAfter cut p (a :: xs) ∧ uncutAfter cut p (b :: ys)

theorem site_implies_bond (cut : Cut) (p x y : Address) :
    siteConn cut p x y → bondConn cut p x y := by
  induction x generalizing p y with
  | nil =>
    simp [siteConn, bondConn]
  | cons a xs ih =>
    cases y with
    | nil => simp [siteConn, bondConn]
    | cons b ys =>
      by_cases h : a = b
      · subst b
        simp [siteConn, bondConn]
        exact ih (down p a) ys
      · simp [siteConn, bondConn, h]

theorem good_bond_implies_site (cut : Cut) (heavy : Heavy) (p x y : Address)
    (hx : good cut heavy p x) (hy : good cut heavy p y) :
    bondConn cut p x y → siteConn cut p x y := by
  induction x generalizing p y with
  | nil =>
    simp [good] at hx
    simp [siteConn, bondConn, hx]
  | cons a xs ih =>
    cases y with
    | nil =>
      simp [good] at hy
      simp [siteConn, bondConn, hy]
    | cons b ys =>
      by_cases h : a = b
      · subst b
        simp [siteConn, bondConn]
        exact ih (down p a) ys hx.2 hy.2
      · have hp : ¬ cut p := by
          intro hc
          exact h ((hx.1 hc).trans (hy.1 hc).symm)
        simp [siteConn, bondConn, h, hp]

theorem good_connection_agreement (cut : Cut) (heavy : Heavy) (x y : Address)
    (hx : good cut heavy [] x) (hy : good cut heavy [] y) :
    bondConn cut [] x y ↔ siteConn cut [] x y :=
  ⟨good_bond_implies_site cut heavy [] x y hx hy, site_implies_bond cut [] x y⟩

theorem protected_root_exact (cut : Cut) (x : Address) (h : ¬ cut []) :
    bondConn cut [] [] x ↔ siteConn cut [] [] x := by
  simp [bondConn, siteConn, h]

/-! `badSites heavy p x` lists precisely the cuts that can mark the endpoint x
bad: x itself and the parents of the light edges on its root path. -/
def badSites (heavy : Heavy) (p : Address) : Address → List Address
  | [] => [p]
  | a :: xs =>
      if a = heavy p then badSites heavy (down p a) xs
      else p :: badSites heavy (down p a) xs

theorem good_iff_no_bad_cut (cut : Cut) (heavy : Heavy) (p x : Address) :
    good cut heavy p x ↔ ∀ v ∈ badSites heavy p x, ¬ cut v := by
  induction x generalizing p with
  | nil => simp [good, badSites]
  | cons a xs ih =>
    by_cases h : a = heavy p
    · simp [good, badSites, h, ih]
    · simp [good, badSites, h, ih]

def lightCount (heavy : Heavy) (p : Address) : Address → Nat
  | [] => 0
  | a :: xs => if a = heavy p then lightCount heavy (down p a) xs
      else lightCount heavy (down p a) xs + 1

theorem badSites_length (heavy : Heavy) (p x : Address) :
    (badSites heavy p x).length = lightCount heavy p x + 1 := by
  induction x generalizing p with
  | nil => rfl
  | cons a xs ih =>
    by_cases h : a = heavy p <;> simp [badSites, lightCount, h, ih]

/-! Actual subtree sizes satisfy these hypotheses: if a child is not chosen
largest, its sibling (the chosen child) has at least as many descendants. -/
def validSizes (size : Sizes) (heavy : Heavy) (p : Address) : Address → Prop
  | [] => 0 < size p
  | a :: xs => size (down p a) ≤ size p ∧
      (a ≠ heavy p → 2 * size (down p a) ≤ size p) ∧
      validSizes size heavy (down p a) xs

theorem light_power_bound (size : Sizes) (heavy : Heavy) (p x : Address)
    (hvalid : validSizes size heavy p x) :
    2 ^ lightCount heavy p x ≤ size p := by
  induction x generalizing p with
  | nil =>
    simp [lightCount]
    simp [validSizes] at hvalid
    omega
  | cons a xs ih =>
    have hb := ih (down p a) hvalid.2.2
    by_cases h : a = heavy p
    · simpa [lightCount, h] using Nat.le_trans hb hvalid.1
    · simp only [lightCount, h, ite_false, Nat.pow_succ]
      have hh := hvalid.2.1 h
      omega

theorem badSites_power_bound (size : Sizes) (heavy : Heavy) (p x : Address)
    (hvalid : validSizes size heavy p x) :
    2 ^ ((badSites heavy p x).length - 1) ≤ size p := by
  rw [badSites_length, Nat.add_sub_cancel]
  exact light_power_bound size heavy p x hvalid

#print axioms site_implies_bond
#print axioms good_bond_implies_site
#print axioms good_connection_agreement
#print axioms protected_root_exact
#print axioms good_iff_no_bad_cut
#print axioms badSites_length
#print axioms light_power_bound
#print axioms badSites_power_bound

end SiteBond14
