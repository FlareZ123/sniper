import Std

namespace SecondBoundary93

local infix:50 " ~ " => List.Perm

-- The three possible incidence patterns at the next degree boundary.
theorem incidence_cases (d a b c blocks excess : Nat)
    (hd : 4 <= d) (ha : a <= d-1) (hb : b <= d-1)
    (hblocks : blocks = 2*d-3) (hu : a+b = blocks+c+excess) :
    (c=0 /\ excess=0 /\ ((a=d-1 /\ b=d-2) \/ (a=d-2 /\ b=d-1))) \/
    (c=1 /\ excess=0 /\ a=d-1 /\ b=d-1) \/
    (c=0 /\ excess=1 /\ a=d-1 /\ b=d-1) := by omega

theorem two_defect_budget (d e t : Nat) (hd : 4 <= d)
    (he : e <= 2*d-2) (ht : 1 <= t)
    (hh : 2*d-3+t <= e) : t=1 /\ e=2*d-2 := by omega

-- A profile of the incidences of one external matched pair with six cycle
-- vertices in cyclic order.  A regular profile spends no extra incidence.
structure Profile where
  a : Nat
  b : Nat
  c : Nat
  d : Nat
  e : Nat
  f : Nat

def Profile.good (p : Profile) : Prop :=
  1 <= p.a+p.b /\ 1 <= p.b+p.c /\ 1 <= p.c+p.d /\
  1 <= p.d+p.e /\ 1 <= p.e+p.f /\ 1 <= p.f+p.a

def Profile.regular (p : Profile) : Prop :=
  p.a+p.b=1 /\ p.b+p.c=1 /\ p.c+p.d=1 /\
  p.d+p.e=1 /\ p.e+p.f=1 /\ p.f+p.a=1

def Profile.mass (p : Profile) : Nat := p.a+p.b+p.c+p.d+p.e+p.f

def Profile.add (p q : Profile) : Profile :=
  ⟨p.a+q.a,p.b+q.b,p.c+q.c,p.d+q.d,p.e+q.e,p.f+q.f⟩

def sumProfiles : List Profile -> Profile
  | [] => ⟨0,0,0,0,0,0⟩
  | p::ps => p.add (sumProfiles ps)

theorem mass_ge_three (p : Profile) (h : p.good) : 3 <= p.mass := by
  rcases h with ⟨h0,h1,h2,h3,h4,h5⟩
  unfold Profile.mass
  omega

theorem regular_of_mass_three (p : Profile) (h : p.good) (hm : p.mass=3) : p.regular := by
  rcases h with ⟨h0,h1,h2,h3,h4,h5⟩
  unfold Profile.mass at hm
  unfold Profile.regular
  omega

theorem alternating_regular (p : Profile) (h : p.regular) :
    (p.a=1 /\ p.b=0 /\ p.c=1 /\ p.d=0 /\ p.e=1 /\ p.f=0) \/
    (p.a=0 /\ p.b=1 /\ p.c=0 /\ p.d=1 /\ p.e=0 /\ p.f=1) := by
  rcases h with ⟨h0,h1,h2,h3,h4,h5⟩
  omega

theorem mass_sum_lower (ps : List Profile)
    (h : forall p, p ∈ ps -> 4 <= p.mass) : 4*ps.length <= (sumProfiles ps).mass := by
  induction ps with
  | nil => simp [sumProfiles,Profile.mass]
  | cons p ps ih =>
    have hp := h p (by simp)
    have ht := ih (fun q hq => h q (by simp [hq]))
    simp [sumProfiles,Profile.add,Profile.mass,List.length_cons] at *
    omega

-- At most three external pairs can have nonzero excess.  This formulation
-- proves existence of a regular pair without finite enumeration.
theorem regular_exists (ps : List Profile) (hlen : 4 <= ps.length)
    (hg : forall p, p ∈ ps -> p.good)
    (h0 : (sumProfiles ps).a+(sumProfiles ps).b <= ps.length+1)
    (h1 : (sumProfiles ps).b+(sumProfiles ps).c <= ps.length+1)
    (h2 : (sumProfiles ps).c+(sumProfiles ps).d <= ps.length+1)
    (h3 : (sumProfiles ps).d+(sumProfiles ps).e <= ps.length+1)
    (h4 : (sumProfiles ps).e+(sumProfiles ps).f <= ps.length+1)
    (h5 : (sumProfiles ps).f+(sumProfiles ps).a <= ps.length+1) :
    exists p, p ∈ ps /\ p.regular := by
  classical
  apply Classical.byContradiction
  intro h
  have hl := mass_sum_lower ps (fun p hp => by
    have hm := mass_ge_three p (hg p hp)
    have hn : Not p.regular := fun hr => h ⟨p,hp,hr⟩
    apply Classical.byContradiction
    intro hb
    have he : p.mass=3 := by omega
    exact hn (regular_of_mass_three p (hg p hp) he))
  unfold Profile.mass at hl
  omega

theorem three_colors (a b c : Bool)
    (ha : a=b \/ a=c) (hb : b=a \/ b=c) (hc : c=a \/ c=b) :
    a=b /\ b=c := by cases a <;> cases b <;> cases c <;> simp_all

theorem three_pair_parity (a b c : Nat)
    (h1 : a+b=1) (h2 : b+c=1) (h3 : c+a=1) : False := by omega

-- Faithful abstract model of one-defect matching classes modulo the graph
-- span. R=true means forbidden adjacency. Invariance, hit, and move follow
-- from orientation, the clean-block identity, and the Garnir exchange;
-- excess follows by summing degrees (L blocks, at most L+1 incidences).
universe u
variable {V : Type u}

def bit (b : Bool) : Nat := if b then 1 else 0

def count (R : V -> V -> Bool) (a : V) (p : V×V) : Nat :=
  bit (R a p.1)+bit (R a p.2)

def hit (R : V -> V -> Bool) (a b : V) (p : V×V) : Nat :=
  count R a p + count R b p

structure System (R : V -> V -> Bool) where
  live : V -> V -> List (V×V) -> Prop
  sym : forall a b, R a b = R b a
  edge : forall {a b M}, live a b M -> R a b=true
  good : forall {a b x y M}, live a b M -> (x,y) ∈ M -> R x y=false
  hits : forall {a b p M}, live a b M -> p ∈ M -> 1 <= hit R a b p
  flip : forall {a b M}, live a b M -> live b a M
  perm : forall {a b M N}, List.Perm M N -> live a b M -> live a b N
  turn : forall {a b x y M}, live a b ((x,y)::M) -> live a b ((y,x)::M)
  move : forall {a b x y M}, live a b ((x,y)::M) ->
    R a x=true -> R b x=false -> R a y=false -> R b y=false ->
    live a x ((b,y)::M)
  excess : forall {a b p q M}, live a b (p::q::M) ->
    2 <= hit R a b p -> hit R a b q=1

variable {R : V -> V -> Bool} (S : System R)

theorem second_hit {a b p q M} (h : S.live a b (p::q::M)) : 1 <= hit R a b q :=
  S.hits h (by simp)

theorem opposite_single_cycle {a b c p d q M}
    (h : S.live a b ((c,p)::(d,q)::M))
    (hac : R a c=true) (hbc : R b c=false) (hap : R a p=false) (hbp : R b p=false)
    (hbd : R b d=true) (had : R a d=false) (haq : R a q=false) (hbq : R b q=false)
    (hcd : R c d=false) :
    R c q=true /\ R d p=true /\ R p q=true := by
  have h1 := S.move h hac hbc hap hbp
  have hq := second_hit S h1
  have hcq : R c q=true := by
    cases e : R c q <;> simp [hit,count,bit,had,haq,hcd,e] at hq <;> simp_all
  have hdc : R d c=false := by rw [S.sym d c]; exact hcd
  have h2 := S.perm (List.Perm.swap (d,q) (c,p) M) (S.flip h)
  have h3 := S.move h2 hbd had hbq haq
  have hp := second_hit S h3
  have hdp : R d p=true := by
    cases e : R d p <;> simp [hit,count,bit,hbc,hbp,hdc,e] at hp <;> simp_all
  have h4 := S.perm (List.Perm.swap (d,q) (b,p) M) (S.flip h1)
  have h5 := S.move (S.turn h4) hcq haq hcd had
  have h6 := second_hit S h5
  have hcb : R c b=false := by rw [S.sym c b]; exact hbc
  have hqb : R q b=false := by rw [S.sym q b]; exact hbq
  have hcp : R c p=false := S.good h (by simp)
  have hqp : R q p=true := by
    cases e : R q p <;> simp [hit,count,bit,hcb,hcp,hqb,e] at h6 <;> simp_all
  exact ⟨hcq,hdp,by rw [S.sym p q]; exact hqp⟩

-- Rotate the six-cycle canonical state by one position. The two pairs in
-- the conclusion are exactly the canonical pairs at the next edge.
theorem cycle_successor {v0 v1 v2 v3 v4 v5 : V} {M : List (V×V)}
    (h : S.live v0 v1 ((v5,v3)::(v2,v4)::M))
    (h12 : R v1 v2=true) (h02 : R v0 v2=false)
    (h14 : R v1 v4=false) (h04 : R v0 v4=false) :
    S.live v1 v2 ((v0,v4)::(v3,v5)::M) := by
  have h1 := S.perm (List.Perm.swap (v2,v4) (v5,v3) M) (S.flip h)
  have h2 := S.move h1 h12 h02 h14 h04
  have h3 := S.perm (List.Perm.swap (v5,v3) (v0,v4) M) h2
  exact S.perm (List.Perm.swap (v0,v4) (v3,v5) M) (S.turn h3)

-- Moving a regular external pair f,g into the defect creates a double-hit
-- pair x,y of the remaining same-parity cycle vertices.  Thus every other
-- pair has exactly one incidence.
theorem regular_step {a b f g p q x y u v : V} {M : List (V×V)}
    (h : S.live a b ((f,g)::(p,q)::(u,v)::(x,y)::M))
    (haf : R a f=true) (hbf : R b f=false)
    (hag : R a g=false) (hbg : R b g=false)
    (hfx : R f x=true) (hfy : R f y=true) :
    S.live a f ((b,g)::(p,q)::(u,v)::(x,y)::M) /\ hit R a f (p,q)=1 := by
  have hm := S.move h haf hbf hag hbg
  have htwo : 2 <= hit R a f (x,y) := by simp [hit,count,bit,hfx,hfy] <;> omega
  have hperm : List.Perm ((b,g)::(p,q)::(u,v)::(x,y)::M)
      ((x,y)::(p,q)::(b,g)::(u,v)::M) := by
    calc
      _ ~ ((b,g)::(p,q)::(x,y)::(u,v)::M) := List.Perm.cons _ (List.Perm.cons _ (List.Perm.swap _ _ _))
      _ ~ ((b,g)::(x,y)::(p,q)::(u,v)::M) := List.Perm.cons _ (List.Perm.swap _ _ _)
      _ ~ ((x,y)::(b,g)::(p,q)::(u,v)::M) := List.Perm.swap _ _ _
      _ ~ ((x,y)::(p,q)::(b,g)::(u,v)::M) := List.Perm.cons _ (List.Perm.swap _ _ _)
  exact ⟨hm,S.excess (S.perm hperm hm) htwo⟩

-- The next move uses p, the unique f-neighbor of an external pair missed
-- by a. The same-parity double is unchanged, and the odd pair is therefore
-- hit by exactly one p-neighbor.
theorem regular_second_step {a b f g p q x y u v : V} {M : List (V×V)}
    (h : S.live a f ((b,g)::(p,q)::(u,v)::(x,y)::M))
    (hE : hit R a f (p,q)=1)
    (hfp : R f p=true)
    (hfx : R f x=true) (hfy : R f y=true)
    (hfu : R f u=false) (hfv : R f v=false) : count R p (u,v)=1 := by
  have hap : R a p=false := by cases e : R a p <;> simp_all [hit,count,bit] <;> omega
  have haq : R a q=false := by cases e : R a q <;> simp_all [hit,count,bit] <;> omega
  have hfq : R f q=false := by cases e : R f q <;> simp_all [hit,count,bit] <;> omega
  have hm := S.move (S.perm (List.Perm.swap (p,q) (b,g) ((u,v)::(x,y)::M)) (S.flip h)) hfp hap hfq haq
  have htwo : 2 <= hit R f p (x,y) := by simp [hit,count,bit,hfx,hfy] <;> omega
  have hperm : List.Perm ((a,q)::(b,g)::(u,v)::(x,y)::M)
      ((x,y)::(u,v)::(a,q)::(b,g)::M) := by
    calc
      _ ~ ((a,q)::(b,g)::(x,y)::(u,v)::M) := List.Perm.cons _ (List.Perm.cons _ (List.Perm.swap _ _ _))
      _ ~ ((a,q)::(x,y)::(b,g)::(u,v)::M) := List.Perm.cons _ (List.Perm.swap _ _ _)
      _ ~ ((x,y)::(a,q)::(b,g)::(u,v)::M) := List.Perm.swap _ _ _
      _ ~ ((x,y)::(a,q)::(u,v)::(b,g)::M) := List.Perm.cons _ (List.Perm.cons _ (List.Perm.swap _ _ _))
      _ ~ ((x,y)::(u,v)::(a,q)::(b,g)::M) := List.Perm.cons _ (List.Perm.swap _ _ _)
  have hh := S.excess (S.perm hperm hm) htwo
  simpa [hit,count,bit,hfu,hfv] using hh

-- Three actual live-state moves force the impossible three pair equations.
-- The f-neighbor p is selected from any external pair not hit by an even
-- cycle vertex. The degree/pigeonhole argument for existence is separate.
theorem regular_pair_contradiction {v0 v1 v2 v3 v4 v5 f g p q : V} {M : List (V×V)}
    (h0 : S.live v0 v1 ((f,g)::(p,q)::(v5,v3)::(v2,v4)::M))
    (h2 : S.live v2 v3 ((f,g)::(p,q)::(v1,v5)::(v4,v0)::M))
    (h4 : S.live v4 v5 ((f,g)::(p,q)::(v3,v1)::(v0,v2)::M))
    (h0f : R v0 f=true) (h2f : R v2 f=true) (h4f : R v4 f=true)
    (h1f : R v1 f=false) (h3f : R v3 f=false) (h5f : R v5 f=false)
    (h0g : R v0 g=false) (h1g : R v1 g=false) (h2g : R v2 g=false)
    (h3g : R v3 g=false) (h4g : R v4 g=false) (h5g : R v5 g=false)
    (hfp : R f p=true) : False := by
  have hf0 : R f v0=true := by rw [S.sym f v0]; exact h0f
  have hf2 : R f v2=true := by rw [S.sym f v2]; exact h2f
  have hf4 : R f v4=true := by rw [S.sym f v4]; exact h4f
  have hf1 : R f v1=false := by rw [S.sym f v1]; exact h1f
  have hf3 : R f v3=false := by rw [S.sym f v3]; exact h3f
  have hf5 : R f v5=false := by rw [S.sym f v5]; exact h5f
  obtain ⟨hm0,he0⟩ := regular_step S h0 h0f h1f h0g h1g hf2 hf4
  obtain ⟨hm2,he2⟩ := regular_step S h2 h2f h3f h2g h3g hf4 hf0
  obtain ⟨hm4,he4⟩ := regular_step S h4 h4f h5f h4g h5g hf0 hf2
  have h35 := regular_second_step S hm0 he0 hfp hf2 hf4 hf5 hf3
  have h15 := regular_second_step S hm2 he2 hfp hf4 hf0 hf1 hf5
  have h13 := regular_second_step S hm4 he4 hfp hf0 hf2 hf3 hf1
  simp [count] at h35 h15 h13
  omega

-- Degree and block arithmetic for the large-biclique deductions.
theorem no_unhit_impossible (d q hits : Nat) (hd : 4 <= d)
    (hq : q=2*d-5) (hh : q <= hits) (hdeg : hits <= d-2) : False := by omega

theorem boundary_biclique_sizes (d a b : Nat) (hd : 4 <= d)
    (ha : a <= d-1) (hb : b <= d-1) (h : a+b=2*d-3) :
    (a+1=d /\ b+1=d-1) \/ (a+1=d-1 /\ b+1=d) := by omega

#print axioms incidence_cases
#print axioms two_defect_budget
#print axioms mass_ge_three
#print axioms regular_of_mass_three
#print axioms alternating_regular
#print axioms mass_sum_lower
#print axioms regular_exists
#print axioms three_colors
#print axioms three_pair_parity
#print axioms opposite_single_cycle
#print axioms cycle_successor
#print axioms regular_step
#print axioms regular_second_step
#print axioms regular_pair_contradiction
#print axioms no_unhit_impossible
#print axioms boundary_biclique_sizes
end SecondBoundary93
