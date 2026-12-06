import Lean

namespace SandwichMarked42

-- A block has a label and a number of extra copies; its length is extra + 1.
abbrev Block := Nat × Nat
abbrev Token := Nat × Bool  -- true marks the edge from the preceding letter

def blockTokens (b : Block) : List Token :=
  (b.1, false) :: List.replicate b.2 (b.1, true)

def encode (bs : List Block) : List Token := bs.flatMap blockTokens

-- Decoder stores blocks in reverse order. Invalid marks are rejected.
def step : Option (List Block) → Token → Option (List Block)
  | none, _ => none
  | some bs, (a, false) => some ((a, 0) :: bs)
  | some [], (_, true) => none
  | some ((a, e) :: bs), (b, true) =>
      if a = b then some ((a, e+1) :: bs) else none

def decodeRev (ts : List Token) : Option (List Block) :=
  ts.foldl step (some [])

theorem repeat_fold (a e n : Nat) (bs : List Block) :
    (List.replicate n (a,true)).foldl step (some ((a,e)::bs)) =
      some ((a,e+n)::bs) := by
  induction n generalizing e with
  | zero => simp
  | succ n ih =>
    rw [List.replicate_succ, List.foldl_cons]
    simp [step, ih, Nat.add_comm, Nat.add_left_comm]

theorem fold_block (a n : Nat) (bs : List Block) :
    (blockTokens (a,n)).foldl step (some bs) = some ((a,n)::bs) := by
  simp [blockTokens, step, repeat_fold]

theorem fold_encode (blocks bs : List Block) :
    (encode blocks).foldl step (some bs) = some (blocks.reverse ++ bs) := by
  induction blocks generalizing bs with
  | nil => simp [encode]
  | cons b blocks ih =>
    rcases b with ⟨a,n⟩
    change ((blockTokens (a,n)) ++ encode blocks).foldl step (some bs) = _
    rw [List.foldl_append, fold_block, ih]
    simp [List.reverse_cons, List.append_assoc]

theorem decode_encode (bs : List Block) :
    decodeRev (encode bs) = some bs.reverse := by
  simp [decodeRev, fold_encode]

theorem encode_injective {a b : List Block} (h : encode a = encode b) : a = b := by
  have h' := congrArg decodeRev h
  simp [decode_encode] at h'
  exact h'

-- If decoding a token succeeds, re-encoding appends exactly that token.
theorem step_encode {bs cs : List Block} {t : Token}
    (h : step (some bs) t = some cs) :
    encode cs.reverse = encode bs.reverse ++ [t] := by
  rcases t with ⟨a,m⟩
  cases m with
  | false =>
    simp [step] at h
    subst cs
    simp [encode, List.reverse_cons, List.flatMap_append, blockTokens]
  | true =>
    cases bs with
    | nil => simp [step] at h
    | cons b bs =>
      rcases b with ⟨x,e⟩
      by_cases eq : x=a
      · subst x
        simp [step] at h
        subst cs
        simp [encode, List.reverse_cons, List.flatMap_append, blockTokens,
          List.replicate_succ, List.append_assoc]
        rw [← List.replicate_succ, List.replicate_succ']
      · simp [step, eq] at h

-- Every valid marked token list is the encoding of its decoded blocks.
theorem fold_success {ts : List Token} {bs cs : List Block}
    (h : ts.foldl step (some bs) = some cs) :
    encode cs.reverse = encode bs.reverse ++ ts := by
  induction ts generalizing bs with
  | nil =>
    simp at h
    subst cs
    simp
  | cons t ts ih =>
    rw [List.foldl_cons] at h
    cases e : step (some bs) t with
    | none =>
      have hn : ∀ l : List Token, l.foldl step none = none := by
        intro l
        induction l with
        | nil => rfl
        | cons z zs hz => simpa [List.foldl_cons, step] using hz
      rw [e, hn] at h
      contradiction
    | some ds =>
      rw [e] at h
      rw [ih h, step_encode e, List.append_assoc]
      rfl

theorem encode_decode {ts : List Token} {bs : List Block}
    (h : decodeRev ts = some bs) : encode bs.reverse = ts := by
  simpa [encode] using fold_success (bs := []) h

#print axioms decode_encode
#print axioms encode_injective
#print axioms encode_decode
end SandwichMarked42
