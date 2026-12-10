import FourierGap73

namespace ExactColor73

-- A color character has one integer residue coordinate per nonreference color.
def bad {V I : Type} (coords : List I) (m : Int) (s : V -> I -> Int)
    (t : I -> Int) (x y : V) : Bool :=
  coords.any (fun j => decide ((s x j + s y j + t j) % m != 0))

theorem commonPhase (m a b c t : Int)
    (ha : (a + c + t) % m = 0) (hb : (b + c + t) % m = 0) :
    a % m = b % m := by
  apply (Int.emod_add_cancel_right (c+t)).mp
  simpa only [Int.add_assoc] using ha.trans hb.symm

theorem vectorWitness {V I : Type} (coords : List I) (m : Int)
    (s : V -> I -> Int) (t : I -> Int) (x y z : V)
    (hne : ∃ j ∈ coords, s x j % m ≠ s y j % m) :
    bad coords m s t x z || bad coords m s t y z = true := by
  obtain ⟨j, hj, hjne⟩ := hne
  by_cases hx : (s x j + s z j + t j) % m = 0
  · have hy : (s y j + s z j + t j) % m ≠ 0 :=
      fun hy => hjne (commonPhase m (s x j) (s y j) (s z j) (t j) hx hy)
    have hb : bad coords m s t y z = true := by
      apply List.any_eq_true.mpr
      exact ⟨j,hj,by simp [hy]⟩
    simp [hb]
  · have hb : bad coords m s t x z = true := by
      apply List.any_eq_true.mpr
      exact ⟨j,hj,by simp [hx]⟩
    simp [hb]

-- Fixed-size extraction: a constant label yields exactly the target phase
-- on every coloring with the prescribed count, not just an average phase.
theorem constantPhase (m u f r : Int) (h : r % m = (2*f)%m) :
    (2*u*f - u*r) % m = 0 := by
  have he : (2*u*f) = u*(2*f) := by
    rw [Int.mul_comm 2 u, Int.mul_assoc]
  rw [he, Int.sub_emod, Int.mul_emod u (2*f), Int.mul_emod u r, h]
  simp

theorem constantVectorPhase {I : Type} (coords : List I) (m : Int)
    (u f r : I -> Int) (h : ∀ j ∈ coords, r j % m = (2*f j)%m) :
    ((coords.map (fun j => 2*u j*f j-u j*r j)).sum) % m = 0 := by
  induction coords with
  | nil => simp
  | cons j js ih =>
    have hj := constantPhase m (u j) (f j) (r j) (h j (by simp))
    have hs := ih (fun i hi => h i (by simp [hi]))
    simp only [List.map_cons, List.sum_cons]
    rw [Int.add_emod, hj, hs]
    simp

-- Literal edge-color phase sum for a constant label on a color class.
def coloredPhase {E : Type} (col : E -> Bool) (u : Int) (es : List E) : Int :=
  (es.map (fun e => if col e then 2*u else 0)).sum

theorem coloredPhaseCount {E : Type} (col : E -> Bool) (u : Int) (es : List E) :
    coloredPhase col u es = 2*u*(es.countP col : Int) := by
  induction es with
  | nil => simp [coloredPhase]
  | cons e rest ih =>
    simp only [coloredPhase, List.map_cons, List.sum_cons] at ih ⊢
    rw [List.countP_cons, ih]
    cases hc : col e <;> simp [Int.mul_add, Int.add_comm]

-- Codegree and rectangular summation for whole vector characters.
def vectorBadDeg {V I : Type} (vs : List V) (E : V -> V -> Bool)
    (coords : List I) (m : Int) (s : V -> I -> Int) (t : I -> Int) (x : V) : Nat :=
  vs.countP (fun z => E x z && bad coords m s t x z)

theorem vectorCodeg {V I : Type} (vs : List V) (E : V -> V -> Bool)
    (coords : List I) (m : Int) (s : V -> I -> Int) (t : I -> Int) (x y : V)
    (hne : ∃ j ∈ coords, s x j % m ≠ s y j % m) :
    FourierGap73.codeg vs E x y ≤ vectorBadDeg vs E coords m s t x + vectorBadDeg vs E coords m s t y := by
  unfold FourierGap73.codeg vectorBadDeg
  apply Nat.le_trans _ (FourierGap73.countUnion vs _ _)
  apply List.countP_mono_left
  intro z _ hz
  have hx : E x z = true := (Bool.and_eq_true_iff.mp hz).1
  have hy : E y z = true := (Bool.and_eq_true_iff.mp hz).2
  simpa [hx,hy] using vectorWitness coords m s t x y z hne

def classOf {V I : Type} (coords : List I) (m : Int) (s : V -> I -> Int)
    (v : V) (x : V) : Bool :=
  coords.all (fun j => decide (s x j % m = s v j % m))

theorem vectorGap {V I : Type} (vs : List V) (E : V -> V -> Bool)
    (coords : List I) (m : Int) (s : V -> I -> Int) (t : I -> Int) (v : V) (C : Nat)
    (hcodeg : ∀ x ∈ vs, ∀ y ∈ vs,
      (∃ j ∈ coords, s x j % m ≠ s y j % m) → C ≤ FourierGap73.codeg vs E x y) :
    let p := classOf coords m s v
    let U := vs.filter p
    let W := vs.filter (fun x => !p x)
    U.length * W.length * C ≤ vs.length * FourierGap73.sumOn vs (vectorBadDeg vs E coords m s t) := by
  dsimp
  let p := classOf coords m s v
  let U := vs.filter p
  let W := vs.filter (fun x => !p x)
  let f := vectorBadDeg vs E coords m s t
  change U.length * W.length * C ≤ vs.length * FourierGap73.sumOn vs f
  have rect : U.length * W.length * C ≤ W.length * FourierGap73.sumOn U f + U.length * FourierGap73.sumOn W f := by
    apply FourierGap73.rectangleBound
    intro x hx y hy
    have hxm := List.mem_filter.mp hx
    have hym := List.mem_filter.mp hy
    have hxu : classOf coords m s v x = true := hxm.2
    have hyu : classOf coords m s v y = false := by simpa [p] using hym.2
    unfold classOf at hxu hyu
    obtain ⟨j,hj,hjne⟩ := List.all_eq_false.mp hyu
    have hxe : s x j % m = s v j % m := by simpa using List.all_eq_true.mp hxu j hj
    have hye : s y j % m ≠ s v j % m := by simpa using hjne
    have hne : ∃ j ∈ coords, s x j % m ≠ s y j % m :=
      ⟨j,hj,fun hh => hye (hh.symm.trans hxe)⟩
    exact Nat.le_trans (hcodeg x hxm.1 y hym.1 hne) (vectorCodeg vs E coords m s t x y hne)
  have hu : U.length ≤ vs.length := List.length_filter_le _ _
  have hw : W.length ≤ vs.length := List.length_filter_le _ _
  have hs : FourierGap73.sumOn U f + FourierGap73.sumOn W f = FourierGap73.sumOn vs f := FourierGap73.sumPartition vs p f
  apply Nat.le_trans rect
  calc
    W.length * FourierGap73.sumOn U f + U.length * FourierGap73.sumOn W f ≤ vs.length * FourierGap73.sumOn U f + vs.length * FourierGap73.sumOn W f :=
      Nat.add_le_add (Nat.mul_le_mul_right _ hw) (Nat.mul_le_mul_right _ hu)
    _ = vs.length * FourierGap73.sumOn vs f := by rw [← Nat.mul_add, hs]

-- Last-row reconstruction in a compatible residue table.
theorem residueDivisor (m a target prev : Int) (hm : a ∣ m)
    (ht : a ∣ target) (hp : a ∣ prev) : a ∣ (target-prev)%m := by
  apply Int.dvd_iff_emod_eq_zero.mpr
  rw [Int.emod_emod_of_dvd _ hm]
  exact Int.emod_eq_zero_of_dvd (Int.dvd_sub ht hp)

theorem sumMapMod (m : Int) (xs : List Int) :
    (xs.map (fun x => x%m)).sum % m = xs.sum % m := by
  induction xs with
  | nil => rfl
  | cons x rest ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [Int.add_emod (x%m), Int.emod_emod, ih, ← Int.add_emod]

theorem sumDiff (xs : List (Int × Int)) :
    (xs.map (fun x => x.1-x.2)).sum = (xs.map Prod.fst).sum-(xs.map Prod.snd).sum := by
  induction xs with
  | nil => rfl
  | cons x rest ih =>
    simp only [List.map_cons, List.sum_cons, ih]
    omega

theorem lastRowSum (m : Int) (xs : List (Int × Int)) :
    (xs.map (fun x => (x.1-x.2)%m)).sum %m =
      ((xs.map Prod.fst).sum-(xs.map Prod.snd).sum)%m := by
  have h := sumMapMod m (xs.map (fun x => x.1-x.2))
  simp only [List.map_map, sumDiff] at h
  exact h

theorem lastRowUnique (m target prev r : Int)
    (hr : 0 ≤ r ∧ r < m) (hcol : (r+prev)%m = target%m) :
    r = (target-prev)%m := by
  have he : (r+prev)%m = ((target-prev)+prev)%m := by simpa using hcol
  have h := (Int.emod_add_cancel_right prev).mp he
  rwa [Int.emod_eq_of_lt hr.1 hr.2] at h

#print axioms commonPhase
#print axioms vectorWitness
#print axioms constantPhase
#print axioms constantVectorPhase
#print axioms coloredPhaseCount
#print axioms vectorCodeg
#print axioms vectorGap
#print axioms residueDivisor
#print axioms sumMapMod
#print axioms sumDiff
#print axioms lastRowSum
#print axioms lastRowUnique

end ExactColor73
