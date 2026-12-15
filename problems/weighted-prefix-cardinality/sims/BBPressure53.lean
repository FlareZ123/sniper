import Std

namespace BBPressure53

-- Exact rational comparison 337857101/4630500000 >= 4/55
theorem gapTwoDen : (337857101 : Nat) * 55 >= 4 * 4630500000 := by decide

-- Exact rational comparison 88317400/88356987 < 1/1
theorem gapTwoSquare : (88317400 : Nat) * 1 < 1 * 88356987 := by decide

-- Exact rational comparison 32/24057 < 1/700
theorem gapTwoTilt : (32 : Nat) * 700 < 1 * 24057 := by decide

-- Exact rational comparison 7554332800/3100248909 >= 243/100
theorem gapTwoLength : (7554332800 : Nat) * 100 >= 243 * 3100248909 := by decide

-- Exact rational comparison 17767400000000/6519823455627 >= 27/10
theorem head3 : (17767400000000 : Nat) * 10 >= 27 * 6519823455627 := by decide

-- Exact rational comparison 40000660000000000/13711188727183581 >= 29/10
theorem head4 : (40000660000000000 : Nat) * 10 >= 29 * 13711188727183581 := by decide

-- Exact rational comparison 87766154000000000000/28834629893267070843 >= 3/1
theorem head5 : (87766154000000000000 : Nat) * 1 >= 3 * 28834629893267070843 := by decide

-- Exact rational comparison 189579598600000000000000/60639226665540649982829 >= 31/10
theorem head6 : (189579598600000000000000 : Nat) * 10 >= 31 * 60639226665540649982829 := by decide

-- Exact rational comparison 861872338306000000000000000000/268183589604060068479909380861 >= 16/5
theorem head8 : (861872338306000000000000000000 : Nat) * 5 >= 16 * 268183589604060068479909380861 := by decide

-- Exact rational comparison 262144/387420489 <= 9/11000
theorem gapCut1 : (262144 : Nat) * 11000 <= 9 * 387420489 := by decide

-- Exact rational comparison 524288/1162261467 <= 1/2211
theorem gapCut2 : (524288 : Nat) * 2211 <= 1 * 1162261467 := by decide

-- Exact rational comparison 131072/129140163 <= 31/29700
theorem gapCut3 : (131072 : Nat) * 29700 <= 31 * 129140163 := by decide

-- Exact rational comparison 131072/129140163 <= 903/737000
theorem gapCut4 : (131072 : Nat) * 737000 <= 903 * 129140163 := by decide

-- Exact rational comparison 8192/1594323 <= 729/140000
theorem gapCut5 : (8192 : Nat) * 140000 <= 729 * 1594323 := by decide

-- Exact rational comparison 609316/34171875 >= 4/225
theorem globalDen : (609316 : Nat) * 225 >= 4 * 34171875 := by decide

-- Exact rational comparison 376/467775 = 376/467775
theorem globalNormConstant : (376 : Nat) * 467775 = 376 * 467775 := by decide

-- Exact rational comparison 989503001/40500000000 >= 1/42
theorem smallDen : (989503001 : Nat) * 42 >= 1 * 40500000000 := by decide

-- Exact rational comparison 998950030001/40500000000000 >= 5/204
theorem anchorDen : (998950030001 : Nat) * 204 >= 5 * 40500000000000 := by decide

-- Exact rational comparison 145/2676888 < 1/10000
theorem anchorTilt : (145 : Nat) * 10000 < 1 * 2676888 := by decide

-- Exact rational comparison 1600025/11898469728 >= 1/7450
theorem anchorRankTwo : (1600025 : Nat) * 7450 >= 1 * 11898469728 := by decide

-- Exact rational comparison 14500145/107086227552 >= 1/7450
theorem anchorPropagation : (14500145 : Nat) * 7450 >= 1 * 107086227552 := by decide

-- Exact rational comparison 4194304/31381059609 <= 1/7450
theorem generalCutoff : (4194304 : Nat) * 7450 <= 1 * 31381059609 := by decide

-- Exact rational comparison 2097152/10460353203 <= 10001/40864824
theorem typeCut2 : (2097152 : Nat) * 40864824 <= 10001 * 10460353203 := by decide

-- Exact rational comparison 1048576/3486784401 <= 10001/27243216
theorem typeCut3 : (1048576 : Nat) * 27243216 <= 10001 * 3486784401 := by decide

-- Exact rational comparison 524288/1162261467 <= 10001/20432412
theorem typeCut4 : (524288 : Nat) * 20432412 <= 10001 * 1162261467 := by decide

-- Exact rational comparison 262144/387420489 <= 10001/13621608
theorem typeCut6 : (262144 : Nat) * 13621608 <= 10001 * 387420489 := by decide

-- Exact rational comparison 131072/129140163 <= 10001/9081072
theorem typeCut9 : (131072 : Nat) * 9081072 <= 10001 * 129140163 := by decide

-- Exact rational comparison 7/500 >= 1/108
theorem smallCap : (7 : Nat) * 108 >= 1 * 500 := by decide

-- Exact rational comparison 997501/13500000 >= 5/69
theorem gapTwoBOnlyDen : (997501 : Nat) * 69 >= 5 * 13500000 := by decide

-- Exact rational comparison 50005/44756712 >= 131072/129140163
theorem gapTwoBOnlyShort : (50005 : Nat) * 129140163 >= 131072 * 44756712 := by decide

-- Exact rational comparison 792701600/795212883 < 1/1
theorem gapTwoBOnlySquare : (792701600 : Nat) * 1 < 1 * 795212883 := by decide

-- Exact rational comparison 10001/9009000 >= 131072/129140163
theorem gapTwoBOnlyCap : (10001 : Nat) * 129140163 >= 131072 * 9009000 := by decide

-- Exact rational comparison 361286125/182171007018 >= 65536/43046721
theorem gapAnchor_ab_ba : (361286125 : Nat) * 43046721 >= 65536 * 182171007018 := by decide

-- Exact rational comparison 68010625/42039463158 >= 65536/43046721
theorem gapAnchor_ab_bab : (68010625 : Nat) * 43046721 >= 65536 * 42039463158 := by decide

-- Exact rational comparison 340053125/182171007018 >= 65536/43046721
theorem gapAnchor_abb_ba : (340053125 : Nat) * 43046721 >= 65536 * 182171007018 := by decide

-- Exact rational comparison 72264875/49683001914 >= 131072/129140163
theorem gapAnchor_abb_bab : (72264875 : Nat) * 129140163 >= 131072 * 49683001914 := by decide

-- Exact rational comparison 68010625/49683001914 >= 131072/129140163
theorem gapAnchor_bba_ba : (68010625 : Nat) * 129140163 >= 131072 * 49683001914 := by decide

-- Exact rational comparison 4250875/3821769378 >= 131072/129140163
theorem gapAnchor_bba_bab : (4250875 : Nat) * 129140163 >= 131072 * 3821769378 := by decide

#print axioms gapTwoDen
#print axioms gapTwoSquare
#print axioms gapTwoTilt
#print axioms gapTwoLength
#print axioms head3
#print axioms head4
#print axioms head5
#print axioms head6
#print axioms head8
#print axioms gapCut1
#print axioms gapCut2
#print axioms gapCut3
#print axioms gapCut4
#print axioms gapCut5
#print axioms globalDen
#print axioms globalNormConstant
#print axioms smallDen
#print axioms anchorDen
#print axioms anchorTilt
#print axioms anchorRankTwo
#print axioms anchorPropagation
#print axioms generalCutoff
#print axioms typeCut2
#print axioms typeCut3
#print axioms typeCut4
#print axioms typeCut6
#print axioms typeCut9
#print axioms smallCap
#print axioms gapTwoBOnlyDen
#print axioms gapTwoBOnlyShort
#print axioms gapTwoBOnlySquare
#print axioms gapTwoBOnlyCap
#print axioms gapAnchor_ab_ba
#print axioms gapAnchor_ab_bab
#print axioms gapAnchor_abb_ba
#print axioms gapAnchor_abb_bab
#print axioms gapAnchor_bba_ba
#print axioms gapAnchor_bba_bab
end BBPressure53
