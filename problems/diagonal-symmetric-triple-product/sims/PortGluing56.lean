import Std

/-! Abstract unbounded-order block-gluing theorem. The concrete finite
port-word certificate supplies the local admissibility assumptions. -/
namespace PortGluing56

inductive Kind where | good | small | full deriving DecidableEq
structure Atom where
  size : Nat
  rank : Nat
  kind : Kind
  size_pos : 0 < size
  rank_le : rank ≤ size
  small_info : kind = .small → 1 ≤ rank ∧ rank < size ∧ size ≤ 4
  full_info : kind = .full → rank = size ∧ 3 ≤ size

def Good (a : Atom) : Prop := a.kind = .good
def Bad (a : Atom) : Prop := a.kind ≠ .good
def Full (a : Atom) : Prop := a.kind = .full

def total (f : Atom → Nat) : List Atom → Nat
  | [] => 0
  | a :: l => f a + total f l
abbrev sz := total Atom.size
abbrev rk := total Atom.rank
def Mixed (l : List Atom) : Prop := 2 ≤ rk l ∧ rk l < sz l

def All (P : Atom → Prop) (l : List Atom) : Prop := ∀ a, a ∈ l → P a

theorem total_append (f : Atom → Nat) (l k : List Atom) :
    total f (l ++ k) = total f l + total f k := by
  induction l with
  | nil => simp [total]
  | cons a l ih => simp only [List.cons_append,total,ih]; omega

theorem total_perm (f : Atom → Nat) {l k : List Atom} (p : l.Perm k) :
    total f l = total f k := by
  induction p with
  | nil => rfl
  | cons a p ih => simp only [total,ih]
  | swap a b l => simp only [total]; omega
  | trans p q hp hq => omega

theorem all_perm {P : Atom → Prop} {l k : List Atom} (p : l.Perm k)
    (h : All P l) : All P k := fun a ha => h a (p.mem_iff.mpr ha)

theorem pull_front {a : Atom} {l : List Atom} (h : a ∈ l) :
    ∃ k, l.Perm (a :: k) := by
  induction l with
  | nil => simp at h
  | cons b l ih =>
    rcases List.mem_cons.mp h with h | h
    · subst b; exact ⟨l,List.Perm.refl _⟩
    · obtain ⟨k,p⟩ := ih h
      exact ⟨b::k,(p.cons b).trans (List.Perm.swap a b k)⟩

theorem total_eq_of_all {f g : Atom → Nat} {l : List Atom}
    (h : All (fun a => f a = g a) l) : total f l = total g l := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    have ha := h a (by simp)
    have hl := ih (fun b hb => h b (by simp [hb]))
    simp only [total,ha,hl]

theorem exists_diff_of_total_ne {f g : Atom → Nat} {l : List Atom}
    (h : total f l ≠ total g l) : ∃ a, a ∈ l ∧ f a ≠ g a := by
  classical
  by_cases he : ∃ a, a ∈ l ∧ f a ≠ g a
  · exact he
  · exfalso
    apply h
    apply total_eq_of_all
    intro a ha
    by_cases hfg : f a = g a
    · exact hfg
    · exact False.elim (he ⟨a,ha,hfg⟩)

theorem total_zero (l : List Atom) : total (fun _ => 0) l = 0 := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [total,ih]

-- A small prefix is exactly one bad atom and a growing list of good atoms,
-- beginning with a mixed pair and remaining below size six.
inductive Prefix (b : Atom) : List Atom → Prop where
  | initial (g : Atom) : Bad b → Good g → Mixed [b,g] → sz [b,g] < 6 → Prefix b [g]
  | extend {l : List Atom} (g : Atom) : Prefix b l → Good g →
      sz (b :: (l ++ [g])) < 6 → Prefix b (l ++ [g])

theorem prefix_small {b : Atom} {l : List Atom} (h : Prefix b l) : sz (b::l) < 6 := by
  cases h with
  | initial _ _ _ _ hs => exact hs
  | extend _ _ _ hs => exact hs

structure Local (A : List Atom → Prop) : Prop where
  nil : A []
  append : ∀ {l k}, A l → A k → A (l ++ k)
  perm : ∀ {l k}, l.Perm k → A l → A k
  good : ∀ g, Good g → A [g]
  pairBad : ∀ b c, Bad b → Bad c → A [b,c]
  tripleSmall : ∀ b c d, b.kind = .small → Bad c → Bad d → A [b,c,d]
  pairLarge : ∀ b g, Bad b → Good g → Mixed [b,g] → 6 ≤ sz [b,g] → A [b,g]
  growLarge : ∀ b l g, Prefix b l → Good g → 6 ≤ sz (b::(l++[g])) → A (b::(l++[g]))
  growFull : ∀ b l c d, Prefix b l → Full c → Full d → A ((b::l)++[c,d])

theorem good_list {A : List Atom → Prop} (L : Local A) (gs : List Atom)
    (hg : All Good gs) : A gs := by
  induction gs with
  | nil => exact L.nil
  | cons g gs ih =>
    have h1 := L.good g (hg g (by simp))
    have h2 := ih (fun a ha => hg a (by simp [ha]))
    exact L.append h1 h2

theorem even_bad_list {A : List Atom → Prop} (L : Local A) (bs : List Atom)
    (hb : All Bad bs) (he : bs.length % 2 = 0) : A bs := by
  match bs with
  | [] => exact L.nil
  | [b] => simp at he
  | b::c::rest =>
    have h1 := L.pairBad b c (hb b (by simp)) (hb c (by simp))
    have hr : rest.length % 2 = 0 := by simp at he; omega
    have h2 := even_bad_list L rest (fun a ha => hb a (by simp [ha])) hr
    exact L.append h1 h2
termination_by bs.length

theorem grow {A : List Atom → Prop} (L : Local A) (b : Atom)
    (l rest : List Atom) (hp : Prefix b l) (hg : All Good rest) :
    A (b :: (l ++ rest)) ∨ Prefix b (l ++ rest) := by
  induction rest generalizing l with
  | nil => exact Or.inr (by simpa using hp)
  | cons g rest ih =>
    have hgood := hg g (by simp)
    have hr : All Good rest := fun a ha => hg a (by simp [ha])
    by_cases hlarge : 6 ≤ sz (b::(l++[g]))
    · left
      have hx := L.growLarge b l g hp hgood hlarge
      have hy := good_list L rest hr
      simpa [List.append_assoc] using L.append hx hy
    · have hp' := Prefix.extend g hp hgood (by omega)
      simpa [List.append_assoc] using ih (l++[g]) hp' hr

-- The good buffer is used until size six. If the entire buffer is still
-- small, two of the remaining full bad atoms may be absorbed instead.
theorem one_bad_buffer {A : List Atom → Prop} (L : Local A)
    (b g : Atom) (gs fs : List Atom)
    (hb : Bad b) (hg : Good g) (hgs : All Good gs)
    (hfs : All Full fs) (he : fs.length % 2 = 0)
    (hm : Mixed [b,g]) (hsize : 6 ≤ sz ((b::g::gs)++fs)) :
    A ((b::g::gs)++fs) := by
  have hfb : All Bad fs := by
    intro a ha h
    have h' := hfs a ha
    unfold Full at h'
    rw [h] at h'
    cases h'
  by_cases hlarge : 6 ≤ sz [b,g]
  · have h1 := L.pairLarge b g hb hg hm hlarge
    have h2 := good_list L gs hgs
    have h3 := even_bad_list L fs hfb he
    exact L.append (L.append h1 h2) h3
  · have hp := Prefix.initial g hb hg hm (by omega)
    have h := grow L b [g] gs hp hgs
    simp only [List.singleton_append] at h
    rcases h with ha | hs
    · exact L.append ha (even_bad_list L fs hfb he)
    · have hs' := prefix_small hs
      cases fs with
      | nil => simp at hsize; omega
      | cons c fs =>
        cases fs with
        | nil => simp at he
        | cons d fs =>
          have h1 := L.growFull b (g::gs) c d hs (hfs c (by simp)) (hfs d (by simp))
          have he' : fs.length % 2 = 0 := by simp at he; omega
          have h2 := even_bad_list L fs (fun a ha => hfb a (by simp [ha])) he'
          simpa [List.append_assoc] using L.append h1 h2

theorem mixed_small_pair (b g : Atom) (hb : b.kind = .small)
    (h : 2 ≤ b.rank + g.rank) : Mixed [b,g] := by
  obtain ⟨_,hlt,_⟩ := b.small_info hb
  have hg := g.rank_le
  unfold Mixed
  simp only [total]
  omega

theorem mixed_full_pair (b g : Atom) (hb : Full b) (hg : g.rank < g.size) :
    Mixed [b,g] := by
  obtain ⟨hr,hs⟩ := b.full_info hb
  unfold Mixed
  simp only [total]
  omega

-- If there is exactly one small bad atom, a suitable good atom exists.
-- The mixed rank of the entire group and size >= 6 are essential here.
theorem single_small {A : List Atom → Prop} (L : Local A) (b : Atom)
    (gs : List Atom) (hb : b.kind = .small) (hgs : All Good gs)
    (hm : Mixed (b::gs)) (hsize : 6 ≤ sz (b::gs)) : A (b::gs) := by
  obtain ⟨hpos,hlt,hsmall⟩ := b.small_info hb
  have hbad : Bad b := by simp [Bad,hb]
  have he : ∃ g, g ∈ gs ∧ 2 ≤ b.rank + g.rank := by
    by_cases hr : 2 ≤ b.rank
    · cases gs with
      | nil => simp [total] at hsize; omega
      | cons g gs => exact ⟨g,by simp,by omega⟩
    · have hrs : rk gs ≠ total (fun _ => 0) gs := by
        have hz := total_zero gs
        simp only [Mixed,rk,sz,total] at hm
        change total Atom.rank gs ≠ total (fun _ => 0) gs
        omega
      obtain ⟨g,hg,hne⟩ := exists_diff_of_total_ne hrs
      exact ⟨g,hg,by omega⟩
  obtain ⟨g,hg,hr⟩ := he
  obtain ⟨rest,p⟩ := pull_front hg
  have hp := p.cons b
  have hs : 6 ≤ sz (b::g::rest) := by
    change 6 ≤ total Atom.size (b::g::rest)
    rw [← total_perm Atom.size hp]
    exact hsize
  have hgr : All Good (g::rest) := all_perm p hgs
  have ha := one_bad_buffer L b g rest [] hbad (hgs g hg)
    (fun a ha => hgr a (by simp [ha])) (by simp [All]) (by decide)
    (mixed_small_pair b g hb hr) (by simpa using hs)
  exact L.perm hp.symm (by simpa using ha)

-- With an odd number of full bad atoms, some good atom has a noncrossing
-- point, because the total rank is strictly below the total size.
theorem odd_full {A : List Atom → Prop} (L : Local A) (b : Atom)
    (fs gs : List Atom) (hb : Full b) (hfs : All Full fs)
    (he : fs.length % 2 = 0) (hgs : All Good gs)
    (hm : Mixed ((b::fs)++gs)) (hsize : 6 ≤ sz ((b::fs)++gs)) :
    A ((b::fs)++gs) := by
  have hbad : Bad b := by
    unfold Bad Full at *
    rw [hb]
    decide
  have hsame : rk (b::fs) = sz (b::fs) := by
    apply total_eq_of_all
    intro a ha
    have hf : Full a := by
      rcases List.mem_cons.mp ha with h | h
      · subst a; exact hb
      · exact hfs a h
    exact (a.full_info hf).1
  have hne : rk gs ≠ sz gs := by
    simp only [Mixed,rk,sz,total_append] at hm
    change total Atom.rank (b::fs) = total Atom.size (b::fs) at hsame
    change total Atom.rank gs ≠ total Atom.size gs
    omega
  obtain ⟨g,hg,hneq⟩ := exists_diff_of_total_ne hne
  have hglt : g.rank < g.size := by have hh := g.rank_le; omega
  obtain ⟨rest,p⟩ := pull_front hg
  have p' : (((b::fs)++gs)).Perm ((b::g::rest)++fs) := by
    have p1 := p.append_left fs
    have p2 : (fs ++ (g::rest)).Perm ((g::rest)++fs) := List.perm_append_comm
    exact (p1.trans p2).cons b
  have hs : 6 ≤ sz ((b::g::rest)++fs) := by
    change 6 ≤ total Atom.size ((b::g::rest)++fs)
    rw [← total_perm Atom.size p']
    exact hsize
  have hgr := all_perm p hgs
  have ha := one_bad_buffer L b g rest fs hbad (hgs g hg)
    (fun a ha => hgr a (by simp [ha])) hfs he (mixed_full_pair b g hb hglt) hs
  exact L.perm p'.symm ha

/-- Unbounded global admission from the finite block types. The lists of
    bad and good atoms can be obtained by reordering the component atoms.
    No restriction on the total number of atoms occurs in this theorem. -/
theorem global_admission {A : List Atom → Prop} (L : Local A)
    (bs gs : List Atom) (hb : All Bad bs) (hg : All Good gs)
    (hm : Mixed (bs++gs)) (hsize : 6 ≤ sz (bs++gs)) : A (bs++gs) := by
  by_cases he : bs.length % 2 = 0
  · exact L.append (even_bad_list L bs hb he) (good_list L gs hg)
  · have ho : bs.length % 2 = 1 := by omega
    by_cases hs : ∃ b, b ∈ bs ∧ b.kind = .small
    · obtain ⟨b,hbmem,hbsmall⟩ := hs
      obtain ⟨rest,p⟩ := pull_front hbmem
      have hr : rest.length % 2 = 0 := by have hlen := p.length_eq; simp at hlen; omega
      have hbad := all_perm p hb
      have hp := p.append_right gs
      cases rest with
      | nil =>
        have hsz : 6 ≤ sz (b::gs) := by
          have h := total_perm Atom.size hp
          simp only [List.cons_append,List.nil_append] at h
          change 6 ≤ total Atom.size (b::gs)
          rw [← h]
          exact hsize
        have hm' : Mixed (b::gs) := by
          have h1 := total_perm Atom.size hp
          have h2 := total_perm Atom.rank hp
          simp only [Mixed,rk,sz] at hm ⊢
          simp only [List.nil_append,List.cons_append] at h1 h2
          omega
        exact L.perm hp.symm (single_small L b gs hbsmall hg hm' hsz)
      | cons c rest =>
        cases rest with
        | nil => simp at hr
        | cons d rest =>
          have hr' : rest.length % 2 = 0 := by simp at hr; omega
          have h1 := L.tripleSmall b c d hbsmall (hbad c (by simp)) (hbad d (by simp))
          have h2 := even_bad_list L rest (fun a ha => hbad a (by simp [ha])) hr'
          exact L.perm hp.symm (L.append (L.append h1 h2) (good_list L gs hg))
    · have hfull : All Full bs := by
        intro a ha
        have hbad := hb a ha
        have hsmall : a.kind ≠ .small := fun h => hs ⟨a,ha,h⟩
        unfold Bad Full at *
        cases hk : a.kind <;> simp [hk] at *
      cases bs with
      | nil => simp at ho
      | cons b fs =>
        have he' : fs.length % 2 = 0 := by simp at ho; omega
        exact odd_full L b fs gs (hfull b (by simp))
          (fun a ha => hfull a (by simp [ha])) he' hg hm hsize

#print axioms global_admission
#print axioms one_bad_buffer
#print axioms even_bad_list
#print axioms mixed_small_pair
#print axioms mixed_full_pair
end PortGluing56
