import Std
namespace BridgePaths22
abbrev F := Fin 3
abbrev Mat := F × F × F × F

def mul (A B : Mat) : Mat :=
  (A.1*B.1 + A.2.1*B.2.2.1,
   A.1*B.2.1 + A.2.1*B.2.2.2,
   A.2.2.1*B.1 + A.2.2.2*B.2.2.1,
   A.2.2.1*B.2.1 + A.2.2.2*B.2.2.2)
def one : Mat := (1,0,0,1)
def negOne : Mat := (2,0,0,2)
def T (a : F) : Mat := (-a,2,1,0)
def vals : List F := [0,1,2]
def signs : List F := [1,2]
def words : Nat → List (List F)
  | 0 => [[]]
  | n+1 => vals.flatMap fun a => (words n).map (a::·)
def prod (l : List F) : Mat := l.foldl (fun M a => mul (T a) M) one
def cont (l : List F) : F × F := l.foldl (fun (x,y) a => (a*x-y,x)) (1,0)
def closes (a b : F) (l : List F) : Bool :=
  let M := prod (a::(l++[b]))
  M == one || M == negOne
def hasSign (n : Nat) (a b s : F) : Bool :=
  (words n).any (fun l => closes a b l && (cont l).1 == s)

theorem cycle6_signs : vals.all (fun a => vals.all (fun b => signs.all (hasSign 4 a b))) = true := by decide

theorem cycle7_signs : vals.all (fun a => vals.all (fun b => signs.all (hasSign 5 a b))) = true := by decide

theorem cycle5_signs_except : vals.all (fun a => vals.all (fun b =>
  if a==b && a != 0 then signs.any (hasSign 3 a b) else signs.all (hasSign 3 a b))) = true := by decide

-- Inserting two zero diagonals multiplies transfer by -I.
theorem two_zero_transfer : mul (T 0) (T 0) = negOne := by decide

theorem negate_commutes (A : Mat) : mul negOne A = mul A negOne := by
  obtain ⟨a,b,c,d⟩ := A
  revert a b c d
  decide

theorem continuation_sign (a x y : F) :
  (a*(-x)-(-y),-x) = (-(a*x-y),-x) := by revert a x y; decide
theorem zero_prepend_cont : cont [0,0] = (2,0) := by decide

-- Three-vertex singular path: fixed zero end forces sign 2;
-- fixed nonzero end permits either sign.
theorem path3_singular_signs : vals.all (fun a => signs.all (fun s =>
  ((words 2).any (fun l => cont (a::l) == (0,s))) == (a != 0 || s==2))) = true := by decide

theorem path2_singular_signs : signs.all (fun s => (words 2).any (fun l => cont l == (0,s))) = true := by decide

#print axioms cycle6_signs
#print axioms cycle7_signs
#print axioms cycle5_signs_except
#print axioms two_zero_transfer
#print axioms negate_commutes
#print axioms continuation_sign
#print axioms zero_prepend_cont
#print axioms path3_singular_signs
#print axioms path2_singular_signs
end BridgePaths22
