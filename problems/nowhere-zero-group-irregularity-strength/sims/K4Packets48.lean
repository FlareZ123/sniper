import Std

/- Agent 48: exact packet certificates for a four-element subgroup kernel.
   Finite coordinates and every free Z coordinate are checked separately.
   The transport into an arbitrary abelian group is the written proof. -/
namespace K4Packets48
set_option maxRecDepth 10000
set_option maxHeartbeats 0

abbrev Vec := List Int
abbrev Packet := Nat × List Nat
abbrev Cert := List Packet
abbrev Profile := Nat × Nat × Nat

def modv (x m : Int) : Int := if m = 0 then x else x % m
def addv (m x y : Vec) : Vec := (m.zip (x.zip y)).map fun (d,a,b) => modv (a+b) d
def negv (m x : Vec) : Vec := (m.zip x).map fun (d,a) => modv (-a) d
def sumv (m : Vec) (xs : List Vec) : Vec := xs.foldl (addv m) (m.map fun _ => 0)
def prod (ms : List Nat) : List Vec := match ms with
  | [] => [[]]
  | n::ns => (List.range n).flatMap fun i => (prod ns).map fun v => (Int.ofNat i)::v

def coreMods (k : Bool) : List Nat := if k then [2,2] else [4]
def region (k : Bool) (g b : Nat) (central : Bool) : Vec × List Vec :=
  let ms := coreMods k
  let n := 2*g+b
  let mods := ms.map Int.ofNat ++ List.replicate n 0
  let K := prod ms
  let C (inds : List Nat) := K.flatMap fun h =>
    let x := h ++ (List.range n).map (fun i => if inds.contains i then 1 else 0)
    [x, negv mods x]
  let base := if central then K.map (fun v => v ++ List.replicate n 0) else []
  (mods, base ++ (List.range g).flatMap (fun i => C [2*i] ++ C [2*i+1] ++ C [2*i,2*i+1]) ++
    (List.range b).flatMap (fun j => C [2*g+j]))

def validPacket (mods : Vec) (atoms : List Vec) (p : Packet) : Bool :=
  let z := mods.map fun _ => (0 : Int)
  let vs := p.2.map fun i => atoms[i]?.getD z
  if p.1 == 2 then
    vs.length == 2 && vs.all (· != z) && sumv mods vs == z
  else if p.1 <= 1 then
    match vs with
    | c::xs => vs.length == 4-p.1 && xs.all (· != z) && sumv mods xs == c
    | [] => false
  else false

def valid (reg : Vec × List Vec) (p : Profile) (cert : Cert) : Bool :=
  let (m,atoms) := reg
  let ids := cert.flatMap Prod.snd
  let count (t : Nat) := (cert.filter fun x => x.1 == t).length
  decide atoms.Nodup && ids.length == atoms.length && ids.all (· < atoms.length) &&
    (List.range atoms.length).all (fun i => ids.count i == 1) &&
    count 0 == p.1 && count 1 == p.2.1 && count 2 == p.2.2 &&
    cert.all (validPacket m atoms)

-- All natural-number profiles reduce to the finite domain below.
def reduc (g b e a p : Nat) : Prop :=
  (g >= 1 ∧ p >= 12) ∨ (g >= 1 ∧ a >= 8 ∧ e+a >= 10) ∨
  (3*g+b >= 1 ∧ e >= 3 ∧ e+a >= 4) ∨ (b >= 1 ∧ p >= 4)

theorem terminal_bound (g b e a p : Nat)
    (hb : b <= 2) (he : e >= 1) (ha : a % 2 = 0)
    (hc : e+a >= 2) (hs : 4+24*g+8*b = 4*e+3*a+2*p)
    (h : ¬ reduc g b e a p) :
    (g=0 ∧ b<=2) ∨ (g=1 ∧ b=0) := by
  unfold reduc at h
  omega

theorem terminal_profile_bound (g b e a p : Nat)
    (hb : b <= 2) (he : e >= 1) (ha : a % 2 = 0)
    (hc : e+a >= 2) (hs : 4+24*g+8*b = 4*e+3*a+2*p)
    (h : ¬ reduc g b e a p) : e<=7 ∧ a<=8 ∧ p<=14 := by
  have h' := terminal_bound g b e a p hb he ha hc hs h
  omega

-- Computable enumeration of all terminal demand profiles at the bound.
def terminal (g b : Nat) : List Profile :=
  let n := 4+24*g+8*b
  (List.range (n/4+1)).flatMap fun e => (List.range (n/3+1)).filterMap fun a =>
    let p := (n-4*e-3*a)/2
    if e>=1 && a%2==0 && e+a>=2 && 4*e+3*a+2*p==n &&
      !(g>=1 && p>=12) && !(g>=1 && a>=8 && e+a>=10) &&
      !(3*g+b>=1 && e>=3 && e+a>=4) && !(b>=1 && p>=4) then
      some (e,a,p) else none

def domain : List (Nat × Nat × Profile) :=
  ((List.range 2).flatMap fun g => (List.range 3).flatMap fun b =>
    (terminal g b).map fun p => (g,b,p))

-- Every irreducible natural-number profile occurs in the enumeration.
theorem terminal_mem (g b e a p : Nat)
    (hb : b <= 2) (he : e >= 1) (ha : a % 2 = 0)
    (hc : e+a >= 2) (hs : 4+24*g+8*b = 4*e+3*a+2*p)
    (h : ¬ reduc g b e a p) : (g,b,(e,a,p)) ∈ domain := by
  have hg := terminal_bound g b e a p hb he ha hc hs h
  unfold domain
  apply List.mem_flatMap.mpr
  refine ⟨g, List.mem_range.mpr (by omega), ?_⟩
  apply List.mem_flatMap.mpr
  refine ⟨b, List.mem_range.mpr (by omega), ?_⟩
  apply List.mem_map.mpr
  refine ⟨(e,a,p), ?_, rfl⟩
  unfold terminal
  apply List.mem_flatMap.mpr
  refine ⟨e, List.mem_range.mpr (by omega), ?_⟩
  apply List.mem_filterMap.mpr
  refine ⟨a, List.mem_range.mpr (by omega), ?_⟩
  have hp : (4+24*g+8*b-4*e-3*a)/2=p := by omega
  dsimp only
  rw [hp]
  unfold reduc at h
  simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, Bool.and_assoc]
  split
  . rfl
  . rename_i hfail
    exfalso
    apply hfail
    simp_all
    omega

-- The verifier checks permutation coverage, not just equations or cardinality.
theorem valid_permutation (reg : Vec × List Vec) (p : Profile) (c : Cert)
    (h : valid reg p c = true) :
    (c.flatMap Prod.snd).Perm (List.range reg.2.length) := by
  rcases reg with ⟨m,atoms⟩
  unfold valid at h
  simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
  have hcount := h.1.1.1.1.2
  have hin := h.1.1.1.1.1.2
  apply List.perm_iff_count.mpr
  intro i
  rw [List.count_range]
  split
  . rename_i hi
    exact beq_iff_eq.mp (List.all_eq_true.mp hcount i (List.mem_range.mpr hi))
  . rename_i hi
    apply List.count_eq_zero_of_not_mem
    intro hm
    exact hi (of_decide_eq_true (List.all_eq_true.mp hin i hm))

def c4Data : List (Nat × Nat × Profile × Cert) := [
  (0,1,(1,2,1),[(0, [0, 1, 4, 7]),(1, [2, 5, 8]),(1, [3, 6, 9]),(2, [10, 11])]),
  (0,1,(2,0,2),[(0, [0, 1, 4, 7]),(0, [3, 2, 5, 6]),(2, [8, 9]),(2, [10, 11])]),
  (0,1,(3,0,0),[(0, [0, 1, 4, 7]),(0, [8, 2, 3, 6]),(0, [11, 5, 9, 10])]),
  (0,2,(1,4,2),[(1, [0, 4, 5]),(0, [8, 6, 9, 10]),(1, [7, 2, 11]),(1, [14, 1, 12]),(1, [15, 3, 13]),(2, [16, 17]),(2, [18, 19])]),
  (0,2,(2,2,3),[(0, [0, 1, 4, 7]),(1, [2, 5, 8]),(2, [10, 11]),(0, [12, 6, 9, 14]),(1, [15, 3, 13]),(2, [16, 17]),(2, [18, 19])]),
  (0,2,(2,4,0),[(1, [0, 4, 5]),(0, [8, 6, 9, 10]),(0, [7, 11, 12, 17]),(1, [1, 13, 14]),(1, [2, 15, 18]),(1, [3, 16, 19])]),
  (1,0,(1,2,9),[(0, [0, 1, 4, 7]),(2, [12, 13]),(2, [24, 25]),(1, [2, 5, 8]),(2, [18, 19]),(1, [3, 6, 9]),(2, [10, 11]),(2, [14, 15]),(2, [16, 17]),(2, [20, 21]),(2, [22, 23]),(2, [26, 27])]),
  (1,0,(1,4,6),[(0, [0, 1, 4, 7]),(1, [12, 2, 16]),(1, [3, 5, 10]),(2, [20, 21]),(1, [6, 17, 26]),(2, [14, 15]),(1, [27, 11, 13]),(2, [8, 9]),(2, [18, 19]),(2, [22, 23]),(2, [24, 25])]),
  (1,0,(1,6,3),[(0, [0, 1, 4, 7]),(1, [12, 2, 16]),(1, [3, 5, 10]),(1, [20, 6, 18]),(2, [22, 23]),(1, [25, 11, 19]),(1, [8, 13, 24]),(1, [21, 9, 17]),(2, [14, 15]),(2, [26, 27])]),
  (1,0,(1,8,0),[(0, [0, 1, 4, 7]),(1, [12, 2, 16]),(1, [26, 3, 20]),(1, [14, 5, 22]),(1, [9, 18, 23]),(1, [17, 6, 27]),(1, [8, 13, 24]),(1, [15, 10, 21]),(1, [25, 11, 19])]),
  (1,0,(2,0,10),[(0, [0, 1, 4, 7]),(2, [8, 9]),(2, [10, 11]),(0, [3, 2, 5, 6]),(2, [12, 13]),(2, [14, 15]),(2, [16, 17]),(2, [18, 19]),(2, [20, 21]),(2, [22, 23]),(2, [24, 25]),(2, [26, 27])]),
  (1,0,(2,2,7),[(0, [0, 1, 4, 7]),(0, [20, 2, 8, 12]),(2, [26, 27]),(1, [3, 6, 9]),(1, [21, 5, 13]),(2, [10, 11]),(2, [14, 15]),(2, [16, 17]),(2, [18, 19]),(2, [22, 23]),(2, [24, 25])]),
  (1,0,(2,4,4),[(0, [0, 1, 4, 7]),(0, [8, 2, 3, 6]),(1, [21, 5, 13]),(1, [27, 9, 15]),(1, [26, 10, 12]),(1, [14, 11, 20]),(2, [16, 17]),(2, [18, 19]),(2, [22, 23]),(2, [24, 25])]),
  (1,0,(2,6,1),[(0, [0, 1, 4, 7]),(0, [20, 2, 8, 12]),(1, [3, 21, 26]),(1, [6, 13, 22]),(1, [5, 14, 23]),(1, [27, 9, 15]),(2, [16, 17]),(1, [24, 10, 18]),(1, [25, 11, 19])]),
  (1,0,(3,0,8),[(0, [0, 1, 4, 7]),(0, [8, 2, 3, 6]),(0, [11, 5, 9, 10]),(2, [12, 13]),(2, [14, 15]),(2, [16, 17]),(2, [18, 19]),(2, [20, 21]),(2, [22, 23]),(2, [24, 25]),(2, [26, 27])])
]
def c4Tile0 : Cert := [(1, [16, 0, 8]),(1, [10, 1, 18]),(1, [22, 2, 12]),(1, [4, 9, 20]),(1, [23, 3, 13]),(1, [5, 14, 19]),(1, [11, 6, 17]),(1, [21, 7, 15])]
def c4Tile1 : Cert := [(0, [0, 1, 2, 6]),(0, [5, 3, 4, 7])]
def v4Data : List (Nat × Nat × Profile × Cert) := [
  (0,1,(1,2,1),[(0, [0, 1, 4, 7]),(1, [2, 5, 8]),(1, [3, 6, 9]),(2, [10, 11])]),
  (0,1,(2,0,2),[(0, [0, 1, 4, 7]),(0, [2, 3, 5, 6]),(2, [8, 9]),(2, [10, 11])]),
  (0,1,(3,0,0),[(0, [0, 1, 2, 3]),(0, [4, 6, 8, 11]),(0, [5, 7, 9, 10])]),
  (0,2,(1,4,2),[(1, [0, 4, 5]),(0, [6, 8, 12, 19]),(1, [2, 7, 10]),(1, [9, 1, 11]),(1, [3, 13, 18]),(2, [14, 15]),(2, [16, 17])]),
  (0,2,(2,2,3),[(0, [0, 1, 4, 7]),(0, [12, 5, 8, 16]),(1, [3, 6, 9]),(2, [10, 11]),(1, [13, 2, 17]),(2, [14, 15]),(2, [16, 17]),(2, [18, 19])]),
  (0,2,(2,4,0),[(1, [0, 4, 5]),(0, [6, 8, 12, 19]),(0, [13, 7, 10, 17]),(1, [9, 1, 11]),(1, [14, 2, 18]),(1, [3, 15, 16])]),
  (1,0,(1,2,9),[(0, [0, 1, 2, 3]),(1, [20, 4, 12]),(2, [22, 23]),(1, [21, 5, 13]),(2, [6, 7]),(2, [8, 9]),(2, [10, 11]),(2, [14, 15]),(2, [16, 17]),(2, [18, 19]),(2, [24, 25]),(2, [26, 27])]),
  (1,0,(1,4,6),[(0, [0, 1, 2, 3]),(1, [20, 4, 12]),(1, [14, 5, 22]),(2, [16, 17]),(2, [26, 27]),(2, [8, 9]),(1, [13, 6, 23]),(2, [24, 25]),(1, [21, 7, 15]),(2, [10, 11]),(2, [18, 19])]),
  (1,0,(1,6,3),[(0, [0, 1, 2, 3]),(1, [20, 4, 12]),(1, [14, 5, 22]),(1, [26, 6, 16]),(2, [24, 25]),(1, [23, 7, 13]),(2, [10, 11]),(2, [18, 19]),(1, [15, 8, 27]),(1, [21, 9, 17])]),
  (1,0,(1,8,0),[(0, [0, 1, 2, 3]),(1, [20, 4, 12]),(1, [14, 5, 22]),(1, [26, 6, 16]),(1, [18, 7, 24]),(1, [13, 8, 25]),(1, [27, 9, 19]),(1, [17, 11, 23]),(1, [21, 10, 15])]),
  (1,0,(2,0,10),[(0, [0, 1, 4, 7]),(2, [8, 9]),(2, [10, 11]),(2, [12, 13]),(0, [2, 3, 5, 6]),(2, [24, 25]),(2, [14, 15]),(2, [26, 27]),(2, [16, 17]),(2, [18, 19]),(2, [20, 21]),(2, [22, 23])]),
  (1,0,(2,2,7),[(0, [0, 1, 2, 3]),(0, [4, 6, 12, 15]),(2, [24, 25]),(1, [21, 5, 13]),(1, [14, 7, 20]),(2, [8, 9]),(2, [10, 11]),(2, [16, 17]),(2, [18, 19]),(2, [22, 23]),(2, [26, 27])]),
  (1,0,(2,4,4),[(0, [0, 1, 2, 3]),(0, [4, 6, 8, 11]),(1, [21, 5, 13]),(1, [27, 9, 15]),(1, [14, 7, 20]),(1, [26, 10, 12]),(2, [16, 17]),(2, [18, 19]),(2, [22, 23]),(2, [24, 25])]),
  (1,0,(2,6,1),[(0, [0, 1, 2, 3]),(0, [4, 6, 12, 15]),(1, [16, 5, 24]),(1, [26, 8, 14]),(1, [18, 9, 22]),(1, [25, 7, 19]),(2, [20, 21]),(1, [13, 10, 27]),(1, [23, 11, 17])]),
  (1,0,(3,0,8),[(0, [0, 1, 2, 3]),(0, [4, 6, 8, 11]),(0, [5, 7, 9, 10]),(2, [12, 13]),(2, [14, 15]),(2, [16, 17]),(2, [18, 19]),(2, [20, 21]),(2, [22, 23]),(2, [24, 25]),(2, [26, 27])])
]
def v4Tile0 : Cert := [(1, [16, 0, 8]),(1, [10, 1, 18]),(1, [22, 2, 12]),(1, [14, 3, 20]),(1, [9, 4, 21]),(1, [23, 5, 11]),(1, [13, 6, 19]),(1, [17, 7, 15])]
def v4Tile1 : Cert := [(0, [0, 2, 4, 7]),(0, [1, 3, 5, 6])]

-- Coverage is an exact equality of the independently generated domain
-- with the list of certified profiles, not just a count of examples.
theorem c4_domain : c4Data.map (fun (g,b,p,_) => (g,b,p)) = domain := by decide
 theorem v4_domain : v4Data.map (fun (g,b,p,_) => (g,b,p)) = domain := by decide
 theorem c4_covers : c4Data.all (fun (g,b,p,c) => valid (region false g b true) p c) = true := by decide
 theorem v4_covers : v4Data.all (fun (g,b,p,c) => valid (region true g b true) p c) = true := by decide
 theorem c4_good : valid (region false 1 0 false) (0,8,0) c4Tile0 = true := by decide
 theorem v4_good : valid (region true 1 0 false) (0,8,0) v4Tile0 = true := by decide
 theorem c4_pair : valid (region false 0 1 false) (2,0,0) c4Tile1 = true := by decide
 theorem v4_pair : valid (region true 0 1 false) (2,0,0) v4Tile1 = true := by decide
 theorem domain_count : domain.length = 15 := by decide
#print axioms terminal_mem
#print axioms valid_permutation
#print axioms terminal_bound
#print axioms terminal_profile_bound
#print axioms c4_domain
#print axioms v4_domain
#print axioms c4_covers
#print axioms v4_covers
#print axioms c4_good
#print axioms v4_good
#print axioms c4_pair
#print axioms v4_pair
#print axioms domain_count
end K4Packets48
