import Std

namespace AtomicRepair69

-- A finite ordered mass distribution has a median crossing. The variable
-- p is the mass already traversed; T is the total target mass.
theorem medianScan (xs : List Nat) (p T : Nat)
    (hl : 2*p < T) (hr : T <= 2*(p + xs.sum)) :
    ∃ l a r, xs = l ++ a :: r ∧ 2*(p + l.sum) < T ∧
      T <= 2*(p + l.sum + a) := by
  induction xs generalizing p with
  | nil => simp at hr; omega
  | cons a r ih =>
    by_cases h : T <= 2*(p+a)
    · exact ⟨[], a, r, rfl, by simpa using hl, by simpa using h⟩
    · have hlt : 2*(p+a) < T := by omega
      have hrt : T <= 2*(p+a+r.sum) := by simpa [Nat.add_assoc] using hr
      obtain ⟨l,b,s,hs,h1,h2⟩ := ih (p+a) hlt hrt
      refine ⟨a::l,b,s,by simp [hs],?_,?_⟩
      · simpa [Nat.add_assoc] using h1
      · simpa [Nat.add_assoc] using h2

-- Integer mass version of the split-deficit bound: one of the strict
-- median sides weighs at least half the mass outside the largest atom.
theorem medianDeficit (left center right total maxAtom beta : Nat)
    (hTotal : total = left + center + right)
    (hLeft : 2*left <= total) (hRight : 2*right <= total)
    (hAtom : center <= maxAtom)
    (hBetaL : left <= beta) (hBetaR : right <= beta) :
    total <= maxAtom + 2*beta := by omega

-- Both median sides can be bounded by beta via two lexicographic cuts.
theorem medianSides (left center right total : Nat)
    (hTotal : total = left + center + right)
    (hLeft : 2*left <= total) (hRight : 2*right <= total) :
    min left (center+right) = left ∧ min (left+center) right = right := by
  constructor
  · apply Nat.min_eq_left; omega
  · apply Nat.min_eq_right; omega

-- A certified beta upper bound gives a uniquely heavy atom whenever
-- four beta is less than the cell mass.
theorem heavyAtom (total atom beta : Nat)
    (h : total <= atom + 2*beta) (hHeavy : 4*beta < total) :
    total < 2*atom := by omega

theorem uniqueHeavy (total a b : Nat)
    (hDisjoint : a+b <= total) (hHeavyA : total < 2*a) :
    ¬ total < 2*b := by omega

theorem heavyDescendant (parent child atom : Nat)
    (hParent : parent < 2*atom) (hChild : atom <= child) (hSub : child <= parent) :
    parent < 2*child ∧ child < 2*atom := by omega

-- Adding the per-cell deficit inequalities gives a global bound.
theorem sumDeficit (xs : List (Nat × Nat × Nat))
    (h : ∀ x ∈ xs, x.1 <= x.2.1 + 2*x.2.2) :
    (xs.map (fun x => x.1)).sum <=
      (xs.map (fun x => x.2.1)).sum + 2*(xs.map (fun x => x.2.2)).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hs := ih (fun y hy => h y (by simp [hy]))
    simp only [List.map_cons, List.sum_cons]
    omega

-- The numerical strip charge used for nonintegrable cap repair. In any
-- common integer scaling, bad mass for f is at most bad target mass
-- plus the two marginal errors; max(f,h) is at most their sum there.
theorem stripCharge (fBad hBad targetBad errRow errCol : Nat)
    (hf : fBad <= targetBad + errRow + errCol)
    (hh : hBad <= targetBad) :
    fBad+hBad <= 2*targetBad+errRow+errCol := by omega

#print axioms medianScan
#print axioms medianDeficit
#print axioms medianSides
#print axioms heavyAtom
#print axioms uniqueHeavy
#print axioms heavyDescendant
#print axioms sumDeficit
#print axioms stripCharge

end AtomicRepair69
