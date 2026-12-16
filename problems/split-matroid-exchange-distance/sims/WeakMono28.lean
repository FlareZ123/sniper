import Std

/- Supporting arithmetic and the exact rank-six upper witness. The local
   graph/anchor induction and rank-six one-buffer reduction are analytic. -/
namespace WeakMono28

theorem near_double (r u v a z other : Nat)
    (_hv : 1 ≤ v) (ha : 1 ≤ a) (hz : z+1=v)
    (hpair : r ≤ u+v) (hs : u+z+a+other=r) :
    u+v=r ∧ a=1 ∧ other=0 := by omega

theorem third_cap (r u v w : Nat) (hr : 3≤r)
    (h : u+v=r) (h1 : r≤u+w) (h2 : r≤v+w) : 2≤w := by omega

theorem near_open (u v w : Nat) (hu : 1≤u) (_hv : 1≤v) (hw : 2≤w) :
    (u-1)+v+1=u+v ∧ u-1≤u ∧ v≤v ∧ 1≤w := by omega

theorem near_direct (u v w : Nat) (hu : 1≤u) (_hv : 1≤v) (hw : 2≤w) :
    (u-1)+(v-1)+2=u+v ∧ u-1≤u ∧ v-1≤v ∧ 2≤w := by omega

theorem near_forward (u v w : Nat) (hv : 1≤v) (hw : 2≤w) :
    u+(v-1)+1=u+v ∧ u≤u ∧ v-1≤v ∧ 1≤w := by omega

theorem near_reverse (u v w : Nat) (hu : 2≤u) (hw : 2≤w) :
    (u-2)+v+2=u+v ∧ u-2≤u ∧ v≤v ∧ 2≤w := by omega

theorem near_close (u v w : Nat) : u+v+0=u+v ∧ u≤u ∧ v≤v ∧ 0≤w := by omega

theorem other_slack (r u v n a : Nat) (ha : 1≤a)
    (hs : u+n+a≤r) (hp : r≤u+v) : n<v := by omega

theorem arbitrary_mobile (n cap rem extra : Nat) (hn : n<cap)
    (hrem : rem≤n) (hr : rem≤1) (he : extra≤2)
    (hbad : extra=2 → n+1=cap → rem=1) : n-rem+extra≤cap := by omega

theorem high_blocker (r u a z other : Nat) (hu : r≤u+2)
    (ha : 1≤a) (hs : u+a+z+other=r) :
    a=1 ∨ (a=2 ∧ z=0 ∧ other=0 ∧ u+2=r) := by omega

theorem small_incoming (r u v w : Nat) (hu : u+2=r)
    (hv : v≤2) (hp : r≤u+v) (hq : r≤v+w) :
    v=2 ∧ r≤w+2 := by omega

theorem high_partner (r u v w : Nat) (hr : 5≤r) (hu : u+2=r)
    (hv : v≤2) (hp : r≤u+v) (hq : r≤v+w) : 3≤u ∧ 3≤w := by omega

theorem low_rank_max (r u v w : Nat) (hr : r≤5)
    (hp : r≤u+v) : r≤max (max u v) w+2 := by omega

theorem cap_union_band (r u v h n : Nat) (hp : r≤u+v)
    (hh : u≤h+1) (hn : h+n≤r)
    (he : u+v=r → n<v) : n≤v := by omega

theorem cap_union_lower_universal (r u v h n : Nat) (hp : r≤u+v)
    (hh : h+1=u) (hn : h+n+1≤r)
    (he : u+v=r → n<v) : n<v := by omega

theorem weak_separated_savings (r T u v ci cj pi pj : Nat)
    (ht : ci+cj≤T) (hu : ci+pi=u) (hv : cj+pj=v)
    (hs : r≤u+v) : r≤T+pi+pj := by omega

-- The rank-six witness, every filler has an actual distinct label.
abbrev Row := List Nat
abbrev State := List Row

def col (a : Nat) : Nat := if a<6 then a%3 else ((a-6)/3+1)%3

def validRow (b : Row) : Bool := b.length==6 && decide b.Nodup &&
  (List.range 3).all (fun c => (b.filter (fun a => col a == c)).length ≤ 3)

def valid (s : State) : Bool := s.length==6 && s.all validRow

def initial : State := (List.range 6).map (fun i =>
  [i,(i+2)%6,(i+3)%6,6+3*i,7+3*i,8+3*i])

def target : State := (List.range 6).map (fun i =>
  [(i+5)%6,(i+2)%6,(i+3)%6,6+3*i,7+3*i,8+3*i])

def rep (b : Row) (a c : Nat) : Row := b.map (fun x => if x==a then c else x)

abbrev Move := Nat × Nat × Nat × Nat

def step (s : State) (m : Move) : Option State :=
  let (i,j,a,b) := m
  let x := s[i]!
  let y := s[j]!
  if i<6 && j<6 && i != j && x.contains a && !(y.contains a) &&
      y.contains b && !(x.contains b) then
    let z := (s.set i (rep x a b)).set j (rep y b a)
    if valid z then some z else none
  else none

def run (s : State) : List Move → Option State
  | [] => some s
  | m::ms => (step s m).bind (fun z => run z ms)

def moves : List Move := [(0,5,6,5),(0,1,0,1),(3,2,15,2),(3,4,3,4),
  (3,5,4,6),(0,2,1,15),(0,3,15,6)]

def sameRows (s t : State) : Bool :=
  (List.range 6).all (fun i => (s[i]!).all (fun a => (t[i]!).contains a) &&
                             (t[i]!).all (fun a => (s[i]!).contains a))

theorem rank6_witness_valid : valid initial = true ∧ valid target = true := by decide

theorem rank6_witness_length : moves.length = 7 := by decide

theorem rank6_witness_exact : (run initial moves).any (fun s => sameRows s target) = true := by decide

#print axioms near_double
#print axioms third_cap
#print axioms near_open
#print axioms near_direct
#print axioms near_forward
#print axioms near_reverse
#print axioms near_close
#print axioms other_slack
#print axioms arbitrary_mobile
#print axioms high_blocker
#print axioms small_incoming
#print axioms high_partner
#print axioms low_rank_max
#print axioms cap_union_band
#print axioms cap_union_lower_universal
#print axioms weak_separated_savings
#print axioms rank6_witness_valid
#print axioms rank6_witness_length
#print axioms rank6_witness_exact
end WeakMono28
