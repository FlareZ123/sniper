import Std.Tactic

/-
For each placement F in the red 8-cycle, the red core is R\\F. Each blue
track can replace the red-core subpath between its endpoints in P, so its
weight is at most that subpath weight. Summing the eight path inequalities
produces the coefficient rows below. This file formalizes the arithmetic
summation; the graph-theoretic replacement argument is stated in the linked
research note.
-/
namespace FinalOrbitBlueReplacement

theorem F01 (c w01 w12 w23 w34 w45 w56 w67 w07 w16 w75 w53 w42 w20 : Nat)
    (hc : c = w01+w16+w67+w75+w53+w34+w42+w20)
    (h01 : w01 <= w12+w23+w34+w45+w56+w67+w07)
    (h16 : w16 <= w12+w23+w34+w45+w56)
    (h75 : w75 <= w67+w56) (h53 : w53 <= w45+w34)
    (h42 : w42 <= w34+w23)
    (h20 : w20 <= w23+w34+w45+w56+w67+w07) :
    c <= 2*w12+4*w23+6*w34+4*w45+4*w56+4*w67+2*w07 := by omega

theorem F12 (c w01 w12 w23 w34 w45 w56 w67 w07 w16 w75 w53 w42 w20 : Nat)
    (hc : c = w01+w16+w67+w75+w53+w34+w42+w20)
    (h16 : w16 <= w01+w07+w67) (h75 : w75 <= w67+w56)
    (h53 : w53 <= w45+w34) (h42 : w42 <= w34+w23)
    (h20 : w20 <= w23+w34+w45+w56+w67+w07) :
    c <= 2*w01+2*w23+4*w34+2*w45+2*w56+4*w67+2*w07 := by omega

theorem F23 (c w01 w12 w23 w34 w45 w56 w67 w07 w16 w75 w53 w42 w20 : Nat)
    (hc : c = w01+w16+w67+w75+w53+w34+w42+w20)
    (h16 : w16 <= w01+w07+w67) (h75 : w75 <= w67+w56)
    (h53 : w53 <= w45+w34)
    (h42 : w42 <= w45+w56+w67+w07+w01+w12)
    (h20 : w20 <= w12+w01) :
    c <= 4*w01+2*w12+2*w34+2*w45+2*w56+4*w67+2*w07 := by omega

theorem F34 (c w01 w12 w23 w34 w45 w56 w67 w07 w16 w75 w53 w42 w20 : Nat)
    (hc : c = w01+w16+w67+w75+w53+w34+w42+w20)
    (h16 : w16 <= w01+w07+w67) (h75 : w75 <= w67+w56)
    (h53 : w53 <= w56+w67+w07+w01+w12+w23)
    (h34 : w34 <= w23+w12+w01+w07+w67+w56+w45)
    (h42 : w42 <= w45+w56+w67+w07+w01+w12)
    (h20 : w20 <= w12+w01) :
    c <= 6*w01+4*w12+2*w23+2*w45+4*w56+6*w67+4*w07 := by omega

theorem F45 (c w01 w12 w23 w34 w45 w56 w67 w07 w16 w75 w53 w42 w20 : Nat)
    (hc : c = w01+w16+w67+w75+w53+w34+w42+w20)
    (h16 : w16 <= w01+w07+w67) (h75 : w75 <= w67+w56)
    (h53 : w53 <= w56+w67+w07+w01+w12+w23)
    (h42 : w42 <= w34+w23) (h20 : w20 <= w12+w01) :
    c <= 4*w01+2*w12+2*w23+2*w34+2*w56+4*w67+2*w07 := by omega

theorem F56 (c w01 w12 w23 w34 w45 w56 w67 w07 w16 w75 w53 w42 w20 : Nat)
    (hc : c = w01+w16+w67+w75+w53+w34+w42+w20)
    (h16 : w16 <= w01+w07+w67)
    (h75 : w75 <= w07+w01+w12+w23+w34+w45)
    (h53 : w53 <= w45+w34) (h42 : w42 <= w34+w23)
    (h20 : w20 <= w12+w01) :
    c <= 4*w01+2*w12+2*w23+4*w34+2*w45+2*w67+2*w07 := by omega

theorem F67 (c w01 w12 w23 w34 w45 w56 w67 w07 w16 w75 w53 w42 w20 : Nat)
    (hc : c = w01+w16+w67+w75+w53+w34+w42+w20)
    (h16 : w16 <= w12+w23+w34+w45+w56)
    (h67 : w67 <= w56+w45+w34+w23+w12+w01+w07)
    (h75 : w75 <= w07+w01+w12+w23+w34+w45)
    (h53 : w53 <= w45+w34) (h42 : w42 <= w34+w23)
    (h20 : w20 <= w12+w01) :
    c <= 4*w01+4*w12+4*w23+6*w34+4*w45+2*w56+2*w07 := by omega

theorem F07 (c w01 w12 w23 w34 w45 w56 w67 w07 w16 w75 w53 w42 w20 : Nat)
    (hc : c = w01+w16+w67+w75+w53+w34+w42+w20)
    (h16 : w16 <= w12+w23+w34+w45+w56)
    (h75 : w75 <= w67+w56) (h53 : w53 <= w45+w34)
    (h42 : w42 <= w34+w23) (h20 : w20 <= w12+w01) :
    c <= 2*w01+2*w12+2*w23+4*w34+2*w45+2*w56+2*w67 := by omega

end FinalOrbitBlueReplacement
