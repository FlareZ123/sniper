import Std
namespace FK65Subfield98
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- Carry-free multiplication with reduction after each bit shift.
def mulLoop (p n : Nat) : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | k+1, a, b =>
    if b=0 then 0 else
      let a' := if a.testBit (n-1) then (a <<< 1) ^^^ p else a <<< 1
      (if b.testBit 0 then a else 0) ^^^ mulLoop p n k a' (b >>> 1)
def mul (p a b : Nat) := mulLoop p p.log2 p.log2 a b

def powLoop (p : Nat) : Nat → Nat → Nat → Nat
  | 0, _, _ => 1
  | k+1, a, b =>
    if b=0 then 1 else
      mul p (if b.testBit 0 then a else 1) (powLoop p k (mul p a a) (b >>> 1))
def pow (p a b : Nat) := powLoop p (b.log2+1) a b

def remLoop : Nat → Nat → Nat → Nat
  | 0, a, _ => a
  | k+1, a, b =>
    if a=0 || a.log2 < b.log2 then a else
      remLoop k (a ^^^ (b <<< (a.log2-b.log2))) b
def rem (a b : Nat) := remLoop (a.log2+1) a b

def gcdLoop : Nat → Nat → Nat → Nat
  | 0, a, _ => a
  | k+1, a, b => if b=0 then a else gcdLoop k b (rem a b)
def gcd (a b : Nat) := gcdLoop (a.log2+1) a b

def trace (q p : Nat) : Nat → Nat → Nat
  | 0, _ => 0
  | k+1, x => x ^^^ trace q p k (pow p x q)

-- q is 2^r on the embedded binary field. The positive exponent q-2
-- is reduced only for a nonzero base (in particular, not at zero).
def transformed (e d r p x : Nat) : Nat :=
  let q := 2^r
  let t := trace q p e x
  let v := x ^^^ t
  let u := pow p v q
  let w := u ^^^ pow p u q
  let M := 2^d-1
  t ^^^ v ^^^ (if w=0 then 0 else mul p (mul p v u) (pow p w ((q+M-2)%M)))

def collision (e d r p a b y : Nat) : Bool :=
  p.log2 == d && (e*r)%d == 0 && a < b && b < 2^d &&
  transformed e d r p a == y && transformed e d r p b == y

def rabin (p : Nat) (ds : List Nat) : Bool :=
  pow p 2 (2^p.log2) == 2 && ds.all (fun d => gcd p (pow p 2 (2^(p.log2/d)) ^^^ 2) == 1)

theorem irred_3 : rabin 11 [3] = true := by decide
theorem irred_4 : rabin 19 [2] = true := by decide
theorem irred_5 : rabin 37 [5] = true := by decide
theorem irred_7 : rabin 131 [7] = true := by decide
theorem irred_8 : rabin 283 [2] = true := by decide
theorem irred_9 : rabin 515 [3] = true := by decide
theorem irred_11 : rabin 2053 [11] = true := by decide
theorem irred_13 : rabin 8219 [13] = true := by decide
theorem irred_15 : rabin 32771 [3, 5] = true := by decide
theorem irred_16 : rabin 65579 [2] = true := by decide
theorem irred_20 : rabin 1048585 [2, 5] = true := by decide
theorem irred_25 : rabin 33554441 [5] = true := by decide
theorem irred_27 : rabin 134217767 [3] = true := by decide
theorem irred_32 : rabin 4294967437 [2] = true := by decide
theorem c_4_4_1 : collision 4 4 1 19 6 8 7 = true := by decide
theorem c_4_4_3 : collision 4 4 3 19 2 9 8 = true := by decide
theorem c_4_8_2 : collision 4 8 2 283 4 33 243 = true := by decide
theorem c_4_8_6 : collision 4 8 6 283 15 20 211 = true := by decide
theorem c_4_16_4 : collision 4 16 4 65579 104 232 34466 = true := by decide
theorem c_4_16_12 : collision 4 16 12 65579 91 305 10034 = true := by decide
theorem c_4_32_8 : collision 4 32 8 4294967437 336412070 2021045118 1926479381 = true := by decide
theorem c_4_32_24 : collision 4 32 24 4294967437 2151641217 3608333028 3430397227 = true := by decide
theorem c_5_5_1 : collision 5 5 1 37 6 8 17 = true := by decide
theorem c_5_5_3 : collision 5 5 3 37 11 12 24 = true := by decide
theorem c_5_5_4 : collision 5 5 4 37 2 10 8 = true := by decide
theorem c_5_15_12 : collision 5 15 12 32771 201 302 3171 = true := by decide
theorem c_5_20_12 : collision 5 20 12 1048585 785749 938506 822617 = true := by decide
theorem c_5_25_5 : collision 5 25 5 33554441 18422557 22518995 28660301 = true := by decide
theorem c_5_25_10 : collision 5 25 10 33554441 14757912 15280883 20403569 = true := by decide
theorem c_5_25_15 : collision 5 25 15 33554441 4723905 8408358 13971897 = true := by decide
theorem c_5_25_20 : collision 5 25 20 33554441 6673768 32171303 6577355 = true := by decide
theorem c_6_3_1 : collision 6 3 1 11 1 2 1 = true := by decide
theorem c_6_3_2 : collision 6 3 2 11 0 3 0 = true := by decide
theorem c_6_9_3 : collision 6 9 3 515 3 7 439 = true := by decide
theorem c_6_9_6 : collision 6 9 6 515 12 29 10 = true := by decide
theorem c_6_27_9 : collision 6 27 9 134217767 706647 57705403 103468327 = true := by decide
theorem c_6_27_18 : collision 6 27 18 134217767 35274595 115017236 62562917 = true := by decide
theorem c_7_7_1 : collision 7 7 1 131 5 12 69 = true := by decide
theorem c_7_7_2 : collision 7 7 2 131 17 28 119 = true := by decide
theorem c_7_7_3 : collision 7 7 3 131 10 20 54 = true := by decide
theorem c_7_7_4 : collision 7 7 4 131 9 20 103 = true := by decide
theorem c_7_7_5 : collision 7 7 5 131 0 12 0 = true := by decide
theorem c_7_7_6 : collision 7 7 6 131 5 12 116 = true := by decide
theorem c_8_8_1 : collision 8 8 1 283 47 48 37 = true := by decide
theorem c_8_8_2 : collision 8 8 2 283 9 32 94 = true := by decide
theorem c_8_8_3 : collision 8 8 3 283 15 52 26 = true := by decide
theorem c_8_8_5 : collision 8 8 5 283 33 38 41 = true := by decide
theorem c_8_8_6 : collision 8 8 6 283 8 24 250 = true := by decide
theorem c_8_8_7 : collision 8 8 7 283 3 15 172 = true := by decide
theorem c_8_16_4 : collision 8 16 4 65579 132 169 3772 = true := by decide
theorem c_8_16_12 : collision 8 16 12 65579 222 239 36001 = true := by decide
theorem c_8_32_8 : collision 8 32 8 4294967437 1705509212 1775129468 1406288036 = true := by decide
theorem c_8_32_24 : collision 8 32 24 4294967437 2618133811 4205767558 2172700809 = true := by decide
theorem c_9_9_1 : collision 9 9 1 515 3 8 11 = true := by decide
theorem c_9_9_2 : collision 9 9 2 515 13 50 394 = true := by decide
theorem c_9_9_4 : collision 9 9 4 515 24 38 307 = true := by decide
theorem c_9_9_5 : collision 9 9 5 515 28 38 406 = true := by decide
theorem c_9_9_7 : collision 9 9 7 515 12 22 47 = true := by decide
theorem c_9_9_8 : collision 9 9 8 515 16 74 494 = true := by decide
theorem c_9_27_3 : collision 9 27 3 134217767 86113770 130407075 82015117 = true := by decide
theorem c_9_27_6 : collision 9 27 6 134217767 94556925 99687034 47425630 = true := by decide
theorem c_9_27_12 : collision 9 27 12 134217767 59452022 71859611 72963627 = true := by decide
theorem c_9_27_15 : collision 9 27 15 134217767 8692640 85228292 102459936 = true := by decide
theorem c_9_27_21 : collision 9 27 21 134217767 84149075 98119594 131211126 = true := by decide
theorem c_9_27_24 : collision 9 27 24 134217767 10596357 118053896 15755441 = true := by decide
theorem c_10_5_1 : collision 10 5 1 37 7 17 3 = true := by decide
theorem c_10_5_2 : collision 10 5 2 37 2 10 20 = true := by decide
theorem c_10_5_3 : collision 10 5 3 37 2 3 20 = true := by decide
theorem c_10_5_4 : collision 10 5 4 37 6 18 31 = true := by decide
theorem c_10_25_5 : collision 10 25 5 33554441 23990171 27148522 30812010 = true := by decide
theorem c_10_25_10 : collision 10 25 10 33554441 254357 12974575 2728860 = true := by decide
theorem c_10_25_15 : collision 10 25 15 33554441 7147156 23976176 8843557 = true := by decide
theorem c_10_25_20 : collision 10 25 20 33554441 3906244 4093246 23147033 = true := by decide
theorem c_11_11_1 : collision 11 11 1 2053 19 164 593 = true := by decide
theorem c_11_11_2 : collision 11 11 2 2053 21 62 1415 = true := by decide
theorem c_11_11_3 : collision 11 11 3 2053 128 176 642 = true := by decide
theorem c_11_11_4 : collision 11 11 4 2053 30 56 140 = true := by decide
theorem c_11_11_5 : collision 11 11 5 2053 31 122 360 = true := by decide
theorem c_11_11_6 : collision 11 11 6 2053 60 66 1177 = true := by decide
theorem c_11_11_7 : collision 11 11 7 2053 14 42 353 = true := by decide
theorem c_11_11_8 : collision 11 11 8 2053 13 70 862 = true := by decide
theorem c_11_11_9 : collision 11 11 9 2053 33 76 482 = true := by decide
theorem c_11_11_10 : collision 11 11 10 2053 30 86 1555 = true := by decide
theorem c_13_13_1 : collision 13 13 1 8219 106 134 4426 = true := by decide
theorem c_13_13_2 : collision 13 13 2 8219 3 84 3955 = true := by decide
theorem c_13_13_3 : collision 13 13 3 8219 158 174 2005 = true := by decide
theorem c_13_13_4 : collision 13 13 4 8219 80 184 1922 = true := by decide
theorem c_13_13_5 : collision 13 13 5 8219 277 308 6343 = true := by decide
theorem c_13_13_6 : collision 13 13 6 8219 99 148 1175 = true := by decide
theorem c_13_13_7 : collision 13 13 7 8219 231 244 841 = true := by decide
theorem c_13_13_8 : collision 13 13 8 8219 89 128 6226 = true := by decide
theorem c_13_13_9 : collision 13 13 9 8219 81 110 6287 = true := by decide
theorem c_13_13_10 : collision 13 13 10 8219 18 172 5800 = true := by decide
theorem c_13_13_11 : collision 13 13 11 8219 9 74 5648 = true := by decide
theorem c_13_13_12 : collision 13 13 12 8219 35 94 5377 = true := by decide

#print axioms irred_3
#print axioms irred_4
#print axioms irred_5
#print axioms irred_7
#print axioms irred_8
#print axioms irred_9
#print axioms irred_11
#print axioms irred_13
#print axioms irred_15
#print axioms irred_16
#print axioms irred_20
#print axioms irred_25
#print axioms irred_27
#print axioms irred_32
#print axioms c_4_4_1
#print axioms c_4_4_3
#print axioms c_4_8_2
#print axioms c_4_8_6
#print axioms c_4_16_4
#print axioms c_4_16_12
#print axioms c_4_32_8
#print axioms c_4_32_24
#print axioms c_5_5_1
#print axioms c_5_5_3
#print axioms c_5_5_4
#print axioms c_5_15_12
#print axioms c_5_20_12
#print axioms c_5_25_5
#print axioms c_5_25_10
#print axioms c_5_25_15
#print axioms c_5_25_20
#print axioms c_6_3_1
#print axioms c_6_3_2
#print axioms c_6_9_3
#print axioms c_6_9_6
#print axioms c_6_27_9
#print axioms c_6_27_18
#print axioms c_7_7_1
#print axioms c_7_7_2
#print axioms c_7_7_3
#print axioms c_7_7_4
#print axioms c_7_7_5
#print axioms c_7_7_6
#print axioms c_8_8_1
#print axioms c_8_8_2
#print axioms c_8_8_3
#print axioms c_8_8_5
#print axioms c_8_8_6
#print axioms c_8_8_7
#print axioms c_8_16_4
#print axioms c_8_16_12
#print axioms c_8_32_8
#print axioms c_8_32_24
#print axioms c_9_9_1
#print axioms c_9_9_2
#print axioms c_9_9_4
#print axioms c_9_9_5
#print axioms c_9_9_7
#print axioms c_9_9_8
#print axioms c_9_27_3
#print axioms c_9_27_6
#print axioms c_9_27_12
#print axioms c_9_27_15
#print axioms c_9_27_21
#print axioms c_9_27_24
#print axioms c_10_5_1
#print axioms c_10_5_2
#print axioms c_10_5_3
#print axioms c_10_5_4
#print axioms c_10_25_5
#print axioms c_10_25_10
#print axioms c_10_25_15
#print axioms c_10_25_20
#print axioms c_11_11_1
#print axioms c_11_11_2
#print axioms c_11_11_3
#print axioms c_11_11_4
#print axioms c_11_11_5
#print axioms c_11_11_6
#print axioms c_11_11_7
#print axioms c_11_11_8
#print axioms c_11_11_9
#print axioms c_11_11_10
#print axioms c_13_13_1
#print axioms c_13_13_2
#print axioms c_13_13_3
#print axioms c_13_13_4
#print axioms c_13_13_5
#print axioms c_13_13_6
#print axioms c_13_13_7
#print axioms c_13_13_8
#print axioms c_13_13_9
#print axioms c_13_13_10
#print axioms c_13_13_11
#print axioms c_13_13_12
end FK65Subfield98
