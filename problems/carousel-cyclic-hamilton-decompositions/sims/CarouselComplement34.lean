import CarouselTerminal34
import CarouselQuotient34

namespace CarouselComplement34

open CarouselTerminal34
open CarouselQuotient34

/-- The two positive lifts of every old positive difference, with their
    original order used only to define the pool. -/
def pool (m : Nat) (ds : List Nat) : List Nat :=
  ds.flatMap (fun d => [d,d+m])

structure Choice (m : Nat) (ds ls rs : List Nat) : Prop where
  leftRows : ls.map (· % m) = ds
  rightRows : rs.map (· % m) = ds
  partition : (ls++rs).Perm (pool m ds)

theorem choice_nil (m : Nat) : Choice m [] [] [] := by
  exact ⟨rfl,rfl,List.Perm.refl []⟩

theorem choice_cons {m d : Nat} {ds ls rs : List Nat}
    (hd : d<m) (H : Choice m ds ls rs) :
    Choice m (d::ds) (d::ls) ((d+m)::rs) := by
  refine ⟨?_,?_,?_⟩
  · simp [Nat.mod_eq_of_lt hd,H.leftRows]
  · simp [Nat.mod_eq_of_lt hd,H.rightRows]
  · change (d :: (ls ++ (d+m)::rs)).Perm (d::(d+m)::pool m ds)
    exact ((List.perm_middle (a:=d+m) (l₁:=ls) (l₂:=rs)).trans
      (H.partition.cons (d+m))).cons d

theorem choice_flip {m d : Nat} {ds ls rs : List Nat}
    (hd : d<m) (H : Choice m ds ls rs) :
    Choice m (d::ds) ((d+m)::ls) (d::rs) := by
  refine ⟨?_,?_,?_⟩
  · simp [Nat.mod_eq_of_lt hd,H.leftRows]
  · simp [Nat.mod_eq_of_lt hd,H.rightRows]
  · change ((d+m) :: (ls ++ d::rs)).Perm (d::(d+m)::pool m ds)
    exact (((List.perm_middle (a:=d) (l₁:=ls) (l₂:=rs)).trans
      (H.partition.cons d)).cons (d+m)).trans (List.Perm.swap d (d+m) (pool m ds))

theorem default_choice {m : Nat} {ds : List Nat} (hd : ∀ d ∈ ds, d<m) :
    Choice m ds ds (ds.map (· + m)) := by
  induction ds with
  | nil => exact choice_nil m
  | cons d ds ih => exact choice_cons (hd d (by simp)) (ih (fun x hx => hd x (by simp [hx])))

/-- One binary choice suffices to make the old block sum a 3-unit. -/
theorem choose_one {m : Nat} {ds : List Nat} (hm : m%3≠0)
    (hn : 0<ds.length) (hd : ∀ d∈ds, d<m) :
    ∃ ls rs, Choice m ds ls rs ∧ ls.sum%3≠0 := by
  cases ds with
  | nil => simp at hn
  | cons d ds =>
    have htail := default_choice (m:=m) (ds:=ds) (fun x hx => hd x (by simp [hx]))
    have hlt : d<m := hd d (by simp)
    rcases one_shift m (d+ds.sum) hm with h | h
    · exact ⟨d::ds,(d+m)::ds.map (·+m),choice_cons hlt htail,by simpa using h⟩
    · exact ⟨(d+m)::ds,d::ds.map (·+m),choice_flip hlt htail,by simp [List.sum_cons]; omega⟩

/-- Two binary choices tune the old sum and the entire complementary sum.
    The arbitrary fixed contribution A includes every other W entry. -/
theorem choose_two {m A : Nat} {ds : List Nat} (hm : m%3≠0)
    (hn : 1<ds.length) (hd : ∀ d∈ds, d<m) :
    ∃ ls rs, Choice m ds ls rs ∧ ls.sum%3≠0 ∧ (A+rs.sum)%3≠0 := by
  cases ds with
  | nil => simp at hn
  | cons d ds =>
    cases ds with
    | nil => simp at hn
    | cons e ds =>
      let rt := ds.map (·+m)
      have ht : Choice m ds ds rt := default_choice (fun x hx => hd x (by simp [hx]))
      have hd' : d<m := hd d (by simp)
      have he' : e<m := hd e (by simp)
      rcases two_shifts m (d+e+ds.sum) (A+d+e+rt.sum) hm with h | h | h
      · refine ⟨d::e::ds,(d+m)::(e+m)::rt,choice_cons hd' (choice_cons he' ht),?_,?_⟩ <;>
          simp only [List.sum_cons] <;> omega
      · refine ⟨(d+m)::e::ds,d::(e+m)::rt,choice_flip hd' (choice_cons he' ht),?_,?_⟩ <;>
          simp only [List.sum_cons] <;> omega
      · refine ⟨(d+m)::(e+m)::ds,d::e::rt,choice_flip hd' (choice_flip he' ht),?_,?_⟩ <;>
          simp only [List.sum_cons] <;> omega

theorem perm_four {a b c d : List Nat} :
    (a++b++c++d).Perm ((a++c)++(b++d)) := by
  have h := (List.perm_append_comm (l₁:=b) (l₂:=c)).append_left a
  simpa [List.append_assoc] using h.append_right d

/-- Complete simultaneous complementary assignment. Every old block keeps
    its ordered residue word, all lifted entries are allocated exactly once,
    and the total complementary sum with A is a 3-unit. -/
structure BlockChoices (m A : Nat) (bs ls : List (List Nat)) (rs : List Nat) : Prop where
  ordered : ls.map (List.map (· % m)) = bs
  rightRows : rs.map (· % m) = bs.flatten
  partition : (ls.flatten ++ rs).Perm (pool m bs.flatten)
  leftUnits : ∀ l∈ls, l.sum%3≠0
  rightUnit : (A+rs.sum)%3≠0

theorem complementary_blocks {m : Nat} (hm : m%3≠0) (bs : List (List Nat)) (A : Nat)
    (hn : 0<bs.length) (hb : ∀ b∈bs, 1<b.length)
    (hd : ∀ d∈bs.flatten, d<m) : ∃ ls rs, BlockChoices m A bs ls rs := by
  induction bs generalizing A with
  | nil => simp at hn
  | cons b bs ih =>
    have hbl : 1<b.length := hb b (by simp)
    have hbd : ∀ d∈b, d<m := fun d h => hd d (List.mem_flatten.mpr ⟨b,by simp,h⟩)
    cases bs with
    | nil =>
      obtain ⟨l,r,H,hl,hr⟩ := choose_two (A:=A) hm hbl hbd
      refine ⟨[l],r,⟨?_,?_,?_,?_,hr⟩⟩
      · simpa using H.leftRows
      · simpa using H.rightRows
      · simpa using H.partition
      · intro x hx
        simp at hx
        simpa [hx] using hl
    | cons c cs =>
      obtain ⟨l,r,H,hl⟩ := choose_one hm (by omega) hbd
      have hd' : ∀ d∈(c::cs).flatten, d<m := by
        intro d h
        exact hd d (by rw [List.flatten_cons,List.mem_append]; exact Or.inr h)
      obtain ⟨ls,rs,K⟩ := ih (A+r.sum) (by simp)
        (fun x hx => hb x (by simp [hx])) hd'
      refine ⟨l::ls,r++rs,⟨?_,?_,?_,?_,?_⟩⟩
      · simp only [List.map_cons,H.leftRows,K.ordered]
      · simp only [List.map_append,H.rightRows,K.rightRows,List.flatten_cons]
      · have hp := perm_four (a:=l) (b:=ls.flatten) (c:=r) (d:=rs)
        have hq := hp.trans (H.partition.append K.partition)
        simpa [pool,List.flatMap_append,List.flatten_cons,List.append_assoc] using hq
      · intro x hx
        rcases List.mem_cons.mp hx with he | he
        · simpa [he] using hl
        · exact K.leftUnits x he
      · simpa [List.sum_append,Nat.add_assoc] using K.rightUnit

/-- Reorder arbitrary actual differences according to their exact row demands.
    A permuted residue word can be lifted by extracting one actual entry at
    each step. This applies to every CRT row allocation, not only the 3-lift. -/
theorem reorder_by_residues (m : Nat) (rows ds : List Nat)
    (h : (ds.map (·%m)).Perm rows) :
    ∃ out : List Nat, out.Perm ds ∧ out.map (·%m)=rows := by
  induction rows generalizing ds with
  | nil =>
    have hn : ds.length=0 := by simpa using h.length_eq
    have he : ds=[] := List.length_eq_zero_iff.mp hn
    subst ds
    exact ⟨[],List.Perm.refl [],rfl⟩
  | cons a rows ih =>
    have hm : a ∈ ds.map (·%m) := h.mem_iff.mpr (by simp)
    obtain ⟨d,hd,he⟩ := List.mem_map.mp hm
    have hp := List.perm_cons_erase hd
    have hq := hp.map (·%m)
    rw [List.map_cons,he] at hq
    have hh := List.Perm.cons_inv (hq.symm.trans h)
    obtain ⟨out,ho,hr⟩ := ih (ds.erase d) hh
    exact ⟨d::out,(ho.cons d).trans hp.symm,by simp [he,hr]⟩

#print axioms choose_one
#print axioms choose_two
#print axioms complementary_blocks
#print axioms reorder_by_residues
end CarouselComplement34
