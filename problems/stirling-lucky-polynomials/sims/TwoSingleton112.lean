import Std
namespace TwoSingleton112

-- Abstract spine accounting: a two-choice selected exterior step must
-- be followed by a zero-choice step, unless it is the last selected step.
def separated : List Nat → Prop
  | [] => True
  | [x] => x ≤ 2
  | x :: y :: xs => x ≤ 2 ∧ (x = 2 → y = 0) ∧ separated (y :: xs)

theorem separated_sum : ∀ xs : List Nat, separated xs → xs.sum ≤ xs.length + 1
  | [], _ => by simp
  | [x], h => by simpa [separated] using h
  | x :: y :: xs, h => by
    change x ≤ 2 ∧ (x = 2 → y = 0) ∧ separated (y :: xs) at h
    by_cases hx : x = 2
    · have hy := h.2.1 hx
      have hs : separated xs := by
        cases xs with
        | nil => trivial
        | cons z zs => exact h.2.2.2.2
      have ih := separated_sum xs hs
      simp only [List.sum_cons, List.length_cons]
      omega
    · have ih := separated_sum (y :: xs) h.2.2
      simp only [List.sum_cons, List.length_cons] at *
      omega

theorem spine_exhausted (E s n r : Nat) (hs : s = E) (hn : n ≤ s+1) (hr : r ≤ 2) :
    2*n+r ≤ 2*E+4 := by omega

theorem spine_stopped (E s n r : Nat) (hs : s < E) (hn : n ≤ s+1) (hr : r ≤ 2) :
    2*n+2*r ≤ 2*E+4 := by omega

-- Exterior openings with descending endpoints and increasing labels
-- have strictly decreasing adjusted lengths.
def ell (d : Nat) := d - d % 2

theorem length_separation (b₁ b₂ j₁ j₂ d₁ d₂ : Nat)
    (hb : b₂+1=b₁) (hj : j₁<j₂) (hd₁ : j₁+d₁=b₁) (hd₂ : j₂+d₂=b₂) :
    ell d₂ < ell d₁ := by
  unfold ell
  omega

-- Unique endpoint owner in a retained stage map.
theorem owner_unique (beta : Nat → Nat) (H : Function.Injective beta)
    (i j b : Nat) (hi : beta i = b) (hj : beta j = b) : i=j := by
  apply H
  omega

-- Carry-four is the only residual for B=1,r=2 after e<=2 and
-- odd-p carry-three have been settled; idle inherited singletons are safe.
theorem high_carry (t e a : Int) (he : e ≥ 4) (ha : a ≥ 0)
    (h : e ≥ 5 ∨ a ≥ 1) :
    t+4-a-e ≤ (2*t+2-e+1)/2 := by omega

theorem carry_four_indices (t u v K L z o m : Int)
    (hv : u+v=2) (hL : L=1+u+K) (hm : m=L-3)
    (hz : z=t-1) (ho : o=t+v-K) :
    K=m+v ∧ o=t-m ∧ (2*t+2-4+1)/2=t-1 := by omega

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

def layout (t m : Nat) :=
  (if m=2 then 10 else min (fac (m+3)/6) (2*m*(fac (m+2)/6))) * fac (t-m)

def catalogue (t m v : Nat) :=
  let C := 6*(3-v)*min (t-1) (m+3)
  let q := min (t/2+1+v) (t-m+1+v)
  if t=13 ∧ m=8 ∧ v=2 then
    C*fac 5*max (fac 7*fac 3) (fac 8*fac 2/2)
  else C*fac (t-m)*fac q ^ ((m+v)/q)*fac ((m+v)%q)

def checkSmall : Bool :=
  (List.range 11).all fun i =>
    let t := i+13
    (List.range (t-1)).all fun j =>
      let m := j+2
      (List.range 3).all fun v =>
        min (layout t m) (catalogue t m v) ≤ fac (t-1)

theorem small_scalar : checkSmall = true := by decide

theorem exceptional_discount (ordinary special : Nat) (ho : ordinary≤5) (hs : special≤3)
    (h : ordinary+special=8) : ordinary=5 ∧ special=3 := by omega

theorem large_base_even : 18*23*fac 15*fac 11 ≤ fac 23 := by decide
theorem large_base_odd : 18*24*fac 15*fac 12 ≤ fac 24 := by decide

theorem ratio_factors (t Q : Nat) (ht : 24≤t) (hQ : Q=t/2+3) :
    Q+1≤t ∧ t+3-Q≤t-1 := by omega

theorem low_m_bases : (List.range 4).all (fun i =>
    let m:=i+3
    fac 23 / (fac (m-1)*fac (24-m)) ≥ m*(m+1)*(m+2)*(m+3)/6) = true := by decide

theorem m_seven_base : fac 13/(fac 6*fac 7) ≥ 7*8*9*10/6 := by decide

#print axioms separated_sum
#print axioms spine_exhausted
#print axioms spine_stopped
#print axioms length_separation
#print axioms owner_unique
#print axioms high_carry
#print axioms carry_four_indices
#print axioms small_scalar
#print axioms exceptional_discount
#print axioms large_base_even
#print axioms large_base_odd
#print axioms ratio_factors
#print axioms low_m_bases
#print axioms m_seven_base
end TwoSingleton112
