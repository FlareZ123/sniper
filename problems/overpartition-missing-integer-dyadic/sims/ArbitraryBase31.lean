import Std

namespace ArbitraryBase31

def encode (fs : List (List Bool → Bool)) (pre xs : List Bool) : List Bool :=
  match fs, xs with
  | f :: fs', x :: xs' => xor x (f pre) :: encode fs' (pre ++ [x]) xs'
  | _, _ => []

def decode (fs : List (List Bool → Bool)) (pre ys : List Bool) : List Bool :=
  match fs, ys with
  | f :: fs', y :: ys' =>
    let x := xor y (f pre)
    x :: decode fs' (pre ++ [x]) ys'
  | _, _ => []

theorem xor_twice (x y : Bool) : xor (xor x y) y = x := by
  cases x <;> cases y <;> decide

theorem decode_encode (fs : List (List Bool → Bool)) (pre xs : List Bool)
    (h : fs.length = xs.length) : decode fs pre (encode fs pre xs) = xs := by
  induction fs generalizing pre xs with
  | nil =>
    cases xs with
    | nil => rfl
    | cons x xs => simp at h
  | cons f fs ih =>
    cases xs with
    | nil => simp at h
    | cons x xs =>
      simp only [List.length_cons, Nat.succ.injEq] at h
      simp only [encode, decode, xor_twice, ih (pre ++ [x]) xs h]

theorem encode_decode (fs : List (List Bool → Bool)) (pre ys : List Bool)
    (h : fs.length = ys.length) : encode fs pre (decode fs pre ys) = ys := by
  induction fs generalizing pre ys with
  | nil =>
    cases ys with
    | nil => rfl
    | cons y ys => simp at h
  | cons f fs ih =>
    cases ys with
    | nil => simp at h
    | cons y ys =>
      simp only [List.length_cons, Nat.succ.injEq] at h
      simp only [encode, decode, xor_twice, ih (pre ++ [xor y (f pre)]) ys h]

theorem encode_length (fs : List (List Bool → Bool)) (pre xs : List Bool)
    (h : fs.length = xs.length) : (encode fs pre xs).length = xs.length := by
  induction fs generalizing pre xs with
  | nil => cases xs <;> simp_all [encode]
  | cons f fs ih =>
    cases xs with
    | nil => simp at h
    | cons x xs =>
      simp only [List.length_cons, Nat.succ.injEq] at h
      simp [encode, ih (pre ++ [x]) xs h]

theorem ramified_bit_toggle (e v : Nat) : (1 + e + v + 1) % 2 = 1 - (1 + e + v) % 2 := by omega

theorem exact_odd_order_witness (h h' D : Nat) (hh : h' + 2 ≤ h)
    (hb : D > 2 ^ h) : D > 2 ^ (h' + 2) := by
  exact Nat.lt_of_le_of_lt (Nat.pow_le_pow_right (by decide : 0 < 2) hh) hb

#print axioms xor_twice
#print axioms decode_encode
#print axioms encode_decode
#print axioms encode_length
#print axioms ramified_bit_toggle
#print axioms exact_odd_order_witness

end ArbitraryBase31
