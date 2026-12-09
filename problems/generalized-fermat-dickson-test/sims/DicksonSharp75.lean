import Std

set_option maxRecDepth 20000
set_option maxHeartbeats 0

/-! Finite and scalar checks for the sharp semiprime theorem.
    Classical Ljunggren and elliptic descent bridges are analytic. -/

def trialPrime (p : Nat) : Bool :=
  p > 1 && p <= 3364 && (List.range 59).all (fun d => d < 2 || p <= d || p % d != 0)

def squareResidue (x : Int) (m : Nat) : Bool :=
  (List.range m).any (fun z => ((z : Int)^2 - x) % (m : Int) == 0)

def noPrimitiveSquareParity (d e : Int) (m : Nat) : Bool :=
  [(0,1),(1,0),(1,1)].all (fun (x,y) => !(squareResidue (d*x+e*y) m))

def noPrimitiveZero13 (d e : Int) : Bool :=
  ([0,1,3,9] : List Int).all (fun x => ([0,1,3,9] : List Int).all (fun y =>
    (x==0 && y==0) || (d*x+e*y)%13 !=0))

theorem residue_coverage :
  (List.range 16).all (fun x => x^4%16==x%2)=true ∧
  (List.range 32).all (fun x => (2*x^4)%32==2*(x%2))=true ∧
  (List.range 13).all (fun x => ([0,1,3,9] : List Nat).contains (x^4%13))=true := by decide

theorem semiprime_witness :
  30^4+1 = 241*3361 ∧ trialPrime 241 = true ∧ trialPrime 3361 = true ∧
  (241-1)%16=0 ∧ (3361-1)%16=0 := by decide

theorem sharp_fraction :
  Nat.gcd (30^4) (241-1) = 240 ∧ Nat.gcd (30^4) (3361-1) = 240 ∧
  (240/4)*(240/4) = 3600 ∧ ((241-2)*(3361-2)-1)/4=200700 ∧
  3600*223=4*200700 := by decide

theorem excluded_70 : 70^4 = 2000*(6*2000+5) ∧ 6001=17*353 := by decide

theorem pell_known_pairs :
  (2:Nat)^2=3*1^4+1 ∧ 7^2=3*2^4+1 ∧
  8^2=63*1^4+1 ∧ 127^2=63*4^4+1 ∧ 15^2=14*2^4+1 := by decide

theorem pell_14_first :
  (List.range 4).all (fun y => y==0 || !(List.range 16).any (fun x => x*x==1+14*y*y)) = true ∧
  15^2=1+14*4^2 ∧ 2*15*4=120 ∧ 15^2+14*4^2=449 ∧
  10^2<120 ∧ 120<11^2 ∧ 2*449*120=107760 ∧ 328^2<107760 ∧ 107760<329^2 := by decide

theorem ljunggren_239_exponents :
  ((239:Nat)^4-1)%3=0 ∧ ((239:Nat)^4-1)%9 ≠ 0 ∧
  ((239:Nat)^4-1)%5=0 ∧ ((239:Nat)^4-1)%25 ≠ 0 ∧
  ((239:Nat)^4-1)%7=0 ∧ ((239:Nat)^4-1)%49 ≠ 0 ∧
  ((239:Nat)^4-1)%11 ≠ 0 := by decide

-- Direct inhomogeneous fourth-power obstructions, including zero residues.
theorem quartic_mod5 :
  (List.range 5).all (fun x => (List.range 5).all (fun y =>
    (49*(y:Int)^4-6*(x:Int)^4-1)%5 != 0 &&
    (49*(y:Int)^4-10*(x:Int)^4-1)%5 != 0 &&
    (49*(y:Int)^4-12*(x:Int)^4-1)%5 != 0)) = true := by decide

theorem descent_E :
  noPrimitiveZero13 1 3=true ∧ noPrimitiveZero13 3 1=true := by decide

theorem descent_Eprime :
  noPrimitiveSquareParity 2 (-1014) 16=true ∧
  noPrimitiveSquareParity 3 (-676) 16=true ∧
  noPrimitiveSquareParity 6 (-338) 32=true ∧
  noPrimitiveZero13 1 (-12)=true ∧
  noPrimitiveSquareParity 26 (-78) 16=true ∧
  noPrimitiveZero13 3 (-4)=true ∧
  noPrimitiveSquareParity 78 (-26) 32=true := by decide

def ellipticCount (c : Nat) (p : Nat) : Nat :=
  1 + ((List.range p).map (fun x =>
    ((List.range p).filter (fun y => y*y%p==(x*x*x+c*x)%p)).length)).sum

theorem torsion_507 : ellipticCount 507 5=2 ∧ ellipticCount 507 7=8 := by decide

theorem pattern_14_mod16 :
  (List.range 4).all (fun a => (List.range 4).all (fun b =>
    a==2 || b==2 || (3^a*5^b)%16!=15 || (a==1 && b==1) || (a==3 && b==3)))=true := by decide

theorem small_primes_and_bounds :
  trialPrime 17=true ∧ trialPrime 97=true ∧ trialPrime 113=true ∧
  (List.range 6).all (fun j => j==0 || j==5 || !(trialPrime (17+16*j)))=true ∧
  3584*44<158175 ∧ 512*44<23625 ∧ 32*44<1785 ∧ 4*44<223 := by decide

theorem scalar_large_product (g k s : Nat) (hg : 16 ≤ g) (hk : 16 ≤ k) (hs : s ≤ k+1) :
    223*g < 16*(g*k-s) := by
  have h1 : 16*s ≤ g*(k+1) := Nat.le_trans (Nat.mul_le_mul_left 16 hs) (Nat.mul_le_mul_right (k+1) hg)
  rw [Nat.mul_add, Nat.mul_one] at h1
  have h2 : 16*g ≤ g*k := by simpa [Nat.mul_comm] using Nat.mul_le_mul_left g hk
  omega

theorem scalar_nge3 (g k s : Nat) (hg : 256 ≤ g) (hk : 18 ≤ k) (hs : s ≤ k+1) :
    4589*g ≤ 256*(g*k-s) := by
  have h1 : 256*s ≤ g*(k+1) := Nat.le_trans (Nat.mul_le_mul_left 256 hs) (Nat.mul_le_mul_right (k+1) hg)
  rw [Nat.mul_add, Nat.mul_one] at h1
  have h2 : 18*g ≤ g*k := by simpa [Nat.mul_comm] using Nat.mul_le_mul_left g hk
  omega

#print axioms residue_coverage
#print axioms semiprime_witness
#print axioms sharp_fraction
#print axioms excluded_70
#print axioms pell_known_pairs
#print axioms pell_14_first
#print axioms ljunggren_239_exponents
#print axioms quartic_mod5
#print axioms descent_E
#print axioms descent_Eprime
#print axioms torsion_507
#print axioms pattern_14_mod16
#print axioms small_primes_and_bounds
#print axioms scalar_large_product
#print axioms scalar_nge3
