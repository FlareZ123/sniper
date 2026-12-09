import Std

namespace PQThetaAgent29

set_option maxHeartbeats 2000000

inductive Vertex (m : Nat) where
  | a : Fin m → Vertex m
  | b : Fin m → Vertex m
  | x : Vertex m
  | y : Vertex m
  deriving DecidableEq

structure Job where
  l : Nat
  r : Nat
  w : Nat

def job {m : Nat} : Vertex m → Job
  | .a i => ⟨4*i.val+1, 4*i.val+3, 2*(m-i.val)+1⟩
  | .b i => ⟨4*i.val+2, 8*m+7-4*i.val, 2*(m-i.val)⟩
  | .x => ⟨0,4*m+3,1⟩
  | .y => ⟨4*m+5,4*m+7,2*m+2⟩

def Conflict (a b : Job) : Prop :=
  (a.r < b.r ∧ b.l < a.r ∧ b.w < a.w) ∨
  (b.r < a.r ∧ a.l < b.r ∧ a.w < b.w)

def theta {m : Nat} : Vertex m → Vertex m → Prop
  | .a i, .b j => i = j
  | .b i, .a j => i = j
  | .a _, .x => True
  | .x, .a _ => True
  | .b _, .y => True
  | .y, .b _ => True
  | _, _ => False

theorem valid {m : Nat} (u : Vertex m) :
    (job u).l < (job u).r ∧ 0 < (job u).w := by
  cases u <;> simp [job] <;> omega

theorem exact_conflicts {m : Nat} (u v : Vertex m) :
    Conflict (job u) (job v) ↔ theta u v := by
  cases u <;> cases v <;> simp [Conflict, job, theta, Fin.ext_iff] <;> omega

def endpt {m : Nat} (u : Vertex m) (right : Bool) : Nat :=
  if right then (job u).r else (job u).l

theorem endpoint_injective {m : Nat} (u v : Vertex m) (a b : Bool) :
    endpt u a = endpt v b → u = v ∧ a = b := by
  cases u <;> cases v <;> cases a <;> cases b <;>
    simp [endpt, job, Fin.ext_iff] <;> omega

theorem weight_injective {m : Nat} (u v : Vertex m) :
    (job u).w = (job v).w → u = v := by
  cases u <;> cases v <;> simp [job, Fin.ext_iff] <;> omega

#print axioms valid
#print axioms exact_conflicts
#print axioms endpoint_injective
#print axioms weight_injective

end PQThetaAgent29
