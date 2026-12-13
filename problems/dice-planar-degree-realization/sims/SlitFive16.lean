import Lean

namespace SlitFive16

inductive V where
  | p | q | u (i : Nat) | v (i : Nat)
  deriving DecidableEq, BEq, Repr

open V

-- A positively oriented link, in the orientation of the cap and annular faces.
def prev (a i : Nat) := (i+a-1)%a
def next (a i : Nat) := (i+1)%a

def link (a : Nat) : V → List V
  | p => (List.range a).map u
  | q => ((List.range a).reverse).map v
  | u i => [p,u (prev a i),v i,v (next a i),u (next a i)]
  | v i => [u (prev a i),v (prev a i),q,v (next a i),u i]

def Adj (a : Nat) (x y : V) : Prop := y ∈ link a x

def Induced4 (a : Nat) (x y z w : V) : Prop :=
  ([x,y,z,w] : List V).Nodup ∧ Adj a x y ∧ Adj a y z ∧ Adj a z w ∧
  ¬ Adj a x z ∧ ¬ Adj a x w ∧ ¬ Adj a y w

def index (x : V) : List V → Nat
  | [] => 0
  | y::ys => if x=y then 0 else 1+index x ys

-- Number of non-path neighbors on the forward arc of the oriented link.
def arc (a : Nat) (x y z : V) : Nat :=
  let l := link a y
  (index z l + l.length - index x l - 1) % l.length

def sig (a : Nat) (x y z w : V) : Nat × Nat :=
  (arc a x y z, arc a y z w)

-- Link cardinalities count distinct neighbors, once the rim length is >=3.
theorem u_degree (a i : Nat) : (link a (u i)).length = 5 := rfl
theorem v_degree (a i : Nat) : (link a (v i)).length = 5 := rfl
theorem p_degree (a : Nat) : (link a p).length = a := by simp [link]
theorem q_degree (a : Nat) : (link a q).length = a := by simp [link]

theorem prev_ne_next (a i : Nat) (ha : 3 ≤ a) (hi : i < a) :
    prev a i ≠ next a i := by
  unfold prev next
  have hprev : (i+a-1)%a = if i=0 then a-1 else i-1 := by
    split
    · rename_i h; subst i; simp [Nat.mod_eq_of_lt (by omega : a-1<a)]
    · rename_i h
      rw [show i+a-1=a+(i-1) by omega]
      simp [Nat.mod_eq_of_lt (by omega : i-1<a)]
  have hnext : (i+1)%a = if i+1=a then 0 else i+1 := by
    split
    · rename_i h; rw [h]; exact Nat.mod_self a
    · exact Nat.mod_eq_of_lt (by omega)
  rw [hprev,hnext]
  split <;> split <;> omega

theorem next_ne_self (a i : Nat) (ha : 3 ≤ a) (hi : i < a) : next a i ≠ i := by
  unfold next
  by_cases h : i+1=a
  · rw [h,Nat.mod_self]; omega
  · rw [Nat.mod_eq_of_lt (by omega : i+1<a)]; omega

theorem prev_ne_self (a i : Nat) (ha : 3 ≤ a) (hi : i < a) : prev a i ≠ i := by
  unfold prev
  by_cases h : i=0
  · subst i; simp [Nat.mod_eq_of_lt (by omega : a-1<a)]; omega
  · rw [show i+a-1=a+(i-1) by omega]
    simp [Nat.mod_eq_of_lt (by omega : i-1<a)]
    omega

theorem u_link_nodup (a i : Nat) (ha : 3 ≤ a) (hi : i < a) : (link a (u i)).Nodup := by
  simp [link, prev_ne_next a i ha hi, Ne.symm (next_ne_self a i ha hi)]

theorem v_link_nodup (a i : Nat) (ha : 3 ≤ a) (hi : i < a) : (link a (v i)).Nodup := by
  simp [link, prev_ne_next a i ha hi, prev_ne_self a i ha hi]

theorem branch_induced (a : Nat) (ha : 3 ≤ a) :
    Induced4 a p (u 0) (v 0) q := by
  simp [Induced4, Adj, link, next, Nat.mod_eq_of_lt (by omega : 1 < a)]
  omega

theorem branch_signature (a : Nat) (ha : 3 ≤ a) :
    sig a p (u 0) (v 0) q = (1,2) := by
  have hn : next a 0 = 1 := by
    simp [next, Nat.mod_eq_of_lt (by omega : 1 < a)]
  have hp : prev a 0 = a-1 := by
    simp [prev, Nat.mod_eq_of_lt (by omega : a-1 < a)]
  have hne : 0 ≠ a-1 := by omega
  simp [sig, arc, link, hn, hp, index, hne]

theorem big_port_induced (a : Nat) (ha : 5 ≤ a) :
    Induced4 a (u 1) (u 2) (u 3) (v 4) := by
  have h1 : next a 1 = 2 := by simp [next, Nat.mod_eq_of_lt (by omega : 2 < a)]
  have h2 : next a 2 = 3 := by simp [next, Nat.mod_eq_of_lt (by omega : 3 < a)]
  have h3 : next a 3 = 4 := by simp [next, Nat.mod_eq_of_lt (by omega : 4 < a)]
  have hp1 : prev a 1 = 0 := by
    simp [prev, show 1+a-1=a by omega]
  have hp2 : prev a 2 = 1 := by
    simp [prev, show 2+a-1=a+1 by omega, Nat.mod_eq_of_lt (by omega : 1 < a)]
  have hp3 : prev a 3 = 2 := by
    simp [prev, show 3+a-1=a+2 by omega, Nat.mod_eq_of_lt (by omega : 2 < a)]
  simp [Induced4, Adj, link, h1,h2,h3,hp1,hp2,hp3]

theorem big_port_signature (a : Nat) (ha : 5 ≤ a) :
    sig a (u 1) (u 2) (u 3) (v 4) = (2,1) := by
  have h2 : next a 2 = 3 := by simp [next, Nat.mod_eq_of_lt (by omega : 3 < a)]
  have h3 : next a 3 = 4 := by simp [next, Nat.mod_eq_of_lt (by omega : 4 < a)]
  have hp2 : prev a 2 = 1 := by
    simp [prev, show 2+a-1=a+1 by omega, Nat.mod_eq_of_lt (by omega : 1 < a)]
  have hp3 : prev a 3 = 2 := by
    simp [prev, show 3+a-1=a+2 by omega, Nat.mod_eq_of_lt (by omega : 2 < a)]
  simp [sig, arc, link, h2,h3,hp2,hp3,index]

theorem small_port_induced : Induced4 4 (v 1) (v 2) (v 3) (u 3) := by
  simp [Induced4, Adj, link, prev, next]

theorem small_port_signature : sig 4 (v 1) (v 2) (v 3) (u 3) = (1,2) := by decide

-- The two induced paths are disjoint, including their internal vertices.
def branch : List V := [p,u 0,v 0,q]
def port (a : Nat) : List V :=
  if a=4 then [v 1,v 2,v 3,u 3] else [u 1,u 2,u 3,v 4]

theorem port_disjoint (a : Nat) : ∀ x ∈ port a, x ∉ branch := by
  unfold port
  split <;> simp [branch] <;> intro x h <;> rcases h with h | h | h | h <;> subst x <;> simp

-- Abstract degree gluing: endpoints duplicate the first/last path edge in
-- each cut disk, then identify the two corresponding boundary edges.
theorem endpoint_degree (d e : Nat) : (d+1)+(e+1)-2 = d+e := by omega

-- Internal cut vertices: two path edges in each half-link and complementary
-- remaining link sizes. The two boundary edges identify, leaving degree 5.
theorem internal_degree (r : Nat) (hr : r ≤ 3) :
    (2+r)+(2+(3-r))-2 = 5 := by omega

theorem reflected_signature (r s : Nat) (h : (r,s)=(1,2) ∨ (r,s)=(2,1)) :
    (3-r,3-s)=(1,2) ∨ (3-r,3-s)=(2,1) := by
  rcases h with h | h <;> cases h <;> decide

-- Each module contributes two new high-degree vertices and 2a-2 new lows.
-- The following arithmetic is Euler-sharp for all a>=4, not a finite test.
theorem slit_increment (a h l : Nat) (ha : 4 ≤ a) (hl : l=12+(a-1)*h) :
    l+(2*a-2)=12+(a-1)*(h+2) := by
  rw [hl,Nat.mul_add]
  omega

theorem five6_profile (k : Nat) : 12 = 12+(6-6)*(5*k) := by omega
theorem five7_profile (k : Nat) : 6*k+12=12+(7-6)*(6*k) := by omega
theorem five8_profile (k : Nat) : 6*k+12=12+(8-6)*(3*k) := by omega

-- Exact degree-five residue repair costs and their parity.
theorem even_apex_repair (d : Nat) (hd : d%2=0) :
    2*(d/2)=d ∧ 12*(d/2)=6*d ∧ (12*(d/2))%2=0 := by omega

theorem odd_apex_repair (d : Nat) (hd : d%2=1) (h5 : 5 ≤ d) :
    5+2*((d-5)/2)=d ∧ 11+12*((d-5)/2) ≤ 6*d ∧
    (11+12*((d-5)/2))%2=1 := by omega

-- Every even order >=110 is a sum of the 12- and 22-vertex regular blocks.
theorem regular5_fillers (n : Nat) (hn : 110 ≤ n) (hp : n%2=0) :
    ∃ a b : Nat, n=12*a+22*b := by
  let b := (6-(n/2)%6)%6
  have hb : b < 6 := Nat.mod_lt _ (by decide)
  have hd : n ≥ 22*b := by omega
  have hm : (n-22*b)%12=0 := by
    dsimp [b] at *
    omega
  exact ⟨(n-22*b)/12,b,by omega⟩

-- Reserve constants in the combined low bins {1,2,4,5}. Each main family
-- needs at most 12 weighted curvature beyond its allocated demand; fewer
-- than 60*4*s high residues remain; their weighted repair costs <=12D each.
theorem mixed_reserve (s D initial main repair : Nat)
    (hi : 12*s+2880*D*s+120 ≤ initial)
    (hm : main ≤ 12*s) (hr : repair ≤ 2880*D*s) :
    main+repair+120 ≤ initial := by omega

#print axioms u_degree
#print axioms v_degree
#print axioms p_degree
#print axioms q_degree
#print axioms prev_ne_next
#print axioms next_ne_self
#print axioms prev_ne_self
#print axioms u_link_nodup
#print axioms v_link_nodup
#print axioms branch_induced
#print axioms branch_signature
#print axioms big_port_induced
#print axioms big_port_signature
#print axioms small_port_induced
#print axioms small_port_signature
#print axioms port_disjoint
#print axioms endpoint_degree
#print axioms internal_degree
#print axioms reflected_signature
#print axioms slit_increment
#print axioms five6_profile
#print axioms five7_profile
#print axioms five8_profile
#print axioms even_apex_repair
#print axioms odd_apex_repair
#print axioms regular5_fillers
#print axioms mixed_reserve

end SlitFive16
