import Std

namespace RankSixLift142
universe u v w z

-- A finite rectangle partition can use an arbitrary finite index type K.
-- Empty rectangles are harmless: deleting them only reduces its size.
def Partition {R : Type u} {C : Type v} {K : Type w}
    (M : R → C → Prop) (rows : K → R → Prop) (cols : K → C → Prop) : Prop :=
  (∀ r c, M r c ↔ ∃ k, rows k r ∧ cols k c) ∧
  (∀ r c i j, rows i r → cols i c → rows j r → cols j c → i = j)

-- Restriction, duplication and decomposable-row reconstruction all follow
-- from this exact lifting theorem. D records the selected constituent rows.
theorem rowLift {R : Type u} {C : Type v} {K : Type w} {S : Type z}
    {M : R → C → Prop} {N : S → C → Prop}
    {rows : K → R → Prop} {cols : K → C → Prop}
    (p : Partition M rows cols) (D : S → R → Prop)
    (cover : ∀ s c, N s c ↔ ∃ r, D s r ∧ M r c)
    (disj : ∀ s c r t, D s r → D s t → M r c → M t c → r = t) :
    Partition N (fun k s => ∃ r, D s r ∧ rows k r) cols := by
  constructor
  · intro s c
    constructor
    · intro h
      obtain ⟨r, hr, hm⟩ := (cover s c).mp h
      obtain ⟨k, hk, hc⟩ := (p.1 r c).mp hm
      exact ⟨k, ⟨r, hr, hk⟩, hc⟩
    · rintro ⟨k, ⟨r, hr, hk⟩, hc⟩
      exact (cover s c).mpr ⟨r, hr, (p.1 r c).mpr ⟨k, hk, hc⟩⟩
  · intro s c i j hi hc hj hd
    obtain ⟨r, hr, hri⟩ := hi
    obtain ⟨t, ht, htj⟩ := hj
    have hmr := (p.1 r c).mpr ⟨i, hri, hc⟩
    have hmt := (p.1 t c).mpr ⟨j, htj, hd⟩
    have eq := disj s c r t hr ht hmr hmt
    subst t
    exact p.2 r c i j hri hc htj hd

theorem transpose {R : Type u} {C : Type v} {K : Type w}
    {M : R → C → Prop} {rows : K → R → Prop} {cols : K → C → Prop}
    (p : Partition M rows cols) : Partition (fun c r => M r c) cols rows := by
  constructor
  · intro c r
    simpa [and_comm] using p.1 r c
  · intro c r i j hi hc hj hd
    exact p.2 r c i j hc hi hd hj

theorem colLift {R : Type u} {C : Type v} {K : Type w} {S : Type z}
    {M : R → C → Prop} {N : R → S → Prop}
    {rows : K → R → Prop} {cols : K → C → Prop}
    (p : Partition M rows cols) (D : S → C → Prop)
    (cover : ∀ r s, N r s ↔ ∃ c, D s c ∧ M r c)
    (disj : ∀ r s c t, D s c → D s t → M r c → M r t → c = t) :
    Partition N rows (fun k s => ∃ c, D s c ∧ cols k c) := by
  exact transpose (rowLift (transpose p) D (fun s r => cover r s)
    (fun s r c t => disj r s c t))

theorem restrict {R : Type u} {C : Type v} {K : Type w} {S : Type z}
    {M : R → C → Prop} {rows : K → R → Prop} {cols : K → C → Prop}
    (p : Partition M rows cols) (f : S → R) :
    Partition (fun s c => M (f s) c) (fun k s => rows k (f s)) cols := by
  constructor
  · intro s c; exact p.1 (f s) c
  · intro s c; exact p.2 (f s) c

-- One rectangle per old atom, indexed by the atoms themselves.
theorem star {R : Type u} {C : Type v} (M : R → C → Prop) :
    Partition M (fun (k r : R) => k = r) (fun k c => M k c) := by
  constructor
  · intro r c
    constructor
    · intro h; exact ⟨r, rfl, h⟩
    · rintro ⟨k, rfl, h⟩; exact h
  · intro r c i j hi _ hj _
    exact hi.trans hj.symm

-- Closure under a binary compatibility relation (Galois connection).
def Cols {R : Type u} {C : Type v} (Q : R → C → Prop) (X : R → Prop) : C → Prop :=
  fun c => ∀ r, X r → Q r c

def Rows {R : Type u} {C : Type v} (Q : R → C → Prop) (Y : C → Prop) : R → Prop :=
  fun r => ∀ c, Y c → Q r c

def Close {R : Type u} {C : Type v} (Q : R → C → Prop) (X : R → Prop) : R → Prop :=
  Rows Q (Cols Q X)

theorem close_extensive {R : Type u} {C : Type v} (Q : R → C → Prop)
    (X : R → Prop) : ∀ r, X r → Close Q X r := by
  intro r hr c hc; exact hc r hr

theorem close_monotone {R : Type u} {C : Type v} (Q : R → C → Prop)
    {X T : R → Prop} (h : ∀ r, X r → T r) :
    ∀ r, Close Q X r → Close Q T r := by
  intro r hr c hc
  exact hr c (fun s hs => hc s (h s hs))

theorem close_exact_forms {R : Type u} {C : Type v} (Q : R → C → Prop)
    (X : R → Prop) (c : C) : Cols Q (Close Q X) c ↔ Cols Q X c := by
  constructor
  · intro h r hr; exact h r (close_extensive Q X r hr)
  · intro h r hr; exact hr c h

theorem close_idempotent {R : Type u} {C : Type v} (Q : R → C → Prop)
    (X : R → Prop) (r : R) : Close Q (Close Q X) r ↔ Close Q X r := by
  constructor
  · intro h c hc; exact h c ((close_exact_forms Q X c).mpr hc)
  · intro h c hc; exact h c ((close_exact_forms Q X c).mp hc)

-- Exact child forms: no hidden column can enter on a closure step.
theorem child_forms {R : Type u} {C : Type v} (Q : R → C → Prop)
    (X : R → Prop) (x : R) (c : C) :
    Cols Q (Close Q (fun r => X r ∨ r = x)) c ↔ Cols Q X c ∧ Q x c := by
  rw [close_exact_forms]
  constructor
  · intro h; exact ⟨fun r hr => h r (.inl hr), h x (.inr rfl)⟩
  · rintro ⟨h, hx⟩ r (hr | hr)
    · exact h r hr
    · subst r; exact hx

-- The lectic completeness step. If x is the least missing target row,
-- closing after adjoining x remains inside the target and cannot add a
-- previously absent smaller row. This is the new no-memoization traversal.
theorem lectic_step {C : Type v} (Q : Nat → C → Prop)
    (X T : Nat → Prop) (x : Nat)
    (sub : ∀ r, X r → T r) (fixed : ∀ r, Close Q T r → T r)
    (hx : T x) (missing : ¬ X x)
    (least : ∀ r, r < x → T r → X r) :
    (∀ r, Close Q (fun s => X s ∨ s = x) r → T r) ∧
    (Close Q (fun s => X s ∨ s = x) x ∧ ¬ X x) ∧
    (∀ r, r < x → Close Q (fun s => X s ∨ s = x) r → X r) := by
  have sub' : ∀ r, X r ∨ r = x → T r := by
    rintro r (hr | hr)
    · exact sub r hr
    · subst r; exact hx
  have all : ∀ r, Close Q (fun s => X s ∨ s = x) r → T r :=
    fun r hr => fixed r (close_monotone Q sub' r hr)
  exact ⟨all, ⟨close_extensive Q _ x (.inr rfl), missing⟩,
    fun r hr hc => least r hr (all r hc)⟩

-- Author's modular arithmetic is exact on the stated numerator bounds.
theorem mod101_exact (a d : Int) (ha : -84 ≤ a ∧ a ≤ 84)
    (hd : -14 ≤ d ∧ d ≤ 14) :
    (a % 101 = 0 ∨ a % 101 = d % 101) ↔ (a = 0 ∨ a = d) := by
  omega

-- Literal certificate checking, including all-cell coverage multiplicity.
structure Rect where
  r : Nat
  c : Nat
  deriving DecidableEq, Repr
structure Certificate where
  n : Nat
  m : Nat
  matrix : List Nat
  rects : List Rect
  deriving Repr

def multiplicity (cs : List Rect) (r c : Nat) : Nat :=
  (cs.filter fun k => k.r.testBit r && k.c.testBit c).length

def cellOK (q : Certificate) (r c : Nat) : Bool :=
  decide (multiplicity q.rects r c = if (q.matrix[r]!).testBit c then 1 else 0)

def valid (q : Certificate) : Bool :=
  decide (0 < q.n ∧ 0 < q.m ∧ q.matrix.length = q.n ∧ q.rects.length ≤ 12) &&
  q.matrix.all (fun r => decide (r < 2 ^ q.m)) &&
  q.rects.all (fun k => decide (0 < k.r ∧ k.r < 2 ^ q.n ∧ 0 < k.c ∧ k.c < 2 ^ q.m)) &&
  (List.range q.n).all (fun r => (List.range q.m).all (cellOK q r))

theorem checked_cell (q : Certificate) (h : valid q = true) (r c : Nat)
    (hr : r < q.n) (hc : c < q.m) :
    multiplicity q.rects r c = if (q.matrix[r]!).testBit c then 1 else 0 := by
  have h' := (Bool.and_eq_true_iff.mp h).2
  have hrow := (List.all_eq_true.mp h') r (List.mem_range.mpr hr)
  have hcell := (List.all_eq_true.mp hrow) c (List.mem_range.mpr hc)
  exact of_decide_eq_true hcell

set_option maxHeartbeats 0
set_option maxRecDepth 100000
def catalog1 : Certificate := ⟨13, 13, [274, 7264, 5700, 1127, 6264, 4700, 127, 8064, 3491, 1927, 7064, 2217, 653], [⟨1137, 16⟩, ⟨769, 258⟩, ⟨910, 1024⟩, ⟨18, 6240⟩, ⟨36, 4676⟩, ⟨72, 103⟩, ⟨7280, 8⟩, ⟨1152, 7040⟩, ⟨2304, 2209⟩, ⟨4608, 645⟩]⟩
theorem catalog1_valid : valid catalog1 = true := by decide
def catalog2 : Certificate := ⟨13, 14, [2340, 12872, 4681, 15472, 7281, 8318, 127, 16256, 8065, 9102, 911, 9362, 1171], [⟨1, 2340⟩, ⟨6, 4680⟩, ⟨2730, 8192⟩, ⟨5460, 1⟩, ⟨24, 7280⟩, ⟨96, 126⟩, ⟨384, 8064⟩, ⟨1536, 910⟩, ⟨6144, 1170⟩]⟩
theorem catalog2_valid : valid catalog2 = true := by decide
def catalog3 : Certificate := ⟨13, 15, [28864, 2602, 23692, 4303, 24816, 19644, 255, 32512, 13123, 7951, 28464, 9075, 1301], [⟨909, 4096⟩, ⟨17, 24768⟩, ⟨3186, 32⟩, ⟨514, 2570⟩, ⟨108, 140⟩, ⟨1188, 19456⟩, ⟨2376, 67⟩, ⟨7280, 16⟩, ⟨3456, 8960⟩, ⟨4608, 1285⟩]⟩
theorem catalog3_valid : valid catalog3 = true := by decide
def catalog4 : Certificate := ⟨13, 14, [1076, 14528, 11942, 2247, 12536, 8874, 255, 16128, 7509, 3847, 14136, 4441, 779], [⟨773, 1028⟩, ⟨1105, 48⟩, ⟨910, 2048⟩, ⟨18, 12480⟩, ⟨36, 8866⟩, ⟨72, 199⟩, ⟨7280, 8⟩, ⟨1152, 14080⟩, ⟨2304, 4433⟩, ⟨4608, 771⟩]⟩
theorem catalog4_valid : valid catalog4 = true := by decide
def catalog5 : Certificate := ⟨13, 13, [7232, 564, 2854, 3143, 4216, 6506, 127, 8064, 1685, 3975, 5048, 5337, 395], [⟨649, 3072⟩, ⟨2097, 4160⟩, ⟨774, 516⟩, ⟨1106, 48⟩, ⟨36, 2338⟩, ⟨72, 71⟩, ⟨7280, 8⟩, ⟨1152, 4992⟩, ⟨2304, 1169⟩, ⟨4608, 387⟩]⟩
theorem catalog5_valid : valid catalog5 = true := by decide
def catalog6 : Certificate := ⟨13, 13, [7540, 7744, 1109, 2150, 4216, 8064, 1429, 2470, 3783, 4536, 5849, 6890, 255], [⟨1, 5428⟩, ⟨2315, 2112⟩, ⟨1058, 5632⟩, ⟨20, 80⟩, ⟨324, 1029⟩, ⟨4232, 38⟩, ⟨2576, 4136⟩, ⟨160, 2432⟩, ⟨576, 400⟩, ⟨2304, 642⟩, ⟨5120, 217⟩]⟩
theorem catalog6_valid : valid catalog6 = true := by decide
def catalog7 : Certificate := ⟨13, 14, [10920, 3276, 12528, 253, 254, 16128, 3853, 13105, 5461, 3854, 13106, 5462, 831], [⟨1, 10920⟩, ⟨30, 192⟩, ⟨578, 3084⟩, ⟨1156, 12336⟩, ⟨4120, 60⟩, ⟨4552, 1⟩, ⟨7696, 2⟩, ⟨32, 16128⟩, ⟨5824, 768⟩, ⟨2304, 5460⟩]⟩
theorem catalog7_valid : valid catalog7 = true := by decide
def catalog8 : Certificate := ⟨13, 15, [27304, 19660, 28912, 253, 16638, 32512, 3853, 13105, 5461, 20238, 29490, 21846, 831], [⟨1, 27304⟩, ⟨22, 16576⟩, ⟨578, 3084⟩, ⟨1156, 12336⟩, ⟨8, 252⟩, ⟨4552, 1⟩, ⟨4112, 62⟩, ⟨32, 31744⟩, ⟨5856, 768⟩, ⟨2304, 5460⟩, ⟨3584, 16386⟩]⟩
theorem catalog8_valid : valid catalog8 = true := by decide
def catalog9 : Certificate := ⟨14, 13, [5460, 5732, 6264, 125, 4222, 8064, 1925, 2457, 2729, 6022, 6554, 6826, 415, 687], [⟨3, 5188⟩, ⟨5249, 272⟩, ⟨10498, 544⟩, ⟨28, 120⟩, ⟨3108, 6144⟩, ⟨12360, 5⟩, ⟨528, 4102⟩, ⟨608, 1920⟩, ⟨384, 2185⟩, ⟨15360, 138⟩]⟩
theorem catalog9_valid : valid catalog9 = true := by decide
def catalog10 : Certificate := ⟨13, 13, [6824, 4912, 7228, 61, 4158, 8128, 961, 3277, 1365, 5058, 7374, 5462, 207], [⟨1, 6824⟩, ⟨2, 4912⟩, ⟨28, 60⟩, ⟨36, 7168⟩, ⟨456, 1⟩, ⟨3600, 4098⟩, ⟨608, 960⟩, ⟨1152, 3276⟩, ⟨2304, 1364⟩, ⟨4096, 207⟩]⟩
theorem catalog10_valid : valid catalog10 = true := by decide
def catalog11 : Certificate := ⟨13, 16, [60072, 52428, 61680, 16637, 33022, 65280, 20237, 29489, 21845, 36622, 45874, 38230, 831], [⟨25, 168⟩, ⟨33, 59904⟩, ⟨2, 52428⟩, ⟨4, 61680⟩, ⟨2328, 84⟩, ⟨456, 16385⟩, ⟨3600, 32770⟩, ⟨2336, 5376⟩, ⟨576, 3852⟩, ⟨1152, 13104⟩, ⟨4096, 831⟩]⟩
theorem catalog11_valid : valid catalog11 = true := by decide
def catalog12 : Certificate := ⟨14, 14, [13652, 13924, 14456, 4221, 8318, 16256, 6021, 6553, 6825, 10118, 10650, 10922, 415, 687], [⟨3, 13380⟩, ⟨5249, 272⟩, ⟨10498, 544⟩, ⟨28, 120⟩, ⟨36, 14336⟩, ⟨72, 4101⟩, ⟨528, 8198⟩, ⟨608, 1920⟩, ⟨384, 6281⟩, ⟨3072, 10378⟩, ⟨12288, 143⟩]⟩
theorem catalog12_valid : valid catalog12 = true := by decide
def catalog13 : Certificate := ⟨13, 14, [15016, 13104, 15420, 4157, 8254, 16320, 5057, 7373, 5461, 9154, 11470, 9558, 207], [⟨3, 12832⟩, ⟨1153, 2184⟩, ⟨2306, 272⟩, ⟨28, 60⟩, ⟨36, 15360⟩, ⟨456, 4097⟩, ⟨3600, 8194⟩, ⟨608, 960⟩, ⟨3456, 1092⟩, ⟨4096, 207⟩]⟩
theorem catalog13_valid : valid catalog13 = true := by decide
def catalog14 : Certificate := ⟨13, 13, [7516, 6548, 7704, 2077, 4126, 8160, 2533, 3689, 2721, 4582, 5738, 4770, 111], [⟨25, 28⟩, ⟨33, 7488⟩, ⟨2, 6548⟩, ⟨4, 7704⟩, ⟨456, 2049⟩, ⟨3600, 4098⟩, ⟨2336, 672⟩, ⟨576, 484⟩, ⟨1152, 1640⟩, ⟨4096, 111⟩]⟩
theorem catalog14_valid : valid catalog14 = true := by decide
def catalog15 : Certificate := ⟨16, 18, [254432, 177482, 211340, 8687, 246256, 169306, 203164, 511, 261632, 58979, 92837, 15887, 253456, 50803, 84661, 7711], [⟨3855, 8192⟩, ⟨85, 196992⟩, ⟨8721, 49248⟩, ⟨170, 330⟩, ⟨4386, 168960⟩, ⟨34884, 6156⟩, ⟨17544, 165⟩, ⟨61680, 16⟩, ⟨21760, 84480⟩, ⟨43520, 1539⟩]⟩
theorem catalog15_valid : valid catalog15 = true := by decide
def catalog16 : Certificate := ⟨16, 14, [15696, 5461, 9558, 13924, 14456, 4221, 8318, 16256, 6021, 10118, 6553, 10650, 415, 15016, 4781, 8878], [⟨903, 1280⟩, ⟨51, 4176⟩, ⟨10385, 10240⟩, ⟨20770, 5⟩, ⟨68, 8278⟩, ⟨8, 13924⟩, ⟨57456, 40⟩, ⟨24960, 4736⟩, ⟨33280, 8838⟩, ⟨1024, 6553⟩, ⟨6144, 410⟩]⟩
theorem catalog16_valid : valid catalog16 = true := by decide
def catalog17 : Certificate := ⟨16, 13, [7504, 1365, 5462, 5732, 6264, 125, 4222, 8064, 1925, 6022, 2457, 6554, 415, 6824, 685, 4782], [⟨7, 1360⟩, ⟨10385, 6144⟩, ⟨20770, 5⟩, ⟨33348, 4102⟩, ⟨8, 5732⟩, ⟨112, 120⟩, ⟨896, 1920⟩, ⟨1024, 2457⟩, ⟨6144, 410⟩, ⟨57344, 680⟩]⟩
theorem catalog17_valid : valid catalog17 = true := by decide
def catalog18 : Certificate := ⟨14, 20, [1020768, 711242, 37743, 844684, 984048, 674522, 1023, 1047552, 374053, 64527, 203891, 1010832, 337333, 27807], [⟨903, 36864⟩, ⟨17, 983904⟩, ⟨34, 674378⟩, ⟨68, 879⟩, ⟨8, 844684⟩, ⟨14448, 144⟩, ⟨2176, 1010688⟩, ⟨4352, 337189⟩, ⟨8704, 27663⟩, ⟨1024, 203891⟩]⟩
theorem catalog18_valid : valid catalog18 = true := by decide
def catalog19 : Certificate := ⟨13, 13, [7788, 5896, 557, 1102, 6256, 8064, 2725, 3270, 1935, 7089, 7634, 2295, 403], [⟨269, 12⟩, ⟨581, 544⟩, ⟨1161, 1088⟩, ⟨1585, 6144⟩, ⟨2, 5896⟩, ⟨6980, 1⟩, ⟨7560, 2⟩, ⟨2064, 112⟩, ⟨288, 1920⟩, ⟨2240, 2180⟩, ⟨5632, 400⟩]⟩
theorem catalog19_valid : valid catalog19 = true := by decide
def catalog20 : Certificate := ⟨18, 14, [15968, 13428, 10054, 1639, 14456, 11082, 8542, 2667, 127, 16256, 13716, 7841, 5301, 1927, 14744, 6329, 2955, 415], [⟨119, 8256⟩, ⟨6147, 5152⟩, ⟨68257, 2560⟩, ⟨136514, 20⟩, ⟨8204, 1540⟩, ⟨204900, 258⟩, ⟨392, 99⟩, ⟨32784, 6200⟩, ⟨197088, 8⟩, ⟨1536, 13696⟩, ⟨243712, 129⟩, ⟨16384, 14744⟩]⟩
theorem catalog20_valid : valid catalog20 = true := by decide
def catalog21 : Certificate := ⟨16, 16, [54484, 63712, 40582, 6375, 57592, 34462, 43690, 255, 65280, 21845, 31073, 7943, 59160, 24953, 1823, 11051], [⟨119, 32896⟩, ⟨513, 21588⟩, ⟨3342, 6144⟩, ⟨9234, 24672⟩, ⟨18468, 1542⟩, ⟨136, 231⟩, ⟨28848, 24⟩, ⟨32832, 10794⟩, ⟨4352, 59136⟩, ⟨60928, 257⟩]⟩
theorem catalog21_valid : valid catalog21 = true := by decide
#print axioms rowLift
#print axioms colLift
#print axioms transpose
#print axioms restrict
#print axioms star
#print axioms close_extensive
#print axioms close_monotone
#print axioms close_exact_forms
#print axioms close_idempotent
#print axioms child_forms
#print axioms lectic_step
#print axioms mod101_exact
#print axioms checked_cell
#print axioms catalog1_valid
#print axioms catalog2_valid
#print axioms catalog3_valid
#print axioms catalog4_valid
#print axioms catalog5_valid
#print axioms catalog6_valid
#print axioms catalog7_valid
#print axioms catalog8_valid
#print axioms catalog9_valid
#print axioms catalog10_valid
#print axioms catalog11_valid
#print axioms catalog12_valid
#print axioms catalog13_valid
#print axioms catalog14_valid
#print axioms catalog15_valid
#print axioms catalog16_valid
#print axioms catalog17_valid
#print axioms catalog18_valid
#print axioms catalog19_valid
#print axioms catalog20_valid
#print axioms catalog21_valid
end RankSixLift142
