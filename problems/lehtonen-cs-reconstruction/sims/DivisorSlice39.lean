import Std

namespace DivisorSlice39

def sumN : List Nat -> Nat
  | [] => 0
  | x :: xs => x + sumN xs

theorem residue_sum_bound (d : Nat) (hd : 0 < d) :
    forall r : List Nat, (forall x, x ∈ r -> x < d) -> sumN r <= r.length * (d - 1) := by
  intro r
  induction r with
  | nil =>
      intro hr
      simp [sumN]
  | cons x xs ih =>
      intro hr
      have hx : x <= d - 1 := by
        have hxlt : x < d := hr x (by simp)
        omega
      have hxs : forall y, y ∈ xs -> y < d := by
        intro y hy
        exact hr y (by simp [hy])
      have ih' := ih hxs
      simp only [sumN, List.length_cons, Nat.add_mul, Nat.one_mul]
      omega

theorem positive_slice_units (d k m q : Nat) (r : List Nat)
    (hd : 0 < d)
    (hr : forall x, x ∈ r -> x < d)
    (hlen : r.length = k)
    (hm : k * (d - 1) < m)
    (hdiv : m = sumN r + d * q) :
    0 < q := by
  have hsum := residue_sum_bound d hd r hr
  have hsum' : sumN r <= k * (d - 1) := by simpa [hlen] using hsum
  cases q with
  | zero => simp at hdiv; omega
  | succ q => simp

theorem mul_pred_add (d p : Nat) (hp : 0 < p) :
    d * (p - 1) + d = d * p := by
  cases p with
  | zero => omega
  | succ p =>
      simp [Nat.mul_succ]

theorem reciprocal_slice_rounding (k d h t m r q : Nat)
    (hk : 2 <= k) (hd : 0 < d) (hh : 2 <= h)
    (hmass : m + d * t = r + d * (q + t))
    (hres : r <= k * (d - 1))
    (hvis : (k - 1) * (h * d - 1) <= m + d * t) :
    (k - 1) * (h - 1) <= q + t := by
  let K := k - 1
  let H := h - 1
  have hK : 0 < K := by dsimp [K]; omega
  have hH : 0 < H := by dsimp [H]; omega
  have hKval : K = k - 1 := rfl
  have hKplus : K + 1 = k := by dsimp [K]; omega
  have hHplus : H + 1 = h := by dsimp [H]; omega
  have hP : 0 < K * H := Nat.mul_pos hK hH
  have hmul : (H + 1) * d = H * d + d := by
    rw [Nat.add_mul]
    simp
  have hsub : (H + 1) * d - 1 = H * d + (d - 1) := by
    rw [hmul]
    omega
  have hId : K * ((H + 1) * d - 1) = (K + 1) * (d - 1) + d * (K * H - 1) + 1 := by
    calc
      K * ((H + 1) * d - 1) = K * (H * d + (d - 1)) := by rw [hsub]
      _ = K * (H * d) + K * (d - 1) := by rw [Nat.mul_add]
      _ = (K * H) * d + K * (d - 1) := by rw [Nat.mul_assoc]
      _ = d * (K * H) + K * (d - 1) := by rw [Nat.mul_comm (K * H) d]
      _ = (K + 1) * (d - 1) + d * (K * H - 1) + 1 := by
        have hKexp : (K + 1) * (d - 1) = K * (d - 1) + (d - 1) := by
          rw [Nat.add_mul]
          simp
        have hPred := mul_pred_add d (K * H) hP
        omega
  have hA : K * ((H + 1) * d - 1) <= r + d * (q + t) := by
    rw [← hmass, hKval, hHplus]
    exact hvis
  have hB : (K + 1) * (d - 1) + d * (K * H - 1) + 1 <= r + d * (q + t) := by
    rw [← hId]
    exact hA
  have hres' : r <= (K + 1) * (d - 1) := by simpa [hKplus] using hres
  have hC : d * (K * H - 1) + 1 <= d * (q + t) := by
    omega
  have hD : K * H <= q + t := by
    by_cases hq : K * H <= q + t
    · exact hq
    · have hle : q + t <= K * H - 1 := by omega
      have hmul' := Nat.mul_le_mul_left d hle
      omega
  simpa [K, H] using hD

def coordSum {k : Nat} : List Nat -> List (Fin k) -> Fin k -> Nat
  | [], _, _ => 0
  | _, [], _ => 0
  | w :: ws, l :: ls, i => (if l = i then w else 0) + coordSum ws ls i

theorem coordSum_mod_eq {k : Nat} (d : Nat) :
    forall (ps : List (Nat × Nat)) (labels : List (Fin k)),
      labels.length = ps.length ->
      (forall p, p ∈ ps -> p.1 % d = p.2 % d) ->
      forall i : Fin k,
        coordSum (ps.map Prod.fst) labels i % d =
        coordSum (ps.map Prod.snd) labels i % d := by
  intro ps
  induction ps with
  | nil =>
      intro labels hlen hcompat i
      cases labels with
      | nil => simp [coordSum]
      | cons l ls => simp at hlen
  | cons p ps ih =>
      intro labels hlen hcompat i
      cases labels with
      | nil => simp at hlen
      | cons l ls =>
          have hhead : p.1 % d = p.2 % d := hcompat p (by simp)
          have htail : forall q, q ∈ ps -> q.1 % d = q.2 % d := by
            intro q hq
            exact hcompat q (by simp [hq])
          have hlen' : ls.length = ps.length := by simp at hlen; omega
          have hrec := ih ls hlen' htail i
          by_cases hli : l = i
          · simp [coordSum, hli, Nat.add_mod, hhead, hrec]
          · simp [coordSum, hli, hrec]

def DivisorCompatible (d : Nat) (p : Nat × Nat) : Prop :=
  (p.1 = 1 ∧ p.2 = 1) ∨ (exists u v, p.1 = d * u ∧ p.2 = d * v)

theorem divisorCompatible_mod (d : Nat) (p : Nat × Nat)
    (hp : DivisorCompatible d p) : p.1 % d = p.2 % d := by
  rcases hp with hunit | ⟨u, v, hu, hv⟩
  · exact congrArg (fun z : Nat => z % d) (hunit.1.trans hunit.2.symm)
  · rw [hu, hv]
    simp

def PairingEdge (k : Nat) (P : List (Nat × Nat))
    (x y : Fin k → Nat) : Prop :=
  exists labels : List (Fin k),
    labels.length = P.length ∧
    (forall i, x i = coordSum (P.map Prod.fst) labels i) ∧
    (forall i, y i = coordSum (P.map Prod.snd) labels i)

theorem pairingEdge_preserves_residue {k : Nat} (d : Nat)
    (P : List (Nat × Nat)) (x y : Fin k → Nat)
    (hP : forall p, p ∈ P -> p.1 % d = p.2 % d)
    (hxy : PairingEdge k P x y) :
    forall i, x i % d = y i % d := by
  rcases hxy with ⟨labels, hlen, hx, hy⟩
  intro i
  rw [hx i, hy i]
  exact coordSum_mod_eq d P labels hlen hP i

theorem divisorPairing_preserves_residue {k : Nat} (d : Nat)
    (P : List (Nat × Nat)) (x y : Fin k → Nat)
    (hP : forall p, p ∈ P -> DivisorCompatible d p)
    (hxy : PairingEdge k P x y) :
    forall i, x i % d = y i % d := by
  apply pairingEdge_preserves_residue d P x y
  · intro p hp
    exact divisorCompatible_mod d p (hP p hp)
  · exact hxy

end DivisorSlice39
