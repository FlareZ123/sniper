import Std

namespace ErdosFiniteAgent36

structure St where
  p : Int
  q : Int
  f : Int
  g : Int
  sumF : Int
  deriving Repr

def state (a : Int) : Nat → St
  | 0 => ⟨0, 1, 0, 0, 0⟩
  | j+1 => let t := state a j; ⟨t.q, a*t.q-t.p, t.g, t.g+t.q, t.sumF+t.g⟩

def leaf (u v w : St) : Int :=
  let zv := v.p+v.q
  let zw := w.p+w.q
  let bu := u.g-v.f-w.f
  let bv := v.g-u.f-w.f
  let bw := w.g-u.f-v.f
  bu*(zv*zw-v.p*zw-w.p*zv)+bv*v.p*zw+bw*w.p*zv

def det (u v w : St) : Int :=
  let zu := u.p+u.q
  let zv := v.p+v.q
  let zw := w.p+w.q
  zu*zv*zw-u.p*zv*zw-v.p*zu*zw-w.p*zu*zv

def test (n r s l : Nat) : Bool :=
  let a := (n : Int)-2
  let u := state a r
  let v := state a s
  let w := state a l
  let d := det u v w
  let tu := leaf u v w
  let tv := leaf v w u
  let tw := leaf w u v
  let W := u.g*tu+v.g*tv+w.g*tw-d*(u.sumF+v.sumF+w.sumF)
  let h := (a*(n:Int)+1)*d+a*W
  decide (r+s+l = 2*n-4 ∧ 0 < r ∧ 0 < s ∧ 0 < l ∧
    Nat.gcd (Nat.gcd (Nat.gcd d.natAbs tu.natAbs) tv.natAbs) tw.natAbs = 1 ∧
    Nat.gcd d.natAbs a.natAbs = 1 ∧
    h*(n:Int)^n > ((n:Int)-1)^(2*n)*((n:Int)-2)^(n-2) ∧
    2*h*(n:Int)^(2*n-4) > ((n:Int)-1)^(4*n-6))

-- The two inequalities are h > Fischer bound for m >= 2n-2,
-- and h > one half of the Hadamard bound for m >= 2n-3.
-- Exact positive integer comparisons, no floating point or native_decide.
theorem n8 : test 8 3 4 5 = true := by decide
theorem n9 : test 9 2 4 8 = true := by decide
theorem n10 : test 10 3 6 7 = true := by decide
theorem n11 : test 11 5 6 7 = true := by decide
theorem n12 : test 12 4 5 11 = true := by decide
theorem n13 : test 13 6 7 9 = true := by decide
theorem n14 : test 14 7 8 9 = true := by decide
theorem n15 : test 15 7 8 11 = true := by decide
theorem n16 : test 16 8 9 11 = true := by decide
theorem n17 : test 17 9 10 11 = true := by decide

-- The six good congruence classes of the A23 table.
def good (n : Nat) : Bool :=
  (n%3 != 1 && n%5 != 2) ||
  (n%3 != 0 && n%5 != 4 && n%7 != 2) ||
  (n%3 != 0 && n%5 != 3 && n%7 != 6) ||
  (n%3 != 0 && n%7 != 0) ||
  (n%5 != 4 && n%6 != 5 && n%11 != 8) ||
  (n%3 != 1 && n%5 != 4 && n%11 != 9)

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem coverFinite : ∀ i : Fin 2310, good i.val = true := by decide

theorem coverAll (n : Nat) : good n = true := by
  have h := coverFinite ⟨n % 2310, Nat.mod_lt n (by decide)⟩
  change good (n % 2310) = true at h
  unfold good at h ⊢
  simpa only [Nat.mod_mod_of_dvd n (show 3 ∣ 2310 from by decide),
    Nat.mod_mod_of_dvd n (show 5 ∣ 2310 from by decide),
    Nat.mod_mod_of_dvd n (show 7 ∣ 2310 from by decide),
    Nat.mod_mod_of_dvd n (show 6 ∣ 2310 from by decide),
    Nat.mod_mod_of_dvd n (show 11 ∣ 2310 from by decide)] using h

#print axioms n8
#print axioms n9
#print axioms n10
#print axioms n11
#print axioms n12
#print axioms n13
#print axioms n14
#print axioms n15
#print axioms n16
#print axioms n17
#print axioms coverFinite
#print axioms coverAll
end ErdosFiniteAgent36
