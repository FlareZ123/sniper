import MPFGrid111

open MPFUniversal111 MPFGrid111
namespace MPFRegular111

variable {n : Nat} {A B C : Mat n} {a : Nat}

def closed (B : Mat n) (p : Fin n → Bool) : Prop :=
  ∀ i j, p i = true → p j = false → B i j = 0

def block (p : Fin n → Bool) := (List.finRange n).filter p

def countInto (F : Mat n) (p : Fin n → Bool) (v : Fin n) : Nat :=
  S (block p) (F v)

theorem blockCount (hB : Adj B) (h : A = prod B C) (hr : reg B a)
    (p : Fin n → Bool) (hp : closed B p) (v : Fin n) :
    S (block p) (fun i => A i v) = a * S (block p) (fun k => C k v) := by
  let U := block p
  let V := block (fun i => !p i)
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
      apply sZero; intro k hk; rw [hp i k (up i hi) (vp k hk), Nat.zero_mul]
    rw [hz, Nat.add_zero]
  have hcol (k : Fin n) (hk : k ∈ U) : S U (fun i => B i k) = a := by
    have he := colReg hB hr k
    rw [sSplit (List.finRange n) p] at he
    change S U (fun i => B i k) + S V (fun i => B i k) = a at he
    have hz : S V (fun i => B i k) = 0 := by
      apply sZero; intro i hi; rw [hB.1 i k, hp k i (up k hk) (vp i hi)]
    omega
  calc
    S U (fun i => A i v) = S U (fun i => S U (fun k => B i k * C k v)) := sCongr U hrow
    _ = S U (fun k => S U (fun i => B i k * C k v)) := sSwap _ _ _
    _ = S U (fun k => a * C k v) := by
      apply sCongr; intro k hk
      calc
        _ = S U (fun i => C k v * B i k) := by apply sCongr; intro i _; rw [Nat.mul_comm]
        _ = C k v * S U (fun i => B i k) := sMul _ _ _
        _ = a * C k v := by rw [hcol k hk, Nat.mul_comm]
    _ = a * S U (fun k => C k v) := sMul _ _ _

theorem blockCongruence (hA : Adj A) (hB : Adj B) (h : A = prod B C) (hr : reg B a)
    (p : Fin n → Bool) (hp : closed B p) (v : Fin n) :
    (block p).length = (if p v then 1 else 0) + countInto (comp A) p v +
      a * S (block p) (fun k => C k v) := by
  have hd : S (block p) (fun i => delta i v) = if p v then 1 else 0 := by
    unfold delta block
    rw [sDelta _ ((List.nodup_finRange n).filter p) v (fun _ => 1)]
    simp [List.mem_filter, List.mem_finRange]
  have he : S (block p) (fun i => A i v + comp A i v + delta i v) = (block p).length := by
    rw [sCongr _ (fun i _ => compPart hA i v), sConst, Nat.mul_one]
  rw [sAdd, sAdd, hd, blockCount hB h hr p hp v] at he
  have hf : S (block p) (fun i => comp A i v) = countInto (comp A) p v := by
    apply sCongr; intro i _; exact compSymm hA i v
  rw [hf] at he
  omega

theorem equalOfSumEqual (l : List α) {f g : α → Nat}
    (hle : ∀ i ∈ l, f i ≤ g i) (he : S l f = S l g) : ∀ i ∈ l, f i = g i := by
  induction l with
  | nil => simp
  | cons i l ih =>
    have hi := hle i (by simp)
    have ht := sLe l (fun j hj => hle j (by simp [hj]))
    simp only [S] at he
    have heq : f i = g i := by omega
    have hte : S l f = S l g := by omega
    intro j hj
    rcases List.mem_cons.mp hj with rfl | hj
    · exact heq
    · exact ih (fun k hk => hle k (by simp [hk])) hte j hj

theorem squareGap (x y : Nat) : 2*x*y ≤ x*x+y*y := by
  rcases Nat.le_total x y with h | h
  · obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le h
    subst y
    simp only [Nat.mul_add, Nat.add_mul, Nat.mul_assoc]
    rw [Nat.mul_comm d x]
    omega
  · obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le h
    subst x
    simp only [Nat.mul_add, Nat.add_mul, Nat.mul_assoc]
    rw [Nat.mul_comm d y]
    omega

theorem squareGapEq (x y : Nat) (h : 2*x*y = x*x+y*y) : x = y := by
  rcases Nat.le_total x y with hl | hl
  · obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le hl
    subst y
    simp only [Nat.mul_add, Nat.add_mul, Nat.mul_assoc] at h
    rw [Nat.mul_comm d x] at h
    have hz : d*d = 0 := by omega
    have hdz : d=0 := by exact (Nat.mul_eq_zero.mp hz).elim id id
    omega
  · obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le hl
    subst x
    simp only [Nat.mul_add, Nat.add_mul, Nat.mul_assoc] at h
    rw [Nat.mul_comm d y] at h
    have hz : d*d = 0 := by omega
    have hdz : d=0 := by exact (Nat.mul_eq_zero.mp hz).elim id id
    omega

def applyMat (B : Mat n) (f : Fin n → Nat) (i : Fin n) : Nat :=
  S (List.finRange n) (fun j => B i j * f j)

theorem applyAssoc (B D : Mat n) (f : Fin n → Nat) (i : Fin n) :
    applyMat (prod B D) f i = applyMat B (applyMat D f) i := by
  unfold applyMat prod
  calc
    _ = S (List.finRange n) (fun j => S (List.finRange n) (fun k => f j * (B i k * D k j))) := by
      apply sCongr; intro j _
      rw [sMul, Nat.mul_comm]
    _ = S (List.finRange n) (fun k => S (List.finRange n) (fun j => B i k * (D k j * f j))) := by
      rw [sSwap]
      apply sCongr; intro k _
      apply sCongr; intro j _
      ac_rfl
    _ = _ := by apply sCongr; intro k _; rw [sMul]

theorem invariantEdge (hB : Adj B) (hr : reg B a) (f : Fin n → Nat)
    (hf : ∀ i, applyMat B f i = a * f i) {u v : Fin n} (huv : B u v = 1) : f u = f v := by
  let l := List.finRange n
  let L : Fin n → Fin n → Nat := fun i j => B i j * (2 * f i * f j)
  let R : Fin n → Fin n → Nat := fun i j => B i j * (f i * f i + f j * f j)
  have hle (i j : Fin n) : L i j ≤ R i j := Nat.mul_le_mul_left _ (squareGap _ _)
  have hL : S l (fun i => S l (L i)) = S l (fun i => 2*a*(f i*f i)) := by
    apply sCongr; intro i _
    calc
      S l (L i) = S l (fun j => (2 * f i) * (B i j * f j)) := by
        apply sCongr; intro j _; unfold L; ac_rfl
      _ = (2 * f i) * applyMat B f i := by rw [sMul]; rfl
      _ = 2*a*(f i*f i) := by rw [hf]; ac_rfl
  have hR : S l (fun i => S l (R i)) = S l (fun i => 2*a*(f i*f i)) := by
    have hsplit : S l (fun i => S l (R i)) =
        S l (fun i => S l (fun j => B i j * (f i*f i))) +
        S l (fun i => S l (fun j => B i j * (f j*f j))) := by
      rw [← sAdd]
      apply sCongr; intro i _
      rw [← sAdd]
      apply sCongr; intro j _; unfold R; rw [Nat.mul_add]
    rw [hsplit]
    have h1 : S l (fun i => S l (fun j => B i j * (f i*f i))) = S l (fun i => a*(f i*f i)) := by
      apply sCongr; intro i _
      calc
        _ = S l (fun j => (f i*f i)*B i j) := by apply sCongr; intro j _; rw [Nat.mul_comm]
        _ = (f i*f i)*deg B i := by rw [sMul]; rfl
        _ = a*(f i*f i) := by rw [hr, Nat.mul_comm]
    have h2 : S l (fun i => S l (fun j => B i j * (f j*f j))) = S l (fun j => a*(f j*f j)) := by
      rw [sSwap]
      apply sCongr; intro j _
      calc
        _ = S l (fun i => (f j*f j)*B i j) := by apply sCongr; intro i _; rw [Nat.mul_comm]
        _ = (f j*f j)*S l (fun i => B i j) := by rw [sMul]
        _ = a*(f j*f j) := by rw [colReg hB hr, Nat.mul_comm]
    rw [h1,h2,← sAdd]
    apply sCongr; intro i _
    rw [← Nat.two_mul, Nat.mul_assoc]
  have he := hL.trans hR.symm
  have hi := equalOfSumEqual l (fun i _ => sLe l (fun j _ => hle i j)) he u (by simp [l])
  have hj := equalOfSumEqual l (fun j _ => hle u j) hi v (by simp [l])
  unfold L R at hj
  rw [huv, Nat.one_mul, Nat.one_mul] at hj
  exact squareGapEq _ _ hj

theorem blockIndicator (hB : Adj B) (hr : reg B a) (p : Fin n → Bool) (hp : closed B p)
    (i : Fin n) : applyMat B (fun j => if p j then 1 else 0) i = a * (if p i then 1 else 0) := by
  by_cases hi : p i = true
  · simp [hi]
    calc
      _ = deg B i := by
        apply sCongr; intro j _
        cases hj : p j
        · rw [hp i j hi hj]; simp
        · simp [hj]
      _ = a := hr i
  · have hi0 : p i = false := by cases h : p i <;> simp_all
    simp [hi0]
    apply sZero; intro j _
    cases hj : p j
    · simp [hj]
    · rw [hB.1 i j, hp j i hj hi0]; simp

theorem applyScale (D : Mat n) (f : Fin n → Nat) (a : Nat) (i : Fin n) :
    applyMat D (fun j => a*f j) i = a*applyMat D f i := by
  calc
    _ = S (List.finRange n) (fun j => a * (D i j * f j)) := by
      apply sCongr; intro j _
      change D i j * (a*f j) = a * (D i j * f j)
      ac_rfl
    _ = _ := by rw [sMul]; rfl

theorem countIntoAsIndicator (F : Mat n) (p : Fin n → Bool) (i : Fin n) :
    applyMat F (fun j => if p j then 1 else 0) i = countInto F p i := by
  unfold applyMat countInto block
  rw [sSplit (List.finRange n) p]
  have h1 : S ((List.finRange n).filter p) (fun j => F i j * (if p j then 1 else 0)) =
      S ((List.finRange n).filter p) (F i) := by
    apply sCongr; intro j hj; have h := (List.mem_filter.mp hj).2; simp [h]
  have h2 : S ((List.finRange n).filter (fun j => !p j)) (fun j => F i j * (if p j then 1 else 0)) = 0 := by
    apply sZero; intro j hj; have h := (List.mem_filter.mp hj).2
    have hf : p j = false := by simpa using h
    simp [hf]
  rw [h1,h2,Nat.add_zero]

-- Equitability along every actual B-edge; connectivity then makes the count
-- constant on each B-component. No assumption of an equitable partition.
theorem equitableEdge (hA : Adj A) (hB : Adj B) (hC : Adj C) (h : A = prod B C)
    (hr : reg B a) (p : Fin n → Bool) (hp : closed B p) {u v : Fin n} (huv : B u v = 1) :
    countInto (comp A) p u = countInto (comp A) p v := by
  let f : Fin n → Nat := fun j => if p j then 1 else 0
  let F := comp A
  let g := applyMat F f
  have hf : ∀ i, applyMat B f i = a*f i := fun i => blockIndicator hB hr p hp i
  have hg (i : Fin n) : applyMat B g i = a*g i := by
    calc
      _ = applyMat (prod B F) f i := (applyAssoc B F f i).symm
      _ = applyMat (prod F B) f i := by rw [bCompCommute hA hB hC h hr]
      _ = applyMat F (applyMat B f) i := applyAssoc F B f i
      _ = applyMat F (fun j => a*f j) i := by rw [show applyMat B f = (fun j => a*f j) from funext hf]
      _ = a*g i := applyScale F f a i
  have hEq := invariantEdge hB hr g hg huv
  change applyMat F f u = applyMat F f v at hEq
  rw [countIntoAsIndicator F p u, countIntoAsIndicator F p v] at hEq
  exact hEq

-- Direct consequences used in the sharp weighted enumeration: a component
-- of nondivisible size dominates every outside vertex in the complement;
-- divisible blocks have internal degree >= a-1 and any positive cross count >= a.
theorem nondivisibleDominates (hA : Adj A) (hB : Adj B) (h : A = prod B C)
    (hr : reg B a) (p : Fin n → Bool) (hp : closed B p)
    (hnd : ¬ a ∣ (block p).length) (v : Fin n) (hv : p v = false) :
    0 < countInto (comp A) p v := by
  have he := blockCongruence hA hB h hr p hp v
  simp [hv] at he
  by_cases hz : countInto (comp A) p v = 0
  · rw [hz, Nat.zero_add] at he
    exact False.elim (hnd ⟨_,he⟩)
  · omega

theorem divisibleBlockCount (hA : Adj A) (hB : Adj B) (h : A = prod B C)
    (hr : reg B a) (p : Fin n → Bool) (hp : closed B p)
    (hd : a ∣ (block p).length) (v : Fin n) :
    a ∣ (if p v then 1 else 0) + countInto (comp A) p v := by
  let x := (if p v then 1 else 0) + countInto (comp A) p v
  let y := a * S (block p) (fun k => C k v)
  have he : (block p).length = x + y := blockCongruence hA hB h hr p hp v
  have hy : a ∣ y := ⟨_,rfl⟩
  have hx : x = (block p).length - y := by omega
  change a ∣ x
  rw [hx]
  exact Nat.dvd_sub hd hy

theorem divisibleInternalLower (hA : Adj A) (hB : Adj B) (h : A = prod B C)
    (hr : reg B a) (p : Fin n → Bool) (hp : closed B p)
    (hd : a ∣ (block p).length) (v : Fin n) (hv : p v = true) :
    a ≤ countInto (comp A) p v + 1 := by
  have hdiv := divisibleBlockCount hA hB h hr p hp hd v
  simp [hv] at hdiv
  have hle := Nat.le_of_dvd (show 0 < 1 + countInto (comp A) p v by omega) hdiv
  omega

theorem divisibleCrossLower (hA : Adj A) (hB : Adj B) (h : A = prod B C)
    (hr : reg B a) (p : Fin n → Bool) (hp : closed B p)
    (hd : a ∣ (block p).length) (v : Fin n) (hv : p v = false)
    (hpos : 0 < countInto (comp A) p v) : a ≤ countInto (comp A) p v := by
  have hdiv := divisibleBlockCount hA hB h hr p hp hd v
  simp [hv] at hdiv
  exact Nat.le_of_dvd hpos hdiv

#print axioms blockCongruence
#print axioms invariantEdge
#print axioms equitableEdge
#print axioms nondivisibleDominates
#print axioms divisibleInternalLower
#print axioms divisibleCrossLower

end MPFRegular111
