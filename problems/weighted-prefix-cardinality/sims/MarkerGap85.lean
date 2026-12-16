import Std

namespace MarkerGap85

abbrev Word := List Bool

/-- `true` is a, `false` is b. A chunk has at least one b. -/
structure Chunk where
  left : Nat
  middle : List Nat
  right : Nat
  deriving DecidableEq, Repr

structure Packet where
  chunk : Chunk
  after : Nat
  deriving DecidableEq, Repr

structure Gap where
  rem : Nat
  marks : Nat
  deriving DecidableEq, Repr

def total (h : Nat) (g : Gap) : Nat := g.rem + h * g.marks

def inner (c : Chunk) : List Gap := c.middle.map (fun x => ⟨x,0⟩)

def decorate (r m : Nat) : List Packet → List Gap
  | [] => [⟨r,m⟩]
  | p :: ps => ⟨r+p.chunk.left,m⟩ :: inner p.chunk ++ decorate p.chunk.right p.after ps

def plain (r : Nat) : List Chunk → List Nat
  | [] => [r]
  | c :: cs => (r+c.left) :: c.middle ++ plain c.right cs

def erase (ps : List Packet) : List Chunk := ps.map Packet.chunk

def Bound (D : List Chunk) (h : Nat) : Prop :=
  ∀ c ∈ D, c.left < h ∧ c.right < h ∧ ∀ x ∈ c.middle, x < h

def Boundary (D : List Chunk) (r : Nat) : Prop :=
  ∃ x ∈ D, ∃ y ∈ D, r = x.right + y.left

def NoWrap (D : List Chunk) (h : Nat) : Prop :=
  ∀ r s, Boundary D r → Boundary D s → r ≠ s+h

def Interior (D : List Chunk) (h : Nat) (g : Gap) : Prop :=
  (g.marks=0 ∧ g.rem<h) ∨ Boundary D g.rem

inductive TailOK (D : List Chunk) (h : Nat) : List Gap → Prop
  | last (g : Gap) : g.rem < h → TailOK D h [g]
  | more (g : Gap) (gs : List Gap) : Interior D h g → TailOK D h gs → TailOK D h (g::gs)

inductive SeqOK (D : List Chunk) (h : Nat) : List Gap → Prop
  | single (g : Gap) : g.rem < h → SeqOK D h [g]
  | first (g : Gap) (gs : List Gap) : g.rem < h → TailOK D h gs → SeqOK D h (g::gs)

theorem total_mod (h : Nat) (g : Gap) : total h g % h = g.rem % h := by
  simp [total, Nat.add_mul_mod_self_left]

theorem gap_of_rem {h : Nat} (hp : 0<h) {g k : Gap}
    (hr : g.rem=k.rem) (he : total h g=total h k) : g=k := by
  have hm : h*g.marks=h*k.marks := by
    simp only [total,hr] at he
    omega
  have hm' := Nat.mul_left_cancel hp hm
  cases g; cases k; simp_all

theorem exterior_equal {h : Nat} (hp : 0<h) {g k : Gap}
    (hg : g.rem<h) (hk : k.rem<h) (he : total h g=total h k) : g=k := by
  apply gap_of_rem hp _ he
  have q := congrArg (fun x => x % h) he
  simpa only [total_mod, Nat.mod_eq_of_lt hg, Nat.mod_eq_of_lt hk] using q

theorem mod_two (h r s : Nat) (hr : r<2*h) (hs : s<2*h)
    (he : r%h=s%h) : r=s ∨ r=s+h ∨ s=r+h := by
  by_cases a : r<h <;> by_cases b : s<h
  · rw [Nat.mod_eq_of_lt a, Nat.mod_eq_of_lt b] at he
    exact Or.inl he
  · have hh : s-h<h := by omega
    rw [Nat.mod_eq_of_lt a, Nat.mod_eq_sub_mod (by omega : h≤s), Nat.mod_eq_of_lt hh] at he
    omega
  · have hh : r-h<h := by omega
    rw [Nat.mod_eq_sub_mod (by omega : h≤r), Nat.mod_eq_of_lt hh, Nat.mod_eq_of_lt b] at he
    omega
  · have hh : r-h<h := by omega
    have hh' : s-h<h := by omega
    rw [Nat.mod_eq_sub_mod (by omega : h≤r), Nat.mod_eq_sub_mod (by omega : h≤s),
      Nat.mod_eq_of_lt hh, Nat.mod_eq_of_lt hh'] at he
    omega

theorem boundary_lt {D : List Chunk} {h r : Nat} (hb : Bound D h)
    (hr : Boundary D r) : r<2*h := by
  obtain ⟨x,hx,y,hy,rfl⟩ := hr
  have hx' := (hb x hx).2.1
  have hy' := (hb y hy).1
  omega

theorem small_total {h : Nat} (_hp : 0<h) {g : Gap} (ht : total h g<h) :
    g.marks=0 ∧ g.rem<h := by
  cases g with
  | mk r m =>
    change r+h*m<h at ht
    have hm : m=0 := by
      by_cases hn : m=0
      · exact hn
      · have hm' : 1≤m := by omega
        have hh := Nat.mul_le_mul_left h hm'
        simp at hh
        omega
    subst m
    simp_all

theorem interior_equal {D : List Chunk} {h : Nat} (hp : 0<h)
    (hb : Bound D h) (hn : NoWrap D h) {g k : Gap}
    (hg : Interior D h g) (hk : Interior D h k) (he : total h g=total h k) : g=k := by
  rcases hg with ⟨hm,hr⟩ | hg
  · have ht : total h g<h := by simpa [total,hm] using hr
    rw [he] at ht
    exact exterior_equal hp hr (small_total hp ht).2 he
  rcases hk with ⟨hm,hr⟩ | hk
  · have ht : total h k<h := by simpa [total,hm] using hr
    rw [←he] at ht
    exact exterior_equal hp (small_total hp ht).2 hr he
  · have q := congrArg (fun x => x % h) he
    simp only [total_mod] at q
    rcases mod_two h g.rem k.rem (boundary_lt hb hg) (boundary_lt hb hk) q with e|e|e
    · exact gap_of_rem hp e he
    · exact (hn _ _ hg hk e).elim
    · exact (hn _ _ hk hg e).elim

theorem tail_nonempty {D : List Chunk} {h : Nat} {xs : List Gap} (hx : TailOK D h xs) : xs≠[] := by
  cases hx <;> simp

theorem tail_equal {D : List Chunk} {h : Nat} (hp : 0<h) (hb : Bound D h)
    (hn : NoWrap D h) {xs ys : List Gap} (hx : TailOK D h xs) (hy : TailOK D h ys)
    (he : xs.map (total h)=ys.map (total h)) : xs=ys := by
  induction hx generalizing ys with
  | last g hg =>
    cases hy with
    | last k hk =>
      simp at he
      rw [exterior_equal hp hg hk he]
    | more k ks hk hks =>
      simp at he
      have hz : ks=[] := he.2
      exact (tail_nonempty hks hz).elim
  | more g gs hg hgs ih =>
    cases hy with
    | last k hk =>
      simp at he
      have hz : gs=[] := he.2
      exact (tail_nonempty hgs hz).elim
    | more k ks hk hks =>
      simp at he
      rw [interior_equal hp hb hn hg hk he.1, ih hks he.2]

theorem seq_equal {D : List Chunk} {h : Nat} (hp : 0<h) (hb : Bound D h)
    (hn : NoWrap D h) {xs ys : List Gap} (hx : SeqOK D h xs) (hy : SeqOK D h ys)
    (he : xs.map (total h)=ys.map (total h)) : xs=ys := by
  cases hx with
  | single g hg =>
    cases hy with
    | single k hk =>
      simp at he
      rw [exterior_equal hp hg hk he]
    | first k ks hk hks =>
      simp at he
      have hz : ks=[] := he.2
      exact (tail_nonempty hks hz).elim
  | first g gs hg hgs =>
    cases hy with
    | single k hk =>
      simp at he
      have hz : gs=[] := he.2
      exact (tail_nonempty hgs hz).elim
    | first k ks hk hks =>
      simp at he
      rw [exterior_equal hp hg hk he.1, tail_equal hp hb hn hgs hks he.2]

theorem inner_ok {D : List Chunk} {h : Nat} (hb : Bound D h) {c : Chunk} (hc : c∈D) :
    ∀ g∈inner c, Interior D h g := by
  intro g hg
  obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hg
  exact Or.inl ⟨rfl,(hb c hc).2.2 x hx⟩

theorem tail_prepend {D : List Chunk} {h : Nat} {xs ys : List Gap}
    (hx : ∀ g∈xs, Interior D h g) (hy : TailOK D h ys) : TailOK D h (xs++ys) := by
  induction xs with
  | nil => exact hy
  | cons g gs ih =>
    exact TailOK.more g _ (hx g (by simp)) (ih (fun k hk => hx k (by simp [hk])))

def PacketsIn (D : List Chunk) (ps : List Packet) : Prop := ∀ p∈ps, p.chunk∈D

theorem tail_decorate {D : List Chunk} {h : Nat} (hb : Bound D h)
    (ps : List Packet) (prev : Chunk) (hm : Nat) (hc : prev∈D) (hs : PacketsIn D ps) :
    TailOK D h (decorate prev.right hm ps) := by
  induction ps generalizing prev hm with
  | nil => exact TailOK.last _ (hb prev hc).2.1
  | cons p ps ih =>
    have hp : p.chunk∈D := hs p (by simp)
    have hs' : PacketsIn D ps := fun x hx => hs x (by simp [hx])
    apply TailOK.more
    · exact Or.inr ⟨prev,hc,p.chunk,hp,rfl⟩
    · exact tail_prepend (inner_ok hb hp) (ih p.chunk p.after hp hs')

theorem seq_decorate {D : List Chunk} {h : Nat} (hp : 0<h) (hb : Bound D h)
    (ps : List Packet) (m : Nat) (hs : PacketsIn D ps) : SeqOK D h (decorate 0 m ps) := by
  cases ps with
  | nil => exact SeqOK.single _ hp
  | cons p ps =>
    have hc : p.chunk∈D := hs p (by simp)
    have hs' : PacketsIn D ps := fun x hx => hs x (by simp [hx])
    apply SeqOK.first
    · simpa using (hb p.chunk hc).1
    · exact tail_prepend (inner_ok hb hc) (tail_decorate hb ps p.chunk p.after hc hs')

theorem rem_decorate (r m : Nat) (ps : List Packet) :
    (decorate r m ps).map Gap.rem=plain r (erase ps) := by
  induction ps generalizing r m with
  | nil => rfl
  | cons p ps ih => simp [decorate, inner, plain, erase, List.map_map, Function.comp_def, ih]

theorem recover_packets (ps qs : List Packet) (r m n : Nat)
    (he : erase ps=erase qs) (hg : decorate r m ps=decorate r n qs) :
    m=n ∧ ps=qs := by
  induction ps generalizing qs r m n with
  | nil =>
    cases qs with
    | nil => simpa [decorate] using hg
    | cons q qs => simp [erase] at he
  | cons p ps ih =>
    cases qs with
    | nil => simp [erase] at he
    | cons q qs =>
      cases p with
      | mk c pm =>
        cases q with
        | mk d qm =>
          simp only [erase, List.map_cons, List.cons.injEq] at he
          obtain ⟨hcd,hes⟩ := he
          change c=d at hcd
          subst d
          change (⟨r+c.left,m⟩ : Gap) :: (inner c ++ decorate c.right pm ps) =
            ⟨r+c.left,n⟩ :: (inner c ++ decorate c.right qm qs) at hg
          have hhead := (List.cons.inj hg).1
          have hm := congrArg Gap.marks hhead
          have ht := (List.cons.inj hg).2
          have htail := List.append_inj_right ht rfl
          obtain ⟨hmark,hps⟩ := ih qs c.right pm qm hes htail
          exact ⟨hm,by simp [hmark,hps]⟩

def PlainUD (D : List Chunk) : Prop :=
  ∀ xs ys : List Chunk, (∀ x∈xs, x∈D) → (∀ y∈ys, y∈D) →
    plain 0 xs=plain 0 ys → xs=ys

theorem marker_gap_injective {D : List Chunk} {h : Nat} (hp : 0<h)
    (hb : Bound D h) (hn : NoWrap D h) (hu : PlainUD D)
    (ps qs : List Packet) (m n : Nat) (hs : PacketsIn D ps) (ht : PacketsIn D qs)
    (he : (decorate 0 m ps).map (total h)=(decorate 0 n qs).map (total h)) :
    m=n ∧ ps=qs := by
  have hg := seq_equal hp hb hn (seq_decorate hp hb ps m hs) (seq_decorate hp hb qs n ht) he
  have hr := congrArg (List.map Gap.rem) hg
  rw [rem_decorate, rem_decorate] at hr
  have hs' : ∀ x∈erase ps, x∈D := by
    intro x hx
    obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hx
    exact hs p hp
  have ht' : ∀ x∈erase qs, x∈D := by
    intro x hx
    obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hx
    exact ht p hp
  exact recover_packets ps qs 0 m n (hu _ _ hs' ht' hr) hg

/-- Positive endpoint differences: a large wrap must use a positive difference on both sides. -/
theorem noWrap_of_differences {D : List Chunk} {h : Nat} (hb : Bound D h)
    (hd : ∀ x∈D, ∀ y∈D, ∀ u∈D, ∀ v∈D,
      u.right<x.right → v.left<y.left →
      (x.right-u.right)+(y.left-v.left) ≠ h) : NoWrap D h := by
  intro r s hr hs he
  obtain ⟨x,hx,y,hy,rfl⟩ := hr
  obtain ⟨u,hu,v,hv,rfl⟩ := hs
  have hx' := (hb x hx).2.1
  have hy' := (hb y hy).1
  have h1 : u.right<x.right := by omega
  have h2 : v.left<y.left := by omega
  exact hd x hx y hy u hu v hv h1 h2 (by omega)

/-- Endpoint residue classes are allowed to be different on the two sides. -/
theorem noWrap_of_residue {D : List Chunk} {h g i j : Nat}
    (hg : h % g ≠ 0)
    (hc : ∀ c∈D, c.left%g=i ∧ c.right%g=j) : NoWrap D h := by
  intro r s hr hs he
  obtain ⟨x,hx,y,hy,rfl⟩ := hr
  obtain ⟨u,hu,v,hv,rfl⟩ := hs
  have hm : (x.right+y.left)%g=(u.right+v.left)%g := by
    calc
      (x.right+y.left)%g = (x.right%g+y.left%g)%g := Nat.add_mod ..
      _ = (u.right%g+v.left%g)%g := by rw [(hc x hx).2, (hc y hy).1, (hc u hu).2, (hc v hv).1]
      _ = (u.right+v.left)%g := (Nat.add_mod ..).symm
  rw [he] at hm
  have eq := Nat.mod_add_div h g
  have q := Nat.mod_add_div (u.right+v.left) g
  by_cases hz : g=0
  · subst g; simp_all
  have gg : 0<g := by omega
  have hrh := Nat.mod_lt h gg
  have hru := Nat.mod_lt (u.right+v.left) gg
  rw [Nat.add_mod] at hm
  -- A nonzero remainder shifts any residue to a different residue.
  by_cases hh : (u.right+v.left)%g+h%g<g
  · rw [Nat.mod_eq_of_lt hh] at hm
    omega
  · have hsmall : (u.right+v.left)%g+h%g-g<g := by omega
    rw [Nat.mod_eq_sub_mod (by omega : g≤(u.right+v.left)%g+h%g), Nat.mod_eq_of_lt hsmall] at hm
    omega

/-- Literal binary realization, without any assumptions on a bound or decoder. -/
def letters (c : Chunk) : Word :=
  List.replicate c.left true ++ c.middle.flatMap (fun k => false :: List.replicate k true) ++
    false :: List.replicate c.right true

def bump : List Nat → List Nat
  | [] => [1]
  | x::xs => (x+1)::xs

def runs : Word → List Nat
  | [] => [0]
  | true::xs => bump (runs xs)
  | false::xs => 0::runs xs

theorem runs_nonempty (w : Word) : runs w≠[] := by
  cases w with
  | nil => simp [runs]
  | cons a w =>
    cases a with
    | false => simp [runs]
    | true => cases hh : runs w <;> simp [runs,hh,bump]

theorem replicate_add_a (a b : Nat) :
    List.replicate (a+b) true = List.replicate a true ++ List.replicate b true := by
  induction a with
  | zero => simp
  | succ a ih => rw [Nat.succ_add, List.replicate_succ, ih, List.replicate_succ, List.cons_append]

theorem runs_a_prefix (n : Nat) (w : Word) (a : Nat) (rs : List Nat)
    (hr : runs w=a::rs) : runs (List.replicate n true ++ w)=(n+a)::rs := by
  induction n with
  | zero => simpa using hr
  | succ n ih =>
    rw [List.replicate_succ, List.cons_append, runs, ih]
    simp [bump, Nat.succ_add, Nat.add_comm]

theorem runs_b_chain (mid : List Nat) (n : Nat) (w : Word) (a : Nat) (rs : List Nat)
    (hr : runs w=a::rs) :
    runs (List.replicate n true ++ mid.flatMap (fun k => false :: List.replicate k true) ++
      false::w) = n::(mid ++ a::rs) := by
  induction mid generalizing n with
  | nil =>
    simp only [List.flatMap_nil, List.append_nil, List.nil_append]
    simpa using runs_a_prefix n (false::w) 0 (a::rs) (by simp [runs,hr])
  | cons t ts ih =>
    rw [List.flatMap_cons]
    simp only [List.cons_append, List.append_assoc]
    have he : runs (false :: (List.replicate t true ++
        ts.flatMap (fun k => false :: List.replicate k true) ++ false::w)) =
        0::t::(ts++a::rs) := by rw [runs,ih t]
    simpa [List.append_assoc] using runs_a_prefix n _ 0 (t::(ts++a::rs)) he

theorem runs_chunk (c : Chunk) (w : Word) (a : Nat) (rs : List Nat)
    (hr : runs w=a::rs) :
    runs (letters c ++ w) = c.left::(c.middle++(c.right+a)::rs) := by
  have hh := runs_a_prefix c.right w a rs hr
  simpa [letters, List.append_assoc] using
    runs_b_chain c.middle c.left (List.replicate c.right true ++ w) (c.right+a) rs hh

theorem runs_literal_plain (cs : List Chunk) (r : Nat) :
    runs (List.replicate r true ++ cs.flatMap letters)=plain r cs := by
  induction cs generalizing r with
  | nil =>
    simpa [plain] using runs_a_prefix r [] 0 [] rfl
  | cons c cs ih =>
    rw [List.flatMap_cons]
    change runs (List.replicate r true ++
      ((List.replicate c.left true ++ c.middle.flatMap (fun k => false :: List.replicate k true) ++
        false :: List.replicate c.right true) ++ cs.flatMap letters)) = plain r (c::cs)
    simp only [List.append_assoc]
    rw [←List.append_assoc (List.replicate r true) (List.replicate c.left true), ←replicate_add_a]
    have hh := ih c.right
    cases he : plain c.right cs with
    | nil => exact (runs_nonempty _ (hh.trans he)).elim
    | cons t ts =>
      rw [he] at hh
      simpa [plain, he, letters, List.append_assoc] using
        runs_b_chain c.middle (r+c.left) (List.replicate c.right true ++ cs.flatMap letters) t ts hh

def emit (rs : List Nat) : Word :=
  match rs with
  | [] => []
  | n::ns => List.replicate n true ++ ns.flatMap (fun k => false :: List.replicate k true)

theorem emit_runs (w : Word) : emit (runs w)=w := by
  induction w with
  | nil => rfl
  | cons a w ih =>
    cases hw : runs w with
    | nil => exact (runs_nonempty w hw).elim
    | cons n ns =>
      rw [hw] at ih
      cases a with
      | false => simpa [runs,hw,emit,List.flatMap_cons] using congrArg (List.cons false) ih
      | true =>
        simp only [runs,hw,bump,emit]
        rw [←Nat.succ_eq_add_one,List.replicate_succ,List.cons_append]
        exact congrArg (List.cons true) ih

theorem runs_injective {x y : Word} (h : runs x=runs y) : x=y := by
  rw [←emit_runs x, ←emit_runs y, h]

def LiteralUD (D : List Chunk) : Prop :=
  ∀ xs ys : List Chunk, (∀ x∈xs, x∈D) → (∀ y∈ys, y∈D) →
    xs.flatMap letters=ys.flatMap letters → xs=ys

theorem plainUD_of_literal {D : List Chunk} (hu : LiteralUD D) : PlainUD D := by
  intro xs ys hx hy he
  apply hu xs ys hx hy
  apply runs_injective
  have hxs := runs_literal_plain xs 0
  have hys := runs_literal_plain ys 0
  simp at hxs hys
  rw [hxs,hys]
  exact he

def packetLetters (h : Nat) (p : Packet) : Word :=
  letters p.chunk ++ List.replicate (h*p.after) true

def markedLetters (h r m : Nat) (ps : List Packet) : Word :=
  List.replicate (r+h*m) true ++ ps.flatMap (packetLetters h)

theorem runs_marked (h r m : Nat) (ps : List Packet) :
    runs (markedLetters h r m ps)=(decorate r m ps).map (total h) := by
  induction ps generalizing r m with
  | nil => simpa [markedLetters,decorate,total] using runs_a_prefix (r+h*m) [] 0 [] rfl
  | cons p ps ih =>
    have hh := ih p.chunk.right p.after
    cases he : (decorate p.chunk.right p.after ps).map (total h) with
    | nil => exact (runs_nonempty _ (hh.trans he)).elim
    | cons t ts =>
      rw [he] at hh
      have hword : markedLetters h r m (p::ps) =
          List.replicate (r+h*m+p.chunk.left) true ++
          p.chunk.middle.flatMap (fun k => false :: List.replicate k true) ++
          false :: markedLetters h p.chunk.right p.after ps := by
        simp only [markedLetters, List.flatMap_cons, packetLetters, letters,
          replicate_add_a, List.append_assoc, List.cons_append]
      rw [hword, runs_b_chain p.chunk.middle (r+h*m+p.chunk.left) _ t ts hh]
      simp only [decorate,List.map_cons,List.map_append,inner,List.map_map,Function.comp_def,he,total,
        Nat.mul_zero,Nat.add_zero]
      congr 1
      · omega
      · simp

/-- Main literal theorem on arbitrary normalized marked factorizations. -/
theorem marker_literal_injective {D : List Chunk} {h : Nat} (hp : 0<h)
    (hb : Bound D h) (hn : NoWrap D h) (hu : LiteralUD D)
    (ps qs : List Packet) (m n : Nat) (hs : PacketsIn D ps) (ht : PacketsIn D qs)
    (he : markedLetters h 0 m ps=markedLetters h 0 n qs) :
    m=n ∧ ps=qs := by
  have hg := congrArg runs he
  rw [runs_marked,runs_marked] at hg
  exact marker_gap_injective hp hb hn (plainUD_of_literal hu) ps qs m n hs ht hg

inductive Atom where
  | marker
  | code (c : Chunk)
  deriving DecidableEq, Repr

def atomLetters (h : Nat) : Atom → Word
  | .marker => List.replicate h true
  | .code c => letters c

def atomList (m : Nat) (ps : List Packet) : List Atom :=
  List.replicate m Atom.marker ++ ps.flatMap
    (fun p => Atom.code p.chunk :: List.replicate p.after Atom.marker)

def normalize : List Atom → Nat × List Packet
  | [] => (0,[])
  | .marker::xs => let (m,ps) := normalize xs; (m+1,ps)
  | .code c::xs => let (m,ps) := normalize xs; (0,⟨c,m⟩::ps)

theorem atom_normalize (xs : List Atom) :
    atomList (normalize xs).1 (normalize xs).2=xs := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    cases he : normalize xs with
    | mk m ps =>
      rw [he] at ih
      cases a with
      | marker =>
        simp only [normalize,he,atomList,List.replicate_succ,List.cons_append] at *
        rw [ih]
      | code c =>
        simp only [normalize,he,atomList,List.replicate_zero,List.nil_append,
          List.flatMap_cons,List.cons_append] at *
        rw [←ih]

def AtomsIn (D : List Chunk) (xs : List Atom) : Prop :=
  ∀ c, Atom.code c ∈ xs → c∈D

theorem normalized_in {D : List Chunk} (xs : List Atom) (hx : AtomsIn D xs) :
    PacketsIn D (normalize xs).2 := by
  induction xs with
  | nil => intro p hp; simp [normalize] at hp
  | cons a xs ih =>
    have hx' : AtomsIn D xs := fun c hc => hx c (by simp [hc])
    have hp := ih hx'
    cases he : normalize xs with
    | mk m ps =>
      rw [he] at hp
      cases a with
      | marker => simpa [normalize,he] using hp
      | code c =>
        intro p hmem
        simp [normalize,he] at hmem
        rcases hmem with e|e
        · subst p; exact hx c (by simp)
        · exact hp p e

theorem flat_markers (h m : Nat) :
    (List.replicate m Atom.marker).flatMap (atomLetters h)=List.replicate (h*m) true := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [List.replicate_succ,List.flatMap_cons,ih]
    simp only [atomLetters, Nat.mul_succ, Nat.add_comm (h*m) h, replicate_add_a]

theorem atoms_marked (h m : Nat) (ps : List Packet) :
    (atomList m ps).flatMap (atomLetters h)=markedLetters h 0 m ps := by
  unfold atomList markedLetters
  simp only [List.flatMap_append,flat_markers,Nat.zero_add]
  congr 1
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    simp [List.flatMap_cons,List.flatMap_append,atomLetters,flat_markers,packetLetters,ih]

/-- Full literal codeword-list statement: no assumed decoder or bounded ambiguity length. -/
theorem augmented_literalUD {D : List Chunk} {h : Nat} (hp : 0<h)
    (hb : Bound D h) (hn : NoWrap D h) (hu : LiteralUD D)
    (xs ys : List Atom) (hx : AtomsIn D xs) (hy : AtomsIn D ys)
    (he : xs.flatMap (atomLetters h)=ys.flatMap (atomLetters h)) : xs=ys := by
  have hxs := atom_normalize xs
  have hys := atom_normalize ys
  have he' : markedLetters h 0 (normalize xs).1 (normalize xs).2 =
      markedLetters h 0 (normalize ys).1 (normalize ys).2 := by
    rw [←atoms_marked,←atoms_marked,hxs,hys]
    exact he
  obtain ⟨hm,hps⟩ := marker_literal_injective hp hb hn hu _ _ _ _
    (normalized_in xs hx) (normalized_in ys hy) he'
  rw [←hxs,←hys,hm,hps]

/-- Integer residual consequence of p^(j+1) slack at p=2/3. -/
theorem residue_slack_stock (j R : Nat) (hj : 0<j) (hr : 2^(j+1)≤3*R) :
    2^(j-1)≤R := by
  have he : j+1=(j-1)+2 := by omega
  rw [he,Nat.pow_add] at hr
  simp at hr
  omega

theorem marker_cost_seven (d c : Nat) (hd : d≤2) (hc : 0<c) :
    max (2^d) (2^(d+1)-c)≤7 := by
  have he : d=0 ∨ d=1 ∨ d=2 := by omega
  rcases he with h|h|h <;> subst d <;> simp <;> omega

#print axioms residue_slack_stock
#print axioms marker_cost_seven
#print axioms noWrap_of_differences
#print axioms noWrap_of_residue
#print axioms marker_gap_injective
#print axioms runs_marked
#print axioms plainUD_of_literal
#print axioms marker_literal_injective
#print axioms augmented_literalUD

end MarkerGap85
