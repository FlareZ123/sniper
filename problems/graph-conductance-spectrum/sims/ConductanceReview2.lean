import Std

namespace ConductanceReview2
abbrev Edge := Nat × Nat
abbrev Cut := Nat → Bool

def aa (s : Cut) (e : Edge) : Bool := s e.1 && s e.2
def bb (s : Cut) (e : Edge) : Bool := !(s e.1) && !(s e.2)
def cc (s : Cut) (e : Edge) : Bool := s e.1 != s e.2

def A (E : List Edge) (s : Cut) : Nat := E.countP (aa s)
def B (E : List Edge) (s : Cut) : Nat := E.countP (bb s)
def C (E : List Edge) (s : Cut) : Nat := E.countP (cc s)

def Robust (a b c : Int) : Prop :=
  0 < a ∧ 0 < b ∧
  ((c+2 ≤ 4*a ∧ c+2 ≤ 4*b) ∨
   (c+1 ≤ 4*a ∧ c+1 ≤ 4*b ∧ a ≠ b) ∨
   (c ≤ 4*a ∧ c ≤ 4*b ∧ (a+2 ≤ b ∨ b+2 ≤ a)))

def RobustCut (E : List Edge) : Prop := ∃ s : Cut, Robust (A E s) (B E s) (C E s)

def incVolume (s : Cut) (e : Edge) : Nat :=
  (if s e.1 then 1 else 0) + (if s e.2 then 1 else 0)
def volume (E : List Edge) (s : Cut) : Nat := (E.map (incVolume s)).sum

theorem edge_partition (E : List Edge) (s : Cut) : A E s + B E s + C E s = E.length := by
  induction E with
  | nil => rfl
  | cons e E ih =>
    unfold A B C at *
    simp only [List.countP_cons, List.length_cons]
    unfold aa bb cc at *
    cases s e.1 <;> cases s e.2 <;> simp <;> omega

theorem volume_left (E : List Edge) (s : Cut) : volume E s = 2*A E s+C E s := by
  induction E with
  | nil => rfl
  | cons e E ih =>
    unfold A C volume at *
    simp only [List.countP_cons, List.map_cons, List.sum_cons]
    unfold aa cc incVolume at *
    cases s e.1 <;> cases s e.2 <;> simp <;> omega

theorem volume_right (E : List Edge) (s : Cut) : volume E (fun v => !s v) = 2*B E s+C E s := by
  rw [volume_left]
  have ha : A E (fun v => !s v) = B E s := rfl
  have hc : C E (fun v => !s v) = C E s := by
    unfold C
    apply List.countP_congr
    intro e he
    change ((!s e.1) != (!s e.2)) = true ↔ (s e.1 != s e.2) = true
    cases s e.1 <;> cases s e.2 <;> decide
  rw [ha,hc]

/-- Cross multiplication for the actual incidence volumes. Both volumes positive. -/
theorem robust_has_small_cut (E : List Edge) (h : RobustCut E) :
    ∃ s : Cut, 0 < volume E s ∧ 0 < volume E (fun v => !s v) ∧
      3*C E s ≤ 2*min (volume E s) (volume E (fun v => !s v)) := by
  obtain ⟨s,hs⟩ := h
  refine ⟨s, ?_⟩
  rw [volume_left, volume_right]
  unfold Robust at hs
  omega

theorem degree_four_arithmetic (a b c k l : Int) (h : Robust a b c)
    (hk : 0 ≤ k) (hl : 0 ≤ l) (hd : k+l ≤ 4) :
    Robust (a+k) b (c+l) ∨ Robust a (b+l) (c+k) := by
  unfold Robust at *
  omega

def fresh (E : List Edge) (v : Nat) : Prop := ∀ e ∈ E, e.1 ≠ v ∧ e.2 ≠ v
def put (s : Cut) (v : Nat) (b : Bool) : Cut := fun x => if x=v then b else s x
def stars (v : Nat) (N : List Nat) : List Edge := N.map (fun x => (v,x))
def K (s : Cut) (N : List Nat) : Nat := N.countP s
def L (s : Cut) (N : List Nat) : Nat := N.countP (fun x => !s x)

theorem neighbor_partition (s : Cut) (N : List Nat) : K s N + L s N = N.length := by
  induction N with
  | nil => rfl
  | cons x N ih =>
    unfold K L at *
    simp only [List.countP_cons, List.length_cons]
    cases s x <;> simp <;> omega

theorem old_counts (E : List Edge) (s : Cut) (v : Nat) (b : Bool) (hf : fresh E v) :
    A E (put s v b) = A E s ∧ B E (put s v b) = B E s ∧ C E (put s v b) = C E s := by
  unfold A B C
  constructor
  · apply List.countP_congr
    intro e he
    obtain ⟨h1,h2⟩ := hf e he
    simp [aa,put,h1,h2]
  constructor
  · apply List.countP_congr
    intro e he
    obtain ⟨h1,h2⟩ := hf e he
    simp [bb,put,h1,h2]
  · apply List.countP_congr
    intro e he
    obtain ⟨h1,h2⟩ := hf e he
    simp [cc,put,h1,h2]

theorem star_counts_true (s : Cut) (v : Nat) (N : List Nat) (hn : v ∉ N) :
    A (stars v N) (put s v true) = K s N ∧
    B (stars v N) (put s v true) = 0 ∧
    C (stars v N) (put s v true) = L s N := by
  unfold A B C K L stars
  simp only [List.countP_map]
  constructor
  · apply List.countP_congr
    intro x hx
    have hne : x ≠ v := fun h => hn (h ▸ hx)
    simp [aa,put,hne]
  constructor
  · rw [List.countP_eq_zero]
    intro x hx
    simp [bb,put]
  · apply List.countP_congr
    intro x hx
    have hne : x ≠ v := fun h => hn (h ▸ hx)
    simp [cc,put,hne]

theorem star_counts_false (s : Cut) (v : Nat) (N : List Nat) (hn : v ∉ N) :
    A (stars v N) (put s v false) = 0 ∧
    B (stars v N) (put s v false) = L s N ∧
    C (stars v N) (put s v false) = K s N := by
  unfold A B C K L stars
  simp only [List.countP_map]
  constructor
  · rw [List.countP_eq_zero]
    intro x hx
    simp [aa,put]
  constructor
  · apply List.countP_congr
    intro x hx
    have hne : x ≠ v := fun h => hn (h ▸ hx)
    simp [bb,put,hne]
  · apply List.countP_congr
    intro x hx
    have hne : x ≠ v := fun h => hn (h ▸ hx)
    simp [cc,put,hne]

theorem counts_append (E F : List Edge) (s : Cut) :
    A (E++F) s = A E s+A F s ∧ B (E++F) s = B E s+B F s ∧ C (E++F) s = C E s+C F s := by
  simp [A,B,C,List.countP_append]

/-- Actual cut lifting on arbitrary finite edge lists; not merely scalar arithmetic. -/
theorem add_degree_four_vertex (E : List Edge) (v : Nat) (N : List Nat)
    (hf : fresh E v) (hn : v ∉ N) (hd : N.length ≤ 4) (h : RobustCut E) :
    RobustCut (E++stars v N) := by
  obtain ⟨s,hs⟩ := h
  have hpart := neighbor_partition s N
  have hkl : (K s N : Int)+(L s N : Int) ≤ 4 := by omega
  have hk : (0 : Int) ≤ (K s N : Int) := by omega
  have hl : (0 : Int) ≤ (L s N : Int) := by omega
  rcases degree_four_arithmetic (A E s) (B E s) (C E s) (K s N) (L s N) hs hk hl hkl with hA|hB
  · refine ⟨put s v true, ?_⟩
    obtain ⟨ha,hb,hc⟩ := counts_append E (stars v N) (put s v true)
    obtain ⟨oa,ob,oc⟩ := old_counts E s v true hf
    obtain ⟨na,nb,nc⟩ := star_counts_true s v N hn
    rw [ha,hb,hc,oa,ob,oc,na,nb,nc]
    simpa using hA
  · refine ⟨put s v false, ?_⟩
    obtain ⟨ha,hb,hc⟩ := counts_append E (stars v N) (put s v false)
    obtain ⟨oa,ob,oc⟩ := old_counts E s v false hf
    obtain ⟨na,nb,nc⟩ := star_counts_false s v N hn
    rw [ha,hb,hc,oa,ob,oc,na,nb,nc]
    simpa using hB

/-- Relabelling by an injection with a left inverse on the endpoints preserves the cut. -/
theorem relabel_robust (E : List Edge) (f g : Nat → Nat)
    (hinv : ∀ e ∈ E, g (f e.1)=e.1 ∧ g (f e.2)=e.2) (h : RobustCut E) :
    RobustCut (E.map (fun e => (f e.1,f e.2))) := by
  obtain ⟨s,hs⟩ := h
  refine ⟨s ∘ g, ?_⟩
  have ha : A (E.map (fun e => (f e.1,f e.2))) (s ∘ g) = A E s := by
    unfold A
    rw [List.countP_map]
    apply List.countP_congr
    intro e he
    obtain ⟨h1,h2⟩ := hinv e he
    simp [aa,Function.comp_def,h1,h2]
  have hb : B (E.map (fun e => (f e.1,f e.2))) (s ∘ g) = B E s := by
    unfold B
    rw [List.countP_map]
    apply List.countP_congr
    intro e he
    obtain ⟨h1,h2⟩ := hinv e he
    simp [bb,Function.comp_def,h1,h2]
  have hc : C (E.map (fun e => (f e.1,f e.2))) (s ∘ g) = C E s := by
    unfold C
    rw [List.countP_map]
    apply List.countP_congr
    intro e he
    obtain ⟨h1,h2⟩ := hinv e he
    simp [cc,Function.comp_def,h1,h2]
  simpa [ha,hb,hc] using hs

/-- Permuting edge records preserves witnesses. -/
theorem perm_robust (E F : List Edge) (hp : E.Perm F) (h : RobustCut E) : RobustCut F := by
  obtain ⟨s,hs⟩ := h
  refine ⟨s, ?_⟩
  unfold A B C at *
  rw [←hp.countP_eq (aa s),←hp.countP_eq (bb s),←hp.countP_eq (cc s)]
  exact hs

def normalize (e : Edge) : Edge := if e.1 ≤ e.2 then e else (e.2,e.1)

theorem normalize_counts (E : List Edge) (s : Cut) :
    A (E.map normalize) s=A E s ∧ B (E.map normalize) s=B E s ∧ C (E.map normalize) s=C E s := by
  unfold A B C
  simp only [List.countP_map]
  constructor
  · apply List.countP_congr
    intro e he
    simp only [Function.comp_def,normalize]
    split <;> simp [aa,Bool.and_comm]
  constructor
  · apply List.countP_congr
    intro e he
    simp only [Function.comp_def,normalize]
    split <;> simp [bb,Bool.and_comm]
  · apply List.countP_congr
    intro e he
    simp only [Function.comp_def,normalize]
    split <;> simp [cc,ne_comm]

theorem normalize_robust_iff (E : List Edge) : RobustCut (E.map normalize) ↔ RobustCut E := by
  constructor <;> intro h <;> obtain ⟨s,hs⟩ := h <;> refine ⟨s,?_⟩
  · obtain ⟨ha,hb,hc⟩ := normalize_counts E s
    simpa [ha,hb,hc] using hs
  · obtain ⟨ha,hb,hc⟩ := normalize_counts E s
    simpa [ha,hb,hc] using hs

/-- The only two-hub exceptional parameter regimes; all others give a robust cut. -/
def StarExceptional (p t u e : Int) : Prop :=
  (t=0 ∧ u=0) ∨ (t=1 ∧ p=0 ∧ u=0) ∨
  (t=2 ∧ e=1 ∧ p=0 ∧ u=0) ∨ (t=3 ∧ e=1 ∧ p=0 ∧ u=0)
def StarSplit (p t u e i : Int) : Prop := 0 ≤ i ∧ i ≤ t ∧ Robust (p+i) (u+t-i) (t+e)

theorem star_extension_all_orders (p t u e : Int) (hp : 0 ≤ p) (ht : 0 ≤ t)
    (hu : 0 ≤ u) (he : 0 ≤ e ∧ e ≤ 1) (hk : 1 ≤ t+e)
    (hd : t+e+u ≤ 4) (hstar : 1 ≤ p+t) :
    StarExceptional p t u e ∨ ∃ i : Int, StarSplit p t u e i := by
  have htCases : t=0 ∨ t=1 ∨ t=2 ∨ t=3 ∨ t=4 := by omega
  rcases htCases with ht0|ht1|ht2|ht3|ht4
  · subst t
    by_cases hz : u=0
    · left; simp [StarExceptional,hz]
    · right; refine ⟨0,?_⟩; unfold StarSplit Robust; omega
  · subst t
    by_cases hz : p=0 ∧ u=0
    · left; simp [StarExceptional,hz]
    · by_cases hp0 : p=0
      · right; refine ⟨1,?_⟩; unfold StarSplit Robust; omega
      · right; refine ⟨0,?_⟩; unfold StarSplit Robust; omega
  · subst t
    by_cases hz : e=1 ∧ p=0 ∧ u=0
    · left; simp [StarExceptional,hz]
    · right; refine ⟨1,?_⟩; unfold StarSplit Robust; omega
  · subst t
    by_cases hz : e=1 ∧ p=0 ∧ u=0
    · left; simp [StarExceptional,hz]
    · by_cases hp0 : p=0 ∧ 0<u
      · right; refine ⟨2,?_⟩; unfold StarSplit Robust; omega
      · right; refine ⟨1,?_⟩; unfold StarSplit Robust; omega
  · subst t
    right; refine ⟨2,?_⟩; unfold StarSplit Robust; omega

/-- The six non-star bases are joins of two twin classes (possibly empty). -/
structure Base where
  p : Nat
  q : Nat
  cl1 : Bool
  cl2 : Bool
  deriving DecidableEq, Inhabited, Repr

def bases : List Base := [⟨3,0,true,true⟩,⟨2,2,false,true⟩,⟨4,0,true,true⟩,
  ⟨3,2,false,true⟩,⟨2,3,false,true⟩,⟨5,0,true,true⟩]

structure Profile where
  base : Nat
  r : Nat
  t : Nat
  leaves : Nat
  deriving DecidableEq, Inhabited, Repr

def profiles : List Profile := (List.range bases.length).flatMap (fun j =>
  let b := bases[j]!
  (List.range (b.p+1)).flatMap (fun r =>
    (List.range (b.q+1)).flatMap (fun t =>
      if 1≤r+t ∧ r+t≤4 then (List.range (5-r-t)).map (fun s => ⟨j,r,t,s⟩) else [])))

theorem profile_complete (j r t s : Nat) (hj : j<bases.length)
    (hr : r≤bases[j]!.p) (ht : t≤bases[j]!.q)
    (hk : 1≤r+t ∧ r+t≤4) (hs : r+t+s≤4) :
    (⟨j,r,t,s⟩ : Profile) ∈ profiles := by
  unfold profiles
  apply List.mem_flatMap.mpr
  refine ⟨j,List.mem_range.mpr hj,?_⟩
  dsimp only
  apply List.mem_flatMap.mpr
  refine ⟨r,List.mem_range.mpr (by omega),?_⟩
  apply List.mem_flatMap.mpr
  refine ⟨t,List.mem_range.mpr (by omega),?_⟩
  rw [ite_eq_left hk]
  apply List.mem_map.mpr
  exact ⟨s,List.mem_range.mpr (by omega),rfl⟩

def baseEdges (b : Base) : List Edge := (List.range (b.p+b.q)).flatMap (fun x =>
  (List.range (b.p+b.q)).filterMap (fun y =>
    if x<y ∧ (if y<b.p then b.cl1 else if b.p≤x then b.cl2 else true) then some (x,y) else none))

def profileEdges (pr : Profile) : List Edge :=
  let b := bases[pr.base]!
  let v := b.p+b.q
  baseEdges b ++ (List.range pr.r).map (fun x => (x,v)) ++
    (List.range pr.t).map (fun x => (b.p+x,v)) ++
    (List.range pr.leaves).map (fun i => (v,v+1+i))

structure Choice where
  x1 : Nat
  x0 : Nat
  y1 : Nat
  y0 : Nat
  deriving DecidableEq, Inhabited, Repr

def choices (pr : Profile) : List Choice :=
  let b := bases[pr.base]!
  (List.range (pr.r+1)).flatMap (fun x1 =>
    (List.range (b.p-pr.r+1)).flatMap (fun x0 =>
      (List.range (pr.t+1)).flatMap (fun y1 =>
        (List.range (b.q-pr.t+1)).map (fun y0 => ⟨x1,x0,y1,y0⟩))))

def profileCut (pr : Profile) (w : Choice) : Cut := fun i =>
  let b := bases[pr.base]!
  if i<b.p then decide (i<w.x1 ∨ (pr.r≤i ∧ i<pr.r+w.x0))
  else if i<b.p+b.q then
    decide (i-b.p<w.y1 ∨ (pr.t≤i-b.p ∧ i-b.p<pr.t+w.y0))
  else true -- the new hub and its leaves are all on this side

instance (a b c : Int) : Decidable (Robust a b c) := by unfold Robust; infer_instance

def validWitness (pr : Profile) (w : Choice) : Bool :=
  let E := profileEdges pr
  let s := profileCut pr w
  decide (Robust (A E s) (B E s) (C E s))

def hasWitness (pr : Profile) : Bool := (choices pr).any (validWitness pr)
def badProfiles : List Profile := profiles.filter (fun pr => !hasWitness pr)
def badList : List Profile := [⟨0,2,0,0⟩,⟨0,3,0,0⟩,⟨1,0,2,0⟩,
  ⟨1,2,2,0⟩,⟨2,3,0,0⟩,⟨2,4,0,0⟩]

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem compressed_profile_count : profiles.length = 101 := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem compressed_bad_profiles : badProfiles = badList := by decide

theorem profile_cut_exists (pr : Profile) (hp : pr ∈ profiles) (hn : pr ∉ badList) :
    RobustCut (profileEdges pr) := by
  have hw : hasWitness pr = true := by
    cases h : hasWitness pr
    · exfalso
      apply hn
      rw [←compressed_bad_profiles]
      apply List.mem_filter.mpr
      exact ⟨hp,by simp [h]⟩
    · rfl
  obtain ⟨w,_,hw⟩ := List.any_eq_true.mp hw
  exact ⟨profileCut pr w,of_decide_eq_true hw⟩

/-- The six exceptional profiles are exactly identified by explicit bijections. -/
def isoCertificate (pr : Profile) (target : Nat) (f : List Nat) : Prop :=
  let b := bases[target]!
  f.Perm (List.range (b.p+b.q)) ∧
  (profileEdges pr).Perm ((baseEdges b).map (fun e => normalize (f[e.1]!,f[e.2]!)))

instance (pr : Profile) (target : Nat) (f : List Nat) : Decidable (isoCertificate pr target f) := by
  unfold isoCertificate; infer_instance

theorem six_exception_isomorphisms :
    isoCertificate ⟨0,2,0,0⟩ 1 [2,3,0,1] ∧
    isoCertificate ⟨0,3,0,0⟩ 2 [0,1,2,3] ∧
    isoCertificate ⟨1,0,2,0⟩ 3 [0,1,4,2,3] ∧
    isoCertificate ⟨1,2,2,0⟩ 4 [0,1,2,3,4] ∧
    isoCertificate ⟨2,3,0,0⟩ 4 [3,4,0,1,2] ∧
    isoCertificate ⟨2,4,0,0⟩ 5 [0,1,2,3,4] := by decide

/-! Finite incidence accounting for the degree-constrained decomposition. -/
def isum (xs : List α) (f : α → Int) : Int := (xs.map f).sum

theorem isum_add (xs : List α) (f g : α → Int) :
    isum xs (fun x => f x+g x)=isum xs f+isum xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [isum,List.map_cons,List.sum_cons] at *; omega

theorem isum_sub (xs : List α) (f g : α → Int) :
    isum xs (fun x => f x-g x)=isum xs f-isum xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [isum,List.map_cons,List.sum_cons] at *; omega

theorem isum_three (xs : List α) (f : α → Int) :
    isum xs (fun x => 3*f x)=3*isum xs f := by
  induction xs with
  | nil => simp [isum]
  | cons x xs ih => simp only [isum,List.map_cons,List.sum_cons] at *; omega

theorem isum_zero (xs : List α) : isum xs (fun _ => 0)=0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    change 0+isum xs (fun _ => 0)=0
    omega

theorem isum_congr (xs : List α) (f g : α → Int) (h : ∀ x∈xs,f x=g x) :
    isum xs f=isum xs g := by
  unfold isum
  rw [List.map_congr_left h]

theorem isum_swap (xs : List α) (ys : List β) (f : α → β → Int) :
    isum xs (fun x => isum ys (f x)) = isum ys (fun y => isum xs (fun x => f x y)) := by
  induction xs with
  | nil => simpa [isum] using (isum_zero ys).symm
  | cons x xs ih =>
    change isum ys (f x)+isum xs (fun x => isum ys (f x)) =
      isum ys (fun y => f x y+isum xs (fun x => f x y))
    rw [isum_add,ih]

theorem isum_delta (xs : List Nat) (x : Nat) (k : Int) (h : xs.Nodup) :
    isum xs (fun v => if v=x then k else 0) = if x∈xs then k else 0 := by
  induction xs with
  | nil => simp [isum]
  | cons v xs ih =>
    have hnd := List.nodup_cons.mp h
    have ih := ih hnd.2
    change (if v=x then k else 0)+isum xs (fun v => if v=x then k else 0) =
      if x∈v::xs then k else 0
    rw [ih]
    by_cases he : v=x
    · subst v; simp [hnd.1]
    · have hne : x≠v := Ne.symm he
      simp [he,hne]

def incidence (v : Nat) (e : Edge) : Int := (if v=e.1 then 1 else 0)+(if v=e.2 then 1 else 0)
def sameIncidence (s : Cut) (v : Nat) (e : Edge) : Int :=
  if s e.1=s e.2 then incidence v e else 0

def degree (E : List Edge) (v : Nat) : Int := isum E (incidence v)
def sameDegree (E : List Edge) (s : Cut) (v : Nat) : Int := isum E (sameIncidence s v)

def coefficient (s : Cut) (x y : Nat) : Int := if s x then (if s y then 2 else -1) else 0

def endpointMargin (s : Cut) (e : Edge) (v : Nat) : Int :=
  (if v=e.1 then coefficient s e.1 e.2 else 0)+
  (if v=e.2 then coefficient s e.2 e.1 else 0)

theorem vertex_edge_identity (s : Cut) (e : Edge) (v : Nat) :
    (if s v then 3*sameIncidence s v e-incidence v e else 0)=endpointMargin s e v := by
  unfold sameIncidence incidence endpointMargin coefficient
  by_cases h1 : v=e.1 <;> by_cases h2 : v=e.2
  · rw [←h1,←h2]; cases s v <;> simp
  · rw [←h1]; cases s v <;> cases s e.2 <;> simp_all
  · rw [←h2]; cases s v <;> cases s e.1 <;> simp_all
  · simp [h1,h2]

theorem vertex_margin_sum (E : List Edge) (s : Cut) (v : Nat) :
    (if s v then 3*sameDegree E s v-degree E v else 0)=isum E (fun e => endpointMargin s e v) := by
  calc
    _ = isum E (fun e => if s v then 3*sameIncidence s v e-incidence v e else 0) := by
      cases s v <;> simp [sameDegree,degree,isum_zero,isum_sub,isum_three]
    _ = _ := isum_congr _ _ _ (fun e _ => vertex_edge_identity s e v)

theorem edge_margin_sum (V : List Nat) (s : Cut) (e : Edge)
    (hnd : V.Nodup) (hx : e.1∈V) (hy : e.2∈V) :
    isum V (endpointMargin s e) = (if aa s e then 4 else if cc s e then -1 else 0) := by
  unfold endpointMargin
  rw [isum_add,isum_delta V e.1 _ hnd,isum_delta V e.2 _ hnd]
  simp only [hx,hy,ite_true]
  unfold coefficient aa cc
  cases s e.1 <;> cases s e.2 <;> decide

theorem total_edge_margin (E : List Edge) (s : Cut) :
    isum E (fun e => if aa s e then 4 else if cc s e then -1 else 0) = 4*(A E s : Int)-(C E s : Int) := by
  induction E with
  | nil => rfl
  | cons e E ih =>
    unfold isum A C at *
    simp only [List.map_cons,List.sum_cons,List.countP_cons]
    unfold aa cc at *
    cases s e.1 <;> cases s e.2 <;> simp at * <;> omega

/-- The signed sum of the actual vertex degrees equals the left cut margin. -/
theorem left_margin_identity (V : List Nat) (E : List Edge) (s : Cut)
    (hnd : V.Nodup) (hends : ∀ e∈E,e.1∈V ∧ e.2∈V) :
    isum V (fun v => if s v then 3*sameDegree E s v-degree E v else 0) =
      4*(A E s : Int)-(C E s : Int) := by
  calc
    _ = isum V (fun v => isum E (fun e => endpointMargin s e v)) :=
      isum_congr _ _ _ (fun v _ => vertex_margin_sum E s v)
    _ = isum E (fun e => isum V (endpointMargin s e)) := isum_swap _ _ _
    _ = isum E (fun e => if aa s e then 4 else if cc s e then -1 else 0) :=
      isum_congr _ _ _ (fun e he => edge_margin_sum V s e hnd (hends e he).1 (hends e he).2)
    _ = _ := total_edge_margin E s

/-- The same identity on the complementary side. -/
theorem right_margin_identity (V : List Nat) (E : List Edge) (s : Cut)
    (hnd : V.Nodup) (hends : ∀ e∈E,e.1∈V ∧ e.2∈V) :
    isum V (fun v => if !s v then 3*sameDegree E s v-degree E v else 0) =
      4*(B E s : Int)-(C E s : Int) := by
  have ha : A E (fun v => !s v)=B E s := rfl
  have hc : C E (fun v => !s v)=C E s := by
    unfold C
    apply List.countP_congr
    intro e he
    change ((!s e.1) != (!s e.2))=true ↔ (s e.1 != s e.2)=true
    cases s e.1 <;> cases s e.2 <;> decide
  have hsd (v : Nat) : sameDegree E (fun v => !s v) v=sameDegree E s v := by
    unfold sameDegree
    apply isum_congr
    intro e he
    unfold sameIncidence
    change (if (!s e.1) = (!s e.2) then incidence v e else 0) =
      (if s e.1=s e.2 then incidence v e else 0)
    cases s e.1 <;> cases s e.2 <;> simp
  calc
    _ = isum V (fun v => if !s v then 3*sameDegree E (fun v => !s v) v-degree E v else 0) :=
      isum_congr _ _ _ (fun v _ => by rw [hsd])
    _ = _ := by rw [left_margin_identity V E _ hnd hends,ha,hc]

theorem isum_mono (xs : List α) (f g : α → Int) (h : ∀ x∈xs,f x≤g x) :
    isum xs f≤isum xs g := by
  induction xs with
  | nil => simp [isum]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    change f x+isum xs f≤g x+isum xs g
    omega

theorem isum_indicator (xs : List α) (p : α → Bool) :
    isum xs (fun x => if p x then 1 else 0) = (xs.countP p : Int) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    change (if p x then 1 else 0)+isum xs (fun x => if p x then 1 else 0) =
      ((x::xs).countP p : Int)
    rw [List.countP_cons]
    cases p x <;> simp <;> omega

theorem demand_arithmetic (d : Int) (hd : 5≤d) :
    let p := (d+2)/3
    let q := d-p-1
    2≤p ∧ p≤q ∧ 0≤3*p-d ∧ 1≤3*q-d ∧ (q=2 → d=5) ∧ (3*q-d=1 → d=5) := by
  dsimp; omega

/-- The arithmetic obstruction after an asymmetric feasible partition is found. -/
theorem asymmetric_partition (V : List Nat) (E : List Edge) (s : Cut)
    (hnd : V.Nodup) (hends : ∀ e∈E,e.1∈V ∧ e.2∈V)
    (hA : ∀ v∈V,s v=true → 0≤3*sameDegree E s v-degree E v)
    (hB : ∀ v∈V,s v=false → 1≤3*sameDegree E s v-degree E v)
    (ha : 0<A E s) (hb : 0<B E s) (hcard : 3≤V.countP (fun v => !s v)) :
    RobustCut E ∨ (C E s=4*A E s ∧ B E s=A E s+1 ∧ V.countP (fun v => !s v)≤4) := by
  have hleft := left_margin_identity V E s hnd hends
  have hright := right_margin_identity V E s hnd hends
  have hL : 0≤isum V (fun v => if s v then 3*sameDegree E s v-degree E v else 0) := by
    calc
      0 = isum V (fun _ => 0) := (isum_zero V).symm
      _ ≤ _ := by
        apply isum_mono
        intro v hv
        cases h : s v
        · simp
        · simpa [h] using hA v hv h
  have hR : isum V (fun v => if !s v then 1 else 0) ≤
      isum V (fun v => if !s v then 3*sameDegree E s v-degree E v else 0) := by
    apply isum_mono
    intro v hv
    cases h : s v
    · simpa [h] using hB v hv h
    · simp [h]
  rw [isum_indicator] at hR
  rw [hleft] at hL
  rw [hright] at hR
  by_cases h : Robust (A E s) (B E s) (C E s)
  · exact Or.inl ⟨s,h⟩
  · right
    unfold Robust at h
    omega

/-- The exceptional high-degree graph K3 join C4 has an explicit robust cut. -/
def exceptionJoin : List Edge := [(0,1),(0,2),(1,2)] ++
  (List.range 3).flatMap (fun x => (List.range 4).map (fun y => (x,y+3))) ++
  [(3,4),(4,5),(5,6),(3,6)]
def joinCut : Cut := fun x => x==0 || x==1 || x==3

theorem exceptional_join_cut : A exceptionJoin joinCut=3 ∧ B exceptionJoin joinCut=5 ∧ C exceptionJoin joinCut=11 := by decide

theorem exceptional_join_robust : RobustCut exceptionJoin := by
  refine ⟨joinCut,?_⟩
  decide

#print axioms edge_partition
#print axioms volume_left
#print axioms volume_right
#print axioms robust_has_small_cut
#print axioms add_degree_four_vertex
#print axioms relabel_robust
#print axioms perm_robust
#print axioms normalize_robust_iff
#print axioms star_extension_all_orders
#print axioms profile_complete
#print axioms compressed_profile_count
#print axioms compressed_bad_profiles
#print axioms profile_cut_exists
#print axioms six_exception_isomorphisms
#print axioms left_margin_identity
#print axioms right_margin_identity
#print axioms demand_arithmetic
#print axioms asymmetric_partition
#print axioms exceptional_join_robust
end ConductanceReview2
