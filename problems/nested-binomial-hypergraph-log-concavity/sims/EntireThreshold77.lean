import Std

/-! Exact rational arithmetic for the effective rising-entire threshold theorem.
    Analytic implications (Binet, contour deformation, Gaussian moments,
    Rouché, and critical-value formula) are proved in the accompanying note. -/
namespace EntireThreshold77

abbrev c : Rat := 499/500
abbrev eta : Rat := 8/5
abbrev a : Rat := 31/100
abbrev b : Rat := 72/100
abbrev e : Rat := 39/100
abbrev f : Rat := 7/100
abbrev m1 : Rat := 129/100
abbrev m2 : Rat := 165/100
abbrev m3 : Rat := 348/100
abbrev m4 : Rat := 731/100
abbrev w1 : Rat := 8/5
abbrev w0 : Rat := 13/10
abbrev rel : Rat := (13/5)*(1003/1000)

-- Local saddle error coefficients and Gaussian moment majorants.
theorem centralRadius : 5*eta/64 <= (1/8 : Rat) := by decide +kernel
theorem cubicBound : eta/(6*(7/8 : Rat)) < a := by decide +kernel
theorem powerBound : (5/2 : Rat)/(4*(7/8 : Rat)) < b := by decide +kernel
theorem stirlingDriftBound : (5/2 : Rat)*eta/(12*(7/8 : Rat)) < e := by decide +kernel
theorem stirlingRemBound : 1/(360*((2/5 : Rat)*c*(7/8 : Rat))^3) < f := by decide +kernel
theorem normalMoments :
  ((802/1000 : Rat)^2 + (1003/1000 : Rat) < m2) ∧
  (m2 < m1^2) ∧
  ((802/1000 : Rat)^4+6*(802/1000 : Rat)^2*(1003/1000 : Rat)+3*(1003/1000 : Rat)^2 < m4) ∧
  (m2*m4 < m3^2) := by decide +kernel

abbrev errorMean : Rat := (a*m3+b*m2+e*m1)/64+f/64^2
abbrev errorWeighted : Rat :=
  (a*(w1*m4+w0*m3)+b*(w1*m3+w0*m2)+e*(w1*m2+w0*m1))/64+
    f/64^2*(w1*m1+w0)

theorem centralError : (28/25 : Rat)*(rel*errorMean+3/1000) < 13/100 := by decide +kernel
theorem centralDerivativeError :
  (28/25 : Rat)*(rel*errorWeighted+(3/1000)*(w1*m1+w0)) < 572/1000 := by decide +kernel

theorem middleExponents :
  c/2-(112/100 : Rat)/5 > 27/100 ∧ c/3 > 27/100 ∧
  c/2-(8/10 : Rat)/5 > 27/100 := by decide +kernel

theorem tailErrors :
  (6*(41/100 : Rat)*(12/10000)/(2*(27/100 : Rat)*5) < 11/10000) ∧
  (6*(41/100 : Rat)*(12/10000)*(w1/(2*(27/100 : Rat))+w0/(2*(27/100 : Rat)*5)) < 102/10000) := by decide +kernel

theorem fullError : (13/100 : Rat)+(11/10000)+3/1000000 < 14/100 := by decide +kernel
theorem fullWeightedError : (572/1000 : Rat)+(102/10000)+(28/25)/50+3/1000000 < 62/100 := by decide +kernel
theorem derivativeError : (62/100 : Rat)+(22/7)*(14/100)+1/1000000 < 11/10 := by decide +kernel
theorem stationaryGap : (65/100 : Rat)^2+(75/100 : Rat)^2 < 1 ∧ 3*(75/100 : Rat)-11/10 > 1 := by decide +kernel

theorem circleDominance :
  2*(5/16 : Rat)/(1-5/16)+(5/16 : Rat)/(8*(1-5/16)^2) = 120/121 := by decide +kernel

theorem smallCircleDominance :
  2*(1/50 : Rat)/(1-1/50)+(1/50 : Rat)/(1-1/50)^2 < 1 := by decide +kernel

theorem derivativeBracket :
  3/(1-3*(1/200 : Rat))+2/(1-1/200)+1/(1-1/200)^2 < 7 := by decide +kernel

theorem valueBracket : 3/(1-3*(1/200 : Rat))+1/(1-1/200) < 5 := by decide +kernel

theorem monotoneRatio : (7/5 : Rat)*(1/2)*(5/4) = 7/8 := by decide +kernel

theorem beforeThreshold : (4/3 : Rat)^64/(9*64^2) > 5/4 := by decide +kernel

theorem afterThreshold : (7/5 : Rat)*(11/12)^64 < 1 := by decide +kernel

end EntireThreshold77
