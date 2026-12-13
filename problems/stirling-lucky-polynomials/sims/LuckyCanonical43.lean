
import LuckyGap43
import LuckyReduction43
namespace LuckyCanonical43
open LuckyReduction43
open LuckyGap43 (Color Reach)
inductive Mark where
  | L | X
  deriving DecidableEq, BEq, Repr
open Mark
abbrev Word := List Mark
abbrev Factors := Nat → Word

inductive Dyck : Word → Prop where
  | nil : Dyck []
  | node (a b : Word) : Dyck a → Dyck b → Dyck (L :: a ++ X :: b)

def numL : Word → Nat
  | [] => 0
  | L :: w => 1 + numL w
  | X :: w => numL w

def numX : Word → Nat
  | [] => 0
  | L :: w => numX w
  | X :: w => 1 + numX w

theorem numL_append (u v : Word) : numL (u++v) = numL u+numL v := by
  induction u with
  | nil => simp [numL]
  | cons c u ih =>
    cases c <;> simp [numL,ih] <;> omega

theorem numX_append (u v : Word) : numX (u++v) = numX u+numX v := by
  induction u with
  | nil => simp [numX]
  | cons c u ih =>
    cases c <;> simp [numX,ih] <;> omega

theorem dyck_equal {w : Word} (h : Dyck w) : numL w = numX w := by
  induction h with
  | nil => rfl
  | node a b ha hb ia ib =>
    simp [numL,numX,numL_append,numX_append,ia,ib]
    omega

theorem dyck_zero {w : Word} (h : Dyck w) (hz : numL w=0) : w=[] := by
  cases h with
  | nil => rfl
  | node a b ha hb =>
    simp [numL,numL_append] at hz

theorem dyck_append {u v : Word} (hu : Dyck u) (hv : Dyck v) :
    Dyck (u++v) := by
  induction hu with
  | nil => simpa using hv
  | node a b ha hb ia ib =>
    simpa [List.append_assoc] using Dyck.node a (b++v) ha ib

-- First peak: preceding prefix has no downsteps; deleting the peak
-- gives another Dyck word.
theorem first_peak {w : Word} (h : Dyck w) (hp : 0<numL w) :
    ∃ a b, w=a++[L,X]++b ∧ numX a=0 ∧ Dyck (a++b) := by
  induction h with
  | nil => simp [numL] at hp
  | node u v hu hv iu iv =>
    by_cases hz : numL u=0
    · have he := dyck_zero hu hz
      subst u
      refine ⟨[],v,?_,rfl,?_⟩
      · rfl
      · simpa using hv
    · obtain ⟨a,b,he,hx,hd⟩ := iu (by omega)
      refine ⟨L::a,b++X::v,?_,by simpa [numX] using hx,?_⟩
      · simp [he,List.append_assoc]
      · simpa [List.append_assoc] using Dyck.node (a++b) v hd hv

-- Replace the final downstep by a balanced word followed by a downstep,
-- then append another balanced word.
theorem last_down_replace {w : Word} (h : Dyck w) (hp : 0<numL w)
    (a b : Word) (ha : Dyck a) (hb : Dyck b) :
    ∃ p, w=p++[X] ∧ Dyck (p++a++[X]++b) := by
  induction h with
  | nil => simp [numL] at hp
  | node u v hu hv iu iv =>
    by_cases hz : numL v=0
    · have he := dyck_zero hv hz
      subst v
      refine ⟨L::u,?_,?_⟩
      · simp
      · simpa [List.append_assoc] using Dyck.node (u++a) b (dyck_append hu ha) hb
    · obtain ⟨p,hp',hd⟩ := iv (by omega)
      refine ⟨L::u++X::p,?_,?_⟩
      · simp [hp',List.append_assoc]
      · simpa [List.append_assoc] using Dyck.node u (p++a++[X]++b) hu hd

-- Paint the first e downsteps U, all subsequent downsteps H.
def paint : Nat → Word → List Color
  | _, [] => []
  | e, L :: w => Color.L :: paint e w
  | 0, X :: w => Color.H :: paint 0 w
  | e+1, X :: w => Color.U :: paint e w

theorem paint_append (e : Nat) (u v : Word) :
    paint e (u++v)=paint e u++paint (e-numX u) v := by
  induction u generalizing e with
  | nil => simp [paint,numX]
  | cons c u ih =>
    cases c with
    | L => simp [paint,numX,ih]
    | X =>
      cases e with
      | zero => simp [paint,numX,ih]
      | succ e =>
        simp only [List.cons_append,paint,numX]
        rw [ih]
        rw [show e+1-(1+numX u)=e-numX u by omega]

theorem paint_noH (e : Nat) (w : Word) (h : numX w≤e) :
    Color.H ∉ paint e w := by
  induction w generalizing e with
  | nil => simp [paint]
  | cons c w ih =>
    cases c with
    | L =>
      simp only [numX] at h
      simpa [paint] using ih e h
    | X =>
      cases e with
      | zero => simp [numX] at h
      | succ e =>
        simp only [numX] at h
        simpa [paint] using ih e (by omega)

theorem paint_eq_count {e : Nat} {w : Word} (h : numX w≤e) :
    paint e w = paint (numX w) w := by
  induction w generalizing e with
  | nil => rfl
  | cons c w ih =>
    cases c with
    | L => simp only [numX,paint] at h ⊢; rw [ih h]
    | X =>
      cases e with
      | zero => simp [numX] at h
      | succ e =>
        simp only [numX] at h ⊢
        rw [show 1+numX w=numX w+1 by omega]
        simp only [paint]
        rw [ih (by omega)]

-- The e-th downstep in a prefix containing at least e downsteps.
theorem split_down (w : Word) (k : Nat) (h : 0<k) (hk : k≤numX w) :
    ∃ a b, w=a++[X]++b ∧ numX a=k-1 := by
  induction w generalizing k with
  | nil => simp [numX] at hk; omega
  | cons c w ih =>
    cases c with
    | L =>
      obtain ⟨a,b,he,hn⟩ := ih k h (by simpa [numX] using hk)
      exact ⟨L::a,b,by simp [he,List.append_assoc],by simpa [numX] using hn⟩
    | X =>
      by_cases h1 : k=1
      · exact ⟨[],w,by rfl,by simp [numX,h1]⟩
      · obtain ⟨a,b,he,hn⟩ := ih (k-1) (by omega) (by simp [numX] at hk; omega)
        refine ⟨X::a,b,by simp [he,List.append_assoc],?_⟩
        simp [numX,hn]
        omega

-- Soundness of the literal inverse moves for canonical coloring.
theorem undo_A {e : Nat} {a b : Word} (h : numX a=e)
    (hr : Reach (paint e (a++b))) :
    Reach (paint e (a++[L,X]++b)) := by
  rw [paint_append] at hr
  rw [paint_append,paint_append]
  simp [h,paint,numX_append,numX] at hr ⊢
  simpa [List.append_assoc] using Reach.A (paint e a) (paint 0 b) (paint_noH e a (by omega)) hr

theorem undo_B {e : Nat} {a b : Word} (he : 0<e) (h : e≤numX a)
    (hr : Reach (paint (e-1) (a++b))) :
    Reach (paint e (a++[X,X]++b)) := by
  obtain ⟨p,q,ha,hp⟩ := split_down a e he h
  subst a
  have heq : e=e-1+1 := by omega
  have hpaint : paint e p=paint (e-1) p := by
    rw [paint_eq_count (by omega : numX p≤e),paint_eq_count (by omega : numX p≤e-1)]
  simp only [List.append_assoc] at hr ⊢
  rw [paint_append] at hr
  rw [paint_append]
  simp only [hp,Nat.sub_self] at hr
  have hsub : e-numX p=1 := by omega
  rw [hsub,hpaint]
  simp only [List.singleton_append,paint] at hr ⊢
  rw [paint_append] at hr
  rw [paint_append,paint_append]
  simp only [Nat.zero_sub,paint]
  have hno := paint_noH (e-1) p (by omega)
  simpa [List.append_assoc] using Reach.B (paint (e-1) p) (paint 0 q) (paint 0 b) hno
    (by simpa [List.append_assoc] using hr)


def join (f : Factors) (a : Nat) : Nat → Word
  | 0 => f a
  | k+1 => f a ++ [X] ++ join f (a+1) k

def preJoin (f : Factors) (a : Nat) : Nat → Word
  | 0 => []
  | k+1 => f a ++ [X] ++ preJoin f (a+1) k

def tailJoin (f : Factors) (a : Nat) : Nat → Word
  | 0 => []
  | k+1 => [X] ++ join f (a+1) k

theorem join_tail (f : Factors) (a k : Nat) :
    join f a k=f a++tailJoin f a k := by
  cases k <;> simp [join,tailJoin,List.append_assoc]

theorem join_split (f : Factors) (a j k : Nat) :
    join f a (j+k)=preJoin f a j++join f (a+j) k := by
  induction j generalizing a with
  | zero => simp [preJoin]
  | succ j ih =>
    rw [show j+1+k=(j+k)+1 by omega]
    simp only [join,preJoin]
    rw [ih]
    simp [List.append_assoc,show a+1+j=a+(j+1) by omega]

theorem preJoin_succ_end (f : Factors) (a j : Nat) :
    preJoin f a (j+1)=preJoin f a j++f (a+j)++[X] := by
  induction j generalizing a with
  | zero => simp [preJoin]
  | succ j ih =>
    change f a++[X]++preJoin f (a+1) (j+1) =
      (f a++[X]++preJoin f (a+1) j)++f (a+(j+1))++[X]
    rw [ih]
    simp [List.append_assoc,show a+1+j=a+(j+1) by omega]

theorem preJoin_congr {f g : Factors} {a j : Nat}
    (h : ∀ i, a≤i → i<a+j → f i=g i) :
    preJoin f a j=preJoin g a j := by
  induction j generalizing a with
  | zero => rfl
  | succ j ih =>
    simp only [preJoin]
    rw [h a (by omega) (by omega)]
    rw [ih (fun i hi hj => h i (by omega) (by omega))]

theorem join_shift {f g : Factors} {a b k : Nat}
    (h : ∀ t, t≤k → f (a+t)=g (b+t)) :
    join f a k=join g b k := by
  induction k generalizing a b with
  | zero => simpa [join] using h 0 (by omega)
  | succ k ih =>
    simp only [join]
    have h0 := h 0 (by omega)
    simp only [Nat.add_zero] at h0
    rw [h0]
    have hh : ∀ t, t≤k → f (a+1+t)=g (b+1+t) := by
      intro t ht
      rw [show a+1+t=a+(t+1) by omega,show b+1+t=b+(t+1) by omega]
      exact h (t+1) (by omega)
    rw [ih (a:=a+1) (b:=b+1) hh]

theorem numX_preJoin {f : Factors} {s : Sizes} (hs : ∀ i, numX (f i)=s i)
    (j : Nat) : numX (preJoin f 0 j)=rankBefore s j := by
  induction j with
  | zero => rfl
  | succ j ih =>
    rw [preJoin_succ_end,numX_append,numX_append,ih]
    simp [numX,rankBefore,mass,hs]
    omega

def mergeF (f : Factors) (j : Nat) (w : Word) (i : Nat) : Word :=
  if i<j then f i else if i=j then w else f (i+2)

def decF (f : Factors) (j : Nat) (w : Word) (i : Nat) : Word :=
  if i=j then w else f i

theorem mergeF_dyck {f : Factors} {j : Nat} {w : Word}
    (hd : ∀ i, Dyck (f i)) (hw : Dyck w) :
    ∀ i, Dyck (mergeF f j w i) := by
  intro i
  simp only [mergeF]
  split
  · exact hd _
  · split
    · exact hw
    · exact hd _

theorem mergeF_sizes {f : Factors} {s : Sizes} {j : Nat} {w : Word}
    (hs : ∀ i, numL (f i)=s i)
    (hw : numL w=s j+s (j+1)+s (j+2)) :
    ∀ i, numL (mergeF f j w i)=merge s j i := by
  intro i
  unfold mergeF merge
  split
  · exact hs _
  · split
    · rename_i h
      subst i
      exact hw
    · exact hs _

theorem decF_dyck {f : Factors} {j : Nat} {w : Word}
    (hd : ∀ i, Dyck (f i)) (hw : Dyck w) :
    ∀ i, Dyck (decF f j w i) := by
  intro i
  by_cases h : i=j <;> simp [decF,h,hw,hd]

theorem decF_sizes {f : Factors} {s : Sizes} {j : Nat} {w : Word}
    (hs : ∀ i, numL (f i)=s i)
    (hw : numL w=s j-1) :
    ∀ i, numL (decF f j w i)=dec s j i := by
  intro i
  by_cases h : i=j
  · subst i
    simpa [decF,dec] using hw
  · simp [decF,dec,h,hs]

theorem join_mergeF (f : Factors) (j k : Nat) (w : Word) :
    join (mergeF f j w) 0 (j+k)
      =preJoin f 0 j++w++tailJoin f (j+2) k := by
  have ht : tailJoin (mergeF f j w) j k=tailJoin f (j+2) k := by
    cases k with
    | zero => rfl
    | succ k =>
      simp only [tailJoin]
      rw [join_shift (f:=mergeF f j w) (g:=f) (a:=j+1) (b:=j+2+1)
        (fun t ht => by
          simp [mergeF,show ¬j+1+t<j by omega,show j+1+t≠j by omega,
                show j+1+t+2=j+2+1+t by omega])]
  rw [join_split]
  simp only [Nat.zero_add]
  rw [preJoin_congr (f:=mergeF f j w) (g:=f)
        (fun i _ hi => by
          have hlt : i<j := by omega
          simp [mergeF,hlt])]
  rw [join_tail,ht]
  simp [mergeF,List.append_assoc]

theorem join_three (f : Factors) (j k : Nat) :
    join f 0 (j+2+k) = preJoin f 0 j++f j++[X]++f (j+1)++[X]++f (j+2)++tailJoin f (j+2) k := by
  rw [show j+2+k=j+((k+1)+1) by omega,join_split]
  simp only [Nat.zero_add,join]
  rw [join_tail]
  simp [List.append_assoc]

theorem join_decF (f : Factors) (j k : Nat) (w : Word) :
    join (decF f j w) 0 (j+k) = preJoin f 0 j++w++tailJoin f j k := by
  have ht : tailJoin (decF f j w) j k=tailJoin f j k := by
    cases k with
    | zero => rfl
    | succ k =>
      simp only [tailJoin]
      rw [join_shift (f:=decF f j w) (g:=f) (a:=j+1) (b:=j+1)
        (fun t ht => by simp [decF,show j+1+t≠j by omega])]
  rw [join_split]
  simp only [Nat.zero_add]
  rw [preJoin_congr (f:=decF f j w) (g:=f)
       (fun i _ hi => by simp [decF,show i≠j by omega])]
  rw [join_tail,ht]
  simp [decF,List.append_assoc]

theorem join_one (f : Factors) (j k : Nat) :
    join f 0 (j+k)=preJoin f 0 j++f j++tailJoin f j k := by
  rw [join_split]
  simp only [Nat.zero_add]
  rw [join_tail]
  simp [List.append_assoc]


theorem reduces_reach {e : Nat} {s : Sizes} (h : Reduces e s)
    (f : Factors) (hd : ∀ i, Dyck (f i)) (hs : ∀ i, numL (f i)=s i) :
    Reach (paint e (join f 0 (2*e))) := by
  induction h generalizing f with
  | zero s hz =>
    have h0 := dyck_zero (hd 0) (by rw [hs,hz])
    simpa [join,h0,paint] using Reach.empty
  | B e s j hl hred ih =>
    have he := hl.1
    have hj := hl.2.1
    let k := 2*e-j-2
    have hsum : j+2+k=2*e := by dsimp [k]; omega
    have hsum' : j+k=2*(e-1) := by dsimp [k]; omega
    have hx : ∀ i, numX (f i)=s i := fun i => (dyck_equal (hd i)).symm.trans (hs i)
    have hpre := numX_preJoin hx j
    rcases hl.2.2 with ⟨hp,hrank⟩|⟨hm,hrank⟩
    · obtain ⟨p,hp',hdyck⟩ :=
        last_down_replace (hd j) (by rwa [hs]) (f (j+1)) (f (j+2)) (hd _) (hd _)
      let w := p++f (j+1)++[X]++f (j+2)
      have hnp : numL p=s j := by
        have h := hs j
        rw [hp',numL_append] at h
        simpa [numL] using h
      have hxp : numX p+1=s j := by
        have h := hx j
        rw [hp',numX_append] at h
        simpa [numX] using h
      have hnw : numL w=s j+s (j+1)+s (j+2) := by
        simp [w,numL_append,numL,hs,hnp,Nat.add_assoc]
      have hreach := ih (mergeF f j w) (mergeF_dyck hd hdyck) (mergeF_sizes hs hnw)
      rw [← hsum',join_mergeF] at hreach
      let a := preJoin f 0 j++p
      let b := f (j+1)++[X]++f (j+2)++tailJoin f (j+2) k
      have hab : Reach (paint (e-1) (a++b)) := by
        simpa [a,b,w,List.append_assoc] using hreach
      have han : e≤numX a := by
        simp only [a,numX_append,hpre,rankBefore]
        simp only [rankThrough,mass] at hrank
        omega
      have hu := undo_B he han hab
      rw [← hsum,join_three,hp']
      simpa [a,b,List.append_assoc] using hu
    · have hnil := dyck_zero (hd (j+1)) (by rw [hs,hm])
      let w := f j++f (j+2)
      have hdyck : Dyck w := dyck_append (hd _) (hd _)
      have hnw : numL w=s j+s (j+1)+s (j+2) := by simp [w,numL_append,hs,hm]
      have hreach := ih (mergeF f j w) (mergeF_dyck hd hdyck) (mergeF_sizes hs hnw)
      rw [← hsum',join_mergeF] at hreach
      let a := preJoin f 0 j++f j
      let b := f (j+2)++tailJoin f (j+2) k
      have hab : Reach (paint (e-1) (a++b)) := by
        simpa [a,b,w,List.append_assoc] using hreach
      have han : e≤numX a := by
        simp only [a,numX_append,hpre,hx,rankBefore]
        simp only [rankThrough,mass] at hrank
        omega
      have hu := undo_B he han hab
      rw [← hsum,join_three,hnil]
      simpa [a,b,List.append_assoc] using hu
  | A e s j hl hred ih =>
    have hj := hl.1
    have hpos := hl.2.1
    have hrank := hl.2.2
    let k := 2*e-j
    have hsum : j+k=2*e := by dsimp [k]; omega
    obtain ⟨p,q,hpq,hpx,hdyck⟩ := first_peak (hd j) (by rwa [hs])
    let w := p++q
    have hnw : numL w=s j-1 := by
      have h := hs j
      rw [hpq,numL_append,numL_append] at h
      simp only [numL] at h
      simp only [w,numL_append]
      omega
    have hreach := ih (decF f j w) (decF_dyck hd hdyck) (decF_sizes hs hnw)
    rw [← hsum,join_decF] at hreach
    let a := preJoin f 0 j++p
    let b := q++tailJoin f j k
    have hab : Reach (paint e (a++b)) := by
      simpa [a,b,w,List.append_assoc] using hreach
    have hx : ∀ i, numX (f i)=s i := fun i => (dyck_equal (hd i)).symm.trans (hs i)
    have hpre := numX_preJoin hx j
    have han : numX a=e := by simp [a,numX_append,hpre,hpx,hrank]
    have hu := undo_A han hab
    rw [← hsum,join_one,hpq]
    simpa [a,b,List.append_assoc] using hu

-- The full sufficient direction, for every actual Dyck-factor word.
theorem all_order_sufficient (e : Nat) (f : Factors)
    (hd : ∀ i, Dyck (f i))
    (hs : Supported e (fun i => numL (f i)))
    (hg : Good e (fun i => numL (f i))) :
    Reach (paint e (join f 0 (2*e))) :=
  reduces_reach (good_reduces e _ hs hg) f hd (fun _ => rfl)

theorem zero_defect_sufficient (f : Factors) (hd : ∀ i, Dyck (f i))
    (hs : Supported 0 (fun i => numL (f i))) : Reach (paint 0 (join f 0 0)) :=
  reduces_reach (supported_zero_reduces hs) f hd (fun _ => rfl)

#print axioms zero_defect_sufficient
#print axioms first_peak
#print axioms last_down_replace
#print axioms undo_A
#print axioms undo_B
#print axioms reduces_reach
#print axioms all_order_sufficient

end LuckyCanonical43
