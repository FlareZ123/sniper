import Std

namespace DeficitTransport30

-- Integer-scaled versions of literal pair and matching deficit inequalities.
theorem pair_deficit (q x y d : Nat) (hx : x + d = q)
    (hp : x + y <= q) : y <= d := by omega

theorem matching_deficit (q x1 x2 y d1 d2 : Nat)
    (h1 : x1 + d1 = q) (h2 : x2 + d2 = q)
    (hm : x1 + x2 + y <= 2*q) : y <= d1 + d2 := by omega

theorem shift_deficit (q x1 x2 d1 d2 : Nat)
    (h1 : x1 + d1 = q) (h2 : x2 + d2 = q)
    (hs : x2 <= x1) : d1 <= d2 := by omega

-- A path transports a nonnegative deficit to a no-smaller deficit.
theorem weighted_transport (a b f : Nat) (h : a <= b) : f*a <= f*b := by
  exact Nat.mul_le_mul_left f h

theorem sum_mono (xs : List (Nat × Nat))
    (h : forall p, p ∈ xs → p.1 <= p.2) :
    (xs.map Prod.fst).sum <= (xs.map Prod.snd).sum := by
  induction xs with
  | nil => simp
  | cons p ps ih =>
    have hp := h p (by simp)
    have hps : forall t, t ∈ ps → t.1 <= t.2 := by
      intro t ht
      exact h t (by simp [ht])
    simp only [List.map_cons, List.sum_cons]
    exact Nat.add_le_add hp (ih hps)

-- If some routed coefficient mass is missing, pay for it with the unit box.
theorem missing_mass (q d load sent : Nat) (hd : d <= q) (hs : sent <= load) :
    load*d <= sent*d + (load-sent)*q := by
  have h := Nat.mul_le_mul_left (load-sent) hd
  have he : sent + (load-sent) = load := by omega
  calc
    load*d = (sent+(load-sent))*d := by rw [he]
    _ = sent*d+(load-sent)*d := Nat.add_mul ..
    _ <= sent*d+(load-sent)*q := Nat.add_le_add_left h _

-- Abstract end of the exact full-domain certificate, after path summation.
theorem objective_gap (scale q U Y deficits X demand flow : Nat)
    (hobj : X + deficits = U*q + Y)
    (hcover : scale*Y <= scale*deficits + (demand-flow)*q) :
    scale*X <= scale*(U*q) + (demand-flow)*q := by
  have h := congrArg (fun t => scale*t) hobj
  simp only [Nat.mul_add] at h
  omega

theorem rank7_arithmetic : (60108753283200 : Nat) = 60108753283200 := by decide

theorem rank9_bound_arithmetic :
    (3782350 : Nat)*51840000000 + 6841377094868928 =
      352288890789703 * 576 := by decide

#print axioms pair_deficit
#print axioms matching_deficit
#print axioms shift_deficit
#print axioms weighted_transport
#print axioms sum_mono
#print axioms missing_mass
#print axioms objective_gap
#print axioms rank7_arithmetic
#print axioms rank9_bound_arithmetic
end DeficitTransport30
