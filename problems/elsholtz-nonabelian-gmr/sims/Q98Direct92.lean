import Std

/- Independent characteristic-free certificate for Elsholtz Q9.8.
   No finite-field enumeration, no trace-basis assumption, no native_decide.
   Polynomials are exact integer coefficient lists in ascending order.
   Identities checked here specialize under every map Z[X] -> F.
-/
namespace Q98Direct92
set_option maxRecDepth 100000
set_option maxHeartbeats 0
abbrev P := List Int

def norm (a : P) : P := (a.reverse.dropWhile (· == 0)).reverse

def add : P → P → P
  | [], b => b
  | a, [] => a
  | a::as, b::bs => (a+b)::add as bs

def scale (s : Int) (a : P) : P := a.map (s*·)

def mul : P → P → P
  | [], _ => []
  | a::as, b => add (scale a b) (0::mul as b)

def pow (a : P) : Nat → P
  | 0 => [1]
  | n+1 => mul a (pow a n)

def shift (n : Nat) (a : P) : P := List.replicate n 0 ++ a

def psum (a : List P) : P := a.foldl add []

def eqP (a b : P) : Bool := norm a == norm b

structure M where
  a : P
  b : P
  c : P
  d : P
  deriving Repr, Inhabited

def entries (m : M) : List P := [m.a,m.b,m.c,m.d]

def mm (u v : M) : M := ⟨add (mul u.a v.a) (mul u.b v.c),
    add (mul u.a v.b) (mul u.b v.d),
    add (mul u.c v.a) (mul u.d v.c),
    add (mul u.c v.b) (mul u.d v.d)⟩

def I : M := ⟨[1],[],[],[1]⟩
def A : M := ⟨[],[-1],[1],[-1]⟩
def B : M := ⟨[0,1],[-1,-1,-1],[1],[-1,-1]⟩
def powers (m : M) : List M := [I,m,mm m m]
def reps : List M := [I,mm B A,mm B (mm A A),mm (mm B B) A,mm (mm B B) (mm A A)]
def det (m : M) : P := add (mul m.a m.d) (scale (-1) (mul m.b m.c))
def eqM (m n : M) : Bool := (List.zip (entries m) (entries n)).all (fun (u,v) => eqP u v)

structure Case where
  i : Nat
  j : Nat
  r : Nat
  s : Nat
  sign : Int
  deriving Repr, Inhabited

def rows : List Case := (List.range 5).flatMap fun i =>
  (List.range 5).flatMap fun j =>
    if i > j then [] else
      (List.range 3).flatMap fun r =>
        (List.range 3).flatMap fun s =>
          if i == j && r == 0 && s == 0 then [] else
            [⟨i,j,r,s,1⟩,⟨i,j,r,s,-1⟩]

def diff (k : Case) : List P :=
  let X := reps[k.i]!
  let Y := mm (mm ((powers A)[k.r]!) (reps[k.j]!)) ((powers B)[k.s]!)
  (List.zip (entries X) (entries Y)).map fun (u,v) => add u (scale (-k.sign) v)

-- Integer certificate encoding: low ten bits are 2*(a+5b+25c+125d)+sign.
-- Remaining base-32 digits are nonzero term codes (1..24), low digit first.
-- Code 1+6*i+2*j+epsilon represents (-1 or +1)*x^j*entry_i.
def certs : List Nat := [
  13313, 13312, 13312, 1027, 1024, 1024, 19466, 498698, 7170, 7171,
  7169, 7168, 1026, 7172, 7178, 7179, 7179, 7178, 1036, 13317,
  498708, 459788, 1027, 7171, 498708, 1034, 232449, 525367, 19506, 1034,
  459786, 635959, 1036, 498701, 1029, 1074, 13323, 13322, 498709, 525315,
  7168, 7169, 1074, 1029, 13324, 13325, 13322, 13323, 7223, 7222,
  525332, 637957, 7172, 7173, 638002, 19469, 13322, 13323, 13323, 13322,
  429056, 328759, 1029, 1074, 1074, 1029, 13324, 13325, 459826, 459781,
  1034, 498699, 525362, 1037, 13317, 13316, 7169, 1026, 7180, 7181,
  1034, 19511, 7171, 7170, 429077, 498699, 7189, 1037, 14910719, 525315,
  623621, 13316, 7570436, 1029, 623871, 7181, 7221, 230406, 623621, 7170,
  1077, 13863989, 623877, 328967, 629764, 1027, 498748, 689173, 1036, 623667,
  1035, 7172, 1027, 230412, 623877, 19476, 498700, 10716413, 635965, 1277,
  623670, 525333, 17957939, 7168, 13363, 623667, 1036, 19708, 1035, 498700,
  623670, 19511, 525373, 1027, 1027, 623667, 623877, 1277, 459776, 7223,
  230410, 17957899, 19463, 13363, 498708, 1030, 7172, 1075, 19477, 623636,
  623670, 13318, 19457, 623616, 623670, 13318, 7183, 7228, 427021, 459788,
  623866, 1077, 263172, 13322, 19476, 759503894, 1027, 13319, 668676, 1026,
  1076, 13325, 7188, 14910485, 1027, 728067, 623866, 13322, 498709, 1077,
  7168, 623616, 623876, 1026, 7420, 7181, 623866, 7178, 1076, 13319,
  623876, 459779, 787456, 1024, 13322, 525317, 1037, 498703, 13322, 623626,
  1026, 7175, 623876, 1024, 1026, 728069, 623876, 7189, 637952, 328767,
  623866, 13322, 14910719, 1037, 10617856, 1034, 19476, 498708, 1026, 13325,
  623866, 1026, 1276, 13319, 7188, 23299334, 498698, 13312, 13322, 623626,
  1031, 23594044, 1074, 623626, 623671, 623716, 623876, 459789, 498701, 498700,
  623876, 459778, 459776, 635918, 623621, 13317, 17957889, 19469, 623621, 7171,
  623877, 230653, 7221, 787514, 467979, 7169, 1077, 662534, 623871, 498701]

def factors (a b c d : Nat) (s : Int) : P :=
  scale s (mul (pow [0,1] a) (mul (pow [1,0,1] b) (mul (pow [2,0,1] c) (pow [3,0,1] d))))

def termCodes (n : Nat) : Nat → List Nat
  | 0 => []
  | fuel+1 => if n == 0 then [] else (n % 32)::termCodes (n/32) fuel

def monomialTerm (ps : List P) (c : Nat) : P :=
  let k := c-1
  shift ((k % 6) / 2) (scale (if k%2 == 0 then -1 else 1) (ps[k/6]!))

def verify (k : Case) (cert : Nat) : Bool :=
  let e := (cert % 1024)/2
  let ts := termCodes (cert/1024) 4
  cert/1024 < 32^4 && ts.length >= 1 && ts.all (fun c => c >= 1 && c <= 24) &&
  e < 5^4 && eqP (psum (ts.map (monomialTerm (diff k))))
    (factors (e%5) ((e/5)%5) ((e/25)%5) (e/125) (if cert%2 == 1 then 1 else -1))

def verifyAll (rs : List Case) (cs : List Nat) : Bool :=
  rs.length == cs.length && (List.zip rs cs).all (fun (r,c) => verify r c)

theorem matrix_data : eqP (det A) [1] = true ∧ eqP (det B) [1] = true ∧
    eqM (mm (mm A A) A) I = true ∧ eqM (mm (mm B B) B) I = true := by decide +kernel

theorem case_count : rows.length = 260 ∧ certs.length = 260 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all_separation_identities : verifyAll rows certs = true := by decide +kernel

-- Explicit collisions at the four excluded factors: monic polynomial remainder.
def remMonic (f : P) : Nat → P → P
  | 0, g => norm g
  | n+1, g =>
    let g := norm g
    if g.length < f.length then g else
      let k := g.length - f.length
      let lc := g.getLast!
      remMonic f n (add g (scale (-lc) (shift k f)))

def converse (k : Case) (f : P) : Bool :=
  (diff k).all (fun g => (remMonic f 16 g).isEmpty)

theorem all_exceptional_collisions :
  converse ⟨0,0,1,2,1⟩ [0,1] = true ∧
  converse ⟨0,1,1,1,-1⟩ [1,0,1] = true ∧
  converse ⟨0,2,2,1,-1⟩ [2,0,1] = true ∧
  converse ⟨2,3,1,2,1⟩ [3,0,1] = true := by decide +kernel

#print axioms matrix_data
#print axioms case_count
#print axioms all_separation_identities
#print axioms all_exceptional_collisions
-- Independent finite witness in SL(3,3), with trivial projective center.
abbrev M3 := List Nat
def I3 : M3 := [1,0,0,0,1,0,0,0,1]
def A3 : M3 := [1,1,0,0,1,1,0,0,1]
def B3 : M3 := [1,0,0,1,1,0,0,1,1]
def mm3 (u v : M3) : M3 := (List.range 3).flatMap fun i =>
  (List.range 3).map fun j => (((List.range 3).map fun k => u[3*i+k]!*v[3*k+j]!).sum)%3
def powers3 (m : M3) : List M3 := [I3,m,mm3 m m]
def reps3 : List M3 := I3 :: ((powers3 B3).drop 1).flatMap (fun b => ((powers3 A3).drop 1).map (mm3 b))
def full3 : List M3 := (powers3 A3).flatMap fun a => reps3.flatMap fun x => (powers3 B3).map (fun b => mm3 (mm3 a x) b)
theorem psl3_witness : full3.length = 45 ∧ full3.eraseDups.length = 45 ∧
  mm3 (mm3 A3 A3) A3 = I3 ∧ mm3 (mm3 B3 B3) B3 = I3 := by decide +kernel

-- Algebra for the explicit Suzuki witness z=0 outside order seven.
def eqP2 (u v : P) : Bool := eqP (u.map (· % 2)) (v.map (· % 2))
def X : P := [0,1]
def T : P := [1,1,1]
def f1 : P := [1,1,0,1]
def f2 : P := [1,0,1,1]
def cp (u : P) : P := add [1] (add u (pow u 2))
theorem suzuki_exceptions :
  eqP2 (add (mul T (cp (mul X T))) X) (mul (pow [1,1] 2) (mul f1 f2)) = true ∧
  eqP2 (psum [pow T 2,mul (pow X 2) T,pow X 4,pow X 2]) (mul [1,1] f1) = true ∧
  eqP2 (mul T (add (cp T) (pow X 2))) (mul T (mul [1,1] f2)) = true ∧
  eqP2 (psum [pow T 3,mul (pow X 3) (pow T 2),mul (pow X 6) T,pow X 7]) (mul (pow [1,1] 2) (mul f1 f2)) = true ∧
  eqP2 (mul [1,1] (mul f1 f2)) (add [1] (pow X 7)) = true := by decide +kernel

-- F8 = F2[X]/(X^3+X+1). Every operation is explicit on bit-polynomials.
def ffAdd (a b : Nat) : Nat := a ^^^ b
def ffShift (a : Nat) : Nat := if a >= 4 then (a*2) ^^^ 11 else a*2
def ffMul (a b : Nat) : Nat := (if b%2==1 then a else 0) ^^^
  (if (b/2)%2==1 then ffShift a else 0) ^^^ (if (b/4)%2==1 then ffShift (ffShift a) else 0)
def ffPow (a : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => ffMul a (ffPow a n)
def ffDiv (a b : Nat) : Nat := ffMul a (ffPow b 6)
def ffSuzukiValues : List Nat :=
  let s := 2; let r := ffPow s 4; let z := r
  let sr := ffMul s r
  let B0 := ffMul (1 ^^^ s) (1 ^^^ r)
  let D := ffMul (1 ^^^ s ^^^ ffMul s s) (1 ^^^ r ^^^ ffMul r r)
  let a := ffDiv (1 ^^^ sr ^^^ ffMul sr sr) D
  [z,z ^^^ ffDiv B0 sr,z ^^^ B0,ffMul a z ^^^ ffDiv (ffMul s B0) D,ffMul a z ^^^ ffDiv (ffMul r B0) D]
theorem suzuki_order7 : ffSuzukiValues = [ffPow 2 4,ffPow 2 6,ffPow 2 2,2,ffPow 2 5] ∧
  ffSuzukiValues.eraseDups.length = 5 ∧ ffPow 2 7 = 1 ∧ ffPow 2 1 ≠ 1 := by decide +kernel
#print axioms psl3_witness
#print axioms suzuki_exceptions
#print axioms suzuki_order7
end Q98Direct92
