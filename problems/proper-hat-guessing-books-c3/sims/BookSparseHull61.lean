import Std
set_option warningAsError true
set_option maxHeartbeats 0
set_option linter.unusedVariables false
namespace BookSparseHull61
theorem chord_majorant (a b x u v gx p q : Int)
    (hab : a < b) (hax : a ≤ x) (hxb : x ≤ b)
    (hchord : (b-a)*gx ≤ (b-x)*u+(x-a)*v)
    (ha : u ≤ p*a+q) (hb : v ≤ p*b+q) : gx ≤ p*x+q := by
  have h1 := Int.mul_le_mul_of_nonneg_left ha (by omega : 0 ≤ b-x)
  have h2 := Int.mul_le_mul_of_nonneg_left hb (by omega : 0 ≤ x-a)
  have h3 : (b-a)*gx ≤ (b-a)*(p*x+q) := by grind
  by_cases hn : gx ≤ p*x+q
  · exact hn
  · have h4 := Int.mul_lt_mul_of_pos_left (show p*x+q < gx by omega) (show 0 < b-a by omega)
    omega
theorem chord_pop (a b c u v w : Int) (hab : a < b) (hbc : b < c)
    (hs : (v-u)*(c-b) ≤ (w-v)*(b-a)) :
    (c-a)*v ≤ (c-b)*u+(b-a)*w := by grind
theorem closed_block_chord (v r h gv gr gh : Int) (hh : 0 < h)
    (hr : 0 ≤ r) (hrh : r ≤ h) (hdensity : h*gr ≤ r*gh) :
    h*(gv+gr) ≤ (h-r)*gv+r*(gv+gh) := by grind
theorem gap_budget (sumLine fA fM sumG slack gap other den budget : Int)
    (hden : 0 < den) (hslack : 0 ≤ slack) (hother : 0 ≤ other) (hgap : 0 ≤ gap)
    (hf : fA ≤ fM) (hg : sumG=fM+1+slack)
    (hs : sumLine-den*sumG=gap+other)
    (hu : sumLine-den*(fA+1)≤budget) : gap≤budget ∧ den*slack≤budget := by
  have h0 := Int.mul_le_mul_of_nonneg_left hf (show 0 ≤ den by omega)
  have h1 := Int.mul_nonneg (show 0 ≤ den by omega) hslack
  have h2 : den*(fM+1+slack)=den*(fM+1)+den*slack := by grind
  have h3 : den*(fA+1)≤den*(fM+1) := by grind
  rw [hg, h2] at hs
  omega
theorem section_cut (p pRest pFace fRest fFace fN S : Nat)
    (hp : pRest+pFace≤p) (hr : fRest≤pRest) (hf : fFace≤pFace)
    (hcut : fN+S<fRest+fFace) : fN+S<p := by omega
theorem hole_cap (k m sumSections holes small : Nat)
    (h : k*m≤sumSections+holes) (hs : sumSections≤small) :
    k*m≤small+holes := by omega
theorem two_axis_cut (k cut cap L total : Nat)
    (hcap : k*(cut-1)+cap<L) (htotal : total≤k*(cut-1)+cap) (hL : L≤total) : False := by omega
theorem thresholds6 :
    7776-216 < (7776-7776/(2*6*6)) ∧
    6*(3414/(2*6)-1)+(3414+3414/8+3414/5)/6 < 3414 ∧
    5*(7776+7776/(2*6*6))+2*(3414+3414/8)<50070 ∧
    50070+36-12<7*(7776-7776/(2*6*6)) := by decide
theorem thresholds7 :
    117649-2401 < (117649-117649/(2*7*7)) ∧
    7*(50070/(2*7)-1)+(50070+50070/8+50070/5)/7 < 50070 ∧
    6*(117649+117649/(2*7*7))+2*(50070+50070/8)<873613 ∧
    873613+49-14<8*(117649-117649/(2*7*7)) := by decide
theorem thresholds8 :
    2097152-32768 < (2097152-2097152/(2*8*8)) ∧
    8*(873613/(2*8)-1)+(873613+873613/8+873613/5)/8 < 873613 ∧
    7*(2097152+2097152/(2*8*8))+2*(873613+873613/8)<17650829 ∧
    17650829+64-16<9*(2097152-2097152/(2*8*8)) := by decide
#print axioms chord_majorant
#print axioms chord_pop
#print axioms closed_block_chord
#print axioms gap_budget
#print axioms section_cut
#print axioms hole_cap
#print axioms two_axis_cut
#print axioms thresholds6
#print axioms thresholds7
#print axioms thresholds8
end BookSparseHull61
