import Std
namespace MaxVolume58
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- A rectangle partition is a unique rectangle label on every 1-cell,
-- and none on every 0-cell. Empty labels do not change the upper bound.
def Partition {A B K : Type} (M : A → B → Prop)
    (L : K → A → Prop) (R : K → B → Prop) : Prop :=
  (∀ a b, M a b ↔ ∃ k, L k a ∧ R k b) ∧
  (∀ a b k l, L k a → R k b → L l a → R l b → k = l)

theorem restrict {A B C D K : Type} {M : A → B → Prop}
    {L : K → A → Prop} {R : K → B → Prop} (h : Partition M L R)
    (f : C → A) (g : D → B) :
    Partition (fun c d => M (f c) (g d))
      (fun k c => L k (f c)) (fun k d => R k (g d)) := by
  exact ⟨fun c d => h.1 (f c) (g d), fun c d k l => h.2 (f c) (g d) k l⟩

theorem transpose {A B K : Type} {M : A → B → Prop}
    {L : K → A → Prop} {R : K → B → Prop} (h : Partition M L R) :
    Partition (fun b a => M a b) R L := by
  constructor
  · intro b a
    change M a b ↔ ∃ k, R k b ∧ L k a
    rw [h.1 a b]
    exact ⟨fun ⟨k,hl,hr⟩ => ⟨k,hr,hl⟩, fun ⟨k,hr,hl⟩ => ⟨k,hl,hr⟩⟩
  · intro b a k l hk hk' hl hl'
    exact h.2 a b k l hk' hk hl' hl

-- Simultaneous disjoint-sum row decompositions preserve the rectangle cap.
-- Crucially the selected atoms may depend on the row, not on the column.
theorem liftRows {A B C K : Type} {M : C → B → Prop} {T : A → B → Prop}
    {select : C → A → Prop} {L : K → A → Prop} {R : K → B → Prop}
    (h : Partition T L R)
    (eqv : ∀ c b, M c b ↔ ∃ a, select c a ∧ T a b)
    (uniqueAtom : ∀ c b a a', select c a → T a b →
       select c a' → T a' b → a = a') :
    Partition M (fun k c => ∃ a, select c a ∧ L k a) R := by
  constructor
  · intro c b
    constructor
    · intro hm
      rcases (eqv c b).mp hm with ⟨a,hs,ht⟩
      rcases (h.1 a b).mp ht with ⟨k,hl,hr⟩
      exact ⟨k,⟨a,hs,hl⟩,hr⟩
    · rintro ⟨k,⟨a,hs,hl⟩,hr⟩
      exact (eqv c b).mpr ⟨a,hs,(h.1 a b).mpr ⟨k,hl,hr⟩⟩
  · rintro c b k l ⟨a,ha,hl⟩ hr ⟨a',ha',hl'⟩ hr'
    have he := uniqueAtom c b a a' ha ((h.1 a b).mpr ⟨k,hl,hr⟩)
      ha' ((h.1 a' b).mpr ⟨l,hl',hr'⟩)
    subst a'
    exact h.2 a b k l hl hr hl' hr'

theorem liftCols {A B C K : Type} {M : A → C → Prop} {T : A → B → Prop}
    {select : C → B → Prop} {L : K → A → Prop} {R : K → B → Prop}
    (h : Partition T L R)
    (eqv : ∀ a c, M a c ↔ ∃ b, select c b ∧ T a b)
    (uniqueAtom : ∀ a c b b', select c b → T a b →
       select c b' → T a b' → b = b') :
    Partition M L (fun k c => ∃ b, select c b ∧ R k b) := by
  exact transpose (liftRows (transpose h) (fun c a => eqv a c)
    (fun c a b b' => uniqueAtom a c b b'))

-- The exact pivot branch lemma used in maximal-clique enumeration.
-- S is a maximal clique, and the pivot is adjacent to every fixed vertex.
theorem pivotBranch {V : Type} {adj : V → V → Prop} {S fixed P : V → Prop}
    (loopless : ∀ v, ¬ adj v v)
    (maximal : ∀ v, (∀ s, S s → v ≠ s → adj v s) → S v)
    (cover : ∀ s, S s → fixed s ∨ P s)
    (p : V) (hp : ∀ v, fixed v → adj p v) :
    ∃ v, S v ∧ P v ∧ ¬ adj p v := by
  classical
  by_cases hs : S p
  · have hh := cover p hs
    rcases hh with hf | hP
    · exact False.elim (loopless p (hp p hf))
    · exact ⟨p,hs,hP,loopless p⟩
  · by_cases hn : ∃ v, S v ∧ P v ∧ ¬ adj p v
    · exact hn
    · exfalso
      apply hs
      apply maximal
      intro s hS _
      rcases cover s hS with hf | hP
      · exact hp s hf
      · by_cases hps : adj p s
        · exact hps
        · exact False.elim (hn ⟨s,hS,hP,hps⟩)

-- Strictly inadequate neighbor capacity cannot contain a required clique.
theorem neighborCapacity {V : Type} {adj : V → V → Prop} (p : V)
    (members candidates : List V) (hnd : members.Nodup)
    (hsub : ∀ v ∈ members, v ∈ candidates ∧ adj p v)
    (a : Nat) (need : a ≤ members.length)
    : a ≤ candidates.length := by
  exact Nat.le_trans need (hnd.length_le_of_subset (fun v hv => (hsub v hv).1))

-- Finite literal catalogue; all 21 cases are checked directly by kernel reduction.
structure Cert where
  m : Nat
  rows : List Nat
  rects : List (Nat × Nat)

def check (c : Cert) : Bool := c.rects.length ≤ 12 &&
  (List.range c.rows.length).all (fun i => (List.range c.m).all (fun j =>
    (c.rects.filter (fun (r,s) => r.testBit i && s.testBit j)).length ==
      if (c.rows[i]!).testBit j then 1 else 0))

def catalogue : List Cert := [
  ⟨13, [274, 7264, 5700, 1127, 6264, 4700, 127, 8064, 3491, 1927, 7064, 2217, 653], [(1137, 16), (769, 258), (910, 1024), (18, 6240), (36, 4676), (72, 103), (7280, 8), (1152, 7040), (2304, 2209), (4608, 645)]⟩,
  ⟨14, [2340, 12872, 4681, 15472, 7281, 8318, 127, 16256, 8065, 9102, 911, 9362, 1171], [(1, 2340), (6, 4680), (2730, 8192), (5460, 1), (24, 7280), (96, 126), (384, 8064), (1536, 910), (6144, 1170)]⟩,
  ⟨15, [28864, 2602, 23692, 4303, 24816, 19644, 255, 32512, 13123, 7951, 28464, 9075, 1301], [(909, 4096), (17, 24768), (3186, 32), (514, 2570), (108, 140), (1188, 19456), (2376, 67), (7280, 16), (3456, 8960), (4608, 1285)]⟩,
  ⟨14, [1076, 14528, 11942, 2247, 12536, 8874, 255, 16128, 7509, 3847, 14136, 4441, 779], [(773, 1028), (1105, 48), (910, 2048), (18, 12480), (36, 8866), (72, 199), (7280, 8), (1152, 14080), (2304, 4433), (4608, 771)]⟩,
  ⟨13, [7232, 564, 2854, 3143, 4216, 6506, 127, 8064, 1685, 3975, 5048, 5337, 395], [(649, 3072), (2097, 4160), (774, 516), (1106, 48), (36, 2338), (72, 71), (7280, 8), (1152, 4992), (2304, 1169), (4608, 387)]⟩,
  ⟨13, [7540, 7744, 1109, 2150, 4216, 8064, 1429, 2470, 3783, 4536, 5849, 6890, 255], [(1, 5428), (2315, 2112), (1058, 5632), (20, 80), (324, 1029), (4232, 38), (2576, 4136), (160, 2432), (576, 400), (2304, 642), (5120, 217)]⟩,
  ⟨14, [10920, 3276, 12528, 253, 254, 16128, 3853, 13105, 5461, 3854, 13106, 5462, 831], [(1, 10920), (30, 192), (578, 3084), (1156, 12336), (4120, 60), (4552, 1), (7696, 2), (32, 16128), (5824, 768), (2304, 5460)]⟩,
  ⟨15, [27304, 19660, 28912, 253, 16638, 32512, 3853, 13105, 5461, 20238, 29490, 21846, 831], [(1, 27304), (22, 16576), (578, 3084), (1156, 12336), (8, 252), (4552, 1), (4112, 62), (32, 31744), (5856, 768), (2304, 5460), (3584, 16386)]⟩,
  ⟨13, [5460, 5732, 6264, 125, 4222, 8064, 1925, 2457, 2729, 6022, 6554, 6826, 415, 687], [(3, 5188), (5249, 272), (10498, 544), (28, 120), (3108, 6144), (12360, 5), (528, 4102), (608, 1920), (384, 2185), (15360, 138)]⟩,
  ⟨13, [6824, 4912, 7228, 61, 4158, 8128, 961, 3277, 1365, 5058, 7374, 5462, 207], [(1, 6824), (2, 4912), (28, 60), (36, 7168), (456, 1), (3600, 4098), (608, 960), (1152, 3276), (2304, 1364), (4096, 207)]⟩,
  ⟨16, [60072, 52428, 61680, 16637, 33022, 65280, 20237, 29489, 21845, 36622, 45874, 38230, 831], [(25, 168), (33, 59904), (2, 52428), (4, 61680), (2328, 84), (456, 16385), (3600, 32770), (2336, 5376), (576, 3852), (1152, 13104), (4096, 831)]⟩,
  ⟨14, [13652, 13924, 14456, 4221, 8318, 16256, 6021, 6553, 6825, 10118, 10650, 10922, 415, 687], [(3, 13380), (5249, 272), (10498, 544), (28, 120), (36, 14336), (72, 4101), (528, 8198), (608, 1920), (384, 6281), (3072, 10378), (12288, 143)]⟩,
  ⟨14, [15016, 13104, 15420, 4157, 8254, 16320, 5057, 7373, 5461, 9154, 11470, 9558, 207], [(3, 12832), (1153, 2184), (2306, 272), (28, 60), (36, 15360), (456, 4097), (3600, 8194), (608, 960), (3456, 1092), (4096, 207)]⟩,
  ⟨13, [7516, 6548, 7704, 2077, 4126, 8160, 2533, 3689, 2721, 4582, 5738, 4770, 111], [(25, 28), (33, 7488), (2, 6548), (4, 7704), (456, 2049), (3600, 4098), (2336, 672), (576, 484), (1152, 1640), (4096, 111)]⟩,
  ⟨18, [254432, 177482, 211340, 8687, 246256, 169306, 203164, 511, 261632, 58979, 92837, 15887, 253456, 50803, 84661, 7711], [(3855, 8192), (85, 196992), (8721, 49248), (170, 330), (4386, 168960), (34884, 6156), (17544, 165), (61680, 16), (21760, 84480), (43520, 1539)]⟩,
  ⟨14, [15696, 5461, 9558, 13924, 14456, 4221, 8318, 16256, 6021, 10118, 6553, 10650, 415, 15016, 4781, 8878], [(903, 1280), (51, 4176), (10385, 10240), (20770, 5), (68, 8278), (8, 13924), (57456, 40), (24960, 4736), (33280, 8838), (1024, 6553), (6144, 410)]⟩,
  ⟨13, [7504, 1365, 5462, 5732, 6264, 125, 4222, 8064, 1925, 6022, 2457, 6554, 415, 6824, 685, 4782], [(7, 1360), (10385, 6144), (20770, 5), (33348, 4102), (8, 5732), (112, 120), (896, 1920), (1024, 2457), (6144, 410), (57344, 680)]⟩,
  ⟨20, [1020768, 711242, 37743, 844684, 984048, 674522, 1023, 1047552, 374053, 64527, 203891, 1010832, 337333, 27807], [(903, 36864), (17, 983904), (34, 674378), (68, 879), (8, 844684), (14448, 144), (2176, 1010688), (4352, 337189), (8704, 27663), (1024, 203891)]⟩,
  ⟨13, [7788, 5896, 557, 1102, 6256, 8064, 2725, 3270, 1935, 7089, 7634, 2295, 403], [(269, 12), (581, 544), (1161, 1088), (1585, 6144), (2, 5896), (6980, 1), (7560, 2), (2064, 112), (288, 1920), (2240, 2180), (5632, 400)]⟩,
  ⟨14, [15968, 13428, 10054, 1639, 14456, 11082, 8542, 2667, 127, 16256, 13716, 7841, 5301, 1927, 14744, 6329, 2955, 415], [(119, 8256), (6147, 5152), (68257, 2560), (136514, 20), (8204, 1540), (204900, 258), (392, 99), (32784, 6200), (197088, 8), (1536, 13696), (243712, 129), (16384, 14744)]⟩,
  ⟨16, [54484, 63712, 40582, 6375, 57592, 34462, 43690, 255, 65280, 21845, 31073, 7943, 59160, 24953, 1823, 11051], [(119, 32896), (513, 21588), (3342, 6144), (9234, 24672), (18468, 1542), (136, 231), (28848, 24), (32832, 10794), (4352, 59136), (60928, 257)]⟩
]

theorem catalogueChecked : catalogue.all check = true := by decide

theorem catalogueCellCount (c : Cert) (hc : c ∈ catalogue) (i j : Nat)
    (hi : i < c.rows.length) (hj : j < c.m) :
    (c.rects.filter (fun (r,s) => r.testBit i && s.testBit j)).length =
      if (c.rows[i]!).testBit j then 1 else 0 := by
  have h := List.all_eq_true.mp catalogueChecked c hc
  have h' := (Bool.and_eq_true_iff.mp h).2
  exact beq_iff_eq.mp (List.all_eq_true.mp (List.all_eq_true.mp h' i (List.mem_range.mpr hi)) j (List.mem_range.mpr hj))

theorem catalogueCap (c : Cert) (hc : c ∈ catalogue) : c.rects.length ≤ 12 := by
  have h := List.all_eq_true.mp catalogueChecked c hc
  exact of_decide_eq_true (Bool.and_eq_true_iff.mp h).1

#print axioms restrict
#print axioms transpose
#print axioms liftRows
#print axioms liftCols
#print axioms pivotBranch
#print axioms neighborCapacity
#print axioms catalogueChecked
#print axioms catalogueCellCount
#print axioms catalogueCap
end MaxVolume58
