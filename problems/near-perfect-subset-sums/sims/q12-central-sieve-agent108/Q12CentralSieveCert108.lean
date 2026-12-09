import Q12CentralSieveBlock0108
import Q12CentralSieveBlock1108
import Q12CentralSieveBlock2108
import Q12CentralSieveBlock3108
import Q12CentralSieveBlock4108
import Q12CentralSieveBlock5108
import Q12CentralSieveBlock6108
open Q12CentralSieve108
namespace Q12CentralSieve108
set_option maxHeartbeats 0
set_option maxRecDepth 1000000

theorem block_sound (start len L : Nat) (hs : start <= L) (he : L < start+len) (h : checkBlock start len = true) : checkL L = true := by
  unfold checkBlock at h
  have hm : L-start ∈ List.range len := by simp; omega
  have H := List.all_eq_true.mp h (L-start) hm
  have heq : start+(L-start)=L := by omega
  rwa [heq] at H

theorem fullBox (L : Nat) (hL : 1 <= L) (hU : L <= 1838) : checkL L = true := by
  by_cases h0 : L <= 100
  · exact block_sound 1 100 L (by omega) (by omega) block00
  by_cases h1 : L <= 200
  · exact block_sound 101 100 L (by omega) (by omega) block01
  by_cases h2 : L <= 300
  · exact block_sound 201 100 L (by omega) (by omega) block02
  by_cases h3 : L <= 400
  · exact block_sound 301 100 L (by omega) (by omega) block03
  by_cases h4 : L <= 500
  · exact block_sound 401 100 L (by omega) (by omega) block04
  by_cases h5 : L <= 600
  · exact block_sound 501 100 L (by omega) (by omega) block05
  by_cases h6 : L <= 700
  · exact block_sound 601 100 L (by omega) (by omega) block06
  by_cases h7 : L <= 800
  · exact block_sound 701 100 L (by omega) (by omega) block07
  by_cases h8 : L <= 900
  · exact block_sound 801 100 L (by omega) (by omega) block08
  by_cases h9 : L <= 1000
  · exact block_sound 901 100 L (by omega) (by omega) block09
  by_cases h10 : L <= 1100
  · exact block_sound 1001 100 L (by omega) (by omega) block10
  by_cases h11 : L <= 1200
  · exact block_sound 1101 100 L (by omega) (by omega) block11
  by_cases h12 : L <= 1300
  · exact block_sound 1201 100 L (by omega) (by omega) block12
  by_cases h13 : L <= 1400
  · exact block_sound 1301 100 L (by omega) (by omega) block13
  by_cases h14 : L <= 1500
  · exact block_sound 1401 100 L (by omega) (by omega) block14
  by_cases h15 : L <= 1600
  · exact block_sound 1501 100 L (by omega) (by omega) block15
  by_cases h16 : L <= 1700
  · exact block_sound 1601 100 L (by omega) (by omega) block16
  by_cases h17 : L <= 1800
  · exact block_sound 1701 100 L (by omega) (by omega) block17
  exact block_sound 1801 38 L (by omega) (by omega) block18

theorem allCentralShapes (L j : Nat) (hL : 1 <= L) (hU : L <= 1838) (hj : j <= L) (hn : exactTest L j = true) : shape L j ∈ known :=
  checkL_sound L j hj (fullBox L hL hU) hn

#print axioms allCentralShapes
end Q12CentralSieve108
