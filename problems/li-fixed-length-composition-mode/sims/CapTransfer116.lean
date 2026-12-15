import Std

/-- Lower and upper endpoints of the feasible first coordinate in x+y=e,
    with 0<=x<=p and 0<=y<=q. -/
def fiberLower (e q : Nat) : Nat := e - q
def fiberUpper (e p : Nat) : Nat := min e p

theorem endpoint_increments (e p q h : Nat) (hq : p + h <= q) :
    let l := fiberLower e q
    let l' := fiberLower e (q - h)
    let u := fiberUpper e p
    let u' := fiberUpper e (p + h)
    let alpha := l' - l
    let beta := u' - u
    alpha <= beta /\ beta <= h /\ alpha <= e - l - u := by
  dsimp [fiberLower, fiberUpper]
  omega

theorem endpoint_reconstruction (e p q h : Nat) (hq : p + h <= q) :
    let l := fiberLower e q
    let l' := fiberLower e (q - h)
    let u := fiberUpper e p
    let u' := fiberUpper e (p + h)
    let alpha := l' - l
    let beta := u' - u
    l' = l + alpha /\ u' = u + beta := by
  dsimp [fiberLower, fiberUpper]
  omega

/-- The two comparison indices lie in the right fiber's support and in
    its lower half, provided the left fiber is nonempty (A<=U). -/
theorem cap_transfer_indices (A B h E L U Alpha Beta : Nat)
    (hAB : B + h <= A) (hE : E = A + B)
    (hAlpha : Alpha + L + U <= E) (hUA : A <= U) :
    let i := A - h - (L + Alpha)
    let j := U - A
    let W := (U + Beta) - (L + Alpha)
    j <= i /\ i + j <= W := by
  dsimp
  omega

theorem cap_transfer_width (A B h E L U Alpha Beta : Nat)
    (hAB : B + h <= A) (hE : E = A + B)
    (hAlpha : Alpha + L + U <= E) (hUA : A <= U) :
    let i := A - h - (L + Alpha)
    let j := U - A
    let W := (U + Beta) - (L + Alpha)
    i + j + h + Beta = W := by
  dsimp
  omega
