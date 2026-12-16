import Std
namespace PeriodFive27
abbrev Letter := Fin 5
abbrev Word := List Letter
abbrev Ren := Letter × Letter × Letter × Letter × Letter

def alphabet : List Letter := [0,1,2,3,4]
theorem alphabet_complete (x : Letter) : x ∈ alphabet := by
  have h : ∀ a : Letter, a ∈ alphabet := by decide
  exact h x

def ren (p : Ren) (x : Letter) : Letter :=
  if x = 0 then p.1 else if x = 1 then p.2.1 else
  if x = 2 then p.2.2.1 else if x = 3 then p.2.2.2.1 else p.2.2.2.2

def code (f : Letter → Letter) : Ren := (f 0,f 1,f 2,f 3,f 4)
theorem ren_code (f : Letter → Letter) : ren (code f) = f := by
  funext x
  have hh : ∀ a : Letter, a=0 ∨ a=1 ∨ a=2 ∨ a=3 ∨ a=4 := by decide
  rcases hh x with rfl|rfl|rfl|rfl|rfl <;> simp [ren,code]

def Bijection (f : Letter → Letter) : Prop :=
  (∀ a b, f a = f b → a = b) ∧ (∀ b, ∃ a, f a = b)
instance (r : Ren) : Decidable (Bijection (ren r)) := by
  unfold Bijection
  infer_instance

def allRen : List Ren := alphabet.flatMap fun a => alphabet.flatMap fun b =>
  alphabet.flatMap fun c => alphabet.flatMap fun d => alphabet.map fun e => (a,b,c,d,e)
def perms : List Ren := allRen.filter fun r => decide (Bijection (ren r))
theorem allRen_complete (r : Ren) : r ∈ allRen := by
  rcases r with ⟨a,b,c,d,e⟩
  simp [allRen, alphabet_complete]
theorem mem_perms (r : Ren) : r ∈ perms ↔ Bijection (ren r) := by
  simp [perms, allRen_complete]

theorem bij_comp {f g : Letter → Letter} (hf : Bijection f) (hg : Bijection g) :
    Bijection (g ∘ f) := by
  constructor
  · intro a b h; exact hf.1 a b (hg.1 _ _ h)
  · intro c; obtain ⟨b,hb⟩ := hg.2 c; obtain ⟨a,ha⟩ := hf.2 b
    exact ⟨a,by simp [ha,hb]⟩

theorem inverse_exists {f : Letter → Letter} (hf : Bijection f) :
    ∃ g : Letter → Letter, Bijection g ∧ (∀ a, g (f a)=a) ∧ (∀ a, f (g a)=a) := by
  let g : Letter → Letter := fun a => Classical.choose (hf.2 a)
  have hfg : ∀ a, f (g a) = a := fun a => Classical.choose_spec (hf.2 a)
  have hgf : ∀ a, g (f a) = a := fun a => hf.1 _ _ (hfg (f a))
  refine ⟨g, ⟨?_,?_⟩, hgf,hfg⟩
  · intro a b h; rw [← hfg a, ← hfg b, h]
  · intro a; exact ⟨f a,hgf a⟩

def patterns : List Word := [
  [0,0], [0,1,0,1], [0,1,2,0,1,2], [0,1,2,3,0,1,2,3],
  [0,1,2,3,4,0,1,2,3,4],
  [0,1,0,2,0,1,0], [0,1,0,2,0,3,0], [0,1,0,2,0,1,3,0],
  [0,1,2,0,3,0,2,0], [0,1,0,2,3,0,1,0], [0,1,2,0,1,3,0,1],
  [0,1,2,0,3,0,1,2,0]]

def forbidden : List Word := patterns.flatMap fun p => perms.map fun r => p.map (ren r)
def Bad (w : Word) : Prop := ∃ b ∈ forbidden, b <:+: w
def Good (w : Word) : Prop := ¬ Bad w

theorem mem_forbidden (w : Word) : w ∈ forbidden ↔
    ∃ p ∈ patterns, ∃ f : Letter → Letter, Bijection f ∧ w = p.map f := by
  constructor
  · intro h
    simp only [forbidden,List.mem_flatMap,List.mem_map] at h
    obtain ⟨p,hp,r,hr,he⟩ := h
    exact ⟨p,hp,ren r,(mem_perms r).mp hr,he.symm⟩
  · rintro ⟨p,hp,f,hf,rfl⟩
    apply List.mem_flatMap.mpr
    refine ⟨p,hp,List.mem_map.mpr ⟨code f,?_,?_⟩⟩
    · apply (mem_perms _).mpr; rw [ren_code]; exact hf
    · rw [ren_code]

theorem bad_map {w : Word} {f : Letter → Letter} (hf : Bijection f) (h : Bad w) :
    Bad (w.map f) := by
  obtain ⟨b,hb,l,r,he⟩ := h
  obtain ⟨p,hp,g,hg,rfl⟩ := (mem_forbidden b).mp hb
  refine ⟨p.map (f ∘ g),(mem_forbidden _).mpr ⟨p,hp,f∘g,bij_comp hg hf,rfl⟩,
          l.map f,r.map f,?_⟩
  rw [← he]; simp [List.map_append,List.map_map]

theorem good_map {w : Word} {f : Letter → Letter} (hf : Bijection f) (h : Good w) :
    Good (w.map f) := by
  intro hb
  obtain ⟨g,hg,hgf,_⟩ := inverse_exists hf
  have hbad := bad_map hg hb
  have he : (w.map f).map g = w := by
    clear h hb hbad
    induction w with
    | nil => rfl
    | cons a t ih =>
      simp only [List.map_cons, hgf a, ih]
  exact h (he ▸ hbad)

theorem good_factor {u w : Word} (h : Good w) (huw : u <:+: w) : Good u := by
  intro hb
  obtain ⟨b,hb,hu⟩ := hb
  exact h ⟨b,hb,hu.trans huw⟩

-- A finite trie for concrete forbidden words.  No hashing or native decision.
inductive Trie where
  | empty : Trie
  | node : Bool → Trie → Trie → Trie → Trie → Trie → Trie
  deriving DecidableEq
namespace Trie

def term : Trie → Bool
  | .empty => false
  | .node b _ _ _ _ _ => b

def child : Trie → Letter → Trie
  | .empty, _ => .empty
  | .node _ a b c d e, x => if x=0 then a else if x=1 then b else if x=2 then c else if x=3 then d else e

def setTerm : Trie → Trie
  | .empty => .node true .empty .empty .empty .empty .empty
  | .node _ a b c d e => .node true a b c d e

def setChild (t : Trie) (x : Letter) (u : Trie) : Trie :=
  .node (term t) (if x=0 then u else child t 0) (if x=1 then u else child t 1)
    (if x=2 then u else child t 2) (if x=3 then u else child t 3) (if x=4 then u else child t 4)

theorem cases_letter (x : Letter) : x=0 ∨ x=1 ∨ x=2 ∨ x=3 ∨ x=4 := by
  have h : ∀ a : Letter, a=0 ∨ a=1 ∨ a=2 ∨ a=3 ∨ a=4 := by decide
  exact h x
@[simp] theorem term_setTerm (t : Trie) : term (setTerm t) = true := by cases t <;> rfl
@[simp] theorem child_setTerm (t : Trie) (x : Letter) : child (setTerm t) x = child t x := by
  cases t <;> rcases cases_letter x with rfl|rfl|rfl|rfl|rfl <;> rfl
@[simp] theorem term_setChild (t : Trie) (x : Letter) (u : Trie) : term (setChild t x u) = term t := rfl
@[simp] theorem child_setChild (t : Trie) (x y : Letter) (u : Trie) :
    child (setChild t x u) y = if x=y then u else child t y := by
  rcases cases_letter y with rfl|rfl|rfl|rfl|rfl <;> simp [setChild,child]

def insert (t : Trie) : Word → Trie
  | [] => setTerm t
  | x::xs => setChild t x (insert (child t x) xs)

def hit (t : Trie) : Word → Bool
  | [] => term t
  | x::xs => term t || hit (child t x) xs

@[simp] theorem hit_empty (w : Word) : hit .empty w = false := by
  induction w with
  | nil => rfl
  | cons a t ih => simpa [hit,term,child] using ih

theorem hit_insert (t : Trie) (p w : Word) :
    hit (insert t p) w = (p.isPrefixOf w || hit t w) := by
  induction p generalizing t w with
  | nil => cases w <;> simp [insert,hit]
  | cons a p ih =>
    cases w with
    | nil => simp [insert,hit]
    | cons b w =>
      simp only [insert,hit,term_setChild,child_setChild,List.isPrefixOf_cons_cons]
      by_cases h : a=b
      · subst b; simp [ih,Bool.or_assoc,Bool.or_comm]
      · have hb : (a==b)=false := beq_eq_false_iff_ne.mpr h
        simp [h,hb]

def build (ps : List Word) : Trie := ps.foldl insert .empty

theorem hit_fold (t : Trie) (ps : List Word) (w : Word) :
    hit (ps.foldl insert t) w = (ps.any (fun p => p.isPrefixOf w) || hit t w) := by
  induction ps generalizing t with
  | nil => rfl
  | cons p ps ih => simp [List.foldl,ih,hit_insert,Bool.or_assoc,Bool.or_comm,Bool.or_left_comm]

theorem hit_build (ps : List Word) (w : Word) :
    hit (build ps) w = ps.any (fun p => p.isPrefixOf w) := by
  simp [build,hit_fold]
end Trie

-- The concrete trie definition is replaced below by a checked literal cache.
def trie : Trie := Trie.build forbidden

def badBool : Word → Bool
  | [] => Trie.hit trie []
  | x::xs => Trie.hit trie (x::xs) || badBool xs

theorem hit_iff (w : Word) : Trie.hit trie w = true ↔ ∃ b ∈ forbidden, b <+: w := by
  simp [trie,Trie.hit_build,List.any_eq_true,List.isPrefixOf_iff_prefix]

theorem badBool_iff (w : Word) : badBool w = true ↔ Bad w := by
  induction w with
  | nil => simp [badBool,hit_iff,Bad]
  | cons x xs ih =>
    simp only [badBool,Bool.or_eq_true,hit_iff,ih]
    constructor
    · rintro (⟨b,hb,hp⟩ | ⟨b,hb,hi⟩)
      · exact ⟨b,hb,hp.isInfix⟩
      · exact ⟨b,hb,hi.trans (List.infix_append_right (l₁ := [x]) (l₂ := xs))⟩
    · rintro ⟨b,hb,l,r,he⟩
      cases l with
      | nil => left; exact ⟨b,hb,r,by simpa using he⟩
      | cons a l =>
        right; refine ⟨b,hb,l,r,?_⟩
        exact (List.cons.inj he).2

def goodBool (w : Word) : Bool := ! badBool w
theorem goodBool_iff (w : Word) : goodBool w = true ↔ Good w := by
  simp [goodBool,Good,← badBool_iff]

-- A forbidden factor created by a single insertion must contain that letter.
theorem crossing {l r : Word} {x : Letter} (hg : Good (l++r))
    (hb : Bad (l++[x]++r)) :
    ∃ b ∈ forbidden, ∃ u v : Word, b = u++[x]++v ∧ u <:+ l ∧ v <+: r := by
  obtain ⟨b,hb,hi⟩ := hb
  have hnL : ¬ b <:+: l := fun h => hg ⟨b,hb,h.trans (List.infix_append_left (l₁:=l) (l₂:=r))⟩
  have hnR : ¬ b <:+: r := fun h => hg ⟨b,hb,h.trans (List.infix_append_right (l₁:=l) (l₂:=r))⟩
  have hnonempty : b ≠ [] := by intro he; subst b; exact hnL (by simp)
  have hi' : b <:+: l ++ (x::r) := by simpa [List.append_assoc] using hi
  rcases List.infix_append_iff_ne_nil.mp hi' with h|h|⟨u,v,hu,hv,he,hs,hp⟩
  · exact False.elim (hnL h)
  · rcases List.infix_cons_iff.mp h with hp|hr
    · rcases List.prefix_cons_iff.mp hp with he|⟨v,he,hv⟩
      · exact False.elim (hnonempty he)
      · exact ⟨b,hb,[],v,by simpa using he,by simp,hv⟩
    · exact False.elim (hnR hr)
  · rcases List.prefix_cons_iff.mp hp with he'|⟨t,he',ht⟩
    · exact False.elim (hv he')
    · exact ⟨b,hb,u,t,by simpa [he',List.append_assoc] using he,hs,ht⟩

theorem gap_factor {l r u v : Word} (hu : u <:+ l) (hv : v <+: r) :
    u++v <:+: l++r := by
  obtain ⟨p,hp⟩ := hu; obtain ⟨s,hs⟩ := hv
  exact ⟨p,s,by rw [←hp,←hs]; simp [List.append_assoc]⟩

theorem gap_factor_insert {l r u v : Word} (x : Letter) (hu : u <:+ l) (hv : v <+: r) :
    u++[x]++v <:+: l++[x]++r := by
  obtain ⟨p,hp⟩ := hu; obtain ⟨s,hs⟩ := hv
  exact ⟨p,s,by rw [←hp,←hs]; simp [List.append_assoc]⟩

abbrev Near := Word × Word
-- All ways to delete one letter and retain the marked gap.
def cuts : Word → List Near
  | [] => []
  | x::xs => ([],xs)::(cuts xs).map fun n => (x::n.1,n.2)
theorem mem_cuts (u v : Word) (x : Letter) : (u,v) ∈ cuts (u++[x]++v) := by
  induction u with
  | nil => simp [cuts]
  | cons a t ih =>
    simp only [List.cons_append,cuts,List.mem_cons,List.mem_map]
    right; exact ⟨(t,v),ih,rfl⟩

def near : List Near := (patterns.flatMap cuts).filter fun n => goodBool (n.1++n.2)

theorem map_inverse (w : Word) {f g : Letter → Letter} (h : ∀ a, g (f a)=a) :
    (w.map f).map g = w := by
  induction w with
  | nil => rfl
  | cons a t ih => simp only [List.map_cons,h a,ih]

theorem near_witness {l r : Word} (hg : Good (l++r)) (x : Letter) (hb : Bad (l++[x]++r)) :
    ∃ n ∈ near, ∃ f : Letter → Letter, Bijection f ∧
      n.1.map f <:+ l ∧ n.2.map f <+: r ∧ n.1.map f ++ [x] ++ n.2.map f ∈ forbidden := by
  obtain ⟨b,hb,u,v,he,hu,hv⟩ := crossing hg hb
  obtain ⟨p,hp,f,hf,hbf⟩ := (mem_forbidden b).mp hb
  obtain ⟨g,hg',hgf,hfg⟩ := inverse_exists hf
  have hpeq : p = u.map g ++ [g x] ++ v.map g := by
    have h := congrArg (List.map g) (hbf.symm.trans he)
    simpa only [map_inverse p hgf,List.map_append,List.map_cons,List.map_nil] using h
  have hn : (u.map g,v.map g) ∈ near := by
    apply List.mem_filter.mpr
    refine ⟨List.mem_flatMap.mpr ⟨p,hp,?_⟩,?_⟩
    · rw [hpeq]; exact mem_cuts _ _ _
    · apply (goodBool_iff _).mpr
      have hh := good_map hg' (good_factor hg (gap_factor hu hv))
      simpa only [List.map_append] using hh
  refine ⟨(u.map g,v.map g),hn,f,hf,?_,?_,?_⟩
  · simpa only [map_inverse u hfg] using hu
  · simpa only [map_inverse v hfg] using hv
  · simpa only [map_inverse u hfg,map_inverse v hfg,←he] using hb

def compatible (n m : Near) (r : Ren) : Bool :=
  (m.1.map (ren r)).isSuffixOf n.1 && n.2.isPrefixOf (m.2.map (ren r))
def unionWord (n m : Near) (r : Ren) : Word := n.1 ++ m.2.map (ren r)
def pairCheck (n m : Near) (r : Ren) : Bool :=
  !compatible n m r || !goodBool (unionWord n m r) ||
    alphabet.any (fun x => goodBool (n.1++[x]++m.2.map (ren r)))

-- The finite check will be provided by a separate kernel-checked certificate.
def PairProperty : Prop := ∀ n ∈ near, ∀ m ∈ near, ∀ r ∈ perms,
  pairCheck n m r = true

theorem pair_normalized (hc : PairProperty) {n m : Near} (hn : n ∈ near) (hm : m ∈ near)
    {f g : Letter → Letter} (hf : Bijection f) (hg : Bijection g)
    (hs : m.1.map g <:+ n.1.map f) (hp : n.2.map f <+: m.2.map g)
    (hw : Good (n.1.map f ++ m.2.map g)) :
    ∃ x : Letter, Good (n.1.map f ++ [x] ++ m.2.map g) := by
  obtain ⟨j,hj,hjf,hfj⟩ := inverse_exists hf
  let r := code (j ∘ g)
  have hr : r ∈ perms := by apply (mem_perms _).mpr; unfold r; rw [ren_code]; exact bij_comp hg hj
  have hren : ren r = j ∘ g := ren_code _
  have hs' : m.1.map (ren r) <:+ n.1 := by
    have h := hs.map j
    simpa only [hren,←List.map_map,map_inverse n.1 hjf] using h
  have hp' : n.2 <+: m.2.map (ren r) := by
    have h := hp.map j
    simpa only [hren,←List.map_map,map_inverse n.2 hjf] using h
  have hcomp : compatible n m r = true := by
    simp [compatible,List.isSuffixOf_iff_suffix,List.isPrefixOf_iff_prefix,hs',hp']
  have hgood : goodBool (unionWord n m r) = true := by
    apply (goodBool_iff _).mpr
    have h := good_map hj hw
    simpa only [unionWord,hren,List.map_append,←List.map_map,map_inverse n.1 hjf] using h
  have hh := hc n hn m hm r hr
  simp only [pairCheck,hcomp,hgood,Bool.not_true,Bool.false_or,List.any_eq_true] at hh
  obtain ⟨a,_,ha⟩ := hh
  refine ⟨f a,?_⟩
  have h := good_map hf ((goodBool_iff _).mp ha)
  have hmap : (List.map (ren r) m.2).map f = m.2.map g := by
    rw [List.map_map,hren]
    congr 1; funext x; exact hfj (g x)
  simpa only [List.map_append,List.map_cons,List.map_nil,hmap] using h

theorem max_letter (f : Letter → Nat) : ∃ a : Letter, ∀ b : Letter, f b ≤ f a := by
  have pair (a b : Letter) : ∃ c : Letter, f a ≤ f c ∧ f b ≤ f c := by
    rcases Nat.le_total (f a) (f b) with h|h
    · exact ⟨b,h,Nat.le_refl _⟩
    · exact ⟨a,Nat.le_refl _,h⟩
  obtain ⟨a,ha0,ha1⟩ := pair 0 1
  obtain ⟨b,hba,hb2⟩ := pair a 2
  obtain ⟨c,hcb,hc3⟩ := pair b 3
  obtain ⟨d,hdc,hd4⟩ := pair c 4
  refine ⟨d,fun x => ?_⟩
  rcases Trie.cases_letter x with rfl|rfl|rfl|rfl|rfl <;> omega

theorem insertion_closed_of_pair (hc : PairProperty) (l r : Word) (hg : Good (l++r)) :
    ∃ x : Letter, Good (l++[x]++r) := by
  classical
  apply Classical.byContradiction
  intro hneg
  have hb (x : Letter) : Bad (l++[x]++r) :=
    Classical.byContradiction (fun h => hneg ⟨x,h⟩)
  have hex (x : Letter) : ∃ z : Near × (Letter → Letter), z.1 ∈ near ∧ Bijection z.2 ∧
      z.1.1.map z.2 <:+ l ∧ z.1.2.map z.2 <+: r ∧ z.1.1.map z.2 ++ [x] ++ z.1.2.map z.2 ∈ forbidden := by
    obtain ⟨n,hn,f,hf,hs,hp,hfor⟩ := near_witness hg x (hb x)
    exact ⟨(n,f),hn,hf,hs,hp,hfor⟩
  let z (x : Letter) := Classical.choose (hex x)
  let n (x : Letter) := (z x).1
  let f (x : Letter) := (z x).2
  have hz (x : Letter) := Classical.choose_spec (hex x)
  have hn (x : Letter) : n x ∈ near := (hz x).1
  have hf (x : Letter) : Bijection (f x) := (hz x).2.1
  have hs (x : Letter) : (n x).1.map (f x) <:+ l := (hz x).2.2.1
  have hp (x : Letter) : (n x).2.map (f x) <+: r := (hz x).2.2.2.1
  have hfor (x : Letter) : (n x).1.map (f x) ++ [x] ++ (n x).2.map (f x) ∈ forbidden := (hz x).2.2.2.2
  obtain ⟨a,ha⟩ := max_letter (fun x => ((n x).1.map (f x)).length)
  obtain ⟨b,hb'⟩ := max_letter (fun x => ((n x).2.map (f x)).length)
  have hleft (x : Letter) : (n x).1.map (f x) <:+ (n a).1.map (f a) :=
    List.suffix_of_suffix_length_le (hs x) (hs a) (ha x)
  have hright (x : Letter) : (n x).2.map (f x) <+: (n b).2.map (f b) :=
    List.prefix_of_prefix_length_le (hp x) (hp b) (hb' x)
  obtain ⟨x,hx⟩ := pair_normalized hc (hn a) (hn b) (hf a) (hf b) (hleft b) (hright a)
    (good_factor hg (gap_factor (hs a) (hp b)))
  exact hx ⟨_,hfor x,gap_factor_insert x (hleft x) (hright x)⟩

end PeriodFive27
