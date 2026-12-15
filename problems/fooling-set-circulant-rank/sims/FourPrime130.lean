import Std

set_option maxHeartbeats 0
set_option exponentiation.threshold 100000
set_option maxRecDepth 100000

namespace FourPrime130

-- A truth table on n Boolean variables is a natural number with 2^n bits.
def ones (n : Nat) : Nat := 2^n - 1

def varTable : Nat → Nat → Nat
  | 0, _ => 0
  | n+1, i =>
    if i = n then ones (2^n) <<< 2^n
    else let v := varTable n i; v ||| (v <<< 2^n)

theorem varTable_bit (n i m : Nat) (hi : i < n) :
    (varTable n i).testBit m = (decide (m < 2^n) && m.testBit i) := by
  induction n generalizing i m with
  | zero => omega
  | succ n ih =>
    rw [varTable]
    by_cases hin : i = n
    · subst i
      rw [ite_eq_left rfl]
      rw [Nat.testBit_shiftLeft]
      unfold ones
      rw [Nat.testBit_two_pow_sub_one]
      rw [Nat.pow_succ]
      by_cases hlow : m < 2^n
      · have hb := Nat.testBit_lt_two_pow hlow
        simp [show ¬ 2^n ≤ m by omega, hb]
      · by_cases hhigh : m < 2^n * 2
        · have hb : m.testBit n = true := by
            have hm : m = 2^n + (m - 2^n) := by omega
            rw [hm, Nat.testBit_two_pow_add_eq]
            rw [Nat.testBit_lt_two_pow (by omega : m - 2^n < 2^n)]
            rfl
          simp [show 2^n ≤ m by omega, show m - 2^n < 2^n by omega, hhigh, hb]
        · simp [show ¬ m - 2^n < 2^n by omega, hhigh]
    · have hsmall : i < n := by omega
      simp only [ite_eq_right hin, Nat.testBit_or, Nat.testBit_shiftLeft, ih i m hsmall,
        ih i (m - 2^n) hsmall, Nat.pow_succ]
      by_cases hlow : m < 2^n
      · simp [hlow, show ¬ 2^n ≤ m by omega, show m < 2^n * 2 by omega]
      · by_cases hhigh : m < 2^n * 2
        · have heq : m.testBit i = (m - 2^n).testBit i := by
            have hm : m = 2^n + (m - 2^n) := by omega
            calc
              m.testBit i = (2^n + (m - 2^n)).testBit i := congrArg (fun x : Nat => x.testBit i) hm
              _ = (m - 2^n).testBit i := Nat.testBit_two_pow_add_gt hsmall _
          simp [hlow, show 2^n ≤ m by omega, hhigh, show m - 2^n < 2^n by omega, heq]
        · simp [hlow, hhigh, show ¬ m - 2^n < 2^n by omega]

inductive F where
  | bot | top | var (i : Fin 16) | and (f g : F) | or (f g : F)

def F.eval (m : Nat) : F → Bool
  | .bot => false
  | .top => true
  | .var i => m.testBit i.val
  | .and f g => f.eval m && g.eval m
  | .or f g => f.eval m || g.eval m

def F.table : F → Nat
  | .bot => 0
  | .top => ones (2^16)
  | .var i => varTable 16 i.val
  | .and f g => f.table &&& g.table
  | .or f g => f.table ||| g.table

theorem F.table_bit (f : F) (m : Nat) (hm : m < 2^16) :
    f.table.testBit m = f.eval m := by
  induction f with
  | bot => simp [F.table, F.eval]
  | top =>
    change (2^(2^16) - 1).testBit m = true
    rw [Nat.testBit_two_pow_sub_one]
    exact decide_eq_true hm
  | var i => simp [F.table, F.eval, varTable_bit 16 i.val m i.isLt, hm]
  | and f g hf hg => simp [F.table, F.eval, hf, hg]
  | or f g hf hg => simp [F.table, F.eval, hf, hg]

def allF : List F → F
  | [] => .top
  | x :: xs => .and x (allF xs)

def anyF : List F → F
  | [] => .bot
  | x :: xs => .or x (anyF xs)

theorem allF_eval (fs : List F) (m : Nat) :
    (allF fs).eval m = true ↔ ∀ f ∈ fs, f.eval m = true := by
  induction fs with
  | nil => simp [allF, F.eval]
  | cons f fs ih => simp [allF, F.eval, ih]

theorem anyF_eval (fs : List F) (m : Nat) :
    (anyF fs).eval m = true ↔ ∃ f ∈ fs, f.eval m = true := by
  induction fs with
  | nil => simp [anyF, F.eval]
  | cons f fs ih => simp [anyF, F.eval, ih]

def indices : List (Fin 16) := List.finRange 16

def pairOK (even : Bool) (i j k : Fin 16) : Bool :=
  let lo := i.val ^^^ j.val
  let hi0 := i.val ||| j.val
  let hi := if even && i.val.testBit 0 && j.val.testBit 0 then hi0 ^^^ 1 else hi0
  (k.val &&& lo == lo) && (k.val &&& hi == k.val)

def targetF (even : Bool) (k : Fin 16) : F :=
  anyF (indices.flatMap fun i => (indices.filter fun j => pairOK even i j k).map fun j => F.and (.var i) (.var j))

def coverF (even : Bool) : F := allF (indices.map (targetF even))

def subsetF (k : Nat) : F := allF ((indices.filter fun i => k.testBit i.val).map F.var)

def hasSubsetF (ks : List Nat) : F := anyF (ks.map subsetF)

theorem targetF_eval (even : Bool) (k : Fin 16) (m : Nat) :
    (targetF even k).eval m = true ↔ ∃ i j : Fin 16,
      pairOK even i j k = true ∧ m.testBit i.val = true ∧ m.testBit j.val = true := by
  simp only [targetF, anyF_eval, List.mem_flatMap, List.mem_map, List.mem_filter, indices, List.mem_finRange, true_and]
  constructor
  · rintro ⟨f, ⟨i, j, hj, rfl⟩, hf⟩
    exact ⟨i, j, hj, (Bool.and_eq_true_iff.mp hf).1, (Bool.and_eq_true_iff.mp hf).2⟩
  · rintro ⟨i,j,hij,hi,hj⟩
    exact ⟨_, ⟨i,j,hij,rfl⟩, Bool.and_eq_true_iff.mpr ⟨hi,hj⟩⟩

theorem coverF_eval (even : Bool) (m : Nat) :
    (coverF even).eval m = true ↔ ∀ k : Fin 16, ∃ i j : Fin 16,
      pairOK even i j k = true ∧ m.testBit i.val = true ∧ m.testBit j.val = true := by
  simp [coverF, allF_eval, targetF_eval, indices]

theorem subsetF_eval (k m : Nat) :
    (subsetF k).eval m = true ↔ ∀ i : Fin 16, k.testBit i.val = true → m.testBit i.val = true := by
  simp [subsetF, allF_eval, indices, F.eval]

theorem hasSubsetF_eval (ks : List Nat) (m : Nat) :
    (hasSubsetF ks).eval m = true ↔ ∃ k ∈ ks, ∀ i : Fin 16,
      k.testBit i.val = true → m.testBit i.val = true := by
  simp only [hasSubsetF, anyF_eval, List.mem_map]
  constructor
  · rintro ⟨f, ⟨k, hk, rfl⟩, hf⟩
    exact ⟨k, hk, (subsetF_eval k m).mp hf⟩
  · rintro ⟨k,hk,h⟩
    exact ⟨_, ⟨k,hk,rfl⟩, (subsetF_eval k m).mpr h⟩

theorem cover_cert_sound (even : Bool) (ks : List Nat)
    (cert : (coverF even).table &&& (hasSubsetF ks).table = (coverF even).table)
    (m : Nat) (hm : m < 2^16)
    (hcover : ∀ k : Fin 16, ∃ i j : Fin 16,
      pairOK even i j k = true ∧ m.testBit i.val = true ∧ m.testBit j.val = true) :
    ∃ k ∈ ks, ∀ i : Fin 16, k.testBit i.val = true → m.testBit i.val = true := by
  have h := congrArg (fun x : Nat => x.testBit m) cert
  simp only [Nat.testBit_and, F.table_bit _ _ hm] at h
  rw [(coverF_eval even m).mpr hcover] at h
  exact (hasSubsetF_eval ks m).mp (by simpa using h)


def oddGroup0 : List Nat := [510, 680, 854, 856, 868, 872, 916, 920, 932, 1224, 1334, 1336]
def oddGroup1 : List Nat := [1378, 1384, 1426, 1432, 1474, 1588, 1592, 1618, 1624, 1632, 1696, 1728]
def oddGroup2 : List Nat := [1936, 2176, 2356, 2360, 2386, 2392, 2416, 2600, 2612, 2656, 3144, 3154]
def oddGroup3 : List Nat := [3168, 3870, 4320, 4382, 4396, 4426, 4456, 4486, 4516, 4546, 4636, 4652]
def oddGroup4 : List Nat := [4678, 4680, 4708, 4744, 4800, 4996, 5146, 5158, 5160, 5194, 5218, 5256]
def oddGroup5 : List Nat := [5280, 5506, 5656, 5668, 5698, 5760, 6166, 6184, 6196, 6216, 6226, 6240]
def oddGroup6 : List Nat := [6676, 6720, 7186, 7200, 7680, 8320, 8476, 8492, 8518, 8524, 8548, 8732]
def oddGroup7 : List Nat := [8744, 8776, 9238, 9244, 9256, 9286, 9288, 9312, 9748, 9792, 10240, 12358]
def oddGroup8 : List Nat := [12360, 12384, 13110, 13318, 13320, 13824, 16512, 16666, 16678, 16682, 16714, 16738]
def oddGroup9 : List Nat := [16918, 16922, 16934, 16936, 16968, 16992, 17434, 17448, 17480, 17938, 17952, 18432]
def oddGroup10 : List Nat := [20518, 20520, 20576, 20998, 21000, 21846, 22016, 24576, 32768]
def oddMasks : List Nat := oddGroup0 ++ oddGroup1 ++ oddGroup2 ++ oddGroup3 ++ oddGroup4 ++ oddGroup5 ++ oddGroup6 ++ oddGroup7 ++ oddGroup8 ++ oddGroup9 ++ oddGroup10

def evenGroup0 : List Nat := [510, 765, 854, 857, 860, 869, 872, 884, 916, 922, 934, 937]
def evenGroup1 : List Nat := [940, 952, 984, 996, 1224, 1334, 1337, 1340, 1379, 1388, 1394, 1400]
def evenGroup2 : List Nat := [1427, 1436, 1458, 1464, 1474, 1589, 1592, 1619, 1628, 1649, 1699, 1708]
def evenGroup3 : List Nat := [1713, 1729, 1844, 1874, 1880, 1889, 1904, 1938, 1953, 1956, 1968, 1984]
def evenGroup4 : List Nat := [2244, 2356, 2362, 2387, 2396, 2418, 2467, 2476, 2482, 2498, 2614, 2617]
def evenGroup5 : List Nat := [2620, 2659, 2668, 2673, 2676, 2707, 2716, 2737, 2740, 2753, 2872, 2898]
def evenGroup6 : List Nat := [2904, 2913, 2928, 2962, 2977, 2980, 2992, 3008, 3144, 3154, 3169, 3184]
def evenGroup7 : List Nat := [3204, 3218, 3233, 3248, 3264, 3384, 3636, 3870, 3885, 4320, 4382, 4397]
def evenGroup8 : List Nat := [4412, 4427, 4430, 4460, 4472, 4487, 4494, 4524, 4532, 4546, 4637, 4652]
def evenGroup9 : List Nat := [4679, 4685, 4724, 4747, 4749, 4792, 4801, 4892, 4934, 4937, 4940, 4964]
def evenGroup10 : List Nat := [4998, 5001, 5004, 5016, 5056, 5147, 5150, 5159, 5165, 5174, 5177, 5180]
def evenGroup11 : List Nat := [5195, 5198, 5219, 5228, 5234, 5240, 5260, 5291, 5296, 5660, 5684, 5699]
def evenGroup12 : List Nat := [5708, 5744, 5763, 5912, 5924, 5954, 5960, 5984, 6017, 6020, 6032, 6167]
def evenGroup13 : List Nat := [6174, 6187, 6189, 6198, 6201, 6204, 6220, 6243, 6257, 6260, 6279, 6286]
def evenGroup14 : List Nat := [6316, 6320, 6456, 6512, 6547, 6684, 6731, 6796, 6932, 6952, 6976, 7040]
def evenGroup15 : List Nat := [7186, 7201, 7216, 7680, 8400, 8476, 8494, 8519, 8526, 8564, 8587, 8590]
def evenGroup16 : List Nat := [8632, 8642, 8734, 8749, 8764, 8779, 8781, 8796, 8824, 8839, 8845, 8860]
def evenGroup17 : List Nat := [8884, 8897, 9004, 9030, 9033, 9036, 9060, 9094, 9097, 9100, 9112, 9152]
def evenGroup18 : List Nat := [9239, 9246, 9259, 9261, 9270, 9273, 9276, 9291, 9293, 9308, 9328, 9356]
def evenGroup19 : List Nat := [9363, 9394, 9400, 9516, 9548, 9607, 9780, 9827, 9904, 10004, 10024, 10048]
def evenGroup20 : List Nat := [10112, 10267, 10270, 10279, 10285, 10294, 10297, 10300, 10316, 10327, 10352, 10375]
def evenGroup21 : List Nat := [10381, 10387, 10396, 10417, 10420, 10540, 10552, 10563, 10627, 10636, 10672, 11032]
def evenGroup22 : List Nat := [11044, 11074, 11080, 11104, 11137, 11140, 11152, 11282, 11297, 11312, 11520, 12358]
def evenGroup23 : List Nat := [12361, 12364, 12384, 12422, 12425, 12428, 12432, 12480, 12588, 12828, 13110, 13113]
def evenGroup24 : List Nat := [13318, 13321, 13324, 13824, 14342, 14345, 14348, 14592, 15360, 16519, 16524, 16531]
def evenGroup25 : List Nat := [16555, 16560, 16576, 16667, 16670, 16679, 16694, 16715, 16718, 16739, 16754, 16919]
def evenGroup26 : List Nat := [16939, 16941, 16953, 16973, 17009, 17174, 17193, 17212, 17225, 17228, 17249, 17264]
def evenGroup27 : List Nat := [17286, 17298, 17435, 17438, 17453, 17465, 17468, 17483, 17484, 17528, 17939, 17969]
def evenGroup28 : List Nat := [18194, 18209, 18224, 18248, 18308, 18439, 18444, 18486, 18548, 18571, 18691, 18738]
def evenGroup29 : List Nat := [18955, 19200, 19456, 20519, 20525, 20534, 20537, 20540, 20579, 20588, 20592, 20999]
def evenGroup30 : List Nat := [21005, 21254, 21257, 21260, 21344, 21392, 21847, 22019, 22028, 22064, 22272, 22832]
def evenGroup31 : List Nat := [24595, 24606, 24624, 24668, 24739, 24835, 24846, 25123, 25344, 25868, 26755, 27139]
def evenGroup32 : List Nat := [28672, 32843, 32844, 32855, 32867, 32880, 32960, 33047, 33054, 33067, 33078, 33166]
def evenGroup33 : List Nat := [33202, 33307, 33319, 33325, 33337, 33415, 33421, 33427, 33457, 33558, 33577, 33596]
def evenGroup34 : List Nat := [33609, 33633, 33670, 33676, 33682, 33712, 33803, 33804, 33849, 33863, 33976, 34055]
def evenGroup35 : List Nat := [34307, 34353, 34560, 34846, 34855, 34861, 34870, 34876, 34951, 34956, 34996, 35107]
def evenGroup36 : List Nat := [35122, 35602, 35617, 35632, 35656, 35716, 35840, 36899, 36909, 36912, 36947, 37036]
def evenGroup37 : List Nat := [37139, 37379, 37389, 37632, 37955, 38147, 39436, 40987, 40990, 41014, 41017, 41020]
def evenGroup38 : List Nat := [41107, 41116, 41136, 41227, 41230, 41734, 41737, 41740, 41824, 41872, 42544, 43267]
def evenGroup39 : List Nat := [43276, 43312, 43691, 43776, 45056, 49152]
def evenMasks : List Nat := evenGroup0 ++ evenGroup1 ++ evenGroup2 ++ evenGroup3 ++ evenGroup4 ++ evenGroup5 ++ evenGroup6 ++ evenGroup7 ++ evenGroup8 ++ evenGroup9 ++ evenGroup10 ++ evenGroup11 ++ evenGroup12 ++ evenGroup13 ++ evenGroup14 ++ evenGroup15 ++ evenGroup16 ++ evenGroup17 ++ evenGroup18 ++ evenGroup19 ++ evenGroup20 ++ evenGroup21 ++ evenGroup22 ++ evenGroup23 ++ evenGroup24 ++ evenGroup25 ++ evenGroup26 ++ evenGroup27 ++ evenGroup28 ++ evenGroup29 ++ evenGroup30 ++ evenGroup31 ++ evenGroup32 ++ evenGroup33 ++ evenGroup34 ++ evenGroup35 ++ evenGroup36 ++ evenGroup37 ++ evenGroup38 ++ evenGroup39

theorem odd_cover_cert : (coverF false).table &&& (hasSubsetF oddMasks).table = (coverF false).table := by decide +kernel

theorem odd_cover_classification (m : Nat) (hm : m < 2^16)
    (hcover : ∀ k : Fin 16, ∃ i j : Fin 16,
      pairOK false i j k = true ∧ m.testBit i.val = true ∧ m.testBit j.val = true) :
    ∃ k ∈ oddMasks, ∀ i : Fin 16, k.testBit i.val = true → m.testBit i.val = true :=
  cover_cert_sound false oddMasks odd_cover_cert m hm hcover

theorem even_cover_cert : (coverF true).table &&& (hasSubsetF evenMasks).table = (coverF true).table := by decide +kernel

theorem even_cover_classification (m : Nat) (hm : m < 2^16)
    (hcover : ∀ k : Fin 16, ∃ i j : Fin 16,
      pairOK true i j k = true ∧ m.testBit i.val = true ∧ m.testBit j.val = true) :
    ∃ k ∈ evenMasks, ∀ i : Fin 16, k.testBit i.val = true → m.testBit i.val = true :=
  cover_cert_sound true evenMasks even_cover_cert m hm hcover

#print axioms odd_cover_classification
#print axioms even_cover_classification

-- Sparse signed polynomial arithmetic. The normalizer merges equal exponent
-- triples; its soundness and nonnegative-coefficient criterion are proved.
structure Term where
  c : Int
  ea : Nat
  eb : Nat
  ec : Nat
  deriving DecidableEq, Repr

def Term.eval (a b c : Int) (m : Term) : Int := m.c * a^m.ea * b^m.eb * c^m.ec

abbrev Poly := List Term

def Poly.eval (a b c : Int) : Poly → Int
  | [] => 0
  | m::ms => m.eval a b c + Poly.eval a b c ms

def Term.same (x y : Term) : Bool := x.ea == y.ea && x.eb == y.eb && x.ec == y.ec

def Poly.insert (m : Term) : Poly → Poly
  | [] => [m]
  | n::ns => if m.same n then {n with c := m.c + n.c} :: ns else n :: Poly.insert m ns

def Poly.norm : Poly → Poly
  | [] => []
  | m::ms => Poly.insert m (Poly.norm ms)

def Poly.plus (x y : Poly) : Poly := Poly.norm (x ++ y)

def Poly.neg (x : Poly) : Poly := x.map fun m => {m with c := -m.c}

def Poly.minus (x y : Poly) : Poly := x.plus y.neg

def Term.times (x y : Term) : Term := ⟨x.c*y.c, x.ea+y.ea, x.eb+y.eb, x.ec+y.ec⟩

def Poly.times (x y : Poly) : Poly := Poly.norm (x.flatMap fun m => y.map (Term.times m))

def pc (z : Int) : Poly := [⟨z,0,0,0⟩]
def pa : Poly := [⟨1,1,0,0⟩]
def pb : Poly := [⟨1,0,1,0⟩]
def pd : Poly := [⟨1,0,0,1⟩]

@[simp] theorem eval_pc (a b c z : Int) : (pc z).eval a b c = z := by simp [pc, Poly.eval, Term.eval]
@[simp] theorem eval_pa (a b c : Int) : pa.eval a b c = a := by simp [pa, Poly.eval, Term.eval, Int.pow_succ]
@[simp] theorem eval_pb (a b c : Int) : pb.eval a b c = b := by simp [pb, Poly.eval, Term.eval, Int.pow_succ]
@[simp] theorem eval_pd (a b c : Int) : pd.eval a b c = c := by simp [pd, Poly.eval, Term.eval, Int.pow_succ]

theorem eval_insert (a b c : Int) (m : Term) (xs : Poly) :
    (Poly.insert m xs).eval a b c = m.eval a b c + xs.eval a b c := by
  induction xs with
  | nil => simp [Poly.insert, Poly.eval]
  | cons n ns ih =>
    simp only [Poly.insert]
    by_cases h : m.same n = true
    · rw [ite_eq_left h]
      simp only [Term.same, Bool.and_eq_true, beq_iff_eq] at h
      rcases h with ⟨⟨ha,hb⟩,hc⟩
      simp only [Poly.eval, Term.eval]
      rw [ha,hb,hc]
      grind
    · rw [ite_eq_right h]
      simp only [Poly.eval, ih]
      omega

theorem eval_norm (a b c : Int) (xs : Poly) : (Poly.norm xs).eval a b c = xs.eval a b c := by
  induction xs with
  | nil => rfl
  | cons m ms ih => simp [Poly.norm, Poly.eval, eval_insert, ih]

theorem eval_append (a b c : Int) (xs ys : Poly) :
    (xs ++ ys : Poly).eval a b c = xs.eval a b c + ys.eval a b c := by
  induction xs with
  | nil => simp [Poly.eval]
  | cons m ms ih => simp only [List.cons_append, Poly.eval, ih]; omega

@[simp] theorem eval_plus (a b c : Int) (x y : Poly) : (x.plus y).eval a b c = x.eval a b c + y.eval a b c := by
  simp [Poly.plus, eval_norm, eval_append]

@[simp] theorem eval_neg (a b c : Int) (x : Poly) : x.neg.eval a b c = -x.eval a b c := by
  induction x with
  | nil => simp [Poly.neg, Poly.eval]
  | cons m ms ih =>
    change Poly.eval a b c ({m with c := -m.c} :: Poly.neg ms) = _
    simp only [Poly.eval, Term.eval, ih]
    grind

@[simp] theorem eval_minus (a b c : Int) (x y : Poly) : (x.minus y).eval a b c = x.eval a b c - y.eval a b c := by
  simp [Poly.minus, Int.sub_eq_add_neg]

theorem eval_term_times (a b c : Int) (x y : Term) : (x.times y).eval a b c = x.eval a b c * y.eval a b c := by
  simp only [Term.times, Term.eval, Int.pow_add]
  grind

theorem eval_times_term (a b c : Int) (x : Term) (y : Poly) :
    Poly.eval a b c (y.map (Term.times x)) = x.eval a b c * y.eval a b c := by
  induction y with
  | nil => simp [Poly.eval]
  | cons m ms ih => simp only [List.map_cons, Poly.eval, eval_term_times, ih]; grind

@[simp] theorem eval_times (a b c : Int) (x y : Poly) : (x.times y).eval a b c = x.eval a b c * y.eval a b c := by
  unfold Poly.times
  rw [eval_norm]
  induction x with
  | nil => simp [Poly.eval]
  | cons m ms ih => simp only [List.flatMap_cons, eval_append, eval_times_term, ih, Poly.eval]; grind

def Poly.nonneg (x : Poly) : Bool := x.all fun m => 0 ≤ m.c

theorem eval_nonneg (a b c : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (x : Poly) (h : x.nonneg = true) : 0 ≤ x.eval a b c := by
  induction x with
  | nil => simp [Poly.eval]
  | cons m ms ih =>
    simp only [Poly.nonneg, List.all_cons, Bool.and_eq_true, decide_eq_true_eq] at h
    have h₁ : 0 ≤ m.eval a b c := Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg h.1 (Int.pow_nonneg ha)) (Int.pow_nonneg hb)) (Int.pow_nonneg hc)
    have h₂ : 0 ≤ Poly.eval a b c ms := ih h.2
    simp only [Poly.eval]
    omega

def pp (even : Bool) : Poly := if even then pc 2 else (pc 3).plus pa

def qq (even : Bool) : Poly := if even then (pc 3).plus pb else ((pp even).plus (pc 2)).plus pb

def ss (even : Bool) : Poly := ((qq even).plus (pc 2)).plus pd

def primeP (even : Bool) (a : Int) : Int := if even then 2 else 3+a

def primeQ (even : Bool) (a b : Int) : Int := if even then 3+b else primeP even a + 2+b

def primeS (even : Bool) (a b c : Int) : Int := primeQ even a b + 2+c

@[simp] theorem eval_pp (even : Bool) (a b c : Int) : (pp even).eval a b c = primeP even a := by cases even <;> simp [pp,primeP]
@[simp] theorem eval_qq (even : Bool) (a b c : Int) : (qq even).eval a b c = primeQ even a b := by cases even <;> simp [qq,primeQ]
@[simp] theorem eval_ss (even : Bool) (a b c : Int) : (ss even).eval a b c = primeS even a b c := by simp [ss,primeS]

def factP (i j : Nat) (p : Poly) : Poly := if i.testBit j then p.minus (pc 1) else pc 1

def fact (i j : Nat) (p : Int) : Int := if i.testBit j then p-1 else 1

def wP (i : Nat) (p q s t : Poly) : Poly := (((factP i 0 p).times (factP i 1 q)).times (factP i 2 s)).times (factP i 3 t)

def wt (i : Nat) (p q s t : Int) : Int := fact i 0 p * fact i 1 q * fact i 2 s * fact i 3 t

@[simp] theorem eval_factP (a b c : Int) (i j : Nat) (p : Poly) : (factP i j p).eval a b c = fact i j (p.eval a b c) := by simp [factP,fact]; split <;> simp
@[simp] theorem eval_wP (a b c : Int) (i : Nat) (p q s t : Poly) : (wP i p q s t).eval a b c = wt i (p.eval a b c) (q.eval a b c) (s.eval a b c) (t.eval a b c) := by simp [wP,wt]

def sumP : List Poly → Poly
  | [] => pc 0
  | x::xs => x.plus (sumP xs)

theorem eval_sumP (a b c : Int) (xs : List Poly) : (sumP xs).eval a b c = (xs.map (Poly.eval a b c)).sum := by
  induction xs with
  | nil => simp [sumP]
  | cons x xs ih => simp [sumP,ih]

def selected (m : Nat) : List Nat := (List.range 16).filter fun i => m.testBit i

def rankP (m : Nat) (p q s t : Poly) : Poly := sumP ((selected m).map fun i => wP i p q s t)

def rankCost (m : Nat) (p q s t : Int) : Int := ((selected m).map fun i => wt i p q s t).sum

@[simp] theorem eval_rankP (a b c : Int) (m : Nat) (p q s t : Poly) :
    (rankP m p q s t).eval a b c = rankCost m (p.eval a b c) (q.eval a b c) (s.eval a b c) (t.eval a b c) := by
  simp [rankP,rankCost,eval_sumP,List.map_map,Function.comp_def]

def R1 (p q s t : Int) : Int := p*t + q*s - 1

def R2 (p q s t : Int) : Int := p*q*s + t - 1

def r1P (p q s t : Poly) : Poly := ((p.times t).plus (q.times s)).minus (pc 1)

def r2P (p q s t : Poly) : Poly := (((p.times q).times s).plus t).minus (pc 1)

@[simp] theorem eval_r1P (a b c : Int) (p q s t : Poly) : (r1P p q s t).eval a b c = R1 (p.eval a b c) (q.eval a b c) (s.eval a b c) (t.eval a b c) := by simp [r1P,R1]
@[simp] theorem eval_r2P (a b c : Int) (p q s t : Poly) : (r2P p q s t).eval a b c = R2 (p.eval a b c) (q.eval a b c) (s.eval a b c) (t.eval a b c) := by simp [r2P,R2]

def oddExceptions : List Nat := [510,680,854]
def evenExceptions : List Nat := [510,765,854,857,869,872,916,922,934,937]

def slack (even : Bool) (m : Nat) : Int :=
  if m ∈ (if even then evenExceptions else oddExceptions) then (if even then 2 else 1) else 0

-- All weights are affine in t. The three endpoint tests and the upper slope
-- are sufficient on t in [s+2, qs-2] or [qs+2, infinity).
def gapCert (even : Bool) (m : Nat) : Bool :=
  let p := pp even; let q := qq even; let s := ss even
  let lo := s.plus (pc 2); let midLo := (q.times s).minus (pc 2); let midHi := (q.times s).plus (pc 2)
  let d := pc (slack even m)
  let test1 := ((rankP m p q s lo).minus (r1P p q s lo)).plus d
  let test2 := ((rankP m p q s midLo).minus (r1P p q s midLo)).plus d
  let test3 := ((rankP m p q s midHi).minus (r2P p q s midHi)).plus d
  let slope := ((rankP m p q s (pc 2)).minus (rankP m p q s (pc 1))).minus (pc 1)
  test1.nonneg && test2.nonneg && test3.nonneg && slope.nonneg

theorem oddGroup0_cert : oddGroup0.all (gapCert false) = true := by decide +kernel
theorem oddGroup1_cert : oddGroup1.all (gapCert false) = true := by decide +kernel
theorem oddGroup2_cert : oddGroup2.all (gapCert false) = true := by decide +kernel
theorem oddGroup3_cert : oddGroup3.all (gapCert false) = true := by decide +kernel
theorem oddGroup4_cert : oddGroup4.all (gapCert false) = true := by decide +kernel
theorem oddGroup5_cert : oddGroup5.all (gapCert false) = true := by decide +kernel
theorem oddGroup6_cert : oddGroup6.all (gapCert false) = true := by decide +kernel
theorem oddGroup7_cert : oddGroup7.all (gapCert false) = true := by decide +kernel
theorem oddGroup8_cert : oddGroup8.all (gapCert false) = true := by decide +kernel
theorem oddGroup9_cert : oddGroup9.all (gapCert false) = true := by decide +kernel
theorem oddGroup10_cert : oddGroup10.all (gapCert false) = true := by decide +kernel
theorem gapCert_odd : oddMasks.all (gapCert false) = true := by
  simp only [oddMasks, List.all_append, oddGroup0_cert, oddGroup1_cert, oddGroup2_cert, oddGroup3_cert, oddGroup4_cert, oddGroup5_cert, oddGroup6_cert, oddGroup7_cert, oddGroup8_cert, oddGroup9_cert, oddGroup10_cert, Bool.and_self]

theorem evenGroup0_cert : evenGroup0.all (gapCert true) = true := by decide +kernel
theorem evenGroup1_cert : evenGroup1.all (gapCert true) = true := by decide +kernel
theorem evenGroup2_cert : evenGroup2.all (gapCert true) = true := by decide +kernel
theorem evenGroup3_cert : evenGroup3.all (gapCert true) = true := by decide +kernel
theorem evenGroup4_cert : evenGroup4.all (gapCert true) = true := by decide +kernel
theorem evenGroup5_cert : evenGroup5.all (gapCert true) = true := by decide +kernel
theorem evenGroup6_cert : evenGroup6.all (gapCert true) = true := by decide +kernel
theorem evenGroup7_cert : evenGroup7.all (gapCert true) = true := by decide +kernel
theorem evenGroup8_cert : evenGroup8.all (gapCert true) = true := by decide +kernel
theorem evenGroup9_cert : evenGroup9.all (gapCert true) = true := by decide +kernel
theorem evenGroup10_cert : evenGroup10.all (gapCert true) = true := by decide +kernel
theorem evenGroup11_cert : evenGroup11.all (gapCert true) = true := by decide +kernel
theorem evenGroup12_cert : evenGroup12.all (gapCert true) = true := by decide +kernel
theorem evenGroup13_cert : evenGroup13.all (gapCert true) = true := by decide +kernel
theorem evenGroup14_cert : evenGroup14.all (gapCert true) = true := by decide +kernel
theorem evenGroup15_cert : evenGroup15.all (gapCert true) = true := by decide +kernel
theorem evenGroup16_cert : evenGroup16.all (gapCert true) = true := by decide +kernel
theorem evenGroup17_cert : evenGroup17.all (gapCert true) = true := by decide +kernel
theorem evenGroup18_cert : evenGroup18.all (gapCert true) = true := by decide +kernel
theorem evenGroup19_cert : evenGroup19.all (gapCert true) = true := by decide +kernel
theorem evenGroup20_cert : evenGroup20.all (gapCert true) = true := by decide +kernel
theorem evenGroup21_cert : evenGroup21.all (gapCert true) = true := by decide +kernel
theorem evenGroup22_cert : evenGroup22.all (gapCert true) = true := by decide +kernel
theorem evenGroup23_cert : evenGroup23.all (gapCert true) = true := by decide +kernel
theorem evenGroup24_cert : evenGroup24.all (gapCert true) = true := by decide +kernel
theorem evenGroup25_cert : evenGroup25.all (gapCert true) = true := by decide +kernel
theorem evenGroup26_cert : evenGroup26.all (gapCert true) = true := by decide +kernel
theorem evenGroup27_cert : evenGroup27.all (gapCert true) = true := by decide +kernel
theorem evenGroup28_cert : evenGroup28.all (gapCert true) = true := by decide +kernel
theorem evenGroup29_cert : evenGroup29.all (gapCert true) = true := by decide +kernel
theorem evenGroup30_cert : evenGroup30.all (gapCert true) = true := by decide +kernel
theorem evenGroup31_cert : evenGroup31.all (gapCert true) = true := by decide +kernel
theorem evenGroup32_cert : evenGroup32.all (gapCert true) = true := by decide +kernel
theorem evenGroup33_cert : evenGroup33.all (gapCert true) = true := by decide +kernel
theorem evenGroup34_cert : evenGroup34.all (gapCert true) = true := by decide +kernel
theorem evenGroup35_cert : evenGroup35.all (gapCert true) = true := by decide +kernel
theorem evenGroup36_cert : evenGroup36.all (gapCert true) = true := by decide +kernel
theorem evenGroup37_cert : evenGroup37.all (gapCert true) = true := by decide +kernel
theorem evenGroup38_cert : evenGroup38.all (gapCert true) = true := by decide +kernel
theorem evenGroup39_cert : evenGroup39.all (gapCert true) = true := by decide +kernel
theorem gapCert_even : evenMasks.all (gapCert true) = true := by
  simp only [evenMasks, List.all_append, evenGroup0_cert, evenGroup1_cert, evenGroup2_cert, evenGroup3_cert, evenGroup4_cert, evenGroup5_cert, evenGroup6_cert, evenGroup7_cert, evenGroup8_cert, evenGroup9_cert, evenGroup10_cert, evenGroup11_cert, evenGroup12_cert, evenGroup13_cert, evenGroup14_cert, evenGroup15_cert, evenGroup16_cert, evenGroup17_cert, evenGroup18_cert, evenGroup19_cert, evenGroup20_cert, evenGroup21_cert, evenGroup22_cert, evenGroup23_cert, evenGroup24_cert, evenGroup25_cert, evenGroup26_cert, evenGroup27_cert, evenGroup28_cert, evenGroup29_cert, evenGroup30_cert, evenGroup31_cert, evenGroup32_cert, evenGroup33_cert, evenGroup34_cert, evenGroup35_cert, evenGroup36_cert, evenGroup37_cert, evenGroup38_cert, evenGroup39_cert, Bool.and_self]


theorem sum_affine (l : List Nat) (p q s t : Int) :
    (l.map fun i => wt i p q s t).sum = (l.map fun i => wt i p q s 1).sum + (t-1)*((l.map fun i => wt i p q s 2).sum - (l.map fun i => wt i p q s 1).sum) := by
  induction l with
  | nil => simp
  | cons i l ih =>
    simp only [List.map_cons, List.sum_cons, ih]
    by_cases h : i.testBit 3 = true
    · simp only [wt, fact, h, ↓reduceIte]
      grind
    · simp only [wt, fact, h, Bool.false_eq_true, ↓reduceIte]
      grind

theorem rank_affine (m : Nat) (p q s t : Int) : rankCost m p q s t = rankCost m p q s 1 + (t-1)*(rankCost m p q s 2 - rankCost m p q s 1) := by
  exact sum_affine (selected m) p q s t

theorem linear_interval (A B l u t : Int) (hl : l ≤ t) (hu : t ≤ u)
    (h₁ : 0 ≤ A+B*l) (h₂ : 0 ≤ A+B*u) : 0 ≤ A+B*t := by
  by_cases hb : 0 ≤ B
  · have h := Int.mul_nonneg hb (show 0 ≤ t-l by omega)
    rw [Int.mul_sub] at h
    omega
  · have h := Int.mul_nonneg (show 0 ≤ -B by omega) (show 0 ≤ u-t by omega)
    rw [Int.neg_mul, Int.mul_sub] at h
    omega

theorem linear_upper (A B l t : Int) (hl : l ≤ t) (hb : 0 ≤ B)
    (h₁ : 0 ≤ A+B*l) : 0 ≤ A+B*t := by
  have h := Int.mul_nonneg hb (show 0 ≤ t-l by omega)
  rw [Int.mul_sub] at h
  omega

theorem gapCert_sound (even : Bool) (m : Nat) (a b c t : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (hcert : gapCert even m = true)
    (ht : primeS even a b c + 2 ≤ t)
    (hgap : t ≤ primeQ even a b * primeS even a b c - 2 ∨ primeQ even a b * primeS even a b c + 2 ≤ t) :
    min (R1 (primeP even a) (primeQ even a b) (primeS even a b c) t)
        (R2 (primeP even a) (primeQ even a b) (primeS even a b c) t)
      ≤ rankCost m (primeP even a) (primeQ even a b) (primeS even a b c) t + slack even m := by
  unfold gapCert at hcert
  simp only [Bool.and_eq_true] at hcert
  obtain ⟨⟨⟨h₁,h₂⟩,h₃⟩,h₄⟩ := hcert
  have e₁ := eval_nonneg a b c ha hb hc _ h₁
  have e₂ := eval_nonneg a b c ha hb hc _ h₂
  have e₃ := eval_nonneg a b c ha hb hc _ h₃
  have e₄ := eval_nonneg a b c ha hb hc _ h₄
  simp only [eval_plus, eval_minus, eval_rankP, eval_r1P, eval_r2P, eval_pp, eval_qq, eval_ss, eval_pc, eval_times] at e₁ e₂ e₃ e₄
  generalize hp : primeP even a = p at *
  generalize hq : primeQ even a b = q at *
  generalize hs : primeS even a b c = s at *
  generalize hd : slack even m = d at *
  generalize hC : rankCost m p q s 1 = C at *
  generalize hB : rankCost m p q s 2 - rankCost m p q s 1 = B at *
  -- Rewrite the rank costs at the endpoints and at t using the same slope.
  have aff (x : Int) : rankCost m p q s x = C + (x-1)*B := by
    rw [rank_affine, hB, hC]
  rw [aff (s+2)] at e₁
  rw [aff (q*s-2)] at e₂
  rw [aff (q*s+2)] at e₃
  rw [aff t]
  rcases hgap with hl | hu
  · have h₁' : 0 ≤ (C-B-q*s+1+d)+(B-p)*(s+2) := by unfold R1 at e₁; grind
    have h₂' : 0 ≤ (C-B-q*s+1+d)+(B-p)*(q*s-2) := by unfold R1 at e₂; grind
    have h := linear_interval (C-B-q*s+1+d) (B-p) (s+2) (q*s-2) t ht hl h₁' h₂'
    apply Int.le_trans (Int.min_le_left _ _)
    unfold R1
    grind
  · have h₃' : 0 ≤ (C-B-p*q*s+1+d)+(B-1)*(q*s+2) := by unfold R2 at e₃; grind
    have e₄' : 0 ≤ B-1 := by omega
    have h := linear_upper (C-B-p*q*s+1+d) (B-1) (q*s+2) t hu e₄' h₃'
    apply Int.le_trans (Int.min_le_right _ _)
    unfold R2
    grind

theorem fact_ge_one (i j : Nat) (p : Int) (hp : 2 ≤ p) : 1 ≤ fact i j p := by
  unfold fact
  by_cases h : i.testBit j = true <;> simp [h] <;> omega

theorem mul_ge_left (a b : Int) (ha : 0 ≤ a) (hb : 1 ≤ b) : a ≤ a*b := by
  have h := Int.mul_le_mul_of_nonneg_left hb ha
  simpa using h

theorem mul_ge_right (a b : Int) (ha : 1 ≤ a) (hb : 0 ≤ b) : b ≤ a*b := by
  have h := Int.mul_le_mul_of_nonneg_right ha hb
  simpa using h

theorem wt_ge_one (i : Nat) (p q s t : Int) (hp : 2 ≤ p) (hq : 2 ≤ q) (hs : 2 ≤ s) (ht : 2 ≤ t) :
    1 ≤ wt i p q s t := by
  unfold wt
  have h₀ := fact_ge_one i 0 p hp
  have h₁ := fact_ge_one i 1 q hq
  have h₂ := fact_ge_one i 2 s hs
  have h₃ := fact_ge_one i 3 t ht
  have e₁ := mul_ge_left (fact i 0 p) (fact i 1 q) (by omega) h₁
  have e₂ := mul_ge_left (fact i 0 p * fact i 1 q) (fact i 2 s) (by omega) h₂
  have e₃ := mul_ge_left (fact i 0 p * fact i 1 q * fact i 2 s) (fact i 3 t) (by omega) h₃
  omega

def listCost (l : List Nat) (m : Nat) (p q s t : Int) : Int := ((l.filter fun i => m.testBit i).map fun i => wt i p q s t).sum

theorem listCost_cons (i : Nat) (l : List Nat) (m : Nat) (p q s t : Int) :
    listCost (i::l) m p q s t = (if m.testBit i then wt i p q s t else 0) + listCost l m p q s t := by
  unfold listCost
  by_cases h : m.testBit i = true <;> simp [h]

theorem listCost_mono (l : List Nat) (m k : Nat) (p q s t : Int)
    (hpos : ∀ i ∈ l, 0 ≤ wt i p q s t)
    (hsub : ∀ i ∈ l, k.testBit i = true → m.testBit i = true) :
    listCost l k p q s t ≤ listCost l m p q s t := by
  induction l with
  | nil => simp [listCost]
  | cons i l ih =>
    rw [listCost_cons, listCost_cons]
    have ht := ih (fun j hj => hpos j (List.mem_cons_of_mem _ hj)) (fun j hj => hsub j (List.mem_cons_of_mem _ hj))
    have hi := hpos i (by simp)
    by_cases hk : k.testBit i = true
    · have hm := hsub i (by simp) hk
      simp [hk,hm,ht]
    · by_cases hm : m.testBit i = true <;> simp [hk,hm] <;> omega

theorem listCost_extra (l : List Nat) (m k j : Nat) (p q s t : Int)
    (hpos : ∀ i ∈ l, 0 ≤ wt i p q s t)
    (hsub : ∀ i ∈ l, k.testBit i = true → m.testBit i = true)
    (hj : j ∈ l) (hjm : m.testBit j = true) (hjk : k.testBit j = false) :
    listCost l k p q s t + wt j p q s t ≤ listCost l m p q s t := by
  induction l with
  | nil => simp at hj
  | cons i l ih =>
    rw [listCost_cons,listCost_cons]
    have hpos' : ∀ x ∈ l, 0 ≤ wt x p q s t := fun x hx => hpos x (List.mem_cons_of_mem _ hx)
    have hsub' : ∀ x ∈ l, k.testBit x = true → m.testBit x = true := fun x hx => hsub x (List.mem_cons_of_mem _ hx)
    by_cases hij : i = j
    · subst i
      have h := listCost_mono l m k p q s t hpos' hsub'
      simp [hjm,hjk]
      omega
    · have hj' : j ∈ l := by simpa [Ne.symm hij] using hj
      have h := ih hpos' hsub' hj'
      have hi := hpos i (by simp)
      by_cases hk : k.testBit i = true
      · have hm := hsub i (by simp) hk
        simp [hk,hm]
        omega
      · by_cases hm : m.testBit i = true <;> simp [hk,hm] <;> omega

theorem rank_mono (m k : Nat) (p q s t : Int) (hp : 2 ≤ p) (hq : 2 ≤ q) (hs : 2 ≤ s) (ht : 2 ≤ t)
    (hsub : ∀ i : Fin 16, k.testBit i.val = true → m.testBit i.val = true) :
    rankCost k p q s t ≤ rankCost m p q s t := by
  apply listCost_mono (List.range 16) m k p q s t
  · intro i _
    have h := wt_ge_one i p q s t hp hq hs ht
    omega
  · intro i hi
    exact hsub ⟨i,List.mem_range.mp hi⟩

theorem rank_extra (m k : Nat) (p q s t : Int) (hp : 2 ≤ p) (hq : 2 ≤ q) (hs : 2 ≤ s) (ht : 2 ≤ t)
    (hsub : ∀ i : Fin 16, k.testBit i.val = true → m.testBit i.val = true)
    (j : Fin 16) (hj : m.testBit j.val = true) (hk : k.testBit j.val = false) :
    rankCost k p q s t + wt j.val p q s t ≤ rankCost m p q s t := by
  apply listCost_extra (List.range 16) m k j.val p q s t
  · intro i _
    have h := wt_ge_one i p q s t hp hq hs ht
    omega
  · intro i hi
    exact hsub ⟨i,List.mem_range.mp hi⟩
  · exact List.mem_range.mpr j.isLt
  · exact hj
  · exact hk

def crossing (i : Nat) : Bool := i.testBit 3 && (i.testBit 1 || i.testBit 2)

theorem crossing_weight (i : Nat) (p q s t : Int) (hp : 2 ≤ p) (hq : 3 ≤ q) (hs : 3 ≤ s) (ht : 3 ≤ t)
    (hcross : crossing i = true) : 4 ≤ wt i p q s t := by
  simp only [crossing, Bool.and_eq_true, Bool.or_eq_true] at hcross
  have h₀ := fact_ge_one i 0 p hp
  have h₁ := fact_ge_one i 1 q (by omega)
  have h₂ := fact_ge_one i 2 s (by omega)
  have h₃ : 2 ≤ fact i 3 t := by simp [fact,hcross.1]; omega
  have h₄ : 2 ≤ fact i 0 p * fact i 1 q * fact i 2 s := by
    rcases hcross.2 with hq' | hs'
    · have hq'' : 2 ≤ fact i 1 q := by simp [fact,hq']; omega
      have h := mul_ge_right (fact i 0 p) (fact i 1 q) h₀ (by omega)
      have hh := mul_ge_left (fact i 0 p * fact i 1 q) (fact i 2 s) (by omega) h₂
      omega
    · have hs'' : 2 ≤ fact i 2 s := by simp [fact,hs']; omega
      have h := mul_ge_left (fact i 0 p) (fact i 1 q) (by omega) h₁
      have hh := mul_ge_right (fact i 0 p * fact i 1 q) (fact i 2 s) (by omega) (by omega)
      omega
  have h := Int.mul_le_mul_of_nonneg_right h₄ (show 0 ≤ fact i 3 t by omega)
  unfold wt
  omega

theorem oddException_lt (k : Nat) (hk : k ∈ oddExceptions) : k < 2^16 := by
  simp [oddExceptions] at hk
  omega

theorem evenException_noCross_cert : evenExceptions.all (fun k => indices.all (fun i => !k.testBit i.val || !crossing i.val)) = true := by decide +kernel

theorem evenException_noCross (k : Nat) (hk : k ∈ evenExceptions) (i : Fin 16) (hi : k.testBit i.val = true) : crossing i.val = false := by
  have h := List.all_eq_true.mp evenException_noCross_cert k hk
  have hh := List.all_eq_true.mp h i (by simp [indices])
  simp [hi] at hh
  exact hh

-- Main finite/arithmetic theorem. The hypotheses on gaps hold for all
-- ordered distinct primes: q,s,t are odd, and t is not the composite qs.
theorem odd_low_rank (m : Nat) (a b c t : Int) (hm : m < 2^16)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (ht : primeS false a b c + 2 ≤ t)
    (hgap : t ≤ primeQ false a b * primeS false a b c - 2 ∨ primeQ false a b * primeS false a b c + 2 ≤ t)
    (hcover : ∀ i : Fin 16, ∃ j k : Fin 16,
      pairOK false j k i = true ∧ m.testBit j.val = true ∧ m.testBit k.val = true)
    (hlow : rankCost m (primeP false a) (primeQ false a b) (primeS false a b c) t <
      min (R1 (primeP false a) (primeQ false a b) (primeS false a b c) t)
          (R2 (primeP false a) (primeQ false a b) (primeS false a b c) t)) : m ∈ oddExceptions := by
  obtain ⟨k,hk,hsub⟩ := odd_cover_classification m hm hcover
  have hcert := List.all_eq_true.mp gapCert_odd k hk
  have hnear := gapCert_sound false k a b c t ha hb hc hcert ht hgap
  let p := primeP false a
  let q := primeQ false a b
  let s := primeS false a b c
  have hp : 2 ≤ p := by simp [p,primeP]; omega
  have hq : 2 ≤ q := by simp [q,primeQ,primeP]; omega
  have hs : 2 ≤ s := by simp [s,primeS,primeQ,primeP]; omega
  have ht' : 2 ≤ t := by change s+2 ≤ t at ht; omega
  change rankCost m p q s t < min (R1 p q s t) (R2 p q s t) at hlow
  change min (R1 p q s t) (R2 p q s t) ≤ rankCost k p q s t + slack false k at hnear
  have hmono := rank_mono m k p q s t hp hq hs ht' hsub
  have hke : k ∈ oddExceptions := by
    by_cases h : k ∈ oddExceptions
    · exact h
    · simp [slack,h] at hnear
      omega
  have hd : slack false k = 1 := by simp [slack,hke]
  rw [hd] at hnear
  have hbits (i : Fin 16) : m.testBit i.val = k.testBit i.val := by
    cases hkbit : k.testBit i.val
    · cases hmbit : m.testBit i.val
      · rfl
      · have he := rank_extra m k p q s t hp hq hs ht' hsub i hmbit hkbit
        have hw := wt_ge_one i.val p q s t hp hq hs ht'
        omega
    · exact hsub i hkbit
  have heq : m = k := by
    apply Nat.eq_of_testBit_eq
    intro i
    by_cases hi : i < 16
    · exact hbits ⟨i,hi⟩
    · have hpow : 2^16 ≤ 2^i := Nat.pow_le_pow_right (by decide : 0 < (2:Nat)) (by omega)
      rw [Nat.testBit_lt_two_pow (by omega : m < 2^i), Nat.testBit_lt_two_pow (by have h := oddException_lt k hke; omega : k < 2^i)]
  rw [heq]
  exact hke

theorem even_low_rank (m : Nat) (b c t : Int) (hm : m < 2^16)
    (hb : 0 ≤ b) (hc : 0 ≤ c)
    (ht : primeS true 0 b c + 2 ≤ t)
    (hgap : t ≤ primeQ true 0 b * primeS true 0 b c - 2 ∨ primeQ true 0 b * primeS true 0 b c + 2 ≤ t)
    (hcover : ∀ i : Fin 16, ∃ j k : Fin 16,
      pairOK true j k i = true ∧ m.testBit j.val = true ∧ m.testBit k.val = true)
    (hlow : rankCost m 2 (primeQ true 0 b) (primeS true 0 b c) t <
      min (R1 2 (primeQ true 0 b) (primeS true 0 b c) t)
          (R2 2 (primeQ true 0 b) (primeS true 0 b c) t)) :
    ∀ i : Fin 16, m.testBit i.val = true → crossing i.val = false := by
  obtain ⟨k,hk,hsub⟩ := even_cover_classification m hm hcover
  have hcert := List.all_eq_true.mp gapCert_even k hk
  have hnear := gapCert_sound true k 0 b c t (by decide) hb hc hcert ht hgap
  let q := primeQ true 0 b
  let s := primeS true 0 b c
  have hq : 3 ≤ q := by simp [q,primeQ]; omega
  have hs : 3 ≤ s := by simp [s,primeS,primeQ]; omega
  have ht' : 3 ≤ t := by change s+2 ≤ t at ht; omega
  change rankCost m 2 q s t < min (R1 2 q s t) (R2 2 q s t) at hlow
  change min (R1 2 q s t) (R2 2 q s t) ≤ rankCost k 2 q s t + slack true k at hnear
  have hmono := rank_mono m k 2 q s t (by decide) (by omega) (by omega) (by omega) hsub
  have hke : k ∈ evenExceptions := by
    by_cases h : k ∈ evenExceptions
    · exact h
    · simp [slack,h] at hnear
      omega
  have hd : slack true k = 2 := by simp [slack,hke]
  rw [hd] at hnear
  intro i hi
  cases hcross : crossing i.val
  · rfl
  · have hkbit : k.testBit i.val = false := by
      cases h : k.testBit i.val
      · rfl
      · have hn := evenException_noCross k hke i h
        simp [hcross] at hn
    have he := rank_extra m k 2 q s t (by decide) (by omega) (by omega) (by omega) hsub i hi hkbit
    have hw := crossing_weight i.val 2 q s t (by decide) hq hs ht' hcross
    omega

#print axioms gapCert_sound
#print axioms gapCert_odd
#print axioms gapCert_even
#print axioms odd_low_rank
#print axioms even_low_rank

end FourPrime130
