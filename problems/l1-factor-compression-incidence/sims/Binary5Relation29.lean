import Lean
open Lean
open Lean.Grind

namespace Binary5Relation29
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def alph : List Int := [-3,-2,-1,1,2,3]

def words : Nat → List (List Int)
  | 0 => [[]]
  | n+1 => alph.flatMap fun a => (words n).map (a :: ·)

def nondecr : List Int → Bool
  | [] => true
  | [_] => true
  | a::b::xs => (a <= b) && nondecr (b::xs)

def lexLE : List Int → List Int → Bool
  | [], _ => true
  | _::_, [] => false
  | a::as, b::bs => if a < b then true else if a > b then false else lexLE as bs

def primitive (w : List Int) : Bool := w.foldl (fun g x => Nat.gcd g x.natAbs) 0 == 1

def canonical (w : List Int) : Bool :=
  nondecr w && primitive w && (w.head! < 0) && (w.getLast! > 0) && lexLE w (w.reverse.map (fun x => -x))

def col (mask : Nat) : List Int := (List.range 5).map fun i => Int.ofNat ((mask / 2^i) % 2)

def dot (a b : List Int) : Int := (a.zip b).foldl (fun s p => s+p.1*p.2) 0

def allowedCols (w : List Int) : List (List Int) :=
  ((List.range 32).drop 1 |>.map col).filter fun c => dot w c == 0

def choose {α : Type} : Nat → List α → List (List α)
  | 0, _ => [[]]
  | _+1, [] => []
  | n+1, x::xs => ((choose n xs).map (x :: ·)) ++ choose (n+1) xs
termination_by n xs => xs.length

def d3 (a b c : List Int) (i j k : Nat) : Int :=
  a[i]! * (b[j]! * c[k]! - b[k]! * c[j]!) -
  a[j]! * (b[i]! * c[k]! - b[k]! * c[i]!) +
  a[k]! * (b[i]! * c[j]! - b[j]! * c[i]!)

def d4 (a b c d : List Int) : Int :=
  a[0]! * d3 b c d 1 2 3 - a[1]! * d3 b c d 0 2 3 +
  a[2]! * d3 b c d 0 1 3 - a[3]! * d3 b c d 0 1 2

def rankFour (w : List Int) : Bool :=
  (choose 4 (allowedCols w)).any fun cs => d4 cs[0]! cs[1]! cs[2]! cs[3]! != 0

def profiles : List (List Int) := ((words 5).filter canonical).filter rankFour

def flat (w : List Int) : Bool := w.all fun x => x.natAbs == 1

structure Cert where
  w : List Int
  c : List Nat
  t : List (List Nat)
  d : Int

def cval (s : Cert) (j : Nat) : Rat := (s.c[j]! : Rat)/10000

def tval (s : Cert) (j i : Nat) : Rat := ((s.t[j]!)[i]! : Rat)/1000

def ratio (s : Cert) (i j : Nat) : Rat := (s.w[i]!.natAbs : Rat)/(s.w[j]!.natAbs : Rat)

def sumRat (l : List Rat) : Rat := l.foldl (· + ·) 0

def ai (s : Cert) (k : Nat) : Rat :=
  sumRat ((List.range 5).map fun j =>
    if j == k then cval s j * sumRat ((List.range 5).map fun i =>
      if i == j then 0 else tval s j i * ratio s i j / 2)
    else cval s j * tval s j k / 2)

def bi (s : Cert) (k : Nat) : Rat :=
  sumRat ((List.range 5).map fun j => if j == k then 0 else cval s j / (2*tval s j k)) -
  (s.d : Rat)/10000 * (s.w[k]! : Rat)

def upper (s : Cert) : Rat :=
  ((List.range 5).map (ai s)).foldl max 0 + ((List.range 5).map (bi s)).foldl max 0

def certOK (s : Cert) : Bool :=
  s.c.foldl (·+·) 0 == 10000 &&
  (List.range 5).all (fun j => (List.range 5).all fun i => i == j || (s.t[j]!)[i]! > 0) &&
  upper s < (11 : Rat)/10

def certs : List Cert := [
  ⟨[-3,-2,1,1,1], [6351,3298,117,117,117], [[0,616,1022,1022,1022],[324,0,922,922,922],[365,627,0,1046,1046],[365,627,1046,0,1046],[365,627,1046,1046,0]], -143⟩,
  ⟨[-3,-2,1,1,2], [5188,2156,251,251,2154], [[0,732,965,965,763],[438,0,909,909,733],[520,819,0,1140,845],[520,819,1140,0,845],[418,673,860,860,0]], -71⟩,
  ⟨[-3,-1,-1,1,2], [6267,205,205,196,3127], [[0,986,986,990,665],[423,0,1079,1083,706],[423,1079,0,1083,706],[422,1077,1077,0,705],[350,868,868,871,0]], -8⟩,
  ⟨[-3,-1,-1,2,2], [5432,167,167,2117,2117], [[0,947,947,673,673],[553,0,1183,796,796],[553,1183,0,796,796],[494,1000,1000,0,702],[494,1000,1000,702,0]], 232⟩,
  ⟨[-3,-1,1,1,1], [8050,0,650,650,650], [[0,1035,876,876,876],[170,0,639,639,639],[224,992,0,817,817],[224,992,817,0,817],[224,992,817,817,0]], 259⟩,
  ⟨[-3,-1,1,2,2], [5630,0,336,2017,2017], [[0,979,797,628,628],[547,0,942,717,717],[607,1284,0,826,826],[549,1121,948,0,720],[549,1121,948,720,0]], 427⟩,
  ⟨[-3,1,1,1,1], [8620,345,345,345,345], [[0,777,777,777,777],[518,0,1166,1166,1166],[518,1166,0,1166,1166],[518,1166,1166,0,1166],[518,1166,1166,1166,0]], 1165⟩,
  ⟨[-3,1,1,1,2], [7144,246,246,246,2118], [[0,775,775,775,577],[611,0,1288,1288,856],[611,1288,0,1288,856],[611,1288,1288,0,856],[565,1065,1065,1065,0]], 829⟩,
  ⟨[-2,-2,-1,1,1], [4338,4337,829,248,248], [[0,455,799,1000,1000],[455,0,799,1000,1000],[479,479,0,1046,1046],[431,431,751,0,951],[431,431,751,951,0]], -448⟩,
  ⟨[-2,-2,1,1,1], [4177,4176,549,549,549], [[0,511,891,891,891],[511,0,891,891,891],[545,545,0,959,959],[545,545,959,0,959],[545,545,959,959,0]], -113⟩,
  ⟨[-2,-1,-1,-1,2], [3475,592,592,592,4749], [[0,931,931,931,697],[649,0,1051,1051,734],[649,1051,0,1051,734],[649,1051,1051,0,734],[437,660,660,660,0]], -775⟩,
  ⟨[-2,-1,-1,1,1], [5518,1255,1255,986,986], [[0,779,779,884,884],[386,0,777,882,882],[386,777,0,882,882],[359,722,722,0,827],[359,722,722,827,0]], -288⟩,
  ⟨[-2,-1,-1,1,2], [3991,664,664,422,4259], [[0,857,857,955,576],[577,0,953,1054,621],[577,953,0,1054,621],[556,911,911,0,602],[493,790,790,885,0]], -241⟩,
  ⟨[-2,-1,1,1,1], [5648,860,1164,1164,1164], [[0,873,757,757,757],[429,0,751,751,751],[459,928,0,812,812],[459,928,812,0,812],[459,928,812,812,0]], 310⟩,
  ⟨[-2,1,1,1,1], [6364,909,909,909,909], [[0,638,638,638,638],[638,0,957,957,957],[638,957,0,957,957],[638,957,957,0,957],[638,957,957,957,0]], 1187⟩
]

/-- Exact enumeration of canonical full-support primitive profiles with four
independent binary kernel columns, under the height-3 bound. -/
theorem profile_complete : profiles = (certs.map Cert.w) ++
  [[-1,-1,-1,-1,1],[-1,-1,-1,1,1]] := by decide +kernel

theorem all_nonflat_bounds : certs.all certOK = true := by decide +kernel

theorem scaled_amgm (u v t s : Rat) (hu : 0 <= u) (hv : 0 <= v)
    (ht : 0 < t) (hs : 0 <= s) (h : s*s <= u*v) :
    2*t*s <= t*t*u+v := by
  by_cases hz : u = 0
  · have hzero : s = 0 := by
      by_cases hs0 : s = 0
      · exact hs0
      · have hsp : 0 < s := by grind
        have hprod := Rat.mul_pos hsp hsp
        grind
    grind
  · have hu' : 0 < u := by grind
    have hsq : 0 <= (t*u-s)*(t*u-s) := by
      rcases (show Or (0 <= t*u-s) (0 <= -(t*u-s)) by grind) with h1 | h1
      · exact Rat.mul_nonneg h1 h1
      · have h2 := Rat.mul_nonneg h1 h1
        grind
    by_cases hle : 2*t*s <= t*t*u+v
    · exact hle
    · have hpos : 0 < 2*t*s-(t*t*u+v) := by grind
      have hp := Rat.mul_pos hu' hpos
      grind

#print axioms profile_complete
#print axioms all_nonflat_bounds
#print axioms scaled_amgm
end Binary5Relation29
