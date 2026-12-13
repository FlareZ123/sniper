
import LuckyInsert43
import LuckyGrammar43
set_option linter.unusedSimpArgs false
namespace LuckyBridge43
open LuckyParking43 LuckyStirling43 LuckyComplete43 LuckyInsert43 LuckyGap43
open LuckyCanonical43 LuckyPath43 LuckyGrammar43 LuckyReduction43
open Color

def trace (n : Nat) (w : List Nat) : CWord := colors (run n (initial w))

theorem map_split {α β : Type} (f : α → β) (xs : List α) (a b : List β)
    (he : xs.map f=a++b) : ∃ pre suf, xs=pre++suf ∧ pre.map f=a ∧ suf.map f=b := by
  induction a generalizing xs with
  | nil => exact ⟨[],xs,rfl,rfl,by simpa using he⟩
  | cons c a ih =>
    cases xs with
    | nil => simp at he
    | cons d xs =>
      simp only [List.map_cons,List.cons_append,List.cons.injEq] at he
      obtain ⟨pre,suf,hxs,hpre,hsuf⟩ := ih xs he.2
      exact ⟨d::pre,suf,by simp [hxs],by simp [he.1,hpre],hsuf⟩

theorem trace_length (n : Nat) (w : List Nat) : (trace n w).length=w.length := by
  simp [trace,colors,run_length]

theorem trace_insert {n : Nat} {w : List Nat} (h : Stirling n w)
    (a b : List Car) (he : run n (initial w)=a++b) :
    ∃ v, Stirling (n+1) v ∧
      trace (n+1) v=colors (fill (n+1) (a++[⟨n+1,none⟩,⟨n+1,none⟩]++b)) := by
  let p := a.map Car.pref
  let q := b.map Car.pref
  have hw : w=p++q := by
    have hm := congrArg (List.map Car.pref) he
    simpa [p,q] using hm
  refine ⟨p++[n+1,n+1]++q,Stirling.step p q (hw ▸ h),?_⟩
  unfold trace
  have h' : run n (initial (p++q))=a++b := by simpa [← hw] using he
  rw [run_insert_at a b h' (by simp [p])]

theorem stirling_reach {n : Nat} {w : List Nat} (h : Stirling n w) :
    Reach (trace n w) := by
  induction h with
  | empty => exact Reach.empty
  | @step n pre suf h ih =>
    let xs := run n (initial (pre++suf))
    let a := xs.take pre.length
    let b := xs.drop pre.length
    have he : xs=a++b := (List.take_append_drop _ _).symm
    have hl : a.length=pre.length := by
      have hlen : xs.length=pre.length+suf.length := by simp [xs,run_length]
      simp [a,hlen]
    have htrace : trace (n+1) (pre++[n+1,n+1]++suf)=
      colors (fill (n+1) (a++[⟨n+1,none⟩,⟨n+1,none⟩]++b)) := by
      unfold trace
      rw [run_insert_at a b he hl]
    have hr : Reach (colors a++colors b) := by
      unfold trace at ih
      change Reach (colors xs) at ih
      rwa [he,colors_append] at ih
    rw [htrace]
    by_cases hn : H∈colors a
    · obtain ⟨p,c,m,ha,hno,hc⟩ := first_H_split a hn
      have hp : c.pref≤n := pref_bound h n c (by rw [show run n (initial (pre++suf))=xs from rfl,he,ha]; simp)
      rw [ha]
      have hcol : colors a=colors p++[H]++colors m := by rw [ha]; simp [colors,hc]
      rw [hcol] at hr
      have hfill := fillB n p m b c hno hc hp
      rw [List.append_assoc (p++[c]) m] at hfill
      simpa [List.append_assoc] using
        (show Reach (colors (fill (n+1) (p++[c]++m++[⟨n+1,none⟩,⟨n+1,none⟩]++b))) from
          by rw [fillB n p m b c hno hc hp]; exact Reach.B (colors p) (colors m) (colors b) hno hr)
    · rw [fillA n a b hn]
      exact Reach.A (colors a) (colors b) hn hr

theorem reach_stirling {c : CWord} (h : Reach c) :
    ∃ n w, Stirling n w ∧ trace n w=c := by
  induction h with
  | empty => exact ⟨0,[],Stirling.empty,rfl⟩
  | A pre suf hn hr ih =>
    obtain ⟨n,w,hw,ht⟩ := ih
    obtain ⟨a,b,he,ha,hb⟩ := map_split color (run n (initial w)) pre suf ht
    obtain ⟨v,hv,hvtrace⟩ := trace_insert hw a b he
    have hno : H∉colors a := by simpa [colors,ha] using hn
    refine ⟨n+1,v,hv,?_⟩
    rw [hvtrace,fillA n a b hno]
    simp [colors,ha,hb]
  | B pre mid suf hn hr ih =>
    obtain ⟨n,w,hw,ht⟩ := ih
    obtain ⟨a,bs,he,ha,hbs⟩ := map_split color (run n (initial w)) (pre++[H]++mid) suf
      (by simpa [List.append_assoc,trace,colors] using ht)
    obtain ⟨p,t,he',hp,ht'⟩ := map_split color a pre ([H]++mid) (by simpa [List.append_assoc] using ha)
    cases t with
    | nil => simp at ht'
    | cons c m =>
      simp only [List.map_cons,List.cons_append,List.nil_append,List.cons.injEq] at ht'
      have hc : color c=H := ht'.1
      have hm : m.map color=mid := ht'.2
      have hno : H∉colors p := by simpa [colors,hp] using hn
      have hcp : c.pref≤n := pref_bound hw n c (by rw [he,he']; simp)
      obtain ⟨v,hv,hvtrace⟩ := trace_insert hw a bs he
      refine ⟨n+1,v,hv,?_⟩
      rw [hvtrace,he']
      have hfill := fillB n p m bs c hno hc hcp
      rw [show p++c::m=p++[c]++m by simp [List.append_assoc],hfill]
      simp [colors,hp,hm,hbs]

-- A chronological lucky car is exactly one assigned its preference.
def literalMask (xs : List Car) : Word :=
  xs.map (fun c => if c.slot=some c.pref then Mark.L else Mark.X)

theorem literalMask_colors (n : Nat) (xs : List Car)
    (hp : ∀ c∈xs,c.pref≤n) :
    literalMask xs=proj (xs.map (colorAt n)) := by
  induction xs with
  | nil => rfl
  | cons c cs ih =>
    have hcp := hp c (by simp)
    have ht := ih (fun d hd => hp d (by simp [hd]))
    simp only [literalMask,proj,List.map_cons,List.cons.injEq] at ht ⊢
    refine ⟨?_,ht⟩
    cases hs : c.slot with
    | none => simp [hs,colorAt,mark]
    | some q =>
      by_cases hq : q=c.pref
      · subst q
        simp [hs,colorAt,mark,show ¬ n<c.pref by omega]
      · by_cases hb : n<q <;> simp [hs,hq,colorAt,mark,hb]

theorem literal_trace {n : Nat} {w : List Nat} (h : Stirling n w) :
    literalMask (run (2*n) (initial w))=proj (trace n w) := by
  rw [literalMask_colors n _ (pref_bound h _)]
  rw [show 2*n=n+n by omega,run_colorAt]
  have hb := assigned_bound (run_greedy n w (fun p hp => (stirling_bounds h p hp).1))
  rw [colorAt_eq _ _ hb]
  rfl

-- The exact n-admissibility predicate: genuine Stirling preferences and
-- chronological least-free-slot parking, not the insertion grammar.
def Admissible (n : Nat) (m : Word) : Prop :=
  ∃ w xs, LiteralStirling n w ∧ xs.map Car.pref=w ∧
    Chronological [] xs ∧ literalMask xs=m

theorem admissible_reach_iff (n : Nat) (m : Word) :
    Admissible n m ↔ m.length=2*n ∧ ∃ c, Reach c ∧ proj c=m := by
  constructor
  · intro ⟨w,xs,hw,hpref,hchron,hm⟩
    have hs := (literal_stirling_iff n w).2 hw
    have hx := literal_parking_unique hs xs hpref hchron
    subst xs
    rw [literal_trace hs] at hm
    refine ⟨?_,trace n w,stirling_reach hs,hm⟩
    rw [← hm,proj_length,trace_length,stirling_length hs]
  · intro ⟨hlen,c,hr,hproj⟩
    obtain ⟨k,w,hw,ht⟩ := reach_stirling hr
    have hk : k=n := by
      have hl := congrArg List.length (ht.trans rfl)
      have hlen' := congrArg List.length hproj
      rw [trace_length,stirling_length hw] at hl
      rw [proj_length,hlen] at hlen'
      omega
    subst k
    exact ⟨w,run (2*n) (initial w),(literal_stirling_iff n w).1 hw,by simp,
      literal_parking_exists hw,(literal_trace hw).trans (congrArg proj ht |>.trans hproj)⟩

theorem original_problem_criterion (n e : Nat) (f : Factors)
    (hd : ∀ i,Dyck (f i)) (hs : Supported e (fun i => numL (f i)))
    (hne : join f 0 (2*e)≠[]) (hl : (join f 0 (2*e)).length=2*n) :
    Admissible n (join f 0 (2*e)) ↔ Good e (fun i => numL (f i)) := by
  rw [admissible_reach_iff,grammar_iff e f hd hs hne]
  simp [hl]

theorem original_problem_necessary (n : Nat) (m : Word) (hm : m≠[])
    (ha : Admissible n m) :
    ∃ e f, (∀ i,Dyck (f i)) ∧ Supported e (fun i => numL (f i)) ∧
      m=join f 0 (2*e) ∧ Good e (fun i => numL (f i)) := by
  obtain ⟨_,c,hr,hproj⟩ := (admissible_reach_iff n m).1 ha
  have hn : c≠[] := by
    intro he
    subst c
    exact hm hproj.symm
  obtain ⟨f,hd,hs,hjoin,hg⟩ := reach_necessary_exists hr hn
  exact ⟨cntU c,f,hd,hs,hproj.symm.trans hjoin,hg⟩

#print axioms admissible_reach_iff
#print axioms original_problem_criterion
#print axioms original_problem_necessary
end LuckyBridge43
