import Lean

/-! Finite unit computations for the 2-adic descent and a complete bit-vector
kernel certificate for the explicit 16-column third-factor rank example.
The rational and p-adic descent theory remains in the mathematical proof. -/
namespace ThirdDescentRank27

def parity16 (x : BitVec 16) : Bool :=
  x.getLsbD 0 ^^ x.getLsbD 1 ^^ x.getLsbD 2 ^^ x.getLsbD 3 ^^
  x.getLsbD 4 ^^ x.getLsbD 5 ^^ x.getLsbD 6 ^^ x.getLsbD 7 ^^
  x.getLsbD 8 ^^ x.getLsbD 9 ^^ x.getLsbD 10 ^^ x.getLsbD 11 ^^
  x.getLsbD 12 ^^ x.getLsbD 13 ^^ x.getLsbD 14 ^^ x.getLsbD 15

def kernel (v : BitVec 16) : Bool :=
  !(parity16 (v &&& 8112#16)) &&
  !(parity16 (v &&& 53380#16)) &&
  !(parity16 (v &&& 57733#16)) &&
  !(parity16 (v &&& 63616#16)) &&
  !(parity16 (v &&& 215#16)) &&
  !(parity16 (v &&& 263#16)) &&
  !(parity16 (v &&& 4#16)) &&
  !(parity16 (v &&& 6#16)) &&
  !(parity16 (v &&& 2149#16)) &&
  !(parity16 (v &&& 86#16)) &&
  !(parity16 (v &&& 98#16)) &&
  !(parity16 (v &&& 16465#16)) &&
  !(parity16 (v &&& 32851#16)) &&
  !(parity16 (v &&& 51585#16)) &&
  !(parity16 (v &&& 46464#16))

theorem kernel_relations (v : BitVec 16) (h : kernel v = true) :
  v.getLsbD 1 = false ∧ v.getLsbD 2 = false ∧
  v.getLsbD 5 = v.getLsbD 4 ∧ v.getLsbD 6 = v.getLsbD 4 ∧
  v.getLsbD 7 = v.getLsbD 0 ∧ v.getLsbD 8 = v.getLsbD 0 ∧
  v.getLsbD 9 = v.getLsbD 0 ∧ v.getLsbD 10 = v.getLsbD 0 ∧
  v.getLsbD 11 = v.getLsbD 0 ∧ v.getLsbD 12 = v.getLsbD 0 ∧
  v.getLsbD 13 = v.getLsbD 0 ∧ v.getLsbD 14 = v.getLsbD 0 ∧
  v.getLsbD 15 = v.getLsbD 0 := by
  simp [kernel, parity16] at h
  grind (splits := 20)

theorem kernel_free_injective (v w : BitVec 16) (hv : kernel v = true)
    (hw : kernel w = true) (h0 : v.getLsbD 0 = w.getLsbD 0)
    (h3 : v.getLsbD 3 = w.getLsbD 3) (h4 : v.getLsbD 4 = w.getLsbD 4) : v=w := by
  have rv := kernel_relations v hv
  have rw := kernel_relations w hw
  apply BitVec.eq_of_getLsbD_eq
  intro i hi
  have h : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 ∨ i=6 ∨ i=7 ∨
    i=8 ∨ i=9 ∨ i=10 ∨ i=11 ∨ i=12 ∨ i=13 ∨ i=14 ∨ i=15 := by omega
  rcases h with h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h <;>
    subst i <;> grind

theorem kernel_eight : kernel 0#16=true ∧ kernel 8#16=true ∧
    kernel 112#16=true ∧ kernel 120#16=true ∧ kernel 65409#16=true ∧
    kernel 65417#16=true ∧ kernel 65521#16=true ∧ kernel 65529#16=true := by decide

theorem unit_n0 : ∀ u : BitVec 3, u.getLsbD 0 = true →
    u*u*(u-4#3)=1#3 → u=5#3 := by decide

theorem unit_n2 : ∀ u : BitVec 3, u.getLsbD 0 = true →
    (u-1#3=0#3 ∨ u-1#3=1#3 ∨ u-1#3=4#3) →
    u=1#3 ∨ u=5#3 := by decide

theorem unit_n3 : ∀ u : BitVec 3, u.getLsbD 0 = true →
    u*u*(2#3*u-1#3)=1#3 → u=1#3 ∨ u=5#3 := by decide

theorem unit_n4 : ∀ u m : BitVec 3, u.getLsbD 0 = true →
    (m=1#3 ∨ m=5#3) → u*(u-4#3*m)*(4#3*u-1#3)≠1#3 := by decide

theorem unit_n5 : ∀ u m : BitVec 3, u.getLsbD 0 = true →
    (m=1#3 ∨ m=5#3) → -u*(u-2#3*m)=1#3 →
    u=1#3 ∨ u=5#3 := by decide

theorem unit_n6 : ∀ u m : BitVec 3, u.getLsbD 0 = true →
    (m=1#3 ∨ m=5#3) → (u-m).getLsbD 1 = false →
    u=1#3 ∨ u=5#3 := by decide

theorem unit_n8 : ∀ u m : BitVec 3, u.getLsbD 0 = true →
    (m=1#3 ∨ m=5#3) → -u*(4#3*u-m)=1#3 →
    u=1#3 ∨ u=5#3 := by decide

theorem unit_n10 : ∀ u m : BitVec 3, u.getLsbD 0 = true →
    (m=1#3 ∨ m=5#3) → u*m=1#3 →
    u=1#3 ∨ u=5#3 := by decide

-- Recursive Lucas certificate arithmetic. The mathematical primality implication
-- (order of the witness modulo any prime divisor) is proved in the manuscript.
def primeNodes : List (Nat × Nat × List (Nat × Nat)) := [
  (2, 1, []),
  (3, 2, [(2, 1)]),
  (5, 2, [(2, 2)]),
  (7, 3, [(2, 1), (3, 1)]),
  (11, 2, [(2, 1), (5, 1)]),
  (13, 2, [(2, 2), (3, 1)]),
  (19, 2, [(2, 1), (3, 2)]),
  (23, 5, [(2, 1), (11, 1)]),
  (29, 2, [(2, 2), (7, 1)]),
  (31, 3, [(2, 1), (3, 1), (5, 1)]),
  (37, 2, [(2, 2), (3, 2)]),
  (41, 6, [(2, 3), (5, 1)]),
  (53, 2, [(2, 2), (13, 1)]),
  (59, 2, [(2, 1), (29, 1)]),
  (61, 2, [(2, 2), (3, 1), (5, 1)]),
  (89, 3, [(2, 3), (11, 1)]),
  (97, 5, [(2, 5), (3, 1)]),
  (101, 2, [(2, 2), (5, 2)]),
  (107, 2, [(2, 1), (53, 1)]),
  (127, 3, [(2, 1), (3, 2), (7, 1)]),
  (139, 2, [(2, 1), (3, 1), (23, 1)]),
  (157, 5, [(2, 2), (3, 1), (13, 1)]),
  (179, 2, [(2, 1), (89, 1)]),
  (181, 2, [(2, 2), (3, 2), (5, 1)]),
  (223, 3, [(2, 1), (3, 1), (37, 1)]),
  (277, 5, [(2, 2), (3, 1), (23, 1)]),
  (373, 2, [(2, 2), (3, 1), (31, 1)]),
  (911, 17, [(2, 1), (5, 1), (7, 1), (13, 1)]),
  (1093, 5, [(2, 2), (3, 1), (7, 1), (13, 1)]),
  (1433, 3, [(2, 3), (179, 1)]),
  (1811, 6, [(2, 1), (5, 1), (181, 1)]),
  (2269, 2, [(2, 2), (3, 4), (7, 1)]),
  (2791, 6, [(2, 1), (3, 2), (5, 1), (31, 1)]),
  (6491, 2, [(2, 1), (5, 1), (11, 1), (59, 1)]),
  (7321, 7, [(2, 3), (3, 1), (5, 1), (61, 1)]),
  (17489, 3, [(2, 4), (1093, 1)]),
  (29153, 3, [(2, 5), (911, 1)]),
  (51929, 3, [(2, 3), (6491, 1)]),
  (54331, 2, [(2, 1), (3, 1), (5, 1), (1811, 1)]),
  (55291, 11, [(2, 1), (3, 1), (5, 1), (19, 1), (97, 1)]),
  (5971429, 6, [(2, 2), (3, 3), (55291, 1)]),
  (7477777, 7, [(2, 4), (3, 2), (51929, 1)]),
  (14585827, 2, [(2, 1), (3, 1), (139, 1), (17489, 1)]),
  (70501231, 3, [(2, 1), (3, 2), (5, 1), (107, 1), (7321, 1)]),
  (7083997263181, 2, [(2, 2), (3, 2), (5, 1), (19, 1), (277, 1), (7477777, 1)]),
  (46774267598411, 2, [(2, 1), (5, 1), (11, 1), (29153, 1), (14585827, 1)]),
  (16576553595843541, 2, [(2, 2), (3, 2), (5, 1), (13, 1), (7083997263181, 1)]),
  (2626547825844432209, 3, [(2, 4), (223, 1), (2269, 1), (54331, 1), (5971429, 1)])]

def checkNode (seen : List Nat) (node : Nat × Nat × List (Nat × Nat)) : Bool :=
  let (p,w,fs) := node
  if p=2 then fs.isEmpty else
  fs.all (fun (q,e) => seen.contains q && decide (0<e)) &&
  decide (fs.foldl (fun z (q,e) => z*q^e) 1 = p-1) &&
  decide (Nat.powMod w (p-1) p = 1) &&
  fs.all (fun (q,_) => decide (Nat.gcd (Nat.powMod w ((p-1)/q) p - 1) p = 1))

def checkNodes (seen : List Nat) : List (Nat × Nat × List (Nat × Nat)) → Bool
  | [] => true
  | n::ns => checkNode seen n && checkNodes (n.1::seen) ns

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem lucas_certificate_arithmetic : checkNodes [] primeNodes = true := by decide

def B4 (a : Nat) := (a+1)*(a+2)*(a+3)*(a+4)/24

theorem large_level : B4 11336904 + B4 2849532 = 691030122964708125352544575 ∧
  B4 11348199 < 691030122964708125352544575 ∧
  691030122964708125352544575 < B4 11348200 := by decide

theorem factor_equalities :
  12*691030122964708125352544575+1 = 29^8*16576553595843541 ∧
  32*(29^8*16576553595843541)-25 = 1433*70501231*2626547825844432209 ∧
  32*(29^8*16576553595843541)-50 = 2*3*11*41*101*127*157*373*2791*46774267598411 := by decide

def chi (a p : Nat) : Nat := if Nat.powMod (a%p) ((p-1)/2) p=1 then 0 else 1
def supportAll : List (Nat × Nat × Nat) :=
  [(0,29,8),(0,16576553595843541,1),
   (1,1433,1),(1,70501231,1),(1,2626547825844432209,1),
   (2,3,1),(2,11,1),(2,41,1),(2,101,1),(2,127,1),
   (2,157,1),(2,373,1),(2,2791,1),(2,46774267598411,1)]
def nonsplit (g p : Nat) : Nat := chi (if g=1 then 2 else p-1) p

def localRow (g p j : Nat) : Nat :=
  nonsplit g p * 2^(j+2) + (if g=0 then 0 else chi (p-1) p + 2*chi 2 p) +
  (supportAll.zipIdx).foldl (fun z ((g2,q,_),k) =>
    z + if g2=g then 0 else chi q p * 2^(k+2)) 0

def rankRows : List Nat :=
  (supportAll.zipIdx).map (fun ((g,p,_),j) => localRow g p j) ++
  [1+(supportAll.zipIdx).foldl (fun z ((g,p,_),k) =>
      z + if g=1 then 0 else chi (p-1) p * 2^(k+2)) 0,
   (supportAll.zipIdx).foldl (fun z ((g,p,_),k) =>
      z + if g=0 then 0 else chi 2 p * 2^(k+2)) 0]

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem row_masks : rankRows =
  [8112,0,53380,57733,63616,215,263,4,6,2149,86,98,16465,32851,51585,46464] := by decide

theorem central_29 :
  68322647928215^2+60202801061526^2 = 29^8*16576553595843541 ∧
  68322647928215%29^4=0 ∧ 60202801061526%29^4=0 ∧
  68322647928215%29^5≠0 ∧ 60202801061526%29^5≠0 := by decide

theorem gaussian_coordinates :
  ((2*11336904+5)^2+(2*2849532+5)^2-10)/8 = 68322647928215 ∧
  ((2*11336904+5)^2-(2*2849532+5)^2)/8 = 60202801061526 := by decide

#print axioms kernel_relations
#print axioms kernel_free_injective
#print axioms kernel_eight
#print axioms unit_n0
#print axioms unit_n2
#print axioms unit_n3
#print axioms unit_n4
#print axioms unit_n5
#print axioms unit_n6
#print axioms unit_n8
#print axioms unit_n10
#print axioms lucas_certificate_arithmetic
#print axioms large_level
#print axioms factor_equalities
#print axioms row_masks
#print axioms central_29
#print axioms gaussian_coordinates
end ThirdDescentRank27
