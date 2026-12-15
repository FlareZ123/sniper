namespace ReciprocalPrime181Agent27

def period : Nat := 97890884445187913775350054400
def threshold : Nat := 1199153341509039368419968000
def oldThreshold : Nat := 1417111253590032000

def plus : List Nat := [
  0, 1199153341509039368419968000, 6315540931947607340345164796,
  16108626554271428849108236794, 34735475125711840371898406398,
  35934628467220879740318374400, 61956255977967034035031679998,
  63155409319476073403451648000, 75786491183371288084141977594,
  87977883488713188329744985596, 91895117737642716933250214394,
  94293424420660795670090150396, 96691731103678874406930086398,
  97890884445187913775350054394, 97890884445187913775350054396,
  97890884445187913775350054398
]

def minus : List Nat := [
  0, 2, 4, 1199153341509039368419968000,
  3597460024527118105259904002, 5995766707545196842099840004,
  9913000956474725445605068802, 22104393261816625691208076804,
  34735475125711840371898406398, 35934628467220879740318374400,
  61956255977967034035031679998, 63155409319476073403451648000,
  81782257890916484926241817604, 91575343513240306435004889602,
  96691731103678874406930086398, 97890884445187913775350054398
]

theorem plus_count : plus.length = 16 := by native_decide
theorem minus_count : minus.length = 16 := by native_decide
theorem plus_nodup : plus.Nodup := by native_decide
theorem minus_nodup : minus.Nodup := by native_decide
theorem plus_below_period : plus.all (fun x => x < period) = true := by native_decide
theorem minus_below_period : minus.all (fun x => x < period) = true := by native_decide
theorem plus_minimum : plus.all (fun x => x = 0 ∨ threshold ≤ x) = true := by native_decide
theorem minus_minimum : minus.all (fun x => x ≤ 4 ∨ threshold ≤ x) = true := by native_decide
theorem positive_first_undetected : plus[1]? = some threshold := by native_decide
theorem negative_first_nonconstant_undetected : minus[3]? = some threshold := by native_decide
theorem exact_range_gain : threshold = 846195624 * oldThreshold := by native_decide

theorem both_signs_have_sixteen_residual_classes :
    plus.length = 16 ∧ minus.length = 16 := by
  exact ⟨plus_count, minus_count⟩

end ReciprocalPrime181Agent27
