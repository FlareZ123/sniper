import LeafAllPowers26

/-! Literal square-free monomial exponent ideals, with the same masks and new
variable as Q3.10. An ordinary s-th power is s actual generator factors, not
an assumed packing oracle. All exponents are Nat, and Int arithmetic is only
used via the independently proved reduction in LeafAllPowers26. -/
namespace LeafLiteral26
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
abbrev Exp (n : Nat) := Fin n → Nat

def bitExp {n : Nat} (m : Nat) (j : Fin n) : Nat := if m.testBit j.val then 1 else 0

def divMask {n : Nat} (m : Nat) (a : Exp n) : Prop := ∀ j, bitExp m j <= a j

def GenIdeal {n : Nat} (G : List Nat) (a : Exp n) : Prop := ∃ g ∈ G, divMask g a

def PowIdeal {n : Nat} (G : List Nat) (s : Nat) (a : Exp n) : Prop :=
  ∃ l : List Nat, l.length = s ∧ (∀ g ∈ l, g ∈ G) ∧
    ∀ j, (l.map (fun g => bitExp g j)).sum <= a j

def inc {n : Nat} (a : Exp n) (j : Fin n) : Exp n := fun i => a i + if i=j then 1 else 0

def MaxSocle {n : Nat} (G : List Nat) (s : Nat) (a : Exp n) : Prop :=
  ¬ PowIdeal G s a ∧ ∀ j, PowIdeal G s (inc a j)

def e6 (a b c d e f : Nat) : Exp 6 := fun j => [a,b,c,d,e,f][j.val]!
def e7 (a b c d e f t : Nat) : Exp 7 := fun j => [a,b,c,d,e,f,t][j.val]!

def old (a : Exp 7) : Exp 6 := fun j => a j.castSucc

theorem forall6 (P : Fin 6 → Prop) :
    (∀ j, P j) ↔ P 0 ∧ P 1 ∧ P 2 ∧ P 3 ∧ P 4 ∧ P 5 := by
  simp [Fin.forall_fin_succ, Fin.forall_fin_zero]

theorem forall7 (P : Fin 7 → Prop) :
    (∀ j, P j) ↔ P 0 ∧ P 1 ∧ P 2 ∧ P 3 ∧ P 4 ∧ P 5 ∧ P 6 := by
  simp [Fin.forall_fin_succ, Fin.forall_fin_zero]

theorem e6_eta (a : Exp 6) : e6 (a 0) (a 1) (a 2) (a 3) (a 4) (a 5) = a := by
  funext j
  exact (forall6 (fun j => e6 (a 0) (a 1) (a 2) (a 3) (a 4) (a 5) j = a j)).mpr ⟨rfl,rfl,rfl,rfl,rfl,rfl⟩ j

theorem e7_eta (a : Exp 7) : e7 (a 0) (a 1) (a 2) (a 3) (a 4) (a 5) (a 6) = a := by
  funext j
  exact (forall7 (fun j => e7 (a 0) (a 1) (a 2) (a 3) (a 4) (a 5) (a 6) j = a j)).mpr ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩ j

inductive Gen | ad | bd | cd | ace | af | bcf | df
  deriving DecidableEq, BEq, Repr, ReflBEq, LawfulBEq
open Gen

def allG : List Gen := [ad,bd,cd,ace,af,bcf,df]
def maskI : Gen → Nat
  | ad => 9 | bd => 10 | cd => 12 | ace => 21 | af => 33 | bcf => 38 | df => 40
def maskL : Gen → Nat
  | bd => 74 | cd => 76 | g => maskI g

def I : List Nat := allG.map maskI
def B : List Nat := [ad,ace,af,bcf,df].map maskI
def L : List Nat := allG.map maskL

theorem literalMasks : I = [9,10,12,21,33,38,40] ∧
  B = [9,21,33,38,40] ∧ L = [9,74,76,21,33,38,40] := by decide

theorem allG_mem (g : Gen) : g ∈ allG := by cases g <;> simp [allG]

theorem allG_B (g : Gen) : g ∈ [ad,ace,af,bcf,df] ↔ g ≠ bd ∧ g ≠ cd := by cases g <;> simp [allG]

-- A factor list in a mapped generating set can be lifted to a factor list
-- of actual tags. No appeal to a cardinality approximation is made.
theorem liftList {α β : Type} (G : List α) (f : α → β) (l : List β)
    (h : ∀ b ∈ l, b ∈ G.map f) :
    ∃ k : List α, k.map f = l ∧ ∀ a ∈ k, a ∈ G := by
  induction l with
  | nil => exact ⟨[],rfl,by simp⟩
  | cons b l ih =>
    obtain ⟨a,ha,hfa⟩ := List.mem_map.mp (h b (by simp))
    obtain ⟨k,hk,hmem⟩ := ih (fun x hx => h x (by simp [hx]))
    refine ⟨a::k,by simp [hfa,hk],?_⟩
    intro x hx
    simp only [List.mem_cons] at hx
    rcases hx with rfl|hx
    · exact ha
    · exact hmem x hx

def TaggedPow {n : Nat} (G : List Gen) (m : Gen → Nat) (s : Nat) (a : Exp n) : Prop :=
  ∃ l : List Gen, l.length=s ∧ (∀ g ∈ l, g ∈ G) ∧
    ∀ j, (l.map (fun g => bitExp (m g) j)).sum <= a j

theorem tagged_iff {n : Nat} (G : List Gen) (m : Gen → Nat) (s : Nat) (a : Exp n) :
    PowIdeal (G.map m) s a ↔ TaggedPow G m s a := by
  constructor
  · rintro ⟨l,hlen,hmem,hdiv⟩
    obtain ⟨k,hk,hkg⟩ := liftList G m l hmem
    subst l
    refine ⟨k,by simpa using hlen,hkg,?_⟩
    intro j
    simpa [List.map_map,Function.comp_def] using hdiv j
  · rintro ⟨l,hlen,hmem,hdiv⟩
    refine ⟨l.map m,by simp [hlen],?_,?_⟩
    · intro g hg
      obtain ⟨k,hk,rfl⟩ := List.mem_map.mp hg
      exact List.mem_map.mpr ⟨k,hmem k hk,rfl⟩
    · intro j
      simpa [List.map_map,Function.comp_def] using hdiv j

@[simp] theorem bit_ad_0 : bitExp (maskI ad) (0 : Fin 6) = 1 := by decide
@[simp] theorem bit_ad_1 : bitExp (maskI ad) (1 : Fin 6) = 0 := by decide
@[simp] theorem bit_ad_2 : bitExp (maskI ad) (2 : Fin 6) = 0 := by decide
@[simp] theorem bit_ad_3 : bitExp (maskI ad) (3 : Fin 6) = 1 := by decide
@[simp] theorem bit_ad_4 : bitExp (maskI ad) (4 : Fin 6) = 0 := by decide
@[simp] theorem bit_ad_5 : bitExp (maskI ad) (5 : Fin 6) = 0 := by decide
@[simp] theorem bit_bd_0 : bitExp (maskI bd) (0 : Fin 6) = 0 := by decide
@[simp] theorem bit_bd_1 : bitExp (maskI bd) (1 : Fin 6) = 1 := by decide
@[simp] theorem bit_bd_2 : bitExp (maskI bd) (2 : Fin 6) = 0 := by decide
@[simp] theorem bit_bd_3 : bitExp (maskI bd) (3 : Fin 6) = 1 := by decide
@[simp] theorem bit_bd_4 : bitExp (maskI bd) (4 : Fin 6) = 0 := by decide
@[simp] theorem bit_bd_5 : bitExp (maskI bd) (5 : Fin 6) = 0 := by decide
@[simp] theorem bit_cd_0 : bitExp (maskI cd) (0 : Fin 6) = 0 := by decide
@[simp] theorem bit_cd_1 : bitExp (maskI cd) (1 : Fin 6) = 0 := by decide
@[simp] theorem bit_cd_2 : bitExp (maskI cd) (2 : Fin 6) = 1 := by decide
@[simp] theorem bit_cd_3 : bitExp (maskI cd) (3 : Fin 6) = 1 := by decide
@[simp] theorem bit_cd_4 : bitExp (maskI cd) (4 : Fin 6) = 0 := by decide
@[simp] theorem bit_cd_5 : bitExp (maskI cd) (5 : Fin 6) = 0 := by decide
@[simp] theorem bit_ace_0 : bitExp (maskI ace) (0 : Fin 6) = 1 := by decide
@[simp] theorem bit_ace_1 : bitExp (maskI ace) (1 : Fin 6) = 0 := by decide
@[simp] theorem bit_ace_2 : bitExp (maskI ace) (2 : Fin 6) = 1 := by decide
@[simp] theorem bit_ace_3 : bitExp (maskI ace) (3 : Fin 6) = 0 := by decide
@[simp] theorem bit_ace_4 : bitExp (maskI ace) (4 : Fin 6) = 1 := by decide
@[simp] theorem bit_ace_5 : bitExp (maskI ace) (5 : Fin 6) = 0 := by decide
@[simp] theorem bit_af_0 : bitExp (maskI af) (0 : Fin 6) = 1 := by decide
@[simp] theorem bit_af_1 : bitExp (maskI af) (1 : Fin 6) = 0 := by decide
@[simp] theorem bit_af_2 : bitExp (maskI af) (2 : Fin 6) = 0 := by decide
@[simp] theorem bit_af_3 : bitExp (maskI af) (3 : Fin 6) = 0 := by decide
@[simp] theorem bit_af_4 : bitExp (maskI af) (4 : Fin 6) = 0 := by decide
@[simp] theorem bit_af_5 : bitExp (maskI af) (5 : Fin 6) = 1 := by decide
@[simp] theorem bit_bcf_0 : bitExp (maskI bcf) (0 : Fin 6) = 0 := by decide
@[simp] theorem bit_bcf_1 : bitExp (maskI bcf) (1 : Fin 6) = 1 := by decide
@[simp] theorem bit_bcf_2 : bitExp (maskI bcf) (2 : Fin 6) = 1 := by decide
@[simp] theorem bit_bcf_3 : bitExp (maskI bcf) (3 : Fin 6) = 0 := by decide
@[simp] theorem bit_bcf_4 : bitExp (maskI bcf) (4 : Fin 6) = 0 := by decide
@[simp] theorem bit_bcf_5 : bitExp (maskI bcf) (5 : Fin 6) = 1 := by decide
@[simp] theorem bit_df_0 : bitExp (maskI df) (0 : Fin 6) = 0 := by decide
@[simp] theorem bit_df_1 : bitExp (maskI df) (1 : Fin 6) = 0 := by decide
@[simp] theorem bit_df_2 : bitExp (maskI df) (2 : Fin 6) = 0 := by decide
@[simp] theorem bit_df_3 : bitExp (maskI df) (3 : Fin 6) = 1 := by decide
@[simp] theorem bit_df_4 : bitExp (maskI df) (4 : Fin 6) = 0 := by decide
@[simp] theorem bit_df_5 : bitExp (maskI df) (5 : Fin 6) = 1 := by decide
@[simp] theorem newbit_ad : bitExp (maskL ad) (6 : Fin 7) = 0 := by decide
@[simp] theorem newbit_bd : bitExp (maskL bd) (6 : Fin 7) = 1 := by decide
@[simp] theorem newbit_cd : bitExp (maskL cd) (6 : Fin 7) = 1 := by decide
@[simp] theorem newbit_ace : bitExp (maskL ace) (6 : Fin 7) = 0 := by decide
@[simp] theorem newbit_af : bitExp (maskL af) (6 : Fin 7) = 0 := by decide
@[simp] theorem newbit_bcf : bitExp (maskL bcf) (6 : Fin 7) = 0 := by decide
@[simp] theorem newbit_df : bitExp (maskL df) (6 : Fin 7) = 0 := by decide

-- All seven counts and all seven literal exponent sums.
theorem counts (l : List Gen) :
    l.length = l.count ad+l.count bd+l.count cd+l.count ace+l.count af+l.count bcf+l.count df ∧
    (l.map (fun g => bitExp (maskI g) (0 : Fin 6))).sum = l.count ad+l.count ace+l.count af ∧
    (l.map (fun g => bitExp (maskI g) (1 : Fin 6))).sum = l.count bd+l.count bcf ∧
    (l.map (fun g => bitExp (maskI g) (2 : Fin 6))).sum = l.count cd+l.count ace+l.count bcf ∧
    (l.map (fun g => bitExp (maskI g) (3 : Fin 6))).sum = l.count ad+l.count bd+l.count cd+l.count df ∧
    (l.map (fun g => bitExp (maskI g) (4 : Fin 6))).sum = l.count ace ∧
    (l.map (fun g => bitExp (maskI g) (5 : Fin 6))).sum = l.count af+l.count bcf+l.count df := by
  induction l with
  | nil => decide
  | cons g l ih =>
    rcases ih with ⟨h0,h1,h2,h3,h4,h5,h6⟩
    cases g <;> simp [List.count_cons] <;> omega

theorem oldBits (g : Gen) (j : Fin 6) : bitExp (maskL g) j.castSucc = bitExp (maskI g) j := by
  cases g <;> revert j <;> decide

theorem newCount (l : List Gen) :
    (l.map (fun g => bitExp (maskL g) (6 : Fin 7))).sum = l.count bd+l.count cd := by
  induction l with
  | nil => decide
  | cons g l ih => cases g <;> simp [List.count_cons] <;> omega

def factors (i j k p m q l : Nat) : List Gen :=
  List.replicate i ad ++ List.replicate j bd ++ List.replicate k cd ++
  List.replicate p ace ++ List.replicate m af ++ List.replicate q bcf ++ List.replicate l df

theorem factorCounts (i j k p m q l : Nat) :
    (factors i j k p m q l).count ad = i ∧ (factors i j k p m q l).count bd = j ∧
    (factors i j k p m q l).count cd = k ∧ (factors i j k p m q l).count ace = p ∧
    (factors i j k p m q l).count af = m ∧ (factors i j k p m q l).count bcf = q ∧
    (factors i j k p m q l).count df = l := by
  simp [factors,List.count_append,List.count_replicate]

def NatExact (s t a b c d e f : Nat) : Prop :=
  ∃ i j k p m q l : Nat,
    s = i+j+k+p+m+q+l ∧ j+k <= t ∧
    i+p+m <= a ∧ j+q <= b ∧ k+p+q <= c ∧ i+j+k+l <= d ∧ p <= e ∧ m+q+l <= f

theorem natExact_iff (s t a b c d e f : Nat) :
    NatExact s t a b c d e f ↔ Leaf26.ExactMem s t a b c d e f := by
  constructor
  · rintro ⟨i,j,k,p,m,q,l,h0,h1,h2,h3,h4,h5,h6,h7⟩
    refine ⟨(i:Int),(j:Int),(k:Int),(p:Int),(m:Int),(q:Int),(l:Int),?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩ <;> omega
  · rintro ⟨i,j,k,p,m,q,l,hi,hj,hk,hp,hm,hq,hl,h0,h1,h2,h3,h4,h5,h6,h7⟩
    refine ⟨i.toNat,j.toNat,k.toNat,p.toNat,m.toNat,q.toNat,l.toNat,?_,?_,?_,?_,?_,?_,?_,?_⟩ <;> omega

theorem nat_mem (s t a b c d e f : Nat) :
    NatExact s t a b c d e f ↔ Leaf26.Mem s t a b c d e f :=
  (natExact_iff s t a b c d e f).trans (Leaf26.exact_iff_mem s t a b c d e f (by omega))

theorem oldSum (l : List Gen) (j : Fin 6) :
    (l.map (fun g => bitExp (maskL g) j.castSucc)).sum =
    (l.map (fun g => bitExp (maskI g) j)).sum := by
  simp only [oldBits]

theorem taggedL_iff (s t a b c d e f : Nat) :
    TaggedPow allG maskL s (e7 a b c d e f t) ↔ NatExact s t a b c d e f := by
  constructor
  · rintro ⟨ls,hlen,hmem,hdiv⟩
    obtain ⟨h0,h1,h2,h3,h4,h5,h6⟩ := counts ls
    have hb6 := newCount ls
    have hb0 := hdiv ((0 : Fin 6).castSucc)
    have hb1 := hdiv ((1 : Fin 6).castSucc)
    have hb2 := hdiv ((2 : Fin 6).castSucc)
    have hb3 := hdiv ((3 : Fin 6).castSucc)
    have hb4 := hdiv ((4 : Fin 6).castSucc)
    have hb5 := hdiv ((5 : Fin 6).castSucc)
    have hb7 := hdiv (6 : Fin 7)
    rw [oldSum,h1] at hb0
    rw [oldSum,h2] at hb1
    rw [oldSum,h3] at hb2
    rw [oldSum,h4] at hb3
    rw [oldSum,h5] at hb4
    rw [oldSum,h6] at hb5
    rw [hb6] at hb7
    exact ⟨ls.count ad,ls.count bd,ls.count cd,ls.count ace,ls.count af,ls.count bcf,ls.count df,
      hlen.symm.trans h0,hb7,hb0,hb1,hb2,hb3,hb4,hb5⟩
  · rintro ⟨i,j,k,p,m,q,l,h0,h1,h2,h3,h4,h5,h6,h7⟩
    let ls := factors i j k p m q l
    obtain ⟨c0,c1,c2,c3,c4,c5,c6⟩ := factorCounts i j k p m q l
    change ls.count ad = i at c0
    change ls.count bd = j at c1
    change ls.count cd = k at c2
    change ls.count ace = p at c3
    change ls.count af = m at c4
    change ls.count bcf = q at c5
    change ls.count df = l at c6
    obtain ⟨l0,l1,l2,l3,l4,l5,l6⟩ := counts ls
    have l7 := newCount ls
    simp only [c0,c1,c2,c3,c4,c5,c6] at l0 l1 l2 l3 l4 l5 l6 l7
    refine ⟨ls,l0.trans h0.symm,fun g _ => allG_mem g,?_⟩
    apply (forall7 (fun x => (ls.map (fun g => bitExp (maskL g) x)).sum <= e7 a b c d e f t x)).mpr
    constructor
    · change (ls.map (fun g => bitExp (maskL g) ((0:Fin 6).castSucc))).sum <= a
      rw [oldSum,l1]; exact h2
    constructor
    · change (ls.map (fun g => bitExp (maskL g) ((1:Fin 6).castSucc))).sum <= b
      rw [oldSum,l2]; exact h3
    constructor
    · change (ls.map (fun g => bitExp (maskL g) ((2:Fin 6).castSucc))).sum <= c
      rw [oldSum,l3]; exact h4
    constructor
    · change (ls.map (fun g => bitExp (maskL g) ((3:Fin 6).castSucc))).sum <= d
      rw [oldSum,l4]; exact h5
    constructor
    · change (ls.map (fun g => bitExp (maskL g) ((4:Fin 6).castSucc))).sum <= e
      rw [oldSum,l5]; exact h6
    constructor
    · change (ls.map (fun g => bitExp (maskL g) ((5:Fin 6).castSucc))).sum <= f
      rw [oldSum,l6]; exact h7
    · change (ls.map (fun g => bitExp (maskL g) (6:Fin 7))).sum <= t
      rw [l7]; exact h1

theorem L_iff (s t a b c d e f : Nat) :
    PowIdeal L s (e7 a b c d e f t) ↔ Leaf26.Mem s t a b c d e f :=
  (tagged_iff allG maskL s _).trans ((taggedL_iff s t a b c d e f).trans (nat_mem s t a b c d e f))

-- Pure endpoint membership is literally the same factor-list problem with
-- no y budget, or the unrestricted budget of one y per factor.
theorem taggedI_L (s t a b c d e f : Nat) (ht : s <= t) :
    TaggedPow allG maskI s (e6 a b c d e f) ↔ TaggedPow allG maskL s (e7 a b c d e f t) := by
  constructor
  · rintro ⟨ls,hlen,hmem,hdiv⟩
    refine ⟨ls,hlen,hmem,?_⟩
    apply (forall7 (fun x => (ls.map (fun g => bitExp (maskL g) x)).sum <= e7 a b c d e f t x)).mpr
    have hb (j : Fin 6) : (ls.map (fun g => bitExp (maskL g) j.castSucc)).sum <= e6 a b c d e f j := by
      rw [oldSum]; exact hdiv j
    have hlast : (ls.map (fun g => bitExp (maskL g) (6:Fin 7))).sum <= t := by
      rw [newCount]
      have h := (counts ls).1
      omega
    exact ⟨hb 0,hb 1,hb 2,hb 3,hb 4,hb 5,hlast⟩
  · rintro ⟨ls,hlen,hmem,hdiv⟩
    refine ⟨ls,hlen,hmem,?_⟩
    apply (forall6 (fun x => (ls.map (fun g => bitExp (maskI g) x)).sum <= e6 a b c d e f x)).mpr
    have hb (j : Fin 6) := hdiv j.castSucc
    simp only [oldSum] at hb
    exact ⟨hb 0,hb 1,hb 2,hb 3,hb 4,hb 5⟩

theorem taggedB_L (s a b c d e f : Nat) :
    TaggedPow [ad,ace,af,bcf,df] maskI s (e6 a b c d e f) ↔
    TaggedPow allG maskL s (e7 a b c d e f 0) := by
  constructor
  · rintro ⟨ls,hlen,hmem,hdiv⟩
    refine ⟨ls,hlen,fun g _ => allG_mem g,?_⟩
    apply (forall7 (fun x => (ls.map (fun g => bitExp (maskL g) x)).sum <= e7 a b c d e f 0 x)).mpr
    have hb (j : Fin 6) : (ls.map (fun g => bitExp (maskL g) j.castSucc)).sum <= e6 a b c d e f j := by
      rw [oldSum]; exact hdiv j
    have hbd : ls.count bd = 0 := List.count_eq_zero.mpr (fun hm => (allG_B bd).mp (hmem bd hm) |>.1 rfl)
    have hcd : ls.count cd = 0 := List.count_eq_zero.mpr (fun hm => (allG_B cd).mp (hmem cd hm) |>.2 rfl)
    have hlast : (ls.map (fun g => bitExp (maskL g) (6:Fin 7))).sum <= 0 := by
      rw [newCount,hbd,hcd]; omega
    exact ⟨hb 0,hb 1,hb 2,hb 3,hb 4,hb 5,hlast⟩
  · rintro ⟨ls,hlen,hmem,hdiv⟩
    have hlast := hdiv (6:Fin 7)
    rw [newCount] at hlast
    change ls.count bd + ls.count cd <= 0 at hlast
    have hbd : ls.count bd = 0 := by omega
    have hcd : ls.count cd = 0 := by omega
    refine ⟨ls,hlen,?_,?_⟩
    · intro g hg
      apply (allG_B g).mpr
      exact ⟨fun h => List.count_eq_zero.mp hbd (h ▸ hg),fun h => List.count_eq_zero.mp hcd (h ▸ hg)⟩
    · apply (forall6 (fun x => (ls.map (fun g => bitExp (maskI g) x)).sum <= e6 a b c d e f x)).mpr
      have hb (j : Fin 6) := hdiv j.castSucc
      simp only [oldSum] at hb
      exact ⟨hb 0,hb 1,hb 2,hb 3,hb 4,hb 5⟩

theorem I_iff (s a b c d e f : Nat) :
    PowIdeal I s (e6 a b c d e f) ↔ Leaf26.Mem s s a b c d e f :=
  (tagged_iff allG maskI s _).trans ((taggedI_L s s a b c d e f (by omega)).trans
    ((taggedL_iff s s a b c d e f).trans (nat_mem s s a b c d e f)))

theorem B_iff (s a b c d e f : Nat) :
    PowIdeal B s (e6 a b c d e f) ↔ Leaf26.Mem s 0 a b c d e f :=
  (tagged_iff [ad,ace,af,bcf,df] maskI s _).trans ((taggedB_L s a b c d e f).trans
    ((taggedL_iff s 0 a b c d e f).trans (nat_mem s 0 a b c d e f)))

-- Generator ideals and their literal power at exponent one agree.
theorem gen_pow_one {n : Nat} (G : List Nat) (a : Exp n) :
    GenIdeal G a ↔ PowIdeal G 1 a := by
  constructor
  · rintro ⟨g,hg,hdiv⟩
    exact ⟨[g],rfl,by simpa,by simpa [divMask] using hdiv⟩
  · rintro ⟨l,hlen,hmem,hdiv⟩
    obtain ⟨g,rfl⟩ := List.length_eq_one_iff.mp hlen
    exact ⟨g,hmem g (by simp),by simpa [divMask] using hdiv⟩

-- The mask lists really do specify the intersections with the indicated
-- variable primes.  This is checked universally for all exponent vectors.
@[simp] theorem mb6_1_0 : bitExp 1 (0 : Fin 6) = 1 := by decide
@[simp] theorem mb6_1_1 : bitExp 1 (1 : Fin 6) = 0 := by decide
@[simp] theorem mb6_1_2 : bitExp 1 (2 : Fin 6) = 0 := by decide
@[simp] theorem mb6_1_3 : bitExp 1 (3 : Fin 6) = 0 := by decide
@[simp] theorem mb6_1_4 : bitExp 1 (4 : Fin 6) = 0 := by decide
@[simp] theorem mb6_1_5 : bitExp 1 (5 : Fin 6) = 0 := by decide
@[simp] theorem mb6_32_0 : bitExp 32 (0 : Fin 6) = 0 := by decide
@[simp] theorem mb6_32_1 : bitExp 32 (1 : Fin 6) = 0 := by decide
@[simp] theorem mb6_32_2 : bitExp 32 (2 : Fin 6) = 0 := by decide
@[simp] theorem mb6_32_3 : bitExp 32 (3 : Fin 6) = 0 := by decide
@[simp] theorem mb6_32_4 : bitExp 32 (4 : Fin 6) = 0 := by decide
@[simp] theorem mb6_32_5 : bitExp 32 (5 : Fin 6) = 1 := by decide
@[simp] theorem mb6_9_0 : bitExp 9 (0 : Fin 6) = 1 := by decide
@[simp] theorem mb6_9_1 : bitExp 9 (1 : Fin 6) = 0 := by decide
@[simp] theorem mb6_9_2 : bitExp 9 (2 : Fin 6) = 0 := by decide
@[simp] theorem mb6_9_3 : bitExp 9 (3 : Fin 6) = 1 := by decide
@[simp] theorem mb6_9_4 : bitExp 9 (4 : Fin 6) = 0 := by decide
@[simp] theorem mb6_9_5 : bitExp 9 (5 : Fin 6) = 0 := by decide
@[simp] theorem mb6_10_0 : bitExp 10 (0 : Fin 6) = 0 := by decide
@[simp] theorem mb6_10_1 : bitExp 10 (1 : Fin 6) = 1 := by decide
@[simp] theorem mb6_10_2 : bitExp 10 (2 : Fin 6) = 0 := by decide
@[simp] theorem mb6_10_3 : bitExp 10 (3 : Fin 6) = 1 := by decide
@[simp] theorem mb6_10_4 : bitExp 10 (4 : Fin 6) = 0 := by decide
@[simp] theorem mb6_10_5 : bitExp 10 (5 : Fin 6) = 0 := by decide
@[simp] theorem mb6_12_0 : bitExp 12 (0 : Fin 6) = 0 := by decide
@[simp] theorem mb6_12_1 : bitExp 12 (1 : Fin 6) = 0 := by decide
@[simp] theorem mb6_12_2 : bitExp 12 (2 : Fin 6) = 1 := by decide
@[simp] theorem mb6_12_3 : bitExp 12 (3 : Fin 6) = 1 := by decide
@[simp] theorem mb6_12_4 : bitExp 12 (4 : Fin 6) = 0 := by decide
@[simp] theorem mb6_12_5 : bitExp 12 (5 : Fin 6) = 0 := by decide
@[simp] theorem mb6_21_0 : bitExp 21 (0 : Fin 6) = 1 := by decide
@[simp] theorem mb6_21_1 : bitExp 21 (1 : Fin 6) = 0 := by decide
@[simp] theorem mb6_21_2 : bitExp 21 (2 : Fin 6) = 1 := by decide
@[simp] theorem mb6_21_3 : bitExp 21 (3 : Fin 6) = 0 := by decide
@[simp] theorem mb6_21_4 : bitExp 21 (4 : Fin 6) = 1 := by decide
@[simp] theorem mb6_21_5 : bitExp 21 (5 : Fin 6) = 0 := by decide
@[simp] theorem mb6_33_0 : bitExp 33 (0 : Fin 6) = 1 := by decide
@[simp] theorem mb6_33_1 : bitExp 33 (1 : Fin 6) = 0 := by decide
@[simp] theorem mb6_33_2 : bitExp 33 (2 : Fin 6) = 0 := by decide
@[simp] theorem mb6_33_3 : bitExp 33 (3 : Fin 6) = 0 := by decide
@[simp] theorem mb6_33_4 : bitExp 33 (4 : Fin 6) = 0 := by decide
@[simp] theorem mb6_33_5 : bitExp 33 (5 : Fin 6) = 1 := by decide
@[simp] theorem mb6_38_0 : bitExp 38 (0 : Fin 6) = 0 := by decide
@[simp] theorem mb6_38_1 : bitExp 38 (1 : Fin 6) = 1 := by decide
@[simp] theorem mb6_38_2 : bitExp 38 (2 : Fin 6) = 1 := by decide
@[simp] theorem mb6_38_3 : bitExp 38 (3 : Fin 6) = 0 := by decide
@[simp] theorem mb6_38_4 : bitExp 38 (4 : Fin 6) = 0 := by decide
@[simp] theorem mb6_38_5 : bitExp 38 (5 : Fin 6) = 1 := by decide
@[simp] theorem mb6_40_0 : bitExp 40 (0 : Fin 6) = 0 := by decide
@[simp] theorem mb6_40_1 : bitExp 40 (1 : Fin 6) = 0 := by decide
@[simp] theorem mb6_40_2 : bitExp 40 (2 : Fin 6) = 0 := by decide
@[simp] theorem mb6_40_3 : bitExp 40 (3 : Fin 6) = 1 := by decide
@[simp] theorem mb6_40_4 : bitExp 40 (4 : Fin 6) = 0 := by decide
@[simp] theorem mb6_40_5 : bitExp 40 (5 : Fin 6) = 1 := by decide
@[simp] theorem mb7_1_0 : bitExp 1 (0 : Fin 7) = 1 := by decide
@[simp] theorem mb7_1_1 : bitExp 1 (1 : Fin 7) = 0 := by decide
@[simp] theorem mb7_1_2 : bitExp 1 (2 : Fin 7) = 0 := by decide
@[simp] theorem mb7_1_3 : bitExp 1 (3 : Fin 7) = 0 := by decide
@[simp] theorem mb7_1_4 : bitExp 1 (4 : Fin 7) = 0 := by decide
@[simp] theorem mb7_1_5 : bitExp 1 (5 : Fin 7) = 0 := by decide
@[simp] theorem mb7_1_6 : bitExp 1 (6 : Fin 7) = 0 := by decide
@[simp] theorem mb7_32_0 : bitExp 32 (0 : Fin 7) = 0 := by decide
@[simp] theorem mb7_32_1 : bitExp 32 (1 : Fin 7) = 0 := by decide
@[simp] theorem mb7_32_2 : bitExp 32 (2 : Fin 7) = 0 := by decide
@[simp] theorem mb7_32_3 : bitExp 32 (3 : Fin 7) = 0 := by decide
@[simp] theorem mb7_32_4 : bitExp 32 (4 : Fin 7) = 0 := by decide
@[simp] theorem mb7_32_5 : bitExp 32 (5 : Fin 7) = 1 := by decide
@[simp] theorem mb7_32_6 : bitExp 32 (6 : Fin 7) = 0 := by decide
@[simp] theorem mb7_64_0 : bitExp 64 (0 : Fin 7) = 0 := by decide
@[simp] theorem mb7_64_1 : bitExp 64 (1 : Fin 7) = 0 := by decide
@[simp] theorem mb7_64_2 : bitExp 64 (2 : Fin 7) = 0 := by decide
@[simp] theorem mb7_64_3 : bitExp 64 (3 : Fin 7) = 0 := by decide
@[simp] theorem mb7_64_4 : bitExp 64 (4 : Fin 7) = 0 := by decide
@[simp] theorem mb7_64_5 : bitExp 64 (5 : Fin 7) = 0 := by decide
@[simp] theorem mb7_64_6 : bitExp 64 (6 : Fin 7) = 1 := by decide
@[simp] theorem mb7_9_0 : bitExp 9 (0 : Fin 7) = 1 := by decide
@[simp] theorem mb7_9_1 : bitExp 9 (1 : Fin 7) = 0 := by decide
@[simp] theorem mb7_9_2 : bitExp 9 (2 : Fin 7) = 0 := by decide
@[simp] theorem mb7_9_3 : bitExp 9 (3 : Fin 7) = 1 := by decide
@[simp] theorem mb7_9_4 : bitExp 9 (4 : Fin 7) = 0 := by decide
@[simp] theorem mb7_9_5 : bitExp 9 (5 : Fin 7) = 0 := by decide
@[simp] theorem mb7_9_6 : bitExp 9 (6 : Fin 7) = 0 := by decide
@[simp] theorem mb7_74_0 : bitExp 74 (0 : Fin 7) = 0 := by decide
@[simp] theorem mb7_74_1 : bitExp 74 (1 : Fin 7) = 1 := by decide
@[simp] theorem mb7_74_2 : bitExp 74 (2 : Fin 7) = 0 := by decide
@[simp] theorem mb7_74_3 : bitExp 74 (3 : Fin 7) = 1 := by decide
@[simp] theorem mb7_74_4 : bitExp 74 (4 : Fin 7) = 0 := by decide
@[simp] theorem mb7_74_5 : bitExp 74 (5 : Fin 7) = 0 := by decide
@[simp] theorem mb7_74_6 : bitExp 74 (6 : Fin 7) = 1 := by decide
@[simp] theorem mb7_76_0 : bitExp 76 (0 : Fin 7) = 0 := by decide
@[simp] theorem mb7_76_1 : bitExp 76 (1 : Fin 7) = 0 := by decide
@[simp] theorem mb7_76_2 : bitExp 76 (2 : Fin 7) = 1 := by decide
@[simp] theorem mb7_76_3 : bitExp 76 (3 : Fin 7) = 1 := by decide
@[simp] theorem mb7_76_4 : bitExp 76 (4 : Fin 7) = 0 := by decide
@[simp] theorem mb7_76_5 : bitExp 76 (5 : Fin 7) = 0 := by decide
@[simp] theorem mb7_76_6 : bitExp 76 (6 : Fin 7) = 1 := by decide
@[simp] theorem mb7_21_0 : bitExp 21 (0 : Fin 7) = 1 := by decide
@[simp] theorem mb7_21_1 : bitExp 21 (1 : Fin 7) = 0 := by decide
@[simp] theorem mb7_21_2 : bitExp 21 (2 : Fin 7) = 1 := by decide
@[simp] theorem mb7_21_3 : bitExp 21 (3 : Fin 7) = 0 := by decide
@[simp] theorem mb7_21_4 : bitExp 21 (4 : Fin 7) = 1 := by decide
@[simp] theorem mb7_21_5 : bitExp 21 (5 : Fin 7) = 0 := by decide
@[simp] theorem mb7_21_6 : bitExp 21 (6 : Fin 7) = 0 := by decide
@[simp] theorem mb7_33_0 : bitExp 33 (0 : Fin 7) = 1 := by decide
@[simp] theorem mb7_33_1 : bitExp 33 (1 : Fin 7) = 0 := by decide
@[simp] theorem mb7_33_2 : bitExp 33 (2 : Fin 7) = 0 := by decide
@[simp] theorem mb7_33_3 : bitExp 33 (3 : Fin 7) = 0 := by decide
@[simp] theorem mb7_33_4 : bitExp 33 (4 : Fin 7) = 0 := by decide
@[simp] theorem mb7_33_5 : bitExp 33 (5 : Fin 7) = 1 := by decide
@[simp] theorem mb7_33_6 : bitExp 33 (6 : Fin 7) = 0 := by decide
@[simp] theorem mb7_38_0 : bitExp 38 (0 : Fin 7) = 0 := by decide
@[simp] theorem mb7_38_1 : bitExp 38 (1 : Fin 7) = 1 := by decide
@[simp] theorem mb7_38_2 : bitExp 38 (2 : Fin 7) = 1 := by decide
@[simp] theorem mb7_38_3 : bitExp 38 (3 : Fin 7) = 0 := by decide
@[simp] theorem mb7_38_4 : bitExp 38 (4 : Fin 7) = 0 := by decide
@[simp] theorem mb7_38_5 : bitExp 38 (5 : Fin 7) = 1 := by decide
@[simp] theorem mb7_38_6 : bitExp 38 (6 : Fin 7) = 0 := by decide
@[simp] theorem mb7_40_0 : bitExp 40 (0 : Fin 7) = 0 := by decide
@[simp] theorem mb7_40_1 : bitExp 40 (1 : Fin 7) = 0 := by decide
@[simp] theorem mb7_40_2 : bitExp 40 (2 : Fin 7) = 0 := by decide
@[simp] theorem mb7_40_3 : bitExp 40 (3 : Fin 7) = 1 := by decide
@[simp] theorem mb7_40_4 : bitExp 40 (4 : Fin 7) = 0 := by decide
@[simp] theorem mb7_40_5 : bitExp 40 (5 : Fin 7) = 1 := by decide
@[simp] theorem mb7_40_6 : bitExp 40 (6 : Fin 7) = 0 := by decide

theorem intersection_B (a : Exp 6) :
    GenIdeal B a ↔ GenIdeal I a ∧ GenIdeal [1,32] a := by
  simp [GenIdeal,literalMasks,divMask,forall6]
  omega

theorem intersection_L (a : Exp 7) :
    GenIdeal L a ↔ GenIdeal I (old a) ∧ GenIdeal [1,32,64] a := by
  simp [GenIdeal,literalMasks,divMask,forall6,forall7,old]
  -- identify concrete old indices in Fin 7
  change _
  omega

-- Increment one literal coordinate. These are functions on all Fin indices,
-- not merely the values of a prescribed witness.
@[simp] theorem inc6_0 (a b c d e f : Nat) : inc (e6 a b c d e f) 0 = e6 (a+1) b c d e f := by
  funext k
  exact (forall6 (fun k => inc (e6 a b c d e f) 0 k = e6 (a+1) b c d e f k)).mpr ⟨rfl,rfl,rfl,rfl,rfl,rfl⟩ k
@[simp] theorem inc6_1 (a b c d e f : Nat) : inc (e6 a b c d e f) 1 = e6 a (b+1) c d e f := by
  funext k
  exact (forall6 (fun k => inc (e6 a b c d e f) 1 k = e6 a (b+1) c d e f k)).mpr ⟨rfl,rfl,rfl,rfl,rfl,rfl⟩ k
@[simp] theorem inc6_2 (a b c d e f : Nat) : inc (e6 a b c d e f) 2 = e6 a b (c+1) d e f := by
  funext k
  exact (forall6 (fun k => inc (e6 a b c d e f) 2 k = e6 a b (c+1) d e f k)).mpr ⟨rfl,rfl,rfl,rfl,rfl,rfl⟩ k
@[simp] theorem inc6_3 (a b c d e f : Nat) : inc (e6 a b c d e f) 3 = e6 a b c (d+1) e f := by
  funext k
  exact (forall6 (fun k => inc (e6 a b c d e f) 3 k = e6 a b c (d+1) e f k)).mpr ⟨rfl,rfl,rfl,rfl,rfl,rfl⟩ k
@[simp] theorem inc6_4 (a b c d e f : Nat) : inc (e6 a b c d e f) 4 = e6 a b c d (e+1) f := by
  funext k
  exact (forall6 (fun k => inc (e6 a b c d e f) 4 k = e6 a b c d (e+1) f k)).mpr ⟨rfl,rfl,rfl,rfl,rfl,rfl⟩ k
@[simp] theorem inc6_5 (a b c d e f : Nat) : inc (e6 a b c d e f) 5 = e6 a b c d e (f+1) := by
  funext k
  exact (forall6 (fun k => inc (e6 a b c d e f) 5 k = e6 a b c d e (f+1) k)).mpr ⟨rfl,rfl,rfl,rfl,rfl,rfl⟩ k
@[simp] theorem inc7_0 (a b c d e f t : Nat) : inc (e7 a b c d e f t) 0 = e7 (a+1) b c d e f t := by
  funext k
  exact (forall7 (fun k => inc (e7 a b c d e f t) 0 k = e7 (a+1) b c d e f t k)).mpr ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩ k
@[simp] theorem inc7_1 (a b c d e f t : Nat) : inc (e7 a b c d e f t) 1 = e7 a (b+1) c d e f t := by
  funext k
  exact (forall7 (fun k => inc (e7 a b c d e f t) 1 k = e7 a (b+1) c d e f t k)).mpr ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩ k
@[simp] theorem inc7_2 (a b c d e f t : Nat) : inc (e7 a b c d e f t) 2 = e7 a b (c+1) d e f t := by
  funext k
  exact (forall7 (fun k => inc (e7 a b c d e f t) 2 k = e7 a b (c+1) d e f t k)).mpr ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩ k
@[simp] theorem inc7_3 (a b c d e f t : Nat) : inc (e7 a b c d e f t) 3 = e7 a b c (d+1) e f t := by
  funext k
  exact (forall7 (fun k => inc (e7 a b c d e f t) 3 k = e7 a b c (d+1) e f t k)).mpr ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩ k
@[simp] theorem inc7_4 (a b c d e f t : Nat) : inc (e7 a b c d e f t) 4 = e7 a b c d (e+1) f t := by
  funext k
  exact (forall7 (fun k => inc (e7 a b c d e f t) 4 k = e7 a b c d (e+1) f t k)).mpr ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩ k
@[simp] theorem inc7_5 (a b c d e f t : Nat) : inc (e7 a b c d e f t) 5 = e7 a b c d e (f+1) t := by
  funext k
  exact (forall7 (fun k => inc (e7 a b c d e f t) 5 k = e7 a b c d e (f+1) t k)).mpr ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩ k
@[simp] theorem inc7_6 (a b c d e f t : Nat) : inc (e7 a b c d e f t) 6 = e7 a b c d e f (t+1) := by
  funext k
  exact (forall7 (fun k => inc (e7 a b c d e f t) 6 k = e7 a b c d e f (t+1) k)).mpr ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩ k

theorem maxI_iff (s a b c d e f : Nat) :
    MaxSocle I s (e6 a b c d e f) ↔ Leaf26.Socle s s a b c d e f := by
  simp only [MaxSocle,forall6,inc6_0,inc6_1,inc6_2,inc6_3,inc6_4,inc6_5,I_iff,Leaf26.Socle,Int.natCast_add,Int.natCast_one]

theorem maxB_iff (s a b c d e f : Nat) :
    MaxSocle B s (e6 a b c d e f) ↔ Leaf26.Socle s 0 a b c d e f := by
  simp only [MaxSocle,forall6,inc6_0,inc6_1,inc6_2,inc6_3,inc6_4,inc6_5,B_iff,Leaf26.Socle,Int.natCast_add,Int.natCast_one]

theorem maxL_iff (s t a b c d e f : Nat) :
    MaxSocle L s (e7 a b c d e f t) ↔
    Leaf26.Socle s t a b c d e f ∧ Leaf26.Mem s ((t:Int)+1) a b c d e f := by
  simp only [MaxSocle,forall7,inc7_0,inc7_1,inc7_2,inc7_3,inc7_4,inc7_5,inc7_6,L_iff,Leaf26.Socle,Int.natCast_add,Int.natCast_one]
  constructor
  · rintro ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩
    exact ⟨⟨h0,h1,h2,h3,h4,h5,h6⟩,h7⟩
  · rintro ⟨⟨h0,h1,h2,h3,h4,h5,h6⟩,h7⟩
    exact ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩

theorem noI (s : Nat) (a : Exp 6) : ¬ MaxSocle I s a := by
  intro h
  rw [←e6_eta a] at h
  have hs := (maxI_iff s _ _ _ _ _ _).mp h
  have hh := Leaf26.socle_range s s (a 0) (a 1) (a 2) (a 3) (a 4) (a 5) (by omega) hs
  omega

theorem noB (s : Nat) (a : Exp 6) : ¬ MaxSocle B s a := by
  intro h
  rw [←e6_eta a] at h
  have hs := (maxB_iff s _ _ _ _ _ _).mp h
  have hh := Leaf26.socle_range s 0 (a 0) (a 1) (a 2) (a 3) (a 4) (a 5) (by omega) hs
  omega

theorem L_witness (s : Nat) (hs : 3 <= s) :
    MaxSocle L s (e7 (s-2) 1 1 (s-1) 0 1 1) := by
  apply (maxL_iff s 1 (s-2) 1 1 (s-1) 0 1).mpr
  have h := Leaf26.witness_all_s s (by omega)
  have h2 : ((s-2:Nat):Int) = (s:Int)-2 := by omega
  have h1 : ((s-1:Nat):Int) = (s:Int)-1 := by omega
  rw [h2,h1]
  exact h

theorem L_no_small (s : Nat) (hs : s < 3) (a : Exp 7) : ¬ MaxSocle L s a := by
  intro h
  rw [←e7_eta a] at h
  have hh := ((maxL_iff s _ _ _ _ _ _ _).mp h).1
  have h0 := Leaf26.socle_range s (a 6) (a 0) (a 1) (a 2) (a 3) (a 4) (a 5) (by omega) hh
  omega

-- The exact universal quantified exponent-ideal counterexample, including
-- both intersections and both endpoint exclusions, with a uniform witness.
theorem counterexample_all_powers (s : Nat) (hs : 3 <= s) :
    (∀ a : Exp 6, GenIdeal B a ↔ GenIdeal I a ∧ GenIdeal [1,32] a) ∧
    (∀ a : Exp 7, GenIdeal L a ↔ GenIdeal I (old a) ∧ GenIdeal [1,32,64] a) ∧
    MaxSocle L s (e7 (s-2) 1 1 (s-1) 0 1 1) ∧
    (∀ a : Exp 6, ¬ MaxSocle I s a) ∧
    (∀ a : Exp 6, ¬ MaxSocle B s a) := by
  exact ⟨intersection_B,intersection_L,L_witness s hs,noI s,noB s⟩

-- Compute the variable-prime covers of the two literal generator lists.
-- The inclusion-minimal hitting sets encode all minimal monomial primes.
def covers (n : Nat) (G : List Nat) : List Nat :=
  (List.range (2^n)).filter fun m => G.all (fun g => (m &&& g) != 0)

def minCovers (n : Nat) (G : List Nat) : List Nat :=
  (covers n G).filter fun m => !(covers n G).any (fun c => c != m && (c &&& m) == c)

theorem exact_prime_covers :
    minCovers 6 I = [11,13,39,41,44,56] ∧
    minCovers 7 L = minCovers 6 I ++ [97] := by decide

-- A witness separating the new prime from the original ideal.  Its support
-- is bd, so neither a nor f occurs.
theorem new_prime_incomparable : GenIdeal I (e6 0 1 0 1 0 0) ∧
    ¬ GenIdeal [1,32] (e6 0 1 0 1 0 0) := by
  simp [GenIdeal,literalMasks,divMask,forall6,e6]
  decide


end LeafLiteral26
#print axioms LeafLiteral26.intersection_B
#print axioms LeafLiteral26.intersection_L
#print axioms LeafLiteral26.L_iff
#print axioms LeafLiteral26.I_iff
#print axioms LeafLiteral26.B_iff
#print axioms LeafLiteral26.maxL_iff
#print axioms LeafLiteral26.counterexample_all_powers
#print axioms LeafLiteral26.L_no_small
#print axioms LeafLiteral26.exact_prime_covers
#print axioms LeafLiteral26.new_prime_incomparable
