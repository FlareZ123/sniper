import Std
namespace Conductance100

-- Stronger invariant for 7/11: unbalanced cut has nonnegative margin and
-- margin + edge-count imbalance >= 3; balanced cut needs margin >= 5.
def Good7 (a b c : Int) : Prop :=
  0<a ∧ 0<b ∧
  ((a=b ∧ 2*c+5≤7*a) ∨
   (a<b ∧ 2*c≤7*a ∧ 2*c+3≤6*a+b) ∨
   (b<a ∧ 2*c≤7*b ∧ 2*c+3≤6*b+a))

theorem robust7_degree4 (a b c k l : Int) (h : Good7 a b c)
    (hk : 0≤k) (hl : 0≤l) (hd : k+l≤4) :
    Good7 (a+k) b (c+l) ∨ Good7 a (b+l) (c+k) := by
  unfold Good7 at *
  omega

theorem robust7_cut (a b c : Int) (h : Good7 a b c) :
    2*c≤7*a ∧ 2*c≤7*b := by
  unfold Good7 at h
  omega

theorem ratio_bridge (a c : Int) :
    11*c≤7*(c+2*a) ↔ 2*c≤7*a := by omega

theorem strong_demands (d : Int) (hd : 5≤d) (h6 : d≠6) :
    let p := (4*d+10)/11
    let q := d-p-1
    2≤p ∧ 2≤q ∧ 0≤11*p-4*d ∧ 0≤10*q-4*d ∧
    (7≤d → 3*d≤7*q) := by
  dsimp
  by_cases h : 10 ≤ d
  · omega
  · have cases : d=5 ∨ d=7 ∨ d=8 ∨ d=9 := by omega
    rcases cases with h5 | h7 | h8 | h9 <;> simp_all <;> omega

theorem core_margin_failure (a b c : Int) (ha : 0<a) (hb : 3≤b)
    (hA : 0≤7*a-2*c) (hB : b≤7*b-2*c) (hn : ¬Good7 a b c) :
    (a=b ∧ b≤4) ∨ (b=a+1 ∧ a≤7 ∧ 7*a-2*c≤1) ∨
    (b=a+2 ∧ 7*a=2*c ∧ b≤14) := by
  unfold Good7 at hn
  omega

theorem repair_core_two (a b c : Int) (ha : 0<a)
    (h : b=a+2) (hm : 7*a=2*c) : Good7 (a+3) (b-2) (c-1) := by
  unfold Good7
  omega

abbrev Edge := Nat × Nat
abbrev Graph := Nat × List Edge

def subsets : List Nat → List (List Nat)
  | [] => [[]]
  | x::xs => let t := subsets xs; t ++ t.map (x::·)

def graph (n : Nat) (es : List Edge) : Graph := (n,es)
def complete (n : Nat) : Graph := (n,(List.range n).flatMap fun i => (List.range n).filterMap fun j => if i<j then some (i,j) else none)
def missing (n : Nat) : Graph := (n,(complete n).2.filter (· != (0,1)))
def book : Graph := (5,[(0,1),(0,2),(0,3),(0,4),(1,2),(1,3),(1,4)])
def cutCounts (g : Graph) (s : List Nat) : Nat × Nat × Nat :=
  let a := g.2.countP (fun (u,v) => s.contains u && s.contains v)
  let b := g.2.countP (fun (u,v) => !s.contains u && !s.contains v)
  (a,b,g.2.length-a-b)

def good4B (a b c : Nat) : Bool :=
  a>0 && b>0 && c≤4*min a b &&
  (c+2≤4*min a b || (c+1≤4*min a b && a != b) || (a+2≤b || b+2≤a))

def Good4 (a b c : Int) : Prop :=
  0<a ∧ 0<b ∧
  ((c+2≤4*a ∧ c+2≤4*b) ∨ (c+1≤4*a ∧ c+1≤4*b ∧ a≠b) ∨
    (c≤4*a ∧ c≤4*b ∧ (a+2≤b ∨ b+2≤a)))

theorem good4_bool_exact (a b c : Nat) : good4B a b c = true ↔ Good4 a b c := by
  by_cases hab : a≤b
  · simp [good4B,Good4,Nat.min_eq_left hab]
    omega
  · have hba : b≤a := by omega
    simp [good4B,Good4,Nat.min_eq_right hba]
    omega

def good7B (a b c : Nat) : Bool :=
  a>0 && b>0 && 2*c≤7*min a b &&
  (if a==b then 2*c+5≤7*a else 2*c+3≤6*min a b+max a b)

theorem good7_bool_exact (a b c : Nat) : good7B a b c = true ↔ Good7 a b c := by
  by_cases h : a=b
  · subst b; simp [good7B,Good7]; omega
  · by_cases hab : a<b
    · have hba : b≥a := by omega
      simp [good7B,Good7,h, Nat.min_eq_left hba, Nat.max_eq_right hba, hab]
      omega
    · have hba : b<a := by omega
      have hle : b≤a := by omega
      simp [good7B,Good7,h, Nat.min_eq_right hle, Nat.max_eq_left hle, hab, hba]
      omega

def robust (good : Nat → Nat → Nat → Bool) (g : Graph) : Bool :=
  (subsets (List.range (g.1-1))).any fun s => let (a,b,c) := cutCounts g s; good a b c

def extend (g : Graph) (ns : List Nat) (s : Nat) : Graph :=
  (g.1+1+s,g.2 ++ ns.map (·,g.1) ++ (List.range s).map (fun j => (g.1,g.1+1+j)))

def extensions (g : Graph) : List Graph :=
  (subsets (List.range g.1)).flatMap fun ns =>
    if 0<ns.length && ns.length≤4 then (List.range (5-ns.length)).map (extend g ns) else []

def ins (x : Nat) : List Nat → List (List Nat)
  | [] => [[x]]
  | y::ys => (x::y::ys) :: (ins x ys).map (y::·)
def perms : List Nat → List (List Nat)
  | [] => [[]]
  | x::xs => (perms xs).flatMap (ins x)

theorem ins_perm (x : Nat) (xs p : List Nat) (h : p ∈ ins x xs) :
    p.Perm (x::xs) := by
  induction xs generalizing p with
  | nil => simp [ins] at h; subst p; exact List.Perm.refl _
  | cons y ys ih =>
    simp only [ins, List.mem_cons, List.mem_map] at h
    rcases h with rfl | ⟨q,hq,rfl⟩
    · exact List.Perm.refl _
    · exact (List.Perm.cons y (ih q hq)).trans (List.Perm.swap x y ys)

theorem perms_sound (xs p : List Nat) (h : p ∈ perms xs) : p.Perm xs := by
  induction xs generalizing p with
  | nil => simp [perms] at h; subst p; exact List.Perm.refl _
  | cons x xs ih =>
    simp only [perms,List.mem_flatMap] at h
    rcases h with ⟨q,hq,hp⟩
    exact (ins_perm x q p hp).trans (List.Perm.cons x (ih q hq))

def relabel (g : Graph) (p : List Nat) : List Edge := g.2.map fun (u,v) =>
  let i:=p[u]!; let j:=p[v]!; (min i j,max i j)

def same (g h : Graph) : Bool :=
  g.1==h.1 && g.2.length==h.2.length &&
  (perms (List.range g.1)).any fun p => (relabel g p).isPerm h.2

def star (g : Graph) : Bool := g.2.length==g.1-1 &&
  (List.range g.1).any (fun u => g.2.countP (fun (v,w) => u==v || u==w)==g.1-1)

def bases4 : List Graph := [complete 3,missing 4,complete 4,book,missing 5,complete 5]
def finite4 : List Graph := bases4.flatMap extensions

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem independent_334 : finite4.length=334 ∧
    (finite4.filter (fun g => !(robust good4B g))).length=11 ∧
    finite4.all (fun g => robust good4B g || bases4.any (same g)) = true := by decide

-- Cut conductance >= p/q everywhere with equality somewhere; graphs connected.
def exactRatio (g : Graph) (p q : Nat) : Bool :=
  let v := (subsets (List.range (g.1-1))).filter (! ·.isEmpty)
  v.all (fun s => let (a,b,c) := cutCounts g s; p*(c+2*min a b)≤q*c) &&
  v.any (fun s => let (a,b,c) := cutCounts g s; p*(c+2*min a b)==q*c)

theorem independent_ratios4 :
    exactRatio (complete 3) 1 1 = true ∧ exactRatio (missing 4) 3 5 = true ∧
    exactRatio (complete 4) 2 3 = true ∧ exactRatio book 2 3 = true ∧
    exactRatio (missing 5) 5 7 = true ∧ exactRatio (complete 5) 3 4 = true := by decide

theorem large_star_cut (p t s e : Int) (hp : 2≤p) (ht : 0≤t) (hs : 0≤s)
    (he : 0≤e ∧ e≤1) (hk : 1≤t+e ∧ t+e+s≤4) (hn : 1≤t+s) :
    let i := t/2
    0≤i ∧ i≤t ∧ Good7 (p+i) (s+t-i) (t+e) := by
  dsimp
  unfold Good7
  have cases : t=0 ∨ t=1 ∨ t=2 ∨ t=3 ∨ t=4 := by omega
  rcases cases with h0 | h1 | h2 | h3 | h4 <;> simp_all <;> omega

#print axioms robust7_degree4
#print axioms robust7_cut
#print axioms ratio_bridge
#print axioms strong_demands
#print axioms core_margin_failure
#print axioms repair_core_two
#print axioms good4_bool_exact
#print axioms good7_bool_exact
#print axioms perms_sound
#print axioms independent_334
#print axioms independent_ratios4
#print axioms large_star_cut
end Conductance100
