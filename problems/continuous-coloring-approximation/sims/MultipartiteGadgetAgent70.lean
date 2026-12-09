import Std

namespace MultipartiteGadget

/-- The c singleton parts B are indexed by [0,c). -/
def next (c i : Nat) : Nat := if i+1=c then 0 else i+1

 theorem next_bound {c i : Nat} (hi : i<c) : next c i<c := by
  unfold next; split <;> omega
 theorem next_ne {c i : Nat} (hc : 2≤c) (hi : i<c) : next c i≠i := by
  unfold next; split <;> omega
 theorem next_inj {c i j : Nat} (hi : i<c) (hj : j<c)
    (h : next c i=next c j) : i=j := by
  unfold next at h; split at h <;> split at h <;> omega
 theorem next_surj {c w : Nat} (hw : w<c) : ∃ i<c, next c i=w := by
  by_cases h : w=0
  · refine ⟨c-1,by omega,?_⟩
    unfold next; split <;> omega
  · refine ⟨w-1,by omega,?_⟩
    unfold next; split <;> omega
 theorem no_two_cycle {c i : Nat} (hc : 3≤c) (hi : i<c) : next c (next c i)≠i := by
  unfold next; repeat' first | split | omega

/-- One A vertex for each unordered B pair, whose virtual edge color is one
    endpoint. The actual B-B edge receives the other color. In particular
    the cyclic pair {i,next i} has virtual color i. -/
def virt (c u v : Nat) : Nat :=
  if next c u=v then u else if next c v=u then v else min u v

def actual (c u v : Nat) : Nat := if virt c u v=u then v else u

theorem virt_endpoint {c u v : Nat} : virt c u v=u ∨ virt c u v=v := by
  unfold virt
  split <;> try simp_all
  split <;> try simp_all
  omega

theorem virt_symm {c u v : Nat} (hc : 3≤c) (hu : u<c) (hv : v<c) :
    virt c u v=virt c v u := by
  have h := no_two_cycle hc hu
  unfold virt
  repeat' first | split | omega | simp_all [Nat.min_comm]

theorem designated {c i : Nat} : virt c i (next c i)=i := by simp [virt]

theorem pair_split {c u v : Nat} (huv : u≠v) :
    (virt c u v=u ∧ actual c u v=v) ∨ (virt c u v=v ∧ actual c u v=u) := by
  rcases virt_endpoint (c:=c) (u:=u) (v:=v) with h|h
  · exact Or.inl ⟨h,by simp [actual,h]⟩
  · exact Or.inr ⟨h,by simp [actual,h,Ne.symm huv]⟩

/-- A vertex with virtual color i and other endpoint j has vertex-ball
    color next i. Its two bridge edges receive i, the possible edge to
    next i receives j, and every remaining edge to w receives w. -/
def spoke (c i j w : Nat) : Nat :=
  if w=i ∨ w=j then i else if w=next c i then j else w

theorem spoke_bound {c i j w : Nat} (hi : i<c) (hj : j<c) (hw : w<c) :
    spoke c i j w<c := by
  unfold spoke; repeat' first | split | omega

theorem absent_part {c i j w : Nat} (hc : 3≤c) (hi : i<c) (hj : j<c) (hij : i≠j) :
    spoke c i j w≠next c i := by
  have h := next_ne (by omega) hi
  unfold spoke; repeat' first | split | omega

theorem double_color {c i j w : Nat} (hij : i≠j) :
    spoke c i j w=i ↔ w=i ∨ w=j := by
  unfold spoke; repeat' first | split | omega

/-- Every allowed color except the repeated bridge color has exactly one
    incident edge at this A vertex. This is the explicit inverse. -/
theorem other_color_iff {c i j k w : Nat} (hc : 3≤c) (hi : i<c) (hj : j<c)
    (hij : i≠j) (hki : k≠i) (hkp : k≠next c i) :
    spoke c i j w=k ↔ w=(if k=j then next c i else k) := by
  have h := next_ne (by omega) hi
  unfold spoke
  repeat' first | split | omega

theorem other_color_exists_unique {c i j k : Nat} (hc : 3≤c) (hi : i<c) (hj : j<c)
    (hk : k<c) (hij : i≠j) (hki : k≠i) (hkp : k≠next c i) :
    ∃ w<c, spoke c i j w=k ∧ ∀ z<c, spoke c i j z=k → z=w := by
  let w := if k=j then next c i else k
  have hb : w<c := by
    dsimp [w]; split
    · exact next_bound hi
    · exact hk
  refine ⟨w,hb,?_,?_⟩
  · apply (other_color_iff hc hi hj hij hki hkp).2; rfl
  · intro z _ h
    exact (other_color_iff hc hi hj hij hki hkp).1 h

/-- The marked B vertex next k has exactly one spoke of color k in the
    whole A family: the one on the designated virtual pair. -/
theorem marked_leaf {c i j k : Nat} (hc : 3≤c) (hi : i<c) (hj : j<c) (hk : k<c)
    (hij : i≠j) :
    spoke c i j (next c k)=k ↔ i=k ∧ j=next c k := by
  have hi' := next_ne (by omega) hi
  have hk' := next_ne (by omega) hk
  have hinj : next c i=next c k → i=k := next_inj hi hk
  unfold spoke
  repeat' first | split | omega

/-- Saturation arithmetic over integers, avoiding truncated subtraction.
    a is the number of A vertices, so 2a=c(c-1). The total support
    edges are ac+a; total available forest edges are c(n-1)-a. -/
theorem support_capacity {c a : Int} (ha : 2*a=c*(c-1)) :
    a*c+a = c*(a+c-1)-a := by
  simp only [Int.mul_sub, Int.mul_add] at *
  rw [Int.mul_comm a c]
  omega

/-- Once an induced vertex-centered set has objective at most that of
    the constructed A, all inequalities in the support count are tight. -/
theorem equality_chain {required e capacity k m : Int}
    (h1 : required≤e) (h2 : e≤capacity-m) (h3 : k≤m)
    (h4 : capacity-k≤required) :
    required=e ∧ e=capacity-m ∧ m=k := by omega

#print axioms next_surj
#print axioms virt_symm
#print axioms pair_split
#print axioms absent_part
#print axioms double_color
#print axioms other_color_exists_unique
#print axioms marked_leaf
#print axioms support_capacity
#print axioms equality_chain
end MultipartiteGadget
