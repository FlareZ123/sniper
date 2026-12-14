import Std

namespace Profile144

def bx (a b : Bool) : Bool := Bool.xor a b
infixl:65 " ^. " => bx

def par : Nat → Bool
  | 0 => false
  | n+1 => !(par n)

def beta (e a c b d : Bool) : Bool :=
  (a && d) ^. (b && c) ^. (e && c && d)

theorem rectangle : ∀ p q r s a b c d : Bool,
    p ^. q = a → r ^. s = b → p ^. r = c → q ^. s = d → a ^. b = c ^. d := by decide

private theorem alternatingStep : ∀ x y base e c : Bool,
    x = base ^. (e && c) → x ^. y = e → y = base ^. (e && !c) := by decide

private theorem consecutiveStep : ∀ ab ac bc ca cb u v w e : Bool,
    ab ^. ac = u → ca ^. cb = w → ac = !ca → bc = !cb →
    u ^. v = e → v ^. w = e → ab = bc := by decide

private theorem crossStep : ∀ x y base a b e c d : Bool,
    x = y ^. ((a ^. (e && c)) && d) → y = base ^. (b && c) →
    x = base ^. beta e a c b d := by decide

theorem alternatingSeq (f : Nat → Bool) (e : Bool) (n : Nat)
    (h : ∀ i, i+1 < n → f i ^. f (i+1) = e) :
    ∀ i, i < n → f i = f 0 ^. (e && par i) := by
  intro i
  induction i with
  | zero => intro _; simp [par, bx]
  | succ i ih =>
    intro hi
    have h1 := ih (by omega)
    have h2 := h i hi
    change f (i+1) = f 0 ^. (e && !(par i))
    exact alternatingStep _ _ _ _ _ h1 h2

-- A path normal form. The Boolean arc convention is arbitrary, provided
-- reversing an arc negates its bit. Index bounds prevent use outside the path.
theorem pathNormalForm (arc : Nat → Nat → Bool) (eps : Nat → Bool)
    (e : Bool) (n : Nat)
    (anti : ∀ i j, i < j → j < n → arc i j = !(arc j i))
    (ep : ∀ i, i+1 < n → eps i ^. eps (i+1) = e)
    (profile : ∀ i k, i+1 < n → k < n → k ≠ i → k ≠ i+1 →
        arc k i ^. arc k (i+1) = eps k) :
    ∀ i j, i < j → j < n →
      arc i j = arc 0 1 ^. (eps i && par (j-i-1)) := by
  have tstep : ∀ i, i+2 < n → arc i (i+1) = arc (i+1) (i+2) := by
    intro i hi
    have h1 := profile (i+1) i hi (by omega) (by omega) (by omega)
    have h2 := profile i (i+2) (by omega) hi (by omega) (by omega)
    have h3 := anti i (i+2) (by omega) hi
    have h4 := anti (i+1) (i+2) (by omega) hi
    have h5 := ep i (by omega)
    have h6 := ep (i+1) hi
    simp only [Nat.add_assoc] at h1 h6
    exact consecutiveStep _ _ _ _ _ _ _ _ _ h1 h2 h3 h4 h5 h6
  have tconst : ∀ i, i+1 < n → arc i (i+1) = arc 0 1 := by
    intro i
    induction i with
    | zero => intro _; rfl
    | succ i ih =>
      intro hi
      have h := tstep i (by omega)
      exact h.symm.trans (ih (by omega))
  have allD : ∀ d i, i+d+1 < n →
      arc i (i+d+1) = arc 0 1 ^. (eps i && par d) := by
    intro d
    induction d with
    | zero =>
      intro i hi
      simpa [par, bx] using tconst i (by omega)
    | succ d ih =>
      intro i hi
      have h1 := ih i (by omega)
      have h2 := profile (i+d+1) i (by omega) (by omega) (by omega) (by omega)
      have hn : i+(d+1)+1 = i+d+1+1 := by omega
      rw [hn]
      change arc i (i+d+1+1) = arc 0 1 ^. (eps i && !(par d))
      exact alternatingStep _ _ _ _ _ h1 h2
  intro i j hij hj
  have h := allD (j-i-1) i (by omega)
  have he : i+(j-i-1)+1 = j := by omega
  rwa [he] at h

theorem crossNormalForm (arc : Nat → Nat → Bool) (a b e : Bool) (n m : Nat)
    (row : ∀ i j, i<n → j+1<m → arc i j ^. arc i (j+1) = a ^. (e && par i))
    (col : ∀ i j, i+1<n → j<m → arc i j ^. arc (i+1) j = b ^. (e && par j)) :
    ∀ i j, i<n → j<m → arc i j = arc 0 0 ^. beta e a (par i) b (par j) := by
  intro i j hi hj
  have h1 := alternatingSeq (arc i) (a ^. (e && par i)) m (fun k hk => row i k hi hk) j hj
  have h2 := alternatingSeq (fun k => arc k 0) (b ^. (e && par 0)) n (fun k hk => col k 0 hk (by omega)) i hi
  simp [par, bx] at h2
  exact crossStep _ _ _ _ _ _ _ _ h1 h2

theorem internalFlip : ∀ a e c d : Bool,
    ((a ^. (e && c)) && (true ^. c ^. d)) = a ^. beta e a c a d := by decide

theorem pairSyndrome : ∀ e a c d b z : Bool,
    beta e a c b z ^. beta e a d b z = ((c ^. d) && (b ^. (e && z))) := by decide

theorem exteriorSyndrome : ∀ r h c d : Bool,
    (r ^. (h && c)) ^. (r ^. (h && d)) = (h && (c ^. d)) := by decide

#print axioms rectangle
#print axioms alternatingSeq
#print axioms pathNormalForm
#print axioms crossNormalForm
#print axioms internalFlip
#print axioms pairSyndrome
#print axioms exteriorSyndrome

end Profile144
