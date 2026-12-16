import Std

namespace Seidel60

set_option maxRecDepth 10000
set_option maxHeartbeats 0

structure Blocks where
  a : Nat
  b : Nat
  c : Nat
  d : Nat
  deriving DecidableEq, Repr

def Blocks.order (g : Blocks) : Nat := g.a+g.b+g.c+g.d

def spoly (a b c d t : Int) : Int :=
  let h := a+c-b-d
  let n := a+b+c+d
  let y := t*t-1
  y*y-h*t*y+(n-2*(a+c)*(b+d))*y+4*b*c*((a-d)*t+2*a*d-a-d)

def qpoly (g : Blocks) (t : Int) : Int := spoly g.a g.b g.c g.d t

def rpoly (p q r s t : Int) : Int := (t-p)*(t-q)*(t-r)*(t-s)

-- Four invariants determine the monic quartic exactly.
def invariants (a b c d p q r s : Int) : Prop :=
  a+c-b-d=p+q+r+s ∧
  (a+b+c+d-1)^2+3=p^2+q^2+r^2+s^2 ∧
  8*b*c*d*(a-1)=(1-p)*(1-q)*(1-r)*(1-s) ∧
  8*a*b*c*(d-1)=(-1-p)*(-1-q)*(-1-r)*(-1-s)

instance (a b c d p q r s : Int) : Decidable (invariants a b c d p q r s) := by unfold invariants; infer_instance

theorem spoly_expand (a b c d t : Int) : spoly a b c d t =
    t^4-(a+c-b-d)*t^3+(a+b+c+d-2-2*(a+c)*(b+d))*t^2+
    (a+c-b-d+4*b*c*(a-d))*t+(1-(a+b+c+d)+2*(a+c)*(b+d)+4*b*c*(2*a*d-a-d)) := by
  simp [spoly]; grind (splits := 0)

theorem rpoly_expand (p q r s t : Int) : rpoly p q r s t =
    t^4-(p+q+r+s)*t^3+(p*q+p*r+p*s+q*r+q*s+r*s)*t^2+
    (-(p*q*r+p*q*s+p*r*s+q*r*s))*t+p*q*r*s := by
  simp [rpoly]; grind (splits := 0)

theorem invariants_suffice (a b c d p q r s t : Int)
    (H : invariants a b c d p q r s) : spoly a b c d t = rpoly p q r s t := by
  rcases H with ⟨h1,h2,h3,h4⟩
  have hs : (a+c-b-d)^2=(p+q+r+s)^2 := congrArg (fun z : Int => z^2) h1
  have h2' : a+b+c+d-2-2*(a+c)*(b+d) = p*q+p*r+p*s+q*r+q*s+r*s := by
    grind (splits := 0)
  have hc : 1-(a+b+c+d)+2*(a+c)*(b+d)+4*b*c*(2*a*d-a-d)=p*q*r*s := by
    grind (splits := 0)
  have hl : a+c-b-d+4*b*c*(a-d) = -(p*q*r+p*q*s+p*r*s+q*r*s) := by
    grind (splits := 0)
  rw [spoly_expand,rpoly_expand,h2',hl,hc,h1]

-- Endpoint evaluation, exact inverse constraint and quartic in the first block.
theorem endpoints (a b c d : Int) :
    spoly a b c d 1=8*b*c*d*(a-1) ∧
    spoly a b c d (-1)=8*a*b*c*(d-1) := by
  simp [spoly]; grind

theorem inverse_constraint (a b c d A B P Q : Int)
    (ha : A=a+c) (hb : B=b+d)
    (hp : P=b*c*d*(a-1)) (hq : Q=a*b*c*(d-1)) :
    let L := (P-Q)*a+Q
    L*d=P*a ∧
    P*(L*L-(B*L-P*a)*(A-a)*a*(a-1))=0 := by
  dsimp
  constructor <;> grind (splits := 0)

-- All-size Pell-family factorization, with no numerical search.
theorem pell_family (m b c r t : Int)
    (hbc : b*c=m*(m-1)) (hr : r*r=2*m*(m-1)+1) :
    spoly (m+c) b c (m+b) t=(t-r)*(t+r)*(t-(2*c+2*m-1))*(t+(2*b+2*m-1)) := by
  simp [spoly]
  grind (splits := 0)

theorem pell_step (x r : Int) (h : x*x-2*r*r = -1) :
    (3*x+4*r)*(3*x+4*r)-2*(2*x+3*r)*(2*x+3*r) = -1 := by
  grind (splits := 0)

theorem pell_conversion (x r m : Int) (hx : x=2*m-1)
    (h : x*x-2*r*r = -1) : r*r=2*m*(m-1)+1 := by
  grind (splits := 0)

-- Distinct integer roots, with exact Gershgorin interval [-n+1,n-1].
def roots (g : Blocks) : List Int :=
  ((List.range (2*g.order-1)).map fun (i : Nat) => (i:Int)-((g.order-1:Nat):Int)).filter
    fun x => qpoly g x == 0

theorem mem_roots (g : Blocks) (x : Int) (hn : 1≤g.order)
    (hl : -(g.order: Int)+1≤x) (hu : x≤(g.order:Int)-1)
    (hz : qpoly g x=0) : x ∈ roots g := by
  unfold roots
  apply List.mem_filter.mpr
  constructor
  · apply List.mem_map.mpr
    let i := (x+(g.order:Int)-1).toNat
    have he : (i:Int) = x+(g.order:Int)-1 := Int.toNat_of_nonneg (by omega)
    refine ⟨i,List.mem_range.mpr ?_,?_⟩
    · omega
    · omega
  · simp [hz]

def four (g : Blocks) : Bool := decide (4≤(roots g).length)

theorem four_of_four_distinct (g : Blocks) (rs : List Int) (hn : 1≤g.order)
    (h4 : rs.length=4) (hd : rs.Nodup)
    (hr : ∀ x ∈ rs, -(g.order:Int)+1≤x ∧ x≤(g.order:Int)-1 ∧ qpoly g x=0) : four g = true := by
  have sub : rs ⊆ roots g := by
    intro x hx
    exact mem_roots g x hn (hr x hx).1 (hr x hx).2.1 (hr x hx).2.2
  have hlen := hd.length_le_of_subset sub
  unfold four
  exact decide_eq_true (by omega)

-- Exhaustive positive word enumerator by order, with no wasted d loop.
def words (n : Nat) : List Blocks :=
  (List.range (n-3)).flatMap fun a0 =>
  let a := a0+1
  (List.range (n-a-2)).flatMap fun b0 =>
  let b := b0+1
  (List.range (n-a-b-1)).map fun c0 =>
  let c := c0+1
  ⟨a,b,c,n-a-b-c⟩

theorem words_complete (g : Blocks) (ha : 1≤g.a) (hb : 1≤g.b) (hc : 1≤g.c) (hd : 1≤g.d) : g ∈ words g.order := by
  rcases g with ⟨a,b,c,d⟩
  simp [Blocks.order] at *
  unfold words
  apply List.mem_flatMap.mpr
  refine ⟨a-1,List.mem_range.mpr (by omega),?_⟩
  have ha' : a-1+1=a := by omega
  rw [ha']
  apply List.mem_flatMap.mpr
  refine ⟨b-1,List.mem_range.mpr (by omega),?_⟩
  have hb' : b-1+1=b := by omega
  rw [hb']
  apply List.mem_map.mpr
  refine ⟨c-1,List.mem_range.mpr (by omega),?_⟩
  have hc' : c-1+1=c := by omega
  simp [hc']
  omega

def minwords : List Blocks := [⟨1,1,3,2⟩,⟨1,2,1,3⟩,⟨2,3,1,1⟩,⟨3,1,2,1⟩]
def genuine : List Blocks := [⟨7,4,3,8⟩,⟨8,3,4,7⟩]

def bound (g : Blocks) : Prop :=
  7≤g.order ∧ (g.order=7 → g∈minwords) ∧
  (2≤g.a ∧ 2≤g.d → 22≤g.order) ∧
  (2≤g.a ∧ 2≤g.d ∧ g.order=22 → g∈genuine)
instance (g : Blocks) : Decidable (bound g) := by unfold bound; infer_instance

def ok (g : Blocks) : Bool := decide (bound g) || !four g

def subwords (n a0 : Nat) : List Blocks :=
  let a := a0+1
  (List.range (n-a-2)).flatMap fun b0 =>
  let b := b0+1
  (List.range (n-a-b-1)).map fun c0 =>
  let c := c0+1
  ⟨a,b,c,n-a-b-c⟩

set_option maxRecDepth 100000 in
theorem check4_0 : (subwords 4 0).all ok = true := by decide +kernel
theorem check4 (a : Nat) (ha : a<1) : (subwords 4 a).all ok = true := by
  by_cases h0 : a=0
  · subst a; exact check4_0
  omega

set_option maxRecDepth 100000 in
theorem check5_0 : (subwords 5 0).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check5_1 : (subwords 5 1).all ok = true := by decide +kernel
theorem check5 (a : Nat) (ha : a<2) : (subwords 5 a).all ok = true := by
  by_cases h0 : a=0
  · subst a; exact check5_0
  by_cases h1 : a=1
  · subst a; exact check5_1
  omega

set_option maxRecDepth 100000 in
theorem check6_0 : (subwords 6 0).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check6_1 : (subwords 6 1).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check6_2 : (subwords 6 2).all ok = true := by decide +kernel
theorem check6 (a : Nat) (ha : a<3) : (subwords 6 a).all ok = true := by
  by_cases h0 : a=0
  · subst a; exact check6_0
  by_cases h1 : a=1
  · subst a; exact check6_1
  by_cases h2 : a=2
  · subst a; exact check6_2
  omega

set_option maxRecDepth 100000 in
theorem check7_0 : (subwords 7 0).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check7_1 : (subwords 7 1).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check7_2 : (subwords 7 2).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check7_3 : (subwords 7 3).all ok = true := by decide +kernel
theorem check7 (a : Nat) (ha : a<4) : (subwords 7 a).all ok = true := by
  by_cases h0 : a=0
  · subst a; exact check7_0
  by_cases h1 : a=1
  · subst a; exact check7_1
  by_cases h2 : a=2
  · subst a; exact check7_2
  by_cases h3 : a=3
  · subst a; exact check7_3
  omega

set_option maxRecDepth 100000 in
theorem check8_0 : (subwords 8 0).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check8_1 : (subwords 8 1).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check8_2 : (subwords 8 2).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check8_3 : (subwords 8 3).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check8_4 : (subwords 8 4).all ok = true := by decide +kernel
theorem check8 (a : Nat) (ha : a<5) : (subwords 8 a).all ok = true := by
  by_cases h0 : a=0
  · subst a; exact check8_0
  by_cases h1 : a=1
  · subst a; exact check8_1
  by_cases h2 : a=2
  · subst a; exact check8_2
  by_cases h3 : a=3
  · subst a; exact check8_3
  by_cases h4 : a=4
  · subst a; exact check8_4
  omega

set_option maxRecDepth 100000 in
theorem check9_0 : (subwords 9 0).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check9_1 : (subwords 9 1).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check9_2 : (subwords 9 2).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check9_3 : (subwords 9 3).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check9_4 : (subwords 9 4).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check9_5 : (subwords 9 5).all ok = true := by decide +kernel
theorem check9 (a : Nat) (ha : a<6) : (subwords 9 a).all ok = true := by
  by_cases h0 : a=0
  · subst a; exact check9_0
  by_cases h1 : a=1
  · subst a; exact check9_1
  by_cases h2 : a=2
  · subst a; exact check9_2
  by_cases h3 : a=3
  · subst a; exact check9_3
  by_cases h4 : a=4
  · subst a; exact check9_4
  by_cases h5 : a=5
  · subst a; exact check9_5
  omega

set_option maxRecDepth 100000 in
theorem check10_0 : (subwords 10 0).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check10_1 : (subwords 10 1).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check10_2 : (subwords 10 2).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check10_3 : (subwords 10 3).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check10_4 : (subwords 10 4).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check10_5 : (subwords 10 5).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check10_6 : (subwords 10 6).all ok = true := by decide +kernel
theorem check10 (a : Nat) (ha : a<7) : (subwords 10 a).all ok = true := by
  by_cases h0 : a=0
  · subst a; exact check10_0
  by_cases h1 : a=1
  · subst a; exact check10_1
  by_cases h2 : a=2
  · subst a; exact check10_2
  by_cases h3 : a=3
  · subst a; exact check10_3
  by_cases h4 : a=4
  · subst a; exact check10_4
  by_cases h5 : a=5
  · subst a; exact check10_5
  by_cases h6 : a=6
  · subst a; exact check10_6
  omega

set_option maxRecDepth 100000 in
theorem check11_0 : (subwords 11 0).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check11_1 : (subwords 11 1).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check11_2 : (subwords 11 2).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check11_3 : (subwords 11 3).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check11_4 : (subwords 11 4).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check11_5 : (subwords 11 5).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check11_6 : (subwords 11 6).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check11_7 : (subwords 11 7).all ok = true := by decide +kernel
theorem check11 (a : Nat) (ha : a<8) : (subwords 11 a).all ok = true := by
  by_cases h0 : a=0
  · subst a; exact check11_0
  by_cases h1 : a=1
  · subst a; exact check11_1
  by_cases h2 : a=2
  · subst a; exact check11_2
  by_cases h3 : a=3
  · subst a; exact check11_3
  by_cases h4 : a=4
  · subst a; exact check11_4
  by_cases h5 : a=5
  · subst a; exact check11_5
  by_cases h6 : a=6
  · subst a; exact check11_6
  by_cases h7 : a=7
  · subst a; exact check11_7
  omega

set_option maxRecDepth 100000 in
theorem check12_0 : (subwords 12 0).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check12_1 : (subwords 12 1).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check12_2 : (subwords 12 2).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check12_3 : (subwords 12 3).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check12_4 : (subwords 12 4).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check12_5 : (subwords 12 5).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check12_6 : (subwords 12 6).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check12_7 : (subwords 12 7).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check12_8 : (subwords 12 8).all ok = true := by decide +kernel
theorem check12 (a : Nat) (ha : a<9) : (subwords 12 a).all ok = true := by
  by_cases h0 : a=0
  · subst a; exact check12_0
  by_cases h1 : a=1
  · subst a; exact check12_1
  by_cases h2 : a=2
  · subst a; exact check12_2
  by_cases h3 : a=3
  · subst a; exact check12_3
  by_cases h4 : a=4
  · subst a; exact check12_4
  by_cases h5 : a=5
  · subst a; exact check12_5
  by_cases h6 : a=6
  · subst a; exact check12_6
  by_cases h7 : a=7
  · subst a; exact check12_7
  by_cases h8 : a=8
  · subst a; exact check12_8
  omega

set_option maxRecDepth 100000 in
theorem check13_0 : (subwords 13 0).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check13_1 : (subwords 13 1).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check13_2 : (subwords 13 2).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check13_3 : (subwords 13 3).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check13_4 : (subwords 13 4).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check13_5 : (subwords 13 5).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check13_6 : (subwords 13 6).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check13_7 : (subwords 13 7).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check13_8 : (subwords 13 8).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check13_9 : (subwords 13 9).all ok = true := by decide +kernel
theorem check13 (a : Nat) (ha : a<10) : (subwords 13 a).all ok = true := by
  by_cases h0 : a=0
  · subst a; exact check13_0
  by_cases h1 : a=1
  · subst a; exact check13_1
  by_cases h2 : a=2
  · subst a; exact check13_2
  by_cases h3 : a=3
  · subst a; exact check13_3
  by_cases h4 : a=4
  · subst a; exact check13_4
  by_cases h5 : a=5
  · subst a; exact check13_5
  by_cases h6 : a=6
  · subst a; exact check13_6
  by_cases h7 : a=7
  · subst a; exact check13_7
  by_cases h8 : a=8
  · subst a; exact check13_8
  by_cases h9 : a=9
  · subst a; exact check13_9
  omega

set_option maxRecDepth 100000 in
theorem check14_0 : (subwords 14 0).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check14_1 : (subwords 14 1).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check14_2 : (subwords 14 2).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check14_3 : (subwords 14 3).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check14_4 : (subwords 14 4).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check14_5 : (subwords 14 5).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check14_6 : (subwords 14 6).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check14_7 : (subwords 14 7).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check14_8 : (subwords 14 8).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check14_9 : (subwords 14 9).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check14_10 : (subwords 14 10).all ok = true := by decide +kernel
theorem check14 (a : Nat) (ha : a<11) : (subwords 14 a).all ok = true := by
  by_cases h0 : a=0
  · subst a; exact check14_0
  by_cases h1 : a=1
  · subst a; exact check14_1
  by_cases h2 : a=2
  · subst a; exact check14_2
  by_cases h3 : a=3
  · subst a; exact check14_3
  by_cases h4 : a=4
  · subst a; exact check14_4
  by_cases h5 : a=5
  · subst a; exact check14_5
  by_cases h6 : a=6
  · subst a; exact check14_6
  by_cases h7 : a=7
  · subst a; exact check14_7
  by_cases h8 : a=8
  · subst a; exact check14_8
  by_cases h9 : a=9
  · subst a; exact check14_9
  by_cases h10 : a=10
  · subst a; exact check14_10
  omega

set_option maxRecDepth 100000 in
theorem check15_0 : (subwords 15 0).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check15_1 : (subwords 15 1).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check15_2 : (subwords 15 2).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check15_3 : (subwords 15 3).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check15_4 : (subwords 15 4).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check15_5 : (subwords 15 5).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check15_6 : (subwords 15 6).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check15_7 : (subwords 15 7).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check15_8 : (subwords 15 8).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check15_9 : (subwords 15 9).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check15_10 : (subwords 15 10).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check15_11 : (subwords 15 11).all ok = true := by decide +kernel
theorem check15 (a : Nat) (ha : a<12) : (subwords 15 a).all ok = true := by
  by_cases h0 : a=0
  · subst a; exact check15_0
  by_cases h1 : a=1
  · subst a; exact check15_1
  by_cases h2 : a=2
  · subst a; exact check15_2
  by_cases h3 : a=3
  · subst a; exact check15_3
  by_cases h4 : a=4
  · subst a; exact check15_4
  by_cases h5 : a=5
  · subst a; exact check15_5
  by_cases h6 : a=6
  · subst a; exact check15_6
  by_cases h7 : a=7
  · subst a; exact check15_7
  by_cases h8 : a=8
  · subst a; exact check15_8
  by_cases h9 : a=9
  · subst a; exact check15_9
  by_cases h10 : a=10
  · subst a; exact check15_10
  by_cases h11 : a=11
  · subst a; exact check15_11
  omega

set_option maxRecDepth 100000 in
theorem check16_0 : (subwords 16 0).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check16_1 : (subwords 16 1).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check16_2 : (subwords 16 2).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check16_3 : (subwords 16 3).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check16_4 : (subwords 16 4).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check16_5 : (subwords 16 5).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check16_6 : (subwords 16 6).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check16_7 : (subwords 16 7).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check16_8 : (subwords 16 8).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check16_9 : (subwords 16 9).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check16_10 : (subwords 16 10).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check16_11 : (subwords 16 11).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check16_12 : (subwords 16 12).all ok = true := by decide +kernel
theorem check16 (a : Nat) (ha : a<13) : (subwords 16 a).all ok = true := by
  by_cases h0 : a=0
  · subst a; exact check16_0
  by_cases h1 : a=1
  · subst a; exact check16_1
  by_cases h2 : a=2
  · subst a; exact check16_2
  by_cases h3 : a=3
  · subst a; exact check16_3
  by_cases h4 : a=4
  · subst a; exact check16_4
  by_cases h5 : a=5
  · subst a; exact check16_5
  by_cases h6 : a=6
  · subst a; exact check16_6
  by_cases h7 : a=7
  · subst a; exact check16_7
  by_cases h8 : a=8
  · subst a; exact check16_8
  by_cases h9 : a=9
  · subst a; exact check16_9
  by_cases h10 : a=10
  · subst a; exact check16_10
  by_cases h11 : a=11
  · subst a; exact check16_11
  by_cases h12 : a=12
  · subst a; exact check16_12
  omega

set_option maxRecDepth 100000 in
theorem check17_0 : (subwords 17 0).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check17_1 : (subwords 17 1).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check17_2 : (subwords 17 2).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check17_3 : (subwords 17 3).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check17_4 : (subwords 17 4).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check17_5 : (subwords 17 5).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check17_6 : (subwords 17 6).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check17_7 : (subwords 17 7).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check17_8 : (subwords 17 8).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check17_9 : (subwords 17 9).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check17_10 : (subwords 17 10).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check17_11 : (subwords 17 11).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check17_12 : (subwords 17 12).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check17_13 : (subwords 17 13).all ok = true := by decide +kernel
theorem check17 (a : Nat) (ha : a<14) : (subwords 17 a).all ok = true := by
  by_cases h0 : a=0
  · subst a; exact check17_0
  by_cases h1 : a=1
  · subst a; exact check17_1
  by_cases h2 : a=2
  · subst a; exact check17_2
  by_cases h3 : a=3
  · subst a; exact check17_3
  by_cases h4 : a=4
  · subst a; exact check17_4
  by_cases h5 : a=5
  · subst a; exact check17_5
  by_cases h6 : a=6
  · subst a; exact check17_6
  by_cases h7 : a=7
  · subst a; exact check17_7
  by_cases h8 : a=8
  · subst a; exact check17_8
  by_cases h9 : a=9
  · subst a; exact check17_9
  by_cases h10 : a=10
  · subst a; exact check17_10
  by_cases h11 : a=11
  · subst a; exact check17_11
  by_cases h12 : a=12
  · subst a; exact check17_12
  by_cases h13 : a=13
  · subst a; exact check17_13
  omega

set_option maxRecDepth 100000 in
theorem check18_0 : (subwords 18 0).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check18_1 : (subwords 18 1).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check18_2 : (subwords 18 2).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check18_3 : (subwords 18 3).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check18_4 : (subwords 18 4).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check18_5 : (subwords 18 5).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check18_6 : (subwords 18 6).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check18_7 : (subwords 18 7).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check18_8 : (subwords 18 8).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check18_9 : (subwords 18 9).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check18_10 : (subwords 18 10).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check18_11 : (subwords 18 11).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check18_12 : (subwords 18 12).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check18_13 : (subwords 18 13).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check18_14 : (subwords 18 14).all ok = true := by decide +kernel
theorem check18 (a : Nat) (ha : a<15) : (subwords 18 a).all ok = true := by
  by_cases h0 : a=0
  · subst a; exact check18_0
  by_cases h1 : a=1
  · subst a; exact check18_1
  by_cases h2 : a=2
  · subst a; exact check18_2
  by_cases h3 : a=3
  · subst a; exact check18_3
  by_cases h4 : a=4
  · subst a; exact check18_4
  by_cases h5 : a=5
  · subst a; exact check18_5
  by_cases h6 : a=6
  · subst a; exact check18_6
  by_cases h7 : a=7
  · subst a; exact check18_7
  by_cases h8 : a=8
  · subst a; exact check18_8
  by_cases h9 : a=9
  · subst a; exact check18_9
  by_cases h10 : a=10
  · subst a; exact check18_10
  by_cases h11 : a=11
  · subst a; exact check18_11
  by_cases h12 : a=12
  · subst a; exact check18_12
  by_cases h13 : a=13
  · subst a; exact check18_13
  by_cases h14 : a=14
  · subst a; exact check18_14
  omega

set_option maxRecDepth 100000 in
theorem check19_0 : (subwords 19 0).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check19_1 : (subwords 19 1).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check19_2 : (subwords 19 2).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check19_3 : (subwords 19 3).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check19_4 : (subwords 19 4).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check19_5 : (subwords 19 5).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check19_6 : (subwords 19 6).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check19_7 : (subwords 19 7).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check19_8 : (subwords 19 8).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check19_9 : (subwords 19 9).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check19_10 : (subwords 19 10).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check19_11 : (subwords 19 11).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check19_12 : (subwords 19 12).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check19_13 : (subwords 19 13).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check19_14 : (subwords 19 14).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check19_15 : (subwords 19 15).all ok = true := by decide +kernel
theorem check19 (a : Nat) (ha : a<16) : (subwords 19 a).all ok = true := by
  by_cases h0 : a=0
  · subst a; exact check19_0
  by_cases h1 : a=1
  · subst a; exact check19_1
  by_cases h2 : a=2
  · subst a; exact check19_2
  by_cases h3 : a=3
  · subst a; exact check19_3
  by_cases h4 : a=4
  · subst a; exact check19_4
  by_cases h5 : a=5
  · subst a; exact check19_5
  by_cases h6 : a=6
  · subst a; exact check19_6
  by_cases h7 : a=7
  · subst a; exact check19_7
  by_cases h8 : a=8
  · subst a; exact check19_8
  by_cases h9 : a=9
  · subst a; exact check19_9
  by_cases h10 : a=10
  · subst a; exact check19_10
  by_cases h11 : a=11
  · subst a; exact check19_11
  by_cases h12 : a=12
  · subst a; exact check19_12
  by_cases h13 : a=13
  · subst a; exact check19_13
  by_cases h14 : a=14
  · subst a; exact check19_14
  by_cases h15 : a=15
  · subst a; exact check19_15
  omega

set_option maxRecDepth 100000 in
theorem check20_0 : (subwords 20 0).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check20_1 : (subwords 20 1).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check20_2 : (subwords 20 2).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check20_3 : (subwords 20 3).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check20_4 : (subwords 20 4).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check20_5 : (subwords 20 5).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check20_6 : (subwords 20 6).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check20_7 : (subwords 20 7).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check20_8 : (subwords 20 8).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check20_9 : (subwords 20 9).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check20_10 : (subwords 20 10).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check20_11 : (subwords 20 11).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check20_12 : (subwords 20 12).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check20_13 : (subwords 20 13).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check20_14 : (subwords 20 14).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check20_15 : (subwords 20 15).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check20_16 : (subwords 20 16).all ok = true := by decide +kernel
theorem check20 (a : Nat) (ha : a<17) : (subwords 20 a).all ok = true := by
  by_cases h0 : a=0
  · subst a; exact check20_0
  by_cases h1 : a=1
  · subst a; exact check20_1
  by_cases h2 : a=2
  · subst a; exact check20_2
  by_cases h3 : a=3
  · subst a; exact check20_3
  by_cases h4 : a=4
  · subst a; exact check20_4
  by_cases h5 : a=5
  · subst a; exact check20_5
  by_cases h6 : a=6
  · subst a; exact check20_6
  by_cases h7 : a=7
  · subst a; exact check20_7
  by_cases h8 : a=8
  · subst a; exact check20_8
  by_cases h9 : a=9
  · subst a; exact check20_9
  by_cases h10 : a=10
  · subst a; exact check20_10
  by_cases h11 : a=11
  · subst a; exact check20_11
  by_cases h12 : a=12
  · subst a; exact check20_12
  by_cases h13 : a=13
  · subst a; exact check20_13
  by_cases h14 : a=14
  · subst a; exact check20_14
  by_cases h15 : a=15
  · subst a; exact check20_15
  by_cases h16 : a=16
  · subst a; exact check20_16
  omega

set_option maxRecDepth 100000 in
theorem check21_0 : (subwords 21 0).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check21_1 : (subwords 21 1).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check21_2 : (subwords 21 2).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check21_3 : (subwords 21 3).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check21_4 : (subwords 21 4).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check21_5 : (subwords 21 5).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check21_6 : (subwords 21 6).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check21_7 : (subwords 21 7).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check21_8 : (subwords 21 8).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check21_9 : (subwords 21 9).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check21_10 : (subwords 21 10).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check21_11 : (subwords 21 11).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check21_12 : (subwords 21 12).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check21_13 : (subwords 21 13).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check21_14 : (subwords 21 14).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check21_15 : (subwords 21 15).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check21_16 : (subwords 21 16).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check21_17 : (subwords 21 17).all ok = true := by decide +kernel
theorem check21 (a : Nat) (ha : a<18) : (subwords 21 a).all ok = true := by
  by_cases h0 : a=0
  · subst a; exact check21_0
  by_cases h1 : a=1
  · subst a; exact check21_1
  by_cases h2 : a=2
  · subst a; exact check21_2
  by_cases h3 : a=3
  · subst a; exact check21_3
  by_cases h4 : a=4
  · subst a; exact check21_4
  by_cases h5 : a=5
  · subst a; exact check21_5
  by_cases h6 : a=6
  · subst a; exact check21_6
  by_cases h7 : a=7
  · subst a; exact check21_7
  by_cases h8 : a=8
  · subst a; exact check21_8
  by_cases h9 : a=9
  · subst a; exact check21_9
  by_cases h10 : a=10
  · subst a; exact check21_10
  by_cases h11 : a=11
  · subst a; exact check21_11
  by_cases h12 : a=12
  · subst a; exact check21_12
  by_cases h13 : a=13
  · subst a; exact check21_13
  by_cases h14 : a=14
  · subst a; exact check21_14
  by_cases h15 : a=15
  · subst a; exact check21_15
  by_cases h16 : a=16
  · subst a; exact check21_16
  by_cases h17 : a=17
  · subst a; exact check21_17
  omega

set_option maxRecDepth 100000 in
theorem check22_0 : (subwords 22 0).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check22_1 : (subwords 22 1).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check22_2 : (subwords 22 2).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check22_3 : (subwords 22 3).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check22_4 : (subwords 22 4).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check22_5 : (subwords 22 5).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check22_6 : (subwords 22 6).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check22_7 : (subwords 22 7).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check22_8 : (subwords 22 8).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check22_9 : (subwords 22 9).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check22_10 : (subwords 22 10).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check22_11 : (subwords 22 11).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check22_12 : (subwords 22 12).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check22_13 : (subwords 22 13).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check22_14 : (subwords 22 14).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check22_15 : (subwords 22 15).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check22_16 : (subwords 22 16).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check22_17 : (subwords 22 17).all ok = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem check22_18 : (subwords 22 18).all ok = true := by decide +kernel
theorem check22 (a : Nat) (ha : a<19) : (subwords 22 a).all ok = true := by
  by_cases h0 : a=0
  · subst a; exact check22_0
  by_cases h1 : a=1
  · subst a; exact check22_1
  by_cases h2 : a=2
  · subst a; exact check22_2
  by_cases h3 : a=3
  · subst a; exact check22_3
  by_cases h4 : a=4
  · subst a; exact check22_4
  by_cases h5 : a=5
  · subst a; exact check22_5
  by_cases h6 : a=6
  · subst a; exact check22_6
  by_cases h7 : a=7
  · subst a; exact check22_7
  by_cases h8 : a=8
  · subst a; exact check22_8
  by_cases h9 : a=9
  · subst a; exact check22_9
  by_cases h10 : a=10
  · subst a; exact check22_10
  by_cases h11 : a=11
  · subst a; exact check22_11
  by_cases h12 : a=12
  · subst a; exact check22_12
  by_cases h13 : a=13
  · subst a; exact check22_13
  by_cases h14 : a=14
  · subst a; exact check22_14
  by_cases h15 : a=15
  · subst a; exact check22_15
  by_cases h16 : a=16
  · subst a; exact check22_16
  by_cases h17 : a=17
  · subst a; exact check22_17
  by_cases h18 : a=18
  · subst a; exact check22_18
  omega

theorem all_checks (n : Nat) (hn : n≤22) : (words n).all ok = true := by
  apply List.all_eq_true.mpr
  intro g hg
  unfold words at hg
  rcases List.mem_flatMap.mp hg with ⟨a,ha,hg⟩
  have ha' := List.mem_range.mp ha
  have hs : g ∈ subwords n a := hg
  have H : (subwords n a).all ok = true := by
    by_cases h4 : n=4
    · subst n; exact check4 a (by omega)
    by_cases h5 : n=5
    · subst n; exact check5 a (by omega)
    by_cases h6 : n=6
    · subst n; exact check6 a (by omega)
    by_cases h7 : n=7
    · subst n; exact check7 a (by omega)
    by_cases h8 : n=8
    · subst n; exact check8 a (by omega)
    by_cases h9 : n=9
    · subst n; exact check9 a (by omega)
    by_cases h10 : n=10
    · subst n; exact check10 a (by omega)
    by_cases h11 : n=11
    · subst n; exact check11 a (by omega)
    by_cases h12 : n=12
    · subst n; exact check12 a (by omega)
    by_cases h13 : n=13
    · subst n; exact check13 a (by omega)
    by_cases h14 : n=14
    · subst n; exact check14 a (by omega)
    by_cases h15 : n=15
    · subst n; exact check15 a (by omega)
    by_cases h16 : n=16
    · subst n; exact check16 a (by omega)
    by_cases h17 : n=17
    · subst n; exact check17 a (by omega)
    by_cases h18 : n=18
    · subst n; exact check18 a (by omega)
    by_cases h19 : n=19
    · subst n; exact check19 a (by omega)
    by_cases h20 : n=20
    · subst n; exact check20 a (by omega)
    by_cases h21 : n=21
    · subst n; exact check21 a (by omega)
    by_cases h22 : n=22
    · subst n; exact check22 a (by omega)
    omega
  exact List.all_eq_true.mp H g hs

-- Minimum theorem conditional only on the explicit four distinct bounded roots.
theorem min_and_fibers (g : Blocks) (rs : List Int)
    (ha : 1≤g.a) (hb : 1≤g.b) (hc : 1≤g.c) (hd : 1≤g.d)
    (h4 : rs.length=4) (hnodup : rs.Nodup)
    (hr : ∀ x ∈ rs, -(g.order:Int)+1≤x ∧ x≤(g.order:Int)-1 ∧ qpoly g x=0) : bound g := by
  by_cases h : g.order≤22
  · have hh := all_checks g.order h
    have hh2 := List.all_eq_true.mp hh g (words_complete g ha hb hc hd)
    have hn : 1≤g.order := by unfold Blocks.order; omega
    have hfour := four_of_four_distinct g rs hn h4 hnodup hr
    simp [ok,hfour] at hh2
    exact hh2
  · unfold bound
    omega

-- Exact witnesses: the coefficient identities plus the explicitly given roots.
theorem witnesses7 :
    invariants 1 1 3 2 (-3) (-2) 1 5 ∧
    invariants 1 2 1 3 (-5) (-2) 1 3 ∧
    invariants 2 3 1 1 (-5) (-1) 2 3 ∧
    invariants 3 1 2 1 (-3) (-1) 2 5 := by decide

theorem witnesses22 :
    invariants 7 4 3 8 (-15) (-5) 5 13 ∧
    invariants 8 3 4 7 (-13) (-5) 5 15 := by decide

#print axioms invariants_suffice
#print axioms endpoints
#print axioms inverse_constraint
#print axioms pell_family
#print axioms pell_step
#print axioms pell_conversion
#print axioms mem_roots
#print axioms four_of_four_distinct
#print axioms words_complete
#print axioms all_checks
#print axioms min_and_fibers
#print axioms witnesses7
#print axioms witnesses22
end Seidel60
