import Std
namespace VectorTrades29
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 32768

def labels (n : Nat) : List Int := (List.range n).map Int.ofNat
def shift (n : Nat) : Int := Int.ofNat (n/2)
def literal (p : List Int) : Prop :=
  p.Perm (labels p.length) ∧
  (List.zipWith (· + ·) (labels p.length) p).Perm ((labels p.length).map (· + shift p.length))
instance (p : List Int) : Decidable (literal p) := by
  unfold literal
  infer_instance
def trade (i : Nat) (p : List Int) : List Int :=
  p.zipIdx |>.map (fun (x,j) => x + if j == i || j == i+2 then 1 else if j == i+1 then -2 else 0)
def witnessTable : List (Nat × List Int) := [
  (1, [4, 7, 8, 6, 1, 2, 0, 5, 3]), -- n=9
  (2, [5, 3, 7, 8, 6, 1, 2, 0, 4]), -- n=9
  (2, [5, 6, 9, 10, 8, 1, 2, 3, 7, 0, 4]), -- n=11
  (1, [6, 11, 12, 10, 4, 2, 5, 9, 1, 8, 0, 7, 3]), -- n=13
  (4, [6, 7, 5, 8, 11, 12, 10, 2, 4, 9, 0, 3, 1]), -- n=13
  (1, [7, 13, 14, 12, 6, 4, 2, 5, 10, 11, 1, 8, 9, 0, 3]), -- n=15
  (2, [7, 8, 13, 14, 12, 3, 4, 5, 10, 2, 11, 9, 1, 6, 0]), -- n=15
  (4, [7, 8, 10, 5, 13, 14, 12, 9, 2, 4, 11, 0, 3, 1, 6]), -- n=15
  (5, [7, 8, 6, 9, 10, 13, 14, 12, 2, 4, 11, 0, 5, 3, 1]), -- n=15
  (2, [8, 9, 15, 16, 14, 11, 3, 4, 12, 5, 2, 13, 10, 0, 1, 6, 7]), -- n=17
  (1, [9, 17, 18, 16, 10, 5, 7, 4, 8, 14, 2, 13, 15, 12, 1, 11, 6, 0, 3]), -- n=19
  (4, [9, 10, 14, 7, 17, 18, 16, 13, 4, 5, 3, 6, 15, 12, 1, 11, 8, 2, 0]), -- n=19
  (1, [10, 19, 20, 18, 7, 11, 8, 5, 9, 4, 15, 16, 14, 17, 1, 13, 2, 12, 6, 0, 3]), -- n=21
  (2, [10, 11, 19, 20, 18, 15, 5, 7, 16, 8, 3, 14, 4, 17, 1, 12, 13, 2, 0, 9, 6]), -- n=21
  (4, [10, 11, 16, 8, 19, 20, 18, 15, 6, 7, 3, 4, 14, 17, 5, 13, 1, 12, 9, 2, 0]), -- n=21
  (5, [10, 11, 16, 8, 9, 19, 20, 18, 15, 13, 4, 5, 3, 17, 14, 6, 1, 12, 2, 0, 7]), -- n=21
  (7, [10, 11, 16, 8, 9, 12, 13, 19, 20, 18, 15, 3, 4, 17, 1, 14, 6, 7, 5, 2, 0]), -- n=21
  (8, [10, 11, 9, 12, 13, 16, 7, 15, 19, 20, 18, 14, 2, 17, 4, 1, 8, 3, 5, 0, 6]), -- n=21
  (2, [11, 12, 21, 22, 20, 17, 8, 5, 18, 10, 7, 16, 4, 2, 19, 3, 14, 15, 13, 1, 9, 0, 6]), -- n=23
  (1, [12, 23, 24, 22, 9, 13, 8, 10, 7, 11, 19, 5, 18, 20, 21, 4, 15, 17, 14, 2, 16, 1, 6, 0, 3]), -- n=25
  (4, [12, 13, 20, 10, 23, 24, 22, 19, 7, 9, 6, 8, 18, 4, 17, 21, 16, 3, 15, 5, 14, 0, 1, 2, 11]), -- n=25
  (7, [13, 14, 22, 11, 12, 15, 16, 25, 26, 24, 21, 10, 5, 6, 4, 20, 23, 8, 19, 17, 18, 9, 7, 0, 2, 3, 1]), -- n=27
  (8, [13, 14, 22, 11, 12, 15, 16, 21, 25, 26, 24, 20, 5, 6, 4, 8, 23, 9, 19, 17, 18, 0, 10, 7, 1, 2, 3]), -- n=27
]

theorem witnesses : ∀ w ∈ witnessTable, literal w.2 ∧ literal (trade w.1 w.2) := by
  have h : witnessTable.all (fun w => decide (literal w.2 ∧ literal (trade w.1 w.2))) = true := by decide
  intro w hw
  exact of_decide_eq_true (List.all_eq_true.mp h w hw)

-- All starts supplied by the Donovan--Grannell local block construction.
def starts (n b : Nat) : List Nat :=
  let q := (n-b)/(2*b)
  let L := b*q
  let s := (n-b)/2-L
  let a := (List.range (2*q)).map (·*b) ++ (List.range q).map (fun j => L+s+j*b) ++
    (List.range q).map (fun j => L+b+s+j*b)
  a ++ a.map (fun x => n-b-x)
def covered (n i b : Nat) : Bool :=
  decide (3*b ≤ n) && (starts n b).any (fun x => decide (x ≤ i ∧ i+2 < x+b))
def smallCheck (n : Nat) : Bool :=
  (List.range (n/2)).all fun i => covered n i 3 || covered n i 9 ||
    witnessTable.any (fun w => w.1 == i && w.2.length == n)
theorem smallCoverage : ([9,11,13,15,17,19,21,23,25,27,29,31] : List Nat).all smallCheck = true := by decide

theorem width_choice (n : Nat) (hn : 33 ≤ n) (ho : n%2=1) :
  ∃ b s : Nat, b%2=1 ∧ 11≤b ∧ s≤2 ∧ n=3*b+2*s ∧ b<n ∧ 9≤b-2 ∧
    3*b≤n ∧ n<5*b ∧ 3*(b-2)≤n ∧ n<5*(b-2) := by
  refine ⟨2*((n-3)/6)+1, ((n-3)%6)/2, ?_⟩
  omega

theorem cover_large (b s i : Nat) (hb : 11≤b) (hs : s≤2) (hi : 2*i+3≤3*b+2*s) :
  i+2<b ∨ (b≤i ∧ i+2<2*b) ∨ (b-2≤i ∧ i+2<2*(b-2)) := by omega

-- Literal order-seven representations of the first three basis vectors.
def pA : List Int := [2,0,3,-3,-1,1,-2]
def pB : List Int := [3,0,2,-3,-2,1,-1]
def pC : List Int := [2,-1,3,-2,0,1,-3]
def pD : List Int := [3,0,-2,1,2,-3,-1]
def pE : List Int := [1,3,-2,0,2,-3,-1]
def pF : List Int := [3,-1,0,2,-3,1,-2]
def pG : List Int := [2,-1,3,0,-3,1,-2]
def pH : List Int := [3,-1,2,-2,1,-3,0]
def pJ : List Int := [1,-1,3,0,2,-3,-2]
def center (p : List Int) : List Int := p.map (· + 3)
def sub (p q : List Int) := List.zipWith (· - ·) p q
def add (p q : List Int) := List.zipWith (· + ·) p q
theorem seven_valid : ([pA,pB,pC,pD,pE,pF,pG,pH,pJ]).all (fun p => decide (literal (center p))) = true := by decide
theorem seven_0 : add (add (sub pA pB) (sub pA pC)) (sub pD pE) = [1,-2,1,0,0,0,0] := by decide
theorem seven_1 : add (add (sub pA pB) (sub pA pC)) (sub pF pG) = [0,1,-2,1,0,0,0] := by decide
theorem seven_2 : add (add (sub pA pB) (sub pA pB)) (sub pH pJ) = [0,0,1,-2,1,0,0] := by decide


-- Complete finite enumeration with pruning justified for every actual permutation.
def search : List Int → List Int → List Int → List (List Int)
  | [],_,_ => [[]]
  | r::rs,cs,ss => cs.flatMap (fun c => if ss.contains (r+c) then
      (search rs (cs.erase c) (ss.erase (r+c))).map (c::·) else [])

theorem search_complete {rs cs ss p : List Int} (hl : rs.length = p.length)
    (hc : p.Perm cs) (hs : (List.zipWith (· + ·) rs p).Perm ss) : p ∈ search rs cs ss := by
  induction rs generalizing cs ss p with
  | nil => cases p <;> simp_all [search]
  | cons r rs ih =>
    cases p with
    | nil => simp at hl
    | cons c p =>
      have hc' : c ∈ cs := hc.subset (by simp)
      have hs' : r+c ∈ ss := hs.subset (by simp)
      have hc'' := (hc.trans (List.perm_cons_erase hc')).cons_inv
      have hs'' := (hs.trans (List.perm_cons_erase hs')).cons_inv
      have ht := ih (by simpa using hl) hc'' hs''
      simp only [search,List.mem_flatMap]
      refine ⟨c,hc',?_⟩
      rw [List.contains_iff_mem.mpr hs',ite_eq_left rfl]
      exact List.mem_map.mpr ⟨p,ht,rfl⟩

def allAdd (n : Nat) := search (labels n) (labels n) ((labels n).map (· + shift n))
theorem allAdd_complete {n : Nat} {p : List Int} (hn : p.length = n) (hp : literal p) : p ∈ allAdd n := by
  have h := hp.1; have h' := hp.2
  rw [hn] at h h'
  exact search_complete (by simp [labels,hn]) h h'

theorem n7_count : (allAdd 7).length = 28 := by decide

def target (n i : Nat) : List Int := trade i (List.replicate n 0)
-- A linear separating map for the order-seven difference set.
def code : List Int → List Int → Int
  | w::ws, x::xs => w*x + code ws xs
  | _, _ => 0
def w7 : List Int := [1,7,49,343,2401,0,0]
def cd (p q : List Int) : Int := code w7 p - code w7 q
theorem code_sub {w p q : List Int} (h : p.length=q.length) : code w (sub p q) = code w p - code w q := by
  induction w generalizing p q with
  | nil => simp [code]
  | cons a w ih =>
    cases p with
    | nil => cases q <;> simp_all [code,sub]
    | cons x p => cases q with
      | nil => simp at h
      | cons y q =>
        simp only [List.length_cons,Nat.succ.injEq] at h
        simp only [sub,List.zipWith_cons_cons,code,Int.mul_sub]
        change a*x-a*y+code w (sub p q)=_
        rw [ih h]; omega

-- Proved-complete finite bitset certificate for the order-seven obstruction.
def permCodes : List Int := (allAdd 7).map (code w7)
def diffs (cs : List Int) : List Int := cs.flatMap (fun x => cs.map (x-·))
def idx (x : Int) : Nat := ((x+12435)%32768).toNat
def mask : List Int → Nat
  | [] => 0
  | d::ds => 2^(idx d) ||| mask ds

theorem mask_mem {d : Int} {ds : List Int} (h : d ∈ ds) : (mask ds).testBit (idx d) = true := by
  induction ds with
  | nil => simp at h
  | cons x xs ih =>
    simp only [List.mem_cons] at h
    rw [mask,Nat.testBit_or]
    rcases h with rfl | h
    · simp [Nat.testBit_two_pow_self]
    · simp [ih h]
def permCodeTable : List Int := [2334,12673,11798,1018,4259,12589,4722,13346,9349,2734,12786,13129,6612,12198,2273,7859,1342,1685,11737,5122,1125,9749,1882,10212,13453,2673,1798,12137]
def fixedMask : Nat := 0x40000000000000000000000000080000000000000000000000000100000000000000000000000000040000000000000000000000000080000000000000000000000000000000000000000000000000000040000800000000000000000000000001040000000000000000000040000080000000000000000000080000800000000000000000000000000040000000000000000000040000000000000000800000000000000400010000001000000000000000800000800000000000000000000800000040000800000000000000440080000000000000040040000000100000000000000080000000000000000000000010000000000000088000000000000840000000000000400000800000000000000400000000000000000000000000000000001000000000000000800000000000080000000000000040010080000000000008040000000000004000000000000000000000000000000000000000000000000000000000000000000001000000000000000800000000000000400000000000000000000000000000000000000000000000000020000000000000000100000000040000080000000000000040000000000000000000000000000000020000000000000000000000000000000000400000000000000000000000000800000000000000000000000400000000000000000000000000020400000000000000000060000000000000000000000000080000000000000000000000000000000000000008000000000000040000000000000400400000000000000200400000000000000000000000000000000000000000000000000800000000000000000000000000040040000000000000028040000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000800000000000000400000000000000000000000000000000000000000010000000000000000000000000020000000000000080000000000000040000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000010000000000000000000010000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000020200000000000000100000000240000000000000000000000000000000000000000000000000000020000000000000000000020000000000000010000000020000000000000004000000000000000000000000400000000000000000000000000020000000000000000000020000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000400000000000000200000000000040000000000000000000000000000008000000000000000000000000010000000000000040000000000000020000000000000000000000008000000000000000000800000000000000000000000009000000000000000000000000000000000000000100000000000000800000000000008000000000000000000018000000000000000000000000120000000000000000000000010000000000000000000000000000810000000000000000100800000000000080000000000010000000000000000000000000000000000000000200000000000000000000000000010010000000000000008010000010000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000a0000000000000010000000020000000000000000000000000000000000000000000800000000000000400000000001000002000000000800001000000002000000000000000000000000800000000000000400080000000000000040400000000100000000000000080000000000000000000000010000000000000088000000000000840000000000000400c00800000000000000400800001000000000000000000001040001000000000000000800000080000880000000000000040050880000000000008040000000000044000800000000000000000000000001000010000000000000000000010400000800001000000000000000800000000000000400000800001040000000000000000000040000400000000000000000000000000800110000000000010080000000000008850010000000000000008800008000000800000000000000400010400000000000000000000400000801000000000000000801801000000000000010800000000000088000000000000040000000000000000000000008000000000000004000000001010000000000000008001000000000000000800000000000000000000000200000000400000800000000200000400000000001000000000000000800000000000000000000000000000000000000000020000000040000000000000028000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000400000400800000000000000400400000000000000000000000000020000000000000000000000000000000000000000400000000000080000000000008040000000000000000408000000000000000000000000000400000000000000000000000240000000000000000000000000c00000000000000000000800000000000008000000000000040000000000000000000000000000000000000004800000000000000000000000008000000000000000000800000000000000000000000200000000000000100000000000000400000000000000000000000000800000000000000000000000000000100000000000020000000000000010000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000200000000000000000000200000000000000000000000000010000000000000000000000001000000000000000200000000400000000000000200000000000000000000200000000000000000000000000000000000000000000000000000120000000040000000000000020200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000400000000000000000000400000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000100000000000000080000000000000200000000000000000000000000400000000000000000000000000000000000000000010000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000100a000000000000001001000000000000000000000000000080000000000000000000000000000000000000000000000000100200000000000000100100000000000001000000000000008000000000000000000000000000000000000000800000000000000000000000003000000000000000000102000000000000000000000000000100000000000000000000000080000000000000000000000000100000000000000000000000000000000002000000000000000000000000000000001000000000000000800001000000000400000000000000002000000000000000000000000000000000000000000000000000100000000000000080000000000000040000000000000000000000000000000000000000000000000000000000000000000010000000000001008000000000000804001000000000000000800000000000080000000000000040000000000000000000000000000000000100000000000000080000100000000000001080000000000008800000000000004000000000000000000000000800000000000000400000001001000000000000000801100000000000000080001000000080000000000000000000080000080000000000000040000004000100000000000000080000000000000001000000000000000000001000000000000000000000000000080000800000000000000000000800001000000000000000000001040000000000000000000000000080001000000000000000000000000000000000000000000000000000000800000000000000000000000001000000000000000000000000000400000000000000000000000000800000000000000000000000001
theorem perm_code_table : permCodes = permCodeTable := by decide
theorem mask_table : mask (diffs permCodeTable) = fixedMask := by decide

theorem code_mem {p q : List Int} (hp : p.length=7) (hq : q.length=7) (ap : literal p) (aq : literal q) : cd p q ∈ diffs permCodeTable := by
  have h₁ : code w7 p ∈ permCodes := List.mem_map.mpr ⟨p,allAdd_complete hp ap,rfl⟩
  have h₂ : code w7 q ∈ permCodes := List.mem_map.mpr ⟨q,allAdd_complete hq aq,rfl⟩
  rw [perm_code_table] at h₁ h₂
  simp only [diffs,cd,List.mem_flatMap,List.mem_map]
  exact ⟨code w7 p,h₁,code w7 q,h₂,rfl⟩

def noComplement (i : Nat) : Bool := (diffs permCodeTable).all (fun d => !fixedMask.testBit (idx (code w7 (target 7 i) - d)))
theorem noShort0 : noComplement 0 = true := by decide
theorem noShort1 : noComplement 1 = true := by decide
theorem noShort2 : noComplement 2 = true := by decide
theorem noShort3 : noComplement 3 = true := by decide
theorem noShort4 : noComplement 4 = true := by decide
theorem noShort {i : Nat} (hi : i<5) : noComplement i = true := by
  have h : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 := by omega
  rcases h with rfl|rfl|rfl|rfl|rfl
  exact noShort0
  exact noShort1
  exact noShort2
  exact noShort3
  exact noShort4

theorem n7_one_or_two_impossible {p q r s : List Int} {i : Nat} (hi : i<5)
    (hp : p.length=7) (hq : q.length=7) (hr : r.length=7) (hs : s.length=7)
    (ap : literal p) (aq : literal q) (ar : literal r) (as' : literal s) :
    code w7 (target 7 i) ≠ cd p q + cd r s := by
  have hx := List.all_eq_true.mp (noShort hi) (cd p q) (code_mem hp hq ap aq)
  intro h
  have he : code w7 (target 7 i) - cd p q = cd r s := by omega
  rw [he] at hx
  have hbit := mask_mem (code_mem hr hs ar as')
  rw [mask_table] at hbit
  rw [hbit] at hx
  contradiction


theorem code_add {w p q : List Int} (h : p.length=q.length) : code w (add p q) = code w p + code w q := by
  induction w generalizing p q with
  | nil => simp [code]
  | cons a w ih =>
    cases p with
    | nil => cases q <;> simp_all [code,add]
    | cons x p => cases q with
      | nil => simp at h
      | cons y q =>
        simp only [List.length_cons,Nat.succ.injEq] at h
        simp only [add,List.zipWith_cons_cons,code,Int.mul_add]
        change a*x+a*y+code w (add p q)=_
        rw [ih h]; omega

theorem n7_no_two_vectors {p q r s : List Int} {i : Nat} (hi : i<5)
    (hp : p.length=7) (hq : q.length=7) (hr : r.length=7) (hs : s.length=7)
    (ap : literal p) (aq : literal q) (ar : literal r) (as' : literal s) :
    target 7 i ≠ add (sub p q) (sub r s) := by
  intro h
  have he := congrArg (code w7) h
  have hl : (sub p q).length = (sub r s).length := by simp [sub,List.length_zipWith,hp,hq,hr,hs]
  rw [code_add hl,code_sub (hp.trans hq.symm),code_sub (hr.trans hs.symm)] at he
  exact n7_one_or_two_impossible hi hp hq hr hs ap aq ar as' he

#print axioms n7_no_two_vectors
#print axioms search_complete
#print axioms allAdd_complete
#print axioms n7_count
#print axioms perm_code_table
#print axioms mask_table
#print axioms n7_one_or_two_impossible

#print axioms witnesses
#print axioms smallCoverage
#print axioms width_choice
#print axioms cover_large
#print axioms seven_valid
#print axioms seven_0
#print axioms seven_1
#print axioms seven_2
-- Exact exceptional order five, in the same source-faithful ordinary labels.
def fiveTable : List (List Int) := [[2,3,4,0,1],[2,4,1,3,0],[3,1,4,2,0],[3,4,0,1,2],[4,1,3,0,2],[4,2,0,3,1]]
theorem five_enum : allAdd 5 = fiveTable := by decide
theorem five_only {p : List Int} (hp : p.length=5) (ha : literal p) : p ∈ fiveTable := by
  rw [←five_enum]; exact allAdd_complete hp ha

def coord5 (v : List Int) : List Int := [v[0]!,2*v[0]!+v[1]!,3*v[0]!+2*v[1]!+v[2]!]
def p05 : List Int := [2,3,4,0,1]
theorem five_coords : fiveTable.map (fun p => coord5 (sub p p05)) =
  [[0,0,0],[0,1,-1],[1,0,-1],[1,3,1],[2,2,1],[2,3,0]] := by decide
theorem five_span (c0 c1 c2 : Int) (h : (c0+c1+c2)%5=0) :
  ∃ a b g : Int, b+g=c0 ∧ a+3*g=c1 ∧ -a-b+g=c2 := by
  refine ⟨c1-3*((c0+c1+c2)/5), c0-(c0+c1+c2)/5, (c0+c1+c2)/5, ?_⟩
  omega
#print axioms five_enum
#print axioms five_only
#print axioms five_coords
#print axioms five_span
end VectorTrades29
