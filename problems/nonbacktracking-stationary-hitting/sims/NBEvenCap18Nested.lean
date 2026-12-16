import Std

/-! Agent 3: exact rational certificates for the nested cut-reserve bound.
The electrical network, tree quotient, and chain discharging arguments are analytic. -/
namespace NBEvenCap18Nested

def ell : Rat := 17/16
def A (k : Rat) : Rat :=
  let a := 19-k
  a*(a-1)/(18*k*19*(1+18*ell)) + a/((a+1)*(1+(k-1)*ell)) +
    k*(k-2)/(18*(a+1)*20*(1+19*ell))
def c : Rat := (2/3-1/18+A 16)/20
def M (r : Nat) : Rat := if r=0 then 0 else max (A (2*(r:Rat))-19*c) ((r:Rat)*(A 2-19*c))
def h (b : Nat) : Rat := 1/18+c-M (9-b/2)
def w0 : Rat := 2/19
def B : Rat := 34
def rootMax : Rat := 36851711037161/32058185939325
def C (b : Nat) : Rat := 1+w0+2/B-w0*(b:Rat)/2

def E (K : Nat) : Rat := match K with
  | 4 => 1666/10165
  | 6 => 34/399
  | 8 => 850/17917
  | 10 => 68/2603
  | 12 => 34/2565
  | 14 => 34/6175
  | 16 => 34/25669
  | _ => 0

def W (K : Nat) : Rat := 2/(K:Rat)-2/((K:Rat)+2)
def de (K : Nat) : Rat := E K-E (K+2)
def a (K : Nat) : Rat := W K-de K
def b (K : Nat) : Rat := 7*de K
def v : Rat := a 16-b 16
def rho16 : Rat := (a 16+3*v)/22

def cutDen (z x y : Nat) : Rat :=
  let a' : Rat := 17-(x:Rat)
  let b' : Rat := y
  let h' : Rat := 16+(z:Rat)-2*(x:Rat)
  323*h'-18*(a'^2+b'^2)-2*a'*b'
def cutNum (z x y : Nat) : Rat :=
  let a' : Rat := 17-(x:Rat)
  let b' : Rat := y
  let h' : Rat := 16+(z:Rat)-2*(x:Rat)
  34*h'-(a'+b')^2

def lowKs : List Nat := [4,6,8,10,12,14,16]
def highKs : List Nat := [18,20,22,24,26,28,30,32]
def degrees : List Nat := [4,6,8,10,12,14,16,18]

def cutcheck (z : Nat) : Bool := (List.range z).all fun x =>
  (List.range (z-x)).all fun y => decide (0 < cutDen z x y ∧
    (w0+E z)*cutDen z x y ≤ cutNum z x y)

theorem electrical_floor : lowKs.all cutcheck = true := by decide +kernel

theorem low_charges : ([4,6,8,10,12,14] : List Nat).all
    (fun K => decide (0 ≤ a K ∧ a K ≤ b K ∧ 0 ≤ de K)) = true := by decide +kernel

theorem middle_charges : 0 ≤ de 16 ∧ 0 ≤ v-rho16 ∧ b 16 ≤ 18*rho16 ∧
  max (v-18*rho16) (a 16-19*rho16)+v-rho16 ≤ 0 ∧ v-rho16 ≤ 8*rho16 := by decide +kernel

def S (K : Nat) : Nat := ((List.range 10).filter (fun t => decide (t*(19-t)≤2*K))).foldl max 0
def P (K : Nat) : Nat := 19-S K
def rr (K : Nat) : Rat := 2*((S K:Rat)+1)/(19+2*(S K:Rat))
def f (t : Nat) : Rat := (t:Rat)*(19-(t:Rat))
def maxRat (l : List Rat) : Rat := l.foldl max 0

def al (K : Nat) : Rat := maxRat (((List.range 18).filter (fun t => t≥2)).map
  (fun (t : Nat) => (18-(t:Rat))/(f t-(K:Rat))))
def be (K : Nat) : Rat := maxRat (((List.range (P K)).filter (fun t => t>S K)).map
  (fun (t : Nat) => ((P K:Rat)-(t:Rat))/(f t-2*(K:Rat))))
def ga (K : Nat) : Rat := maxRat (((List.range (2*S K+1)).filter (fun t => t>S K)).map
  (fun (t : Nat) => (t:Rat)/(f t-2*(K:Rat))))

theorem high_profiles : highKs.all (fun K => decide (1 ≤ S K ∧ 2*(P K:Rat) ≥ 19 ∧
    0 < rr K ∧ rr K < 1 ∧ 0 ≤ al K ∧ 0 ≤ be K ∧ 0 ≤ ga K) &&
    ((List.range 18).filter (fun t => t≥2)).all (fun t => decide (0 < f t-(K:Rat))) &&
    ((List.range (P K)).filter (fun t => t>S K)).all (fun t => decide (0 < f t-2*(K:Rat))) &&
    ((List.range (2*S K+1)).filter (fun t => t>S K)).all (fun t => decide (0 < f t-2*(K:Rat)))) = true := by decide +kernel

theorem middle_profiles : ((List.range 19).filter (fun t => t≥2)).all
  (fun t => decide (0 < f t-16 ∧ 19-(t:Rat) ≤ (17/18)*(f t-16))) = true := by decide +kernel

theorem middle_middle : ((List.range 18).filter (fun t => t≥2)).all
  (fun t => decide (0 < f t-32 ∧ 18-(t:Rat) ≤ 8*(f t-32))) = true := by decide +kernel

def rho (K : Nat) : Rat := if K≤14 then a K/19 else if K=16 then rho16 else W K*rr K

def charge (K j : Nat) : Rat :=
  if K≤14 then a K*(j:Rat)/14 else if K=16 then (8*rho16+de 16/2)*(j:Rat) else
  let r := rr K
  W K*max (min (r*al K*(j:Rat)) (r*16))
    (max (min (r*be K*(j:Rat)) (r*((P K:Rat)-(S K:Rat)-1)))
      (min ((1-r)*ga K*(j:Rat)) ((1-r)*2*(S K:Rat))))

def totalRho : Rat := ((lowKs++highKs).map rho).foldl (·+·) 0
def totalCharge (j : Nat) : Rat := ((lowKs++highKs).map (fun K => charge K j)).foldl (·+·) 0

def mu (b : Nat) : Rat := (b:Rat)*((b:Rat)+16)/(18*(b:Rat)-1)
def leaf (b : Nat) : Rat := (2/(b:Rat)-2/B)*(((b:Rat)-mu b)/((b:Rat)-1))^(b-1)
def gap (b : Nat) : Rat := 3*h b-C b-leaf b-totalRho-totalCharge (18-b)

theorem rho_value : totalRho = 26490707429981/956857332123000 := by decide +kernel

theorem uniform_gap : degrees.all (fun b => decide (1/1250 ≤ gap b)) = true := by decide +kernel

theorem root_tail : 3*rootMax ≤ 1+w0+2/B+3000/1250 := by decide +kernel

theorem root_bound : ([1,2,3,4,5,6,7,8] : List Nat).all
  (fun r => decide (h (2*r)-M r ≤ rootMax)) = true := by decide +kernel

theorem cycle_density : h 2 = 2/3 := by decide +kernel

#print axioms electrical_floor
#print axioms low_charges
#print axioms middle_charges
#print axioms high_profiles
#print axioms middle_profiles
#print axioms middle_middle
#print axioms rho_value
#print axioms uniform_gap
#print axioms root_tail
#print axioms root_bound
#print axioms cycle_density
end NBEvenCap18Nested
