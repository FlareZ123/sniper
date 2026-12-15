import Std

namespace ScherbakDegeneracy62

abbrev Poly := List Int

def add : Poly -> Poly -> Poly
  | [], b => b
  | a, [] => a
  | a :: as, b :: bs => (a + b) :: add as bs

def scale (c : Int) (a : Poly) : Poly := a.map (c * ·)

def mul : Poly -> Poly -> Poly
  | [], _ => []
  | a :: as, b => add (scale a b) (0 :: mul as b)

def trim (a : Poly) : Poly := (a.reverse.dropWhile (· == 0)).reverse

def derivAux : Nat -> Poly -> Poly
  | _, [] => []
  | n, a :: as => (Int.ofNat n * a) :: derivAux (n + 1) as

def deriv (a : Poly) : Poly := derivAux 1 (a.drop 1)

def derivN : Nat -> Poly -> Poly
  | 0, a => a
  | n+1, a => deriv (derivN n a)

def choose : Nat -> Nat -> Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, k+1 => choose n k + choose n (k+1)

def truncated (d m : Nat) : Poly := (List.range (m+1)).map (fun j => Int.ofNat (choose d j))

def det : Nat -> List (List Poly) -> Poly
  | 0, _ => [1]
  | _+1, [] => []
  | n+1, row :: rest =>
    row.zipIdx.foldl (fun acc (a,i) =>
      let minor := rest.map (fun r => r.take i ++ r.drop (i+1))
      let sign : Int := if i % 2 == 0 then 1 else -1
      add acc (scale sign (mul a (det n minor)))) []

def wronskian (d : Nat) (ms : List Nat) : Poly :=
  let fs := ms.map (truncated d)
  trim (det ms.length ((List.range ms.length).map (fun i => fs.map (derivN i))))

theorem W3 : wronskian 9 [1,2,3] = [0,0,18144,54432] := by decide
theorem W4 : wronskian 9 [1,2,3,5] = [0,0,0,18289152,109734912,164602368] := by decide
theorem W3_factor : wronskian 9 [1,2,3] =
    trim (scale 18144 (mul [0,0,1] [1,3])) := by decide
theorem W4_factor : wronskian 9 [1,2,3,5] =
    trim (scale 18289152 (mul [0,0,0,1] (mul [1,3] [1,3]))) := by decide

def evalHom (f : Poly) (a b : Int) : Int :=
  f.zipIdx.foldl (fun s (c,i) => s + c * a^i * b^(f.length-1-i)) 0

theorem common_root_W3 : evalHom (wronskian 9 [1,2,3]) (-1) 3 = 0 := by decide
theorem double_root_W4 : evalHom (wronskian 9 [1,2,3,5]) (-1) 3 = 0 ∧
    evalHom (deriv (wronskian 9 [1,2,3,5])) (-1) 3 = 0 := by decide

#print axioms W3
#print axioms W4
#print axioms W3_factor
#print axioms W4_factor
#print axioms common_root_W3
#print axioms double_root_W4
end ScherbakDegeneracy62
