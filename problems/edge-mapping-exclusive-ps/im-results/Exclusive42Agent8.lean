import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace Exclusive42Agent8

abbrev Edge := Fin 28
abbrev Host := List Edge
abbrev Mask := Nat

def edges : List Edge := List.finRange 28

def edgeV (e : Edge) : Nat := #[3,5,9,17,33,65,129,6,10,18,34,66,130,12,20,36,68,132,24,40,72,136,48,80,144,96,160,192][e.val]!

def tripleV (i : Nat) : Nat := #[7,11,19,35,67,131,13,21,37,69,133,25,41,73,137,49,81,145,97,161,193,14,22,38,70,134,26,42,74,138,50,82,146,98,162,194,28,44,76,140,52,84,148,100,164,196,56,88,152,104,168,200,112,176,208,224][i]!

def disj (e j : Edge) : Bool := edgeV e &&& edgeV j == 0

def literalBad (e j : Edge) (i : Nat) : Bool :=
  (edgeV e &&& tripleV i == edgeV e) && (edgeV j &&& tripleV i == 0)

def bits : List Nat → Nat
  | [] => 0
  | i :: is => 2^i ||| bits is

theorem bits_testBit (xs : List Nat) (i : Nat) :
    (bits xs).testBit i = decide (i ∈ xs) := by
  induction xs with
  | nil => simp [bits]
  | cons x xs ih => simp [bits, Nat.testBit_or, Nat.testBit_two_pow, ih, List.mem_cons, eq_comm]

def marked (e j : Edge) : List Nat := (List.range 56).filter (literalBad e j)

def computedMask (e j : Edge) : Nat := bits (marked e j)

def table : Array (Array Nat) := #[
  #[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 60, 58, 54, 46, 30, 57, 53, 45, 29, 51, 43, 27, 39, 23, 15],
  #[0, 0, 0, 0, 0, 0, 0, 0, 1920, 1856, 1728, 1472, 960, 0, 0, 0, 0, 0, 1793, 1665, 1409, 897, 1601, 1345, 833, 1217, 705, 449],
  #[0, 0, 0, 0, 0, 0, 0, 30720, 0, 28736, 26688, 22592, 14400, 0, 28674, 26626, 22530, 14338, 0, 0, 0, 0, 24642, 20546, 12354, 18498, 10306, 6210],
  #[0, 0, 0, 0, 0, 0, 0, 231424, 229504, 0, 198784, 166016, 100480, 229380, 0, 198660, 165892, 100356, 0, 196740, 163972, 98436, 0, 0, 0, 133252, 67716, 34948],
  #[0, 0, 0, 0, 0, 0, 0, 823296, 819456, 790784, 0, 561408, 299264, 819208, 790536, 0, 561160, 299016, 786696, 0, 557320, 295176, 0, 528648, 266504, 0, 0, 37128],
  #[0, 0, 0, 0, 0, 0, 0, 1384448, 1376768, 1319424, 1122816, 0, 336384, 1376272, 1318928, 1122320, 0, 335888, 1311248, 1114640, 0, 328208, 1057296, 0, 270864, 0, 74256, 0],
  #[0, 0, 0, 0, 0, 0, 0, 1720320, 1704960, 1590272, 1197056, 672768, 0, 1703968, 1589280, 1196064, 671776, 0, 1573920, 1180704, 656416, 0, 1066016, 541728, 0, 148512, 0, 0],
  #[0, 0, 62914560, 60817408, 56623104, 48234496, 31457280, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 58720257, 54525953, 46137345, 29360129, 52428801, 44040193, 27262977, 39845889, 23068673, 14680065],
  #[0, 1006632960, 0, 941621248, 874512384, 740294656, 471859200, 0, 0, 0, 0, 0, 0, 0, 939524098, 872415234, 738197506, 469762050, 0, 0, 0, 0, 807403522, 673185794, 404750338, 606076930, 337641474, 203423746],
  #[0, 7583301632, 7520387072, 0, 6513754112, 5440012288, 3292528640, 0, 0, 0, 0, 0, 0, 7516192772, 0, 6509559812, 5435817988, 3288334340, 0, 6446645252, 5372903428, 3225419780, 0, 0, 0, 4366270468, 2218786820, 1145044996],
  #[0, 26977763328, 26851934208, 25912410112, 0, 18396217344, 9806282752, 0, 0, 0, 0, 0, 0, 26843545608, 25904021512, 0, 18387828744, 9797894152, 25778192392, 0, 18261999624, 9672065032, 0, 17322475528, 8732540936, 0, 0, 1216348168],
  #[0, 45365592064, 45113933824, 43234885632, 36792434688, 0, 11022630912, 0, 0, 0, 0, 0, 0, 45097156624, 43218108432, 36775657488, 0, 11005853712, 42966450192, 36523999248, 0, 10754195472, 34644951056, 0, 8875147280, 0, 2432696336, 0],
  #[0, 56371445760, 55868129280, 52110032896, 39225131008, 22045261824, 0, 0, 0, 0, 0, 0, 0, 55834574880, 52076478496, 39191576608, 22011707424, 0, 51573162016, 38688260128, 21508390944, 0, 34930163744, 17750294560, 0, 4865392672, 0, 0],
  #[1030792151040, 0, 0, 962074771456, 893355294720, 755916341248, 481038434304, 0, 0, 962072674368, 893353197632, 755914244160, 481036337216, 0, 0, 0, 0, 0, 0, 0, 0, 0, 824635818048, 687196864576, 412318957632, 618477387840, 343599480896, 206160527424],
  #[7765300871168, 0, 7696585588736, 0, 6665793437696, 5566281809920, 3367258554368, 0, 7696581394560, 0, 6665789243520, 5566277615744, 3367254360192, 0, 0, 0, 0, 0, 0, 6597073961088, 5497562333312, 3298539077760, 0, 0, 0, 4466770182272, 2267746926720, 1168235298944],
  #[27625229647872, 0, 27487799083008, 26525726408704, 0, 18829145014272, 10033051992064, 0, 27487790694656, 26525718020352, 0, 18829136625920, 10033043603712, 0, 0, 0, 0, 0, 26388287455488, 0, 18691706061056, 9895613038848, 0, 17729633386752, 8933540364544, 0, 0, 1236958970112],
  #[46454366273536, 0, 46179505143808, 44255359795200, 37658290028544, 0, 11270010961920, 0, 46179488367104, 44255343018496, 37658273251840, 0, 11269994185216, 0, 0, 0, 0, 0, 43980481888768, 37383412122112, 0, 10995133055488, 35459266773504, 0, 9070987706880, 0, 2473917940224, 0],
  #[57724360458240, 0, 57174638198784, 53326347501568, 40132207968256, 22540021923840, 0, 0, 57174604645376, 53326313948160, 40132174414848, 22539988370432, 0, 0, 0, 0, 0, 0, 52776591688704, 39582452155392, 21990266110976, 0, 35734161458176, 18141975413760, 0, 4947835880448, 0, 0],
  #[492649928720384, 492581276352512, 0, 0, 422281251651584, 351912507473920, 211175019118592, 492581209245696, 0, 0, 422281184544768, 351912440367104, 211174952011776, 0, 0, 422212532176896, 351843787999232, 211106299643904, 0, 0, 0, 0, 0, 0, 0, 281543763298304, 140806274942976, 70437530765312],
  #[1759356043395072, 1759218738659328, 0, 1688987433435136, 0, 1196406224191488, 633456270770176, 1759218604445696, 0, 1688987299221504, 0, 1196406089977856, 633456136556544, 0, 1688849994485760, 0, 1196268785242112, 633318831820800, 0, 0, 0, 0, 0, 1126037480017920, 563087526596608, 0, 0, 70506317352960],
  #[2955762133368832, 2955487523897344, 0, 2815024913448960, 2392812448382976, 0, 703962588119040, 2955487255470080, 0, 2815024645021696, 2392812179955712, 0, 703962319691776, 0, 2814750035550208, 2392537570484224, 0, 703687710220288, 0, 0, 0, 0, 2252074960035840, 0, 563225099771904, 0, 141012634705920, 0],
  #[3659724453052416, 3659175234109440, 0, 3378250013212672, 2533825083080704, 1407925176238080, 0, 3659174697254912, 0, 3378249476358144, 2533824546226176, 1407924639383552, 0, 0, 3377700257415168, 2533275327283200, 1407375420440576, 0, 0, 0, 0, 0, 2252350106386432, 1126450199543808, 0, 282025269411840, 0, 0],
  #[13582267137916928, 13581168700030976, 13511899467481088, 0, 0, 9078668584288256, 4575068956917760, 13581167626321920, 13511898393772032, 0, 0, 9078667510579200, 4575067883208704, 13510799955886080, 0, 0, 9077569072693248, 4573969445322752, 0, 0, 9008299840143360, 4504700212772864, 0, 0, 0, 0, 0, 71469329580032],
  #[22660934648463360, 22658737772691456, 22520199307591680, 0, 18157337168576512, 0, 4646538286465024, 22658735625273344, 22520197160173568, 0, 18157335021158400, 0, 4646536139046912, 22518000284401664, 0, 18155138145386496, 0, 4644339263275008, 0, 18016599680286720, 0, 4505800798175232, 0, 0, 0, 0, 142938659160064, 0],
  #[27307470787444736, 27303077035900928, 27026000105701376, 0, 18300275827671040, 9293076572930048, 0, 27303072741064704, 27025995810865152, 0, 18300271532834816, 9293072278093824, 0, 27021602059321344, 0, 18295877781291008, 9288678526550016, 0, 0, 18018800851091456, 9011601596350464, 0, 0, 0, 0, 285877318320128, 0, 0],
  #[41104142692777984, 41095355189690368, 40541201329291264, 36600551655342080, 0, 0, 5075354263748608, 41095346600017920, 40541192739618816, 36600543065669632, 0, 0, 5075345674076160, 40532405236531200, 36591755562582016, 0, 0, 5066558170988544, 36037601702182912, 0, 0, 4512404310589440, 0, 0, 571754636640256, 0, 0, 0],
  #[46179488366592000, 46161913360416768, 45053605639618560, 37172306291720192, 0, 10150708527497216, 0, 46161896181071872, 45053588460273664, 37172289112375296, 0, 10150691348152320, 0, 45036013454098432, 37154714106200064, 0, 10133116341977088, 0, 36046406385401856, 0, 9024808621178880, 0, 0, 1143509273280512, 0, 0, 0, 0],
  #[56330179714220032, 56295029701869568, 54078414260273152, 38315815564476416, 20301417054994432, 0, 0, 56294995343179776, 54078379901583360, 38315781205786624, 20301382696304640, 0, 0, 54043229889232896, 38280631193436160, 20266232683954176, 0, 0, 36064015751839744, 18049617242357760, 0, 0, 2287018546561024, 0, 0, 0, 0, 0]
]

def badMask (e j : Edge) : Nat := table[e.val]![j.val]!

theorem table_correct (e j : Edge) : badMask e j = computedMask e j := by
  revert j
  revert e
  decide

theorem mask_testBit (e j : Edge) (i : Nat) :
    (badMask e j).testBit i = (decide (i < 56) && literalBad e j i) := by
  rw [table_correct, computedMask, bits_testBit]
  simp [marked, List.mem_filter, List.mem_range]

/-- No two distinct host edges are both bad on one triple. -/
def Avoids (h : Host) (f : Edge → Edge) : Prop :=
  ∀ e ∈ h, ∀ k ∈ h, e ≠ k → ∀ i : Nat, i < 56 →
    ¬ (literalBad e (f e) i = true ∧ literalBad k (f k) i = true)

def Active (h : Host) (f : Edge → Edge) : Prop := ∀ e ∈ h, disj e (f e) = true

def Closed (h : Host) (f : Edge → Edge) : Prop := ∀ e ∈ h, f e ∈ h

theorem mask_disjoint_of_avoids {h : Host} {f : Edge → Edge} (ha : Avoids h f)
    {e k : Edge} (he : e ∈ h) (hk : k ∈ h) (hne : e ≠ k) :
    badMask e (f e) &&& badMask k (f k) = 0 := by
  apply Nat.eq_of_testBit_eq
  intro i
  rw [Nat.testBit_and, mask_testBit, mask_testBit]
  simp only [Nat.zero_testBit]
  by_cases hi : i < 56
  · simp only [hi, decide_true, Bool.true_and]
    have h := ha e he k hk hne i hi
    cases h₁ : literalBad e (f e) i <;> cases h₂ : literalBad k (f k) i <;> simp_all
  · simp [hi]

def domain (h : Host) (e : Edge) : List Mask :=
  (h.filter (disj e)).map (badMask e)

def search : List (List Mask) → Mask → Bool
  | [], _ => true
  | d :: ds, used => d.any (fun m => (m &&& used == 0) && search ds (m ||| used))

def ordered (h : Host) : Host := h.mergeSort (fun a b => (domain h a).length ≤ (domain h b).length)

def feasible (h : Host) : Bool := search ((ordered h).map (domain h)) 0

/-- Every literal valid closed map yields a successful recursive mask search.
    Only soundness in this direction is needed to certify impossibility. -/
theorem search_from_map (es h : Host) (f : Edge → Edge) (used : Mask)
    (hs : es ⊆ h) (hn : es.Nodup) (ha : Active h f) (hc : Closed h f)
    (hav : Avoids h f) (hu : ∀ e ∈ es, badMask e (f e) &&& used = 0) :
    search (es.map (domain h)) used = true := by
  induction es generalizing used with
  | nil => rfl
  | cons e es ih =>
    rw [List.nodup_cons] at hn
    have he : e ∈ h := hs (by simp)
    simp only [List.map_cons, search, List.any_eq_true]
    refine ⟨badMask e (f e), ?_, ?_⟩
    · apply List.mem_map.mpr
      exact ⟨f e, List.mem_filter.mpr ⟨hc e he, ha e he⟩, rfl⟩
    · have h₀ := hu e (by simp)
      have ht : es ⊆ h := fun _ hx => hs (by simp [hx])
      have hnext : ∀ k ∈ es, badMask k (f k) &&& (badMask e (f e) ||| used) = 0 := by
        intro k hk
        rw [Nat.and_or_distrib_left,
          mask_disjoint_of_avoids hav (ht hk) he (by intro hke; subst k; exact hn.1 hk),
          hu k (by simp [hk]), Nat.zero_or]
      simp only [h₀, beq_self_eq_true, Bool.true_and]
      exact ih (badMask e (f e) ||| used) ht hn.2 hnext

theorem feasible_of_map {h : Host} {f : Edge → Edge} (hn : h.Nodup)
    (ha : Active h f) (hc : Closed h f) (hav : Avoids h f) : feasible h = true := by
  unfold feasible
  have p := List.mergeSort_perm h (fun a b => (domain h a).length ≤ (domain h b).length)
  exact search_from_map (ordered h) h f 0
    (fun _ hx => p.mem_iff.mp hx) (p.nodup_iff.mpr hn) ha hc hav (by simp)

/-- Each disjoint source-image pair marks exactly four literal triples. -/
theorem marked_four (e j : Edge) : disj e j = true → (marked e j).length = 4 := by
  revert j
  revert e
  decide

theorem marked_nodup (e j : Edge) : (marked e j).Nodup :=
  List.Nodup.sublist List.filter_sublist List.nodup_range

theorem marks_length (es : Host) (f : Edge → Edge) (ha : Active es f) :
    (es.flatMap (fun e => marked e (f e))).length = 4 * es.length := by
  induction es with
  | nil => rfl
  | cons e es ih =>
    rw [List.flatMap_cons, List.length_append, marked_four e (f e) (ha e (by simp)),
      ih (fun k hk => ha k (by simp [hk])), List.length_cons]
    omega

theorem marks_nodup (es : Host) (f : Edge → Edge) (hn : es.Nodup) (hav : Avoids es f) :
    (es.flatMap (fun e => marked e (f e))).Nodup := by
  induction es with
  | nil => simp
  | cons e es ih =>
    rw [List.nodup_cons] at hn
    rw [List.flatMap_cons, List.nodup_append]
    refine ⟨marked_nodup _ _, ih hn.2 ?_, ?_⟩
    · intro a ha b hb hab i hi
      exact hav a (by simp [ha]) b (by simp [hb]) hab i hi
    · intro a ha b hb heq
      subst b
      obtain ⟨k, hk, hmark⟩ := List.mem_flatMap.mp hb
      have hne : e ≠ k := fun heq => hn.1 (heq ▸ hk)
      have h1 := List.mem_filter.mp ha
      have h2 := List.mem_filter.mp hmark
      exact hav e (by simp) k (by simp [hk]) hne a (List.mem_range.mp h1.1) ⟨h1.2,h2.2⟩

theorem marks_subset (h : Host) (f : Edge → Edge) :
    h.flatMap (fun e => marked e (f e)) ⊆ List.range 56 := by
  intro i hi
  obtain ⟨e, _, he⟩ := List.mem_flatMap.mp hi
  exact (List.mem_filter.mp he).1

/-- Literal universal p upper bound, applicable to any active-source list.
    No closure assumption. -/
theorem p_upper (h : Host) (f : Edge → Edge) (hn : h.Nodup)
    (ha : Active h f) (hav : Avoids h f) : h.length ≤ 14 := by
  have hlen := List.Nodup.length_le_of_subset (marks_nodup h f hn hav) (marks_subset h f)
  rw [marks_length h f ha, List.length_range] at hlen
  omega

end Exclusive42Agent8
#print axioms Exclusive42Agent8.table_correct
#print axioms Exclusive42Agent8.mask_testBit
#print axioms Exclusive42Agent8.feasible_of_map
#print axioms Exclusive42Agent8.p_upper
