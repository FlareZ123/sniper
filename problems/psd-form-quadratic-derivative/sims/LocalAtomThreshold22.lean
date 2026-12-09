import Std
namespace LocalAtomThreshold22

-- General k-column determinant numerator, clearing H^2.
theorem determinant_numerator (h i m k : Int) :
    (h*i-k*k)*(16-h-h*(m-1)) + 4*(16-h)*(m-1)*h +
      4*(2*(k-h))*(2*(k-h)) + 8*(2*(k-h))*(m-1)*h =
    h*(i*(16-m*h)+(36-20*m)*h+(k+8)*(k+8)*m-48*k-64) := by
  grind

-- Exact rational cuts in the k=5,n=4 and k=6,n=3 cases.
theorem cut54 : (1344 : Int) < 1369 := by decide
theorem cut63 : (1750 : Int) < 1849 := by decide

theorem reserve54 (m : Int) :
    16*(164*m*m-704*m+720) = 164*(4*m-11)*(4*m-11)+792*(4*m-11)+388 := by
  grind
theorem reserve63 (m : Int) :
    25*(190*m*m-712*m+648) = 190*(5*m-12)*(5*m-12)+1000*(5*m-12)+840 := by
  grind

-- Merge two deficits in the two-atom endpoint. This is the numerator of
-- 1/2+1/(2-a-b)-1/(2-a)-1/(2-b).
theorem deficit_merge (a b : Int) :
    (2-a-b)*(2-a)*(2-b)+2*(2-a)*(2-b)-
      2*(2-a-b)*(2-b)-2*(2-a-b)*(2-a) = a*b*(4-a-b) := by
  grind

-- Substitute t=z/4, u=t-3/4 into the numerator for (k,n)=(9,2).
-- The shift polynomial is multiplied by 1024; z=4u.
theorem reserve92 (z : Int) :
    -(z+3)^6 - 32*(z+3)^5 + 1152*(z+3)^4 - 3584*(z+3)^3 -
      2048*(z+3)^2 + 24576*(z+3) - 36864 =
    -z^6-50*z^5+537*z^4+6820*z^3+18049*z^2+25518*z+6471 := by
  grind

-- In fact 0 <= z <= 1 gives 51*z^4 >= z^6+50*z^5.
theorem endpoint_coefficients : (51 : Int) < 537 := by decide

-- Summed centered loads for full complement coverage, w_i=d_i and s=1.
theorem full_cover_margin (d D : Int) :
    (32-2*d)+2*(D-d)-4*(D-d)=32-2*D := by grind

-- Table checks are on masks, independent of numerical moment searches.
def rowsOK (n k : Nat) (ds : List Nat) (aux : List Nat) (rows : List (List Nat)) : Bool :=
  let all := 2^n-1
  let valid := (List.range n).map (fun i => 2^i) ++ aux
  ds.length == n && rows.length == n && ds.foldl (· + ·) 0 == 17 &&
  ((List.range n).all (fun i =>
    let row := rows[i]!
    ds[i]! > 0 && ds[i]! + row.length <= k &&
    row.all (fun s => valid.contains s) &&
    row.foldl (· + ·) 0 == all-2^i &&
    row.foldl (fun a b => a ||| b) 0 == all-2^i))

theorem table5 : rowsOK 5 5 [3,4,3,3,4] [5,7,15,24,26,29]
    [[26,4],[29],[26,1],[16,7],[15]] = true := by decide

theorem table6 : rowsOK 4 6 [4,5,4,4] [3,12,13]
    [[12,2],[13],[8,3],[4,3]] = true := by decide

theorem table7 : rowsOK 4 7 [4,4,5,4] [3]
    [[2,4,8],[1,4,8],[3,8],[3,4]] = true := by decide

theorem table7_atom3 : rowsOK 3 7 [6,6,5] [6,5]
    [[6],[5],[1,2]] = true := by decide

theorem table8 : rowsOK 3 8 [6,6,5] [] [[2,4],[1,4],[1,2]] = true := by decide

theorem table10 : rowsOK 2 10 [9,8] [] [[2],[1]] = true := by decide

theorem table17 : rowsOK 1 17 [17] [] [[]] = true := by decide

#print axioms determinant_numerator
#print axioms cut54
#print axioms cut63
#print axioms reserve54
#print axioms reserve63
#print axioms deficit_merge
#print axioms reserve92
#print axioms endpoint_coefficients
#print axioms full_cover_margin
#print axioms table5
#print axioms table6
#print axioms table7
#print axioms table7_atom3
#print axioms table8
#print axioms table10
#print axioms table17
end LocalAtomThreshold22
