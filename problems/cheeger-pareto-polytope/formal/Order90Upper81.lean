import Std

/-
Exact independent certificate for the literal 90-vertex, 281-edge graph.
Each part has some fixed anchors and a list of independent twin classes.
A bucket (n,d,a) consists of n vertices of degree d, each adjacent to
exactly a selected anchors.  If k are selected its cut contribution is
n*a+(d-2*a)*k.  No edge between buckets or between nonanchors exists.
The graph-to-part correspondence is explicit in the accompanying proof.
-/
namespace Order90Upper81

structure Bucket where
  n : Int
  d : Int
  a : Int
  deriving Repr

structure Part where
  size : Int
  boundary : Int
  buckets : List Bucket
  deriving Repr

def leafCut (b : Bucket) (k : Int) : Int := b.n*b.a + (b.d-2*b.a)*k

def leafDual (sc sh lam : Int) (b : Bucket) : Int :=
  sc*b.n*b.a + b.n * min 0 (sc*(b.d-2*b.a)-sh+lam)

def validLeaves : List Bucket → List Int → Prop
  | [], [] => True
  | b::bs, k::ks => 0 ≤ k ∧ k ≤ b.n ∧ validLeaves bs ks
  | _, _ => False

def cutsLeaves : List Bucket → List Int → Int
  | b::bs,k::ks => leafCut b k + cutsLeaves bs ks
  | _,_ => 0

def dualLeaves (sc sh lam : Int) : List Bucket → Int
  | [] => 0
  | b::bs => leafDual sc sh lam b + dualLeaves sc sh lam bs

theorem capped_slope (n k w : Int) (h0 : 0 ≤ k) (h1 : k ≤ n) :
    n * min 0 w ≤ k*w := by
  rw [Int.min_def]
  split
  · simp only [Int.mul_zero]
    exact Int.mul_nonneg h0 (by omega)
  · exact Int.mul_le_mul_of_nonpos_right h1 (by omega)

theorem leaf_bound (sc sh lam : Int) (b : Bucket) (k : Int)
    (h0 : 0 ≤ k) (h1 : k ≤ b.n) :
    leafDual sc sh lam b ≤ sc * leafCut b k + (lam-sh)*k := by
  have h := capped_slope b.n k (sc*(b.d-2*b.a)-sh+lam) h0 h1
  unfold leafDual leafCut
  rw [Int.mul_add sc (b.n*b.a) ((b.d-2*b.a)*k), ← Int.mul_assoc sc b.n b.a]
  rw [Int.mul_add k (sc*(b.d-2*b.a)-sh) lam,
      Int.mul_sub k (sc*(b.d-2*b.a)) sh,
      Int.mul_comm k (sc*(b.d-2*b.a)), Int.mul_assoc sc (b.d-2*b.a) k,
      Int.mul_comm k sh, Int.mul_comm k lam] at h
  rw [Int.sub_mul lam sh k]
  omega

theorem leaves_bound (sc sh lam : Int) (bs : List Bucket) (ks : List Int)
    (hv : validLeaves bs ks) :
    dualLeaves sc sh lam bs ≤ sc * cutsLeaves bs ks + (lam-sh)*ks.sum := by
  induction bs generalizing ks with
  | nil =>
    cases ks with
    | nil => simp [dualLeaves, cutsLeaves]
    | cons k ks => simp [validLeaves] at hv
  | cons b bs ih =>
    cases ks with
    | nil => simp [validLeaves] at hv
    | cons k ks =>
      have hb := leaf_bound sc sh lam b k hv.1 hv.2.1
      have hr := ih ks hv.2.2
      simp only [dualLeaves, cutsLeaves, List.sum_cons, Int.mul_add]
      omega

def partDual (sc sh lam : Int) (p : Part) : Int :=
  sc*p.boundary + (lam-sh)*p.size + dualLeaves sc sh lam p.buckets

def partCut (p : Part) (ks : List Int) : Int := p.boundary + cutsLeaves p.buckets ks

def partOrder (p : Part) (ks : List Int) : Int := p.size + ks.sum

def validParts : List Part → List (List Int) → Prop
  | [], [] => True
  | p::ps, ks::kss => validLeaves p.buckets ks ∧ validParts ps kss
  | _, _ => False

def totalCut : List Part → List (List Int) → Int
  | p::ps,ks::kss => partCut p ks + totalCut ps kss
  | _,_ => 0

def totalOrder : List Part → List (List Int) → Int
  | p::ps,ks::kss => partOrder p ks + totalOrder ps kss
  | _,_ => 0

def totalDual (sc sh lam : Int) (ps : List Part) : Int :=
  (ps.map (partDual sc sh lam)).sum

theorem parts_bound (sc sh lam : Int) (ps : List Part) (kss : List (List Int))
    (hv : validParts ps kss) :
    totalDual sc sh lam ps ≤ sc * totalCut ps kss + (lam-sh)*totalOrder ps kss := by
  induction ps generalizing kss with
  | nil =>
    cases kss with
    | nil => simp [totalDual,totalCut,totalOrder]
    | cons ks kss => simp [validParts] at hv
  | cons p ps ih =>
    cases kss with
    | nil => simp [validParts] at hv
    | cons ks kss =>
      have hp := leaves_bound sc sh lam p.buckets ks hv.1
      have hr := ih kss hv.2
      simp only [totalDual, List.map_cons, List.sum_cons] at hr ⊢
      simp only [totalCut,totalOrder,partDual,partCut,partOrder,Int.mul_add]
      omega

theorem certificate_sound (sc sh lam mass : Int) (ps : List Part)
    (kss : List (List Int)) (hv : validParts ps kss)
    (hcap : totalOrder ps kss ≤ 45) (hlam : 0 ≤ lam)
    (hcert : 0 ≤ totalDual sc sh lam ps - 45*lam - mass) :
    0 ≤ sc*totalCut ps kss - sh*totalOrder ps kss - mass := by
  have h := parts_bound sc sh lam ps kss hv
  have hcap' := Int.mul_le_mul_of_nonneg_left hcap hlam
  rw [Int.sub_mul] at h
  rw [Int.mul_comm lam 45] at hcap'
  omega

-- Encode a selected root pair by its plus bit + 2 times its minus bit.
def plus (t : Nat) : Int := (t%2 : Nat)
def minus (t : Nat) : Int := (t/2%2 : Nat)
def rtype (r i : Nat) : Nat := r/(4^i)%4

def pPart (t : Nat) : Part := ⟨plus t+minus t,0,[⟨10,2,plus t+minus t⟩]⟩
def hPart (t : Nat) : Part :=
  ⟨plus t+minus t,plus t+minus t-2*plus t*minus t,[⟨4,2,plus t+minus t⟩]⟩

def rootParts (r : Nat) : List Part :=
  [pPart (rtype r 0),pPart (rtype r 1),pPart (rtype r 2),pPart (rtype r 3),hPart (rtype r 4)]

def hubMass (r : Nat) : Int := 30*plus (rtype r 4)+24*minus (rtype r 4)

abbrev Pair := Nat × Nat

def canon (a b : Nat) : Pair := if a ≤ b then (a,b) else (b,a)

def qPairs (r : Nat) : List Pair :=
  let a := rtype r 0; let b := rtype r 1; let c := rtype r 2; let d := rtype r 3
  [canon a b,canon a c,canon a d,canon b c,canon b d,canon c d]

def qPart (h : Nat) (p : Pair) (z : Nat) : Part :=
  let u := plus p.1 + plus p.2 + plus h
  let v := minus p.1 + minus p.2 + minus h
  let z' : Int := z
  ⟨z', v+3*z'-2*v*z', [⟨3,7,u+v+z'⟩,⟨2,4,u+z'⟩]⟩

def qParts (h : Nat) : List Pair → Nat → List Part
  | [], _ => []
  | p::ps,c => qPart h p (c%2) :: qParts h ps (c/2)

def parts (r c : Nat) : List Part := rootParts r ++ qParts (rtype r 4) (qPairs r) c

def qScore (sc sh lam : Int) (h : Nat) (p : Pair) (z : Nat) : Int :=
  partDual sc sh lam (qPart h p z)

def groupCount (g : Pair) : List Pair → Int
  | [] => 0
  | p::ps => (if p=g then 1 else 0) + groupCount g ps

def selectedGroup (g : Pair) : List Pair → Nat → Int
  | [],_ => 0
  | p::ps,c => (if p=g then (c%2 : Nat) else 0) + selectedGroup g ps (c/2)

def ordinary (sc sh lam : Int) (h : Nat) (g : Pair) : List Pair → Int
  | [] => 0
  | p::ps => (if p=g then 0 else min (qScore sc sh lam h p 0) (qScore sc sh lam h p 1)) + ordinary sc sh lam h g ps

theorem group_count_bounds (g : Pair) (ps : List Pair) (c : Nat) :
    0 ≤ selectedGroup g ps c ∧ selectedGroup g ps c ≤ groupCount g ps := by
  induction ps generalizing c with
  | nil => simp [selectedGroup,groupCount]
  | cons p ps ih =>
    have hb := ih (c/2)
    have hbit : c%2 < 2 := Nat.mod_lt c (by decide)
    by_cases hp : p=g <;> simp [selectedGroup,groupCount,hp] <;> omega

theorem q_factored_bound (sc sh lam : Int) (h : Nat) (g : Pair) (ps : List Pair) (c : Nat) :
    ordinary sc sh lam h g ps +
      (groupCount g ps-selectedGroup g ps c)*qScore sc sh lam h g 0 +
      selectedGroup g ps c*qScore sc sh lam h g 1 ≤
    totalDual sc sh lam (qParts h ps c) := by
  induction ps generalizing c with
  | nil => simp [ordinary,groupCount,selectedGroup,totalDual,qParts]
  | cons p ps ih =>
    have hr := ih (c/2)
    have hbit : c%2 < 2 := Nat.mod_lt c (by decide)
    by_cases hz : c%2=0
    · by_cases hp : p=g
      · subst p
        simp [ordinary,groupCount,selectedGroup,qParts,hz,totalDual,qScore] at hr ⊢
        simp only [Int.add_mul,Int.sub_mul,Int.one_mul] at hr ⊢
        omega
      · have hb := Int.min_le_left (qScore sc sh lam h p 0) (qScore sc sh lam h p 1)
        simp [ordinary,groupCount,selectedGroup,qParts,hz,hp,totalDual,qScore] at hr hb ⊢
        omega
    · have hz1 : c%2=1 := by omega
      by_cases hp : p=g
      · subst p
        simp [ordinary,groupCount,selectedGroup,qParts,hz1,totalDual,qScore] at hr ⊢
        simp only [Int.add_mul,Int.sub_mul,Int.one_mul] at hr ⊢
        omega
      · have hb := Int.min_le_right (qScore sc sh lam h p 0) (qScore sc sh lam h p 1)
        simp [ordinary,groupCount,selectedGroup,qParts,hz1,hp,totalDual,qScore] at hr hb ⊢
        omega

-- (4,4) is a sentinel; it is not a Q pair type. Four exceptional root
-- patterns need the selected-center count of one specified pair type.
def exGroup (r : Nat) : Pair :=
  let ts := [rtype r 0,rtype r 1,rtype r 2,rtype r 3]
  let h := rtype r 4
  if h=3 && ts.count 0=2 && ts.count 1=1 && ts.count 3=1 then (0,1)
  else if (h=1 || h=2) && ts.count 0=2 && ts.count 3=2 then (0,3)
  else if h=0 && ts.count 0=1 && ts.count 2=1 && ts.count 3=2 then (2,3)
  else (4,4)

def factored (sc sh mw : Int) (r : Nat) (g : Pair) (k lam : Int) : Int :=
  totalDual sc sh lam (rootParts r) - 45*lam - mw*hubMass r +
  ordinary sc sh lam (rtype r 4) g (qPairs r) +
  (groupCount g (qPairs r)-k)*qScore sc sh lam (rtype r 4) g 0 +
  k*qScore sc sh lam (rtype r 4) g 1

theorem factored_sound (sc sh mw : Int) (r c : Nat) (g : Pair) (lam : Int) :
    factored sc sh mw r g (selectedGroup g (qPairs r) c) lam ≤
    totalDual sc sh lam (parts r c) - 45*lam - mw*hubMass r := by
  have h := q_factored_bound sc sh lam (rtype r 4) g (qPairs r) c
  unfold factored parts totalDual at *
  rw [List.map_append,List.sum_append]
  omega

-- For each root pattern check all possible selected-center counts in the
-- singled-out type; each has a nonnegative integral multiplier λ≤17.
-- Packed base-18 multiplier certificates, generated independently of Lean.
-- Each entry is indexed by the full root mask. Expansion digits are indexed
-- by the selected-center count of the exceptional pair type, if any.
def expansionMultipliers : Array Nat := #[
  0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,3,
  0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1026,0,0,0,0,0,0,0,3,0,0,0,1026,0,3,1026,6,
  0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,3,0,0,0,0,0,0,0,1,0,0,0,0,0,1,0,2,
  0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,0,0,0,3,0,1,0,2,0,0,0,2,3,2,2,3,
  0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1026,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,
  0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,0,0,0,1026,0,0,0,2,0,0,0,2,1026,2,2,3,
  0,0,0,0,0,0,0,3,0,0,0,1026,0,3,1026,6,0,0,0,3,0,1,0,2,0,0,0,2,3,2,2,3,
  0,0,0,1026,0,0,0,2,0,0,0,2,1026,2,2,3,0,3,1026,6,3,2,2,3,1026,2,2,3,6,3,3,4,
  0,0,0,0,0,0,0,1,0,0,0,0,0,1,0,444241,0,0,0,1,0,0,0,2,0,0,0,2,1,2,2,3,
  0,0,0,0,0,0,0,2,0,0,0,1,0,2,1,3,0,1,0,444241,1,2,2,3,0,2,1,3,444241,3,3,5,
  0,0,0,1,0,0,0,2,0,0,0,2,1,2,2,3,0,0,0,2,0,1,1,2,0,1,1,2,2,2,2,3,
  0,0,0,2,0,1,1,2,0,1,1,2,2,2,2,3,1,2,2,3,2,2,2,3,2,2,2,3,3,3,3,5,
  0,0,0,0,0,0,0,2,0,0,0,1,0,2,1,3,0,0,0,2,0,1,1,2,0,1,1,2,2,2,2,3,
  0,0,0,1,0,1,1,2,0,1,0,2,1,2,2,3,0,2,1,3,2,2,2,3,1,2,2,3,3,3,3,4,
  0,1,0,444241,1,2,2,3,0,2,1,3,444241,3,3,5,1,2,2,3,2,2,2,3,2,2,2,3,3,3,3,5,
  0,2,1,3,2,2,2,3,1,2,2,3,3,3,3,4,444241,3,3,5,3,3,3,5,3,3,3,4,5,5,4,5,
  0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,333396,0,0,0,0,0,0,0,1,0,0,0,1,0,1,1,3,
  0,0,0,0,0,0,0,1,0,0,0,1,0,1,1,3,0,0,0,333396,0,1,1,3,0,1,1,3,333396,3,3,5,
  0,0,0,0,0,0,0,1,0,0,0,1,0,1,1,3,0,0,0,1,0,1,1,2,0,1,0,2,1,2,2,3,
  0,0,0,1,0,1,0,2,0,0,0,2,1,2,2,3,0,1,1,3,1,2,2,3,1,2,2,3,3,3,3,4,
  0,0,0,0,0,0,0,1,0,0,0,1,0,1,1,3,0,0,0,1,0,1,0,2,0,0,0,2,1,2,2,3,
  0,0,0,1,0,0,0,2,0,0,0,2,1,2,2,3,0,1,1,3,1,2,2,3,1,2,2,3,3,3,3,4,
  0,0,0,333396,0,1,1,3,0,1,1,3,333396,3,3,5,0,1,1,3,1,2,2,3,1,2,2,3,3,3,3,4,
  0,1,1,3,1,2,2,3,1,2,2,3,3,3,3,4,333396,3,3,5,3,3,3,4,3,3,3,4,5,4,4,5,
  0,0,0,0,0,0,0,1353,0,0,0,3,0,1353,3,6,0,0,0,1353,0,2,2,3,0,2,1,3,1353,3,3,6,
  0,0,0,3,0,2,1,3,0,1,1,3,3,3,3,6,0,1353,3,6,1353,3,3,6,3,3,3,6,6,6,6,6,
  0,0,0,1353,0,2,2,3,0,2,1,3,1353,3,3,6,0,2,2,3,2,2,2,4,2,2,2,3,3,4,3,6,
  0,2,1,3,2,2,2,3,1,2,2,3,3,3,3,5,1353,3,3,6,3,4,3,6,3,3,3,5,6,6,5,6,
  0,0,0,3,0,2,1,3,0,1,1,3,3,3,3,6,0,2,1,3,2,2,2,3,1,2,2,3,3,3,3,5,
  0,1,1,3,1,2,2,3,1,2,2,3,3,3,3,5,3,3,3,6,3,3,3,5,3,3,3,5,6,5,5,6,
  0,1353,3,6,1353,3,3,6,3,3,3,6,6,6,6,6,1353,3,3,6,3,4,3,6,3,3,3,5,6,6,5,6,
  3,3,3,6,3,3,3,5,3,3,3,5,6,5,5,6,6,6,6,6,6,6,5,6,6,5,5,6,6,6,6,6
]
def massMultipliers : Array Nat := #[
  0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
  0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
  0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
  0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
  0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
  0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
  0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
  0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
  0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
  0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
  0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
  0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
  0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
  0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
  0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
  0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,
  0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
  0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
  0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
  0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
  0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
  0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
  0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
  0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
  0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,
  0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,1,1,1,1,1,
  0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,
  0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,1,1,1,1,1,
  0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,
  0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,1,1,1,1,1,
  0,0,0,1,0,0,0,1,0,0,0,1,1,1,1,1,0,0,0,1,0,0,0,1,0,0,0,1,1,1,1,1,
  0,0,0,1,0,0,0,1,0,0,0,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,2
]
def multiplier (sc : Int) (r k : Nat) : Nat :=
  if sc=2 then (expansionMultipliers[r]?.getD 0)/18^k%18
  else massMultipliers[r]?.getD 0

def checkCase (sc sh mw : Int) (r : Nat) (g : Pair) (k : Nat) : Bool :=
  decide (0 ≤ factored sc sh mw r g k (multiplier sc r k))

def checkRoot (sc sh mw : Int) (r : Nat) (g : Pair) : Bool :=
  (List.range ((groupCount g (qPairs r)).toNat+1)).all (checkCase sc sh mw r g)

def checkBoth (r : Nat) : Bool :=
  checkRoot 2 3 0 r (exGroup r) && checkRoot 1 0 1 r (4,4)

-- The root patterns are literal base-four encodings of all 10 root bits.
-- Split into sixteen 64-row kernel reductions to avoid deep reduction.
def checkBlock (b : Nat) : Bool := (List.range 64).all (fun i => checkBoth (64*b+i))

set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem block0 : checkBlock 0 = true := by decide
theorem block1 : checkBlock 1 = true := by decide
theorem block2 : checkBlock 2 = true := by decide
theorem block3 : checkBlock 3 = true := by decide
theorem block4 : checkBlock 4 = true := by decide
theorem block5 : checkBlock 5 = true := by decide
theorem block6 : checkBlock 6 = true := by decide
theorem block7 : checkBlock 7 = true := by decide
theorem block8 : checkBlock 8 = true := by decide
theorem block9 : checkBlock 9 = true := by decide
theorem block10 : checkBlock 10 = true := by decide
theorem block11 : checkBlock 11 = true := by decide
theorem block12 : checkBlock 12 = true := by decide
theorem block13 : checkBlock 13 = true := by decide
theorem block14 : checkBlock 14 = true := by decide
theorem block15 : checkBlock 15 = true := by decide
theorem all_blocks : (List.range 16).all checkBlock = true := by
  have h : List.range 16 = [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15] := by decide
  rw [h]
  simp [List.all,block0,block1,block2,block3,block4,block5,block6,block7,block8,block9,block10,block11,block12,block13,block14,block15]

theorem table_at (r : Nat) (hr : r < 1024) : checkBoth r = true := by
  have h1 : r/64 ∈ List.range 16 := List.mem_range.mpr (by omega)
  have h2 : r%64 ∈ List.range 64 := List.mem_range.mpr (Nat.mod_lt r (by decide))
  have hb := List.all_eq_true.mp all_blocks _ h1
  have hc := List.all_eq_true.mp hb _ h2
  have he : 64*(r/64)+r%64=r := by omega
  rwa [he] at hc

theorem exists_multiplier (sc sh mw : Int) (r c : Nat) (g : Pair)
    (hcheck : checkRoot sc sh mw r g = true) :
    ∃ lam : Int, 0 ≤ lam ∧
      0 ≤ totalDual sc sh lam (parts r c) - 45*lam - mw*hubMass r := by
  have hcnt := group_count_bounds g (qPairs r) c
  let k := (selectedGroup g (qPairs r) c).toNat
  have hk : k ∈ List.range ((groupCount g (qPairs r)).toNat+1) := by
    apply List.mem_range.mpr
    dsimp [k]
    omega
  have hb := List.all_eq_true.mp hcheck k hk
  let l := multiplier sc r k
  have hh : 0 ≤ factored sc sh mw r g k l := of_decide_eq_true hb
  have hks : (k : Int) = selectedGroup g (qPairs r) c := by dsimp [k]; omega
  rw [hks] at hh
  exact ⟨l, by omega, Int.le_trans hh (factored_sound sc sh mw r c g l)⟩

/-- For every actual anchor configuration and every admissible selection of
    the 74 nonanchors, the literal grouped cut has the two required bounds. -/
theorem upper_all_cuts (r c : Nat) (hr : r < 1024)
    (ks : List (List Int)) (hv : validParts (parts r c) ks)
    (hcap : totalOrder (parts r c) ks ≤ 45) :
    3*totalOrder (parts r c) ks ≤ 2*totalCut (parts r c) ks ∧
    hubMass r ≤ totalCut (parts r c) ks := by
  have ht := table_at r hr
  have htab : checkRoot 2 3 0 r (exGroup r) = true ∧ checkRoot 1 0 1 r (4,4) = true := by simpa [checkBoth] using ht
  obtain ⟨le,he,hce⟩ := exists_multiplier 2 3 0 r c (exGroup r) htab.1
  obtain ⟨lm,hm,hcm⟩ := exists_multiplier 1 0 1 r c (4,4) htab.2
  simp at hce hcm
  have e := certificate_sound 2 3 le 0 (parts r c) ks hv hcap he (by omega)
  have m := certificate_sound 1 0 lm (hubMass r) (parts r c) ks hv hcap hm (by omega)
  omega

#print axioms capped_slope
#print axioms leaf_bound
#print axioms certificate_sound
#print axioms group_count_bounds
#print axioms q_factored_bound
#print axioms factored_sound
#print axioms all_blocks
#print axioms upper_all_cuts

end Order90Upper81
