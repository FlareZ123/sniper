import Std

namespace FixedSizeStar113

/-- Integer homogeneous form of the Bernoulli/power-gap inequality.
    Clearing denominators gives the nonnegative rational form used in the proof. -/
theorem powerGap (b c r : Nat) :
    (b+c)^(r+1) <= b^(r+1) + (r+1)*c*(b+c)^r := by
  induction r with
  | zero => simp
  | succ r ih =>
    have hb : b <= b+c := by omega
    calc
      (b+c)^(r+1+1) = (b+c)^(r+1)*b + (b+c)^(r+1)*c := by
        rw [Nat.pow_succ, Nat.mul_add]
      _ <= (b^(r+1)+(r+1)*c*(b+c)^r)*b+(b+c)^(r+1)*c :=
        Nat.add_le_add_right (Nat.mul_le_mul_right b ih) _
      _ = b^(r+1+1)+(r+1)*c*((b+c)^r*b)+(b+c)^(r+1)*c := by
        rw [Nat.add_mul, Nat.pow_succ b (r+1)]
        ac_rfl
      _ <= b^(r+1+1)+(r+1)*c*((b+c)^r*(b+c))+(b+c)^(r+1)*c :=
        Nat.add_le_add_right (Nat.add_le_add_left (Nat.mul_le_mul_left ((r+1)*c) (Nat.mul_le_mul_left ((b+c)^r) hb)) _) _
      _ = b^(r+1+1)+(r+1+1)*c*(b+c)^(r+1) := by
        rw [<- Nat.pow_succ (b+c) r]
        have hdist : (r+1+1)*c*(b+c)^(r+1) =
            (r+1)*c*(b+c)^(r+1)+c*(b+c)^(r+1) := by
          rw [Nat.add_mul (r+1) 1 c, Nat.one_mul, Nat.add_mul]
        rw [hdist]
        ac_rfl

/-- If the recurrence is dominated by t*a^r, then a is bounded by the
    explicit ceiling t+(r+1)c. No division or approximation is used. -/
theorem localCeiling (a c t r : Nat)
    (h : (a-c)^(r+1) <= t*a^r) : a <= t+(r+1)*c := by
  by_cases hn : a <= t+(r+1)*c
  · exact hn
  · exfalso
    have hlt : t+(r+1)*c < a := by omega
    have hc : c <= a := by
      have hh : c <= (r+1)*c := by
        rw [Nat.add_mul, Nat.one_mul]
        omega
      omega
    have hp := powerGap (a-c) c r
    rw [Nat.sub_add_cancel hc] at hp
    have hsum : a^(r+1) <= (t+(r+1)*c)*a^r := by
      calc
        a^(r+1) <= (a-c)^(r+1)+(r+1)*c*a^r := hp
        _ <= t*a^r+(r+1)*c*a^r := Nat.add_le_add_right h _
        _ = (t+(r+1)*c)*a^r := by rw [Nat.add_mul t ((r+1)*c) (a^r)]
    have ha : 0 < a := by omega
    have hpos : 0 < a^r := Nat.pow_pos ha
    have hstrict : (t+(r+1)*c)*a^r < a^(r+1) := by
      rw [Nat.pow_succ, Nat.mul_comm (a^r) a]
      exact Nat.mul_lt_mul_of_pos_right hlt hpos
    omega

/-- Bounding the product of future ratios by the same local maximum. -/
theorem productBound (a : Nat) (L : List Nat)
    (h : forall x, x ∈ L -> x <= a) : L.prod <= a^L.length := by
  induction L with
  | nil => simp
  | cons x xs ih =>
    have hx : x <= a := h x (by simp)
    have hxs : forall y, y ∈ xs -> y <= a := fun y hy => h y (by simp [hy])
    simpa [Nat.pow_succ, Nat.mul_comm] using Nat.mul_le_mul hx (ih hxs)

/-- Contradiction step for a full finite-product recurrence. -/
theorem productCeiling (a c t : Nat) (future : List Nat)
    (hf : forall x, x ∈ future -> x <= a)
    (h : (a-c)^(future.length+2) <= t*a*future.prod) :
    a <= t+(future.length+2)*c := by
  apply localCeiling a c t (future.length+1)
  calc
    (a-c)^(future.length+1+1) <= t*a*future.prod := h
    _ <= t*a*a^future.length := Nat.mul_le_mul_left (t*a) (productBound a future hf)
    _ = t*a^(future.length+1) := by rw [Nat.pow_succ]; ac_rfl

/-- Finite reverse induction, including terminal empty future lists. -/
theorem backwardInduction (L : Nat) (P : Nat -> Prop)
    (step : forall i, i <= L -> (forall j, i < j -> j <= L -> P j) -> P i) :
    forall i, i <= L -> P i := by
  have aux : forall t, forall i, i <= L -> L-i=t -> P i := by
    intro t
    induction t using Nat.strongRecOn with
    | ind t ih =>
      intro i hi heq
      apply step i hi
      intro j hij hj
      exact ih (L-j) (by omega) j hj rfl
  exact fun i hi => aux (L-i) i hi rfl

/-- Abstract forward/reverse star insertion on labelled edge indicators. -/
theorem insertDelete (base add : Nat -> Bool)
    (h : forall e, add e = true -> base e = false) :
    (fun e => (base e || add e) && !(add e)) = base := by
  funext e
  cases he : add e with
  | false => simp
  | true => simp [h e he]

theorem deleteInsert (full add : Nat -> Bool)
    (h : forall e, add e = true -> full e = true) :
    (fun e => (full e && !(add e)) || add e) = full := by
  funext e
  cases he : add e with
  | false => simp
  | true => simp [h e he]

#print axioms powerGap
#print axioms localCeiling
#print axioms productBound
#print axioms productCeiling
#print axioms backwardInduction
#print axioms insertDelete
#print axioms deleteInsert
end FixedSizeStar113
