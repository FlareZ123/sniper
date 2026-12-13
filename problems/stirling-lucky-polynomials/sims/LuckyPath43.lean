
import LuckyCanonical43
import LuckyNecessity43
set_option linter.unusedSimpArgs false
namespace LuckyPath43
open LuckyCanonical43
open LuckyGap43 (Color Reach)
open LuckyReduction43
open LuckyNecessity43
open Mark
abbrev CWord := List Color

def mark : Color → Mark
  | Color.L => L
  | _ => X

def proj (w : CWord) : Word := w.map mark

def cntU : CWord → Nat
  | [] => 0
  | Color.U :: w => 1+cntU w
  | _ :: w => cntU w

def weight : CWord → Int
  | [] => 0
  | Color.H :: w => weight w-1
  | _ :: w => weight w+1

def height (w : Word) : Int := (numL w : Int)-(numX w : Int)

@[simp] theorem proj_append (a b : CWord) : proj (a++b)=proj a++proj b := by simp [proj]
@[simp] theorem proj_length (w : CWord) : (proj w).length=w.length := by simp [proj]
@[simp] theorem proj_take (n : Nat) (w : CWord) : proj (w.take n)=(proj w).take n := by
  induction w generalizing n with
  | nil => simp [proj]
  | cons c w ih =>
    cases n <;> simp [proj,List.take,ih]

theorem proj_drop (n : Nat) (w : CWord) : proj (w.drop n)=(proj w).drop n := by
  induction w generalizing n with
  | nil => simp [proj]
  | cons c w ih =>
    cases n <;> simp [proj,List.drop,ih]

@[simp] theorem cntU_append (a b : CWord) : cntU (a++b)=cntU a+cntU b := by
  induction a with
  | nil => simp [cntU]
  | cons c a ih => cases c <;> simp [cntU,ih] <;> omega

@[simp] theorem weight_append (a b : CWord) : weight (a++b)=weight a+weight b := by
  induction a with
  | nil => simp [weight]
  | cons c a ih => cases c <;> simp [weight,ih] <;> omega

@[simp] theorem height_append (a b : Word) : height (a++b)=height a+height b := by
  simp [height,numL_append,numX_append]
  omega

theorem weight_identity (w : CWord) : weight w=height (proj w)+2*(cntU w:Int) := by
  induction w with
  | nil => rfl
  | cons c w ih => cases c <;> simp [proj,mark,height,numL,numX,weight,cntU] at * <;> omega

theorem weight_Hfree (w : CWord) (h : Color.H ∉ w) : weight w=(w.length:Int) := by
  induction w with
  | nil => rfl
  | cons c w ih =>
    have hw : Color.H ∉ w := by simp at h; exact h.2
    cases c <;> simp [weight,ih hw] at h ⊢ <;> omega

theorem countU_le_length (w : CWord) : cntU w≤w.length := by
  induction w with
  | nil => simp [cntU]
  | cons c w ih => cases c <;> simp [cntU] <;> omega

theorem cntU_take_le (w : CWord) (n : Nat) : cntU (w.take n)≤cntU w := by
  induction w generalizing n with
  | nil => simp
  | cons c w ih =>
    cases n with
    | zero => simp [cntU]
    | succ n => cases c <;> simp [cntU,ih n] <;> omega

theorem reach_balance {w : CWord} (h : Reach w) :
    height (proj w) = -2*(cntU w:Int) := by
  induction h with
  | empty => rfl
  | A pre suf hn hr ih =>
    simp only [proj_append,height_append,cntU_append] at ih ⊢
    have hh : height (proj [Color.L,Color.H])=0 := by decide
    have hu : cntU [Color.L,Color.H]=0 := by decide
    rw [hh,hu]
    omega
  | B pre mid suf hn hr ih =>
    simp only [proj_append,height_append,cntU_append] at ih ⊢
    have hh : height (proj [Color.H]) = -1 := by decide
    have hu : height (proj [Color.U]) = -1 := by decide
    have hh2 : height (proj [Color.H,Color.H]) = -2 := by decide
    have hc : cntU [Color.H]=0 := by decide
    have hc2 : cntU [Color.H,Color.H]=0 := by decide
    have hcu : cntU [Color.U]=1 := by decide
    rw [hh,hc] at ih
    rw [hu,hh2,hcu,hc2]
    omega

theorem word_length_counts (w : Word) : w.length=numL w+numX w := by
  induction w with
  | nil => rfl
  | cons c w ih => cases c <;> simp [numL,numX,ih] <;> omega

theorem dyck_height {w : Word} (h : Dyck w) : height w=0 := by
  have he := dyck_equal h
  simp [height,he]

theorem dyck_length {w : Word} (h : Dyck w) : w.length=2*numL w := by
  have he := dyck_equal h
  rw [word_length_counts]
  omega

theorem split_append {α : Type} (u v p q : List α) (h : u++v=p++q) :
    (∃ t, u=p++t ∧ q=t++v) ∨ (∃ t, p=u++t ∧ v=t++q) := by
  induction u generalizing p with
  | nil => exact Or.inr ⟨p,by simp,by simpa using h⟩
  | cons c u ih =>
    cases p with
    | nil => exact Or.inl ⟨c::u,by simp,by simpa using h.symm⟩
    | cons d p =>
      simp only [List.cons_append,List.cons.injEq] at h
      obtain ⟨he,h⟩ := h
      subst d
      rcases ih p h with ⟨t,hu,hq⟩|⟨t,hp,hv⟩
      · exact Or.inl ⟨t,by simp [hu],hq⟩
      · exact Or.inr ⟨t,by simp [hp],hv⟩

theorem split_append_left {α : Type} (u v p q : List α) (h : u++v=p++q)
    (hlen : p.length≤u.length) : ∃ t, u=p++t ∧ q=t++v := by
  rcases split_append u v p q h with h|⟨t,hp,hv⟩
  · exact h
  · have ht : t=[] := by
      have hh := congrArg List.length hp
      simp at hh
      have hl : t.length=0 := by omega
      exact List.length_eq_zero_iff.mp hl
    subst t
    exact ⟨[],by simpa using hp.symm,by simpa using hv.symm⟩

theorem prefix_take {α : Type} (p q : List α) : (p++q).take p.length=p := by
  induction p with
  | nil => rfl
  | cons c p ih => simp [ih]

theorem dyck_prefix_nonnegative {w : Word} (h : Dyck w) (a b : Word)
    (he : w=a++b) : 0≤height a := by
  induction h generalizing a b with
  | nil =>
    have hh := congrArg List.length he
    simp at hh
    have ha : a=[] := List.length_eq_zero_iff.mp (by omega)
    simp [ha,height,numL,numX]
  | node u v hu hv iu iv =>
    cases a with
    | nil => simp [height,numL,numX]
    | cons c a =>
      simp only [List.cons_append,List.cons.injEq] at he
      rcases he with ⟨hc,he⟩
      subst c
      rcases split_append u (X::v) a b he with ⟨t,ht,hb⟩|⟨t,ha,ht⟩
      · have hh := iu a t ht
        simp [height,numL,numX] at hh ⊢
        omega
      · cases t with
        | nil =>
          simp at ha ht
          subst a
          have hh := dyck_height hu
          simp [height,numL,numX] at hh ⊢
          omega
        | cons d t =>
          simp only [List.cons_append,List.cons.injEq] at ht
          rcases ht with ⟨hd,hv'⟩
          subst d
          have hh := iv t b hv'
          rw [ha]
          have hhu := dyck_height hu
          simp [height,numL,numX,numL_append,numX_append] at hh hhu ⊢
          omega

-- Inserting a peak at an arbitrary gap in a Dyck word.
theorem dyck_insert_peak {w : Word} (h : Dyck w) (p q : Word)
    (he : w=p++q) : Dyck (p++[L,X]++q) := by
  induction h generalizing p q with
  | nil =>
    have hh := congrArg List.length he
    simp at hh
    have hp : p=[] := List.length_eq_zero_iff.mp (by omega)
    have hq : q=[] := List.length_eq_zero_iff.mp (by omega)
    subst p
    subst q
    exact Dyck.node [] [] Dyck.nil Dyck.nil
  | node u v hu hv iu iv =>
    cases p with
    | nil =>
      simp at he
      rw [← he]
      exact Dyck.node [] (L::u++X::v) Dyck.nil (Dyck.node u v hu hv)
    | cons c p =>
      simp only [List.cons_append,List.cons.injEq] at he
      obtain ⟨hc,he⟩ := he
      subst c
      rcases split_append u (X::v) p q he with ⟨t,ht,hq⟩|⟨t,hp,ht⟩
      · have hd := iu p t ht
        rw [hq]
        simpa [List.append_assoc] using Dyck.node (p++[L,X]++t) v hd hv
      · cases t with
        | nil =>
          simp at hp ht
          rw [hp,← ht]
          simpa [List.append_assoc] using Dyck.node (u++[L,X]) v
            (dyck_append hu (Dyck.node [] [] Dyck.nil Dyck.nil)) hv
        | cons d t =>
          simp only [List.cons_append,List.cons.injEq] at ht
          obtain ⟨hd,hv'⟩ := ht
          subst d
          have hb := iv t q hv'
          rw [hp]
          simpa [List.append_assoc] using Dyck.node u (t++[L,X]++q) hu hb

-- Insert two downsteps into a Dyck word. The two new unmatched
-- downsteps appear at or after the insertion gap.
theorem dyck_split_two {w : Word} (h : Dyck w) (p q : Word)
    (he : w=p++q) :
    ∃ a b c, Dyck a ∧ Dyck b ∧ Dyck c ∧
      p++[X,X]++q=a++[X]++b++[X]++c ∧
      (a=[] → b=[]) ∧
      p.length≤(a++[X]++b++[X]).length := by
  induction h generalizing p q with
  | nil =>
    have hh := congrArg List.length he
    simp at hh
    have hp : p=[] := List.length_eq_zero_iff.mp (by omega)
    have hq : q=[] := List.length_eq_zero_iff.mp (by omega)
    subst p
    subst q
    exact ⟨[],[],[],Dyck.nil,Dyck.nil,Dyck.nil,by rfl,fun _ => rfl,by decide⟩
  | node u v hu hv iu iv =>
    cases p with
    | nil =>
      simp at he
      subst q
      exact ⟨[],[],L::u++X::v,Dyck.nil,Dyck.nil,Dyck.node u v hu hv,by rfl,fun _ => rfl,by simp⟩
    | cons d p =>
      simp only [List.cons_append,List.cons.injEq] at he
      obtain ⟨hd,he⟩ := he
      subst d
      rcases split_append u (X::v) p q he with ⟨t,ht,hq⟩|⟨t,hp,ht⟩
      · obtain ⟨a,b,c,ha,hb,hc,he',hz,hp⟩ := iu p t ht
        refine ⟨L::a++X::b,c,v,Dyck.node a b ha hb,hc,hv,?_,by simp,?_⟩
        · rw [hq]
          have hh := congrArg (fun x => L::x++X::v) he'
          simpa [List.append_assoc] using hh
        · simp at hp ⊢
          omega
      · cases t with
        | nil =>
          simp at hp ht
          rw [hp,← ht]
          refine ⟨L::u++[X],[],v,Dyck.node u [] hu Dyck.nil,Dyck.nil,hv,?_,fun _ => rfl,?_⟩
          · simp [List.append_assoc]
          · simp
        | cons d t =>
          simp only [List.cons_append,List.cons.injEq] at ht
          obtain ⟨hd,hv'⟩ := ht
          subst d
          obtain ⟨a,b,c,ha,hb,hc,he',hz,hp'⟩ := iv t q hv'
          refine ⟨L::u++X::a,b,c,Dyck.node u a hu ha,hb,hc,?_,by simp,?_⟩
          · rw [hp]
            have hh := congrArg (fun x => L::u++X::x) he'
            simpa [List.append_assoc] using hh
          · simp [hp] at hp' ⊢
            omega

#print axioms dyck_insert_peak
#print axioms dyck_split_two
#print axioms reach_balance
end LuckyPath43
