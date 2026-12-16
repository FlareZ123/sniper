import Bound
import W3
import W4
import W5
import W6
import W7
import W8
import W9
import W10
import W11
import W12
import W13
import W14
import W15
import W16
import W17
import W18
import W19
import W20
import W21
import W22
import W23
import W24
import W25
import W26
import W27
import W28
import W29
import W30
import W31
import W32
import W33
import W34
import W35
import W36
import W37
import W38
import W39
import W40
import W41
import W42
import W43
import W44
import W45
import W46
import W47
import W48
import W49
import W50
import W51
import W52
import W53
import W54
namespace SpiderEight68
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem exact_two8 (k : Nat) (hk : 3 ≤ k) : (∃ H O h rs, LiteralTwo k H O h rs) ↔ k ≤ 54 := by
  constructor
  · rintro ⟨H,O,h,rs,hw⟩
    by_cases h : k ≤ 54
    · exact h
    · exact False.elim (no_two8 (by omega) hw)
  · intro hle
    have hc : k = 3 ∨ k = 4 ∨ k = 5 ∨ k = 6 ∨ k = 7 ∨ k = 8 ∨ k = 9 ∨ k = 10 ∨ k = 11 ∨ k = 12 ∨ k = 13 ∨ k = 14 ∨ k = 15 ∨ k = 16 ∨ k = 17 ∨ k = 18 ∨ k = 19 ∨ k = 20 ∨ k = 21 ∨ k = 22 ∨ k = 23 ∨ k = 24 ∨ k = 25 ∨ k = 26 ∨ k = 27 ∨ k = 28 ∨ k = 29 ∨ k = 30 ∨ k = 31 ∨ k = 32 ∨ k = 33 ∨ k = 34 ∨ k = 35 ∨ k = 36 ∨ k = 37 ∨ k = 38 ∨ k = 39 ∨ k = 40 ∨ k = 41 ∨ k = 42 ∨ k = 43 ∨ k = 44 ∨ k = 45 ∨ k = 46 ∨ k = 47 ∨ k = 48 ∨ k = 49 ∨ k = 50 ∨ k = 51 ∨ k = 52 ∨ k = 53 ∨ k = 54 := by omega
    rcases hc with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact ⟨_,_,_,_,witness3⟩
    · exact ⟨_,_,_,_,witness4⟩
    · exact ⟨_,_,_,_,witness5⟩
    · exact ⟨_,_,_,_,witness6⟩
    · exact ⟨_,_,_,_,witness7⟩
    · exact ⟨_,_,_,_,witness8⟩
    · exact ⟨_,_,_,_,witness9⟩
    · exact ⟨_,_,_,_,witness10⟩
    · exact ⟨_,_,_,_,witness11⟩
    · exact ⟨_,_,_,_,witness12⟩
    · exact ⟨_,_,_,_,witness13⟩
    · exact ⟨_,_,_,_,witness14⟩
    · exact ⟨_,_,_,_,witness15⟩
    · exact ⟨_,_,_,_,witness16⟩
    · exact ⟨_,_,_,_,witness17⟩
    · exact ⟨_,_,_,_,witness18⟩
    · exact ⟨_,_,_,_,witness19⟩
    · exact ⟨_,_,_,_,witness20⟩
    · exact ⟨_,_,_,_,witness21⟩
    · exact ⟨_,_,_,_,witness22⟩
    · exact ⟨_,_,_,_,witness23⟩
    · exact ⟨_,_,_,_,witness24⟩
    · exact ⟨_,_,_,_,witness25⟩
    · exact ⟨_,_,_,_,witness26⟩
    · exact ⟨_,_,_,_,witness27⟩
    · exact ⟨_,_,_,_,witness28⟩
    · exact ⟨_,_,_,_,witness29⟩
    · exact ⟨_,_,_,_,witness30⟩
    · exact ⟨_,_,_,_,witness31⟩
    · exact ⟨_,_,_,_,witness32⟩
    · exact ⟨_,_,_,_,witness33⟩
    · exact ⟨_,_,_,_,witness34⟩
    · exact ⟨_,_,_,_,witness35⟩
    · exact ⟨_,_,_,_,witness36⟩
    · exact ⟨_,_,_,_,witness37⟩
    · exact ⟨_,_,_,_,witness38⟩
    · exact ⟨_,_,_,_,witness39⟩
    · exact ⟨_,_,_,_,witness40⟩
    · exact ⟨_,_,_,_,witness41⟩
    · exact ⟨_,_,_,_,witness42⟩
    · exact ⟨_,_,_,_,witness43⟩
    · exact ⟨_,_,_,_,witness44⟩
    · exact ⟨_,_,_,_,witness45⟩
    · exact ⟨_,_,_,_,witness46⟩
    · exact ⟨_,_,_,_,witness47⟩
    · exact ⟨_,_,_,_,witness48⟩
    · exact ⟨_,_,_,_,witness49⟩
    · exact ⟨_,_,_,_,witness50⟩
    · exact ⟨_,_,_,_,witness51⟩
    · exact ⟨_,_,_,_,witness52⟩
    · exact ⟨_,_,_,_,witness53⟩
    · exact ⟨_,_,_,_,witness54⟩
#print axioms exact_two8
end SpiderEight68
