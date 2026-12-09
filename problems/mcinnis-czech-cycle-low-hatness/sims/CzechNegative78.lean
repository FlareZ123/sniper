import Std

namespace CzechNegative78

structure Slot where
  allowed : Nat → Prop
  guess : Nat → Nat → Nat

def Good (P : Nat → Prop) : Prop := ∃ x y, x ≠ y ∧ P x ∧ P y

def Rich (P : Nat → Prop) : Prop :=
  ∃ x y z, x ≠ y ∧ x ≠ z ∧ y ≠ z ∧ P x ∧ P y ∧ P z

theorem richGood {P : Nat → Prop} (h : Rich P) : Good P := by
  obtain ⟨x,y,z,hxy,hxz,hyz,hx,hy,hz⟩ := h
  exact ⟨x,y,hxy,hx,hy⟩

theorem richMono {P Q : Nat → Prop} (h : Rich P) (f : ∀ x, P x → Q x) : Rich Q := by
  obtain ⟨x,y,z,hxy,hxz,hyz,hx,hy,hz⟩ := h
  exact ⟨x,y,z,hxy,hxz,hyz,f x hx,f y hy,f z hz⟩

def firstColor (z : Nat) : List Nat → Nat
  | [] => z
  | x :: _ => x

def lastColor (l : Nat) : List Nat → Nat
  | [] => l
  | x :: xs => lastColor x xs

def FailPath : List Slot → Nat → List Nat → Nat → Prop
  | [], _, [], _ => True
  | s::ss, l, x::xs, z => s.allowed x ∧ x ≠ s.guess l (firstColor z xs) ∧ FailPath ss x xs z
  | _, _, _, _ => False

def tailFail : List Slot → Nat → Nat → Nat → (Nat → Prop) → Prop
  | [], _, _, _, _ => False
  | s::ss, l, x, z, Q => s.allowed x ∧
    match ss with
    | [] => x ≠ s.guess l z ∧ Q x
    | _::_ => ∃ y, x ≠ s.guess l y ∧ tailFail ss x y z Q

theorem tailFail_iff (r : Slot) (rs : List Slot) (l x z : Nat) (Q : Nat → Prop) :
    tailFail (r::rs) l x z Q ↔ ∃ xs, FailPath (r::rs) l (x::xs) z ∧ Q (lastColor x xs) := by
  induction rs generalizing r l x with
  | nil =>
    constructor
    · rintro ⟨ha,hg,hq⟩
      exact ⟨[], ⟨ha,hg,trivial⟩,hq⟩
    · rintro ⟨xs,h,hq⟩
      cases xs with
      | nil => exact ⟨h.1,h.2.1,hq⟩
      | cons y ys => exact False.elim h.2.2
  | cons s ss ih =>
    constructor
    · rintro ⟨ha,y,hg,ht⟩
      obtain ⟨ys,h,hq⟩ := (ih s x y).mp ht
      exact ⟨y::ys,⟨ha,hg,h⟩,hq⟩
    · rintro ⟨xs,h,hq⟩
      cases xs with
      | nil => exact False.elim h.2.2
      | cons y ys => exact ⟨h.1,y,h.2.1,(ih s x y).mpr ⟨ys,h.2.2,hq⟩⟩

theorem choosePair (f : Nat → Nat) {x y : Nat} (hxy : x ≠ y)
    {P : Nat → Prop} (h : Rich P) :
    ∃ c u v, (c=x ∨ c=y) ∧ u≠v ∧ P u ∧ P v ∧ c≠f u ∧ c≠f v := by
  obtain ⟨a,b,d,hab,had,hbd,ha,hb,hd⟩ := h
  by_cases hxa : x = f a
  · have hya : y ≠ f a := by intro e; exact hxy (hxa.trans e.symm)
    by_cases hxb : x = f b
    · exact ⟨y,a,b,Or.inr rfl,hab,ha,hb,hya,by intro e; exact hxy (hxb.trans e.symm)⟩
    · by_cases hxd : x = f d
      · exact ⟨y,a,d,Or.inr rfl,had,ha,hd,hya,by intro e; exact hxy (hxd.trans e.symm)⟩
      · exact ⟨x,b,d,Or.inl rfl,hbd,hb,hd,hxb,hxd⟩
  · by_cases hxb : x = f b
    · by_cases hxd : x = f d
      · exact ⟨y,b,d,Or.inr rfl,hbd,hb,hd,by intro e; exact hxy (hxb.trans e.symm),by intro e; exact hxy (hxd.trans e.symm)⟩
      · exact ⟨x,a,d,Or.inl rfl,had,ha,hd,hxa,hxd⟩
    · exact ⟨x,a,b,Or.inl rfl,hab,ha,hb,hxa,hxb⟩

def RichTail : List Slot → (Nat → Prop) → Prop
  | [], _ => True
  | s::ss, P => Rich (fun c => s.allowed c ∧ (ss=[] → P c)) ∧ RichTail ss P

theorem richTailTrue (rs : List Slot) (h : ∀ s ∈ rs, Rich s.allowed) : RichTail rs (fun _ => True) := by
  induction rs with
  | nil => trivial
  | cons s ss ih =>
    exact ⟨richMono (h s (by simp)) (fun _ ha => ⟨ha,fun _ => trivial⟩),ih (fun t ht => h t (by simp [ht]))⟩

theorem richTailBuild (rs : List Slot) (P : Nat → Prop)
    (h : ∀ s ∈ rs, Rich s.allowed)
    (hP : ∀ s, rs.getLast? = some s → Rich (fun x => s.allowed x ∧ P x)) : RichTail rs P := by
  induction rs with
  | nil => trivial
  | cons s ss ih =>
    cases ss with
    | nil => exact ⟨richMono (hP s rfl) (fun _ hx => ⟨hx.1,fun _ => hx.2⟩),trivial⟩
    | cons t ts =>
      exact ⟨richMono (h s (by simp)) (fun _ hx => ⟨hx,by simp⟩),
        ih (fun t ht => h t (by simp [ht])) (fun t ht => hP t (by simpa using ht))⟩

-- A two-color choice at the first interior vertex can be propagated to the last.
-- The final pair is chosen without knowing the exterior color z or final test Q.
theorem branchToEnd (r : Slot) (rs : List Slot) (l x y : Nat) (P : Nat → Prop)
    (hx : r.allowed x) (hy : r.allowed y) (hxy : x≠y)
    (h : RichTail rs P) (h0 : rs=[] → P x ∧ P y) :
    ∃ u v, u≠v ∧ P u ∧ P v ∧ ∀ z (Q : Nat → Prop), Q u → Q v →
      tailFail (r::rs) l x z Q ∨ tailFail (r::rs) l y z Q := by
  induction rs generalizing r l x y with
  | nil =>
    obtain ⟨hpx,hpy⟩ := h0 rfl
    refine ⟨x,y,hxy,hpx,hpy,?_⟩
    intro z Q qx qy
    by_cases hguess : x = r.guess l z
    · exact Or.inr ⟨hy,by intro e; exact hxy (hguess.trans e.symm),qy⟩
    · exact Or.inl ⟨hx,hguess,qx⟩
  | cons s ss ih =>
    obtain ⟨c,u,v,hc,huv,hu,hv,hcu,hcv⟩ := choosePair (r.guess l) hxy h.1
    obtain ⟨a,b,hab,hpa,hpb,hfinish⟩ := ih s c u v hu.1 hv.1 huv h.2 (fun e => ⟨hu.2 e,hv.2 e⟩)
    refine ⟨a,b,hab,hpa,hpb,?_⟩
    intro z Q qa qb
    have hcA : r.allowed c := by rcases hc with rfl|rfl <;> assumption
    have hf : tailFail (r::s::ss) l c z Q := by
      rcases hfinish z Q qa qb with h1|h2
      · exact ⟨hcA,u,hcu,h1⟩
      · exact ⟨hcA,v,hcv,h2⟩
    rcases hc with rfl|rfl
    · exact Or.inl hf
    · exact Or.inr hf

def FullFail (rs : List Slot) (b z : Nat) (L R : Nat → Nat) : Prop :=
  ∃ cs, cs≠[] ∧ FailPath rs b cs z ∧ L (firstColor z cs) ≠ b ∧ R (lastColor b cs) ≠ z

theorem fullFail_of_tail (r : Slot) (rs : List Slot) (b c z : Nat) (L R : Nat → Nat)
    (hL : L c ≠ b) (h : tailFail (r::rs) b c z (fun t => R t ≠ z)) : FullFail (r::rs) b z L R := by
  obtain ⟨xs,hf,hR⟩ := (tailFail_iff r rs b c z _).mp h
  exact ⟨c::xs,by simp,hf,hL,hR⟩

-- With a good left endpoint, at most two right exterior colors can prevent all failures.
theorem rowCoverage (r : Slot) (rs : List Slot) (b : Nat) (L R : Nat → Nat)
    (hL : Good (fun c => r.allowed c ∧ L c ≠ b))
    (h : ∀ s ∈ rs, Rich s.allowed) :
    ∃ e f, ∀ z, z≠e → z≠f → FullFail (r::rs) b z L R := by
  obtain ⟨x,y,hxy,hx,hy⟩ := hL
  obtain ⟨u,v,huv,hu,hv,hf⟩ := branchToEnd r rs b x y (fun _ => True) hx.1 hy.1 hxy (richTailTrue rs h) (by simp)
  refine ⟨R u,R v,?_⟩
  intro z he hff
  rcases hf z (fun t => R t ≠ z) (Ne.symm he) (Ne.symm hff) with ht|ht
  · exact fullFail_of_tail r rs b x z L R hx.2 ht
  · exact fullFail_of_tail r rs b y z L R hy.2 ht

-- A good left endpoint and strong right endpoint force a simultaneous failure,
-- provided they constrain distinct interior vertices (at least two slots).
theorem goodStrong (r s : Slot) (rs : List Slot) (b z : Nat) (L R : Nat → Nat)
    (hL : Good (fun c => r.allowed c ∧ L c ≠ b))
    (h : ∀ t ∈ s::rs, Rich t.allowed)
    (hR : ∀ t, (s::rs).getLast? = some t → Rich (fun c => t.allowed c ∧ R c ≠ z)) :
    FullFail (r::s::rs) b z L R := by
  obtain ⟨x,y,hxy,hx,hy⟩ := hL
  let P := fun t => R t ≠ z
  obtain ⟨u,v,huv,hu,hv,hf⟩ := branchToEnd r (s::rs) b x y P hx.1 hy.1 hxy
    (richTailBuild (s::rs) P h hR) (by simp)
  rcases hf z P hu hv with ht|ht
  · exact fullFail_of_tail r (s::rs) b x z L R hx.2 ht
  · exact fullFail_of_tail r (s::rs) b y z L R hy.2 ht

def flipSlot (s : Slot) : Slot := ⟨s.allowed, fun l r => s.guess r l⟩

theorem firstColor_append_single (z c : Nat) (cs : List Nat) :
    firstColor z (cs++[c]) = firstColor c cs := by cases cs <;> rfl

theorem lastColor_append (l : Nat) (cs ds : List Nat) :
    lastColor l (cs++ds) = lastColor (lastColor l cs) ds := by
  induction cs generalizing l with
  | nil => rfl
  | cons c cs ih => exact ih c

theorem firstColor_reverse (l : Nat) (cs : List Nat) :
    firstColor l cs.reverse = lastColor l cs := by
  induction cs generalizing l with
  | nil => rfl
  | cons c cs ih =>
    rw [List.reverse_cons,firstColor_append_single,ih]
    rfl

theorem lastColor_reverse (l : Nat) (cs : List Nat) :
    lastColor l cs.reverse = firstColor l cs := by
  rw [← firstColor_reverse, List.reverse_reverse]

theorem failPath_snoc (rs : List Slot) (s : Slot) (l c z : Nat) (cs : List Nat) :
    FailPath (rs++[s]) l (cs++[c]) z ↔
    FailPath rs l cs c ∧ s.allowed c ∧ c ≠ s.guess (lastColor l cs) z := by
  induction rs generalizing l cs with
  | nil => cases cs <;> simp [FailPath,firstColor,lastColor]
  | cons r rs ih =>
    cases cs with
    | nil =>
      change (r.allowed c ∧ c ≠ r.guess l z ∧ FailPath (rs++[s]) c [] z) ↔ False ∧ _
      cases rs <;> simp [FailPath]
    | cons d ds =>
      change (r.allowed d ∧ d ≠ r.guess l (firstColor z (ds++[c])) ∧
        FailPath (rs++[s]) d (ds++[c]) z) ↔
        (r.allowed d ∧ d ≠ r.guess l (firstColor c ds) ∧ FailPath rs d ds c) ∧
        s.allowed c ∧ c ≠ s.guess (lastColor d ds) z
      rw [firstColor_append_single,ih]
      simp only [and_assoc]

theorem failPath_reverse (rs : List Slot) (l z : Nat) (cs : List Nat)
    (h : FailPath rs l cs z) : FailPath (rs.reverse.map flipSlot) z cs.reverse l := by
  induction rs generalizing l z cs with
  | nil => cases cs <;> simp_all [FailPath]
  | cons r rs ih =>
    cases cs with
    | nil => exact False.elim h
    | cons c cs =>
      obtain ⟨ha,hg,hf⟩ := h
      rw [List.reverse_cons,List.reverse_cons,List.map_append]
      change FailPath (rs.reverse.map flipSlot ++ [flipSlot r]) z (cs.reverse++[c]) l
      rw [failPath_snoc,lastColor_reverse]
      exact ⟨ih c z cs hf,ha,hg⟩

theorem fullFail_reverse (rs : List Slot) (b z : Nat) (L R : Nat → Nat)
    (h : FullFail rs b z L R) : FullFail (rs.reverse.map flipSlot) z b R L := by
  obtain ⟨cs,hn,hf,hL,hR⟩ := h
  refine ⟨cs.reverse,?_,failPath_reverse rs b z cs hf,?_,?_⟩
  · intro e
    exact hn (List.reverse_eq_nil_iff.mp e)
  · rw [firstColor_reverse]; exact hR
  · rw [lastColor_reverse]; exact hL

theorem flipSlot_flipSlot (s : Slot) : flipSlot (flipSlot s) = s := by cases s; rfl

theorem reverse_reverse (rs : List Slot) : ((rs.reverse.map flipSlot).reverse.map flipSlot) = rs := by
  rw [← List.map_reverse,List.reverse_reverse,List.map_map]
  induction rs with
  | nil => rfl
  | cons s ss ih => simp [Function.comp_def,flipSlot_flipSlot]

theorem fullFail_reflect (rs : List Slot) (b z : Nat) (L R : Nat → Nat) :
    FullFail (rs.reverse.map flipSlot) z b R L ↔ FullFail rs b z L R := by
  constructor
  · intro h
    have hh := fullFail_reverse _ _ _ _ _ h
    rwa [reverse_reverse] at hh
  · exact fullFail_reverse rs b z L R

-- A variant of goodStrong with endpoints given by the list head and last.
theorem goodStrongList (rs : List Slot) (r s : Slot) (b z : Nat) (L R : Nat → Nat)
    (hLen : 2 ≤ rs.length) (hHead : rs.head? = some r) (hLast : rs.getLast? = some s)
    (hAll : ∀ t ∈ rs, Rich t.allowed)
    (hL : Good (fun c => r.allowed c ∧ L c ≠ b))
    (hR : Rich (fun c => s.allowed c ∧ R c ≠ z)) : FullFail rs b z L R := by
  cases rs with
  | nil => simp at hLen
  | cons t ts =>
    simp at hHead; subst t
    cases ts with
    | nil => simp at hLen
    | cons u us =>
      apply goodStrong r u us b z L R hL (fun t ht => hAll t (by simp [ht]))
      intro t ht
      have he : t=s := Option.some.inj (ht.symm.trans (by simpa using hLast))
      subst t; exact hR

theorem strongGoodList (rs : List Slot) (r s : Slot) (b z : Nat) (L R : Nat → Nat)
    (hLen : 2 ≤ rs.length) (hHead : rs.head? = some r) (hLast : rs.getLast? = some s)
    (hAll : ∀ t ∈ rs, Rich t.allowed)
    (hL : Rich (fun c => r.allowed c ∧ L c ≠ b))
    (hR : Good (fun c => s.allowed c ∧ R c ≠ z)) : FullFail rs b z L R := by
  apply (fullFail_reflect rs b z L R).mp
  apply goodStrongList (rs.reverse.map flipSlot) (flipSlot s) (flipSlot r) z b R L
  · simpa using hLen
  · simp [List.head?_reverse,hLast]
  · simp [List.getLast?_reverse,hHead]
  · intro t ht
    obtain ⟨u,hu,rfl⟩ := List.mem_map.mp ht
    exact hAll u (List.mem_reverse.mp hu)
  · exact hR
  · exact hL

theorem sharedGood (r : Slot) (b z : Nat) (L R : Nat → Nat)
    (h : Good (fun c => r.allowed c ∧ L c ≠ b ∧ R c ≠ z)) : FullFail [r] b z L R := by
  obtain ⟨x,y,hxy,hx,hy⟩ := h
  by_cases hg : x = r.guess b z
  · exact ⟨[y],by simp,⟨hy.1,by intro e; exact hxy (hg.trans e.symm),trivial⟩,hy.2.1,hy.2.2⟩
  · exact ⟨[x],by simp,⟨hx.1,hg,trivial⟩,hx.2.1,hx.2.2⟩

theorem firstColor_append (z : Nat) (xs ys : List Nat) :
    firstColor z (xs++ys) = firstColor (firstColor z ys) xs := by cases xs <;> rfl

theorem failPath_append (ps rs : List Slot) (b z : Nat) (xs ys : List Nat)
    (hp : FailPath ps b xs (firstColor z ys))
    (hr : FailPath rs (lastColor b xs) ys z) : FailPath (ps++rs) b (xs++ys) z := by
  induction ps generalizing b xs with
  | nil => cases xs with
    | nil => exact hr
    | cons x xs => exact False.elim hp
  | cons p ps ih =>
    cases xs with
    | nil => exact False.elim hp
    | cons x xs =>
      obtain ⟨ha,hg,hf⟩ := hp
      exact ⟨ha,by change x ≠ p.guess b (firstColor z (xs++ys)); rw [firstColor_append]; exact hg,ih x xs hf hr⟩

-- A prefix carries the left exterior wrong-guess condition and all local
-- interior wrong-guess conditions before its next undecided slot.
def PrefixOK (ps : List Slot) (b : Nat) (xs : List Nat) (L : Nat → Nat) (c : Nat) : Prop :=
    FailPath ps b xs c ∧ L (firstColor c xs) ≠ b

theorem fullFail_of_prefix (ps rs : List Slot) (r : Slot) (b c z : Nat)
    (xs : List Nat) (L R : Nat → Nat)
    (hp : PrefixOK ps b xs L c)
    (ht : tailFail (r::rs) (lastColor b xs) c z (fun t => R t ≠ z)) :
    FullFail (ps++r::rs) b z L R := by
  obtain ⟨ys,hf,hR⟩ := (tailFail_iff r rs (lastColor b xs) c z _).mp ht
  refine ⟨xs++c::ys,by simp,failPath_append ps (r::rs) b z xs (c::ys) hp.1 hf,?_,?_⟩
  · rw [firstColor_append]; exact hp.2
  · rw [lastColor_append]; exact hR

-- The zero-row obstruction excludes every two-branch admissible prefix,
-- not merely a two-branch choice at the first interior vertex.
theorem prefixRowCoverage (ps rs : List Slot) (r : Slot) (b : Nat)
    (xs : List Nat) (L R : Nat → Nat)
    (hP : Good (fun c => r.allowed c ∧ PrefixOK ps b xs L c))
    (h : ∀ s ∈ rs, Rich s.allowed) :
    ∃ e f, ∀ z, z≠e → z≠f → FullFail (ps++r::rs) b z L R := by
  obtain ⟨x,y,hxy,hx,hy⟩ := hP
  obtain ⟨u,v,huv,hu,hv,hf⟩ := branchToEnd r rs (lastColor b xs) x y (fun _ => True) hx.1 hy.1 hxy (richTailTrue rs h) (by simp)
  refine ⟨R u,R v,?_⟩
  intro z he hff
  rcases hf z (fun t => R t ≠ z) (Ne.symm he) (Ne.symm hff) with ht|ht
  · exact fullFail_of_prefix ps rs r b x z xs L R hx.2 ht
  · exact fullFail_of_prefix ps rs r b y z xs L R hy.2 ht

theorem richAvoidTwo {P : Nat → Prop} (h : Rich P) (e f : Nat) :
    ∃ z, P z ∧ z≠e ∧ z≠f := by
  obtain ⟨x,y,z,hxy,hxz,hyz,hx,hy,hz⟩ := h
  by_cases hxe : x=e
  · by_cases hyf : y=f
    · exact ⟨z,hz,by intro q; exact hxz (hxe.trans q.symm),by intro q; exact hyz (hyf.trans q.symm)⟩
    · exact ⟨y,hy,by intro q; exact hxy (hxe.trans q.symm),hyf⟩
  · by_cases hxf : x=f
    · by_cases hye : y=e
      · exact ⟨z,hz,by intro q; exact hyz (hye.trans q.symm),by intro q; exact hxz (hxf.trans q.symm)⟩
      · exact ⟨y,hy,hye,by intro q; exact hxy (hxf.trans q.symm)⟩
    · exact ⟨x,hx,hxe,hxf⟩

theorem zeroRowNoBranch (ps rs : List Slot) (r : Slot) (b : Nat)
    (xs : List Nat) (L R : Nat → Nat) (Z : Nat → Prop)
    (hZ : Rich Z) (h : ∀ s ∈ rs, Rich s.allowed)
    (hzero : ∀ z, Z z → ¬ FullFail (ps++r::rs) b z L R) :
    ¬ Good (fun c => r.allowed c ∧ PrefixOK ps b xs L c) := by
  intro hP
  obtain ⟨e,f,hf⟩ := prefixRowCoverage ps rs r b xs L R hP h
  obtain ⟨z,hz,he,hf'⟩ := richAvoidTwo hZ e f
  exact hzero z hz (hf z he hf')

-- Restricting the first undecided slot to admissible prefix continuations.
def prefixSlot (r : Slot) (ps : List Slot) (b : Nat) (xs : List Nat) (L : Nat → Nat) : Slot :=
    ⟨fun c => r.allowed c ∧ PrefixOK ps b xs L c, r.guess⟩

theorem prefixSplice (ps rs : List Slot) (r : Slot) (b z : Nat)
    (xs : List Nat) (L R : Nat → Nat)
    (hf : FullFail (prefixSlot r ps b xs L::rs) (lastColor b xs) z (fun _ => lastColor b xs + 1) R) :
    FullFail (ps++r::rs) b z L R := by
  obtain ⟨ys,hn,ht,_,hR⟩ := hf
  cases ys with
  | nil => exact False.elim (hn rfl)
  | cons c cs =>
    obtain ⟨ha,hg,hf⟩ := ht
    have hp : PrefixOK ps b xs L c := ha.2
    have ht' : tailFail (r::rs) (lastColor b xs) c z (fun t => R t ≠ z) :=
      (tailFail_iff r rs (lastColor b xs) c z _).mpr ⟨cs,⟨ha.1,hg,hf⟩,hR⟩
    exact fullFail_of_prefix ps rs r b c z xs L R hp ht'

-- Three admissible continuations can be joined to a good right endpoint.
-- The shared-slot case is handled separately by the actual intersection.
theorem midNoTriple (ps rs : List Slot) (r s : Slot) (b z : Nat)
    (xs : List Nat) (L R : Nat → Nat)
    (hLen : rs≠[]) (hLast : rs.getLast? = some s)
    (hAll : ∀ t ∈ rs, Rich t.allowed)
    (hR : Good (fun c => s.allowed c ∧ R c ≠ z))
    (hzero : ¬ FullFail (ps++r::rs) b z L R) :
    ¬ Rich (fun c => r.allowed c ∧ PrefixOK ps b xs L c) := by
  intro hP
  let r' := prefixSlot r ps b xs L
  let b' := lastColor b xs
  have hL : Rich (fun c => r'.allowed c ∧ (b'+1) ≠ b') :=
    richMono hP (fun _ hc => ⟨hc,by omega⟩)
  have hf : FullFail (r'::rs) b' z (fun _ => b'+1) R := by
    apply strongGoodList (r'::rs) r' s b' z (fun _ => b'+1) R
    · cases rs <;> simp_all
    · rfl
    · cases rs <;> simp_all
    · intro t ht
      rcases List.mem_cons.mp ht with rfl|ht
      · exact hP
      · exact hAll t ht
    · exact hL
    · exact hR
  exact hzero (prefixSplice ps rs r b z xs L R hf)

theorem midSharedNoGood (ps : List Slot) (r : Slot) (b z : Nat)
    (xs : List Nat) (L R : Nat → Nat)
    (hzero : ¬ FullFail (ps++[r]) b z L R) :
    ¬ Good (fun c => r.allowed c ∧ PrefixOK ps b xs L c ∧ R c ≠ z) := by
  intro hP
  let r' := prefixSlot r ps b xs L
  let b' := lastColor b xs
  obtain ⟨x,y,hxy,hx,hy⟩ := hP
  have hf : FullFail [r'] b' z (fun _ => b'+1) R :=
    sharedGood r' b' z (fun _ => b'+1) R
      ⟨x,y,hxy,⟨⟨hx.1,hx.2.1⟩,by omega,hx.2.2⟩,⟨⟨hy.1,hy.2.1⟩,by omega,hy.2.2⟩⟩
  exact hzero (prefixSplice ps [] r b z xs L R hf)

-- Removing colors guessed to one exterior value leaves at least two of
-- three candidates, except possibly for one exterior value.
theorem richAfterGuess {P : Nat → Prop} (R : Nat → Nat) (h : Rich P) :
    ∃ e, ∀ z, z≠e → Good (fun c => P c ∧ R c ≠ z) := by
  obtain ⟨x,y,t,hxy,hxt,hyt,hx,hy,ht⟩ := h
  have pair : ∀ c d, c≠d → P c → P d → ∀ z, R c≠z → R d≠z → Good (fun a => P a ∧ R a≠z) := by
    intro c d hcd hc hd z hcz hdz
    exact ⟨c,d,hcd,⟨hc,hcz⟩,⟨hd,hdz⟩⟩
  by_cases h1 : R x = R y
  · exact ⟨R x,fun z hz => pair x y hxy hx hy z (Ne.symm hz) (by rw [←h1]; exact Ne.symm hz)⟩
  by_cases h2 : R x = R t
  · exact ⟨R x,fun z hz => pair x t hxt hx ht z (Ne.symm hz) (by rw [←h2]; exact Ne.symm hz)⟩
  by_cases h3 : R y = R t
  · exact ⟨R y,fun z hz => pair y t hyt hy ht z (Ne.symm hz) (by rw [←h3]; exact Ne.symm hz)⟩
  refine ⟨R x,?_⟩
  intro z hz
  by_cases h4 : R y = z
  · exact pair x t hxt hx ht z (Ne.symm hz) (by intro h5; exact h3 (h4.trans h5.symm))
  · exact pair x y hxy hx hy z (Ne.symm hz) h4

-- A strong endpoint of a single shared slot forces all but at most one
-- exterior color: three candidates have at most one repeated right guess.
theorem sharedStrongRow (r : Slot) (b : Nat) (L R : Nat → Nat)
    (h : Rich (fun c => r.allowed c ∧ L c ≠ b)) :
    ∃ e, ∀ z, z≠e → FullFail [r] b z L R := by
  obtain ⟨e,he⟩ := richAfterGuess R h
  refine ⟨e,?_⟩
  intro z hz
  apply sharedGood
  simpa only [and_assoc] using he z hz

theorem last_mem (rs : List Slot) (s : Slot) (h : rs.getLast?=some s) : s ∈ rs := by
  obtain ⟨ps,he⟩ := List.getLast?_eq_some_iff.mp h
  simp [he]

-- Strong rows force at least three of the four right colors at every
-- length; no assumption on the right endpoint's exact inner palette size.
theorem strongRowCoverage (r : Slot) (rs : List Slot) (b : Nat) (L R : Nat → Nat)
    (hL : Rich (fun c => r.allowed c ∧ L c ≠ b))
    (hAll : ∀ t ∈ r::rs, Rich t.allowed) :
    ∃ e, ∀ z, z≠e → FullFail (r::rs) b z L R := by
  cases rs with
  | nil => exact sharedStrongRow r b L R hL
  | cons s ss =>
    let t := (s::ss).getLast (by simp)
    have ht : (r::s::ss).getLast? = some t := by simp [t,List.getLast?_eq_some_getLast]
    obtain ⟨e,he⟩ := richAfterGuess R (hAll t (last_mem _ _ ht))
    refine ⟨e,?_⟩
    intro z hz
    exact strongGoodList (r::s::ss) r t b z L R (by simp) rfl ht hAll hL (he z hz)

#print axioms tailFail_iff
#print axioms choosePair
#print axioms branchToEnd
#print axioms rowCoverage
#print axioms goodStrong
#print axioms strongGoodList
#print axioms fullFail_reflect
#print axioms sharedGood
#print axioms zeroRowNoBranch
#print axioms midNoTriple
#print axioms midSharedNoGood
#print axioms sharedStrongRow
#print axioms strongRowCoverage

end CzechNegative78
