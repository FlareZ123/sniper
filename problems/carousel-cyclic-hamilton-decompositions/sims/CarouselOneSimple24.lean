import Std

namespace CarouselOneSimple24

-- The balanced opposite-row lift, with an explicit divisor interval.
def bin (a q j : Nat) : Nat := (2 * (q-1) * j) / a + 1

theorem balanced_lift (a q j : Nat) (ha : 0 < a) (hq : 3 ≤ q)
    (hj : 0 < j) (hja : 2*j < a) :
    let k := bin a q j
    1 ≤ k ∧ k < q ∧ q*j < k*a ∧ 2*(k*a-q*j) < a*q := by
  dsimp only [bin]
  let x := 2*(q-1)*j
  let k := x/a+1
  change 1 ≤ k ∧ k < q ∧ q*j < k*a ∧ 2*(k*a-q*j) < a*q
  have hdiv : x/a*a ≤ x := Nat.div_mul_le_self _ _
  have he : k*a = x/a*a + a := by simp [k, Nat.add_mul]
  have hr : x < k*a := by
    apply (Nat.div_lt_iff_lt_mul ha).mp
    simp [k]
  have hu : k*a ≤ x+a := by omega
  have hx : x < (q-1)*a := by
    have H := Nat.mul_lt_mul_of_pos_left hja (show 0<q-1 by omega)
    simpa [x, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using H
  have hk : k < q := by
    have H := (Nat.div_lt_iff_lt_mul ha).mpr hx
    dsimp [k]; omega
  have hqj : q*j + (q-2)*j = x := by
    dsimp [x]
    rw [←Nat.add_mul]
    congr 1
    omega
  have hm := Nat.mul_lt_mul_of_pos_left hja (show 0<q-2 by omega)
  have hm' : 2*((q-2)*j) < (q-2)*a := by
    simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using hm
  have haq : a*q = (q-2)*a + 2*a := by
    rw [←Nat.add_mul, Nat.mul_comm a q]
    congr 1
    omega
  have hpos : 1 ≤ k := by simp [k]
  omega

-- Points in one bin lie in an interval of width strictly less than a/m.
theorem same_bin_span (a m i j : Nat) (ha : 0<a) (hij : i≤j)
    (hs : m*i/a = m*j/a) : m*(j-i) < a := by
  have hi := Nat.mod_add_div (m*i) a
  have hj := Nat.mod_add_div (m*j) a
  rw [←hs] at hj
  have hb := Nat.mod_lt (m*j) ha
  have he : m*(j-i)+m*i = m*j := by
    rw [←Nat.mul_add]
    congr 1
    omega
  omega

-- If N distinct integer points in a bin are separated by at least p, the
-- first/last span gives m*p*(N-1)<a. This is the exact ceiling bound.
theorem spacing_ceiling (a m p N : Nat) (hm : 0<m) (hp : 0<p) (hN : 0<N)
    (hspan : m*(p*(N-1)) < a) : N ≤ (a+m*p-1)/(m*p) := by
  have hmp := Nat.mul_pos hm hp
  apply (Nat.le_div_iff_mul_le hmp).mpr
  have he : N*(m*p) = (m*p)*(N-1)+m*p := by
    rw [show N*(m*p)=(m*p)*N by ac_rfl, show (m*p)*(N-1)+m*p=(m*p)*(N-1+1) by simp [Nat.mul_add]]
    rw [show N-1+1=N by omega]
  rw [←Nat.mul_assoc] at hspan
  omega

-- Worst-case scalar capacity at q>=7. Here t<=ceil(s/4),
-- Bmax<=s+t+ceil((s+t)/6)+1, and extra<=2.
theorem capacity_p3 (s t : Nat) (hs : 14≤s) (ht : t≤(s+3)/4) :
    (s+t)+((s+t+5)/6)+1+t+(s+1)/2+2 ≤ 3*s-2 := by omega

theorem capacity_pge5 (a s t : Nat) (hs : 3≤s) (ha : 10*s≤a+5)
    (ht : t≤(s+3)/4) :
    (s+t)+((s+t+5)/6)+1+t+(a+11)/12+2 ≤ (a-1)/2 := by
  by_cases H : s≥5
  · omega
  · have Hs : s=3 ∨ s=4 := by omega
    rcases Hs with rfl | rfl <;> omega

-- Each nonzero class starts with s-1 choices; at most ceil(s/6)
-- ordinary fillers and at most two extras are removed.
theorem residue_supply (s t : Nat) (hs : 6≤s) (ht : t≤(s+3)/4) :
    t ≤ s-3-(s+5)/6 := by omega

-- p=3,q=5: enough of both unit residues for the groups of four
-- nonunits plus one unit, and a final remainder group if needed.
theorem q5_supply (s : Nat) (hs : 14≤s) :
    4 ≤ s-4-(s+3)/4 ∧ s/4+1 ≤ s-4-(s+3)/4 := by omega

-- Each column slot reserve is disjoint from all mandatory nonunits. The
-- available-count bound proves both mandatory placement and total capacity.
theorem slot_capacity (h L M t bquota ty py : Nat)
    (hc : M+t+L≤h) (hq : bquota≤M) (ht : ty≤t) (hp : py+t≤bquota) :
    py ≤ bquota-ty ∧ bquota-ty ≤ h-L-2*ty := by omega

-- Fixed exception certificate for the six small orders. This is an exact
-- literal partition check, not a bounded-graph substitute for the proof.
def pref (B : List Nat) : List Nat := (B.scanl (· + ·) 0).dropLast

def valid (n : Nat) (B : List Nat) : Bool :=
  n % B.length == 0 && Nat.gcd B.sum n == B.length &&
  decide B.Nodup && decide ((pref B).map (· % B.length)).Nodup

def check (n : Nat) (B : List (List Nat)) : Bool :=
  B.all (valid n) && decide B.flatten.Nodup &&
  B.flatten.all (fun d => 1≤d && d≤(n-1)/2) &&
  (List.range ((n-1)/2+1)).all (fun d => d==0 || B.flatten.contains d || Nat.gcd d n == 1)

def B45 : List (List Nat) := [[2,21,10,4,20,14,8,15,5],[11,22,6,18,13],[19,3,9,12,7]]
def B63 : List (List Nat) := [[1,6,14,2,28,16,4,21,7],[30,15,24,9,25,27,3],[26,20,18,12,31,22,11]]
def B99 : List (List Nat) := [[8,3,22,7,44,2,5,33,11],[48,43,42,49,47,15,41,39,46,45,36],[40,12,24,6,30,18,14,27,9,21,19]]
def B117 : List (List Nat) := [[7,6,26,5,52,4,1,39,13],[57,50,51,56,58,49,18,42,46,48,53,54,29],[47,15,27,9,33,3,21,36,45,30,12,24,23]]
def B135 : List (List Nat) := [[11,48,55,31,45,41,35,24,25,34,15,17,32,65,22,10,12,20,29,30,46,40,36,50,53,60,5],[66,51,21,6,61],[27,42,57,62,47],[63,33,18,3,58],[9,39,54,59,44]]
def B153 : List (List Nat) := [[5,3,34,1,68,8,2,51,17],[75,64,69,70,63,76,57,65,24,71,62,60,73,66,67,72,54],[61,21,33,15,39,9,45,20,27,48,6,42,12,36,18,30,31]]

set_option maxHeartbeats 0 in theorem cert45 : check 45 B45 = true := by decide
set_option maxHeartbeats 0 in theorem cert63 : check 63 B63 = true := by decide
set_option maxHeartbeats 0 in theorem cert99 : check 99 B99 = true := by decide
set_option maxHeartbeats 0 in theorem cert117 : check 117 B117 = true := by decide
set_option maxHeartbeats 0 in theorem cert135 : check 135 B135 = true := by decide
set_option maxHeartbeats 0 in theorem cert153 : check 153 B153 = true := by decide

#print axioms balanced_lift
#print axioms same_bin_span
#print axioms spacing_ceiling
#print axioms capacity_p3
#print axioms capacity_pge5
#print axioms residue_supply
#print axioms q5_supply
#print axioms slot_capacity
#print axioms cert45
#print axioms cert63
#print axioms cert99
#print axioms cert117
#print axioms cert135
#print axioms cert153

end CarouselOneSimple24
