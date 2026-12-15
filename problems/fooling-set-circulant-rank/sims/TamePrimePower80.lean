import Std
namespace TamePrimePower80

/-- Boolean masks of nonzero entries. Pointwise disjointness models the
fooling products on a pair of inverse cosets, after reversing one list. -/
def disjointMask : List Bool → List Bool → Prop
  | [], [] => True
  | a::as, b::bs => (a = false ∨ b = false) ∧ disjointMask as bs
  | _, _ => False

def zeroCount : List Bool → Nat
  | [] => 0
  | a::as => (if a then 0 else 1) + zeroCount as

theorem disjoint_zero_cover (as bs : List Bool) (h : disjointMask as bs) :
    as.length = bs.length ∧ as.length ≤ zeroCount as + zeroCount bs := by
  induction as generalizing bs with
  | nil => cases bs <;> simp_all [disjointMask, zeroCount]
  | cons a as ih =>
    cases bs with
    | nil => simp [disjointMask] at h
    | cons b bs =>
      have hh := ih bs h.2
      have hd := h.1
      cases a <;> cases b <;> simp_all [zeroCount] <;> omega

/-- The nonzero-coset uncertainty hypothesis says that a nonzero p-vector
with at most m+1 frequencies has at most m zeros. On an odd prime cycle
p=2m+1, two such vectors cannot have disjoint support unless one is zero. -/
theorem uncertainty_forces_zero_coset (as bs : List Bool) (m : Nat)
    (hlen : as.length = 2*m+1) (hd : disjointMask as bs)
    (ha : ¬as.all (· == false) = true → zeroCount as ≤ m)
    (hb : ¬bs.all (· == false) = true → zeroCount bs ≤ m) :
    as.all (· == false) = true ∨ bs.all (· == false) = true := by
  by_cases hna : as.all (· == false) = true
  · exact Or.inl hna
  by_cases hnb : bs.all (· == false) = true
  · exact Or.inr hnb
  have hh := disjoint_zero_cover as bs hd
  have h1 := ha hna
  have h2 := hb hnb
  omega

/-- Odd g orbit count: g=2m+1, every active nonzero orbit costs d,
prime-order uncertainty forces twice the primitive count to reach g*d. -/
theorem odd_orbit_count (m d k : Nat) (hd : 0 < d)
    (h : (2*m+1)*d ≤ (2*k)*d) : m+1 ≤ k := by
  have hh : 2*m+1 ≤ 2*k := Nat.le_of_mul_le_mul_right h hd
  omega

/-- Sharp lower recurrence for even g: q=p^(a-1), p=2m+1.
At minimum primitive count m, quotient rank contributes >=(q+1)/2.
At larger primitive count, the primitive frequencies alone suffice. -/
theorem even_rank_step (m q k r : Nat) (hq : 1 ≤ q) (hk : m ≤ k)
    (hr : k=m → q+1 ≤ 2*r) : q*(2*m+1)+1 ≤ 2*(q*k+r) := by
  by_cases he : k=m
  · subst k
    have hh := hr rfl
    simp only [Nat.mul_add, Nat.mul_one]
    rw [← Nat.mul_assoc q 2 m, Nat.mul_comm q 2, Nat.mul_assoc 2 q m]
    omega
  · have hh : m+1 ≤ k := by omega
    have hh' := Nat.mul_le_mul_left q hh
    simp only [Nat.mul_add, Nat.mul_one] at hh'
    simp only [Nat.mul_add, Nat.mul_one]
    rw [← Nat.mul_assoc q 2 m, Nat.mul_comm q 2, Nat.mul_assoc 2 q m]
    omega

/-- The matching recursive rank construction has m new primitive residues,
all q lifts active, plus the old quotient rank. -/
theorem even_rank_equality_step (m q r : Nat) (hr : 2*r=q+1) :
    2*(q*m+r)=q*(2*m+1)+1 := by
  simp only [Nat.mul_add, Nat.mul_one]
  rw [← Nat.mul_assoc q 2 m, Nat.mul_comm q 2, Nat.mul_assoc 2 q m]
  omega

/-- For an abstract inversion-preserving quotient, gluing a normalized
kernel witness into the zero coset of a quotient witness preserves the
literal opposite-entry products. Integer values are used here; the same
proof is ring-independent and the field-valued argument is analytic. -/
def glued {X Y : Type} [DecidableEq Y] (pi : X → Y) (zero : Y)
    (h : X → Int) (g : Y → Int) (x : X) : Int :=
  if pi x = zero then h x else g (pi x)

theorem glued_fooling {X Y : Type} [DecidableEq Y]
    (pi : X → Y) (nx : X → X) (ny : Y → Y) (zx : X) (zy : Y)
    (h : X → Int) (g : Y → Int)
    (hp0 : pi zx=zy) (hneg : ∀ x, pi (nx x)=ny (pi x))
    (hzy : ∀ y, ny y=zy ↔ y=zy)
    (hh0 : h zx=1) (hh : ∀ x, x≠zx → pi x=zy → h x*h (nx x)=0)
    (hg : ∀ y, y≠zy → g y*g (ny y)=0) :
    glued pi zy h g zx=1 ∧ ∀ x, x≠zx →
      glued pi zy h g x * glued pi zy h g (nx x)=0 := by
  constructor
  · simp [glued, hp0, hh0]
  · intro x hx
    by_cases hpx : pi x=zy
    · have hnx : pi (nx x)=zy := by rw [hneg]; exact (hzy _).2 hpx
      simpa [glued, hpx, hnx] using hh x hx hpx
    · have hnx : pi (nx x)≠zy := by rw [hneg]; exact fun he => hpx ((hzy _).1 he)
      have hn : ny (pi x) ≠ zy := fun he => hpx ((hzy _).1 he)
      simpa [glued, hpx, hneg, hn] using hg (pi x) hpx

#print axioms disjoint_zero_cover
#print axioms uncertainty_forces_zero_coset
#print axioms odd_orbit_count
#print axioms even_rank_step
#print axioms even_rank_equality_step
#print axioms glued_fooling
end TamePrimePower80
