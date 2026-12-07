import Std.Tactic

namespace PaletteGenuineOverlap36

set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- The degree cap records small values and parity. Spin masks record the
-- true residues, so the representative cap for a group additionally keeps mod 8.
def cap (n : Nat) : Nat := if n ≤ 2 then n else if n % 2 = 1 then 3 else 4

def rep (n : Nat) : Nat := if n ≤ 2 then n else 3 + (n-3)%8

theorem rep_bounds (n : Nat) : rep n ≤ n ∧ rep n ≤ 10 ∧ rep n % 8 = n % 8 := by
  by_cases h : n ≤ 2
  · simp [rep,h]; omega
  · simp [rep,h]; omega

theorem rep_ge3 (n : Nat) (h : 3 ≤ n) : 3 ≤ rep n := by
  have hn : ¬ n ≤ 2 := by omega
  simp [rep,hn]

theorem rep_count (n k : Nat) (h : k ≤ n) : ∃ j ≤ rep n, j % 4 = k % 4 := by
  by_cases hn : n ≤ 2
  · exact ⟨k,by simpa [rep,hn] using h,rfl⟩
  · have h3 := rep_ge3 n (by omega)
    exact ⟨k%4,by omega,by omega⟩

theorem cap_rep (n : Nat) : cap (rep n) = cap n := by
  have hb := rep_bounds n
  by_cases hn : n ≤ 2
  · simp [rep,hn]
  · have hg := rep_ge3 n (by omega)
    have hnr : ¬ rep n ≤ 2 := by omega
    have hp : rep n%2=n%2 := by omega
    simp [cap,hn,hnr,hp]

theorem cap_parity (n : Nat) : cap n % 2 = n % 2 := by
  by_cases h : n ≤ 2
  · simp [cap,h]
  · by_cases h2 : n%2=1 <;> simp [cap,h,h2] <;> omega

theorem cap_ge3 (n : Nat) (h : 3 ≤ n) : 3 ≤ cap n := by
  have hn : ¬ n ≤ 2 := by omega
  by_cases h2 : n%2=1 <;> simp [cap,hn,h2]

theorem cap_add (a b : Nat) : cap (cap a + cap b) = cap (a+b) := by
  by_cases h : a+b ≤ 2
  · have ha : a≤2 := by omega
    have hb : b≤2 := by omega
    simp [cap,ha,hb,h]
  · have hsmall : ¬ cap a + cap b ≤ 2 := by
      by_cases ha : a≤2
      · by_cases hb : b≤2
        · simpa [cap,ha,hb] using h
        · have hb' := cap_ge3 b (by omega)
          omega
      · have ha' := cap_ge3 a (by omega)
        omega
    have hp : (cap a + cap b)%2 = (a+b)%2 := by
      have ha := cap_parity a
      have hb := cap_parity b
      omega
    calc
      cap (cap a + cap b) = (if (cap a+cap b)%2=1 then 3 else 4) := by rw [cap,if_neg hsmall]
      _ = (if (a+b)%2=1 then 3 else 4) := by rw [hp]
      _ = cap (a+b) := by rw [cap,if_neg h]

theorem rep_group (a b : Nat) :
    (a+b ≥ 4 ∧ (a+b)%2=0 → rep a + rep b ≥ 4 ∧ (rep a+rep b)%2=0) ∧
    (a+b ≥ 3 ∧ (a+b)%2=1 → rep a + rep b ≥ 3 ∧ (rep a+rep b)%2=1) := by
  have ha := rep_bounds a
  have hb := rep_bounds b
  by_cases h1 : a≤2 <;> by_cases h2 : b≤2 <;> simp [rep,h1,h2] at * <;> omega

structure State where
  m : Nat
  a : Nat
  b : Nat
  reg : Bool
  odd : Bool
  deriving DecidableEq, Repr

def zero : State := ⟨1,0,0,false,false⟩

-- Rotate rows and the eight columns inside each row. This is literal
-- translation of the characteristic function on Z/8 x Z/8.
def rotate (n a b : Nat) : Nat :=
  let r := ((n <<< (8*a)) ||| (n >>> (64-8*a))) &&& 18446744073709551615
  if b==0 then r else
    let lo := 72340172838076673 * ((1 <<< (8-b))-1)
    let hi := 18446744073709551615 ^^^ lo
    ((r &&& lo) <<< b) ||| ((r &&& hi) >>> (8-b))

def addMask (m n : Nat) : Nat :=
  (List.range 64).foldl (fun out i => if m.testBit i then out ||| rotate n (i/8) (i%8) else out) 0

def plus (s t : State) : State := ⟨addMask s.m t.m,cap (s.a+t.a),cap (s.b+t.b),s.reg || t.reg,s.odd || t.odd⟩

def groupMask (a b k : Nat) : Nat :=
  (List.range (a+1)).foldl (fun out i => (List.range (b+1)).foldl (fun acc j =>
    if (i+j)%2=k then acc ||| (1 <<< (8*((2*i+16-a)%8)+(2*j+16-b)%8)) else acc) out) 0

def group (a b k : Nat) (o : Bool) : State := ⟨groupMask a b k,cap a,cap b,!o,o⟩

def pos : State := ⟨9223372036854776320,1,1,false,false⟩
def neg : State := ⟨144115188075888640,1,1,false,false⟩
def loopA : State := ⟨281474976776192,0,0,false,false⟩
def loopB : State := ⟨68,0,0,false,false⟩
def oddGroup : State := group 1 2 1 true

def regular : List State := [
  ⟨17,0,4,true,false⟩,
  ⟨68,0,0,false,false⟩,
  ⟨68,0,4,true,false⟩,
  ⟨4294967297,4,0,true,false⟩,
  ⟨281474976776192,0,0,false,false⟩,
  ⟨281474976776192,4,0,true,false⟩,
  ⟨281474976776260,2,2,true,false⟩,
  ⟨281767034552388,4,2,true,false⟩,
  ⟨4785074605195332,2,4,true,false⟩,
  ⟨4785366662971460,4,4,true,false⟩,
  ⟨19140298420781057,2,2,true,false⟩,
  ⟨19140298420781073,2,4,true,false⟩,
  ⟨19140302715748353,4,2,true,false⟩,
  ⟨19140371435225105,4,4,true,false⟩,
  ⟨144115188075888640,1,1,false,false⟩,
  ⟨144255925597798400,3,1,true,false⟩,
  ⟨2449958197289584640,1,3,true,false⟩,
  ⟨2450107731441387520,3,3,true,false⟩,
  ⟨9223372036854776320,1,1,false,false⟩,
  ⟨9223374238025515520,3,1,true,false⟩,
  ⟨9799832789158208000,1,3,true,false⟩,
  ⟨9799870174835253760,3,3,true,false⟩
]
def oddOps : List State := [
  ⟨34,0,3,false,true⟩,
  ⟨136,0,3,false,true⟩,
  ⟨1099511628032,3,0,false,true⟩,
  ⟨562949953552512,2,1,false,true⟩,
  ⟨563499709366400,4,1,false,true⟩,
  ⟨9570149210390664,2,3,false,true⟩,
  ⟨9570733325942920,4,3,false,true⟩,
  ⟨36028797027352578,2,1,false,true⟩,
  ⟨36028805617287170,4,1,false,true⟩,
  ⟨38280596841562146,2,3,false,true⟩,
  ⟨38280742870450210,4,3,false,true⟩,
  ⟨72057594037945344,1,2,false,true⟩,
  ⟨72057594054705152,3,0,false,true⟩,
  ⟨72132360845411328,3,2,false,true⟩,
  ⟨1224979098644792320,1,4,false,true⟩,
  ⟨1225053865720693760,3,4,false,true⟩,
  ⟨4899916394579099904,1,2,false,true⟩,
  ⟨4899916394579104000,1,4,false,true⟩,
  ⟨4899917495231578368,3,2,false,true⟩,
  ⟨4899935087417626880,3,4,false,true⟩
]
def states : List State := [
  ⟨1,0,0,false,false⟩,
  ⟨17,0,0,false,false⟩,
  ⟨17,0,4,true,false⟩,
  ⟨34,0,3,false,true⟩,
  ⟨34,0,3,true,true⟩,
  ⟨68,0,0,false,false⟩,
  ⟨68,0,4,true,false⟩,
  ⟨136,0,3,false,true⟩,
  ⟨136,0,3,true,true⟩,
  ⟨4294967297,0,0,false,false⟩,
  ⟨4294967297,4,0,true,false⟩,
  ⟨73014444049,0,0,false,false⟩,
  ⟨73014444049,0,4,true,false⟩,
  ⟨73014444049,4,0,true,false⟩,
  ⟨73014444049,4,4,true,false⟩,
  ⟨146028888098,0,3,false,true⟩,
  ⟨146028888098,0,3,true,true⟩,
  ⟨146028888098,4,3,true,true⟩,
  ⟨292057776196,0,0,false,false⟩,
  ⟨292057776196,0,4,true,false⟩,
  ⟨292057776196,4,0,true,false⟩,
  ⟨292057776196,4,4,true,false⟩,
  ⟨584115552392,0,3,false,true⟩,
  ⟨584115552392,0,3,true,true⟩,
  ⟨584115552392,4,3,true,true⟩,
  ⟨1099511628032,3,0,false,true⟩,
  ⟨1099511628032,3,0,true,true⟩,
  ⟨18691697676544,3,0,false,true⟩,
  ⟨18691697676544,3,0,true,true⟩,
  ⟨18691697676544,3,4,true,true⟩,
  ⟨74766790706176,3,0,false,true⟩,
  ⟨74766790706176,3,0,true,true⟩,
  ⟨74766790706176,3,4,true,true⟩,
  ⟨281474976776192,0,0,false,false⟩,
  ⟨281474976776192,4,0,true,false⟩,
  ⟨281474976776260,2,2,false,false⟩,
  ⟨281474976776260,2,2,true,false⟩,
  ⟨281767034552388,2,2,false,false⟩,
  ⟨281767034552388,2,2,true,false⟩,
  ⟨281767034552388,4,2,true,false⟩,
  ⟨562949953552512,2,1,false,true⟩,
  ⟨562949955649672,2,3,false,true⟩,
  ⟨563499709366400,2,1,false,true⟩,
  ⟨563499709366400,4,1,false,true⟩,
  ⟨563499709366400,4,1,true,true⟩,
  ⟨563534071201928,4,3,false,true⟩,
  ⟨1125899911036929,2,2,false,false⟩,
  ⟨1125968630513665,4,4,false,false⟩,
  ⟨4785074605195264,0,0,false,false⟩,
  ⟨4785074605195264,0,4,true,false⟩,
  ⟨4785074605195264,4,0,true,false⟩,
  ⟨4785074605195264,4,4,true,false⟩,
  ⟨4785074605195332,2,2,false,false⟩,
  ⟨4785074605195332,2,2,true,false⟩,
  ⟨4785074605195332,2,4,true,false⟩,
  ⟨4785366662971460,2,2,false,false⟩,
  ⟨4785366662971460,2,2,true,false⟩,
  ⟨4785366662971460,2,4,true,false⟩,
  ⟨4785366662971460,4,2,true,false⟩,
  ⟨4785366662971460,4,4,false,false⟩,
  ⟨4785366662971460,4,4,true,false⟩,
  ⟨9570149208293512,2,3,false,true⟩,
  ⟨9570149210390528,0,3,false,true⟩,
  ⟨9570149210390528,0,3,true,true⟩,
  ⟨9570149210390528,4,3,true,true⟩,
  ⟨9570149210390664,2,1,false,true⟩,
  ⟨9570149210390664,2,3,false,true⟩,
  ⟨9570149210390664,2,3,true,true⟩,
  ⟨9570698966204552,4,3,false,true⟩,
  ⟨9570698966204552,4,3,true,true⟩,
  ⟨9570733323845768,4,3,false,true⟩,
  ⟨9570733325942920,2,1,false,true⟩,
  ⟨9570733325942920,2,3,false,true⟩,
  ⟨9570733325942920,2,3,true,true⟩,
  ⟨9570733325942920,4,1,false,true⟩,
  ⟨9570733325942920,4,1,true,true⟩,
  ⟨9570733325942920,4,3,false,true⟩,
  ⟨9570733325942920,4,3,true,true⟩,
  ⟨18014398509744129,2,2,false,false⟩,
  ⟨18014467229220865,4,4,false,false⟩,
  ⟨19140298420781056,0,0,false,false⟩,
  ⟨19140298420781056,0,4,true,false⟩,
  ⟨19140298420781056,4,0,true,false⟩,
  ⟨19140298420781056,4,4,true,false⟩,
  ⟨19140298420781057,2,2,true,false⟩,
  ⟨19140298420781073,2,2,false,false⟩,
  ⟨19140298420781073,2,2,true,false⟩,
  ⟨19140298420781073,2,4,true,false⟩,
  ⟨19140302715748353,2,2,false,false⟩,
  ⟨19140302715748353,2,2,true,false⟩,
  ⟨19140302715748353,4,2,true,false⟩,
  ⟨19140302715748369,4,4,false,false⟩,
  ⟨19140302715748369,4,4,true,false⟩,
  ⟨19140371435225105,2,2,false,false⟩,
  ⟨19140371435225105,2,2,true,false⟩,
  ⟨19140371435225105,2,4,true,false⟩,
  ⟨19140371435225105,4,2,true,false⟩,
  ⟨19140371435225105,4,4,false,false⟩,
  ⟨19140371435225105,4,4,true,false⟩,
  ⟨36028797027352578,2,1,false,true⟩,
  ⟨36028797027876898,2,3,false,true⟩,
  ⟨36028805617287170,2,1,false,true⟩,
  ⟨36028805617287170,4,1,false,true⟩,
  ⟨36028805617287170,4,1,true,true⟩,
  ⟨36028943056764962,4,3,false,true⟩,
  ⟨38280596841037858,2,3,false,true⟩,
  ⟨38280596841562112,0,3,false,true⟩,
  ⟨38280596841562112,0,3,true,true⟩,
  ⟨38280596841562112,4,3,true,true⟩,
  ⟨38280596841562146,2,1,false,true⟩,
  ⟨38280596841562146,2,3,false,true⟩,
  ⟨38280596841562146,2,3,true,true⟩,
  ⟨38280605431496738,4,3,false,true⟩,
  ⟨38280605431496738,4,3,true,true⟩,
  ⟨38280742869925922,4,3,false,true⟩,
  ⟨38280742870450210,2,1,false,true⟩,
  ⟨38280742870450210,2,3,false,true⟩,
  ⟨38280742870450210,2,3,true,true⟩,
  ⟨38280742870450210,4,1,false,true⟩,
  ⟨38280742870450210,4,1,true,true⟩,
  ⟨38280742870450210,4,3,false,true⟩,
  ⟨38280742870450210,4,3,true,true⟩,
  ⟨72057594037945344,1,2,false,true⟩,
  ⟨72057594054705152,3,0,false,true⟩,
  ⟨72057594054705152,3,0,true,true⟩,
  ⟨72061992101233664,3,2,false,true⟩,
  ⟨72127962798900224,3,2,false,true⟩,
  ⟨72132360845411328,1,2,false,true⟩,
  ⟨72132360845411328,3,2,false,true⟩,
  ⟨72132360845411328,3,2,true,true⟩,
  ⟨144115188075888640,1,1,false,false⟩,
  ⟨144123984705781760,3,3,false,false⟩,
  ⟨144255925597798400,1,1,false,false⟩,
  ⟨144255925597798400,3,1,true,false⟩,
  ⟨1224979098644792320,1,2,false,true⟩,
  ⟨1224979098644792320,1,4,false,true⟩,
  ⟨1224979098644792320,1,4,true,true⟩,
  ⟨1224979098929987584,3,0,false,true⟩,
  ⟨1224979098929987584,3,0,true,true⟩,
  ⟨1224979098929987584,3,4,true,true⟩,
  ⟨1224983496976516096,3,4,false,true⟩,
  ⟨1225049467674182656,3,4,false,true⟩,
  ⟨1225053865452258304,3,4,false,true⟩,
  ⟨1225053865452258304,3,4,true,true⟩,
  ⟨1225053865720693760,1,2,false,true⟩,
  ⟨1225053865720693760,1,4,false,true⟩,
  ⟨1225053865720693760,1,4,true,true⟩,
  ⟨1225053865720693760,3,2,false,true⟩,
  ⟨1225053865720693760,3,2,true,true⟩,
  ⟨1225053865720693760,3,4,false,true⟩,
  ⟨1225053865720693760,3,4,true,true⟩,
  ⟨2449958197289584640,1,1,false,false⟩,
  ⟨2449958197289584640,1,3,true,false⟩,
  ⟨2450098934811494400,3,3,false,false⟩,
  ⟨2450098934811494400,3,3,true,false⟩,
  ⟨2450107731441387520,1,1,false,false⟩,
  ⟨2450107731441387520,1,3,true,false⟩,
  ⟨2450107731441387520,3,1,true,false⟩,
  ⟨2450107731441387520,3,3,false,false⟩,
  ⟨2450107731441387520,3,3,true,false⟩,
  ⟨4899916394579099904,1,2,false,true⟩,
  ⟨4899916394579104000,1,2,false,true⟩,
  ⟨4899916394579104000,1,4,false,true⟩,
  ⟨4899916394579104000,1,4,true,true⟩,
  ⟨4899916395719950336,3,0,false,true⟩,
  ⟨4899916395719950336,3,0,true,true⟩,
  ⟨4899916395719950336,3,4,true,true⟩,
  ⟨4899917494157836544,3,2,false,true⟩,
  ⟨4899917495164469504,3,2,false,true⟩,
  ⟨4899917495231578368,1,2,false,true⟩,
  ⟨4899917495231578368,3,2,false,true⟩,
  ⟨4899917495231578368,3,2,true,true⟩,
  ⟨4899917495231582464,3,4,false,true⟩,
  ⟨4899917495231582464,3,4,true,true⟩,
  ⟨4899935086343885056,3,4,false,true⟩,
  ⟨4899935087350518016,3,4,false,true⟩,
  ⟨4899935087417626880,1,2,false,true⟩,
  ⟨4899935087417626880,1,4,false,true⟩,
  ⟨4899935087417626880,1,4,true,true⟩,
  ⟨4899935087417626880,3,2,false,true⟩,
  ⟨4899935087417626880,3,2,true,true⟩,
  ⟨4899935087417626880,3,4,false,true⟩,
  ⟨4899935087417626880,3,4,true,true⟩,
  ⟨9223372036854776320,1,1,false,false⟩,
  ⟨9223374238025515520,1,1,false,false⟩,
  ⟨9223374238025515520,3,1,true,false⟩,
  ⟨9223407221361082880,3,3,false,false⟩,
  ⟨9799832789158208000,1,1,false,false⟩,
  ⟨9799832789158208000,1,3,true,false⟩,
  ⟨9799834990328947200,3,3,false,false⟩,
  ⟨9799834990328947200,3,3,true,false⟩,
  ⟨9799870174835253760,1,1,false,false⟩,
  ⟨9799870174835253760,1,3,true,false⟩,
  ⟨9799870174835253760,3,1,true,false⟩,
  ⟨9799870174835253760,3,3,false,false⟩,
  ⟨9799870174835253760,3,3,true,false⟩
]

def ops (s : State) : List State := regular ++ (if s.odd then [] else oddOps)

def possibleTotal (m k : Nat) : Bool :=
  (List.range 64).all fun i => if m.testBit i then (i/8+i%8)%4==k else true

def singleBad (s : State) : Bool := (s.a==2 || s.a==4) && s.b==3 && s.odd &&
  possibleTotal s.m 3 && !(s.m.testBit (8*6+5) || s.m.testBit (8*4+7))

def doubleBad (s : State) : Bool := (s.a==2 || s.a==4) && (s.b==2 || s.b==4) && !s.odd &&
  possibleTotal s.m 2 && !(s.m.testBit (8*4+2) || s.m.testBit (8*4+6) || s.m.testBit (8*2+4) || s.m.testBit (8*6+4))

def predOk (s t : State) : Bool :=
  let u := plus s t
  if singleBad u then (s==neg && t==oddGroup) || (s==oddGroup && t==neg)
  else if u==neg || u==oddGroup then s==zero && t==u else true

theorem zero_mem : zero ∈ states := by decide

theorem op_sizes : regular.length=22 ∧ oddOps.length=20 := by decide

theorem state_size : states.length=196 := by decide

theorem generators : [pos,neg,loopA,loopB].all regular.contains = true ∧
    (List.range 11).all (fun a => (List.range 11).all (fun b =>
      if a+b≥4 ∧ (a+b)%2=0 then regular.contains (group a b 0 false) && regular.contains (group a b 1 false)
      else if a+b≥3 ∧ (a+b)%2=1 then oddOps.contains (group a b 0 true) && oddOps.contains (group a b 1 true)
      else true)) = true := by decide

theorem single_bad : states.filter singleBad = [plus neg oddGroup] := by decide

theorem double_bad : (states.filter doubleBad).length=2 ∧
    (states.filter doubleBad).contains (plus pos neg) = true ∧
    (states.filter doubleBad).contains (group 2 2 1 false) = true := by decide

-- Separate blocks keep kernel evaluation memory bounded.
theorem block_0 : ((states.drop 0).take 14).all (fun s => (ops s).all (fun t => states.contains (plus s t) && predOk s t)) = true := by decide
theorem block_1 : ((states.drop 14).take 14).all (fun s => (ops s).all (fun t => states.contains (plus s t) && predOk s t)) = true := by decide
theorem block_2 : ((states.drop 28).take 14).all (fun s => (ops s).all (fun t => states.contains (plus s t) && predOk s t)) = true := by decide
theorem block_3 : ((states.drop 42).take 14).all (fun s => (ops s).all (fun t => states.contains (plus s t) && predOk s t)) = true := by decide
theorem block_4 : ((states.drop 56).take 14).all (fun s => (ops s).all (fun t => states.contains (plus s t) && predOk s t)) = true := by decide
theorem block_5 : ((states.drop 70).take 14).all (fun s => (ops s).all (fun t => states.contains (plus s t) && predOk s t)) = true := by decide
theorem block_6 : ((states.drop 84).take 14).all (fun s => (ops s).all (fun t => states.contains (plus s t) && predOk s t)) = true := by decide
theorem block_7 : ((states.drop 98).take 14).all (fun s => (ops s).all (fun t => states.contains (plus s t) && predOk s t)) = true := by decide
theorem block_8 : ((states.drop 112).take 14).all (fun s => (ops s).all (fun t => states.contains (plus s t) && predOk s t)) = true := by decide
theorem block_9 : ((states.drop 126).take 14).all (fun s => (ops s).all (fun t => states.contains (plus s t) && predOk s t)) = true := by decide
theorem block_10 : ((states.drop 140).take 14).all (fun s => (ops s).all (fun t => states.contains (plus s t) && predOk s t)) = true := by decide
theorem block_11 : ((states.drop 154).take 14).all (fun s => (ops s).all (fun t => states.contains (plus s t) && predOk s t)) = true := by decide
theorem block_12 : ((states.drop 168).take 14).all (fun s => (ops s).all (fun t => states.contains (plus s t) && predOk s t)) = true := by decide
theorem block_13 : ((states.drop 182).take 14).all (fun s => (ops s).all (fun t => states.contains (plus s t) && predOk s t)) = true := by decide

theorem boundary_core (a b c d : Int) (ha : a+b+c+d=2 ∨ a+b+c+d= -2) :
    let x := -(a+b)
    x+(a+b)=0 ∧ -x+c+d = 2 ∨ -x+c+d = -2 := by omega

theorem split_overlap_one (t x : Bool) :
    let q : Int := if t then 1 else -1
    let r : Int := if x then q else -q
    let s := -2*q
    (s-q-r)%8 = (if x then 4 else (-2*q)%8) ∧
      (s+r)%8 = (if x then (-q)%8 else (-3*q)%8) := by
  cases t <;> cases x <;> decide

theorem split_overlap_two (t x : Bool) :
    let q : Int := if t then 1 else -1
    let r : Int := if x then q else -q
    (-2*q-q-r)%8 = (if x then 4 else (-2*q)%8) ∧
      (-2*q-q+r)%8 = (if x then (-2*q)%8 else 4) := by
  cases t <;> cases x <;> decide

#print axioms rep_bounds
#print axioms cap_add
#print axioms rep_group
#print axioms generators
#print axioms single_bad
#print axioms double_bad
#print axioms block_0
#print axioms block_13
#print axioms boundary_core
#print axioms split_overlap_one
#print axioms split_overlap_two
end PaletteGenuineOverlap36
