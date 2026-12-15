import Std
namespace AbelianClosure81Pencil10
abbrev F := Fin 3
abbrev V := F × F
abbrev M := F × F × F × F

def vs : List V := (List.finRange 3).flatMap fun a => (List.finRange 3).map fun b => (a,b)
def ms : List M := vs.flatMap fun (a,b) => vs.map fun (c,d) => (a,b,c,d)
def dot (u v : V) : F := u.1*v.1+u.2*v.2
def act (m : M) (u : V) : V := (m.1*u.1+m.2.1*u.2,m.2.2.1*u.1+m.2.2.2*u.2)
def pencil (kind : Nat) (q : V) : M :=
  if kind=0 then (q.1,0,0,q.2)
  else if kind=1 then (q.1,q.2,q.2,0)
  else (q.1,q.2,q.2,-q.1)
def graphOK (kind : Nat) (m : M) : Bool :=
  act (pencil kind (act m (1,0))) (0,1) == act (pencil kind (act m (0,1))) (1,0)
def rootOK (kind : Nat) (alpha : V) (m : M) : Bool :=
  graphOK kind m && vs.all (fun u => dot alpha (act m u)+dot u (act (pencil kind (act m u)) u)==0)
def graphSpace (kind : Nat) : List M := ms.filter (graphOK kind)
def rootSpace (kind : Nat) (alpha : V) : List M := ms.filter (rootOK kind alpha)
def determinant (m : M) : F := m.1*m.2.2.2-m.2.1*m.2.2.1
def zeroM : M := (0,0,0,0)

theorem graph_sizes : (graphSpace 0).length=9 ∧ (graphSpace 1).length=9 ∧ (graphSpace 2).length=9 := by decide
theorem split_graph : (graphSpace 0).all (fun m => m.2.1==0 && m.2.2.1==0) = true := by decide
theorem double_graph : (graphSpace 1).all (fun m => m.2.1==m.2.2.1 && m.2.2.2==0) = true := by decide
theorem anisotropic_graph : (graphSpace 2).all (fun m => m.2.1==m.2.2.1 && m.2.2.2== -m.1) = true := by decide
theorem double_root_space : vs.all (fun alpha => (rootSpace 1 alpha).length<=3) = true := by decide
theorem anisotropic_root_space : vs.all (fun alpha => (rootSpace 2 alpha).length<=3) = true := by decide
theorem anisotropic_invertible : vs.all (fun alpha => (rootSpace 2 alpha).all (fun m => m==zeroM || !(determinant m == 0))) = true := by decide
theorem double_nonzero_invertible_or_same_image : vs.all (fun alpha => (rootSpace 1 alpha).all (fun m => !(determinant m == 0) || (m.2.1==0 && m.2.2.1==0 && m.2.2.2==0))) = true := by decide
theorem split_root_full : (rootSpace 0 (2,2)).length=9 := by decide
theorem split_partial_one_coordinate : vs.all (fun alpha => alpha==(2,2) || (rootSpace 0 alpha).all (fun m => if alpha.1!=2 then m.1==0 else m.2.2.2==0)) = true := by decide
def quad (a b c : F) (x y : F) : F := a*x*x+b*x*y+c*y*y
theorem invariant_quadratic_double : (List.finRange 3).all (fun a => (List.finRange 3).all (fun b => (List.finRange 3).all (fun c => !(vs.all (fun (x,y) => quad a b c (x+y) y==quad a b c x y)) || (a==0 && b==0)))) = true := by decide

#print axioms graph_sizes
#print axioms split_graph
#print axioms double_graph
#print axioms anisotropic_graph
#print axioms double_root_space
#print axioms anisotropic_root_space
#print axioms anisotropic_invertible
#print axioms double_nonzero_invertible_or_same_image
#print axioms split_root_full
#print axioms split_partial_one_coordinate
#print axioms invariant_quadratic_double
end AbelianClosure81Pencil10
