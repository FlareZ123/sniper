import Std

namespace OrbitPackingAgent69

/-- Iteration of an arbitrary injective map; no group library is needed. -/
def power {α : Type} (f : α → α) : Nat → α → α
  | 0, x => x
  | k+1, x => f (power f k x)

theorem power_add {α : Type} (f : α → α) (a b : Nat) (x : α) :
    power f (a+b) x = power f a (power f b x) := by
  induction a with
  | zero => simp [power]
  | succ a ih => rw [Nat.succ_add]; simp [power, ih]

theorem power_injective {α : Type} (f : α → α) (hf : Function.Injective f)
    (k : Nat) : Function.Injective (power f k) := by
  induction k with
  | zero => intro x y h; exact h
  | succ k ih => intro x y h; exact ih (hf h)

/-- No positive proper power can send an exceptional endpoint to an exceptional
endpoint. Consequently the endpoint-by-time map is injective. -/
theorem endpoint_time_injective {α : Type} {r l : Nat}
    (f : α → α) (hf : Function.Injective f)
    (endp : Fin r → α) (he : Function.Injective endp)
    (hd : ∀ (i j : Fin r) (k : Nat), 0 < k → k < l →
      power f k (endp i) ≠ endp j) :
    Function.Injective (fun x : Fin l × Fin r => power f x.1.val (endp x.2)) := by
  intro x y h
  rcases x with ⟨a,i⟩
  rcases y with ⟨b,j⟩
  change power f a.val (endp i) = power f b.val (endp j) at h
  rcases Nat.lt_trichotomy a.val b.val with hab | hab | hab
  · have hb : b.val = a.val + (b.val-a.val) := by omega
    rw [hb, power_add] at h
    have heq := power_injective f hf a.val h
    exact False.elim (hd j i (b.val-a.val) (by omega) (by omega) heq.symm)
  · have hij : i = j := he (power_injective f hf a.val (by simpa [hab] using h))
    have heab : a = b := Fin.ext hab
    exact Prod.ext heab hij
  · have ha : a.val = b.val + (a.val-b.val) := by omega
    rw [ha, power_add] at h
    have heq := power_injective f hf b.val h
    exact False.elim (hd i j (a.val-b.val) (by omega) (by omega) heq)

/-- Pigeonhole bound using only the kernel-checked standard List library. -/
theorem fin_injection_bound {m n : Nat} (f : Fin m → Fin n)
    (hf : Function.Injective f) : m ≤ n := by
  have hnd : ((List.finRange m).map f).Nodup := by
    rw [List.nodup_iff_pairwise_ne]
    exact List.Pairwise.map f (fun a b (hab : a ≠ b) heq => hab (hf heq))
      (List.nodup_finRange m)
  have hs : (List.finRange m).map f ⊆ List.finRange n := by
    intro x hx
    exact List.mem_finRange x
  simpa using hnd.length_le_of_subset hs

/-- Exact cardinality consequence: disjoint full endpoint cycles require at least
r*l vertices. This is the counting part of the saturated depth theorem. -/
theorem endpoint_cycle_bound {n r l : Nat} (hr : 0 < r)
    (f : Fin n → Fin n) (hf : Function.Injective f)
    (endp : Fin r → Fin n) (he : Function.Injective endp)
    (hd : ∀ (i j : Fin r) (k : Nat), 0 < k → k < l →
      power f k (endp i) ≠ endp j) : r*l ≤ n := by
  let split : Fin (r*l) → Fin l × Fin r := fun x =>
    (⟨x.val/r, Nat.div_lt_of_lt_mul x.isLt⟩, ⟨x.val%r, Nat.mod_lt _ hr⟩)
  have hs : Function.Injective split := by
    intro a b h
    have hdv : a.val/r = b.val/r := congrArg (fun z : Fin l × Fin r => z.1.val) h
    have hmd : a.val%r = b.val%r := congrArg (fun z : Fin l × Fin r => z.2.val) h
    apply Fin.ext
    calc a.val = r*(a.val/r) + a.val%r := (Nat.div_add_mod _ _).symm
      _ = r*(b.val/r) + b.val%r := by rw [hdv, hmd]
      _ = b.val := Nat.div_add_mod _ _
  apply fin_injection_bound (fun x : Fin (r*l) => power f (split x).1.val (endp (split x).2))
  intro a b h
  exact hs (endpoint_time_injective f hf endp he hd h)

/-- If a block pair changes every adjacency to some third block, then Hamming
separation survives bounded edits/deletions under these numerical margins. -/
theorem neighborhood_gap (N R w b : Nat) (hN : 12*R+30 < N)
    (hw : 3*w ≤ 2*N+6+3*R) (hb : N-1-R ≤ b) : 6*w < 5*N ∧ 5*N < 6*b := by
  omega

end OrbitPackingAgent69

#print axioms OrbitPackingAgent69.power_add
#print axioms OrbitPackingAgent69.power_injective
#print axioms OrbitPackingAgent69.endpoint_time_injective
#print axioms OrbitPackingAgent69.fin_injection_bound
#print axioms OrbitPackingAgent69.endpoint_cycle_bound
#print axioms OrbitPackingAgent69.neighborhood_gap
