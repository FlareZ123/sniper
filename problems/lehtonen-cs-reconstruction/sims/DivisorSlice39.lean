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

def sumFin : (k : Nat) -> (Fin k -> Nat) -> Nat
  | 0, _ => 0
  | k + 1, f => f 0 + sumFin k (fun i => f i.succ)

theorem sumFin_add : forall (k : Nat) (f g : Fin k -> Nat),
    sumFin k (fun i => f i + g i) = sumFin k f + sumFin k g := by
  intro k
  induction k with
  | zero => intro f g; rfl
  | succ k ih =>
      intro f g
      change (f 0 + g 0) + sumFin k (fun i => f i.succ + g i.succ) =
        (f 0 + sumFin k (fun i => f i.succ)) + (g 0 + sumFin k (fun i => g i.succ))
      rw [ih (fun i => f i.succ) (fun i => g i.succ)]
      omega

theorem sumFin_mul : forall (k d : Nat) (f : Fin k -> Nat),
    sumFin k (fun i => d * f i) = d * sumFin k f := by
  intro k
  induction k with
  | zero => intro d f; rfl
  | succ k ih =>
      intro d f
      change d * f 0 + sumFin k (fun i => d * f i.succ) =
        d * (f 0 + sumFin k (fun i => f i.succ))
      rw [ih d (fun i => f i.succ)]
      rw [Nat.mul_add]

def DivisorPairingEdge (d k : Nat) (Q : List (Nat × Nat))
    (u : Fin k -> Nat) (x y : Fin k -> Nat) : Prop :=
  exists labels : List (Fin k),
    labels.length = Q.length ∧
    (forall i, x i = u i + d * coordSum (Q.map Prod.fst) labels i) ∧
    (forall i, y i = u i + d * coordSum (Q.map Prod.snd) labels i)

def ScaledPairingEdge (k : Nat) (Q : List (Nat × Nat))
    (v : Fin k -> Nat) (x y : Fin k -> Nat) : Prop :=
  exists labels : List (Fin k),
    labels.length = Q.length ∧
    (forall i, x i = v i + coordSum (Q.map Prod.fst) labels i) ∧
    (forall i, y i = v i + coordSum (Q.map Prod.snd) labels i)

theorem divisorSliceEdge_iff {k : Nat} (d : Nat) (hd : 0 < d)
    (Q : List (Nat × Nat)) (r v u x y x' y' : Fin k -> Nat)
    (hu : forall i, u i = r i + d * v i)
    (hx : forall i, x i = r i + d * x' i)
    (hy : forall i, y i = r i + d * y' i) :
    DivisorPairingEdge d k Q u x y ↔ ScaledPairingEdge k Q v x' y' := by
  constructor
  · intro h
    rcases h with ⟨labels, hlen, hsrc, htgt⟩
    refine ⟨labels, hlen, ?_, ?_⟩
    · intro i
      have hEq : r i + d * x' i = (r i + d * v i) + d * coordSum (Q.map Prod.fst) labels i := by
        rw [← hx i, hsrc i, hu i]
      have hEq' : d * x' i = d * (v i + coordSum (Q.map Prod.fst) labels i) := by
        apply Nat.add_left_cancel
        simpa [Nat.mul_add, Nat.add_assoc] using hEq
      exact Nat.eq_of_mul_eq_mul_left hd hEq'
    · intro i
      have hEq : r i + d * y' i = (r i + d * v i) + d * coordSum (Q.map Prod.snd) labels i := by
        rw [← hy i, htgt i, hu i]
      have hEq' : d * y' i = d * (v i + coordSum (Q.map Prod.snd) labels i) := by
        apply Nat.add_left_cancel
        simpa [Nat.mul_add, Nat.add_assoc] using hEq
      exact Nat.eq_of_mul_eq_mul_left hd hEq'
  · intro h
    rcases h with ⟨labels, hlen, hsrc, htgt⟩
    refine ⟨labels, hlen, ?_, ?_⟩
    · intro i
      calc
        x i = r i + d * x' i := hx i
        _ = r i + d * (v i + coordSum (Q.map Prod.fst) labels i) := by rw [hsrc i]
        _ = (r i + d * v i) + d * coordSum (Q.map Prod.fst) labels i := by
          rw [Nat.mul_add]
          omega
        _ = u i + d * coordSum (Q.map Prod.fst) labels i := by rw [← hu i]
    · intro i
      calc
        y i = r i + d * y' i := hy i
        _ = r i + d * (v i + coordSum (Q.map Prod.snd) labels i) := by rw [htgt i]
        _ = (r i + d * v i) + d * coordSum (Q.map Prod.snd) labels i := by
          rw [Nat.mul_add]
          omega
        _ = u i + d * coordSum (Q.map Prod.snd) labels i := by rw [← hu i]

theorem divisorSlice_unit_mass (k d : Nat) (r v u : Fin k -> Nat)
    (hu : forall i, u i = r i + d * v i) :
    sumFin k u = sumFin k r + d * sumFin k v := by
  have hfun : u = fun i => r i + d * v i := by
    funext i
    exact hu i
  calc
    sumFin k u = sumFin k (fun i => r i + d * v i) := by rw [hfun]
    _ = sumFin k r + sumFin k (fun i => d * v i) := sumFin_add k r (fun i => d * v i)
    _ = sumFin k r + d * sumFin k v := by rw [sumFin_mul]

theorem sumFin_residue_bound (d : Nat) (hd : 0 < d) :
    forall (k : Nat) (r : Fin k -> Nat),
      (forall i, r i < d) -> sumFin k r <= k * (d - 1) := by
  intro k
  induction k with
  | zero =>
      intro r hr
      simp [sumFin]
  | succ k ih =>
      intro r hr
      have h0 : r 0 <= d - 1 := by have h := hr 0; omega
      have ht : sumFin k (fun i => r i.succ) <= k * (d - 1) :=
        ih (fun i => r i.succ) (by intro i; exact hr i.succ)
      change r 0 + sumFin k (fun i => r i.succ) <= (k + 1) * (d - 1)
      have hsum : r 0 + sumFin k (fun i => r i.succ) <= (d - 1) + k * (d - 1) :=
        Nat.add_le_add h0 ht
      have hprod : (k + 1) * (d - 1) = k * (d - 1) + (d - 1) := by
        rw [Nat.add_mul]
        simp
      omega

theorem canonical_residue_decomp (k d : Nat) (u : Fin k -> Nat) (hd : 0 < d) :
    (forall i, u i = u i % d + d * (u i / d)) ∧
    (forall i, u i % d < d) := by
  constructor
  · intro i
    exact (Nat.mod_add_div (u i) d).symm
  · intro i
    exact Nat.mod_lt (u i) hd

theorem canonical_unit_mass (k d : Nat) (u : Fin k -> Nat) (hd : 0 < d) :
    sumFin k u = sumFin k (fun i => u i % d) + d * sumFin k (fun i => u i / d) := by
  apply divisorSlice_unit_mass
  intro i
  exact (canonical_residue_decomp k d u hd).1 i

theorem positive_slice_units_fin (k d m : Nat) (u : Fin k -> Nat)
    (hd : 0 < d)
    (hm : k * (d - 1) < m)
    (hmass : sumFin k u = m) :
    0 < sumFin k (fun i => u i / d) := by
  have hres : sumFin k (fun i => u i % d) <= k * (d - 1) :=
    sumFin_residue_bound d hd k (fun i => u i % d)
      (by intro i; exact Nat.mod_lt (u i) hd)
  have hsum : m = sumFin k (fun i => u i % d) + d * sumFin k (fun i => u i / d) := by
    rw [← hmass]
    exact canonical_unit_mass k d u hd
  cases hq : sumFin k (fun i => u i / d) with
  | zero => simp [hq] at hsum; omega
  | succ q => simp

end DivisorSlice39


namespace DivisorSlice39

def DivisorPairingEdgeInSlice (d k m : Nat) (Q : List (Nat × Nat))
    (r x y : Fin k -> Nat) : Prop :=
  exists v : Fin k -> Nat,
    sumFin k r + d * sumFin k v = m ∧
    DivisorPairingEdge d k Q (fun i => r i + d * v i) x y

def ScaledPairingEdgeOfMass (k q : Nat) (Q : List (Nat × Nat))
    (x y : Fin k -> Nat) : Prop :=
  exists v : Fin k -> Nat,
    sumFin k v = q ∧ ScaledPairingEdge k Q v x y

theorem divisorSliceEdgeOfMass_iff {k : Nat} (d m q : Nat) (hd : 0 < d)
    (Q : List (Nat × Nat)) (r x y x' y' : Fin k -> Nat)
    (hmass : sumFin k r + d * q = m)
    (hx : forall i, x i = r i + d * x' i)
    (hy : forall i, y i = r i + d * y' i) :
    DivisorPairingEdgeInSlice d k m Q r x y ↔
      ScaledPairingEdgeOfMass k q Q x' y' := by
  constructor
  · rintro ⟨v, hvMass, hEdge⟩
    have hSlice := divisorSliceEdge_iff d hd Q r v
      (fun i => r i + d * v i) x y x' y' (by intro i; rfl) hx hy
    have hScaled := hSlice.mp hEdge
    have hMul : d * sumFin k v = d * q :=
      Nat.add_left_cancel (hvMass.trans hmass.symm)
    have hq : sumFin k v = q := Nat.eq_of_mul_eq_mul_left hd hMul
    exact ⟨v, hq, hScaled⟩
  · rintro ⟨v, hq, hScaled⟩
    have hSlice := divisorSliceEdge_iff d hd Q r v
      (fun i => r i + d * v i) x y x' y' (by intro i; rfl) hx hy
    have hEdge := hSlice.mpr hScaled
    refine ⟨v, ?_, hEdge⟩
    rw [hq]
    exact hmass

def sliceLift {k : Nat} (d : Nat) (r : Fin k -> Nat) (x : Fin k -> Nat) : Fin k -> Nat :=
  fun i => r i + d * x i

theorem sliceLift_injective {k : Nat} (d : Nat) (hd : 0 < d) (r : Fin k -> Nat) :
    Function.Injective (sliceLift d r) := by
  intro x y hxy
  funext i
  have hi := congrFun hxy i
  have hmul : d * x i = d * y i := Nat.add_left_cancel hi
  exact Nat.eq_of_mul_eq_mul_left hd hmul

theorem sliceLift_residue {k : Nat} (d : Nat) (r x : Fin k -> Nat)
    (hr : forall i, r i < d) :
    forall i, sliceLift d r x i % d = r i := by
  intro i
  simp [sliceLift, Nat.add_mod, Nat.mod_eq_of_lt (hr i)]

theorem sliceLift_surjective_on_residue {k : Nat} (d : Nat) (r x : Fin k -> Nat)
    (hres : forall i, x i % d = r i) :
    exists x', sliceLift d r x' = x := by
  refine ⟨fun i => x i / d, ?_⟩
  funext i
  simp [sliceLift, ← hres i, Nat.mod_add_div]

theorem sliceLift_residue_iff {k : Nat} (d : Nat) (r x : Fin k -> Nat)
    (hr : forall i, r i < d) :
    (forall i, x i % d = r i) ↔ exists x', sliceLift d r x' = x := by
  constructor
  · exact sliceLift_surjective_on_residue d r x
  · rintro ⟨x', rfl⟩
    exact sliceLift_residue d r x' hr

end DivisorSlice39
