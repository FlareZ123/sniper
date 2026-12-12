import Std

namespace CliqueLayers24

/-- Pigeonhole for a finite set of n indices encoded as integers < cap. -/
theorem finite_injection_bound {n cap : Nat} (f : Fin n -> Nat)
    (hrange : forall x, f x < cap)
    (hinj : forall x y, f x = f y -> x = y) : n <= cap := by
  have hn : (List.ofFn f).Nodup := by
    rw [List.Nodup, List.pairwise_iff_getElem]
    intro i j hi hj hij heq
    simp only [List.getElem_ofFn] at heq
    have h := hinj _ _ heq
    have hh := congrArg Fin.val h
    simp only at hh
    omega
  have hs : List.Subset (List.ofFn f) (List.range cap) := by
    intro a ha
    obtain ⟨x, rfl⟩ := List.mem_ofFn.mp ha
    exact List.mem_range.mpr (hrange x)
  simpa using List.Nodup.length_le_of_subset hn hs

/-- Mixed-radix encoding of count prefixes, for zero-based layer indices. -/
def radixCap (s : Nat -> Nat) : Nat -> Nat
  | 0 => 1
  | j+1 => radixCap s j * (s j+1)

def radixCode (s b : Nat -> Nat) : Nat -> Nat
  | 0 => 0
  | j+1 => radixCode s b j * (s j+1) + b j

theorem append_bound (x cap y base : Nat) (hx : x < cap) (hy : y < base) :
    x*base+y < cap*base := by
  have h := Nat.mul_le_mul_right base (show x+1 <= cap by omega)
  rw [Nat.add_mul, Nat.one_mul] at h
  omega

theorem append_inj (x x' y y' base : Nat) (hy : y < base) (hy' : y' < base)
    (he : x*base+y = x'*base+y') : x=x' /\ y=y' := by
  have hm := congrArg (fun z => z % base) he
  have hyy : y=y' := by
    simpa [Nat.add_mod, Nat.mul_mod_left, Nat.mod_eq_of_lt hy, Nat.mod_eq_of_lt hy'] using hm
  have hxx : x=x' := by
    apply Nat.eq_of_mul_eq_mul_right (show 0<base by omega)
    omega
  exact ⟨hxx,hyy⟩

theorem radix_bound (s b : Nat -> Nat) (j : Nat)
    (h : forall i, i<j -> b i <= s i) : radixCode s b j < radixCap s j := by
  induction j with
  | zero => simp [radixCode, radixCap]
  | succ j ih =>
    rw [radixCode, radixCap]
    apply append_bound
    · apply ih
      intro i hi
      exact h i (by omega)
    · have h' := h j (by omega)
      omega

theorem radix_inj (s b c : Nat -> Nat) (j : Nat)
    (hb : forall i, i<j -> b i <= s i) (hc : forall i, i<j -> c i <= s i)
    (he : radixCode s b j = radixCode s c j) : forall i, i<j -> b i = c i := by
  induction j with
  | zero => intro i hi; omega
  | succ j ih =>
    rw [radixCode, radixCode] at he
    have hb' : b j < s j+1 := by have h := hb j (by omega); omega
    have hc' : c j < s j+1 := by have h := hc j (by omega); omega
    have h := append_inj _ _ _ _ _ hb' hc' he
    intro i hi
    by_cases h' : i=j
    · simpa [h'] using h.2
    · exact ih (fun k hk => hb k (by omega)) (fun k hk => hc k (by omega)) h.1 i (by omega)

/-- The mask at a layer determines all subsequent masks by deterministic
    propagation. The graph interpretation uses bit masks of the shortest-path
    active subsets and advance = neighbor union at the next layer. -/
theorem future_state_eq {n : Nat} (state : Fin n -> Nat -> Nat)
    (advance : Nat -> Nat -> Nat)
    (recurrence : forall x j, state x (j+1) = advance j (state x j))
    (x y : Fin n) (j : Nat) (he : state x j = state y j) :
    forall k, j <= k -> state x k = state y k := by
  intro k hk
  have h : forall d, state x (j+d) = state y (j+d) := by
    intro d
    induction d with
    | zero => simpa using he
    | succ d ih =>
      rw [show j+(d+1)=j+d+1 by omega, recurrence, recurrence, ih]
  simpa [show j+(k-j)=k by omega] using h (k-j)

/-- Exact cardinal inequality at every layer cut. A DDI clique is modeled
    by n distinct complete count vectors, counts <= layer sizes, and
    deterministic mask evolution. No graph-specific assumption about the
    neighbor-union transition is required for this bound. -/
theorem layer_cut_bound {n : Nat} (D j : Nat) (s : Nat -> Nat)
    (state count : Fin n -> Nat -> Nat) (advance read : Nat -> Nat -> Nat)
    (hj : j<D)
    (hstate : forall x k, k<D -> state x k < 2^(s k))
    (hcount : forall x k, k<D -> count x k <= s k)
    (hread : forall x k, k<D -> count x k = read k (state x k))
    (hadvance : forall x k, state x (k+1) = advance k (state x k))
    (hinj : forall x y, (forall k, k<D -> count x k = count y k) -> x=y) :
    n <= radixCap s j * 2^(s j) := by
  apply finite_injection_bound (f := fun x => radixCode s (count x) j * 2^(s j) + state x j)
  · intro x
    exact append_bound _ _ _ _ (radix_bound s (count x) j (fun k hk => hcount x k (by omega))) (hstate x j hj)
  · intro x y he
    have h := append_inj _ _ _ _ _ (hstate x j hj) (hstate y j hj) he
    apply hinj
    intro k hk
    by_cases hkj : k<j
    · exact radix_inj s (count x) (count y) j (fun i hi => hcount x i (by omega)) (fun i hi => hcount y i (by omega)) h.1 k hkj
    · rw [hread x k hk, hread y k hk, future_state_eq state advance hadvance x y j h.2 k (by omega)]

/-- Exact terminal cardinal inequality. -/
theorem terminal_bound {n : Nat} (D : Nat) (s : Nat -> Nat) (count : Fin n -> Nat -> Nat)
    (hcount : forall x k, k<D -> count x k <= s k)
    (hinj : forall x y, (forall k, k<D -> count x k = count y k) -> x=y) :
    n <= radixCap s D := by
  apply finite_injection_bound (f := fun x => radixCode s (count x) D)
  · intro x
    exact radix_bound s (count x) D (hcount x)
  · intro x y he
    exact hinj x y (radix_inj s (count x) (count y) D (hcount x) (hcount y) he)

#print axioms finite_injection_bound
#print axioms append_bound
#print axioms append_inj
#print axioms radix_bound
#print axioms radix_inj
#print axioms future_state_eq
#print axioms layer_cut_bound
#print axioms terminal_bound

end CliqueLayers24
