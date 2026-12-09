import Std

namespace SparseTernary6
set_option maxRecDepth 100000
set_option maxHeartbeats 0

abbrev F3 := Fin 3
abbrev E := Fin 15 → F3
abbrev S := Fin 7 → F3

def Hrows : List (List Nat) := [
 [1,0,0,0,0,0,0,0,2,2,0,0,1,2,0],
 [0,1,0,0,0,0,0,2,1,0,2,0,1,0,1],
 [0,0,1,0,0,0,0,2,0,1,0,2,1,0,0],
 [0,0,0,1,0,0,0,0,1,2,0,1,0,2,2],
 [0,0,0,0,1,0,0,2,0,1,2,0,0,2,0],
 [0,0,0,0,0,1,0,1,0,0,2,1,1,0,2],
 [0,0,0,0,0,0,1,0,1,0,1,1,0,1,1]]

def H (r : Fin 7) (i : Fin 15) : F3 := ⟨(Hrows[r.val]![i.val]!) % 3, by omega⟩

def support (e : E) : List (Fin 15) := (List.finRange 15).filter (fun i => e i != 0)
def weight (e : E) : Nat := (support e).length

def rowWeight (r : Fin 7) : Nat := weight (H r)
def syndrome (e : E) (r : Fin 7) : F3 := ((List.finRange 15).map (fun i => H r i * e i)).foldl (· + ·) 0

def single (i : Fin 15) (a : F3) : E := fun j => if j = i then a else 0
def double (i j : Fin 15) (a b : F3) : E := fun k => if k = i then a else if k = j then b else 0

def nz : List F3 := [1,2]

def errors : List E := [fun _ => 0] ++
  ((List.finRange 15).flatMap fun i => nz.map (single i)) ++
  ((List.finRange 15).flatMap fun i => ((List.finRange 15).filter (i < ·)).flatMap fun j =>
    nz.flatMap fun a => nz.map (double i j a))

def syndromeCode (e : E) : Nat := ((List.finRange 7).map (fun r => (syndrome e r).val)).foldr (fun x y => x + 3*y) 0

theorem rowWeights : (List.finRange 7).map rowWeight = [5,6,5,6,5,6,6] := by decide

theorem errorCount : errors.length = 451 := by decide


def literalCodes : List Nat := [0,1,2,3,6,9,18,27,54,81,162,243,486,729,1458,429,579,761,1519,146,208,1383,1785,1017,2007,256,512,947,1567,1272,1734,4,7,5,8,10,19,11,20,28,55,29,56,82,163,83,164,244,487,245,488,730,1459,731,1460,430,580,431,581,759,1520,760,1518,144,209,145,207,1384,1786,1385,1787,1018,2008,1019,2009,257,510,255,511,945,1568,946,1566,1273,1735,1274,1736,12,21,15,24,30,57,33,60,84,165,87,168,246,489,249,492,732,1461,735,1464,423,582,426,576,764,1513,758,1516,149,211,152,214,1377,1788,1380,1782,1020,2010,1023,2013,259,506,253,509,950,1570,953,1573,1275,1728,1269,1731,36,63,45,72,90,171,99,180,252,495,261,504,738,1467,747,1476,411,588,420,570,770,1528,779,1537,155,190,137,199,1392,1794,1401,1803,999,2016,1008,1998,265,494,247,503,956,1576,965,1585,1281,1743,1290,1752,108,189,135,216,270,513,297,540,756,1485,783,1512,456,606,483,633,788,1465,734,1492,92,235,119,181,1410,1812,1437,1839,1044,1953,990,1980,283,539,310,566,893,1594,920,1540,1218,1761,1245,1707,324,567,405,648,810,1539,891,1620,267,660,348,498,842,1600,923,1681,227,46,65,127,1221,1866,1302,1704,1098,2088,1179,2169,337,593,418,674,785,1648,866,1486,1353,1815,1434,1896,972,1701,1215,1944,672,93,186,336,1004,1762,1247,2005,389,451,632,694,897,2028,1140,1542,1260,1521,774,1764,499,26,13,269,1190,1810,1433,2053,786,1977,1029,1491,1158,1308,1887,2037,1490,61,32,790,875,937,1604,1666,2112,327,654,1056,1746,549,288,1278,985,1241,1714,1970,1676,109,218,838,2001,276,543,1005,1181,1939,1340,2089,305,367,725,517,831,1962,981,1635,1419,1680,840,1857,649,176,106,326,1133,1753,1283,2146,963,2154,1122,1575,823,966,1581,1646,2135,359,706,1108,1778,500,268,1258,1014,1261,1766,2019,1624,138,195,818,1952,299,514,976,1286,1931,1348,1750,1055,2072,1198,2107,399,628,437,690,766,1629,828,1532,1337,1799,1399,1942,1671,474,615,876,901,1157,2041,1559,2087,520,302,1165,1917,192,141,1323,1246,773,1534,1763,1883,397,686,1306,1479,564,282,744,1200,1823,1456,2076,799,1981,1046,1508,2138,413,571,1114]
theorem codesLiteral : errors.map syndromeCode = literalCodes := by decide

theorem codesDistinct : (errors.map syndromeCode).Nodup := by
  rw [codesLiteral]
  decide


theorem mem_support (e : E) (i : Fin 15) : i ∈ support e ↔ e i ≠ 0 := by
  simp [support]

theorem support_nodup (e : E) : (support e).Nodup :=
  List.Pairwise.filter _ (List.nodup_finRange 15)

theorem mem_nz (a : F3) (ha : a ≠ 0) : a ∈ nz := by
  have h0 : a.val ≠ 0 := fun h => ha (Fin.ext h)
  have hlt := a.isLt
  have h : a.val = 1 ∨ a.val = 2 := by omega
  rcases h with h | h
  · have eq : a = 1 := Fin.ext h
    simp [nz, eq]
  · have eq : a = 2 := Fin.ext h
    simp [nz, eq]

theorem zero_mem : (fun _ : Fin 15 => (0 : F3)) ∈ errors := by
  simp [errors]

theorem single_mem (i : Fin 15) (a : F3) (ha : a ≠ 0) : single i a ∈ errors := by
  unfold errors
  apply List.mem_append_left
  apply List.mem_append_right
  apply List.mem_flatMap.mpr
  exact ⟨i, List.mem_finRange i, List.mem_map.mpr ⟨a, mem_nz a ha, rfl⟩⟩

theorem double_mem (i j : Fin 15) (a b : F3) (hij : i < j) (ha : a ≠ 0) (hb : b ≠ 0) : double i j a b ∈ errors := by
  unfold errors
  apply List.mem_append_right
  apply List.mem_flatMap.mpr
  refine ⟨i, List.mem_finRange i, List.mem_flatMap.mpr ⟨j, ?_, ?_⟩⟩
  · exact List.mem_filter.mpr ⟨List.mem_finRange j, decide_eq_true hij⟩
  · exact List.mem_flatMap.mpr ⟨a, mem_nz a ha, List.mem_map.mpr ⟨b, mem_nz b hb, rfl⟩⟩

theorem zero_outside (e : E) (i : Fin 15) (h : i ∉ support e) : e i = 0 := by
  by_cases hn : e i = 0
  · exact hn
  · exact False.elim (h ((mem_support e i).2 hn))

theorem double_from_support (e : E) (i j : Fin 15)
    (hij : i < j) (hi : i ∈ support e) (hj : j ∈ support e)
    (hsub : ∀ k, k ∈ support e → k = i ∨ k = j) : e ∈ errors := by
  have he : e = double i j (e i) (e j) := by
    funext k
    unfold double
    split <;> rename_i hk
    · subst k; rfl
    · split <;> rename_i hjk
      · subst k; rfl
      · exact zero_outside e k (fun h => (hsub k h).elim hk hjk)
  rw [he]
  exact double_mem i j (e i) (e j) hij ((mem_support e i).1 hi) ((mem_support e j).1 hj)

theorem complete_errors (e : E) (h : weight e ≤ 2) : e ∈ errors := by
  unfold weight at h
  cases hs : support e with
  | nil =>
    have he : e = fun _ => 0 := by
      funext i
      apply zero_outside e i
      simp [hs]
    rw [he]
    exact zero_mem
  | cons i xs =>
    cases xs with
    | nil =>
      have hi : e i ≠ 0 := (mem_support e i).1 (by simp [hs])
      have he : e = single i (e i) := by
        funext k
        unfold single
        split <;> rename_i hk
        · subst k; rfl
        · exact zero_outside e k (by simpa [hs] using hk)
      rw [he]
      exact single_mem i (e i) hi
    | cons j ys =>
      have hy : ys = [] := by
        have : ys.length = 0 := by
          have hlen : (i :: j :: ys).length ≤ 2 := by rw [← hs]; exact h
          simp only [List.length_cons] at hlen
          omega
        exact List.eq_nil_of_length_eq_zero this
      subst ys
      have hn := support_nodup e
      rw [hs] at hn
      have hij : i ≠ j := by simpa using hn
      have hi : i ∈ support e := by simp [hs]
      have hj : j ∈ support e := by simp [hs]
      have hsub : ∀ k, k ∈ support e → k = i ∨ k = j := by simp [hs]
      rcases (show i < j ∨ j < i by omega) with hlt | hlt
      · exact double_from_support e i j hlt hi hj hsub
      · exact double_from_support e j i hlt hj hi (fun k hk => (hsub k hk).symm)

theorem mapNodup_injective {α β : Type} (f : α → β) (l : List α)
    (hn : (l.map f).Nodup) {x y : α} (hx : x ∈ l) (hy : y ∈ l) (he : f x = f y) : x = y := by
  obtain ⟨i, hi, hxi⟩ := List.mem_iff_getElem.mp hx
  obtain ⟨j, hj, hyj⟩ := List.mem_iff_getElem.mp hy
  have hi' : i < (l.map f).length := by simpa using hi
  have hj' : j < (l.map f).length := by simpa using hj
  have hij : i = j := hn.eq_of_getElem_eq hi' hj' (by simp [hxi, hyj, he])
  subst j
  exact hxi.symm.trans hyj

theorem separates_all_errors (e f : E) (he : weight e ≤ 2) (hf : weight f ≤ 2)
    (hs : syndrome e = syndrome f) : e = f := by
  apply mapNodup_injective syndromeCode errors codesDistinct (complete_errors e he) (complete_errors f hf)
  unfold syndromeCode
  rw [hs]

theorem row_cap (r : Fin 7) : rowWeight r ≤ 6 := by
  have h : rowWeight r ∈ (List.finRange 7).map rowWeight := List.mem_map.mpr ⟨r, List.mem_finRange r, rfl⟩
  rw [rowWeights] at h
  simp at h
  omega

-- Source-faithful existence statement, with actual ternary functions and matrix-vector multiplication.
def syndromeOf {r : Nat} (M : Fin r → Fin 15 → F3) (e : E) : Fin r → F3 :=
  fun j => ((List.finRange 15).map (fun i => M j i * e i)).foldl (· + ·) 0

def Good (r : Nat) (M : Fin r → Fin 15 → F3) : Prop :=
  (∀ j, weight (M j) ≤ 6) ∧
  ∀ e f : E, weight e ≤ 2 → weight f ≤ 2 → syndromeOf M e = syndromeOf M f → e = f

theorem seven_checks_exist : ∃ M : Fin 7 → Fin 15 → F3, Good 7 M := by
  refine ⟨H, row_cap, ?_⟩
  intro e f he hf hs
  exact separates_all_errors e f he hf hs

#print axioms rowWeights
#print axioms errorCount
#print axioms codesLiteral
#print axioms codesDistinct
#print axioms complete_errors
#print axioms separates_all_errors
#print axioms seven_checks_exist
end SparseTernary6
