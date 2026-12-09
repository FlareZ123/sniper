import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace FiveCover19

def bx (a b : Nat) : Nat := a ^^^ b

def deg (a : Nat) : Nat := Nat.log2 a

def modPoly (a b : Nat) : Nat :=
  (List.range 64).foldl (fun x _ => if x != 0 && deg x >= deg b then bx x (b <<< (deg x - deg b)) else x) a

def mulPoly (a b : Nat) : Nat :=
  (List.range 32).foldl (fun x i => if b.testBit i then bx x (a <<< i) else x) 0

def f : Nat := 974683

def mul (a b : Nat) : Nat := modPoly (mulPoly a b) f

def gcdPoly (a b : Nat) : Nat :=
  ((List.range 64).foldl (fun (x,y) _ => if y == 0 then (x,y) else (y,modPoly x y)) (a,b)).1

def powers : List Nat :=
  ((List.range 19).foldl (fun l _ => mul l.head! l.head! :: l) [2]).reverse

theorem irreducible_numeric :
  powers.getD 19 0 = 2 ∧
  ((List.range 9).all (fun i => gcdPoly (bx (powers.getD (i+1) 0) 2) f == 1)) = true := by decide

def planes : List (Nat × Nat) := [(1,2),(1,4),(6,11),(23,107),(109,288)]
def cols : List Nat := [4330,8660,17320,34640,14061,28122,56244,112488,32386,64772,129544,259088,38585,77170,154340,308680,31808,63616,127232,254464,37152,74304,148608,297216,87360,174720,349440,292187,235936,471872,47579,95158]

def products : List Nat := planes.foldl (fun l (a,b) => l.map (mul a) ++ l.map (mul b)) [1]
theorem products_check : products = cols := by decide

def ks : List Nat := [107,13245,22717,7012352,12359963,18352815,36769410,67739413,136742576,272500646,538352272,1075386381,2150831292]

def sumMask (w : Nat) (l : List Nat) : Nat :=
  (l.zipIdx).foldl (fun x (v,i) => if w.testBit i then bx x v else x) 0

theorem kernel_relations : ks.all (fun w => sumMask w cols == 0) = true := by decide

def reduceVec (v : Nat) (piv : List Nat) : Nat := piv.foldl (fun x y => min x (bx x y)) v

def insertVec (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y::ys => if x >= y then x::y::ys else y::insertVec x ys

def rankVecs (l : List Nat) : List Nat := l.foldl (fun piv x => let y := reduceVec x piv; if y==0 then piv else insertVec y piv) []

theorem independent_cols : (rankVecs ([0,1,2,3,4,5,7,8,9,10,11,12,15,16,17,18,19,20,21].map (fun i => cols.getD i 0))).length = 19 := by decide

theorem independent_kernel : (rankVecs ks).length = 13 := by decide

def lows (n i : Nat) : Nat := (List.range (2^n)).foldl (fun m j => if j.testBit i then m else m ||| (1 <<< j)) 0

def mask (n : Nat) : Nat := (1 <<< (2^n)) - 1

def swapVar (n p i : Nat) : Nat :=
  let l := lows n i
  ((p &&& l) <<< (2^i)) ||| ((p &&& bx (mask n) l) >>> (2^i))

def transVar (n p i : Nat) : Nat := bx p ((p &&& bx (mask n) (lows n i)) >>> (2^i))

def normalize (n p : Nat) : Nat :=
  let top := 2^n-1
  let j := deg p
  let p := (List.range n).foldl (fun a i => if j.testBit i then a else swapVar n a i) p
  (List.range n).foldl (fun a i => if a.testBit (bx top (2^i)) then transVar n a i else a) p

def pack4 (p : Nat) : Nat := (p &&& 127) ||| (((p >>> 8) &&& 7) <<< 7) ||| (((p >>> 12) &&& 1) <<< 10)
def table4 : Nat := 12759113513527450074560483949507720839048938416027937720021892768185258638534450866236764969983800697961699188175587743038060704955789802923198175772608431276820398860428887768774132808425380640401593251382700000784849811726963722312588786135269287910431462007134045277437344794978655997939001119480444246049662568104562672286856738206738305146780819280583314764427229696941687380436550685681463893702243879339875547020442044248322210336966823124164027952335034782514645818456237405921894367800675458964383737528388090187845751197423738190293257500933142238177076067696639

def known4 (p : Nat) : Bool := p == 0 || table4.testBit (pack4 (normalize 4 p))

def terms4 : List (List Nat) := [[0], [], [], [9], [], [66], [144], [81, 138], [], [516], [1056], [545, 1036], [2304], [770, 2116], [1296, 2208], [2313, 785, 2145, 1290, 1122, 674, 2188, 1108, 660]]

def terms5 : List (List Nat) := [[0], [], [], [17], [], [258], [544], [289, 530], [], [4100], [8256], [4161, 8212], [17408], [5122, 16644], [9248, 16960], [17425, 5153, 16705, 9234, 8514, 4674, 16916, 8484, 4644], [], [65544], [131200], [65665, 131096], [264192], [67586, 262408], [133152, 262784], [264209, 67617, 262529, 133138, 131458, 66178, 262680, 131368, 66088], [557056], [98308, 528392], [163904, 532608], [557073, 98369, 528513, 163860, 135300, 73860, 532504, 135240, 73800], [295936, 542720], [557314, 99330, 530434, 295172, 268292, 83972, 540936, 267272, 82952], [557600, 164896, 534560, 295488, 272448, 149568, 541312, 271488, 148608], [295953, 542737, 557345, 99361, 530465, 295233, 268353, 84033, 541057, 267393, 83073, 557586, 164882, 534546, 164162, 98882, 137282, 75842, 532866, 529026, 136322, 74882, 295444, 272404, 149524, 164132, 98852, 137252, 75812, 270724, 147844, 266884, 82564, 541208, 271384, 148504, 532776, 528936, 136232, 74792, 270664, 147784, 266824, 82504]]

def principal (terms : List (List Nat)) (a s : Nat) : Bool :=
  ((terms.getD s []).foldl (fun z m => Bool.xor z ((a &&& m) == m)) false)

def pattern4 (a : Nat) : Nat := (List.range 16).foldl (fun p s => if principal terms4 a s then p ||| (1 <<< bx 15 s) else p) 0

def tableCovers (lo n : Nat) : Bool := (List.range n).all (fun i => table4.testBit (pack4 (pattern4 (lo+i))))

def contract (p i v : Nat) : Nat :=
  (List.range 16).foldl (fun out j =>
    let k := (j &&& (2^i-1)) ||| ((j >>> i) <<< (i+1))
    let a := v.testBit 0 && p.testBit k
    let b := v.testBit 1 && p.testBit (k ||| (2^i))
    if Bool.xor a b then out ||| (1 <<< j) else out) 0

def residuals : List Nat := [53042320,109334618,180359490,548024374,1007148101,1075396784,1269433312,2340425553,2818771191,3206414082,3231121066,3237844394,3385016675,3573937606,3995265542]

def covered (p : Nat) : Bool := p == 0 || (List.range 5).any (fun i => [1,2,3].any (fun v => !known4 (contract p i v))) || residuals.contains p

def kernelShard (lo n : Nat) : Bool := (List.range n).all (fun i => covered (sumMask (lo+i) ks))

def pairData : List (Nat × Nat × Nat × List Nat) := [(3, 1, 16, []), (5, 2, 256, []), (9, 4, 4096, []), (17, 8, 65536, []), (6, 32, 512, [7]), (10, 64, 8192, [11]), (18, 128, 131072, [19]), (12, 1024, 16384, [13, 14, 15]), (20, 2048, 262144, [21, 22, 23]), (24, 32768, 524288, [25, 26, 27, 28, 29, 30, 31])]

def hasMatrix (p : Nat) : Bool :=
  let p := normalize 5 p
  let candidates := pairData.foldl (fun l (s,x,y,checks) =>
    let opts := if p.testBit (bx 31 s) then [x ||| y] else [0,x,y]
    l.flatMap (fun a => (opts.map (fun v => a ||| v)).filter (fun b => checks.all (fun t => principal terms5 b t == p.testBit (bx 31 t))))) [0]
  !candidates.isEmpty

theorem residual_check : residuals.all (fun p => !hasMatrix p) = true := by decide

theorem table_00 : tableCovers 0 256 = true := by decide
theorem table_01 : tableCovers 256 256 = true := by decide
theorem table_02 : tableCovers 512 256 = true := by decide
theorem table_03 : tableCovers 768 256 = true := by decide
theorem table_04 : tableCovers 1024 256 = true := by decide
theorem table_05 : tableCovers 1280 256 = true := by decide
theorem table_06 : tableCovers 1536 256 = true := by decide
theorem table_07 : tableCovers 1792 256 = true := by decide
theorem table_08 : tableCovers 2048 256 = true := by decide
theorem table_09 : tableCovers 2304 256 = true := by decide
theorem table_10 : tableCovers 2560 256 = true := by decide
theorem table_11 : tableCovers 2816 256 = true := by decide
theorem table_12 : tableCovers 3072 256 = true := by decide
theorem table_13 : tableCovers 3328 256 = true := by decide
theorem table_14 : tableCovers 3584 256 = true := by decide
theorem table_15 : tableCovers 3840 256 = true := by decide
theorem kernel_00 : kernelShard 0 256 = true := by decide
theorem kernel_01 : kernelShard 256 256 = true := by decide
theorem kernel_02 : kernelShard 512 256 = true := by decide
theorem kernel_03 : kernelShard 768 256 = true := by decide
theorem kernel_04 : kernelShard 1024 256 = true := by decide
theorem kernel_05 : kernelShard 1280 256 = true := by decide
theorem kernel_06 : kernelShard 1536 256 = true := by decide
theorem kernel_07 : kernelShard 1792 256 = true := by decide
theorem kernel_08 : kernelShard 2048 256 = true := by decide
theorem kernel_09 : kernelShard 2304 256 = true := by decide
theorem kernel_10 : kernelShard 2560 256 = true := by decide
theorem kernel_11 : kernelShard 2816 256 = true := by decide
theorem kernel_12 : kernelShard 3072 256 = true := by decide
theorem kernel_13 : kernelShard 3328 256 = true := by decide
theorem kernel_14 : kernelShard 3584 256 = true := by decide
theorem kernel_15 : kernelShard 3840 256 = true := by decide
theorem kernel_16 : kernelShard 4096 256 = true := by decide
theorem kernel_17 : kernelShard 4352 256 = true := by decide
theorem kernel_18 : kernelShard 4608 256 = true := by decide
theorem kernel_19 : kernelShard 4864 256 = true := by decide
theorem kernel_20 : kernelShard 5120 256 = true := by decide
theorem kernel_21 : kernelShard 5376 256 = true := by decide
theorem kernel_22 : kernelShard 5632 256 = true := by decide
theorem kernel_23 : kernelShard 5888 256 = true := by decide
theorem kernel_24 : kernelShard 6144 256 = true := by decide
theorem kernel_25 : kernelShard 6400 256 = true := by decide
theorem kernel_26 : kernelShard 6656 256 = true := by decide
theorem kernel_27 : kernelShard 6912 256 = true := by decide
theorem kernel_28 : kernelShard 7168 256 = true := by decide
theorem kernel_29 : kernelShard 7424 256 = true := by decide
theorem kernel_30 : kernelShard 7680 256 = true := by decide
theorem kernel_31 : kernelShard 7936 256 = true := by decide

#print axioms irreducible_numeric
#print axioms kernel_relations
#print axioms residual_check
#print axioms table_15
#print axioms kernel_31
end FiveCover19
