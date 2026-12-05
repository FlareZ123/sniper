import Std

namespace PathCycleReview

structure Block where
  start : Nat
  finish : Nat
  deriving DecidableEq, Repr

def valid (b : Block) : Prop := b.start≤b.finish ∧ b.finish≤b.start+1
def center (b : Block) := b.start+b.finish
def radius (b : Block) := b.finish-b.start
def delta (a b : Nat) : Nat := if a≤b then b-a else a-b

theorem delta_comm (a b : Nat) : delta a b=delta b a := by
  unfold delta
  split <;> split <;> omega

theorem delta_tri (a b c : Nat) : delta a c≤delta a b+delta b c := by
  unfold delta
  split <;> split <;> split <;> omega

def cost (a b : Block) : Nat := delta (center a) (center b)+radius a+radius b+2

-- Exactly twice the greatest source-time difference plus one. No
-- half-integer rounding is built into the formalization.
theorem literal_cost (a b : Block) (ha : valid a) (hb : valid b) (h : a.finish<b.start) :
    cost a b=2*(b.finish-a.start+1) := by
  unfold valid at ha hb
  unfold cost delta center radius
  split <;> omega

theorem cost_comm (a b : Block) : cost a b=cost b a := by
  unfold cost
  rw [delta_comm (center a) (center b)]
  omega

def last (a : Block) : List Block→Block
  | []=>a
  | b::bs=>last b bs

def variation (a : Block) : List Block→Nat
  | []=>0
  | b::bs=>delta (center a) (center b)+variation b bs

def walkCost (a : Block) : List Block→Nat
  | []=>0
  | b::bs=>cost a b+walkCost b bs

def radSum (a : Block) (xs : List Block) : Nat := radius a+(xs.map radius).sum

theorem cost_identity (a : Block) (xs : List Block) :
    walkCost a xs + radius a + radius (last a xs) =
      variation a xs + 2*radSum a xs + 2*xs.length := by
  induction xs generalizing a with
  | nil => simp [walkCost,last,variation,radSum]; omega
  | cons b bs ih =>
    have h := ih b
    simp [walkCost,cost,last,variation,radSum] at h ⊢
    omega

theorem last_append (a : Block) (xs ys : List Block) : last a (xs++ys)=last (last a xs) ys := by
  induction xs generalizing a with
  | nil => rfl
  | cons b bs ih => simp [last,ih]

theorem var_append (a : Block) (xs ys : List Block) :
    variation a (xs++ys)=variation a xs+variation (last a xs) ys := by
  induction xs generalizing a with
  | nil => simp [variation,last]
  | cons b bs ih => simp [variation,last,ih]; omega

theorem endpoint_variation (a : Block) (xs : List Block) :
    delta (center a) (center (last a xs))≤variation a xs := by
  induction xs generalizing a with
  | nil => simp [last,variation,delta]
  | cons b bs ih =>
    have h1 := ih b
    have h2 := delta_tri (center a) (center b) (center (last b bs))
    simp [last,variation]
    omega

theorem member_variation (a b : Block) (xs : List Block) (h : b∈a::xs) :
    delta (center a) (center b)≤variation a xs := by
  induction xs generalizing a with
  | nil => simp at h; subst b; simp [delta,variation]
  | cons x xs ih =>
    rcases List.mem_cons.mp h with rfl|h
    · simp [delta,variation]
    · have h1 := ih x h
      have h2 := delta_tri (center a) (center x) (center b)
      simp [variation]
      omega

theorem pair_variation (a b c : Block) (xs : List Block) (hb : b∈a::xs) (hc : c∈a::xs) :
    delta (center b) (center c)≤variation a xs := by
  induction xs generalizing a with
  | nil => simp at hb hc; subst b; subst c; simp [delta,variation]
  | cons x xs ih =>
    rcases List.mem_cons.mp hb with he|hb
    · subst b
      exact member_variation a c (x::xs) hc
    · rcases List.mem_cons.mp hc with he|hc
      · subst c
        rw [delta_comm]
        exact member_variation a b (x::xs) (List.mem_cons_of_mem _ hb)
      · have hh := ih x hb hc
        simp [variation]
        omega

def cycVar (a : Block) (xs : List Block) := variation a xs+delta (center (last a xs)) (center a)

theorem rotate_once (a b : Block) (xs : List Block) : cycVar a (b::xs)=cycVar b (xs++[a]) := by
  unfold cycVar
  rw [var_append,last_append]
  simp [variation,last]
  rw [delta_comm (center a) (center b)]
  omega

theorem cyclic_member (a b : Block) (xs : List Block) (hb : b∈a::xs) :
    2*delta (center a) (center b)≤cycVar a xs := by
  induction xs generalizing a with
  | nil => simp at hb; subst b; simp [cycVar,last,variation,delta]
  | cons x xs ih =>
    rcases List.mem_cons.mp hb with rfl|hb
    · simp [delta]
    · -- Split the walk at b: the prefix and remaining closed return
      -- both have variation at least the direct distance.
      have split : ∃ pre post, x::xs=pre++b::post := List.append_of_mem hb
      obtain ⟨pre,post,hs⟩ := split
      have hpath : variation a (x::xs)=variation a (pre++[b])+variation b post := by
        rw [hs]
        have h : pre++b::post=(pre++[b])++post := by simp
        rw [h,var_append,last_append]
        simp [last]
      have hlast : last a (x::xs)=last b post := by
        rw [hs,last_append]
        simp [last]
      have h1 : delta (center a) (center b)≤variation a (pre++[b]) := by
        have hh := endpoint_variation a (pre++[b])
        rw [last_append] at hh
        simpa [last] using hh
      have h2 := endpoint_variation b post
      have h3 := delta_tri (center b) (center (last b post)) (center a)
      unfold cycVar
      rw [hpath,hlast]
      rw [delta_comm (center b) (center a)] at h3
      omega

theorem cyclic_pair (a b c : Block) (xs : List Block) (hb : b∈a::xs) (hc : c∈a::xs) :
    2*delta (center b) (center c)≤cycVar a xs := by
  induction xs generalizing a with
  | nil => simp at hb hc; subst b; subst c; simp [delta,cycVar,variation,last]
  | cons x xs ih =>
    rcases List.mem_cons.mp hb with he|hb
    · subst b
      exact cyclic_member a c (x::xs) hc
    · rcases List.mem_cons.mp hc with he|hc
      · subst c
        rw [delta_comm]
        exact cyclic_member a b (x::xs) (List.mem_cons_of_mem _ hb)
      · -- Removing a from the closed walk can only decrease variation.
        have h := ih x hb hc
        unfold cycVar at *
        simp only [variation,last]
        have ht := delta_tri (center (last x xs)) (center a) (center x)
        omega

theorem last_mem (a : Block) (xs : List Block) : last a xs∈a::xs := by
  induction xs generalizing a with
  | nil => simp [last]
  | cons b bs ih => exact List.mem_cons_of_mem _ (ih b)

def gapsLegal : Block → List Block → List Nat → Prop
  | _,[],[] => True
  | a,b::bs,g::gs => cost a b≤2*g ∧ gapsLegal b bs gs
  | _,_,_ => False

def gapsTight : Block → List Block → List Nat → Prop
  | _,[],[] => True
  | a,b::bs,g::gs => cost a b=2*g ∧ gapsTight b bs gs
  | _,_,_ => False

theorem gap_lower (a : Block) (xs : List Block) (gs : List Nat)
    (h : gapsLegal a xs gs) : walkCost a xs≤2*gs.sum := by
  induction xs generalizing a gs with
  | nil => cases gs <;> simp [gapsLegal,walkCost] at h ⊢
  | cons b bs ih =>
    cases gs with
    | nil => simp [gapsLegal] at h
    | cons g gs =>
      obtain ⟨h1,h2⟩ := h
      have hh := ih b gs h2
      simp [walkCost]
      omega

theorem gap_equal (a : Block) (xs : List Block) (gs : List Nat)
    (h : gapsLegal a xs gs) (he : walkCost a xs=2*gs.sum) : gapsTight a xs gs := by
  induction xs generalizing a gs with
  | nil => cases gs <;> simp [gapsLegal,gapsTight] at h ⊢
  | cons b bs ih =>
    cases gs with
    | nil => simp [gapsLegal] at h
    | cons g gs =>
      obtain ⟨h1,h2⟩ := h
      have hh := gap_lower b bs gs h2
      simp [walkCost] at he
      exact ⟨by omega, ih b gs h2 (by omega)⟩

def cycCost (a : Block) (xs : List Block) := walkCost a xs+cost (last a xs) a

theorem cycle_cost_identity (a : Block) (xs : List Block) :
    cycCost a xs=cycVar a xs+2*radSum a xs+2*(xs.length+1) := by
  have h := cost_identity a xs
  unfold cycCost cycVar cost
  omega

theorem range_identity (f l : Block) (e : Nat)
    (hf : valid f) (hl : valid l) (hs : f.start=0) (he : l.finish+1=e)
    (ho : f.finish<l.start) :
    2*e=delta (center f) (center l)+radius f+radius l+2 := by
  unfold valid at hf hl
  unfold center radius delta
  split <;> omega

theorem radius_le_one (b : Block) (h : valid b) : radius b≤1 := by
  unfold radius valid at *
  omega

-- A spatial ordering of all the occupied fibers, with exactly e source
-- times. The temporal first and last blocks are members, not assumed to
-- be the spatial endpoints. Every spatial gap is bounded by the literal
-- inter-block source distance. Includes the tight-case conclusion.
theorem path_bound (a f l : Block) (xs : List Block) (gs : List Nat) (e n : Nat)
    (hg : gapsLegal a xs gs) (hspan : gs.sum+1≤n)
    (hc : radSum a xs+xs.length+1=e)
    (hv : ∀ b∈a::xs, valid b)
    (hf : f∈a::xs) (hl : l∈a::xs)
    (hs : f.start=0) (he : l.finish+1=e) (ho : f.finish<l.start) :
    2*e≤n+3 ∧
    (2*e=n+3 → radius a=1 ∧ radius (last a xs)=1 ∧ radius f=1 ∧ radius l=1 ∧
      gapsTight a xs gs ∧ gs.sum+1=n) := by
  have h1 := cost_identity a xs
  have h2 := pair_variation a f l xs hf hl
  have h3 := gap_lower a xs gs hg
  have h4 := range_identity f l e (hv f hf) (hv l hl) hs he ho
  have ra := radius_le_one a (hv a (by simp))
  have rl := radius_le_one (last a xs) (hv _ (last_mem a xs))
  have rf := radius_le_one f (hv f hf)
  have rt := radius_le_one l (hv l hl)
  constructor
  · omega
  · intro ht
    exact ⟨by omega,by omega,by omega,by omega,gap_equal a xs gs hg (by omega),by omega⟩

-- All singletons: tighter count, including saturation when the base is
-- an odd path. This is the clique-product or singleton-inner regime.
theorem path_singletons (a f l : Block) (xs : List Block) (gs : List Nat) (e n : Nat)
    (hg : gapsLegal a xs gs) (hspan : gs.sum+1≤n)
    (hc : radSum a xs+xs.length+1=e)
    (hv : ∀ b∈a::xs, valid b)
    (hr : ∀ b∈a::xs, radius b=0)
    (hf : f∈a::xs) (hl : l∈a::xs)
    (hs : f.start=0) (he : l.finish+1=e) (ho : f.finish<l.start) :
    2*e≤n+1 ∧ (2*e=n+1 → gapsTight a xs gs ∧ gs.sum+1=n) := by
  have h1 := cost_identity a xs
  have h2 := pair_variation a f l xs hf hl
  have h3 := gap_lower a xs gs hg
  have h4 := range_identity f l e (hv f hf) (hv l hl) hs he ho
  have ra := hr a (by simp)
  have rl := hr (last a xs) (last_mem a xs)
  have rf := hr f hf
  have rt := hr l hl
  constructor
  · omega
  · intro ht
    exact ⟨gap_equal a xs gs hg (by omega),by omega⟩

-- For two occupied fibers the closure gap is the other arc, so no
-- special-case identification of those two gaps is made.
theorem cycle_bound (a f l : Block) (xs : List Block) (gs : List Nat) (g e n : Nat)
    (hg : gapsLegal a xs gs) (hclose : cost (last a xs) a≤2*g)
    (hspan : gs.sum+g=n)
    (hc : radSum a xs+xs.length+1=e)
    (hv : ∀ b∈a::xs, valid b)
    (hf : f∈a::xs) (hl : l∈a::xs)
    (hs : f.start=0) (he : l.finish+1=e) (ho : f.finish<l.start) :
    3*e≤n+4 ∧
    (3*e=n+4 → radius f=1 ∧ radius l=1 ∧ gapsTight a xs gs ∧ cost (last a xs) a=2*g) := by
  have h1 := cycle_cost_identity a xs
  have h2 := cyclic_pair a f l xs hf hl
  have h3 := gap_lower a xs gs hg
  have h4 := range_identity f l e (hv f hf) (hv l hl) hs he ho
  have rf := radius_le_one f (hv f hf)
  have rt := radius_le_one l (hv l hl)
  unfold cycCost at h1
  constructor
  · omega
  · intro ht
    exact ⟨by omega,by omega,gap_equal a xs gs hg (by omega),by omega⟩

theorem cycle_singletons (a f l : Block) (xs : List Block) (gs : List Nat) (g e n : Nat)
    (hg : gapsLegal a xs gs) (hclose : cost (last a xs) a≤2*g)
    (hspan : gs.sum+g=n)
    (hc : radSum a xs+xs.length+1=e)
    (hv : ∀ b∈a::xs, valid b)
    (hr : ∀ b∈a::xs, radius b=0)
    (hf : f∈a::xs) (hl : l∈a::xs)
    (hs : f.start=0) (he : l.finish+1=e) (ho : f.finish<l.start) :
    3*e≤n+2 ∧
    (3*e=n+2 → gapsTight a xs gs ∧ cost (last a xs) a=2*g) := by
  have h1 := cycle_cost_identity a xs
  have h2 := cyclic_pair a f l xs hf hl
  have h3 := gap_lower a xs gs hg
  have h4 := range_identity f l e (hv f hf) (hv l hl) hs he ho
  have rf := hr f hf
  have rt := hr l hl
  unfold cycCost at h1
  constructor
  · omega
  · intro ht
    exact ⟨gap_equal a xs gs hg (by omega),by omega⟩

-- Coverage of each saturated open spatial gap by the first source of
-- the temporally earlier block, independently of its spatial direction.
theorem saturated_gap_cooled (a b : Block) (g d e : Nat)
    (ha : valid a) (hb : valid b) (ho : a.finish<b.start)
    (hg : cost a b=2*g) (hd : d<g) (he : b.finish<e) :
    a.start+d<e := by
  rw [literal_cost a b ha hb ho] at hg
  unfold valid at ha hb
  omega

-- Generate a literal partition of consecutive source times from a word
-- (false = single, true = double), rather than treating abstract centers
-- or endpoint radii as independently choosable.
def width (b : Bool) : Nat := if b then 2 else 1

def events (w : List Bool) : Nat := (w.map width).sum

def makeBlock (s : Nat) (b : Bool) : Block := ⟨s,s+width b-1⟩

def temporal (s : Nat) : List Bool → List Block
  | [] => []
  | b::bs => makeBlock s b :: temporal (s+width b) bs

theorem width_pos (b : Bool) : 1≤width b := by cases b <;> decide

theorem make_valid (s : Nat) (b : Bool) : valid (makeBlock s b) := by
  cases b <;> simp [valid,makeBlock,width]

theorem temporal_valid (s : Nat) (w : List Bool) : ∀ b∈temporal s w, valid b := by
  induction w generalizing s with
  | nil => simp [temporal]
  | cons c cs ih =>
    intro b hb
    simp only [temporal,List.mem_cons] at hb
    rcases hb with he|hb
    · subst b; exact make_valid s c
    · exact ih (s+width c) b hb

theorem temporal_count (s : Nat) (w : List Bool) :
    ((temporal s w).map radius).sum+(temporal s w).length=events w := by
  induction w generalizing s with
  | nil => simp [temporal,events]
  | cons b bs ih =>
    have h := ih (s+width b)
    have hw := width_pos b
    simp [temporal,events,makeBlock,radius] at h ⊢
    omega

theorem temporal_lower (s : Nat) (w : List Bool) (x : Block) (hx : x∈temporal s w) : s≤x.start := by
  induction w generalizing s with
  | nil => simp [temporal] at hx
  | cons b bs ih =>
    simp only [temporal,List.mem_cons] at hx
    rcases hx with he|hx
    · subst x; simp [makeBlock]
    · have h := ih (s+width b) hx; omega

theorem temporal_last (s : Nat) (b : Bool) (bs : List Bool) :
    (last (makeBlock s b) (temporal (s+width b) bs)).finish+1=s+events (b::bs) := by
  induction bs generalizing s b with
  | nil =>
    have hw := width_pos b
    simp [temporal,last,makeBlock,events]
    omega
  | cons c cs ih =>
    have h := ih (s+width b) c
    simp [temporal,last,events] at h ⊢
    omega

theorem perm_sum_nat {xs ys : List Nat} (h : xs.Perm ys) : xs.sum=ys.sum := by
  induction h with
  | nil => rfl
  | cons x _ ih => simp [ih]
  | swap x y xs => simp; omega
  | trans _ _ ih1 ih2 => omega

-- The hypotheses used by the abstract gap bounds are forced by a
-- permutation of a literal temporal word with at least two blocks.
theorem literal_partition (a : Block) (xs : List Block) (b c : Bool) (w : List Bool)
    (hp : (a::xs).Perm (temporal 0 (b::c::w))) :
    radSum a xs+xs.length+1=events (b::c::w) ∧
    (∀ x∈a::xs, valid x) ∧
    ∃ f l, f∈a::xs ∧ l∈a::xs ∧ f.start=0 ∧ l.finish+1=events (b::c::w) ∧ f.finish<l.start := by
  have hn := temporal_count 0 (b::c::w)
  have hs := perm_sum_nat (hp.map radius)
  have hl := hp.length_eq
  have hv : ∀ x∈a::xs, valid x := fun x hx => temporal_valid 0 (b::c::w) x (hp.mem_iff.mp hx)
  constructor
  · simp [radSum] at hs hl ⊢; omega
  · refine ⟨hv,?_⟩
    let f := makeBlock 0 b
    let l := last (makeBlock (width b) c) (temporal (width b+width c) w)
    have hlt : l∈temporal (width b) (c::w) := by
      simpa [l,temporal] using last_mem (makeBlock (width b) c) (temporal (width b+width c) w)
    have hlo := temporal_lower (width b) (c::w) l hlt
    have he := temporal_last (width b) c w
    have hb := width_pos b
    have hfinish : f.finish<l.start := by simp [f,makeBlock]; omega
    refine ⟨f,l,?_,?_,rfl,?_,hfinish⟩
    · apply hp.mem_iff.mpr; simp [f,temporal]
    · apply hp.mem_iff.mpr
      simp only [temporal,List.mem_cons]
      exact Or.inr (by simpa [temporal] using hlt)
    · simp [l,events] at he ⊢; omega

theorem literal_path_bound (a : Block) (xs : List Block) (b c : Bool) (w : List Bool)
    (gs : List Nat) (n : Nat)
    (hp : (a::xs).Perm (temporal 0 (b::c::w)))
    (hg : gapsLegal a xs gs) (hs : gs.sum+1≤n) :
    2*events (b::c::w)≤n+3 ∧
    (2*events (b::c::w)=n+3 → gapsTight a xs gs ∧ gs.sum+1=n ∧
      radius (last (makeBlock (width b) c) (temporal (width b+width c) w))=1) := by
  obtain ⟨hc,hv,f,l,hf,hl,hstart,hend,ho⟩ := literal_partition a xs b c w hp
  have h := path_bound a f l xs gs (events (b::c::w)) n hg hs hc hv hf hl hstart hend ho
  let lf := last (makeBlock (width b) c) (temporal (width b+width c) w)
  have hlf : lf∈a::xs := by
    apply hp.mem_iff.mpr
    simp only [temporal,List.mem_cons]
    exact Or.inr (by simpa [lf,temporal] using last_mem (makeBlock (width b) c) (temporal (width b+width c) w))
  have hfl : (makeBlock 0 b)∈a::xs := hp.mem_iff.mpr (by simp [temporal])
  have hfl' : (makeBlock 0 b).finish<lf.start := by
    have hm : lf∈temporal (width b) (c::w) := by simpa [lf,temporal] using last_mem (makeBlock (width b) c) (temporal (width b+width c) w)
    have hlow := temporal_lower (width b) (c::w) lf hm
    have hpos := width_pos b
    simp [makeBlock]; omega
  have hlend : lf.finish+1=events (b::c::w) := by
    have hh := temporal_last (width b) c w
    simp [lf,events] at hh ⊢; omega
  have h' := path_bound a (makeBlock 0 b) lf xs gs (events (b::c::w)) n hg hs hc hv hfl hlf rfl hlend hfl'
  exact ⟨h.1,fun ht => by obtain ⟨_,_,_,hr,htight,hspan⟩ := h'.2 ht; exact ⟨htight,hspan,hr⟩⟩

theorem literal_cycle_bound (a : Block) (xs : List Block) (b c : Bool) (w : List Bool)
    (gs : List Nat) (g n : Nat)
    (hp : (a::xs).Perm (temporal 0 (b::c::w)))
    (hg : gapsLegal a xs gs) (hclose : cost (last a xs) a≤2*g) (hs : gs.sum+g=n) :
    3*events (b::c::w)≤n+4 ∧
    (3*events (b::c::w)=n+4 → gapsTight a xs gs ∧ cost (last a xs) a=2*g ∧
      radius (last (makeBlock (width b) c) (temporal (width b+width c) w))=1) := by
  obtain ⟨hc,hv,f,l,hf,hl,hstart,hend,ho⟩ := literal_partition a xs b c w hp
  let lf := last (makeBlock (width b) c) (temporal (width b+width c) w)
  have hm : lf∈temporal (width b) (c::w) := by simpa [lf,temporal] using last_mem (makeBlock (width b) c) (temporal (width b+width c) w)
  have hlf : lf∈a::xs := by
    apply hp.mem_iff.mpr
    simp only [temporal,List.mem_cons]
    exact Or.inr (by simpa [temporal] using hm)
  have hfl : (makeBlock 0 b)∈a::xs := hp.mem_iff.mpr (by simp [temporal])
  have hfl' : (makeBlock 0 b).finish<lf.start := by
    have hlow := temporal_lower (width b) (c::w) lf hm
    have hpos := width_pos b
    simp [makeBlock]; omega
  have hlend : lf.finish+1=events (b::c::w) := by
    have hh := temporal_last (width b) c w
    simp [lf,events] at hh ⊢; omega
  have h' := cycle_bound a (makeBlock 0 b) lf xs gs g (events (b::c::w)) n hg hclose hs hc hv hfl hlf rfl hlend hfl'
  exact ⟨h'.1,fun ht => by obtain ⟨_,hr,htight,hclosure⟩ := h'.2 ht; exact ⟨htight,hclosure,hr⟩⟩

-- Intervening arcs can never give a shorter obstruction than the direct
-- bound: the sum of any chain of at least one gap dominates cost.
theorem cost_triangle (a b c : Block) : cost a c≤cost a b+cost b c := by
  have h := delta_tri (center a) (center b) (center c)
  unfold cost
  omega

theorem cost_chain (a b : Block) (xs : List Block) :
    cost a (last b xs)≤walkCost a (b::xs) := by
  induction xs generalizing a b with
  | nil => simp [last,walkCost]
  | cons c cs ih =>
    have h := ih b c
    have ht := cost_triangle a b (last c cs)
    simp [walkCost,last] at *; omega

#print axioms literal_path_bound
#print axioms literal_cycle_bound
#print axioms cost_chain
#print axioms literal_partition
#print axioms literal_cost
#print axioms path_bound
#print axioms path_singletons
#print axioms cycle_bound
#print axioms cycle_singletons
#print axioms saturated_gap_cooled

end PathCycleReview
