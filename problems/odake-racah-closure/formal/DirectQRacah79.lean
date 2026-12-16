import Std

namespace DirectQRacah79
set_option maxRecDepth 10000
set_option maxHeartbeats 0

def q : Rat := 1/2
def a : Rat := 16
def b : Rat := 1/1024
def c : Rat := 3/4
def d : Rat := 1/2
def h : Rat := a*b*c/d/q

def poch (u : Rat) (k : Nat) : Rat :=
  ((List.range k).map (fun i => 1-u*q^i)).foldl (·*·) 1

def sumR (f : Nat → Rat) (n : Nat) : Rat :=
  ((List.range n).map f).foldl (·+·) 0

def p (n x : Nat) : Rat := sumR (fun k =>
  poch (1/q^n) k * poch (h*q^n) k * poch (1/q^x) k *
  poch (d*q^x) k * q^k /
    (poch a k * poch b k * poch c k * poch q k)) (min n x + 1)

def coord (rho : Rat) (x : Int) : Rat := (1/q^x-1)*(1-rho*q^x)
def X (x : Int) : Rat := coord d x ^ 2 + (13/6)*coord d x
def E (n : Int) : Rat := coord h n

def r : Array (Array Rat) := #[
  #[46221/1024, -36299977/390912, 9808182783/415751200, 0, 0],
  #[-32217339/521216, 10910026407/66520192, -26156402383419/340084481600, 15135163659/1700422408, 0],
  #[4345425/260608, -13056849575/159883008, 1084864678695/13633357328, -1045433271715/40900071984, 3400425/1674037],
  #[0, 286051618125/27206758528, -3167687508570585/111398072792896, 304080110985/13678545284, -38654175/6698602],
  #[0, 0, 977061129667623/447890286779296, -3665548160267/658017071664, 250658625/67035154]]

def coeff (j n : Nat) : Rat := (r[j]!).getD n 0

def G (u : Rat) (n : Int) : Rat :=
  (([-2,-1,1,2] : List Int).map (fun k => u+E n-E (n+k))).foldl (·*·) 1

def I (z : Rat) : Rat := (315/137438953472)*(47336914944*z^3-1242828537856*z^2-32256873920*z-15745018575)

theorem physical : 0 < q ∧ q < 1 ∧ a = 1/q^4 ∧ 0 < a*b ∧ a*b < d ∧ d < 1 ∧ q*d < c ∧ c < 1 ∧ h < q^3 := by decide +kernel

theorem nonzero_denominator : ∀ k : Fin 5, poch a k.val * poch b k.val * poch c k.val * poch q k.val ≠ 0 := by decide +kernel

theorem direct_recurrence : ∀ n x : Fin 5,
    X (Int.ofNat x.val) * p n.val x.val =
      sumR (fun j => coeff j n.val * p j x.val) 5 := by decide +kernel

theorem closure_entries : ∀ j n : Fin 5,
    G (E (Int.ofNat j.val)-E (Int.ofNat n.val)) (Int.ofNat n.val) * coeff j.val n.val =
      (if j=n then -I (E (Int.ofNat n.val)) else 0) := by decide +kernel

theorem energy_distinct : ∀ i j : Fin 5, i ≠ j → E (Int.ofNat i.val) ≠ E (Int.ofNat j.val) := by decide +kernel

-- Lagrange leading-coefficient functional, independently computed from the five nodes.
def w : Array Rat := #[17179869184/5177076856875, -17179869184/2789755513125,
  34359738368/9700985823705, -137438953472/182762463175845, 1099511627776/22044600052418475]

def moment (k : Nat) : Rat := sumR (fun i => w[i]! * E (Int.ofNat i)^k) 5

theorem moments : ∀ k : Fin 5, moment k.val = if k.val=4 then 1 else 0 := by decide +kernel

theorem residual_weight : sumR (fun i => w[i]! * I (E (Int.ofNat i))) 5 = 0 := by decide +kernel

theorem cubic_leading : (315/137438953472 : Rat)*47336914944 ≠ 0 := by decide +kernel

#print axioms physical
#print axioms nonzero_denominator
#print axioms direct_recurrence
#print axioms closure_entries
#print axioms energy_distinct
#print axioms moments
#print axioms residual_weight
#print axioms cubic_leading
end DirectQRacah79
