import Std

namespace BinaryFiber105

/-- Integer numerator of a finite binary word. -/
def num : List Bool → Nat
  | [] => 0
  | b::bs => (if b then 2^bs.length else 0) + num bs

theorem num_lt (bs : List Bool) : num bs < 2^bs.length := by
  induction bs with
  | nil => simp [num]
  | cons b bs ih =>
    cases b <;> simp [num, Nat.pow_succ] <;> omega

theorem num_injective_equal_length (xs ys : List Bool)
    (hlen : xs.length = ys.length) (hnum : num xs = num ys) : xs = ys := by
  induction xs generalizing ys with
  | nil =>
    cases ys with
    | nil => rfl
    | cons y ys => simp at hlen
  | cons x xs ih =>
    cases ys with
    | nil => simp at hlen
    | cons y ys =>
      have hlen' : xs.length = ys.length := by simpa using hlen
      have hx := num_lt xs
      have hy := num_lt ys
      rw [hlen'] at hx
      cases x <;> cases y <;> simp [num, hlen'] at hnum
      · congr; exact ih ys hlen' hnum
      · omega
      · omega
      · congr; exact ih ys hlen' (by omega)

/-- Signed prefix numerator, with denominator 2^length. The signed sum
    differs from twice the unsigned numerator by a fixed offset. -/
def signNum (bs : List Bool) : Int := 2*(num bs : Int) - ((2^bs.length : Nat) : Int) + 1

theorem signNum_injective (xs ys : List Bool)
    (hlen : xs.length=ys.length) (h : signNum xs = signNum ys) : xs=ys := by
  have hn : num xs = num ys := by
    simp only [signNum, hlen] at h
    omega
  exact num_injective_equal_length xs ys hlen hn

/-- Different signed binary prefixes of the same length are spaced by at
    least two units in their common integer numerator. -/
theorem signNum_spacing (xs ys : List Bool)
    (hlen : xs.length=ys.length) (h : xs ≠ ys) :
    signNum xs+2 <= signNum ys ∨ signNum ys+2 <= signNum xs := by
  have hn : num xs ≠ num ys := by
    intro he
    exact h (num_injective_equal_length xs ys hlen he)
  simp only [signNum, hlen]
  omega

/-- Exact signed coefficient bound for a finite block of plus/minus terms. -/
def signedCount : List Bool → Int
  | [] => 0
  | b::bs => (if b then 1 else -1)+signedCount bs

theorem signedCount_bound (bs : List Bool) :
    -((bs.length : Nat) : Int) <= signedCount bs ∧ signedCount bs <= (bs.length : Int) := by
  induction bs with
  | nil => simp [signedCount]
  | cons b bs ih => cases b <;> simp [signedCount] <;> omega

/-- Counting complement indices: a prefix containing s reserved slots has
    N-s binary digits, and concatenation with the reserved digits is unique
    once the locations are fixed. -/
def project (mask : List Bool) (bits : List Bool) : List Bool × List Bool :=
  match mask,bits with
  | m::ms,b::bs =>
    let (main,reserve) := project ms bs
    if m then (main,b::reserve) else (b::main,reserve)
  | _,_ => ([],[])

theorem project_injective (mask xs ys : List Bool)
    (hx : mask.length=xs.length) (hy : mask.length=ys.length)
    (h : project mask xs=project mask ys) : xs=ys := by
  induction mask generalizing xs ys with
  | nil =>
    have ex : xs=[] := List.length_eq_zero_iff.mp (by simpa using hx.symm)
    have ey : ys=[] := List.length_eq_zero_iff.mp (by simpa using hy.symm)
    rw [ex,ey]
  | cons m ms ih =>
    cases xs with
    | nil => simp at hx
    | cons x xs =>
      cases ys with
      | nil => simp at hy
      | cons y ys =>
        have hxl : ms.length=xs.length := by simpa using hx
        have hyl : ms.length=ys.length := by simpa using hy
        cases e1 : project ms xs with
        | mk p q =>
          cases e2 : project ms ys with
          | mk r s =>
            cases m <;> simp [project,e1,e2] at h
            · obtain ⟨⟨he,hp⟩,hq⟩ := h
              have htail : project ms xs=project ms ys := by rw [e1,e2,hp,hq]
              rw [he,ih xs ys hxl hyl htail]
            · obtain ⟨hp,he,hq⟩ := h
              have htail : project ms xs=project ms ys := by rw [e1,e2,hp,hq]
              rw [he,ih xs ys hxl hyl htail]

#print axioms num_lt
#print axioms num_injective_equal_length
#print axioms signNum_injective
#print axioms signNum_spacing
#print axioms signedCount_bound
#print axioms project_injective

end BinaryFiber105
