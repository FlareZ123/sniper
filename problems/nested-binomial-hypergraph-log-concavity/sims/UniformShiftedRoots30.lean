import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000

-- All declarations below concern exact rational arithmetic only. Analytic
-- inequalities are deduced from these enclosures in the manuscript.
def factorialR (n : Nat) : Rat :=
  (List.range n).foldl (fun a k => a * ((k + 1 : Nat) : Rat)) 1

def expLo (x : Rat) (n : Nat := 32) : Rat :=
  (List.range (n + 1)).foldl (fun a k => a + x^k / factorialR k) 0

def expHi (x : Rat) (n : Nat := 32) : Rat :=
  expLo x n + x^(n+1) / factorialR (n+1) / (1 - x / ((n+2 : Nat) : Rat))

-- The analytic enclosure expLo(x,n) <= exp(x) <= expHi(x,n) holds
-- for x>=0 and x<n+2, by the Taylor series and geometric tail.
theorem table_log_lower :
    expHi 3 < 121/6 ∧
    expHi (23/10) < 127/12 ∧
    expHi (7/4) < 139/24 ∧
    expHi (135/100) < 155/40 ∧
    expHi 1 < 179/64 ∧
    expHi (76/100) < 215/100 ∧
    expHi (69/100) < 2 ∧
    expHi (92/10) < 10000 := by decide +kernel

theorem table_log_upper :
    expLo (18/10) > 6 ∧ expLo (21/10) > 8 ∧
    expLo (25/10) > 12 ∧ expLo (32/10) > 24 ∧
    expLo (37/10) > 40 ∧ expLo (42/10) > 64 ∧
    expLo (47/10) > 100 ∧ expLo (151/100) > 9/2 ∧
    expLo (691/100) > 1000 ∧ expLo (162/100) > 5 ∧
    expLo (462/100) > 101 ∧ expLo (22/10) > 9 ∧
    expLo (475/100) > 115 ∧ expLo (12/100) > 1126/1000 := by decide +kernel

theorem table_delta_and_factors :
    (6/115 : Rat) < 53/1000 ∧ 12/115 < (105/1000 : Rat) ∧
    24/115 < (209/1000 : Rat) ∧
    expLo (3/10) > 155/115 ∧ expLo (45/100) > 179/115 ∧
    expLo (72/100) > 100/49 ∧ expLo (12/100) > 100/89 ∧
    expLo (18/1000) > 1000/983 ∧
    expLo (1107/1000) > 3000/993 ∧
    expLo (14/100) > 100000/87384 ∧
    expHi (39/100) < 149/100 := by decide +kernel

def entropyRows : List (Rat × Rat × Rat × Rat) :=
  [(6, 3, 53/1000, 18/10),
   (8, 23/10, 105/1000, 21/10),
   (12, 7/4, 209/1000, 25/10),
   (24, 135/100, 3/10, 32/10),
   (40, 1, 45/100, 37/10)]

def rowOK (row : Rat × Rat × Rat × Rat) : Bool :=
  let (t,L,delta,logt) := row
  decide (
    (98/100*t-201/100)*L > 3/2*logt+delta*t+8 ∧
    98/100*L > delta+3/(2*t) ∧
    (t-2)*L > 3/2*logt+(delta-28/100)*t+942/100 ∧
    L > delta-28/100+3/(2*t) ∧
    (t-4)*L > 5/2*logt+(delta-88/100)*t+564/100 ∧
    L > delta-88/100+5/(2*t))

theorem entropy_table_endpoints : entropyRows.all rowOK = true := by decide +kernel

theorem large_t_entropy_bounds :
    (27/100*64-201/100 : Rat)*(76/100) > 101/100*(42/10)+701/100 ∧
    (27/100*76/100 : Rat) > 101/(100*64) ∧
    (24/100*100-201/100 : Rat)*(2/3) > 101/100*(47/10)+701/100 ∧
    (24/100*2/3 : Rat) > 101/(100*100) ∧
    (24/100*100-1 : Rat)*(2/3) > 47/10+4 ∧
    (24/100*2/3 : Rat) > 1/100 ∧
    (49/100*64-2 : Rat)*(2/3) > 42/10+842/100 ∧
    (49/100*2/3 : Rat) > 1/64 ∧
    (89/100*64-4 : Rat)*(2/3) > 2*(42/10)+464/100 ∧
    (89/100*2/3 : Rat) > 2/64 ∧
    (72/100*76/100 : Rat) > 23/43 ∧
    (3/4*69/100 : Rat) > 1/2 ∧
    (1/2*92/10+3/2 : Rat) > 47/10+12/100 := by decide +kernel

theorem small_r_entropy_bounds :
    (18/100*115 : Rat) > 101/100*(475/100)+22/10+55/10 ∧
    (18/100*115 : Rat) > 475/100+4 ∧
    (38/100*115 : Rat) > 475/100+22/10+691/100 ∧
    (38/100*115 : Rat) > 2*(475/100)+2*(22/10)+162/100 ∧
    (18/100 : Rat) > 101/(100*115) ∧
    (38/100 : Rat) > 2/115 := by decide +kernel

theorem lower_range_entropy_bounds :
    (12/100*92/10 : Rat) > 1025/1000 ∧
    (13/100*92/10 : Rat) > 1107/1000 ∧
    (2/100*92/10 : Rat) > 14/100 ∧
    (38/100*6-101/100 : Rat)*(92/10) > 18/1000+55/10 ∧
    (38/100*6-1 : Rat)*(92/10) > 18/10+4 ∧
    (38/100*92/10 : Rat) > 1/6 ∧
    (37/100*6-1 : Rat)*(92/10) > 691/100 ∧
    (48/100*6-2 : Rat)*(92/10) > 162/100 := by decide +kernel

theorem seam_and_upper_saddle_constants :
    (60000 : Nat) > 4*119*125 ∧ 60000 > 4*101*107 ∧
    (4*(119/120)^2 : Rat) > 393/100 ∧
    (44/7/50 : Rat) < 126/1000 ∧
    ((44/7)^2/(50*(1-126/1000)) : Rat) < 91/100 ∧
    ((314/100-91/100)/4 : Rat) > 55/100 ∧
    ((22/7+91/100)/(50-91/100) : Rat) < 83/1000 ∧
    ((1-91/5000)*118 : Rat) > 115 ∧
    (1/(1-91/5000)+1/115 : Rat) < 1028/1000 ∧
    (4*(1028/1000)^2 : Rat) < 9/2 ∧
    (4*(1028/1000)*(1+1028/1000) : Rat) < 9 ∧
    (4*(1+3/115)^2 : Rat) < 9/2 ∧
    (4*(1+3/115)*(2+3/115) : Rat) < 9 := by decide +kernel

theorem lower_saddle_constants :
    ((9995/10000)^2*10010 : Rat) < 10000 ∧
    (1/(4*(1-101/1000000)^2*(1-1/(2*(9995/100)*(1-101/1000000)))) : Rat) < 26/100 ∧
    ((7/12)/(9995/100)+1/(9995/100)^2 : Rat) < 6/1000 ∧
    (994/1000*9995/10000 : Rat) > 993/1000 ∧
    ((7/12)/100+10010/10000^2 : Rat) < 7/1000 ∧
    (314/100/(1+1/1000)-1001/100000 : Rat) > 3 ∧
    (1/(994/1000)^2 : Rat) < 1013/1000 ∧
    (22/7+1001/100000+1/100 : Rat) < 317/100 ∧
    (2*(314/100)/(1013/1000) : Rat) > 317/100 := by decide +kernel

theorem gaussian_constants :
    (1-(166/1000)^2/2 : Rat) > 986/1000 ∧
    (986/1000/(1+(95/94)/2)^2 : Rat) > 43/100 ∧
    ((95/94)/(3*(1-(95/94)/10)) : Rat) < 4/10 ∧
    (4/10/(122*(24/10)*(45/100)^2) : Rat) < 7/1000 ∧
    ((83/1000)^2 : Rat) < (9/100)^2*(98/100)^3 ∧
    ((1-126/1000)^2/4 : Rat) > (4/10)^2 ∧
    (1/(1+1/95)^2 : Rat) > 97/100 ∧
    ((95/94)^2 : Rat) < 103/100 ∧
    ((1-(83/1000)^2/2)*1/2 : Rat) > 49/100 ∧
    ((1-(83/1000)^2/2)*9/10 : Rat) > 89/100 ∧
    expHi (6535/10000) < 188/97 ∧
    (215/1000-1/(3000*(1/10)^2) : Rat) > 18/100 := by decide +kernel

theorem kernel_and_error_constants :
    expLo (31/10) > 20 ∧ expLo (165/100) > 5 ∧
    expLo (6/10) > 3/2 ∧ expHi (1/10) < 1106/1000 ∧
    (106/1000+1/19*(1106/1000) : Rat) < 17/100 ∧
    (97/1000+1/1000+17/100*(1097/1000)+6/1000 : Rat) < 1/3 ∧
    (4/100*15000 : Rat) > 500 ∧
    (18/100*(1/10)^2*15000 : Rat) >= 27 := by decide +kernel

theorem seam_phase_constants :
    (44/7/(393/100) : Rat) < 16/10 ∧
    ((16/10)^2/(120*(1-(16/10)/120)) : Rat) < 22/1000 ∧
    (4*(16/10)^3/(3*120*(1-(16/10)/120)) : Rat) < 47/1000 ∧
    ((16/10)/(119-16/10) : Rat) < 14/1000 ∧
    (47/1000+14/1000+2*(22/1000)^2 : Rat) < 1/10 ∧
    (1/4+1/(2*240) : Rat) < 253/1000 ∧
    (1/(253/1000) : Rat) > 39/10 ∧
    (39/10/(1+(39/10)/10000) : Rat) > 38/10 := by decide +kernel

#print axioms table_log_lower
#print axioms table_log_upper
#print axioms table_delta_and_factors
#print axioms entropy_table_endpoints
#print axioms large_t_entropy_bounds
#print axioms small_r_entropy_bounds
#print axioms lower_range_entropy_bounds
#print axioms seam_and_upper_saddle_constants
#print axioms lower_saddle_constants
#print axioms gaussian_constants
#print axioms kernel_and_error_constants
#print axioms seam_phase_constants
