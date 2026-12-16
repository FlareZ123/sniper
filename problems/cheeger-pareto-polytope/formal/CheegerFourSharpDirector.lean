import Std
namespace CheegerFourSharpDirector

-- A cut is a 15-bit subset of the nonempty 4-bit membership masks.
def full : Nat := 32767
def masks : List Nat := (List.range 15).map (· + 1)
def has (s a : Nat) : Bool := s.testBit (a-1)
def maskOf (p : Nat → Bool) : Nat :=
  (masks.filter p).foldl (fun s a => s + 2^(a-1)) 0
def tight (i : Nat) : Nat := maskOf (fun a => a.testBit i)
def knownCuts : List Nat :=
  let ids := List.range 4
  let pairs := ids.flatMap fun i => (ids.filter (i < ·)).map fun j => (i,j)
  (ids.map tight) ++
  (pairs.map fun (i,j) => full - (tight i ||| tight j)) ++
  (ids.flatMap fun i => (pairs.filter fun (j,k) => i != j && i != k).map
    fun (j,k) => tight i ||| (tight j &&& tight k)) ++
  [maskOf (fun a => decide (3 ≤ (ids.countP fun i => a.testBit i)))]
def known (s : Nat) : Bool :=
  knownCuts.any (fun t => s &&& t == s)

inductive Var where
  | size (a : Nat) | mass (a : Nat) | edge (a b : Nat)
  deriving DecidableEq, Repr
def vars : List Var :=
  masks.map Var.size ++ masks.map Var.mass ++
  masks.flatMap (fun a => (masks.filter (a < ·)).map (Var.edge a))
def ind (p : Bool) : Int := if p then 1 else 0
def N (v : Var) : Int := match v with | .size _ => 1 | _ => 0
def M (v : Var) : Int := match v with | .mass _ => 1 | _ => 0
def nCut (s : Nat) (v : Var) : Int :=
  match v with | .size a => ind (has s a) | _ => 0
def xCut (s : Nat) (v : Var) : Int :=
  match v with | .mass a => ind (has s a) | _ => 0
def cCut (s : Nat) (v : Var) : Int :=
  match v with | .edge a b => ind (has s a != has s b) | _ => 0

-- Rows are known nonnegative on an admissible cut, with all units scaled equally.
def row (kind s : Nat) (v : Var) : Int :=
  if kind == 0 then 2*cCut s v - 2*nCut s v
  else if kind == 1 then 2*cCut s v - 2*xCut s v
  else N v - 2*nCut s v
def tightRow (i : Nat) (v : Var) : Int := cCut (tight i) v - xCut (tight i) v
structure Term where
  kind : Nat
  cut : Nat
  weight : Nat
structure Cert where
  den : Nat
  bound : Nat
  eqs : List Nat
  terms : List Term

def charVal (c : Char) : Nat :=
  if 'A' ≤ c && c ≤ 'Z' then c.toNat - 'A'.toNat
  else if 'a' ≤ c && c ≤ 'z' then c.toNat - 'a'.toNat + 26
  else if '0' ≤ c && c ≤ '9' then c.toNat - '0'.toNat + 52
  else if c == '+' then 62 else 63
def decodeChars : List Char → List Nat
  | a::b::cs => (64*charVal a + charVal b) :: decodeChars cs
  | _ => []
def cutDict : Array Nat := #[5, 7, 24, 25, 42, 56, 295, 313, 385, 514, 535, 546, 550, 570, 640, 642, 896, 913, 2056, 2072, 2077, 2104, 2184, 2472, 2688, 2694, 2712, 2944, 9105, 16384, 16448, 17408, 20480, 23662, 24576, 28101, 29760, 30055, 30069, 30073, 30295, 30326, 30549, 30566, 30690, 30840, 31854, 31868, 32085, 32120, 32133, 32197, 32232, 32358, 32376, 32454, 32472, 32708, 32720, 32736]
def preorder : List Int := [2694, 2472, 913, 2077, 359, 295, 634, 570, -49, -48, 4666, 570, -47, -46, 570, -45, -44, -43, 295, 570, -42, -41, -40, 359, 295, -39, -38, 295, -37, -36, 295, 570, -35, -34, 570, -33, 2077, -32, -31, 535, 295, 2077, -30, -29, 2077, -28, -27, 295, 6173, 2077, -26, -25, 2077, -24, -23, 2077, -22, -21, 2077, 535, 295, -20, -19, 295, -18, -17, 9105, 313, 2712, 535, -16, -15, 535, -14, -13, 570, 913, -12, -11, 913, -10, -9, 313, 570, 913, -8, -7, 913, -6, -5, 570, 913, -4, -3, 913, -2, -1]
def packedRows : List String := [
"BeBMAeAeAiAiADALAJAGAMADAYABAhABAkACAtADAwAFBCAJB1ADB7AEB+ACCEAICKADCNADCQAFCZAFCiAGClAICuAEBYAaBhAEBnAEB3AK",
"BeBMAeAeAiAiADALAJAGAMAHAYABAkADAwAEAzADBCAJBRABB1ACB7AEB+ACCEAICNADCQAFCTAECZAFCiAGClAIBYAaBhAEBnAEA1ACB3AE",
"AvAmAQAQAQAQADAFAJADAMABAYADAhABAkABAnACAwABBCAFBRABByACB1ABB+ACCEAECKACCNACCQACCiACClAECuACBYANBbABBeABBhABBnABB3AC",
"FyEsB8B8B8B8ADAzAJALAMAIAYALAkASAnASAzASBCAzBRASB7AFB+AMCEAkCNAZCQAZCiAJClAkCuAFCxADBYB2BbACBeACBhACBnACBlAGB3Ay",
"AvAmAQAQAQAQADAFAJADAMABAVAEAYABAkACAtADBCAFBRACB7ACB+ACCEAECKACCNACCQACCZACCiACCuACBYANBbABBeABBhABBnAB",
"IOGoCqCqDCDCADBDAJAeAMARAVAmAYAFAkANAtAeAwAYAzANBCA3BRABB1AMB7AQB+AQCEAmCNAZCQATCZAZCfASCiAWCuAiBYCSBhAYBnAYBtAIBlAa",
"GaFKCQCQCOCOADAxAJAWAMAIAVAbAYAWAhACAkAMAnANAtAWBCAyBRANByANB1ABB+AWCEAbCKAOCNAZCQAJCfASCiAFCrADCuAcBYCMBbACBeACBtAS",
"FSEQB2B2B2B2ADA0AJATAMAHAVAWAYAHAkALAnALAtAHAzALBCA0BRALB7ALB+AGCEAWCNAUCQAfCfADCiARCrAOBYB2BtAQCGAY",
"BeBMAiAiAeAeADAJAJAGAMAFAYADAhAEAkABBCALBRADB1ACB7AEB+AGCEAICKAFCNAFCQADCTAECZADCiACClAIBYAaBbAEBeAEBWAIB3AE",
"BeBMAeAeAiAiADALAJAGAMAHAYABAkADAwAEAzADBCAJBRABB1ACB7AEB+ACCEAICNADCQAFCTAECZAFCiAGClAIBYAaBhAEBnAEBWACB3AE",
"C5CWA+A+A+A+ADAYAJAHAMAEAYAHAkAJAnAJBCAYBRAJByADB7ABB+AGCEASCKAJCNALCQALCiAGClASCuAEBYA7BbABBeABBhABBnABBWAMB3AW",
"C5CWA+A+A+A+ADAbAJAEAMAEAYAEAkAJAnAJAzAJBCAbBRAJB7ABB+AGCEASCNAOCQALCfADCiADClASCuAEBYA7BbABBeABBhABBnABB3Ac",
"CTB2A0A0A0A0ADAPAJALAMAHAVAIAYAHAkAEAtALBCAPBRAEBvAEB7ACB+AKCEAICNAMCQAECcAECfAICiACCuAKBYAZBbAJBeAJBhAJBnAJ",
"FSEQB2B2B2B2ADAdAJATAMASAVAWAYASAeALAkALAtATBCApBRALBvALB7AOB+ADCEAWCNARCQAWCiAUCrARCuAJBYBGBbAQBeAQBhAQBnAQBxAC",
"FSEQB2B2B2B2ADArAJAQAMASAVAWAYASAhADAkAIAtAQAwADBCAeBOALBRAIB1ADB7AIB+AUCEAWCNAXCQAQCcALCfAUCuAPBYB2BtAQBQAE",
"FSEQB2B2B2B2ADApAJATAMASAVAWAYASAeALAkALAtAHBCApBOALBRALB7ALB+AGCEAWCNAUCQAfCfADCiARCrAOBYB2BtAQCGAY",
"FPEOB0B0B0B0ADAdAJARAMAdAYAdAtAdA8AMA/AMBCAFBRAMByAIB1AMB7AWB+AKCBAKCQASCcAYCfAQCoAYCrAKCxACBYBNBbANBeANBhANBnAN",
"FSEQB2B2B2B2ADATAJAeAMASASAWAYASAtA3A8ALA/ALBCAEBRALB1ALB7AfB+AXCQADCcAWCfAUCrAICuARBYB2BtAQA+AcCeAe",
"FSEQB2B2B2B2ADATAJAHAMAoAYAoAeAWAtATA8ALA/ALBCATBRALByARB1ALCBAWCNAOCQAICfAPCoAWCrAJCuAMCxAFBYBGBbAQBeAQBhAQBnAQB3AC",
"FSEQB2B2B2B2ADATAJAHAMASASAWAYASAeAWAtApA8ALA/ALBCApBRALB1ALB7ARCNAOCQADCfAUCrAfCuARBYB2BtAQB3Au",
"BeBMAiAeAeAiADAGAJAHAMALAYAJAtABA/ADBIAEBLADBRABByADB4ACB+AECBAFCEAFCNAECQAGCcAICfACCoAIBYAaBeAEBhAEBNACB6AE",
"C5CWA+A+A+A+ADAEAJAEAMAbAYAbAtAEA8AJA/AJBLAJBRAJByALCBAOCNAECQAGCcASCfADCoASCrABCxADBYA7BbABBeABBhABBnABB6Ac",
"C5CWA+A+A+A+AJASAMANASASAYANAtAJA5AJBCAEBIAJBLAJB4AJB+AMCEAJCNAPCQABCcASCfAECiACCrADCuAFBYA7BbABBeABBhABBnABB6AI",
"C5CWA+A+A+A+AJASAMANASASAYANAtASA5AEA8AJA/AFBIAEBLAJBRAFB4AEB7AIB+ANCNAHCcASCfAFCiABCrACCuAGBYA7BbABBeABBhABBnABB6ALCeAL",
"C5CWA+A+A+A+AJASAMANASASAYANAtAJA5AJBCAEBIAJBLAJB4AJB7AEB+AICEAJCNALCQAFCcASCiAGCrAHCuABBYA7BbABBeABBhABBnABB6AI",
"EoDwBiBiBkBkAJAcAMAVAPABASAdAYAVAqABAtAcA5AGA8APA/AIBIAFBLAPBRAJB4AGB7AUB+AMCNADCQAICcAdCiAKCrALCuACBYBgBhACBnACB6AUCeAS",
"GaFKCQCOCOCQADAWAJAWAMAyAYAxAeAbAtAIA/ANBCAWBIACBLANBRAMByAbB4ABCBAUCEAOCNAKCQARCTAICfAKCiANCoAbCrASBYCMBeACBhACBtAS",
"FSEQB2B2B2B2ADATAJAHAMA0AYA0AeAWAtAHA8ALA/ALBCAHBLALBRALByAUCBAfCNALCQARCTADCfAGCoAWCxAOBYB2BtAQCqAY",
"BIA6AaAYAYAaAJAFAMAIASAFAYAHAeAFAtABA5ABA/ABBCAHBIADBLACByADB4ACCEADCNADCQABCTAECiADCrAHBYAQBbACBeAEBhAEBnACB6AECGAC",
"MwKOEWEwEwEWAJAnAMBkASAnAYBxAeAnAtAnA5AaA8ANBCBKBLAaBRANByAkB4ANB7AQCBARCNAiCTAvCfADCiAdCrA4CxApBYD8BbAaBnAaBtAsB6BG",
"BYBIAeAeAeAeADAGAJALAMAEAYAEAtAEBCABBFAFBLAFByADB7ADB+AECBACCEAFCKAFCQAFCTABCZAFCiAGCoAFBYAYBbACBeACBhACBnACCGAE",
"DXCuBMBMBMBMADALAJATAMATAYATAtATA8AIBCADBFAIBLAIByACB7AQB+AMCBAGCKAICQAICTAKCZAICiAECoAICxAOBYAlBbANBeANBhANBnAN",
"AUAQAIAGAIAGAAABADABAJABAMABAYACAnABAtACA2ABBFABBLABByABB7ABB+ABCKABCQABCTABCoABCxABBYAEBbACBhAC",
"AUAQAIAGAIAGAAABAJACAMABASABAYABAtADA2ABBFABBLABByABB7ABB+ABCKABCTABCZABCiABCuABBYAEBbACBhAC",
"AUAQAIAGAIAGAAABAJACASABAYACAnABAtADA2ABBFABBLABByACB+ABCKABCiABCuACBYAEBbACBhACCMAC",
"AUAQAGAIAIAGADACAGABAJABAMABAYACAbABAzABBCABBFABBLABByABCBABCEABCNABCQABCfABCiABCoABBYAEBbACBnAC",
"AUAQAGAIAIAGADACAGABAJACASABAYABAbABAzABBCACBFABBLABB+ABCEABCNACCQABCfABCiABBYAEBbACBnACCGAC",
"AUAQAGAIAIAGADACAGABAJABAMABAYACAbABAzABBCABBFABBLABByABB+ABCEABCNABCTABCfACCoABBYAEBbACBnAC",
"AUAQAGAIAIAGADACAGABAJACASABAYABAbABAzABBCACBFABBLABB+ABCEABCNACCQABCfABCiABBYAEBbACBnACCGAC",
"AUAQAGAIAIAGADACAGABAMACAYADAbABAzABA8ABBFABBLABByACCBABCTABCfACCoABBYAEBbACBnACCqAC",
"DsDABSBSBSBSADADAJAbAMAbASALAYADAtAbAzALA8ALBCADBFALBLALB7ASB+AGCBAMCTAMCZALCiASCuAGBYBSBtAKCbAa",
"A8AwAWAWAWAWADAFAJAFAMAFASABAYAFAnABAtAFAzABA8ABBCAFBFABBLABByAEB7ACB+ACCTAECfAECiACCrAECuACBYAWBtAG",
"AUAQAGAIAIAGADACAGABAMACAYADAbABAzABA8ABBFABBLABByACCBABCTABCfACCoABBYAEBbACBnACCqAC",
"DsDABSBSBSBSADADAJAbAMAbASALAYADAtAbAzALA8ALBCADBFALBLALB7ASB+AGCBAMCTAMCZALCiASCuAGBYBSBtAKCbAa",
"AoAgAOAOAOAOADABAJAFAMAFASABAYABAnABAtAFAzABA8ABBCABBFABBLABB7ACB+ACCBAECHAECiACCuACBYAKBeAEBtACBrAECYAE",
"DsDABSBSBSBSADADAJAbAMAbASALAYADAtAbAzALA8ALBCADBFALBLALB7ASB+AGCBAMCTAMCZALCiASCuAGBYA0BbAKBeAKBhAKBnAKCbAa",
"A8AwAWAWAWAWADAFAJAFAMAFASABAYAFAnABAtAFAzABA8ABBCAFBFABBLABByAEB7ACCBACCQACCTACCfACCiAECrAECuACBYAWBtAG",
"DsDABSBSBSBSADADAJAbAMAbASALAYADAtAbAzALA8ALBCADBFALBLALB7ASB+AGCBAMCTAMCZALCiASCuAGBYBSBtAKCbAa",
"A8AwAWAWAWAWADAFAJAFAMAFASABAYAFAnABAtAFAzABA8ABBCAFBFABBLABByAEB7ACCBACCQACCTACCfACCiAECrAECuACBYAEBbAGBeAGBhAGBnAG"
]

def decodeTerms : List Nat → List Term
  | a::b::xs => ⟨a%3, cutDict[a/3]?.getD 0, b⟩ :: decodeTerms xs
  | _ => []
def decodeCert (s : String) : Cert :=
  match decodeChars s.toList with
  | d::b::z0::z1::z2::z3::xs => ⟨d,b,[z0,z1,z2,z3],decodeTerms xs⟩
  | _ => ⟨0,0,[],[]⟩
def certs : Array Cert := packedRows.map decodeCert |>.toArray

inductive Tree where
  | leaf (idx : Nat)
  | branch (cut : Nat) (left right : Tree)
  deriving Repr
def parseTree : Nat → List Int → Option (Tree × List Int)
  | 0, _ => none
  | _, [] => none
  | f+1, q::qs =>
    if q < 0 then some (.leaf ((-q-1).toNat),qs)
    else do
      let (l,ls) ← parseTree f qs
      let (r,rs) ← parseTree f ls
      pure (.branch q.toNat l r,rs)

def formSum (fs : List (Int × (Var → Int))) (v : Var) : Int :=
  (fs.map fun (a,f) => a*f v).sum
def termForms (c : Cert) : List (Int × (Var → Int)) :=
  c.terms.map fun t => (t.weight, row t.kind t.cut)
def eqForms (c : Cert) : List (Int × (Var → Int)) :=
  (List.range 4).map fun i => (-2*(Int.ofNat (c.eqs[i]?.getD 0)), tightRow i)
def rhs (c : Cert) : Var → Int := formSum (termForms c ++ eqForms c)
def lhs (c : Cert) (v : Var) : Int := 2*(c.den : Int)*M v - (c.bound : Int)*N v

def termOK (path : List Nat) (t : Term) : Bool :=
  decide (t.kind < 3) && decide (0 < t.cut ∧ t.cut < full) &&
  (known t.cut || path.contains t.cut)
def certOK (path : List Nat) (c : Cert) : Bool :=
  decide (0 < c.den ∧ 4*c.den ≤ 5*c.bound) &&
  c.terms.all (termOK path) &&
  vars.all (fun v => decide (rhs c v ≤ lhs c v))
def checkTree (path : List Nat) : Tree → Bool
  | .leaf idx => match certs[idx]? with
    | none => false
    | some c => certOK path c
  | .branch cut l r => decide (0 < cut ∧ cut < full) &&
    checkTree (cut::path) l && checkTree ((full-cut)::path) r
def tree : Tree :=
  match parseTree 100 preorder with
  | some (t,[]) => t
  | _ => .leaf 99999
def leafIds : Tree → List Nat
  | .leaf i => [i]
  | .branch _ l r => leafIds l ++ leafIds r

-- Kernel computation verifies all coefficient inequalities and both children
-- of every cut/complement decision. The separate leaf-count check prevents a
-- decoder from silently dropping a certificate.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem tree_shape : leafIds tree = (List.range 49).reverse := by decide
theorem all_leaves : leafIds tree = (List.range 49).reverse := by decide

-- Generic exact integer linear-form soundness. Rational data can be scaled to
-- integers; the manuscript gives the identical argument for arbitrary reals.
def linOn (vs : List Var) (f z : Var → Int) : Int :=
  (vs.map fun v => f v * z v).sum
def lin (f z : Var → Int) : Int := linOn vars f z

theorem linOn_add (vs : List Var) (f g z : Var → Int) :
    linOn vs (fun v => f v + g v) z = linOn vs f z + linOn vs g z := by
  induction vs with
  | nil => simp [linOn]
  | cons a vs ih =>
    simp only [linOn, List.map_cons, List.sum_cons] at ih ⊢
    rw [Int.add_mul, ih]
    omega
theorem linOn_sub (vs : List Var) (f g z : Var → Int) :
    linOn vs (fun v => f v - g v) z = linOn vs f z - linOn vs g z := by
  induction vs with
  | nil => simp [linOn]
  | cons a vs ih =>
    simp only [linOn, List.map_cons, List.sum_cons] at ih ⊢
    rw [Int.sub_mul, ih]
    omega
theorem linOn_scale (vs : List Var) (k : Int) (f z : Var → Int) :
    linOn vs (fun v => k*f v) z = k * linOn vs f z := by
  induction vs with
  | nil => simp [linOn]
  | cons a vs ih =>
    simp only [linOn, List.map_cons, List.sum_cons] at ih ⊢
    rw [Int.mul_assoc, ih, Int.mul_add]
theorem linOn_mono (vs : List Var) (f g z : Var → Int)
    (h : ∀ v ∈ vs, f v ≤ g v) (hz : ∀ v ∈ vs, 0 ≤ z v) :
    linOn vs f z ≤ linOn vs g z := by
  induction vs with
  | nil => simp [linOn]
  | cons a vs ih =>
    have ha := Int.mul_le_mul_of_nonneg_right (h a (by simp)) (hz a (by simp))
    have ht := ih (fun v hv => h v (by simp [hv])) (fun v hv => hz v (by simp [hv]))
    simp only [linOn, List.map_cons, List.sum_cons] at ht ⊢
    omega
theorem linOn_zero (vs : List Var) (z : Var → Int) :
    linOn vs (fun _ => 0) z = 0 := by
  induction vs with
  | nil => simp [linOn]
  | cons a vs ih => simp [linOn] at ih ⊢; exact ih
theorem lin_formSum (fs : List (Int × (Var → Int))) (z : Var → Int) :
    lin (formSum fs) z = (fs.map fun (k,f) => k*lin f z).sum := by
  induction fs with
  | nil => change linOn vars (fun _ => 0) z = 0; exact linOn_zero vars z
  | cons a fs ih =>
    change lin (fun v => a.1*a.2 v + formSum fs v) z =
      a.1*lin a.2 z + (fs.map fun (k,f) => k*lin f z).sum
    rw [show lin (fun v => a.1*a.2 v + formSum fs v) z =
      lin (fun v => a.1*a.2 v) z + lin (formSum fs) z from linOn_add vars _ _ _]
    rw [show lin (fun v => a.1*a.2 v) z = a.1*lin a.2 z from linOn_scale vars _ _ _, ih]
theorem list_sum_nonneg (xs : List Int) (h : ∀ x ∈ xs, 0 ≤ x) : 0 ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [List.sum_cons]
    omega
theorem cert_sound (path : List Nat) (c : Cert) (z : Var → Int)
    (ok : certOK path c = true)
    (hz : ∀ v ∈ vars, 0 ≤ z v)
    (hrow : ∀ t ∈ c.terms, 0 ≤ lin (row t.kind t.cut) z)
    (heq : ∀ i < 4, lin (tightRow i) z = 0)
    (hN : 0 ≤ lin N z) :
    2 * lin N z ≤ 5 * lin M z := by
  simp only [certOK, Bool.and_eq_true, decide_eq_true_eq] at ok
  have hc : ∀ v ∈ vars, rhs c v ≤ lhs c v := by
    intro v hv
    have := (List.all_eq_true.mp ok.2) v hv
    exact of_decide_eq_true this
  have hm := linOn_mono vars (rhs c) (lhs c) z hc hz
  change lin (rhs c) z ≤ lin (lhs c) z at hm
  have hnonneg : 0 ≤ lin (rhs c) z := by
    rw [rhs, lin_formSum]
    apply list_sum_nonneg
    intro val hv
    simp only [List.map_append, List.mem_append, List.mem_map] at hv
    rcases hv with h | h
    · rcases h with ⟨⟨k,f⟩, hmem, rfl⟩
      rcases List.mem_map.mp hmem with ⟨t,ht,he⟩
      cases he
      exact Int.mul_nonneg (by omega) (hrow t ht)
    · rcases h with ⟨⟨k,f⟩,hmem,rfl⟩
      rcases List.mem_map.mp (show (k,f) ∈ (List.range 4).map (fun i => (-2*(Int.ofNat (c.eqs[i]?.getD 0)), tightRow i)) from hmem) with ⟨i,hi,he⟩
      cases he
      rw [heq i (List.mem_range.mp hi), Int.mul_zero]
      omega
  have hl : lin (lhs c) z =
      (2*(c.den : Int))*lin M z - (c.bound : Int)*lin N z := by
    unfold lhs lin
    rw [linOn_sub, linOn_scale, linOn_scale]
  rw [hl] at hm
  have h1 : (c.bound : Int) * lin N z ≤ (2*(c.den : Int))*lin M z := by omega
  have h2 : (4*(c.den : Int))*lin N z ≤ (5*(c.bound : Int))*lin N z :=
    Int.mul_le_mul_of_nonneg_right (by exact_mod_cast ok.1.1.2) hN
  have h3 := Int.mul_le_mul_of_nonneg_left h1 (show (0:Int) ≤ 5 by decide)
  have h4 : (c.den : Int) * (2 * lin N z) ≤ (c.den : Int) * (5 * lin M z) := by
    have h5 : 4*((c.den : Int)*lin N z) ≤ 10*((c.den : Int)*lin M z) := calc
      4*((c.den : Int)*lin N z) = (4*(c.den : Int))*lin N z := (Int.mul_assoc _ _ _).symm
      _ ≤ (5*(c.bound : Int))*lin N z := h2
      _ = 5*((c.bound : Int)*lin N z) := Int.mul_assoc _ _ _
      _ ≤ 5*(2*(c.den : Int)*lin M z) := h3
      _ = 10*((c.den : Int)*lin M z) := by rw [Int.mul_assoc 2]; omega
    calc
      (c.den : Int)*(2*lin N z) = 2*((c.den : Int)*lin N z) := by
        rw [← Int.mul_assoc, Int.mul_comm (c.den : Int) 2, Int.mul_assoc]
      _ ≤ 5*((c.den : Int)*lin M z) := by omega
      _ = (c.den : Int)*(5*lin M z) := by
        rw [← Int.mul_assoc, Int.mul_comm 5 (c.den : Int), Int.mul_assoc]
  exact Int.le_of_mul_le_mul_left h4 (by exact_mod_cast ok.1.1.1)


def ValidTree (path : List Nat) : Tree → Prop
  | .leaf idx => match certs[idx]? with
    | none => False
    | some c => certOK path c = true
  | .branch cut l r => (0 < cut ∧ cut < full) ∧
    ValidTree (cut::path) l ∧ ValidTree ((full-cut)::path) r
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked0 : ValidTree [31854, 32197, 32454, 23662, 30690, 30073] (.leaf 0) := by
  change certOK [31854, 32197, 32454, 23662, 30690, 30073] (decodeCert "BeBMAeAeAiAiADALAJAGAMADAYABAhABAkACAtADAwAFBCAJB1ADB7AEB+ACCEAICKADCNADCQAFCZAFCiAGClAICuAEBYAaBhAEBnAEB3AK") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked1 : ValidTree [913, 32197, 32454, 23662, 30690, 30073] (.leaf 1) := by
  change certOK [913, 32197, 32454, 23662, 30690, 30073] (decodeCert "BeBMAeAeAiAiADALAJAGAMAHAYABAkADAwAEAzADBCAJBRABB1ACB7AEB+ACCEAICNADCQAFCTAECZAFCiAGClAIBYAaBhAEBnAEA1ACB3AE") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked2 : ValidTree [31854, 570, 32454, 23662, 30690, 30073] (.leaf 2) := by
  change certOK [31854, 570, 32454, 23662, 30690, 30073] (decodeCert "AvAmAQAQAQAQADAFAJADAMABAYADAhABAkABAnACAwABBCAFBRABByACB1ABB+ACCEAECKACCNACCQACCiACClAECuACBYANBbABBeABBhABBnABB3AC") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked3 : ValidTree [913, 570, 32454, 23662, 30690, 30073] (.leaf 3) := by
  change certOK [913, 570, 32454, 23662, 30690, 30073] (decodeCert "FyEsB8B8B8B8ADAzAJALAMAIAYALAkASAnASAzASBCAzBRASB7AFB+AMCEAkCNAZCQAZCiAJClAkCuAFCxADBYB2BbACBeACBhACBnACBlAGB3Ay") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked4 : ValidTree [31854, 32197, 313, 23662, 30690, 30073] (.leaf 4) := by
  change certOK [31854, 32197, 313, 23662, 30690, 30073] (decodeCert "AvAmAQAQAQAQADAFAJADAMABAVAEAYABAkACAtADBCAFBRACB7ACB+ACCEAECKACCNACCQACCZACCiACCuACBYANBbABBeABBhABBnAB") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked5 : ValidTree [913, 32197, 313, 23662, 30690, 30073] (.leaf 5) := by
  change certOK [913, 32197, 313, 23662, 30690, 30073] (decodeCert "IOGoCqCqDCDCADBDAJAeAMARAVAmAYAFAkANAtAeAwAYAzANBCA3BRABB1AMB7AQB+AQCEAmCNAZCQATCZAZCfASCiAWCuAiBYCSBhAYBnAYBtAIBlAa") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked6 : ValidTree [31854, 570, 313, 23662, 30690, 30073] (.leaf 6) := by
  change certOK [31854, 570, 313, 23662, 30690, 30073] (decodeCert "GaFKCQCQCOCOADAxAJAWAMAIAVAbAYAWAhACAkAMAnANAtAWBCAyBRANByANB1ABB+AWCEAbCKAOCNAZCQAJCfASCiAFCrADCuAcBYCMBbACBeACBtAS") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked7 : ValidTree [913, 570, 313, 23662, 30690, 30073] (.leaf 7) := by
  change certOK [913, 570, 313, 23662, 30690, 30073] (decodeCert "FSEQB2B2B2B2ADA0AJATAMAHAVAWAYAHAkALAnALAtAHAzALBCA0BRALB7ALB+AGCEAWCNAUCQAfCfADCiARCrAOBYB2BtAQCGAY") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked8 : ValidTree [31854, 32197, 32454, 9105, 30690, 30073] (.leaf 8) := by
  change certOK [31854, 32197, 32454, 9105, 30690, 30073] (decodeCert "BeBMAiAiAeAeADAJAJAGAMAFAYADAhAEAkABBCALBRADB1ACB7AEB+AGCEAICKAFCNAFCQADCTAECZADCiACClAIBYAaBbAEBeAEBWAIB3AE") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked9 : ValidTree [913, 32197, 32454, 9105, 30690, 30073] (.leaf 9) := by
  change certOK [913, 32197, 32454, 9105, 30690, 30073] (decodeCert "BeBMAeAeAiAiADALAJAGAMAHAYABAkADAwAEAzADBCAJBRABB1ACB7AEB+ACCEAICNADCQAFCTAECZAFCiAGClAIBYAaBhAEBnAEBWACB3AE") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked10 : ValidTree [31854, 570, 32454, 9105, 30690, 30073] (.leaf 10) := by
  change certOK [31854, 570, 32454, 9105, 30690, 30073] (decodeCert "C5CWA+A+A+A+ADAYAJAHAMAEAYAHAkAJAnAJBCAYBRAJByADB7ABB+AGCEASCKAJCNALCQALCiAGClASCuAEBYA7BbABBeABBhABBnABBWAMB3AW") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked11 : ValidTree [913, 570, 32454, 9105, 30690, 30073] (.leaf 11) := by
  change certOK [913, 570, 32454, 9105, 30690, 30073] (decodeCert "C5CWA+A+A+A+ADAbAJAEAMAEAYAEAkAJAnAJAzAJBCAbBRAJB7ABB+AGCEASCNAOCQALCfADCiADClASCuAEBYA7BbABBeABBhABBnABB3Ac") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked12 : ValidTree [32232, 30055, 313, 9105, 30690, 30073] (.leaf 12) := by
  change certOK [32232, 30055, 313, 9105, 30690, 30073] (decodeCert "CTB2A0A0A0A0ADAPAJALAMAHAVAIAYAHAkAEAtALBCAPBRAEBvAEB7ACB+AKCEAICNAMCQAECcAECfAICiACCuAKBYAZBbAJBeAJBhAJBnAJ") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked13 : ValidTree [535, 30055, 313, 9105, 30690, 30073] (.leaf 13) := by
  change certOK [535, 30055, 313, 9105, 30690, 30073] (decodeCert "FSEQB2B2B2B2ADAdAJATAMASAVAWAYASAeALAkALAtATBCApBRALBvALB7AOB+ADCEAWCNARCQAWCiAUCrARCuAJBYBGBbAQBeAQBhAQBnAQBxAC") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked14 : ValidTree [32232, 2712, 313, 9105, 30690, 30073] (.leaf 14) := by
  change certOK [32232, 2712, 313, 9105, 30690, 30073] (decodeCert "FSEQB2B2B2B2ADArAJAQAMASAVAWAYASAhADAkAIAtAQAwADBCAeBOALBRAIB1ADB7AIB+AUCEAWCNAXCQAQCcALCfAUCuAPBYB2BtAQBQAE") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked15 : ValidTree [535, 2712, 313, 9105, 30690, 30073] (.leaf 15) := by
  change certOK [535, 2712, 313, 9105, 30690, 30073] (decodeCert "FSEQB2B2B2B2ADApAJATAMASAVAWAYASAeALAkALAtAHBCApBOALBRALB7ALB+AGCEAWCNAUCQAfCfADCiARCrAOBYB2BtAQCGAY") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked16 : ValidTree [32472, 32232, 2077, 30073] (.leaf 16) := by
  change certOK [32472, 32232, 2077, 30073] (decodeCert "FPEOB0B0B0B0ADAdAJARAMAdAYAdAtAdA8AMA/AMBCAFBRAMByAIB1AMB7AWB+AKCBAKCQASCcAYCfAQCoAYCrAKCxACBYBNBbANBeANBhANBnAN") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked17 : ValidTree [295, 32232, 2077, 30073] (.leaf 17) := by
  change certOK [295, 32232, 2077, 30073] (decodeCert "FSEQB2B2B2B2ADATAJAeAMASASAWAYASAtA3A8ALA/ALBCAEBRALB1ALB7AfB+AXCQADCcAWCfAUCrAICuARBYB2BtAQA+AcCeAe") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked18 : ValidTree [32472, 535, 2077, 30073] (.leaf 18) := by
  change certOK [32472, 535, 2077, 30073] (decodeCert "FSEQB2B2B2B2ADATAJAHAMAoAYAoAeAWAtATA8ALA/ALBCATBRALByARB1ALCBAWCNAOCQAICfAPCoAWCrAJCuAMCxAFBYBGBbAQBeAQBhAQBnAQB3AC") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked19 : ValidTree [295, 535, 2077, 30073] (.leaf 19) := by
  change certOK [295, 535, 2077, 30073] (decodeCert "FSEQB2B2B2B2ADATAJAHAMASASAWAYASAeAWAtApA8ALA/ALBCApBRALB1ALB7ARCNAOCQADCfAUCrAfCuARBYB2BtAQB3Au") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked20 : ValidTree [30690, 32472, 32232, 30295, 2694] (.leaf 20) := by
  change certOK [30690, 32472, 32232, 30295, 2694] (decodeCert "BeBMAiAeAeAiADAGAJAHAMALAYAJAtABA/ADBIAEBLADBRABByADB4ACB+AECBAFCEAFCNAECQAGCcAICfACCoAIBYAaBeAEBhAEBNACB6AE") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked21 : ValidTree [2077, 32472, 32232, 30295, 2694] (.leaf 21) := by
  change certOK [2077, 32472, 32232, 30295, 2694] (decodeCert "C5CWA+A+A+A+ADAEAJAEAMAbAYAbAtAEA8AJA/AJBLAJBRAJByALCBAOCNAECQAGCcASCfADCoASCrABCxADBYA7BbABBeABBhABBnABB6Ac") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked22 : ValidTree [30690, 26594, 295, 32232, 30295, 2694] (.leaf 22) := by
  change certOK [30690, 26594, 295, 32232, 30295, 2694] (decodeCert "C5CWA+A+A+A+AJASAMANASASAYANAtAJA5AJBCAEBIAJBLAJB4AJB+AMCEAJCNAPCQABCcASCfAECiACCrADCuAFBYA7BbABBeABBhABBnABB6AI") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked23 : ValidTree [2077, 26594, 295, 32232, 30295, 2694] (.leaf 23) := by
  change certOK [2077, 26594, 295, 32232, 30295, 2694] (decodeCert "C5CWA+A+A+A+AJASAMANASASAYANAtASA5AEA8AJA/AFBIAEBLAJBRAFB4AEB7AIB+ANCNAHCcASCfAFCiABCrACCuAGBYA7BbABBeABBhABBnABB6ALCeAL") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked24 : ValidTree [30690, 6173, 295, 32232, 30295, 2694] (.leaf 24) := by
  change certOK [30690, 6173, 295, 32232, 30295, 2694] (decodeCert "C5CWA+A+A+A+AJASAMANASASAYANAtAJA5AJBCAEBIAJBLAJB4AJB7AEB+AICEAJCNALCQAFCcASCiAGCrAHCuABBYA7BbABBeABBhABBnABB6AI") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked25 : ValidTree [2077, 6173, 295, 32232, 30295, 2694] (.leaf 25) := by
  change certOK [2077, 6173, 295, 32232, 30295, 2694] (decodeCert "EoDwBiBiBkBkAJAcAMAVAPABASAdAYAVAqABAtAcA5AGA8APA/AIBIAFBLAPBRAJB4AGB7AUB+AMCNADCQAICcAdCiAKCrALCuACBYBgBhACBnACB6AUCeAS") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked26 : ValidTree [30690, 32472, 535, 30295, 2694] (.leaf 26) := by
  change certOK [30690, 32472, 535, 30295, 2694] (decodeCert "GaFKCQCOCOCQADAWAJAWAMAyAYAxAeAbAtAIA/ANBCAWBIACBLANBRAMByAbB4ABCBAUCEAOCNAKCQARCTAICfAKCiANCoAbCrASBYCMBeACBhACBtAS") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked27 : ValidTree [2077, 32472, 535, 30295, 2694] (.leaf 27) := by
  change certOK [2077, 32472, 535, 30295, 2694] (decodeCert "FSEQB2B2B2B2ADATAJAHAMA0AYA0AeAWAtAHA8ALA/ALBCAHBLALBRALByAUCBAfCNALCQARCTADCfAGCoAWCxAOBYB2BtAQCqAY") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked28 : ValidTree [30690, 295, 535, 30295, 2694] (.leaf 28) := by
  change certOK [30690, 295, 535, 30295, 2694] (decodeCert "BIA6AaAYAYAaAJAFAMAIASAFAYAHAeAFAtABA5ABA/ABBCAHBIADBLACByADB4ACCEADCNADCQABCTAECiADCrAHBYAQBbACBeAEBhAEBnACB6AECGAC") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked29 : ValidTree [2077, 295, 535, 30295, 2694] (.leaf 29) := by
  change certOK [2077, 295, 535, 30295, 2694] (decodeCert "MwKOEWEwEwEWAJAnAMBkASAnAYBxAeAnAtAnA5AaA8ANBCBKBLAaBRANByAkB4ANB7AQCBARCNAiCTAvCfADCiAdCrA4CxApBYD8BbAaBnAaBtAsB6BG") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked30 : ValidTree [30690, 32197, 32472, 31854, 2472, 2694] (.leaf 30) := by
  change certOK [30690, 32197, 32472, 31854, 2472, 2694] (decodeCert "BYBIAeAeAeAeADAGAJALAMAEAYAEAtAEBCABBFAFBLAFByADB7ADB+AECBACCEAFCKAFCQAFCTABCZAFCiAGCoAFBYAYBbACBeACBhACBnACCGAE") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked31 : ValidTree [2077, 32197, 32472, 31854, 2472, 2694] (.leaf 31) := by
  change certOK [2077, 32197, 32472, 31854, 2472, 2694] (decodeCert "DXCuBMBMBMBMADALAJATAMATAYATAtATA8AIBCADBFAIBLAIByACB7AQB+AMCBAGCKAICQAICTAKCZAICiAECoAICxAOBYAlBbANBeANBhANBnAN") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked32 : ValidTree [570, 32472, 31854, 2472, 2694] (.leaf 32) := by
  change certOK [570, 32472, 31854, 2472, 2694] (decodeCert "AUAQAIAGAIAGAAABADABAJABAMABAYACAnABAtACA2ABBFABBLABByABB7ABB+ABCKABCQABCTABCoABCxABBYAEBbACBhAC") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked33 : ValidTree [32197, 295, 31854, 2472, 2694] (.leaf 33) := by
  change certOK [32197, 295, 31854, 2472, 2694] (decodeCert "AUAQAIAGAIAGAAABAJACAMABASABAYABAtADA2ABBFABBLABByABB7ABB+ABCKABCTABCZABCiABCuABBYAEBbACBhAC") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked34 : ValidTree [570, 295, 31854, 2472, 2694] (.leaf 34) := by
  change certOK [570, 295, 31854, 2472, 2694] (decodeCert "AUAQAIAGAIAGAAABAJACASABAYACAnABAtADA2ABBFABBLABByACB+ABCKABCiABCuACBYAEBbACBhACCMAC") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked35 : ValidTree [32472, 32408, 30690, 913, 2472, 2694] (.leaf 35) := by
  change certOK [32472, 32408, 30690, 913, 2472, 2694] (decodeCert "AUAQAGAIAIAGADACAGABAJABAMABAYACAbABAzABBCABBFABBLABByABCBABCEABCNABCQABCfABCiABCoABBYAEBbACBnAC") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked36 : ValidTree [295, 32408, 30690, 913, 2472, 2694] (.leaf 36) := by
  change certOK [295, 32408, 30690, 913, 2472, 2694] (decodeCert "AUAQAGAIAIAGADACAGABAJACASABAYABAbABAzABBCACBFABBLABB+ABCEABCNACCQABCfABCiABBYAEBbACBnACCGAC") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked37 : ValidTree [32472, 359, 30690, 913, 2472, 2694] (.leaf 37) := by
  change certOK [32472, 359, 30690, 913, 2472, 2694] (decodeCert "AUAQAGAIAIAGADACAGABAJABAMABAYACAbABAzABBCABBFABBLABByABB+ABCEABCNABCTABCfACCoABBYAEBbACBnAC") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked38 : ValidTree [295, 359, 30690, 913, 2472, 2694] (.leaf 38) := by
  change certOK [295, 359, 30690, 913, 2472, 2694] (decodeCert "AUAQAGAIAIAGADACAGABAJACASABAYABAbABAzABBCACBFABBLABB+ABCEABCNACCQABCfABCiABBYAEBbACBnACCGAC") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked39 : ValidTree [32472, 32408, 2077, 913, 2472, 2694] (.leaf 39) := by
  change certOK [32472, 32408, 2077, 913, 2472, 2694] (decodeCert "AUAQAGAIAIAGADACAGABAMACAYADAbABAzABA8ABBFABBLABByACCBABCTABCfACCoABBYAEBbACBnACCqAC") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked40 : ValidTree [32197, 295, 32408, 2077, 913, 2472, 2694] (.leaf 40) := by
  change certOK [32197, 295, 32408, 2077, 913, 2472, 2694] (decodeCert "DsDABSBSBSBSADADAJAbAMAbASALAYADAtAbAzALA8ALBCADBFALBLALB7ASB+AGCBAMCTAMCZALCiASCuAGBYBSBtAKCbAa") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked41 : ValidTree [570, 295, 32408, 2077, 913, 2472, 2694] (.leaf 41) := by
  change certOK [570, 295, 32408, 2077, 913, 2472, 2694] (decodeCert "A8AwAWAWAWAWADAFAJAFAMAFASABAYAFAnABAtAFAzABA8ABBCAFBFABBLABByAEB7ACB+ACCTAECfAECiACCrAECuACBYAWBtAG") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked42 : ValidTree [32472, 359, 2077, 913, 2472, 2694] (.leaf 42) := by
  change certOK [32472, 359, 2077, 913, 2472, 2694] (decodeCert "AUAQAGAIAIAGADACAGABAMACAYADAbABAzABA8ABBFABBLABByACCBABCTABCfACCoABBYAEBbACBnACCqAC") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked43 : ValidTree [32197, 28101, 32133, 295, 359, 2077, 913, 2472, 2694] (.leaf 43) := by
  change certOK [32197, 28101, 32133, 295, 359, 2077, 913, 2472, 2694] (decodeCert "DsDABSBSBSBSADADAJAbAMAbASALAYADAtAbAzALA8ALBCADBFALBLALB7ASB+AGCBAMCTAMCZALCiASCuAGBYBSBtAKCbAa") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked44 : ValidTree [570, 28101, 32133, 295, 359, 2077, 913, 2472, 2694] (.leaf 44) := by
  change certOK [570, 28101, 32133, 295, 359, 2077, 913, 2472, 2694] (decodeCert "AoAgAOAOAOAOADABAJAFAMAFASABAYABAnABAtAFAzABA8ABBCABBFABBLABB7ACB+ACCBAECHAECiACCuACBYAKBeAEBtACBrAECYAE") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked45 : ValidTree [32197, 4666, 32133, 295, 359, 2077, 913, 2472, 2694] (.leaf 45) := by
  change certOK [32197, 4666, 32133, 295, 359, 2077, 913, 2472, 2694] (decodeCert "DsDABSBSBSBSADADAJAbAMAbASALAYADAtAbAzALA8ALBCADBFALBLALB7ASB+AGCBAMCTAMCZALCiASCuAGBYA0BbAKBeAKBhAKBnAKCbAa") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked46 : ValidTree [570, 4666, 32133, 295, 359, 2077, 913, 2472, 2694] (.leaf 46) := by
  change certOK [570, 4666, 32133, 295, 359, 2077, 913, 2472, 2694] (decodeCert "A8AwAWAWAWAWADAFAJAFAMAFASABAYAFAnABAtAFAzABA8ABBCAFBFABBLABByAEB7ACCBACCQACCTACCfACCiAECrAECuACBYAWBtAG") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked47 : ValidTree [32197, 634, 295, 359, 2077, 913, 2472, 2694] (.leaf 47) := by
  change certOK [32197, 634, 295, 359, 2077, 913, 2472, 2694] (decodeCert "DsDABSBSBSBSADADAJAbAMAbASALAYADAtAbAzALA8ALBCADBFALBLALB7ASB+AGCBAMCTAMCZALCiASCuAGBYBSBtAKCbAa") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked48 : ValidTree [570, 634, 295, 359, 2077, 913, 2472, 2694] (.leaf 48) := by
  change certOK [570, 634, 295, 359, 2077, 913, 2472, 2694] (decodeCert "A8AwAWAWAWAWADAFAJAFAMAFASABAYAFAnABAtAFAzABA8ABBCAFBFABBLABByAEB7ACCBACCQACCTACCfACCiAECrAECuACBYAEBbAGBeAGBhAGBnAG") = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem tree_checked : ValidTree [] tree :=
  ⟨by decide, ⟨by decide, ⟨by decide, ⟨by decide, ⟨by decide, ⟨by decide, ⟨by decide, ⟨by decide, checked48, checked47⟩, ⟨by decide, ⟨by decide, checked46, checked45⟩, ⟨by decide, checked44, checked43⟩⟩⟩, checked42⟩, ⟨by decide, ⟨by decide, checked41, checked40⟩, checked39⟩⟩, ⟨by decide, ⟨by decide, checked38, checked37⟩, ⟨by decide, checked36, checked35⟩⟩⟩, ⟨by decide, ⟨by decide, checked34, checked33⟩, ⟨by decide, checked32, ⟨by decide, checked31, checked30⟩⟩⟩⟩, ⟨by decide, ⟨by decide, ⟨by decide, checked29, checked28⟩, ⟨by decide, checked27, checked26⟩⟩, ⟨by decide, ⟨by decide, ⟨by decide, checked25, checked24⟩, ⟨by decide, checked23, checked22⟩⟩, ⟨by decide, checked21, checked20⟩⟩⟩⟩, ⟨by decide, ⟨by decide, ⟨by decide, checked19, checked18⟩, ⟨by decide, checked17, checked16⟩⟩, ⟨by decide, ⟨by decide, ⟨by decide, ⟨by decide, checked15, checked14⟩, ⟨by decide, checked13, checked12⟩⟩, ⟨by decide, ⟨by decide, checked11, checked10⟩, ⟨by decide, checked9, checked8⟩⟩⟩, ⟨by decide, ⟨by decide, ⟨by decide, checked7, checked6⟩, ⟨by decide, checked5, checked4⟩⟩, ⟨by decide, ⟨by decide, checked3, checked2⟩, ⟨by decide, checked1, checked0⟩⟩⟩⟩⟩⟩

theorem tree_sound (t : Tree) (path : List Nat) (z : Var → Int)
    (admissible : Nat → Prop)
    (ok : ValidTree path t)
    (hpath : ∀ s ∈ path, admissible s)
    (hknown : ∀ s, known s = true → admissible s)
    (hside : ∀ s, 0 < s → s < full → admissible s ∨ admissible (full-s))
    (hrow : ∀ s, admissible s → ∀ k < 3, 0 ≤ lin (row k s) z)
    (hz : ∀ v ∈ vars, 0 ≤ z v)
    (heq : ∀ i < 4, lin (tightRow i) z = 0)
    (hN : 0 ≤ lin N z) :
    2 * lin N z ≤ 5 * lin M z := by
  induction t generalizing path with
  | leaf idx =>
    unfold ValidTree at ok
    split at ok
    · contradiction
    · rename_i c hget
      apply cert_sound path c z ok hz _ heq hN
      intro tm ht
      have ok' := ok
      simp only [certOK, Bool.and_eq_true, decide_eq_true_eq] at ok'
      have htOK : termOK path tm = true := List.all_eq_true.mp ok'.1.2 tm ht
      simp only [termOK, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at htOK
      apply hrow tm.cut _ tm.kind htOK.1.1
      rcases htOK.2 with hk | hp
      · exact hknown tm.cut hk
      · exact hpath tm.cut (List.contains_iff_mem.mp hp)
  | branch s l r ihl ihr =>
    simp only [ValidTree] at ok
    rcases hside s ok.1.1 ok.1.2 with hs | hs
    · exact ihl (s::path) ok.2.1 (fun a ha => by
        rcases List.mem_cons.mp ha with h | h
        · simpa [h] using hs
        · exact hpath a h)
    · exact ihr ((full-s)::path) ok.2.2 (fun a ha => by
        rcases List.mem_cons.mp ha with h | h
        · simpa [h] using hs
        · exact hpath a h)

theorem four_mask_model (z : Var → Int) (admissible : Nat → Prop)
    (hknown : ∀ s, known s = true → admissible s)
    (hside : ∀ s, 0 < s → s < full → admissible s ∨ admissible (full-s))
    (hrow : ∀ s, admissible s → ∀ k < 3, 0 ≤ lin (row k s) z)
    (hz : ∀ v ∈ vars, 0 ≤ z v)
    (heq : ∀ i < 4, lin (tightRow i) z = 0)
    (hN : 0 ≤ lin N z) :
    2 * lin N z ≤ 5 * lin M z :=
  tree_sound tree [] z admissible tree_checked (by simp) hknown hside hrow hz heq hN

#print axioms tree_checked
#print axioms four_mask_model
#print axioms tree_shape
#print axioms all_leaves
#print axioms cert_sound
end CheegerFourSharpDirector
