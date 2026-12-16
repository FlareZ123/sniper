import Std
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace P4Shapes8
abbrev E := Fin 28
def ids : List E := List.finRange 28
def pairs (n : Nat) := (List.range n).flatMap (fun a => ((List.range n).filter (fun b => a < b)).map (fun b => (a,b)))
def edgeIndex (n a b : Nat) : Nat := (pairs n).idxOf (min a b,max a b)
def pathMask (n a b c d : Nat) : Nat := 2^edgeIndex n a b + 2^edgeIndex n b c + 2^edgeIndex n c d
def paths (n : Nat) : List Nat := (List.range n).flatMap fun a => (List.range n).flatMap fun b => (List.range n).flatMap fun c => ((List.range n).filter fun d => a != b && a != c && a != d && b != c && b != d && c != d).map (pathMask n a b c)
def has (p : Nat) (e : E) : Bool := p.testBit e.val
def inHost (p h : Nat) : Bool := p &&& h == p
def Avoids (n h : Nat) (f : E → E) : Prop := ∀ p ∈ paths n, inHost p h = true → ∃ e, f e ≠ e ∧ has p e = true ∧ has p (f e) = true
def hitList (ps : List Nat) (e g : E) : List Nat := if e = g then [] else ps.filter (fun p => has p e && has p g)
def capWith (h c : Nat) (e : E) : Nat := if has h e then c else 0
def capUsed (ps : List Nat) (e : E) : Nat := if ps.any (fun p => has p e) then 1 else 0
def check (n h : Nat) (ps : List Nat) (cap : E → Nat) : Bool :=
  decide ps.Nodup && ps.all (fun p => (paths n).contains p && inHost p h) &&
  ids.all (fun e => ids.all (fun g => (hitList ps e g).length ≤ cap e)) &&
  decide ((ids.map cap).sum < ps.length)
theorem sum_le (es : List E) (ps : List Nat) (f : E → E) (cap : E → Nat)
    (hc : ∀ e ∈ es, (hitList ps e (f e)).length ≤ cap e) :
    (es.flatMap (fun e => hitList ps e (f e))).length ≤ (es.map cap).sum := by
  induction es with
  | nil => simp
  | cons e es ih =>
    simp only [List.flatMap_cons, List.length_append, List.map_cons, List.sum_cons]
    exact Nat.add_le_add (hc e (by simp)) (ih (fun g hg => hc g (by simp [hg])))
theorem obstruction (n h : Nat) (ps : List Nat) (cap : E → Nat)
    (hc : check n h ps cap = true) : ∀ f : E → E, ¬ Avoids n h f := by
  simp only [check, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true, List.contains_iff_mem] at hc
  obtain ⟨⟨⟨hn, hv⟩, hl⟩, hs⟩ := hc
  intro f ha
  have sub : ps ⊆ ids.flatMap (fun e => hitList ps e (f e)) := by
    intro p hp
    obtain ⟨e, hne, h1, h2⟩ := ha p (hv p hp).1 (hv p hp).2
    apply List.mem_flatMap.mpr
    refine ⟨e, List.mem_finRange e, ?_⟩
    simp [hitList, Ne.symm hne, hp, h1, h2]
  have hlen := hn.length_le_of_subset sub
  have hcap := sum_le ids ps f cap (fun e he => hl e he (f e) (List.mem_finRange (f e)))
  omega
def ps_59326 : List Nat := [268, 530, 1058, 8198, 8216, 8960, 16394, 16432, 17920, 32788, 32808, 34048]
theorem no_59326 : ∀ f, ¬ Avoids 7 59326 f := obstruction 7 59326 ps_59326 (capUsed ps_59326) (by decide)
def ps_61245 : List Nat := [268, 273, 521, 560, 1029, 1312, 16420, 17920, 32788, 32808, 33536]
theorem no_61245 : ∀ f, ¬ Avoids 7 61245 f := obstruction 7 61245 ps_61245 (capUsed ps_61245) (by decide)
def ps_61308 : List Nat := [784, 1288, 1568, 3136, 8216, 8512, 10752, 16432, 16960, 25600, 32808, 51200]
theorem no_61308 : ∀ f, ¬ Avoids 7 61308 f := obstruction 7 61308 ps_61308 (capUsed ps_61308) (by decide)
def ps_61372 : List Nat := [388, 776, 1568, 2060, 2688, 16424, 17536, 32804, 32904, 34048, 51200]
theorem no_61372 : ∀ f, ¬ Avoids 7 61372 f := obstruction 7 61372 ps_61372 (capUsed ps_61372) (by decide)
def ps_120383 : List Nat := [545, 1033, 1058, 4102, 4136, 16387, 16420, 17920, 32773, 32778, 53248]
theorem no_120383 : ∀ f, ¬ Avoids 7 120383 f := obstruction 7 120383 ps_120383 (capUsed ps_120383) (by decide)
def ps_120445 : List Nat := [532, 545, 1029, 1120, 16432, 16449, 17920, 65553, 65572, 66112]
theorem no_120445 : ∀ f, ¬ Avoids 7 120445 f := obstruction 7 120445 ps_120445 (capUsed ps_120445) (by decide)
def ps_120569 : List Nat := [81, 545, 656, 1120, 16432, 16960, 17409, 33920, 65728, 67072, 98320]
theorem no_120569 : ∀ f, ¬ Avoids 7 120569 f := obstruction 7 120569 ps_120569 (capUsed ps_120569) (by decide)
def ps_120570 : List Nat := [74, 592, 1072, 4120, 4130, 5184, 16402, 16480, 17920, 32808, 53248]
theorem no_120570 : ∀ f, ¬ Avoids 7 120570 f := obstruction 7 120570 ps_120570 (capUsed ps_120570) (by decide)
def ps_120700 : List Nat := [296, 532, 4168, 4864, 32792, 32804, 33088, 65548, 65584, 66112, 102400]
theorem no_120700 : ∀ f, ¬ Avoids 7 120700 f := obstruction 7 120700 ps_120700 (capUsed ps_120700) (by decide)
def ps_122616 : List Nat := [2688, 5184, 16960, 19456, 33920, 34880, 53248, 65728, 71680, 98816]
theorem no_122616 : ∀ f, ¬ Avoids 7 122616 f := obstruction 7 122616 ps_122616 (capUsed ps_122616) (by decide)
def ps_122681 : List Nat := [296, 784, 1041, 1568, 4120, 4353, 32777, 34048, 65584, 66049, 102400]
theorem no_122681 : ∀ f, ¬ Avoids 7 122681 f := obstruction 7 122681 ps_122681 (capUsed ps_122681) (by decide)
def ps_122682 : List Nat := [296, 2082, 4120, 6400, 16394, 20512, 34824, 36866, 65584, 83968, 98560]
theorem no_122682 : ∀ f, ¬ Avoids 7 122682 f := obstruction 7 122682 ps_122682 (capUsed ps_122682) (by decide)
def ps_378107 : List Nat := [73, 161, 194, 1027, 1120, 16402, 16424, 17536, 32792, 262154, 262192, 295040]
theorem no_378107 : ∀ f, ¬ Avoids 7 378107 f := obstruction 7 378107 ps_378107 (capUsed ps_378107) (by decide)
def ps_378358 : List Nat := [148, 1184, 16420, 16576, 17664, 33028, 65920, 98320, 262192, 262464, 295040, 327684]
theorem no_378358 : ∀ f, ¬ Avoids 7 378358 f := obstruction 7 378358 ps_378358 (capUsed ps_378358) (by decide)
def ps_380275 : List Nat := [81, 98, 289, 1072, 2051, 3136, 16402, 16704, 17409, 18464]
theorem no_380275 : ∀ f, ¬ Avoids 7 380275 f := obstruction 7 380275 ps_380275 (capUsed ps_380275) (by decide)
def ps_380278 : List Nat := [2068, 2082, 16390, 16432, 51200, 65572, 98320, 262162, 294916, 329728]
theorem no_380278 : ∀ f, ¬ Avoids 7 380278 f := obstruction 7 380278 ps_380278 (capUsed ps_380278) (by decide)
def ps_86110012 : List Nat := [772, 17920, 40964, 73984, 99328, 2098432, 2121728, 16859136, 18874880, 67158016, 69206020, 83887104]
theorem no_86110012 : ∀ f, ¬ Avoids 8 86110012 f := obstruction 8 86110012 ps_86110012 (capUsed ps_86110012) (by decide)
def ps_19001212 : List Nat := [324, 776, 1044, 16456, 17920, 2097164, 2097232, 2098432, 16777240, 16777792, 18890752]
theorem no_19001212 : ∀ f, ¬ Avoids 8 19001212 f := obstruction 8 19001212 ps_19001212 (capUsed ps_19001212) (by decide)
def ps_2228092 : List Nat := [772, 2336, 6208, 8260, 12544, 65632, 68096, 2097188, 2097472, 2101760, 2170880]
theorem no_2228092 : ∀ f, ¬ Avoids 8 2228092 f := obstruction 8 2228092 ps_2228092 (capUsed ps_2228092) (by decide)
def ps_48378303 : List Nat := [262, 4101, 8321, 12544, 131456, 135170, 139268, 2097409, 2101376, 2105346]
theorem no_48378303 : ∀ f, ¬ Avoids 8 48378303 f := obstruction 8 48378303 ps_48378303 (capUsed ps_48378303) (by decide)
def ps_63058367 : List Nat := [134, 259, 4105, 4356, 8197, 8202, 12416, 131201, 135170, 139520]
theorem no_63058367 : ∀ f, ¬ Avoids 8 63058367 f := obstruction 8 63058367 ps_63058367 (capUsed ps_63058367) (by decide)
def ps_46281215 : List Nat := [134, 259, 324, 4101, 4288, 8258, 8321, 131456, 135170, 139268]
theorem no_46281215 : ∀ f, ¬ Avoids 8 46281215 f := obstruction 8 46281215 ps_46281215 (capUsed ps_46281215) (by decide)
def ps_62927359 : List Nat := [265, 386, 4099, 4168, 8258, 8321, 12544, 16777226, 16777281, 16781440]
theorem no_62927359 : ∀ f, ¬ Avoids 8 62927359 f := obstruction 8 62927359 ps_62927359 (capUsed ps_62927359) (by decide)
def rejected7 : List Nat := [59326, 61245, 61308, 61372, 120383, 120445, 120569, 120570, 120700, 122616, 122681, 122682, 378107, 378358, 380275, 380278]
def rejected8 : List Nat := [86110012, 19001212, 2228092, 48378303, 63058367, 46281215, 62927359]
theorem rejected7_no (h : Nat) (hh : h ∈ rejected7) : ∀ f, ¬ Avoids 7 h f := by
  simp only [rejected7, List.mem_cons, List.not_mem_nil, or_false] at hh
  rcases hh with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact no_59326
  · exact no_61245
  · exact no_61308
  · exact no_61372
  · exact no_120383
  · exact no_120445
  · exact no_120569
  · exact no_120570
  · exact no_120700
  · exact no_122616
  · exact no_122681
  · exact no_122682
  · exact no_378107
  · exact no_378358
  · exact no_380275
  · exact no_380278
theorem rejected8_no (h : Nat) (hh : h ∈ rejected8) : ∀ f, ¬ Avoids 8 h f := by
  simp only [rejected8, List.mem_cons, List.not_mem_nil, or_false] at hh
  rcases hh with rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact no_86110012
  · exact no_19001212
  · exact no_2228092
  · exact no_48378303
  · exact no_63058367
  · exact no_46281215
  · exact no_62927359
def witnessMap (vals : Array Nat) (e : E) : E := ⟨vals[e.val]! % 28, Nat.mod_lt _ (by decide)⟩
def witnessCheck (n h : Nat) (f : E → E) : Bool := ids.all (fun e => !has h e || (f e != e && has h (f e))) &&
  (paths n).all (fun p => !inHost p h || ids.any (fun e => f e != e && has p e && has p (f e)))
theorem witness_sound (n h : Nat) (f : E → E) (hw : witnessCheck n h f = true) :
    (∀ e, has h e = true → f e ≠ e ∧ has h (f e) = true) ∧ Avoids n h f := by
  simp only [witnessCheck, Bool.and_eq_true, List.all_eq_true, List.any_eq_true, Bool.or_eq_true, Bool.not_eq_true', bne_iff_ne] at hw
  constructor
  · intro e he
    have hh := hw.1 e (List.mem_finRange e)
    simp [he] at hh
    exact hh
  · intro p hp hh
    have hx := hw.2 p hp
    simp [hh] at hx
    obtain ⟨e, _, he⟩ := hx
    exact ⟨e,he.1.1,he.1.2,he.2⟩
def map_32700 : E → E := witnessMap #[0, 1, 7, 8, 9, 10, 6, 11, 12, 13, 14, 2, 3, 4, 5, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27]
theorem yes_32700 : (∀ e, has 32700 e = true → map_32700 e ≠ e ∧ has 32700 (map_32700 e) = true) ∧ Avoids 7 32700 map_32700 :=
  witness_sound 7 32700 map_32700 (by decide)
def map_377983 : E → E := witnessMap #[10, 6, 15, 18, 16, 14, 0, 7, 8, 9, 5, 11, 12, 13, 1, 3, 2, 17, 4, 19, 20, 21, 22, 23, 24, 25, 26, 27]
theorem yes_377983 : (∀ e, has 377983 e = true → map_377983 e ≠ e ∧ has 377983 (map_377983 e) = true) ∧ Avoids 7 377983 map_377983 :=
  witness_sound 7 377983 map_377983 (by decide)
def map_262012 : E → E := witnessMap #[0, 1, 8, 9, 10, 11, 12, 7, 13, 14, 15, 16, 17, 2, 3, 4, 5, 6, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27]
theorem yes_262012 : (∀ e, has 262012 e = true → map_262012 e ≠ e ∧ has 262012 (map_262012 e) = true) ∧ Avoids 8 262012 map_262012 :=
  witness_sound 8 262012 map_262012 (by decide)

#print axioms rejected7_no
#print axioms rejected8_no
#print axioms yes_32700
#print axioms yes_377983
#print axioms yes_262012
end P4Shapes8
