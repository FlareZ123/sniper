import MPFUniversal111

open MPFUniversal111
namespace MPFGrid111

variable {n : Nat} {A B C : Mat n}

theorem sLe (l : List α) {f g : α → Nat} (h : ∀ i ∈ l, f i ≤ g i) : S l f ≤ S l g := by
  induction l with
  | nil => simp [S]
  | cons i l ih =>
    simp only [S]
    exact Nat.add_le_add (h i (by simp)) (ih fun j hj => h j (by simp [hj]))

theorem entryProductEdge (hA : Adj A) (h : A = prod B C) {u v w : Fin n}
    (hb : B u v = 1) (hc : C v w = 1) : A u w = 1 := by
  have hlo := leSum (List.finRange n) (f := fun i => B u i * C i w) (i := v) (by simp)
  change B u v * C v w ≤ prod B C u w at hlo
  rw [← h, hb, hc] at hlo
  have hup := hA.2.2 u w
  omega

theorem otherFactorization (hA : Adj A) (hB : Adj B) (hC : Adj C)
    (h : A = prod B C) : A = prod C B := (commuteFactors hA hB hC h).symm

theorem disjointEdge (hA : Adj A) (_hB : Adj B) (hC : Adj C) (h : A = prod B C)
    {u v : Fin n} (hb : B u v = 1) : C u v = 0 := by
  have hcv := hC.2.2 u v
  by_cases hn : C u v = 0
  · exact hn
  · have hc : C u v = 1 := by omega
    rw [hC.1 u v] at hc
    have haa := entryProductEdge hA h hb hc
    rw [hA.2.1 u] at haa
    contradiction

theorem transportDegree (hA : Adj A) (hB : Adj B) (hC : Adj C) (h : A = prod B C)
    {u v : Fin n} (hb : B u v = 1) : deg C u = deg C v := by
  have hs := otherFactorization hA hB hC h
  have hbu : B v u = 1 := by rw [← hB.1 u v]; exact hb
  have hleft (z : Fin n) : C u z = C u z * A v z := by
    have hbnd := hC.2.2 u z
    by_cases hz : C u z = 0
    · simp [hz]
    · have hcz : C u z = 1 := by omega
      have ha := entryProductEdge hA h hbu hcz
      simp [ha]
  have hright (z : Fin n) : C v z = C v z * A u z := by
    have hbnd := hC.2.2 v z
    by_cases hz : C v z = 0
    · simp [hz]
    · have hcz : C v z = 1 := by omega
      have ha := entryProductEdge hA h hb hcz
      simp [ha]
  unfold deg
  calc
    S (List.finRange n) (C u) = S (List.finRange n) (fun z => C u z * A v z) := by
      apply sCongr; intro z _; exact hleft z
    _ = S (List.finRange n) (fun z => S (List.finRange n) (fun y => C u z * (C v y * B y z))) := by
      apply sCongr; intro z _; rw [sMul]
      change C u z * A v z = C u z * prod C B v z
      rw [← hs]
    _ = S (List.finRange n) (fun y => S (List.finRange n) (fun z => C v y * (C u z * B z y))) := by
      rw [sSwap]
      apply sCongr; intro y _
      apply sCongr; intro z _
      rw [hB.1 y z]; simp [Nat.mul_left_comm]
    _ = S (List.finRange n) (fun y => C v y * A u y) := by
      apply sCongr; intro y _; rw [sMul]
      change C v y * prod C B u y = C v y * A u y
      rw [← hs]
    _ = S (List.finRange n) (C v) := by
      apply sCongr; intro y _; exact (hright y).symm

theorem degreeProduct (hA : Adj A) (hB : Adj B) (hC : Adj C) (h : A = prod B C)
    (u : Fin n) : deg A u = deg B u * deg C u := by
  rw [h, degProd]
  calc
    S (List.finRange n) (fun k => B u k * deg C k) = S (List.finRange n) (fun k => deg C u * B u k) := by
      apply sCongr; intro k _
      have hbnd := hB.2.2 u k
      by_cases hk : B u k = 0
      · simp [hk]
      · have hb : B u k = 1 := by omega
        rw [hb, Nat.one_mul, Nat.mul_one, transportDegree hA hB hC h hb]
    _ = deg C u * deg B u := by rw [sMul]; rfl
    _ = deg B u * deg C u := Nat.mul_comm ..

theorem uniqueMiddle (h : A = prod B C) {u w : Fin n} (ha : A u w = 1) :
    ∃ v, B u v = 1 ∧ C v w = 1 ∧ ∀ v', B u v' = 1 → C v' w = 1 → v' = v := by
  have hh : S (List.finRange n) (fun v => B u v * C v w) = 1 := by
    change prod B C u w = 1
    rw [← h, ha]
  obtain ⟨v,hv,hprod,huniq⟩ := uniquePositive (List.finRange n) (List.nodup_finRange n) hh
  have hb : B u v = 1 := Nat.eq_one_of_mul_eq_one_right hprod
  have hc : C v w = 1 := Nat.eq_one_of_mul_eq_one_left hprod
  refine ⟨v,hb,hc,?_⟩
  intro v' hb' hc'
  by_cases he : v' = v
  · exact he
  · have hz := huniq v' (by simp) he
    simp [hb',hc'] at hz

-- The actual grid bijection is represented by mutually unique witnesses,
-- not by an assumed finite-set cardinality or by a model of graph adjacency.
def Grid (B C : Mat n) (u x y z : Fin n) : Prop :=
  B u x = 1 ∧ C u y = 1 ∧ C x z = 1 ∧ B y z = 1

theorem gridFromPair (hA : Adj A) (hB : Adj B) (hC : Adj C) (h : A = prod B C)
    {u x y : Fin n} (hx : B u x = 1) (hy : C u y = 1) :
    ∃ z, A u z = 1 ∧ Grid B C u x y z ∧ ∀ z', Grid B C u x y z' → z' = z := by
  have hxy := entryProductEdge hA h (by rw [hB.1 x u]; exact hx) hy
  obtain ⟨z,hxz,hzy,huniq⟩ := uniqueMiddle (otherFactorization hA hB hC h) hxy
  have hyz : B y z = 1 := by rw [hB.1 y z]; exact hzy
  refine ⟨z, entryProductEdge hA h hx hxz, ⟨hx,hy,hxz,hyz⟩, ?_⟩
  intro z' hgrid
  exact huniq z' hgrid.2.2.1 (by rw [hB.1 z' y]; exact hgrid.2.2.2)

theorem gridFromNeighbor (hA : Adj A) (hB : Adj B) (hC : Adj C) (h : A = prod B C)
    {u z : Fin n} (hz : A u z = 1) :
    ∃ x y, Grid B C u x y z ∧ ∀ x' y', Grid B C u x' y' z → x' = x ∧ y' = y := by
  obtain ⟨x,hux,hxz,hxuniq⟩ := uniqueMiddle h hz
  obtain ⟨y,huy,hyz,hyuniq⟩ := uniqueMiddle (otherFactorization hA hB hC h) hz
  exact ⟨x,y,⟨hux,huy,hxz,hyz⟩,fun x' y' hgrid =>
    ⟨hxuniq x' hgrid.1 hgrid.2.2.1,hyuniq y' hgrid.2.1 hgrid.2.2.2⟩⟩

theorem gridDegree (hA : Adj A) (hB : Adj B) (hC : Adj C) (h : A = prod B C)
    {u x y z : Fin n} (hg : Grid B C u x y z) :
    deg B x = deg B z ∧ deg C y = deg C z ∧ deg C x = deg C u ∧ deg B y = deg B u := by
  exact ⟨transportDegree hA hC hB (otherFactorization hA hB hC h) hg.2.2.1,
    transportDegree hA hB hC h hg.2.2.2,
    (transportDegree hA hB hC h hg.1).symm,
    (transportDegree hA hC hB (otherFactorization hA hB hC h) hg.2.1).symm⟩

#print axioms degreeProduct
#print axioms gridFromPair
#print axioms gridFromNeighbor
#print axioms gridDegree

end MPFGrid111
