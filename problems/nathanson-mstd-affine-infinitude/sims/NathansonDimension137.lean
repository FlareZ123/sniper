import Std

namespace NathansonDimension137

-- Integer coordinate vectors, with the newest coordinate last.
def Vec : Nat → Type
  | 0 => Unit
  | n+1 => Vec n × Int

instance vecDecEq (n : Nat) : DecidableEq (Vec n) := by
  induction n with
  | zero => change DecidableEq Unit; infer_instance
  | succ n ih => change DecidableEq (Vec n × Int); letI := ih; infer_instance

def zeroV : (n : Nat) → Vec n
  | 0 => ()
  | n+1 => (zeroV n,0)

def addV : {n : Nat} → Vec n → Vec n → Vec n
  | 0,_,_ => ()
  | _+1,a,b => (addV a.1 b.1,a.2+b.2)

def negV : {n : Nat} → Vec n → Vec n
  | 0,_ => ()
  | _+1,a => (negV a.1,-a.2)

def subV {n : Nat} (a b : Vec n) : Vec n := addV a (negV b)

def dot : {n : Nat} → Vec n → Vec n → Int
  | 0,_,_ => 0
  | _+1,a,b => dot a.1 b.1+a.2*b.2

@[simp] theorem neg_negV {n : Nat} (a : Vec n) : negV (negV a)=a := by
  induction n with
  | zero => cases a; rfl
  | succ n ih => rcases a with ⟨a,t⟩; change (negV (negV a),- -t)=(a,t)
                 rw [ih,Int.neg_neg]

theorem add_commV {n : Nat} (a b : Vec n) : addV a b=addV b a := by
  induction n with
  | zero => rfl
  | succ n ih => rcases a with ⟨a,s⟩; rcases b with ⟨b,t⟩
                 change (addV a b,s+t)=(addV b a,t+s)
                 rw [ih,Int.add_comm]

@[simp] theorem add_negV {n : Nat} (a : Vec n) : addV a (negV a)=zeroV n := by
  induction n with
  | zero => rfl
  | succ n ih => rcases a with ⟨a,s⟩
                 change (addV a (negV a),s + -s)=(zeroV n,0)
                 rw [ih]; congr 1; omega

@[simp] theorem dot_zero_left {n : Nat} (a : Vec n) : dot (zeroV n) a=0 := by
  induction n with
  | zero => rfl
  | succ n ih => rcases a with ⟨a,s⟩; change dot (zeroV n) a+0*s=0
                 rw [ih]; omega

-- Finite sets are represented by lists, with exact cardinality ignoring duplicates.
def uniq [DecidableEq α] : List α → List α
  | [] => []
  | a::l => if a ∈ uniq l then uniq l else a::uniq l

@[simp] theorem mem_uniq [DecidableEq α] {a : α} {l : List α} : a ∈ uniq l ↔ a ∈ l := by
  induction l generalizing a with
  | nil => simp [uniq]
  | cons b l ih =>
    simp only [uniq]
    split <;> rename_i h
    · rw [ih] at h
      rw [ih,List.mem_cons]
      constructor
      · exact Or.inr
      · rintro (rfl | h'); assumption; assumption
    · simp [ih]

theorem nodup_uniq [DecidableEq α] (l : List α) : (uniq l).Nodup := by
  induction l with
  | nil => simp [uniq]
  | cons a l ih =>
    simp only [uniq]
    split <;> rename_i h
    · exact ih
    · exact List.nodup_cons.mpr ⟨h,ih⟩

def card [DecidableEq α] (l : List α) : Nat := (uniq l).length

theorem card_congr [DecidableEq α] {l r : List α} (h : ∀ a, a ∈ l ↔ a ∈ r) : card l=card r := by
  apply Nat.le_antisymm
  · apply (nodup_uniq l).length_le_of_subset
    intro a ha; exact mem_uniq.mpr ((h a).mp (mem_uniq.mp ha))
  · apply (nodup_uniq r).length_le_of_subset
    intro a ha; exact mem_uniq.mpr ((h a).mpr (mem_uniq.mp ha))

theorem card_cons_new [DecidableEq α] {a : α} {l : List α} (h : a ∉ l) : card (a::l)=card l+1 := by
  have hn : a ∉ uniq l := fun he => h (mem_uniq.mp he)
  simp [card,uniq,hn]

theorem nodup_map_on {l : List α} {f : α → β} (hl : l.Nodup)
    (hf : ∀ a ∈ l, ∀ b ∈ l, f a = f b → a=b) : (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    rw [List.nodup_cons] at hl
    simp only [List.map_cons,List.nodup_cons]
    constructor
    · intro h; rcases List.mem_map.mp h with ⟨b,hb,he⟩
      have hab := hf b (List.mem_cons_of_mem _ hb) a (by simp) he
      exact hl.1 (hab ▸ hb)
    · exact ih hl.2 (fun a ha b hb => hf a (List.mem_cons_of_mem _ ha) b (List.mem_cons_of_mem _ hb))

def pairs (f : α → α → β) (l : List α) : List β := l.flatMap (fun a => l.map (f a))

theorem mem_pairs {f : α → α → β} {l : List α} {x : β} :
    x ∈ pairs f l ↔ ∃ a ∈ l, ∃ b ∈ l, f a b=x := by
  simp [pairs,List.mem_flatMap,List.mem_map]

-- The exact symmetric-core criterion: A = {x} ∪ B has one more sum than difference.
structure Core {n : Nat} (B : List (Vec n)) (x : Vec n) : Prop where
  nonempty : B ≠ []
  nodup : B.Nodup
  symmetric : ∀ b ∈ B, negV b ∈ B
  noDouble : addV x x ∉ pairs addV B
  cover : ∀ b ∈ B, addV x b ∈ pairs addV B

-- Three-point layer offsets. Both signs are covered by old symmetric core.
structure Layer {n : Nat} (B : List (Vec n)) (x : Vec n) (T : List (Vec n)) : Prop where
  nodup : T.Nodup
  length : T.length=3
  topCover : ∀ t ∈ T, ∃ s ∈ T, ∃ b ∈ B, addV x t = addV s b
  botCover : ∀ t ∈ T, ∃ s ∈ T, ∃ b ∈ B, addV x (negV t) = addV (negV s) b
  noDouble : ∀ s ∈ T, ∀ t ∈ T, addV s (negV t) ≠ addV x x

def MSTD {n : Nat} (A : List (Vec n)) : Prop := card (pairs subV A) < card (pairs addV A)

theorem Core.x_not_mem {n : Nat} {B : List (Vec n)} {x : Vec n} (h : Core B x) : x ∉ B := by
  intro hx; exact h.noDouble (mem_pairs.mpr ⟨x,hx,x,hx,rfl⟩)

theorem Core.negative_cover {n : Nat} {B : List (Vec n)} {x : Vec n} (h : Core B x) :
    ∀ b ∈ B, addV b (negV x) ∈ pairs addV B := by
  intro b hb
  obtain ⟨u,hu,v,hv,he⟩ := mem_pairs.mp (h.cover (negV b) (h.symmetric b hb))
  apply mem_pairs.mpr
  refine ⟨negV u,h.symmetric u hu,negV v,h.symmetric v hv,?_⟩
  have neg_add : ∀ {m : Nat} (a b : Vec m), negV (addV a b)=addV (negV a) (negV b) := by
    intro m; induction m with
    | zero => intro a b; rfl
    | succ m ih => intro a b; rcases a with ⟨a,s⟩; rcases b with ⟨b,t⟩
                   change (negV (addV a b),-(s+t))=(addV (negV a) (negV b),-s + -t)
                   rw [ih,Int.neg_add]
  have hn := congrArg negV he
  rw [neg_add,neg_add,neg_negV,add_commV (negV x) b] at hn
  exact hn

theorem Core.sum_exact {n : Nat} {B : List (Vec n)} {x : Vec n} (h : Core B x) :
    ∀ z, z ∈ pairs addV (x::B) ↔ z ∈ (addV x x)::pairs addV B := by
  intro z; constructor
  · intro hz; obtain ⟨u,hu,v,hv,rfl⟩ := mem_pairs.mp hz
    rw [List.mem_cons] at hu hv ⊢
    rcases hu with rfl|hu <;> rcases hv with rfl|hv
    · exact Or.inl rfl
    · exact Or.inr (h.cover _ hv)
    · rw [add_commV]; exact Or.inr (h.cover _ hu)
    · exact Or.inr (mem_pairs.mpr ⟨u,hu,v,hv,rfl⟩)
  · intro hz; rw [List.mem_cons] at hz
    rcases hz with rfl|hz
    · exact mem_pairs.mpr ⟨x,by simp,x,by simp,rfl⟩
    · obtain ⟨u,hu,v,hv,rfl⟩ := mem_pairs.mp hz
      exact mem_pairs.mpr ⟨u,List.mem_cons_of_mem _ hu,v,List.mem_cons_of_mem _ hv,rfl⟩

theorem Core.diff_exact {n : Nat} {B : List (Vec n)} {x : Vec n} (h : Core B x) :
    ∀ z, z ∈ pairs subV (x::B) ↔ z ∈ pairs addV B := by
  intro z; constructor
  · intro hz; obtain ⟨u,hu,v,hv,rfl⟩ := mem_pairs.mp hz
    rw [List.mem_cons] at hu hv
    rcases hu with rfl|hu <;> rcases hv with rfl|hv
    · unfold subV; rw [add_negV]
      cases B with
      | nil => exact False.elim (h.nonempty rfl)
      | cons a l => exact mem_pairs.mpr ⟨a,by simp,negV a,h.symmetric a (by simp),add_negV a⟩
    · exact h.cover _ (h.symmetric _ hv)
    · exact h.negative_cover _ hu
    · exact mem_pairs.mpr ⟨u,hu,negV v,h.symmetric v hv,rfl⟩
  · intro hz; obtain ⟨u,hu,v,hv,rfl⟩ := mem_pairs.mp hz
    refine mem_pairs.mpr ⟨u,List.mem_cons_of_mem _ hu,negV v,List.mem_cons_of_mem _ (h.symmetric v hv),?_⟩
    simp [subV]

theorem Core.one_extra_sum {n : Nat} {B : List (Vec n)} {x : Vec n} (h : Core B x) :
    card (pairs addV (x::B)) = card (pairs subV (x::B))+1 := by
  rw [card_congr h.sum_exact,card_cons_new h.noDouble,card_congr h.diff_exact]

theorem Core.mstd {n : Nat} {B : List (Vec n)} {x : Vec n} (h : Core B x) : MSTD (x::B) := by
  unfold MSTD; rw [h.one_extra_sum]; omega

-- Extend by a new independent coordinate, using 3 points at height 1 and their negatives at -1.
def lift0 {n : Nat} (a : Vec n) : Vec (n+1) := (a,0)
def lift1 {n : Nat} (a : Vec n) : Vec (n+1) := (a,1)
def liftNeg {n : Nat} (a : Vec n) : Vec (n+1) := (negV a,-1)
def extendB {n : Nat} (B T : List (Vec n)) : List (Vec (n+1)) :=
  B.map lift0 ++ T.map lift1 ++ T.map liftNeg

theorem mem_extendB {n : Nat} {B T : List (Vec n)} {p : Vec (n+1)} :
    p ∈ extendB B T ↔ (p.2=0 ∧ p.1∈B) ∨ (p.2=1 ∧ p.1∈T) ∨ (p.2= -1 ∧ negV p.1∈T) := by
  rcases p with ⟨p,z⟩
  constructor
  · intro h; unfold extendB at h
    rcases List.mem_append.mp h with h|h
    · rcases List.mem_append.mp h with h|h
      · obtain ⟨a,ha,he⟩ := List.mem_map.mp h
        change (a,(0:Int))=(p,z) at he
        have hp := congrArg Prod.fst he; have hz := congrArg Prod.snd he
        change a=p at hp; change 0=z at hz
        exact Or.inl ⟨hz.symm,hp ▸ ha⟩
      · obtain ⟨a,ha,he⟩ := List.mem_map.mp h
        change (a,(1:Int))=(p,z) at he
        have hp := congrArg Prod.fst he; have hz := congrArg Prod.snd he
        change a=p at hp; change 1=z at hz
        exact Or.inr (Or.inl ⟨hz.symm,hp ▸ ha⟩)
    · obtain ⟨a,ha,he⟩ := List.mem_map.mp h
      change (negV a,(-1:Int))=(p,z) at he
      have hp := congrArg Prod.fst he; have hz := congrArg Prod.snd he
      change negV a=p at hp; change -1=z at hz
      exact Or.inr (Or.inr ⟨hz.symm,by rw [←hp,neg_negV]; exact ha⟩)
  · intro h; unfold extendB
    rcases h with ⟨hz,hp⟩|⟨hz,hp⟩|⟨hz,hp⟩
    · change z=0 at hz; subst z
      exact List.mem_append.mpr (Or.inl (List.mem_append.mpr (Or.inl (List.mem_map.mpr ⟨p,hp,rfl⟩))))
    · change z=1 at hz; subst z
      exact List.mem_append.mpr (Or.inl (List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨p,hp,rfl⟩))))
    · change z= -1 at hz; subst z
      exact List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨negV p,hp,by change (negV (negV p),(-1:Int))=(p,-1); rw [neg_negV]⟩))

theorem extend_nodup {n : Nat} {B T : List (Vec n)} (hB : B.Nodup) (hT : T.Nodup) :
    (extendB B T).Nodup := by
  unfold extendB
  apply List.nodup_append.mpr
  refine ⟨List.nodup_append.mpr ⟨?_,?_,?_⟩,?_,?_⟩
  · exact nodup_map_on hB (fun a _ b _ he => congrArg Prod.fst he)
  · exact nodup_map_on hT (fun a _ b _ he => congrArg Prod.fst he)
  · intro a ha b hb he
    obtain ⟨u,hu,rfl⟩ := List.mem_map.mp ha; obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hb
    have hz := congrArg Prod.snd he; change (0:Int)=1 at hz; omega
  · apply nodup_map_on hT
    intro a ha b hb he
    have hz := congrArg Prod.fst he; change negV a=negV b at hz
    have hh := congrArg negV hz; simpa using hh
  · intro a ha b hb he
    obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hb
    rcases List.mem_append.mp ha with ha|ha
    · obtain ⟨u,hu,rfl⟩ := List.mem_map.mp ha
      have hz := congrArg Prod.snd he; change (0:Int)= -1 at hz; omega
    · obtain ⟨u,hu,rfl⟩ := List.mem_map.mp ha
      have hz := congrArg Prod.snd he; change (1:Int)= -1 at hz; omega

theorem extend_length {n : Nat} {B T : List (Vec n)} (hT : T.length=3) :
    (extendB B T).length=B.length+6 := by simp [extendB,hT]

theorem extend_core {n : Nat} {B T : List (Vec n)} {x : Vec n} (hB : Core B x) (hT : Layer B x T) :
    Core (extendB B T) (lift0 x) := by
  refine ⟨?_,extend_nodup hB.nodup hT.nodup,?_,?_,?_⟩
  · intro h; have hlen := extend_length (B:=B) hT.length; rw [h] at hlen; simp at hlen
  · intro p hp; rcases p with ⟨p,z⟩
    rcases mem_extendB.mp hp with ⟨hz,hp⟩|⟨hz,hp⟩|⟨hz,hp⟩
    · apply mem_extendB.mpr; exact Or.inl ⟨by change -z=0; omega,hB.symmetric _ hp⟩
    · apply mem_extendB.mpr; exact Or.inr (Or.inr ⟨by change -z= -1; omega,by change negV (negV p)∈T; simpa⟩)
    · apply mem_extendB.mpr; exact Or.inr (Or.inl ⟨by change -z=1; omega,hp⟩)
  · intro hh
    obtain ⟨a,ha,b,hb,he⟩ := mem_pairs.mp hh
    rcases a with ⟨a,s⟩; rcases b with ⟨b,t⟩
    have hz := congrArg Prod.snd he; change s+t=0 at hz
    have hp := congrArg Prod.fst he; change addV a b=addV x x at hp
    rcases mem_extendB.mp ha with ⟨hs,ha⟩|⟨hs,ha⟩|⟨hs,ha⟩ <;>
      rcases mem_extendB.mp hb with ⟨ht,hb⟩|⟨ht,hb⟩|⟨ht,hb⟩ <;>
      change _ = _ at hs ht <;> try omega
    · exact hB.noDouble (mem_pairs.mpr ⟨a,ha,b,hb,hp⟩)
    · have h := hT.noDouble a ha (negV b) hb
      rw [neg_negV] at h; exact h hp
    · have h := hT.noDouble b hb (negV a) ha
      rw [neg_negV,add_commV b a] at h; exact h hp
  · intro p hp; rcases p with ⟨p,z⟩
    rcases mem_extendB.mp hp with ⟨hz,hp⟩|⟨hz,hp⟩|⟨hz,hp⟩
    · obtain ⟨a,ha,b,hb,he⟩ := mem_pairs.mp (hB.cover p hp)
      refine mem_pairs.mpr ⟨lift0 a,mem_extendB.mpr (Or.inl ⟨rfl,ha⟩),lift0 b,mem_extendB.mpr (Or.inl ⟨rfl,hb⟩),?_⟩
      change (addV a b,(0:Int)+0)=(addV x p,0+z)
      rw [he]; congr 1; omega
    · obtain ⟨a,ha,b,hb,he⟩ := hT.topCover p hp
      refine mem_pairs.mpr ⟨lift1 a,mem_extendB.mpr (Or.inr (Or.inl ⟨rfl,ha⟩)),lift0 b,mem_extendB.mpr (Or.inl ⟨rfl,hb⟩),?_⟩
      change (addV a b,(1:Int)+0)=(addV x p,0+z)
      rw [←he]; congr 1; omega
    · obtain ⟨a,ha,b,hb,he⟩ := hT.botCover (negV p) hp
      rw [neg_negV] at he
      refine mem_pairs.mpr ⟨liftNeg a,mem_extendB.mpr (Or.inr (Or.inr ⟨rfl,by change negV (negV a)∈T; simpa⟩)),lift0 b,mem_extendB.mpr (Or.inl ⟨rfl,hb⟩),?_⟩
      change (addV (negV a) b,(-1:Int)+0)=(addV x p,0+z)
      rw [←he]; congr 1; omega

theorem extend_layer {n : Nat} {B T : List (Vec n)} {x : Vec n} (hT : Layer B x T) :
    Layer (extendB B T) (lift0 x) (T.map lift0) := by
  refine ⟨nodup_map_on hT.nodup (fun a _ b _ he => congrArg Prod.fst he),by simp [hT.length],?_,?_,?_⟩
  · intro t ht; obtain ⟨t0,ht0,rfl⟩ := List.mem_map.mp ht
    obtain ⟨s,hs,b,hb,he⟩ := hT.topCover t0 ht0
    refine ⟨lift0 s,List.mem_map.mpr ⟨s,hs,rfl⟩,lift0 b,mem_extendB.mpr (Or.inl ⟨rfl,hb⟩),?_⟩
    change (addV x t0,(0:Int)+0)=(addV s b,0+0); rw [he]
  · intro t ht; obtain ⟨t0,ht0,rfl⟩ := List.mem_map.mp ht
    obtain ⟨s,hs,b,hb,he⟩ := hT.botCover t0 ht0
    refine ⟨lift0 s,List.mem_map.mpr ⟨s,hs,rfl⟩,lift0 b,mem_extendB.mpr (Or.inl ⟨rfl,hb⟩),?_⟩
    change (addV x (negV t0),(0:Int)+ -0)=(addV (negV s) b,-0+0); rw [he]; congr 1
  · intro s hs t ht he
    obtain ⟨s0,hs0,rfl⟩ := List.mem_map.mp hs; obtain ⟨t0,ht0,rfl⟩ := List.mem_map.mp ht
    exact hT.noDouble s0 hs0 t0 ht0 (congrArg Prod.fst he)

-- Full affine dimension: no nonzero integer linear functional is constant on A.
-- For integer vectors, this is equivalent to no nonzero rational or real linear functional,
-- by Gaussian elimination of the integer matrix of point differences.
def FullSpan {n : Nat} (A : List (Vec n)) : Prop :=
  ∀ c : Vec n, (∀ a∈A, ∀ b∈A, dot c a=dot c b) → c=zeroV n

theorem extend_span {n : Nat} {B T : List (Vec n)} {x : Vec n} (hA : FullSpan (x::B))
    (hT : T.length=3) : FullSpan (lift0 x::extendB B T) := by
  intro c hc; rcases c with ⟨c,z⟩
  have hc0 : c=zeroV n := hA c (by
    intro a ha b hb
    have lift_mem : ∀ a∈x::B, lift0 a∈lift0 x::extendB B T := by
      intro a ha; rcases List.mem_cons.mp ha with rfl|ha
      · simp
      · exact List.mem_cons_of_mem _ (mem_extendB.mpr (Or.inl ⟨rfl,ha⟩))
    have he := hc (lift0 a) (lift_mem a ha) (lift0 b) (lift_mem b hb)
    change dot c a+z*0=dot c b+z*0 at he; simpa using he)
  have ex : ∃ t, t∈T := by
    cases T with
    | nil => simp at hT
    | cons t ts => exact ⟨t,by simp⟩
  obtain ⟨t,ht⟩ := ex
  have he := hc (lift1 t) (List.mem_cons_of_mem _ (mem_extendB.mpr (Or.inr (Or.inl ⟨rfl,ht⟩)))) (lift0 x) (by simp)
  change dot c t+z*1=dot c x+z*0 at he
  rw [hc0,dot_zero_left,dot_zero_left] at he
  change (c,z)=(zeroV n,0); rw [hc0]; congr 1; omega


def v1 (x : Int) : Vec 1 := ((),x)
def v2 (x y : Int) : Vec 2 := (v1 x,y)

def B8 : List (Vec 1) := [-14,-10,-8,0,8,10,14].map v1
def x8 : Vec 1 := v1 (-6)
def T8 : List (Vec 1) := [0,8,16].map v1

theorem base8_core : Core B8 x8 := by
  refine ⟨by decide,by decide,?_,by decide,?_⟩
  · decide
  · decide

theorem base8_layer : Layer B8 x8 T8 := by
  refine ⟨by decide,by decide,?_,?_,?_⟩
  · decide
  · decide
  · decide


def B9 : List (Vec 1) := [-14,-12,-10,-4,4,10,12,14].map v1
def x9 : Vec 1 := v1 (-6)
def T9 : List (Vec 1) := [0,8,16].map v1

def B10 : List (Vec 1) := [-16,-14,-10,-8,0,8,10,14,16].map v1
def x10 : Vec 1 := v1 (-6)
def T10 : List (Vec 1) := [0,10,20].map v1

def B11 : List (Vec 2) := [v2 (-2) (-3),v2 (-2) 1,v2 (-2) 5,v2 0 (-7),v2 0 (-5),
  v2 0 5,v2 0 7,v2 2 (-5),v2 2 (-1),v2 2 3]
def x11 : Vec 2 := v2 0 (-3)
def T11 : List (Vec 2) := [v2 0 0,v2 2 0,v2 2 2]

def B12 : List (Vec 2) := [v2 (-10) 0,v2 (-8) (-4),v2 (-8) 0,v2 (-4) 4,v2 (-2) (-4),
  v2 0 0,v2 2 4,v2 4 (-4),v2 8 0,v2 8 4,v2 10 0]
def x12 : Vec 2 := v2 (-2) 0
def T12 : List (Vec 2) := [v2 0 0,v2 4 4,v2 6 4]

def B13 : List (Vec 2) := [v2 (-4) (-2),v2 (-4) 0,v2 (-4) 2,v2 (-2) (-2),v2 (-2) 4,
  v2 0 (-4),v2 0 4,v2 2 (-4),v2 2 2,v2 4 (-2),v2 4 0,v2 4 2]
def x13 : Vec 2 := v2 (-2) 0
def T13 : List (Vec 2) := [v2 0 0,v2 2 2,v2 4 2]

theorem base9_core : Core B9 x9 := by
  exact ⟨by decide,by decide,by decide,by decide,by decide⟩

theorem base9_layer : Layer B9 x9 T9 := by
  exact ⟨by decide,by decide,by decide,by decide,by decide⟩

theorem base10_core : Core B10 x10 := by
  exact ⟨by decide,by decide,by decide,by decide,by decide⟩

theorem base10_layer : Layer B10 x10 T10 := by
  exact ⟨by decide,by decide,by decide,by decide,by decide⟩

theorem base11_core : Core B11 x11 := by
  exact ⟨by decide,by decide,by decide,by decide,by decide⟩

theorem base11_layer : Layer B11 x11 T11 := by
  exact ⟨by decide,by decide,by decide,by decide,by decide⟩

theorem base12_core : Core B12 x12 := by
  exact ⟨by decide,by decide,by decide,by decide,by decide⟩

theorem base12_layer : Layer B12 x12 T12 := by
  exact ⟨by decide,by decide,by decide,by decide,by decide⟩

theorem base13_core : Core B13 x13 := by
  exact ⟨by decide,by decide,by decide,by decide,by decide⟩

theorem base13_layer : Layer B13 x13 T13 := by
  exact ⟨by decide,by decide,by decide,by decide,by decide⟩

theorem base8_span : FullSpan (x8::B8) := by
  intro c hc; rcases c with ⟨u,t⟩; cases u
  have he := hc (v1 (-14)) (by decide) (v1 (14)) (by decide)
  change 0+t*(-14)=0+t*(14) at he
  have ht : t=0 := by omega
  change ((),t)=((),0); rw [ht]

theorem base9_span : FullSpan (x9::B9) := by
  intro c hc; rcases c with ⟨u,t⟩; cases u
  have he := hc (v1 (-14)) (by decide) (v1 (14)) (by decide)
  change 0+t*(-14)=0+t*(14) at he
  have ht : t=0 := by omega
  change ((),t)=((),0); rw [ht]

theorem base10_span : FullSpan (x10::B10) := by
  intro c hc; rcases c with ⟨u,t⟩; cases u
  have he := hc (v1 (-16)) (by decide) (v1 (16)) (by decide)
  change 0+t*(-16)=0+t*(16) at he
  have ht : t=0 := by omega
  change ((),t)=((),0); rw [ht]

theorem base11_span : FullSpan (x11::B11) := by
  intro c hc; rcases c with ⟨⟨u,s⟩,t⟩; cases u
  have h1 := hc (v2 (0) (-7)) (by decide) (v2 (0) (-5)) (by decide)
  have h2 := hc (v2 (0) (-7)) (by decide) (v2 (-2) (-3)) (by decide)
  change 0+s*(0)+t*(-7)=0+s*(0)+t*(-5) at h1
  change 0+s*(0)+t*(-7)=0+s*(-2)+t*(-3) at h2
  have hs : s=0 := by omega
  have ht : t=0 := by omega
  change (((),s),t)=(((),0),0); rw [hs,ht]

theorem base12_span : FullSpan (x12::B12) := by
  intro c hc; rcases c with ⟨⟨u,s⟩,t⟩; cases u
  have h1 := hc (v2 (-10) (0)) (by decide) (v2 (10) (0)) (by decide)
  have h2 := hc (v2 (-10) (0)) (by decide) (v2 (2) (4)) (by decide)
  change 0+s*(-10)+t*(0)=0+s*(10)+t*(0) at h1
  change 0+s*(-10)+t*(0)=0+s*(2)+t*(4) at h2
  have hs : s=0 := by omega
  have ht : t=0 := by omega
  change (((),s),t)=(((),0),0); rw [hs,ht]

theorem base13_span : FullSpan (x13::B13) := by
  intro c hc; rcases c with ⟨⟨u,s⟩,t⟩; cases u
  have h1 := hc (v2 (-4) (-2)) (by decide) (v2 (-4) (0)) (by decide)
  have h2 := hc (v2 (-4) (-2)) (by decide) (v2 (4) (2)) (by decide)
  change 0+s*(-4)+t*(-2)=0+s*(-4)+t*(0) at h1
  change 0+s*(-4)+t*(-2)=0+s*(4)+t*(2) at h2
  have hs : s=0 := by omega
  have ht : t=0 := by omega
  change (((),s),t)=(((),0),0); rw [hs,ht]

-- Existence at each cardinality, with the six-point induction.
def Constructible (k d : Nat) : Prop :=
  ∃ (B : List (Vec d)) (x : Vec d) (T : List (Vec d)),
    Core B x ∧ Layer B x T ∧ B.length+1=k ∧ FullSpan (x::B)

theorem constructible_extend {k d : Nat} (h : Constructible k d) : Constructible (k+6) (d+1) := by
  obtain ⟨B,x,T,hB,hT,hk,hs⟩ := h
  exact ⟨extendB B T,lift0 x,T.map lift0,extend_core hB hT,extend_layer hT,by rw [extend_length hT.length]; omega,extend_span hs hT.length⟩

theorem all_constructible (k : Nat) (hk : 8 ≤ k) : Constructible k ((k+1)/6) := by
  by_cases hb : k ≤ 13
  · have hh : k=8 ∨ k=9 ∨ k=10 ∨ k=11 ∨ k=12 ∨ k=13 := by omega
    rcases hh with rfl|rfl|rfl|rfl|rfl|rfl
    · exact ⟨B8,x8,T8,base8_core,base8_layer,by decide,base8_span⟩
    · exact ⟨B9,x9,T9,base9_core,base9_layer,by decide,base9_span⟩
    · exact ⟨B10,x10,T10,base10_core,base10_layer,by decide,base10_span⟩
    · exact ⟨B11,x11,T11,base11_core,base11_layer,by decide,base11_span⟩
    · exact ⟨B12,x12,T12,base12_core,base12_layer,by decide,base12_span⟩
    · exact ⟨B13,x13,T13,base13_core,base13_layer,by decide,base13_span⟩
  · have h := constructible_extend (all_constructible (k-6) (by omega))
    have he : k-6+6=k := by omega
    have hd : (k-6+1)/6+1=(k+1)/6 := by omega
    rw [he,hd] at h; exact h
termination_by k

-- Exact cardinality, affine dimension and MSTD excess, for every k >= 8.
theorem dimension_lower_bound (k : Nat) (hk : 8 ≤ k) :
  ∃ A : List (Vec ((k+1)/6)), A.Nodup ∧ A.length=k ∧ FullSpan A ∧
    card (pairs addV A) = card (pairs subV A)+1 := by
  obtain ⟨B,x,T,hB,hT,hl,hs⟩ := all_constructible k hk
  exact ⟨x::B,List.nodup_cons.mpr ⟨hB.x_not_mem,hB.nodup⟩,by simp [hl],hs,hB.one_extra_sum⟩

#print axioms Core.one_extra_sum
#print axioms extend_core
#print axioms extend_layer
#print axioms extend_span
#print axioms all_constructible
#print axioms dimension_lower_bound

end NathansonDimension137
