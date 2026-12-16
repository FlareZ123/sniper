import Std

namespace ParsedTail26

abbrev W := List Bool
abbrev a : Bool := true
abbrev b : Bool := false

def ar (n : Nat) : W := List.replicate n a
def br (n : Nat) : W := List.replicate n b

inductive Tok (B : Nat) : W → Prop
  | atok (n : Nat) : Tok B (ar (n+1) ++ [b])
  | btok (n : Nat) (hn : n+1 ≤ B) : Tok B (br (n+1) ++ [a])

inductive Parsed (B : Nat) : W → Prop
  | tailA (n : Nat) : Parsed B (ar n)
  | tailB (n : Nat) (hn : n ≤ B) : Parsed B (br n)
  | cons {t w : W} : Tok B t → Parsed B w → Parsed B (t ++ w)

inductive ParsedB (B : Nat) : W → Prop
  | tailB (n : Nat) (hn : n ≤ B) : ParsedB B (br n)
  | cons {t w : W} : Tok B t → ParsedB B w → ParsedB B (t ++ w)

theorem ParsedB.toParsed {B : Nat} {w : W} (h : ParsedB B w) : Parsed B w := by
  induction h with
  | tailB n hn => exact Parsed.tailB n hn
  | cons ht _ ih => exact Parsed.cons ht ih

theorem prepend_a {B : Nat} (_hB : 0 < B) {w : W} (h : Parsed B w) : Parsed B (a :: w) := by
  induction h with
  | tailA n => simpa [ar, List.replicate_succ] using (Parsed.tailA (B:=B) (n+1))
  | tailB n hn =>
    cases n with
    | zero => simpa [br, ar] using (Parsed.tailA (B:=B) 1)
    | succ n =>
      have ht : Tok B [a,b] := by simpa [ar] using (Tok.atok (B:=B) 0)
      simpa [br, List.replicate_succ] using (Parsed.cons ht (Parsed.tailB n (by omega)))
  | @cons t w ht hw ih =>
    cases ht with
    | atok n =>
      simpa [ar, List.replicate_succ] using (Parsed.cons (Tok.atok (B:=B) (n+1)) hw)
    | btok n hn =>
      have hab : Tok B [a,b] := by simpa [ar] using (Tok.atok (B:=B) 0)
      cases n with
      | zero => simpa [br] using Parsed.cons hab ih
      | succ n =>
        have ht : Tok B (br (n+1) ++ [a]) := Tok.btok n (by omega)
        simpa [br, List.replicate_succ, List.append_assoc] using (Parsed.cons hab (Parsed.cons ht hw))

-- If a run followed by the opposite bit prefixes another such run,
-- their lengths must be equal.
theorem run_prefix_same {x : Bool} (m n : Nat)
    (h : (List.replicate m x ++ [!x]) <+: (List.replicate n x ++ [!x])) : m=n := by
  induction m generalizing n with
  | zero =>
    cases n with
    | zero => rfl
    | succ n =>
      cases x <;> simp [List.replicate_succ] at h
  | succ m ih =>
    cases n with
    | zero =>
      cases x <;> simp [List.replicate_succ] at h
    | succ n =>
      have h' : (List.replicate m x ++ [!x]) <+: (List.replicate n x ++ [!x]) := by
        exact (List.cons_prefix_cons.mp (by simpa [List.replicate_succ] using h : x::(List.replicate m x ++ [!x]) <+: x::(List.replicate n x ++ [!x]))).2
      exact congrArg Nat.succ (ih n h')

theorem tok_prefix_eq {B : Nat} {x y : W} (hx : Tok B x) (hy : Tok B y) (h : x <+: y) : x=y := by
  cases hx with
  | atok m =>
    cases hy with
    | atok n =>
      have he := run_prefix_same (x:=a) (m+1) (n+1) (by simpa [ar] using h)
      have : m=n := by omega
      simp [this]
    | btok n hn =>
      simp [ar, br, List.replicate_succ] at h
  | btok m hm =>
    cases hy with
    | atok n =>
      simp [ar, br, List.replicate_succ] at h
    | btok n hn =>
      have he := run_prefix_same (x:=b) (m+1) (n+1) (by simpa [br] using h)
      have : m=n := by omega
      simp [this]

theorem tok_not_prefix_run {B : Nat} {t : W} (ht : Tok B t) (x : Bool) (n : Nat) : ¬ t <+: List.replicate n x := by
  intro h
  have ha : a ∈ t := by cases ht <;> simp [ar,br,List.replicate_succ]
  have hb : b ∈ t := by cases ht <;> simp [ar,br,List.replicate_succ]
  have ha' := h.sublist.subset ha
  have hb' := h.sublist.subset hb
  cases x <;> simp at ha' hb'

-- A pure b residual cut can only land within a b-run of the next token,
-- or exactly on its final a. The latter is handled by prepend_a.
theorem replicate_sum (n m : Nat) (x : Bool) : List.replicate (n+m) x = List.replicate n x ++ List.replicate m x := by
  induction n with
  | zero => simp
  | succ n ih => rw [Nat.succ_add, List.replicate_succ, ih, List.replicate_succ, List.cons_append]

theorem drop_b_run {B : Nat} (hB : 0 < B) (r : Nat) (hr : r ≤ B)
    {v z : W} (hv : Parsed B v) (he : br r ++ z = v) : Parsed B z := by
  cases r with
  | zero => simp [br] at he; exact he.symm ▸ hv
  | succ r =>
    cases hv with
    | tailA n =>
      cases n <;> simp [br, ar, List.replicate_succ] at he
    | tailB n hn =>
      have hlen := congrArg List.length he
      simp [br] at hlen
      have hn' : r+1 ≤ n := by omega
      have e : br n = br (r+1) ++ br (n-(r+1)) := by
        rw [br, br, br, ← replicate_sum]
        congr 1 <;> omega
      rw [e] at he
      have hz := List.append_cancel_left he
      rw [hz]
      exact Parsed.tailB _ (by omega)
    | @cons t w ht hw =>
      cases ht with
      | atok m => simp [br, ar, List.replicate_succ] at he
      | btok m hm =>
        have hpre : br (r+1) <+: br (m+1) ++ [a] ++ w := ⟨z,he⟩
        have hle : r+1 ≤ m+1 := by
          apply Nat.le_of_not_gt
          intro hneg
          have hle' : m+1 ≤ r+1 := by omega
          have hrep : br (r+1) = br (m+1) ++ br (r-m) := by
            rw [br, br, br, ← replicate_sum]
            congr 1 <;> omega
          rw [hrep, List.append_assoc] at he
          have hbad : br (r-m) ++ z = [a] ++ w := List.append_cancel_left (by simpa only [List.append_assoc] using he : br (m+1) ++ (br (r-m) ++ z) = br (m+1) ++ ([a] ++ w))
          have hpos : 0 < r-m := by omega
          obtain ⟨k,hk⟩ : ∃ k, r-m=k+1 := ⟨r-m-1,by omega⟩
          simp [hk,br,List.replicate_succ] at hbad
        have e : br (m+1) = br (r+1) ++ br (m-r) := by
          rw [br,br,br,← replicate_sum]
          congr 1 <;> omega
        rw [e,List.append_assoc,List.append_assoc] at he
        have hz := List.append_cancel_left he
        rw [hz]
        by_cases hmr : m-r=0
        · simpa [hmr,br] using prepend_a hB hw
        · obtain ⟨k,hk⟩ : ∃ k, m-r=k+1 := ⟨m-r-1,by omega⟩
          simpa [hk,List.append_assoc] using Parsed.cons (Tok.btok (B:=B) k (by omega)) hw

-- The asymmetry of the final partial run: any prefix difference of a
-- b-terminal parsed word and an arbitrary parsed word still parses.
theorem b_terminal_prefix_difference {B : Nat} (hB : 0 < B) {u v z : W}
    (hu : ParsedB B u) (hv : Parsed B v) (he : u ++ z = v) : Parsed B z := by
  induction hu generalizing v z with
  | tailB n hn => exact drop_b_run hB n hn hv he
  | @cons t u ht hu ih =>
    cases hv with
    | tailA n =>
      exfalso; exact tok_not_prefix_run ht a n ⟨u++z,by simpa [List.append_assoc,ar] using he⟩
    | tailB n hn =>
      exfalso; exact tok_not_prefix_run ht b n ⟨u++z,by simpa [List.append_assoc,br] using he⟩
    | @cons s v hs hv =>
      have htpre : t <+: s++v := ⟨u++z,by simpa [List.append_assoc] using he⟩
      have hspre : s <+: s++v := ⟨v,rfl⟩
      have hts : t=s := by
        rcases List.prefix_or_prefix_of_prefix htpre hspre with h|h
        · exact tok_prefix_eq ht hs h
        · exact (tok_prefix_eq hs ht h).symm
      subst s
      exact ih hv (List.append_cancel_left (by simpa only [List.append_assoc] using he : t ++ (u++z) = t ++ v))

#print axioms prepend_a
#print axioms b_terminal_prefix_difference

end ParsedTail26
