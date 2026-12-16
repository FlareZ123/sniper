import Std

namespace JandhyalaReview18

/-- Prefix-sum encoding: normalized at 0, nondecreasing, concave on 0..h. -/
def MonotoneThrough (h : Nat) (p : Nat → Nat) : Prop :=
  ∀ r, r < h → p r ≤ p (r+1)

def ConcaveThrough (h : Nat) (p : Nat → Nat) : Prop :=
  ∀ r, r+2 ≤ h → p r + p (r+2) ≤ 2 * p (r+1)

def cap (n h w r : Nat) : Nat := min (r*w) (n-h+r)

def meet (p q : Nat → Nat) (r : Nat) : Nat := min (p r) (q r)

theorem meet_monotone {h : Nat} {p q : Nat → Nat}
    (hp : MonotoneThrough h p) (hq : MonotoneThrough h q) :
    MonotoneThrough h (meet p q) := by
  intro r hr
  unfold meet
  have pstep := hp r hr
  have qstep := hq r hr
  omega

theorem meet_concave {h : Nat} {p q : Nat → Nat}
    (hp : ConcaveThrough h p) (hq : ConcaveThrough h q) :
    ConcaveThrough h (meet p q) := by
  intro r hr
  unfold meet
  have pc := hp r hr
  have qc := hq r hr
  omega

theorem cap_monotone (n h w : Nat) : MonotoneThrough h (cap n h w) := by
  intro r hr
  unfold cap
  rw [Nat.add_mul]
  omega

theorem cap_concave (n h w : Nat) : ConcaveThrough h (cap n h w) := by
  apply meet_concave
  · intro r hr
    change r*w + (r+2)*w ≤ 2*((r+1)*w)
    rw [Nat.add_mul, Nat.add_mul]
    omega
  · intro r hr
    change (n-h+r) + (n-h+(r+2)) ≤ 2*(n-h+(r+1))
    omega

/-- Common shape in prefix form, with exact height and width. We expose the
    numerical content and all premises; this does not assert the tableau bridge. -/
theorem common_prefix {n h w : Nat} {a c : Nat → Nat}
    (hh : 1 ≤ h) (hw : 1 ≤ w) (hlower : h+w ≤ n+1) (hupper : n ≤ h*w)
    (hc0 : c 0 = 0) (hc1 : c 1 = w) (hch : c h = n)
    (hcmon : MonotoneThrough h c) (hcconc : ConcaveThrough h c)
    (hac : ∀ r, r ≤ h → a r ≤ c r)
    (haw : ∀ r, r ≤ h → a r ≤ r*w)
    (hah : ∀ r, r ≤ h → a r + (h-r) ≤ n) :
    ∃ l : Nat → Nat,
      l 0 = 0 ∧ l 1 = w ∧ l h = n ∧ l (h-1) < n ∧
      MonotoneThrough h l ∧ ConcaveThrough h l ∧
      (∀ r, r ≤ h → a r ≤ l r ∧ l r ≤ c r) := by
  let l := meet (cap n h w) c
  refine ⟨l, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp [l, meet, cap, hc0]
  · simp [l, meet, cap, hc1]
    omega
  · simp [l, meet, cap, hch]
    omega
  · unfold l meet cap
    omega
  · exact meet_monotone (cap_monotone n h w) hcmon
  · exact meet_concave (cap_concave n h w) hcconc
  · intro r hr
    have h1 := hac r hr
    have h2 := haw r hr
    have h3 := hah r hr
    unfold l meet cap
    omega

/-- A nonempty tail difference and concavity imply all preceding row differences
    are positive. -/
theorem strictlyIncreasingThrough {h : Nat} {p : Nat → Nat}
    (hh : 0 < h) (hc : ConcaveThrough h p) (hm : MonotoneThrough h p)
    (ht : p (h-1) < p h) : ∀ r, r < h → p r < p (r+1) := by
  have aux : ∀ k r, r+k+1 = h → p r < p (r+1) := by
    intro k
    induction k with
    | zero =>
      intro r hr
      have he : r = h-1 := by omega
      have he' : r+1 = h := by omega
      rw [he', he]
      exact ht
    | succ k ih =>
      intro r hr
      have hs := ih (r+1) (by omega)
      have hc' := hc r (by omega)
      have he : r+1+1 = r+2 := by omega
      rw [he] at hs
      omega
  intro r hr
  exact aux (h-r-1) r (by omega)

/-- If the minimum-height semistandard realization has block i entirely in rows
    at most i+1, and its bottom-to-top order starts in row i+1, the standardization
    produces every cut and no extra cut. Abstract finite row-index encoding. -/
theorem within_block_no_descent {x y : Nat} (h : y ≤ x) : ¬ x < y := by omega

theorem block_boundary_descent {i x y : Nat} (hx : x ≤ i+1) (hy : y = i+2) : x < y := by omega

/-- Numeric rectangle violation/dual implication, corresponding to Eq. (1) and (2).
    `truncB` and `truncA` are the sums of capped part lengths. The identity and
    bound are proved separately in the paper review, not assumed as the original theorem. -/
theorem dual_violation {n r t topA topB truncA truncB : Nat}
    (hB : truncB + topB = n + r*t)
    (hA : truncA + topA ≤ n + r*t)
    (h : truncB < topA) : truncA < topB := by omega

#print axioms common_prefix
#print axioms strictlyIncreasingThrough
#print axioms block_boundary_descent
#print axioms dual_violation

end JandhyalaReview18
