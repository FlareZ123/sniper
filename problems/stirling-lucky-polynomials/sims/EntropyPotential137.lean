import Std

namespace EntropyPotential137
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def rs : List Nat := [56208,55404,53031,49399,44981,40266,35642,31355,27520,24166,
     21269,18782,16652,14827,13258,11905,10733,9714,8823,8040,
     7350,6738,6193,5706,5268,4874,4518,4194,3899,3629,3381,
     3153,2943,2748,2568,2399,2243,2096,1959,1830,1709,1595,
     1488,1387,1291,1201,1116,1035]
def logs : List Nat := [4030,4015,3971,3900,3807,3696,3574,3446,3315,3185,3058,2933,2813,2697,2585,2477,2374,2274,2178,2085,1995,1908,1824,1742,1662,1584,1509,1434,1361,1289,1219,1149,1080,1011,944,876,808,741,673,605,536,467,398,328,256,184,110,35]
def fac (n : Nat) : Nat := (List.range n).foldl (fun a i => a*(i+1)) 1
def elo (x : Rat) : Rat := ((List.range 25).map (fun i => x^i / (fac i : Rat))).sum
def ehi (x : Rat) : Rat := elo x + x^25 / (fac 25 : Rat) / (1-x/26)
def ep (i : Nat) : Rat := (i : Rat)^2/19200
def dx (i : Nat) : Rat := ep (i+1)-ep i
def r (i : Nat) : Rat := (rs[i]! : Rat)/1000
def lam : Rat := 56/5
def cap : Rat := 26/125
def A (i : Nat) : Rat := ((List.range (i+1)).map (fun j => dx j*r j)).sum
def B (i : Nat) : Rat := 1-ep 48+(((List.range 48).drop i).map (fun j => dx j*(r j)^2)).sum
def cell (i : Nat) : Bool := decide (A i / 100 + B i / r i / elo (lam*ep i/(1-ep i)) < cap)

-- The real exponential comparison and conditional expectation proof are in the manuscript.
-- These theorems check only the rational arithmetic certificates.
theorem cell_last : (A 47 + 1-ep 48)/100 + (1-ep 48)/elo (lam*ep 48/(1-ep 48)) < cap := by decide +kernel

theorem all_cells : (List.range 48).all cell = true := by decide +kernel

theorem logs_upper : (List.range 48).all (fun i => decide (r i ≤ elo ((logs[i]! : Rat)/1000))) = true := by decide +kernel

theorem drift_bound : ((List.range 48).map (fun i => dx i*(logs[i]! : Rat)/1000)).sum < (142:Rat)/1000 := by decide +kernel

theorem log_bounds : ehi (157/100) < 1/cap ∧ 2 < elo (694/1000) ∧ 100 < elo (461/100) ∧ ehi (465/100) < 105 := by decide +kernel

def blockMass : Rat := ((List.range 20).map (fun i => (40-2*(i+1)+1 : Nat) * ((1:Rat)/(i+1) - 1/160))).sum

theorem block_mass : 105 < blockMass := by decide +kernel

theorem strict_256 : (157:Rat)/100-694/1000-(2+1/256)*(142/1000)-8*(694/1000)/512-(465/100)/256-2*lam/40 > 0 := by decide +kernel

theorem ratio_512 : ((157:Rat)/100-694/1000-(2+1/512)*(142/1000)-9*(694/1000)/1024-(465/100)/512)/lam > 514/10000 := by decide +kernel

theorem factor_two : (514:Rat)/10000*59 > 3 := by decide +kernel

#print axioms cell_last
#print axioms all_cells
#print axioms logs_upper
#print axioms drift_bound
#print axioms log_bounds
#print axioms block_mass
#print axioms strict_256
#print axioms ratio_512
#print axioms factor_two
end EntropyPotential137
