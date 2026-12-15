import Std
namespace Agent57TwoExterior

set_option maxRecDepth 10000
set_option maxHeartbeats 0

def bit (w t : Nat) : Nat :=
  (List.range 4).foldl (fun s i => s + (((w &&& t) / 2^i) % 2)) 0 % 2

def types : List Nat := (List.range 12).map (fun i => i+4)
def Q : List Nat := [13,14,15]

def gap (E : List Nat) (w : Nat) : Int :=
  types.foldl (fun s t => if E.contains t then s else
    s + Int.ofNat (bit w t) * (if Q.contains t then -1 else 1)) 0

def restrictMask (g h w : Nat) : Nat := bit w g + 2 * bit w h

def validProfile (g h : Nat) : Bool :=
  (List.range 16).all (fun w =>
    let m := restrictMask g h w
    let d : Int := if m == 1 || m == 2 then 1 else 0
    gap [g,h] w >= d) &&
  (List.range 4).all (fun m =>
    let d : Int := if m == 1 || m == 2 then 1 else 0
    (List.range 16).any (fun w => restrictMask g h w == m &&
      gap [g,h] w == d))

theorem same_row : validProfile 4 5 = true := by decide
theorem cross_row : validProfile 4 8 = true := by decide

def Row := Nat × Nat × Nat × Int

def value (mask i k : Nat) (r : Row) : Int :=
  let u := r.1
  let v := r.2.1
  let j := r.2.2.1
  let sign : Int := if ((mask%2)*(u+v)+(mask/2)*j)%2 == 0 then 1 else -1
  sign * (Int.ofNat u)^i * (Int.ofNat j)^k

def endpoint (n1 n2 n : Nat) (r : Row) : Bool :=
  (r.1 == 0 && r.2.1 == 0 && r.2.2.1 == 0) ||
  (r.1 == n1 && r.2.1 == n2 && r.2.2.1 == n)

def certificate (p n1 n2 n beta : Nat) (rows : List Row) : Bool :=
  p > 0 && n1 < p && n2 < p && n < p &&
  rows.all (fun r => r.1 <= n1 && r.2.1 <= n2 && r.2.2.1 <= n &&
    (r.1+r.2.1+beta*r.2.2.1)%p == 0) &&
  (List.range 4).all (fun mask =>
    let d := if mask == 0 || mask == 3 then 2 else 1
    (List.range (d+1)).all (fun i =>
      (List.range (d+1-i)).all (fun k =>
        (rows.foldl (fun s r => s+r.2.2.2*value mask i k r) 0) %
          Int.ofNat p == 0))) &&
  (rows.foldl (fun s r => if endpoint n1 n2 n r then s+r.2.2.2 else s) 0) %
    Int.ofNat p != 0

theorem field11_mass3 :
    certificate 11 10 9 7 2
      [(0,0,0,10),(0,9,1,6),(1,8,1,6),(9,9,2,4),(10,8,2,9),
       (0,5,3,4),(1,4,3,5),(5,9,4,10),(0,1,5,1)] = true := by decide

theorem field11_mass4 :
    certificate 11 10 7 9 3
      [(0,0,0,10),(9,7,2,8),(10,6,2,6),(6,7,3,7),(7,6,3,8),
       (8,5,3,7),(3,7,4,10),(4,6,4,9),(0,4,6,1)] = true := by decide

theorem field13_mass4 :
    certificate 13 12 9 9 2
      [(0,0,0,7),(2,9,1,2),(3,8,1,11),(4,7,1,5),(0,7,3,8),
       (1,6,3,8),(9,9,4,3),(10,8,4,2),(0,3,5,5),(5,9,6,1)] = true := by decide

end Agent57TwoExterior
