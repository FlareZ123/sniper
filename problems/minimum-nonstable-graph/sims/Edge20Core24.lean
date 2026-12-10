import Std

set_option warningAsError true

namespace Edge20Core24

-- A finite family of configurations, represented by the cardinalities of its
-- members (with multiplicity). Product represents independent choices in
-- disjoint vertex sets; append represents a disjoint union of choices.
abbrev Fam := List Nat

def ev (x : Nat) (f : Fam) : Nat := (f.map (fun k => x^k)).sum

def prod (f g : Fam) : Fam := f.flatMap (fun i => g.map (fun j => i+j))
def inc (f : Fam) : Fam := f.map (·+1)

theorem ev_append (x : Nat) (f g : Fam) : ev x (f++g)=ev x f+ev x g := by
  simp [ev, List.sum_append]

theorem ev_translate (x i : Nat) (g : Fam) :
    ev x (g.map (fun j => i+j)) = x^i * ev x g := by
  induction g with
  | nil => simp [ev]
  | cons j js ih =>
    change x^(i+j) + ev x (js.map (fun j => i+j)) = x^i*(x^j+ev x js)
    rw [ih, Nat.pow_add, Nat.mul_add]

theorem ev_prod (x : Nat) (f g : Fam) : ev x (prod f g) = ev x f * ev x g := by
  induction f with
  | nil => simp [prod, ev]
  | cons i is ih =>
    simp only [prod, List.flatMap_cons, ev_append, ev_translate]
    change x^i*ev x g + ev x (prod is g) = (x^i+ev x is)*ev x g
    rw [ih, Nat.add_mul]

theorem ev_inc (x : Nat) (f : Fam) : ev x (inc f)=x*ev x f := by
  induction f with
  | nil => simp [inc, ev]
  | cons i is ih =>
    change x^(i+1)+ev x (inc is)=x*(x^i+ev x is)
    rw [ih, Nat.mul_add, Nat.pow_succ, Nat.mul_comm (x^i) x]

-- Root occupancy conditions on an already enumerated disjoint component.
structure RootFam where
  out : Fam
  inside : Fam

def rootOut (cs : List RootFam) : Fam :=
  cs.foldr (fun c acc => prod (c.out++c.inside) acc) [0]
def rootIn (cs : List RootFam) : Fam :=
  inc (cs.foldr (fun c acc => prod c.out acc) [0])

theorem root_out_product (x : Nat) (cs : List RootFam) :
    ev x (rootOut cs) = (cs.map (fun c => ev x c.out + ev x c.inside)).prod := by
  induction cs with
  | nil => simp [rootOut, ev]
  | cons c cs ih =>
    change ev x (prod (c.out++c.inside) (rootOut cs)) = _
    rw [ev_prod, ev_append, ih]
    rfl

theorem root_in_product (x : Nat) (cs : List RootFam) :
    ev x (rootIn cs) = x * (cs.map (fun c => ev x c.out)).prod := by
  unfold rootIn
  rw [ev_inc]
  congr 1
  induction cs with
  | nil => simp [ev]
  | cons c cs ih =>
    simp only [List.foldr_cons, List.map_cons, List.prod_cons, ev_prod, ih]

-- An explicitly enumerated path assignment carries both its occupation flags
-- and a total cardinality, so the endpoint compatibility filter is literal.
abbrev BitsFam := List (List Bool × Nat)

def allChoices : List RootFam → BitsFam
  | [] => [([],0)]
  | c::cs =>
      (c.out.flatMap (fun i => (allChoices cs).map (fun q => (false::q.1,i+q.2)))) ++
      (c.inside.flatMap (fun i => (allChoices cs).map (fun q => (true::q.1,i+q.2))))

def ok (a b : Bool) : Bool := !(a && b)

def compatible (left right : Bool) : List Bool → Bool
  | [] => ok left right
  | z::zs => ok left z && compatible z right zs

def pathLiteral (left right : Bool) (cs : List RootFam) : Fam :=
  ((allChoices cs).filter (fun q => compatible left right q.1)).map Prod.snd

def pathDP (left right : Bool) : List RootFam → Fam
  | [] => if ok left right then [0] else []
  | c::cs =>
      (if ok left false then prod c.out (pathDP false right cs) else []) ++
      (if ok left true then prod c.inside (pathDP true right cs) else [])

-- The map/filter identity for inserting a fixed flag and adding a cardinality.
theorem literal_insert (left right z : Bool) (i : Nat) (fs : BitsFam) :
    (((fs.map (fun q => (z::q.1,i+q.2))).filter
        (fun q => compatible left right q.1)).map Prod.snd) =
    if ok left z then
      (((fs.filter (fun q => compatible z right q.1)).map Prod.snd).map (fun j => i+j))
    else [] := by
  induction fs with
  | nil => cases ok left z <;> rfl
  | cons a fs ih =>
    rcases a with ⟨bits,k⟩
    cases h : ok left z <;> cases hb : compatible z right bits <;>
      simp [compatible,h,hb,ih]

-- Mapping/filtering a flatMap amounts to doing the same operation on each fiber.
theorem filter_map_flat (fs : List Nat) (gs : Nat → BitsFam) (p : (List Bool × Nat) → Bool) :
    (((fs.flatMap gs).filter p).map Prod.snd) =
      fs.flatMap (fun i => ((gs i).filter p).map Prod.snd) := by
  induction fs with
  | nil => rfl
  | cons i is ih => simp [List.filter_append, List.map_append, ih]

theorem flatMap_empty (f : Fam) : f.flatMap (fun _ => ([] : Fam)) = [] := by
  induction f with
  | nil => rfl
  | cons i is ih => simp [ih]

theorem path_exact (left right : Bool) (cs : List RootFam) :
    pathLiteral left right cs = pathDP left right cs := by
  induction cs generalizing left right with
  | nil => cases left <;> cases right <;> rfl
  | cons c cs ih =>
    unfold pathLiteral allChoices pathDP
    rw [List.filter_append, List.map_append, filter_map_flat, filter_map_flat]
    simp only [literal_insert]
    have h0 := ih false right
    have h1 := ih true right
    unfold pathLiteral at h0 h1
    rw [h0,h1]
    cases left <;> simp [ok,prod,flatMap_empty]

-- A closed path (cycle) is a disjoint split according to its first site.
-- The left and right endpoint conditions are the same bit, since the path
-- joins back to that first site. This identity is exact including both
-- endpoint restrictions, not a heuristic cycle approximation.
def cycleLiteral (c : RootFam) (cs : List RootFam) : Fam :=
  prod c.out (pathLiteral false false cs) ++
  prod c.inside (pathLiteral true true cs)

theorem cycle_exact (c : RootFam) (cs : List RootFam) :
    cycleLiteral c cs = prod c.out (pathDP false false cs) ++
      prod c.inside (pathDP true true cs) := by
  simp [cycleLiteral,path_exact]

-- Empty path gives one direct-edge factor; with an occupied endpoint pair
-- it is forbidden. This handles the direct-edge and loop restrictions in
-- the kernel decomposition.
theorem direct_edge (l r : Bool) : pathDP l r [] = if !(l&&r) then [0] else [] := rfl

theorem path_zero_endpoint (c : RootFam) (right : Bool) (cs : List RootFam) :
    ev 1 (pathDP false right (c::cs)) =
      ev 1 c.out * ev 1 (pathDP false right cs) +
      ev 1 c.inside * ev 1 (pathDP true right cs) := by
  simp [pathDP,ok,ev_append,ev_prod]

#print axioms ev_prod
#print axioms ev_inc
#print axioms root_out_product
#print axioms root_in_product
#print axioms path_exact
#print axioms cycle_exact
#print axioms direct_edge
#print axioms path_zero_endpoint

end Edge20Core24
