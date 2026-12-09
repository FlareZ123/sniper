import Std

/-!
Kernel-checked finite certificate for the selected 102 x 102 minor in the
SU(4) curvature-isotropy computation. The sparse row payload stores each
nonzero as (two-hex-digit column, two-hex-digit residue) modulo 101.
gaussianPivotProduct performs modular Gaussian elimination, finding each
pivot inverse by finite search rather than assuming Fermat's theorem. Its
output is 7, hence nonzero. The standard row-operation argument identifies
this product (with swap signs) with the minor's determinant. The geometric
derivation of the matrix and rational-to-modular bridge are documented in
the accompanying independent review. This checks the finite certificate,
not the full geometric proof.
-/

def prime : Nat := 101

def invMod (q : Nat) : Nat := Id.run do
  let mut result := 0
  for x in [:prime] do
    if result == 0 && q * x % prime == 1 then
      result := x
  return result

def inverseCheck : Bool :=
  (Array.range 101).all fun q =>
    q == 0 || q * invMod q % prime == 1

def gaussianPivotProduct (input : Array (Array Nat)) : Nat := Id.run do
  let n := input.size
  let mut a := input
  let mut d := 1
  let mut failed := false
  for i in [:n] do
    if !failed then
      let mut pivot : Option Nat := none
      for k in [:n] do
        if k >= i && pivot.isNone && a[k]![i]! % prime != 0 then
          pivot := some k
      match pivot with
      | none => failed := true
      | some k =>
        if k != i then
          let ri := a[i]!
          let rk := a[k]!
          a := a.set! i rk
          a := a.set! k ri
          d := (prime - d) % prime
        let q := a[i]![i]! % prime
        let qInv := invMod q
        if qInv == 0 then
          failed := true
        else
          d := d * q % prime
          for j in [:n] do
            if j > i then
              let factor := (a[j]![i]! % prime) * qInv % prime
              if factor != 0 then
                let mut row := a[j]!
                for c in [:n] do
                  if c >= i then
                    row := row.set! c ((row[c]! + prime - factor * a[i]![c]! % prime) % prime)
                a := a.set! j row
  return if failed then 0 else d % prime

def hexDigit (c : Char) : Nat :=
  if c.toNat >= 48 && c.toNat <= 57 then c.toNat - 48 else c.toNat - 87

def decodeHexAux : List Char → List Nat
  | a :: b :: cs => (hexDigit a * 16 + hexDigit b) :: decodeHexAux cs
  | _ => []

def decodeHex (s : String) : Array Nat := (decodeHexAux s.toList).toArray

def decodeSparseRow (s : String) : Array Nat := Id.run do
  let mut row := Array.replicate 102 0
  let data := decodeHex s
  for i in [:data.size / 2] do
    row := row.set! data[2 * i]! data[2 * i + 1]!
  return row

def sparseRows : Array String := #[
  "0220031304610d32",
  "02130323045d0d25",
  "0230035a04090d3b",
  "05500631081a09050a3a0c48",
  "05340650074b092b0a050b1d",
  "061a075008340a480b050c2b",
  "054b07310850091d0b3a0c05",
  "052506280851091f0a340c4b",
  "053d0625071409310a1f0b1a",
  "06510725083d0a4b0b1f0c31",
  "051407280825091a0b340c1f",
  "0207034f04530d16",
  "0f20101311611a32",
  "0f131023115d1a25",
  "0f30105a11091a3b",
  "12501331151a1605173a1948",
  "12341350144b162b1705181d",
  "131a1450153417481805192b",
  "124b14311550161d183a1905",
  "122513281551161f1734194b",
  "123d132514141631171f181a",
  "13511425153d174b181f1931",
  "121414281525161a1834191f",
  "0f07104f11531a16",
  "1b201c131d612632",
  "1b131c231d5d2625",
  "1b301c5a1d09263b",
  "1e501f31211a2205233a2548",
  "1e341f50204b222b2305241d",
  "1f1a2050213423482405252b",
  "1e4b20312150221d243a2505",
  "1e251f282151221f2334254b",
  "1e3d1f2520142231231f241a",
  "1f512025213d234b0b0c2531",
  "1e1420282125221a2434251f",
  "1b071c4f1d532616",
  "2726285d3164",
  "2703285d312532613b32",
  "275a284e313b32524432",
  "29302a312c1a2d052e3a304833523c044c32",
  "29342a302b4b2d2e052f1d34523d045332",
  "2a1a2b302c342e482f05302b35523e045932",
  "294b2b312c302d1d2f3a300536523f045e32",
  "29252a282c512d642e34304b375240046232",
  "293d2a252b142d312e642f1a385241046332",
  "2a512b252c3d2e4b2f643031395242046432",
  "29142b282c252d1a2f3430643a5243046532",
  "274f2853315b3b524404",
  "273f32553b4a",
  "27352852324b3b3b4425",
  "2952332d3431361a3705383a3a483c084c25",
  "2a523334342d354b372b3805391d3d085325",
  "2b52341a352d3634384839053a2b3e085925",
  "2c52334b3531362d371d393a3a053f085e25",
  "2d52332534283651376138343a4b40086225",
  "2e52333d3425351437313861391a41086325",
  "2f5234513525363d384b39613a3142086425",
  "3052331435283625371a39343a6143086525",
  "2935330b3c473d313f1a4005413a43484c3b",
  "2a35340b3c343d473e4b402b4105421d533b",
  "2b35350b3d1a3e473f3441484205432b593b",
  "2c35360b3c4b3e313f47401d423a43055e3b",
  "2d35370b3c253d283f5140164134434b623b",
  "2e35380b3c3d3d253e1440314116421a633b",
  "2f35390b3d513e253f3d414b42164331643b",
  "30353a0b3c143e283f25401a42344316653b",
  "45624734480a490f4b2b",
  "464b482b49054a1d4e1a4f05503a5248",
  "451a473449484a054b2b4d34541a5505563a5848",
  "4631481d4a3a4b054e345a055b3a5d48",
  "45284751483449344b4b4f345a4b5f3a6148",
  "45254614483149344a1a50345b4b5f60",
  "45514625473d494b4a344b3151345c4b6060",
  "295e33163c124c2b53345e4b6260632b651d",
  "45624d314f56500a513a",
  "46314e3450485105522b552b5605571d",
  "451a47314d314f1d513a5205541a5a2b5b055c1d",
  "454048314e514f345034524b551a5f05601d",
  "452849314d144f315034511a561a5f3a",
  "2a5e34163d124c31532b591a623a63606448",
  "4d315403562b570a5856",
  "461a4e4b551d573a58055b485c055d2b",
  "46404d3d4f4b545155345634584b5a315f486005612b",
  "2b5e35163e12534b592b5e31631d6460653a",
  "473454035a3a5c0f5d0a",
  "2c5e36163f124c1a59345e2b6248642b6560",
  "2d5e371640124c40533d5e14625c6331651a",
  "2e5e381641124c28534059516234635c644b",
  "2f5e39164212531459405e28631a645c6534",
  "305e3a1643124c51593d5e40624b6431655c",
  "016147374b144d375114",
  "48145714",
  "0e04452e4951542e5c14",
  "0217033004090d320f22104e11241a6346644a0c552e6014",
  "012f0247033a042a0d3547014b59562e",
  "0243031704410d020f17103011091a324859572e",
  "0e04452e4f14542e5851",
  "01360247033a042a0d354d64510c5a376151",
  "000446374a144e2e5251",
  "450a464e494c4a0e4e4e4f19520e",
  "015802530337045d0d61274e28243163473c4b4e5a17610e",
  "022f034004270d59463747334a1c4b304d324e375135521c"
]

def matrix : Array (Array Nat) := sparseRows.map decodeSparseRow

example : sparseRows.size = 102 := by native_decide
example : (matrix.all fun row => row.size == 102) = true := by native_decide
example : inverseCheck = true := by native_decide
example : gaussianPivotProduct matrix = 7 := by native_decide
example : 7 % 101 ≠ 0 := by decide
