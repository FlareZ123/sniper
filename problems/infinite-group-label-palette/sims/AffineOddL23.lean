import Std

namespace AffineOddL23

def Primitive (r b g : Int) : Prop :=
  ∀ c : Int, c ∣ r → c ∣ b → c ∣ g → c ∣ 1

def P (d b g : Int) : Int × Int × Int := (d-b-g,b,g)

def Robust (p q : Int × Int × Int) : Prop :=
  Primitive (p.1-q.1) (p.2.1-q.2.1) (p.2.2-q.2.2)

theorem unit_b (r g : Int) : Primitive r 1 g := by
  intro c _ h _; exact h

theorem unit_nb (r g : Int) : Primitive r (-1) g := by
  intro c _ h _; exact Int.dvd_neg.mp h

theorem unit_g (r b : Int) : Primitive r b 1 := by
  intro c _ _ h; exact h

theorem two_odd (c k : Int) (h₂ : c ∣ 2) (hodd : c ∣ 2*k+1) : c ∣ 1 := by
  have hmul : c ∣ 2*k := Int.dvd_mul_of_dvd_left h₂
  have h := Int.dvd_sub hodd hmul
  have he : 2*k+1-2*k=1 := by omega
  rwa [he] at h

theorem C_E (d e k t : Int) : Robust (P d 2 (2*k)) (P e 1 (1+t)) := by
  unfold Robust P
  exact unit_b _ _

theorem C_midB (d k : Int) : Robust (P d 2 (2*k)) (P 2 1 0) := by
  unfold Robust P
  exact unit_b _ _

theorem C_midG (d k : Int) : Robust (P d 2 (2*k)) (P 2 0 1) := by
  unfold Robust P Primitive
  intro c _ hb hg
  change c ∣ 2 at hb
  change c ∣ 2*k-1 at hg
  have he : 2*k-1=2*(k-1)+1 := by omega
  rw [he] at hg
  exact two_odd c (k-1) hb hg

theorem E_midB_iff (d g : Int) : Robust (P d 1 g) (P 2 1 0) ↔ (d-2).gcd g=1 := by
  unfold Robust P Primitive
  rw [Int.gcd_eq_one_iff]
  constructor
  · intro h c hd hg
    apply h c
    · have h' := Int.dvd_sub hd hg
      have he : d-2-g=d-1-g-(2-1-0) := by omega
      rwa [he] at h'
    · exact Int.dvd_zero c
    · simpa using hg
  · intro h c hr _ hg
    have he : d-1-g-(2-1-0)+g=d-2 := by omega
    have h' := Int.dvd_add hr (show c ∣ g from by simpa using hg)
    rw [he] at h'
    exact h c h' (by simpa using hg)

theorem E_zero_blue_mid (d g q : Int) : Robust (P d 1 g) (P 2 0 q) := by
  unfold Robust P
  exact unit_b _ _

theorem C_red_mid_odd_degree (k m : Int) : Robust (P (2*m+1) 2 (2*k)) (P 2 0 0) := by
  unfold Robust P Primitive
  intro c hr hb hg
  change c ∣ 2 at hb
  have hg0 : c ∣ 2*k := by simpa using hg
  have h := Int.dvd_add (Int.dvd_add hr hb) hg0
  have he : (2*m+1-2-2*k-(2-0-0))+2+2*k=2*(m-1)+1 := by omega
  rw [he] at h
  exact two_odd c (m-1) hb h

theorem C_red_leaf_even_degree (k m : Int) : Robust (P (2*m) 2 (2*k)) (P 1 0 0) := by
  unfold Robust P Primitive
  intro c hr hb hg
  change c ∣ 2 at hb
  have hg0 : c ∣ 2*k := by simpa using hg
  have h := Int.dvd_add (Int.dvd_add hr hb) hg0
  have he : (2*m-2-2*k-(1-0-0))+2+2*k=2*(m-1)+1 := by omega
  rw [he] at h
  exact two_odd c (m-1) hb h

theorem E_red_leaf (d g : Int) : Robust (P d 1 g) (P 1 0 0) := by
  unfold Robust P
  exact unit_b _ _

-- Root triangle: direct CE edge B; L2 endpoint words BR, GG, BR
-- (oriented C->E, E->E, E->C). Other direct edges are background.
inductive Col where | r | b | g deriving DecidableEq, Repr

def count (c : Col) (xs : List Col) : Nat := xs.count c

def rootMarker (c : Col) (v : Fin 3) : Nat :=
  let C := [Col.b,Col.b,Col.r]
  let E₁ := [Col.b,Col.r,Col.g]
  let E₂ := [Col.g,Col.b]
  count c (if v=0 then C else if v=1 then E₁ else E₂)

theorem root_counts : ∀ v : Fin 3, rootMarker .b v = (if v=0 then 2 else 1) ∧
    rootMarker .g v = (if v=0 then 0 else 1) := by decide

def markers (x y : Col) : Nat × Nat := (count .b [x,y],count .g [x,y])

theorem root_midpoints : markers .b .r=(1,0) ∧ markers .g .g=(0,2) ∧
    markers .b .r=(1,0) := by decide

def incoming (isC : Bool) : List Col := if isC then [.b,.b] else [.b,.g]

theorem incoming_counts : ∀ isC : Bool, count .b (incoming isC)=(if isC then 2 else 1) ∧
    count .g (incoming isC)=(if isC then 0 else 1) := by decide

#print axioms C_E
#print axioms C_midB
#print axioms C_midG
#print axioms E_midB_iff
#print axioms E_zero_blue_mid
#print axioms C_red_mid_odd_degree
#print axioms C_red_leaf_even_degree
#print axioms E_red_leaf
#print axioms root_counts
#print axioms root_midpoints
#print axioms incoming_counts
end AffineOddL23
