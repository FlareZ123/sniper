import Std

namespace MPFUniversal111

def S : List α → (α → Nat) → Nat
  | [], _ => 0
  | i :: l, f => f i + S l f

theorem sCongr (l : List α) {f g : α → Nat}
    (h : ∀ i ∈ l, f i = g i) : S l f = S l g := by
  induction l with
  | nil => rfl
  | cons i l ih =>
    simp only [S]
    rw [h i (by simp), ih (fun j hj => h j (by simp [hj]))]

theorem sAdd (l : List α) (f g : α → Nat) :
    S l (fun i => f i + g i) = S l f + S l g := by
  induction l with
  | nil => rfl
  | cons i l ih => simp [S, ih, Nat.add_assoc, Nat.add_left_comm]

theorem sMul (l : List α) (f : α → Nat) (c : Nat) :
    S l (fun i => c * f i) = c * S l f := by
  induction l with
  | nil => simp [S]
  | cons i l ih => simp [S, ih, Nat.mul_add]

theorem sConst (l : List α) (c : Nat) : S l (fun _ => c) = l.length * c := by
  induction l with
  | nil => simp [S]
  | cons i l ih => simp [S, ih, Nat.add_mul, Nat.add_comm]

theorem sSwap (l : List α) (m : List β) (f : α → β → Nat) :
    S l (fun i => S m (f i)) = S m (fun j => S l (fun i => f i j)) := by
  induction l with
  | nil => change 0 = S m (fun _ => 0); rw [sConst]; simp
  | cons i l ih =>
    change S m (f i) + S l (fun k => S m (f k)) = _
    rw [ih, ← sAdd]
    rfl

theorem sSplit (l : List α) (p : α → Bool) (f : α → Nat) :
    S l f = S (l.filter p) f + S (l.filter (fun i => !p i)) f := by
  induction l with
  | nil => rfl
  | cons i l ih =>
    cases h : p i <;> simp [S, h, ih, Nat.add_assoc, Nat.add_left_comm]

theorem sZero (l : List α) {f : α → Nat} (h : ∀ i ∈ l, f i = 0) : S l f = 0 := by
  rw [sCongr l h, sConst]
  simp

theorem leSum (l : List α) {f : α → Nat} {i : α} (hi : i ∈ l) : f i ≤ S l f := by
  induction l with
  | nil => simp at hi
  | cons j l ih =>
    rw [List.mem_cons] at hi
    change f i ≤ f j + S l f
    rcases hi with rfl | hi
    · omega
    · have h := ih hi
      omega

theorem sDelta {α : Type} [DecidableEq α] (l : List α) (nd : l.Nodup)
    (j : α) (f : α → Nat) : S l (fun i => if i = j then f i else 0) = if j ∈ l then f j else 0 := by
  induction l with
  | nil => simp [S]
  | cons i l ih =>
    rw [List.nodup_cons] at nd
    change (if i = j then f i else 0) + S l (fun i => if i = j then f i else 0) = _
    rw [ih nd.2]
    by_cases h : i = j
    · subst i
      simp [nd.1]
    · simp [h, Ne.symm h]

def Mat (n : Nat) := Fin n → Fin n → Nat

variable {n : Nat} {A B C : Mat n} {a : Nat}

def Adj (A : Mat n) : Prop :=
  (∀ i j, A i j = A j i) ∧ (∀ i, A i i = 0) ∧ (∀ i j, A i j ≤ 1)

def prod (B C : Mat n) : Mat n := fun i j => S (List.finRange n) (fun k => B i k * C k j)

def deg (A : Mat n) (i : Fin n) : Nat := S (List.finRange n) (A i)

def reg (B : Mat n) (a : Nat) : Prop := ∀ i, deg B i = a

def delta (i j : Fin n) : Nat := if i = j then 1 else 0

def comp (A : Mat n) : Mat n := fun i j => if i = j then 0 else 1 - A i j

def univ (A : Mat n) (i : Fin n) : Prop := ∀ j, comp A i j = 0

def flag (A : Mat n) (i : Fin n) : Bool := (List.finRange n).all (fun j => decide (comp A i j = 0))

theorem flag_iff (A : Mat n) (i : Fin n) : flag A i = true ↔ univ A i := by
  simp [flag, univ, List.all_eq_true, List.mem_finRange]

theorem compSymm (hA : Adj A) (i j : Fin n) : comp A i j = comp A j i := by
  by_cases h : i = j
  · subst j; rfl
  · simp [comp, h, Ne.symm h, hA.1 i j]

theorem compPart (hA : Adj A) (i j : Fin n) : A i j + comp A i j + delta i j = 1 := by
  by_cases h : i = j
  · subst j; simp [comp, delta, hA.2.1]
  · simp only [comp, delta, h, ite_false, Nat.add_zero]
    have hb := hA.2.2 i j
    omega

theorem prodAssoc (B C D : Mat n) : prod (prod B C) D = prod B (prod C D) := by
  funext i j
  unfold prod
  calc
    S (List.finRange n) (fun k => S (List.finRange n) (fun z => B i z * C z k) * D k j)
        = S (List.finRange n) (fun k => S (List.finRange n) (fun z => B i z * (C z k * D k j))) := by
          apply sCongr
          intro k _
          rw [Nat.mul_comm _ (D k j), ← sMul]
          apply sCongr
          intro z _
          simp [Nat.mul_comm, Nat.mul_left_comm]
    _ = S (List.finRange n) (fun z => S (List.finRange n) (fun k => B i z * (C z k * D k j))) := sSwap _ _ _
    _ = S (List.finRange n) (fun z => B i z * S (List.finRange n) (fun k => C z k * D k j)) := by
      apply sCongr; intro z _; rw [sMul]

theorem commuteFactors (hA : Adj A) (hB : Adj B) (hC : Adj C) (h : A = prod B C) : prod C B = A := by
  funext i j
  calc
    prod C B i j = prod B C j i := by
      apply sCongr
      intro k _
      rw [hC.1 i k, hB.1 k j, Nat.mul_comm]
    _ = A j i := by rw [← h]
    _ = A i j := hA.1 j i

theorem commuteA (hA : Adj A) (hB : Adj B) (hC : Adj C) (h : A = prod B C) : prod B A = prod A B := by
  calc
    prod B A = prod B (prod C B) := by rw [commuteFactors hA hB hC h]
    _ = prod (prod B C) B := (prodAssoc B C B).symm
    _ = prod A B := by rw [← h]

theorem degProd (B C : Mat n) (i : Fin n) : deg (prod B C) i =
    S (List.finRange n) (fun k => B i k * deg C k) := by
  unfold deg prod
  rw [sSwap]
  apply sCongr
  intro k _
  rw [sMul]

theorem colReg (hB : Adj B) (hr : reg B a) (j : Fin n) :
    S (List.finRange n) (fun i => B i j) = a := by
  rw [← hr j]
  apply sCongr
  intro i _; exact hB.1 i j

theorem bCompCommute (hA : Adj A) (hB : Adj B) (hC : Adj C)
    (h : A = prod B C) (hr : reg B a) : prod B (comp A) = prod (comp A) B := by
  have hab := commuteA hA hB hC h
  funext i j
  have h1 : prod B A i j + prod B (comp A) i j + B i j = a := by
    have hd : S (List.finRange n) (fun k => B i k * delta k j) = B i j := by
      calc
        _ = S (List.finRange n) (fun k => if k = j then B i k else 0) := by
          apply sCongr; intro k _; by_cases hk : k = j <;> simp [delta, hk]
        _ = B i j := by rw [sDelta _ (List.nodup_finRange n)]; simp [List.mem_finRange]
    unfold prod
    rw [← hd, ← sAdd, ← sAdd]
    rw [← hr i]
    apply sCongr; intro k _
    rw [← Nat.mul_add, ← Nat.mul_add, compPart hA, Nat.mul_one]
  have h2 : prod A B i j + prod (comp A) B i j + B i j = a := by
    have hd : S (List.finRange n) (fun k => delta i k * B k j) = B i j := by
      calc
        _ = S (List.finRange n) (fun k => if k = i then B k j else 0) := by
          apply sCongr; intro k _; by_cases hk : k = i
          · subst k; simp [delta]
          · simp [delta, hk, Ne.symm hk]
        _ = B i j := by rw [sDelta _ (List.nodup_finRange n)]; simp [List.mem_finRange]
    unfold prod
    rw [← hd, ← sAdd, ← sAdd]
    rw [← colReg hB hr j]
    apply sCongr; intro k _
    rw [← Nat.add_mul, ← Nat.add_mul, compPart hA, Nat.one_mul]
  have he := congrFun (congrFun hab i) j
  omega

theorem universalDegree (hA : Adj A) {u : Fin n} (hu : univ A u) : deg A u + 1 = n := by
  have hd : S (List.finRange n) (delta u) = 1 := by
    calc
      _ = S (List.finRange n) (fun k => if k = u then 1 else 0) := by
        apply sCongr; intro k _; by_cases hk : k = u
        · subst k; simp [delta]
        · simp [delta, hk, Ne.symm hk]
      _ = 1 := by rw [sDelta _ (List.nodup_finRange n)]; simp [List.mem_finRange]
  rw [← hd]
  unfold deg
  rw [← sAdd]
  calc
    _ = S (List.finRange n) (fun _ => 1) := by
      apply sCongr; intro k _
      have hp := compPart hA u k
      rw [hu k] at hp; omega
    _ = n := by rw [sConst, List.length_finRange, Nat.mul_one]

theorem bClosed (hA : Adj A) (hB : Adj B) (hC : Adj C)
    (h : A = prod B C) (hr : reg B a) {u v : Fin n}
    (hu : univ A u) (hv : ¬ univ A v) : B v u = 0 := by
  classical
  have hh : ∃ x, comp A v x ≠ 0 := by
    apply Classical.byContradiction
    intro hneg
    apply hv
    intro x
    apply Classical.byContradiction
    intro hx
    exact hneg ⟨x, hx⟩
  obtain ⟨x,hx⟩ := hh
  have hz : prod B (comp A) x u = 0 := by
    apply sZero
    intro k _
    rw [compSymm hA k u, hu k, Nat.mul_zero]
  have he := congrFun (congrFun (bCompCommute hA hB hC h hr) x) u
  rw [hz] at he
  have hl := leSum (List.finRange n) (f := fun k => comp A x k * B k u) (List.mem_finRange v)
  change comp A x v * B v u ≤ prod (comp A) B x u at hl
  rw [← he, compSymm hA x v] at hl
  have hzero : comp A v x * B v u = 0 := by omega
  exact (Nat.mul_eq_zero.mp hzero).resolve_left hx

theorem blockDvd (_hA : Adj A) (hB : Adj B) (h : A = prod B C) (hr : reg B a)
    (p : Fin n → Bool) (v : Fin n)
    (hAblock : ∀ i, p i = true → A i v = 1)
    (hBblock : ∀ i j, p i = true → p j = false → B i j = 0) :
    a ∣ ((List.finRange n).filter p).length := by
  let U := (List.finRange n).filter p
  let V := (List.finRange n).filter (fun i => !p i)
  have up : ∀ i ∈ U, p i = true := fun i hi => (List.mem_filter.mp hi).2
  have vp : ∀ i ∈ V, p i = false := by
    intro i hi
    have hb := (List.mem_filter.mp hi).2
    simpa using hb
  have hrow (i : Fin n) (hi : i ∈ U) : A i v = S U (fun k => B i k * C k v) := by
    rw [h]; unfold prod
    rw [sSplit (List.finRange n) p]
    change S U (fun k => B i k * C k v) + S V (fun k => B i k * C k v) = _
    have hz : S V (fun k => B i k * C k v) = 0 := by
      apply sZero; intro k hk; rw [hBblock i k (up i hi) (vp k hk), Nat.zero_mul]
    rw [hz, Nat.add_zero]
  have hcol (k : Fin n) (hk : k ∈ U) : S U (fun i => B i k) = a := by
    have he := colReg hB hr k
    rw [sSplit (List.finRange n) p] at he
    change S U (fun i => B i k) + S V (fun i => B i k) = a at he
    have hz : S V (fun i => B i k) = 0 := by
      apply sZero; intro i hi; rw [hB.1 i k, hBblock k i (up k hk) (vp i hi)]
    omega
  refine ⟨S U (fun k => C k v), ?_⟩
  change U.length = a * S U (fun k => C k v)
  calc
    U.length = S U (fun i => A i v) := by
      rw [sCongr U (fun i hi => hAblock i (up i hi)), sConst, Nat.mul_one]
    _ = S U (fun i => S U (fun k => B i k * C k v)) := sCongr U hrow
    _ = S U (fun k => S U (fun i => B i k * C k v)) := sSwap _ _ _
    _ = S U (fun k => a * C k v) := by
      apply sCongr; intro k hk
      calc
        _ = S U (fun i => C k v * B i k) := by apply sCongr; intro i _; rw [Nat.mul_comm]
        _ = C k v * S U (fun i => B i k) := sMul _ _ _
        _ = a * C k v := by rw [hcol k hk, Nat.mul_comm]
    _ = a * S U (fun k => C k v) := sMul _ _ _

theorem degProdReg (B C : Mat n) (i : Fin n) (_hB : Adj B) (hr : reg B a) :
    deg (prod C B) i = a * deg C i := by
  rw [degProd]
  calc
    _ = S (List.finRange n) (fun k => a * C i k) := by
      apply sCongr; intro k _; rw [hr k, Nat.mul_comm]
    _ = a * deg C i := sMul _ _ _

theorem uniquePositive (l : List α) (nd : l.Nodup) {f : α → Nat} (hs : S l f = 1) :
    ∃ j ∈ l, f j = 1 ∧ ∀ k ∈ l, k ≠ j → f k = 0 := by
  induction l with
  | nil => simp [S] at hs
  | cons i l ih =>
    rw [List.nodup_cons] at nd
    change f i + S l f = 1 at hs
    by_cases hz : f i = 0
    · have htail : S l f = 1 := by omega
      obtain ⟨j,hj,h1,h0⟩ := ih nd.2 htail
      refine ⟨j, by simp [hj], h1, ?_⟩
      intro k hk hkj
      rcases List.mem_cons.mp hk with rfl | hk
      · exact hz
      · exact h0 k hk hkj
    · refine ⟨i, by simp, by omega, ?_⟩
      intro k hk hki
      rcases List.mem_cons.mp hk with he | hk
      · exact False.elim (hki he)
      · have hb := leSum l (f := f) hk
        omega

-- Main theorem: exact integer graph factorization, no regular factor for a noncomplete graph
-- with at least one universal vertex.  Complete graphs and n=1 are not excluded.
theorem regularFactorUniversalComplete (hA : Adj A) (hB : Adj B) (hC : Adj C)
    (h : A = prod B C) (hr : reg B a) (u : Fin n) (hu : univ A u) : ∀ v, univ A v := by
  classical
  intro v
  apply Classical.byContradiction
  intro hv
  let p := flag A
  have pu : p u = true := (flag_iff A u).mpr hu
  have pv : p v = false := by
    cases e : p v
    · rfl
    · exact False.elim (hv ((flag_iff A v).mp e))
  have cross : ∀ i j, p i = true → p j = false → A i j = 1 := by
    intro i j hi hj
    have hiu := (flag_iff A i).mp hi
    have hij : i ≠ j := by intro he; subst j; rw [hi] at hj; contradiction
    have hp := compPart hA i j
    rw [hiu j] at hp
    simp [delta, hij] at hp
    exact hp
  have closed : ∀ i j, p i = true → p j = false → B i j = 0 := by
    intro i j hi hj
    rw [hB.1 i j]
    apply bClosed hA hB hC h hr ((flag_iff A i).mp hi)
    intro hju
    have ht := (flag_iff A j).mpr hju
    change p j = true at ht
    rw [hj] at ht; contradiction
  have dU := blockDvd hA hB h hr p v (fun i hi => cross i v hi pv) closed
  have dV := blockDvd hA hB h hr (fun i => !p i) u (by
    intro i hi
    rw [hA.1 i u]
    apply cross u i pu
    simpa using hi) (by
    intro i j hi hj
    rw [hB.1 i j]
    apply closed j i
    · simpa using hj
    · simpa using hi)
  have hlen : ((List.finRange n).filter p).length + ((List.finRange n).filter (fun i => !p i)).length = n := by
    have hs := sSplit (List.finRange n) p (fun _ => 1)
    simpa [sConst, List.length_finRange] using hs.symm
  have dn : a ∣ n := by rw [← hlen]; exact Nat.dvd_add dU dV
  have hdeg := universalDegree hA hu
  have hprod := degProdReg B C u hB hr
  rw [commuteFactors hA hB hC h] at hprod
  have dd : a ∣ n - 1 := ⟨deg C u, by omega⟩
  have da : a = 1 := by
    have hd := Nat.dvd_sub dn dd
    have hn : n - (n - 1) = 1 := by omega
    rwa [hn, Nat.dvd_one] at hd
  have hs : S (List.finRange n) (B u) = 1 := by rw [← da]; exact hr u
  obtain ⟨w, hw, hBuw, hother⟩ := uniquePositive _ (List.nodup_finRange n) hs
  have huw : u ≠ w := by intro he; subst w; rw [hB.2.1 u] at hBuw; contradiction
  have hp := compPart hA u w
  rw [hu w] at hp
  have hAw : A u w = 1 := by simp [delta, huw] at hp; exact hp
  have hz : A u w = 0 := by
    rw [h]; unfold prod
    apply sZero
    intro k hk
    by_cases hkw : k = w
    · subst k; rw [hC.2.1 w, Nat.mul_zero]
    · rw [hother k hk hkw, Nat.zero_mul]
  omega

#print axioms regularFactorUniversalComplete
#print axioms bClosed
#print axioms blockDvd

end MPFUniversal111
