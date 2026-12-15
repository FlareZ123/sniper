import Std
set_option linter.unusedSimpArgs false

/-! Finite rank-color bijection for the nearest-predecessor record process.
Rank indices are zero-based. Inserting at r evicts the last rank;
transfer its color to the newly inserted rank r. This module checks
exact rank remapping and the reverse-word bijection, not probability,
Poisson thinning, renewal theory, or the complex analytic tail theorem. -/
namespace HuangColor53

abbrev Rank (n : Nat) := Fin (n + 1)

def forward {n : Nat} (r i : Rank n) : Rank n :=
  if h : i.val = n then r
  else if h' : i.val < r.val then i
  else ⟨i.val + 1, by have := i.isLt; omega⟩

def backward {n : Nat} (r j : Rank n) : Rank n :=
  if h : j.val = r.val then Fin.last n
  else if h' : j.val < r.val then j
  else ⟨j.val - 1, by have := j.isLt; omega⟩

theorem backward_forward {n : Nat} (r i : Rank n) :
    backward r (forward r i) = i := by
  apply Fin.ext
  have hi := i.isLt
  have hr := r.isLt
  simp only [forward, backward]
  split <;> rename_i h
  · simp [h, Fin.last]
  · split <;> rename_i h'
    · simp [show i.val ≠ r.val by omega]
    · simp only [Fin.val_mk]
      split <;> rename_i h''
      · omega
      · split <;> rename_i h'''
        · omega
        · simp only [Fin.val_mk]; omega

theorem forward_backward {n : Nat} (r j : Rank n) :
    forward r (backward r j) = j := by
  apply Fin.ext
  have hj := j.isLt
  have hr := r.isLt
  simp only [forward, backward]
  split <;> rename_i h
  · simp [Fin.last, h]
  · split <;> rename_i h'
    · simp [show j.val ≠ n by omega]
    · simp only [Fin.val_mk]
      split <;> rename_i h''
      · omega
      · split <;> rename_i h'''
        · omega
        · simp only [Fin.val_mk]; omega

theorem forward_last {n : Nat} (r : Rank n) :
    forward r (Fin.last n) = r := by
  simp [forward, Fin.last]

theorem forward_before {n : Nat} (r i : Rank n) (h : i.val < r.val) :
    forward r i = i := by
  have hr := r.isLt
  simp [forward, show i.val ≠ n by omega, h]

theorem forward_shift {n : Nat} (r i : Rank n) (h : r.val ≤ i.val) (hl : i.val < n) :
    (forward r i).val = i.val + 1 := by
  simp [forward, show i.val ≠ n by omega, show ¬ i.val < r.val by omega]

structure Coloring (n : Nat) where
  colorAt : Rank n → Rank n
  rankOf : Rank n → Rank n
  colorAt_rankOf : ∀ c, colorAt (rankOf c) = c
  rankOf_colorAt : ∀ r, rankOf (colorAt r) = r

def identity (n : Nat) : Coloring n := ⟨id, id, fun _ => rfl, fun _ => rfl⟩

def previous {n : Nat} (post : Coloring n) (r : Rank n) : Coloring n where
  colorAt := fun i => post.colorAt (forward r i)
  rankOf := fun c => backward r (post.rankOf c)
  colorAt_rankOf := by intro c; simp [forward_backward, post.colorAt_rankOf]
  rankOf_colorAt := by intro i; simp [post.rankOf_colorAt, backward_forward]

theorem transfer_evicted_color {n : Nat} (post : Coloring n) (r : Rank n) :
    (previous post r).colorAt (Fin.last n) = post.colorAt r := by
  simp [previous, forward_last]

-- Input words are in reverse chronological order.
def encode {n : Nat} (post : Coloring n) : List (Rank n) → List (Rank n)
  | [] => []
  | r :: rs => post.colorAt r :: encode (previous post r) rs

def decode {n : Nat} (post : Coloring n) : List (Rank n) → List (Rank n)
  | [] => []
  | c :: cs =>
    let r := post.rankOf c
    r :: decode (previous post r) cs

theorem decode_encode {n : Nat} (post : Coloring n) (rs : List (Rank n)) :
    decode post (encode post rs) = rs := by
  induction rs generalizing post with
  | nil => rfl
  | cons r rs ih =>
    simp [encode, decode, post.rankOf_colorAt, ih]

theorem encode_decode {n : Nat} (post : Coloring n) (cs : List (Rank n)) :
    encode post (decode post cs) = cs := by
  induction cs generalizing post with
  | nil => rfl
  | cons c cs ih =>
    simp [encode, decode, post.colorAt_rankOf, ih]

theorem encode_length {n : Nat} (post : Coloring n) (rs : List (Rank n)) :
    (encode post rs).length = rs.length := by
  induction rs generalizing post with
  | nil => rfl
  | cons r rs ih => simp [encode, ih]

theorem decode_length {n : Nat} (post : Coloring n) (cs : List (Rank n)) :
    (decode post cs).length = cs.length := by
  induction cs generalizing post with
  | nil => rfl
  | cons c cs ih => simp [decode, ih]

-- Arithmetic equivalence for the two discrete midpoint/tie rules.
theorem midpoint_positive_eviction (i j : Nat) (hi : 1 ≤ i) :
    2*i - 1 < j ↔ 2*i ≤ j := by omega

theorem midpoint_negative_eviction (i j : Nat) :
    2*i < j ↔ 2*i+1 ≤ j := by omega

theorem positive_terminal (i m : Nat) (hi : 1 ≤ i) :
    2*i-1 ≤ m ↔ 2*i ≤ m+1 := by omega

end HuangColor53

#print axioms HuangColor53.backward_forward
#print axioms HuangColor53.forward_backward
#print axioms HuangColor53.forward_last
#print axioms HuangColor53.forward_before
#print axioms HuangColor53.forward_shift
#print axioms HuangColor53.transfer_evicted_color
#print axioms HuangColor53.decode_encode
#print axioms HuangColor53.encode_decode
#print axioms HuangColor53.encode_length
#print axioms HuangColor53.decode_length
#print axioms HuangColor53.midpoint_positive_eviction
#print axioms HuangColor53.midpoint_negative_eviction
#print axioms HuangColor53.positive_terminal
