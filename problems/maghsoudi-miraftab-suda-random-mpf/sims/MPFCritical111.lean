import MPFRegular111

open MPFUniversal111 MPFGrid111 MPFRegular111
namespace MPFCritical111

variable {n : Nat} {A B C D E : Mat n} {a d : Nat}

-- A genuine finite adjacency walk, not an assumed equivalence relation.
inductive Walk (R : Fin n → Fin n → Prop) : Fin n → Fin n → Prop where
  | nil (u) : Walk R u u
  | snoc {u v w} : Walk R u v → R v w → Walk R u w

theorem walkConst {R : Fin n → Fin n → Prop} {f : Fin n → Nat}
    (he : ∀ u v, R u v → f u = f v) {u v} (hw : Walk R u v) : f u = f v := by
  induction hw with
  | nil => rfl
  | snoc _ h ih => exact ih.trans (he _ _ h)

theorem sameDegreesOnBEdge (hA : Adj A) (hB : Adj B) (hC : Adj C)
    (h : A = prod B C) (hr : reg A d) (hd : 0 < d)
    {u v : Fin n} (huv : B u v = 1) : deg B u = deg B v ∧ deg C u = deg C v := by
  have hc := transportDegree hA hB hC h huv
  have hu := degreeProduct hA hB hC h u
  have hv := degreeProduct hA hB hC h v
  rw [hr u] at hu
  rw [hr v] at hv
  have hp : 0 < deg C v := by
    by_cases hz : deg C v = 0
    · simp [hz] at hv
      omega
    · omega
  rw [hc] at hu
  exact ⟨Nat.eq_of_mul_eq_mul_right hp (hu.symm.trans hv),hc⟩

theorem sameDegreesOnTargetEdge (hA : Adj A) (hB : Adj B) (hC : Adj C)
    (h : A = prod B C) (hr : reg A d) (hd : 0 < d)
    {u v : Fin n} (huv : A u v = 1) : deg B u = deg B v ∧ deg C u = deg C v := by
  obtain ⟨w,hwB,hwC,_⟩ := uniqueMiddle h huv
  have h1 := sameDegreesOnBEdge hA hB hC h hr hd hwB
  have h2 := sameDegreesOnBEdge hA hC hB (otherFactorization hA hB hC h) hr hd hwC
  exact ⟨h1.1.trans h2.2,h1.2.trans h2.1⟩

-- Positive connected regular targets have regular factors, from literal BC=A.
theorem regularFactorsConnectedTarget (hA : Adj A) (hB : Adj B) (hC : Adj C)
    (h : A = prod B C) (hr : reg A d) (hd : 0 < d)
    (hconn : ∀ u v, Walk (fun i j => A i j = 1) u v) (root : Fin n) :
    reg B (deg B root) ∧ reg C (deg C root) := by
  constructor
  · intro v
    exact walkConst (R := fun i j => A i j = 1) (f := deg B) (fun i j hij => (sameDegreesOnTargetEdge hA hB hC h hr hd hij).1) (hconn v root)
  · intro v
    exact walkConst (R := fun i j => A i j = 1) (f := deg C) (fun i j hij => (sameDegreesOnTargetEdge hA hB hC h hr hd hij).2) (hconn v root)

theorem complementAdj (hA : Adj A) : Adj (comp A) := by
  refine ⟨compSymm hA,?_,?_⟩
  · intro i; simp [comp]
  · intro i j
    by_cases hij : i = j <;> simp [comp,hij]

-- Equitability works in either direction for commuting matrices, including
-- a regular complement and a factor that commutes with it.
theorem equitableCommutingEdge (hD : Adj D) (hr : reg D a)
    (hcomm : prod D E = prod E D) (p : Fin n → Bool) (hp : closed D p)
    {u v : Fin n} (huv : D u v = 1) : countInto E p u = countInto E p v := by
  let f : Fin n → Nat := fun j => if p j then 1 else 0
  let g := applyMat E f
  have hf : ∀ i, applyMat D f i = a*f i := fun i => blockIndicator hD hr p hp i
  have hg (i : Fin n) : applyMat D g i = a*g i := by
    calc
      _ = applyMat (prod D E) f i := (applyAssoc D E f i).symm
      _ = applyMat (prod E D) f i := by rw [hcomm]
      _ = applyMat E (applyMat D f) i := applyAssoc E D f i
      _ = applyMat E (fun j => a*f j) i := by rw [show applyMat D f = (fun j => a*f j) from funext hf]
      _ = a*g i := applyScale E f a i
  have hEq := invariantEdge hD hr g hg huv
  change applyMat E f u = applyMat E f v at hEq
  rw [countIntoAsIndicator E p u, countIntoAsIndicator E p v] at hEq
  exact hEq

theorem countIntoLeDegree (E : Mat n) (p : Fin n → Bool) (i : Fin n) :
    countInto E p i ≤ deg E i := by
  unfold countInto block deg
  rw [sSplit (List.finRange n) p]
  omega

theorem balancedBlocks (hE : Adj E) (p q : Fin n → Bool) (d e : Nat)
    (hp : ∀ i, p i = true → countInto E q i = d)
    (hq : ∀ j, q j = true → countInto E p j = e) :
    (block p).length * d = (block q).length * e := by
  calc
    _ = S (block p) (fun i => S (block q) (E i)) := by
      rw [← sConst]
      apply sCongr
      intro i hi
      exact (hp i (List.mem_filter.mp hi).2).symm
    _ = S (block q) (fun j => S (block p) (fun i => E i j)) := sSwap _ _ _
    _ = S (block q) (fun j => countInto E p j) := by
      apply sCongr; intro j _
      apply sCongr; intro i _; exact hE.1 i j
    _ = S (block q) (fun _ => e) := by
      apply sCongr; intro j hj; exact hq j (List.mem_filter.mp hj).2
    _ = _ := sConst _ _

theorem crossRatioDvd {s t b c : Nat} (hs : 0 < s) (h : s*b = t*c) :
    s / Nat.gcd s t ∣ c := by
  let g := Nat.gcd s t
  have hg : 0 < g := Nat.gcd_pos_of_pos_left _ hs
  have hsg : g*(s/g) = s := Nat.mul_div_cancel' (Nat.gcd_dvd_left s t)
  have htg : g*(t/g) = t := Nat.mul_div_cancel' (Nat.gcd_dvd_right s t)
  have he : (s/g)*b = (t/g)*c := by
    apply Nat.eq_of_mul_eq_mul_left hg
    rw [← Nat.mul_assoc, hsg, ← Nat.mul_assoc, htg]
    exact h
  have hcop : Nat.Coprime (s/g) (t/g) := Nat.gcd_div_gcd_div_gcd_of_pos_left hs
  exact hcop.dvd_of_dvd_mul_left ⟨b,he.symm⟩

-- A component partition is specified by Boolean cells, actual walks within
-- the corresponding complement, and a size-ratio bound for every other cell.
-- No balance or equitability premise is assumed.
theorem selectedComponentClosed (hA : Adj A) (hB : Adj B) (hC : Adj C)
    (h : A = prod B C) (hr : reg B a) (hF : reg (comp A) d)
    (p : Fin n → Bool) (hp : closed (comp A) p)
    (hpconn : ∀ i j, p i = true → p j = true → Walk (fun u v => comp A u v = 1) i j)
    (hothers : ∀ v, p v = false → ∃ q : Fin n → Bool,
      q v = true ∧ closed (comp A) q ∧
      (∀ i j, q i = true → q j = true → Walk (fun u v => comp A u v = 1) i j) ∧
      a < (block p).length / Nat.gcd (block p).length (block q).length) : closed B p := by
  intro u v hu hv
  by_cases hzero : B u v = 0
  · exact hzero
  exfalso
  have hb : B u v = 1 := by have hbnd := hB.2.2 u v; omega
  obtain ⟨q,hqv,hq,hqconn,hratio⟩ := hothers v hv
  have hcomm := (bCompCommute hA hB hC h hr).symm
  let b := countInto B q u
  let c := countInto B p v
  have hbconst (i : Fin n) (hi : p i = true) : countInto B q i = b :=
    walkConst (fun x y hxy => equitableCommutingEdge (complementAdj hA) hF hcomm q hq hxy) (hpconn i u hi hu)
  have hcconst (j : Fin n) (hj : q j = true) : countInto B p j = c :=
    walkConst (fun x y hxy => equitableCommutingEdge (complementAdj hA) hF hcomm p hp hxy) (hqconn j v hj hqv)
  have hbalance := balancedBlocks hB p q b c hbconst hcconst
  have hum : u ∈ block p := by simp [block, hu]
  have hs : 0 < (block p).length := List.length_pos_of_mem hum
  have hdiv := crossRatioDvd hs hbalance
  have hpos : 0 < c := by
    have hlo := leSum (block p) (f := B v) hum
    change B v u ≤ c at hlo
    rw [← hB.1 u v, hb] at hlo
    omega
  have hle := Nat.le_of_dvd hpos hdiv
  have hc := countIntoLeDegree B p v
  rw [hr v] at hc
  change c ≤ a at hc
  omega

-- The actual closed complement component with an outside vertex has size
-- divisible by the regular factor degree.
theorem selectedComponentDvd (hA : Adj A) (hB : Adj B) (h : A = prod B C)
    (hr : reg B a) (p : Fin n → Bool) (hpF : closed (comp A) p)
    (hpB : closed B p) (v : Fin n) (hv : p v = false) : a ∣ (block p).length := by
  have hz : countInto (comp A) p v = 0 := by
    apply sZero
    intro i hi
    rw [compSymm hA v i]
    exact hpF i v (List.mem_filter.mp hi).2 hv
  have he := blockCongruence hA hB h hr p hpB v
  simp [hv,hz] at he
  exact ⟨_,he⟩

theorem matchingRow (_hB : Adj B) (hr : reg B 1) {u v : Fin n}
    (huv : B u v = 1) (E : Mat n) (w : Fin n) : prod B E u w = E v w := by
  have hsum : S (List.finRange n) (B u) = 1 := hr u
  obtain ⟨z,hz,hz1,hu⟩ := uniquePositive (List.finRange n) (List.nodup_finRange n) hsum
  have hzv : v = z := by
    by_cases hn : v = z
    · exact hn
    · have hc := hu v (by simp) hn
      omega
  subst z
  have hrow (i : Fin n) : B u i * E i w = if i = v then E i w else 0 := by
    by_cases hi : i = v
    · subst i; simp [huv]
    · have hzero := hu i (by simp) hi
      simp [hi,hzero]
  unfold prod
  rw [sCongr _ (fun i _ => hrow i), sDelta _ (List.nodup_finRange n)]
  simp

theorem matchingMateMissing (_hA : Adj A) (hB : Adj B) (hC : Adj C)
    (h : A = prod B C) (hr : reg B 1) {u v : Fin n} (huv : B u v = 1) :
    comp A u v = 1 := by
  have hne : u ≠ v := by
    intro he; subst v; have hz := hB.2.1 u; omega
  have hz : A u v = 0 := by rw [h,matchingRow hB hr huv C v,hC.2.1 v]
  simp [comp,hne,hz]

def sizesGcd : List (Fin n → Bool) → Nat
  | [] => 0
  | p :: ps => Nat.gcd (block p).length (sizesGcd ps)

theorem dvdSizesGcd (ps : List (Fin n → Bool)) (a : Nat)
    (h : ∀ p ∈ ps, a ∣ (block p).length) : a ∣ sizesGcd ps := by
  induction ps with
  | nil => exact Nat.dvd_zero a
  | cons p ps ih =>
    exact Nat.dvd_gcd (h p (by simp)) (ih (fun q hq => h q (by simp [hq])))

-- A selected list of genuine complement components with gcd one and
-- sufficiently large size ratios to every other component forces degree one.
theorem selectedComponentsForceOne (hA : Adj A) (hB : Adj B) (hC : Adj C)
    (h : A = prod B C) (hr : reg B a) (hF : reg (comp A) d)
    (ps : List (Fin n → Bool)) (hgcd : sizesGcd ps = 1)
    (hsel : ∀ p ∈ ps,
      closed (comp A) p ∧
      (∀ i j, p i = true → p j = true → Walk (fun u v => comp A u v = 1) i j) ∧
      (∃ v, p v = false) ∧
      (∀ v, p v = false → ∃ q : Fin n → Bool,
        q v = true ∧ closed (comp A) q ∧
        (∀ i j, q i = true → q j = true → Walk (fun u v => comp A u v = 1) i j) ∧
        a < (block p).length / Nat.gcd (block p).length (block q).length)) : a = 1 := by
  have hdvd : ∀ p ∈ ps, a ∣ (block p).length := by
    intro p hp
    obtain ⟨hpF,hconn,⟨v,hv⟩,hothers⟩ := hsel p hp
    have hpB := selectedComponentClosed hA hB hC h hr hF p hpF hconn hothers
    exact selectedComponentDvd hA hB h hr p hpF hpB v hv
  have hh := dvdSizesGcd ps a hdvd
  rw [hgcd] at hh
  exact Nat.dvd_one.mp hh

theorem matchingFactorPreservesComplement (hA : Adj A) (hB : Adj B) (hC : Adj C)
    (h : A = prod B C) (hr : reg B 1) {u v i j : Fin n}
    (huv : B u v = 1) (hij : B i j = 1) : comp A u i = comp A v j := by
  have hji : B j i = 1 := by rw [← hB.1 i j]; exact hij
  have hc := bCompCommute hA hB hC h hr
  calc
    comp A u i = comp A i u := compSymm hA u i
    _ = prod B (comp A) j u := (matchingRow hB hr hji (comp A) u).symm
    _ = prod (comp A) B u j := by
      apply sCongr
      intro k _
      rw [hB.1 j k,compSymm hA k u,Nat.mul_comm]
    _ = prod B (comp A) u j := by rw [hc]
    _ = comp A v j := matchingRow hB hr huv (comp A) j

theorem twoNeighbors (F : Mat n) {u v z w : Fin n} (hd : deg F u = 2)
    (hvz : v ≠ z) (hv : F u v = 1) (hz : F u z = 1) (hw : F u w = 1) :
    w = v ∨ w = z := by
  by_cases hvw : w = v
  · exact Or.inl hvw
  by_cases hzw : w = z
  · exact Or.inr hzw
  exfalso
  let l := List.finRange n
  have hle (i : Fin n) : delta i v + delta i z + delta i w ≤ F u i := by
    by_cases hiv : i = v
    · subst i; simp [delta,hvz,Ne.symm hvw,hv]
    by_cases hiz : i = z
    · subst i; simp [delta,hiv,Ne.symm hzw,hz]
    by_cases hiw : i = w
    · subst i; simp [delta,hvw,hzw,hw]
    · simp [delta,hiv,hiz,hiw]
  have hs := sLe l (fun i _ => hle i)
  have hsum (j : Fin n) : S l (fun i => delta i j) = 1 := by
    unfold delta l
    rw [sDelta _ (List.nodup_finRange n)]
    simp
  rw [sAdd,sAdd,hsum v,hsum z,hsum w] at hs
  change 1 + 1 + 1 ≤ deg F u at hs
  omega

-- An edge in a degree-two complement with four consecutive distinct path
-- vertices z-u-v-w and absent z-w cannot be a matching-factor mate edge.
-- This includes every edge of a cycle of length >= 5.
theorem longCycleMateImpossible (hA : Adj A) (hB : Adj B) (hC : Adj C)
    (h : A = prod B C) (hr : reg B 1) {u v z w : Fin n}
    (hdeg : deg (comp A) u = 2) (hvz : v ≠ z) (hwu : w ≠ u)
    (huz : comp A u z = 1) (hvw : comp A v w = 1)
    (hwz : comp A w z = 0) : B u v = 0 := by
  by_cases hzero : B u v = 0
  · exact hzero
  exfalso
  have huv : B u v = 1 := by have hb := hB.2.2 u v; omega
  have hsum : S (List.finRange n) (B w) = 1 := hr w
  obtain ⟨t,_,hwt,_⟩ := uniquePositive (List.finRange n) (List.nodup_finRange n) hsum
  have hut : comp A u t = 1 := by
    have hvu : B v u = 1 := by rw [← hB.1 u v]; exact huv
    exact (matchingFactorPreservesComplement hA hB hC h hr hvu hwt).symm.trans hvw
  have htv : t ≠ v := by
    intro he
    subst t
    have hvwB : B v w = 1 := by rw [← hB.1 w v]; exact hwt
    have hvuB : B v u = 1 := by rw [← hB.1 u v]; exact huv
    have hsumv : S (List.finRange n) (B v) = 1 := hr v
    obtain ⟨r,_,_,huniq⟩ := uniquePositive (List.finRange n) (List.nodup_finRange n) hsumv
    have hur : u = r := by
      by_cases her : u = r
      · exact her
      · have hz := huniq u (by simp) her; omega
    have hwr : w = r := by
      by_cases her : w = r
      · exact her
      · have hz := huniq w (by simp) her; omega
    exact hwu (hwr.trans hur.symm)
  have hFuv := matchingMateMissing hA hB hC h hr huv
  have htz : t = z := (twoNeighbors (comp A) hdeg hvz hFuv huz hut).resolve_left htv
  have hm := matchingMateMissing hA hB hC h hr hwt
  rw [htz,hwz] at hm
  contradiction

#print axioms regularFactorsConnectedTarget
#print axioms equitableCommutingEdge
#print axioms balancedBlocks
#print axioms crossRatioDvd
#print axioms selectedComponentClosed
#print axioms selectedComponentDvd
#print axioms matchingMateMissing
#print axioms selectedComponentsForceOne
#print axioms matchingFactorPreservesComplement
#print axioms longCycleMateImpossible

end MPFCritical111
