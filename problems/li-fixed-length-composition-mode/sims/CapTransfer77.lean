import Std

def fiberLower77 (e q : Nat) : Nat := e - q
def fiberUpper77 (e p : Nat) : Nat := min e p

theorem endpoint_transfer77 (e p q h : Nat) (hq : p + h <= q) :
    let l := fiberLower77 e q
    let l' := fiberLower77 e (q - h)
    let u := fiberUpper77 e p
    let u' := fiberUpper77 e (p + h)
    let alpha := l' - l
    let beta := u' - u
    alpha <= beta /\ beta <= h /\ alpha <= e - l - u := by
  dsimp [fiberLower77, fiberUpper77]
  omega

theorem transfer_index_geometry77 (A B h E L U Alpha Beta : Nat)
    (hAB : B + h <= A)
    (hE : E = A + B)
    (hAlpha : Alpha + L + U <= E)
    (hUA : A <= U) :
    let i := A - h - (L + Alpha)
    let j := U - A
    let W := U + Beta - (L + Alpha)
    j <= i /\ i + j <= W := by
  dsimp
  omega

theorem transfer_width_identity77 (A B h E L U Alpha Beta : Nat)
    (hAB : B + h <= A)
    (hE : E = A + B)
    (hAlpha : Alpha + L + U <= E)
    (hUA : A <= U) :
    let i := A - h - (L + Alpha)
    let j := U - A
    let W := U + Beta - (L + Alpha)
    i + j + h + Beta = W := by
  dsimp
  omega

def strictS77 (m k q b : Nat) : Nat :=
  if b = 0 then k else if q + 2 <= m then b else k + b

def strictV77 (m q b : Nat) : Nat :=
  if b = 0 then q - 1 else if q + 2 <= m then q else q - 1

theorem quotient_bound77 (m k q b : Nat)
    (hbound : q * k + b < m * k) : q + 1 <= m := by
  by_cases hmq : m <= q
  · have hmul : m * k <= q * k := Nat.mul_le_mul_right k hmq
    omega
  · omega

theorem strict_witness_parameters77 (m k q b : Nat)
    (hm : 2 <= m) (hk : 1 <= k) (hb : b < k)
    (hbound : q * k + b < m * k) (hT : 1 <= q * k + b) :
    1 <= strictS77 m k q b /\
    strictS77 m k q b < 2 * k /\
    strictV77 m q b <= m - 2 /\
    strictS77 m k q b + strictV77 m q b * k = q * k + b := by
  have hqbound : q + 1 <= m := quotient_bound77 m k q b hbound
  by_cases hb0 : b = 0
  · cases q with
    | zero => simp [hb0] at hT
    | succ q' =>
      have hqbound' : q' + 2 <= m := by omega
      simp [strictS77, strictV77, hb0, Nat.succ_mul]
      constructor
      · omega
      constructor
      · omega
      constructor
      · omega
      · omega
  · have hbpos : 1 <= b := by omega
    by_cases hq : q + 2 <= m
    · simp [strictS77, strictV77, hb0, hq]
      constructor
      · omega
      constructor
      · omega
      constructor
      · omega
      · omega
    · have hqmax : q + 1 = m := by omega
      have hqeq : q - 1 + 1 = q := by omega
      simp [strictS77, strictV77, hb0, hq]
      constructor
      · omega
      constructor
      · omega
      constructor
      · omega
      · calc
          k + b + (q - 1) * k = (q - 1) * k + k + b := by omega
          _ = (q - 1 + 1) * k + b := by
            rw [Nat.add_mul]
            simp [Nat.add_comm, Nat.add_left_comm]
          _ = q * k + b := by rw [hqeq]
