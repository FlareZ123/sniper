import Std
set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
namespace Buffer103

def linear (occ : Nat → Bool) : Nat → List Nat
  | 0 => [0]
  | n+1 => if occ (n+1) then linear occ n ++ [n+1] else (n+1) :: linear occ n

theorem linear_mem (occ : Nat → Bool) (n i : Nat) : i ∈ linear occ n ↔ i ≤ n := by
  induction n with
  | zero => simp [linear]
  | succ n ih =>
    rw [linear]
    split <;> simp [ih] <;> omega

theorem linear_nodup (occ : Nat → Bool) (n : Nat) : (linear occ n).Nodup := by
  induction n with
  | zero => simp [linear]
  | succ n ih =>
    rw [linear]
    split
    · rw [List.nodup_append]
      refine ⟨ih, by simp, ?_⟩
      intro a ha b hb
      have ha' := (linear_mem occ n a).mp ha
      simp at hb
      omega
    · rw [List.nodup_cons]
      exact ⟨by simp [linear_mem], ih⟩

theorem linear_len (occ : Nat → Bool) (n : Nat) : (linear occ n).length = n+1 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [linear]; split <;> simp [ih]

theorem linear_order (occ : Nat → Bool) (n i : Nat) (hi : i < n) :
    if occ (i+1) then (linear occ n).idxOf i < (linear occ n).idxOf (i+1)
    else (linear occ n).idxOf (i+1) < (linear occ n).idxOf i := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases hn : i = n
    · subst i
      have hmem : n ∈ linear occ n := (linear_mem occ n n).mpr (Nat.le_refl n)
      have hnmem : n+1 ∉ linear occ n := by simp [linear_mem]
      have hlt : (linear occ n).idxOf n < (linear occ n).length := List.idxOf_lt_length_iff.mpr hmem
      rw [linear]
      cases h : occ (n+1)
      · simp [h, List.idxOf_cons, show n+1 ≠ n by omega]
      · simp [h, List.idxOf_append, hmem, hnmem, hlt]
    · have hlt : i < n := by omega
      have hp := ih hlt
      have hm : i ∈ linear occ n := (linear_mem occ n i).mpr (by omega)
      have hm' : i+1 ∈ linear occ n := (linear_mem occ n (i+1)).mpr (by omega)
      rw [linear]
      cases h : occ (n+1)
      · simp [h, List.idxOf_cons, show n+1 ≠ i by omega, show n+1 ≠ i+1 by omega, show n ≠ i by omega]
        simpa using hp
      · simp [h, List.idxOf_append, hm, hm']
        exact hp

def schedule (occ : Nat → Bool) (n : Nat) : List Nat := linear occ (n-1) ++ [n]

theorem schedule_mem (occ : Nat → Bool) (n i : Nat) (hn : 1 ≤ n) :
    i ∈ schedule occ n ↔ i ≤ n := by
  simp [schedule, linear_mem]
  omega

theorem schedule_nodup (occ : Nat → Bool) (n : Nat) (hn : 1 ≤ n) : (schedule occ n).Nodup := by
  rw [schedule, List.nodup_append]
  refine ⟨linear_nodup _ _, by simp, ?_⟩
  intro a ha b hb
  have ha' := (linear_mem occ (n-1) a).mp ha
  simp at hb
  omega

theorem schedule_len (occ : Nat → Bool) (n : Nat) (hn : 1 ≤ n) :
    (schedule occ n).length = n+1 := by
  simp [schedule, linear_len]
  omega

def pred (n i : Nat) : Nat := if i=0 then n else i-1

def succ (n i : Nat) : Nat := if i=n then 0 else i+1

theorem schedule_order (occ : Nat → Bool) (n i : Nat) (hn : 1 ≤ n) (hi : i ≤ n)
    (h0 : occ 0 = false) (h1 : occ n = true) :
    if occ i then (schedule occ n).idxOf (pred n i) < (schedule occ n).idxOf i
    else (schedule occ n).idxOf i < (schedule occ n).idxOf (pred n i) := by
  by_cases hz : i=0
  · subst i
    have hm : 0 ∈ linear occ (n-1) := (linear_mem occ (n-1) 0).mpr (by omega)
    have hnm : n ∉ linear occ (n-1) := by simp [linear_mem]; omega
    have hlt := List.idxOf_lt_length_iff.mpr hm
    simp [h0, pred, schedule, List.idxOf_append, hm, hnm, hlt]
  by_cases he : i=n
  · subst i
    have hm : n-1 ∈ linear occ (n-1) := (linear_mem occ (n-1) (n-1)).mpr (Nat.le_refl _)
    have hnm : n ∉ linear occ (n-1) := by simp [linear_mem]; omega
    have hlt := List.idxOf_lt_length_iff.mpr hm
    simp [h1, pred, show n ≠ 0 by omega, schedule, List.idxOf_append, hm, hnm, hlt]
  have heq : i-1+1=i := by omega
  have hp := linear_order occ (n-1) (i-1) (by omega)
  rw [heq] at hp
  have hm : i ∈ linear occ (n-1) := (linear_mem occ _ _).mpr (by omega)
  have hm' : i-1 ∈ linear occ (n-1) := (linear_mem occ _ _).mpr (by omega)
  simpa [pred, hz, schedule, List.idxOf_append, hm, hm'] using hp

-- A local row state has precisely three variable membership bits: outgoing,
-- incoming and the circulating external buffer. All other labels stay fixed.
structure Bits where
  out : Bool
  inc : Bool
  buf : Bool
  deriving DecidableEq, Repr

def bits (occ outDone inDone : Bool) : Bits :=
  ⟨!outDone, inDone, xor (xor occ outDone) inDone⟩

def validPrefix (occ outDone inDone : Bool) : Prop :=
  if occ then outDone = true → inDone = true else inDone = true → outDone = true

def allowed (occ : Bool) (z : Bits) : Prop :=
  z = bits occ false false ∨ z = bits occ true true ∨
    z = (if occ then bits occ false true else bits occ true false)

theorem bits_allowed (occ outDone inDone : Bool) (h : validPrefix occ outDone inDone) :
    allowed occ (bits occ outDone inDone) := by
  cases occ <;> cases outDone <;> cases inDone <;> simp_all [validPrefix, allowed, bits, xor]

theorem outgoing_exchange (occ inDone : Bool) (h : inDone = occ) :
    (bits occ false inDone).out = true ∧ (bits occ false inDone).buf = false ∧
    bits occ true inDone = { bits occ false inDone with out := false, buf := true } := by
  subst inDone
  cases occ <;> decide

theorem incoming_exchange (occ outDone : Bool) (h : outDone = !occ) :
    (bits occ outDone false).inc = false ∧ (bits occ outDone false).buf = true ∧
    bits occ outDone true = { bits occ outDone false with inc := true, buf := false } := by
  subst outDone
  cases occ <;> decide

-- Use the constructed schedule's exact positions as timestamps.
def done (occ : Nat → Bool) (n e t : Nat) : Bool := decide ((schedule occ n).idxOf e < t)

def rowBits (occ : Nat → Bool) (n i t : Nat) : Bits :=
  bits (occ i) (done occ n i t) (done occ n (pred n i) t)

theorem prefix_valid (occ : Nat → Bool) (n i t : Nat) (hn : 1 ≤ n) (hi : i ≤ n)
    (h0 : occ 0 = false) (h1 : occ n = true) :
    validPrefix (occ i) (done occ n i t) (done occ n (pred n i) t) := by
  have ho := schedule_order occ n i hn hi h0 h1
  cases h : occ i <;> simp [h, validPrefix, done] at * <;> omega

theorem all_intermediate_rows_allowed (occ : Nat → Bool) (n i t : Nat) (hn : 1 ≤ n) (hi : i ≤ n)
    (h0 : occ 0 = false) (h1 : occ n = true) : allowed (occ i) (rowBits occ n i t) :=
  bits_allowed _ _ _ (prefix_valid occ n i t hn hi h0 h1)

theorem row_start_end (occ : Nat → Bool) (n i : Nat) (hn : 1 ≤ n) (hi : i ≤ n) :
    rowBits occ n i 0 = bits (occ i) false false ∧
    rowBits occ n i (n+1) = bits (occ i) true true := by
  have hp : pred n i ≤ n := by simp [pred]; split <;> omega
  have hmem := (schedule_mem occ n i hn).mpr hi
  have hmem' := (schedule_mem occ n (pred n i) hn).mpr hp
  have hx := List.idxOf_lt_length_iff.mpr hmem
  have hy := List.idxOf_lt_length_iff.mpr hmem'
  rw [schedule_len occ n hn] at hx hy
  simp [rowBits, done, hx, hy]

theorem pred_succ (n e : Nat) (hn : 1 ≤ n) (he : e ≤ n) : pred n (succ n e) = e := by
  by_cases h : e=n <;> simp [pred, succ, h] <;> omega

theorem succ_bound (n e : Nat) (he : e ≤ n) : succ n e ≤ n := by
  simp [succ]; split <;> omega

-- At the scheduled edge, the sending row has its outgoing label and no
-- buffer; the receiving row has the buffer and lacks the incoming label.
-- The before/after bits are exactly the two literal exchange updates.
theorem scheduled_exchange (occ : Nat → Bool) (n e t : Nat) (hn : 1 ≤ n) (he : e ≤ n)
    (h0 : occ 0 = false) (h1 : occ n = true)
    (ht : (schedule occ n).idxOf e = t) :
    let j := succ n e
    (rowBits occ n e t).out = true ∧ (rowBits occ n e t).buf = false ∧
    (rowBits occ n j t).inc = false ∧ (rowBits occ n j t).buf = true ∧
    rowBits occ n e (t+1) = { rowBits occ n e t with out := false, buf := true } ∧
    rowBits occ n j (t+1) = { rowBits occ n j t with inc := true, buf := false } := by
  let j := succ n e
  have hj : j ≤ n := succ_bound n e he
  have hp : pred n j = e := pred_succ n e hn he
  have ho := schedule_order occ n e hn he h0 h1
  have hi := schedule_order occ n j hn hj h0 h1
  rw [hp, ht] at hi
  rw [ht] at ho
  have out0 : done occ n e t = false := by simp [done, ht]
  have out1 : done occ n e (t+1) = true := by simp [done, ht]
  have prev0 : done occ n (pred n e) t = occ e := by
    cases h : occ e <;> simp [h, done] at * <;> omega
  have prev1 : done occ n (pred n e) (t+1) = occ e := by
    cases h : occ e <;> simp [h, done] at * <;> omega
  have next0 : done occ n j t = !(occ j) := by
    cases h : occ j <;> simp [h, done] at * <;> omega
  have next1 : done occ n j (t+1) = !(occ j) := by
    cases h : occ j <;> simp [h, done] at * <;> omega
  have hs := outgoing_exchange (occ e) (occ e) rfl
  have hr := incoming_exchange (occ j) (!(occ j)) rfl
  change (rowBits occ n e t).out = true ∧ (rowBits occ n e t).buf = false ∧
    (rowBits occ n j t).inc = false ∧ (rowBits occ n j t).buf = true ∧
    rowBits occ n e (t+1) = _ ∧ rowBits occ n j (t+1) = _
  change (rowBits occ n e t).out = true ∧ (rowBits occ n e t).buf = false ∧
    (rowBits occ n j t).inc = false ∧ (rowBits occ n j t).buf = true ∧
    rowBits occ n e (t+1) = { rowBits occ n e t with out := false, buf := true } ∧
    rowBits occ n j (t+1) = { rowBits occ n j t with inc := true, buf := false }
  simp only [rowBits, out0, out1, prev0, prev1, hp, next0, next1]
  exact ⟨hs.1, hs.2.1, hr.1, hr.2.1, hs.2.2, hr.2.2⟩

#print axioms linear_order
#print axioms schedule_mem
#print axioms schedule_nodup
#print axioms schedule_len
#print axioms schedule_order
#print axioms bits_allowed
#print axioms row_start_end
#print axioms all_intermediate_rows_allowed
#print axioms scheduled_exchange
end Buffer103
