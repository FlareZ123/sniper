import Std

namespace JacobiFinite120

abbrev Term := Nat × Int
abbrev Poly := List Term
abbrev PM := Std.TreeMap Nat Int

def X : Nat := 256^3
def Y : Nat := 256^2
def A : Nat := 256
def B : Nat := 1
def enc (i j k l : Nat) : Nat := i*X+j*Y+k*A+l
def ex (e : Nat) : Nat := e / X
def ey (e : Nat) : Nat := (e / Y) % 256
def ea (e : Nat) : Nat := (e / A) % 256
def eb (e : Nat) : Nat := e % 256

def addTerm (p : PM) (e : Nat) (v : Int) : PM :=
  let w := p.getD e 0 + v
  if w == 0 then p.erase e else p.insert e w

def norm (p : Poly) : Poly :=
  (p.foldl (fun q (e,v) => addTerm q e v) ({} : PM)).toList

def mul (p q : Poly) : Poly := norm <| p.flatMap fun (e,v) => q.map fun (f,w) => (e+f,v*w)

def r1 : Poly := [(0,1)]
def r2 : Poly := [(0,2),(X+A,1),(Y+B,1)]

-- Ordered-pair formula for twice the exact differential recurrence numerator.
def num2 (m : Nat) (p : Poly) : Poly :=
  (p.foldl (fun acc (e,v) => p.foldl (fun q (f,w) =>
    let i : Int := ex e
    let j : Int := ey e
    let k : Int := ex f
    let l : Int := ey f
    let d := i+j-k-l
    let c : Int := 2*m+8*(m*(m-1)/2)
    let z := e+f
    let q := addTerm q z (v*w*(2*c-2*(i+j+k+l)+d*d))
    let q := addTerm q (z+X+A) (v*w*2*m)
    let q := addTerm q (z+Y+B) (v*w*2*m)
    let q := addTerm q (z+2*X) (-v*w*(i-k)*d)
    addTerm q (z+2*Y) (-v*w*(j-l)*d)
    ) acc) ({} : PM)).toList

def twice (p : Poly) : Poly := p.map fun (e,v) => (e,2*v)

def eval (p : Poly) (x y a b : Rat) : Rat :=
  (p.map fun (e,v) => (v : Rat)*x^(ex e)*y^(ey e)*a^(ea e)*b^(eb e)).sum

theorem eval_nonnegative (p : Poly) (x y a b : Rat)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hp : ∀ t ∈ p, 0 ≤ t.2) : 0 ≤ eval p x y a b := by
  induction p with
  | nil => simp [eval]
  | cons t ts ih =>
    rcases t with ⟨e,v⟩
    have hv : 0 ≤ v := hp (e,v) (by simp)
    have hv' : (0 : Rat) ≤ (v : Rat) := by exact_mod_cast hv
    have hrest := ih (fun t ht => hp t (by simp [ht]))
    simp only [eval, List.map_cons, List.sum_cons]
    apply Rat.add_nonneg
    · exact Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg hv' (Rat.pow_nonneg hx)) (Rat.pow_nonneg hy)) (Rat.pow_nonneg ha)) (Rat.pow_nonneg hb)
    · exact hrest

def r3 : Poly := [
  (0,48),
  (65537,54),
  (131074,18),
  (196609,-2),
  (196611,2),
  (16777472,54),
  (16843009,36),
  (16908546,6),
  (33554944,18),
  (33620481,6),
  (50331904,-2),
  (50332416,2)
]
def r4 : Poly := [
  (0,34560),
  (65537,62640),
  (131074,43200),
  (196609,-4320),
  (196611,15120),
  (262146,-2880),
  (262148,2880),
  (327681,432),
  (327683,-720),
  (327685,288),
  (393218,48),
  (393220,-60),
  (393222,12),
  (16777472,62640),
  (16843009,86400),
  (16908546,45360),
  (16974081,-2880),
  (16974083,11520),
  (17039618,-1440),
  (17039620,1440),
  (17105153,108),
  (17105155,-180),
  (17105157,72),
  (33554944,43200),
  (33620481,45360),
  (33686018,17280),
  (33751553,-720),
  (33751555,2880),
  (33817090,-180),
  (33817092,180),
  (50331904,-4320),
  (50332416,15120),
  (50397441,-2880),
  (50397953,11520),
  (50462978,-720),
  (50463490,2880),
  (50528513,-120),
  (50528515,-60),
  (50529025,-60),
  (50529027,240),
  (67109376,-2880),
  (67109888,2880),
  (67174913,-1440),
  (67175425,1440),
  (67240450,-180),
  (67240962,180),
  (83886336,432),
  (83886848,-720),
  (83887360,288),
  (83951873,108),
  (83952385,-180),
  (83952897,72),
  (100663808,48),
  (100664320,-60),
  (100664832,12)
]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem rec3 : num2 2 r2 = norm (twice (mul r3 r1)) := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem rec4 : num2 3 r3 = norm (twice (mul r4 r2)) := by decide
#print axioms eval_nonnegative
#print axioms rec3
#print axioms rec4
end JacobiFinite120
