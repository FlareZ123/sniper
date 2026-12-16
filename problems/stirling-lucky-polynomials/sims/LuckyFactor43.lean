
import LuckyPath43
set_option linter.unusedSimpArgs false
namespace LuckyFactor43
open LuckyCanonical43 LuckyPath43 LuckyReduction43 LuckyNecessity43
open LuckyGap43 (Color Reach)
open Mark

def plen (f : Factors) (i : Nat) : Nat := (preJoin f 0 i).length

theorem plen_succ (f : Factors) (i : Nat) :
    plen f (i+1)=plen f i+(f i).length+1 := by
  simp [plen,preJoin_succ_end]
  omega

theorem plen_mono (f : Factors) {i j : Nat} (h : i≤j) : plen f i≤plen f j := by
  induction j with
  | zero =>
    have hi : i=0 := by omega
    subst i
    exact Nat.le_refl _
  | succ j ih =>
    by_cases he : i=j+1
    · simp [he]
    · have hp := ih (by omega)
      rw [plen_succ]
      omega

theorem preJoin_length (f : Factors) (a i : Nat) :
    (preJoin f a i).length≥i := by
  induction i generalizing a with
  | zero => exact Nat.le_refl _
  | succ i ih =>
    simp [preJoin]
    have h := ih (a+1)
    omega

theorem plen_lower (f : Factors) (i : Nat) (hs : 0<numL (f 0))
    (hd : Dyck (f 0)) (hi : 0<i) : i+2≤plen f i := by
  cases i with
  | zero => omega
  | succ i =>
    have h := preJoin_length f 1 i
    have hl := dyck_length hd
    simp [plen,preJoin]
    omega

theorem preJoin_height (f : Factors) (hd : ∀ i, Dyck (f i)) (a i : Nat) :
    height (preJoin f a i)=-(i:Int) := by
  induction i generalizing a with
  | zero => rfl
  | succ i ih =>
    simp only [preJoin,height_append,dyck_height (hd a),ih]
    have h : height [X] = -1 := by decide
    rw [h]
    omega

theorem join_height (f : Factors) (hd : ∀ i, Dyck (f i)) (a n : Nat) :
    height (join f a n)=-(n:Int) := by
  induction n generalizing a with
  | zero => simpa [join] using dyck_height (hd a)
  | succ n ih =>
    simp only [join,height_append,dyck_height (hd a),ih]
    have h : height [X] = -1 := by decide
    rw [h]
    omega

theorem preJoin_take (f : Factors) {i n : Nat} (hi : i≤n) :
    (join f 0 n).take (plen f i)=preJoin f 0 i := by
  rw [show n=i+(n-i) by omega,join_split]
  exact prefix_take _ _

theorem plen_bound (f : Factors) {i n : Nat} (hi : i≤n) :
    plen f i≤(join f 0 n).length := by
  rw [show n=i+(n-i) by omega,join_split]
  simp [plen]

-- Every insertion gap belongs to a unique Dyck factor (before its
-- following separator, or after the preceding separator).
theorem locate_gap (f : Factors) (a n : Nat) (p q : Word)
    (h : join f a n=p++q) :
    ∃ j k x y, j+k=n ∧ f (a+j)=x++y ∧
      p=preJoin f a j++x ∧ q=y++tailJoin f (a+j) k := by
  induction n generalizing a p q with
  | zero =>
    exact ⟨0,0,p,q,rfl,by simpa [join] using h,by simp [preJoin],
      by simp [tailJoin]⟩
  | succ n ih =>
    by_cases hp : p.length≤(f a).length
    · obtain ⟨t,ht,hq⟩ := split_append_left (f a) (tailJoin f a (n+1)) p q
        (by rwa [← join_tail]) hp
      exact ⟨0,n+1,p,t,by omega,by simpa using ht,by simp [preJoin],by simpa using hq⟩
    · rcases split_append (f a) (X::join f (a+1) n) p q
        (by simpa [join,List.append_assoc] using h) with ⟨t,ht,hq⟩|⟨t,ht,hq⟩
      · have hh := congrArg List.length ht
        simp at hh
        omega
      · cases t with
        | nil =>
          simp at ht
          rw [ht] at hp
          exact False.elim (hp (Nat.le_refl _))
        | cons d t =>
          simp only [List.cons_append,List.cons.injEq] at hq
          obtain ⟨hd,hq⟩ := hq
          subst d
          obtain ⟨j,k,x,y,hjk,hf,ht',hq'⟩ := ih (a+1) t q hq
          refine ⟨j+1,k,x,y,by omega,?_,?_,?_⟩
          · simpa [show a+(j+1)=a+1+j by omega] using hf
          · rw [ht,ht']
            simp [preJoin,List.append_assoc]
          · simpa [show a+(j+1)=a+1+j by omega] using hq'

def splitF (f : Factors) (a : Nat) (x y z : Word) (i : Nat) : Word :=
  if i<a then f i
  else if i=a then x
  else if i=a+1 then y
  else if i=a+2 then z
  else f (i-2)

theorem splitF_lt (f : Factors) (a : Nat) (x y z : Word) (i : Nat) (hi : i<a) :
    splitF f a x y z i=f i := by simp [splitF,hi]
@[simp] theorem splitF_0 (f : Factors) (a : Nat) (x y z : Word) :
    splitF f a x y z a=x := by simp [splitF]
@[simp] theorem splitF_1 (f : Factors) (a : Nat) (x y z : Word) :
    splitF f a x y z (a+1)=y := by simp [splitF,show ¬a+1<a by omega]
@[simp] theorem splitF_2 (f : Factors) (a : Nat) (x y z : Word) :
    splitF f a x y z (a+2)=z := by simp [splitF,show ¬a+2<a by omega]
theorem splitF_gt (f : Factors) (a : Nat) (x y z : Word) (i : Nat) (hi : a+2<i) :
    splitF f a x y z i=f (i-2) := by
  simp [splitF,show ¬i<a by omega,show i≠a by omega,
    show i≠a+1 by omega,show i≠a+2 by omega]

theorem splitF_sizes (f : Factors) (a : Nat) (x y z : Word) (i : Nat) :
    numL (splitF f a x y z i)=split3 (fun i => numL (f i)) a (numL x) (numL y) (numL z) i := by
  unfold splitF split3
  split <;> try rfl
  split <;> try rfl
  split <;> try rfl
  split <;> rfl

theorem splitF_dyck (f : Factors) (hd : ∀ i, Dyck (f i))
    (a : Nat) (x y z : Word) (hx : Dyck x) (hy : Dyck y) (hz : Dyck z) :
    ∀ i, Dyck (splitF f a x y z i) := by
  intro i
  unfold splitF
  split
  · exact hd _
  · split
    · exact hx
    · split
      · exact hy
      · split
        · exact hz
        · exact hd _

theorem splitF_join (f : Factors) (a k : Nat) (x y z : Word) :
    join (splitF f a x y z) 0 (a+2+k)
      =preJoin f 0 a++x++[X]++y++[X]++z++tailJoin f a k := by
  rw [join_three]
  rw [preJoin_congr (f:=splitF f a x y z) (g:=f)
        (fun i _ hi => splitF_lt f a x y z i (by omega))]
  simp only [splitF_0,splitF_1,splitF_2]
  have ht : tailJoin (splitF f a x y z) (a+2) k=tailJoin f a k := by
    cases k with
    | zero => rfl
    | succ k =>
      simp only [tailJoin]
      rw [join_shift (f:=splitF f a x y z) (g:=f) (a:=a+2+1) (b:=a+1)
          (fun t _ => by
            rw [splitF_gt _ _ _ _ _ _ (by omega)]
            congr 1
            omega)]
  rw [ht]

theorem decF_plen_left (f : Factors) (a : Nat) (w : Word) (i : Nat) (hi : i≤a) :
    plen (decF f a w) i=plen f i := by
  unfold plen
  rw [preJoin_congr (f:=decF f a w) (g:=f)
        (fun j _ hj => by simp [decF,show j≠a by omega])]

theorem decF_plen_right (f : Factors) (a : Nat) (w : Word)
    (hw : w.length=(f a).length+2) (i : Nat) (hi : a<i) :
    plen (decF f a w) i=plen f i+2 := by
  induction i with
  | zero => omega
  | succ i ih =>
    rw [plen_succ,plen_succ]
    by_cases he : i=a
    · subst i
      rw [decF_plen_left f a w a (by omega)]
      simp [decF,hw]
      omega
    · rw [ih (by omega)]
      simp [decF,he]
      omega

theorem splitF_plen_left (f : Factors) (a : Nat) (x y z : Word) (i : Nat) (hi : i≤a) :
    plen (splitF f a x y z) i=plen f i := by
  unfold plen
  rw [preJoin_congr (f:=splitF f a x y z) (g:=f)
      (fun j _ hj => splitF_lt f a x y z j (by omega))]

theorem splitF_plen_two (f : Factors) (a : Nat) (x y z : Word) :
    plen (splitF f a x y z) (a+2)=plen f a+(x++[X]++y++[X]).length := by
  rw [show a+2=(a+1)+1 by omega,plen_succ,plen_succ,splitF_plen_left f a x y z a (by omega)]
  simp
  omega

theorem splitF_plen_right (f : Factors) (a : Nat) (x y z : Word)
    (hw : x.length+y.length+z.length=(f a).length)
    (i : Nat) (hi : a+2<i) :
    plen (splitF f a x y z) i=plen f (i-2)+2 := by
  induction i with
  | zero => omega
  | succ i ih =>
    rw [plen_succ]
    by_cases he : i=a+2
    · subst i
      rw [splitF_plen_two]
      rw [show a+2+1-2=a+1 by omega,plen_succ]
      simp
      omega
    · rw [ih (by omega)]
      rw [splitF_gt _ _ _ _ _ _ (by omega)]
      rw [show i+1-2=(i-2)+1 by omega,plen_succ]
      omega

-- At an insertion gap p, the old factor start lies no later than p,
-- and the following factor start lies strictly after p.
theorem locate_bounds (f : Factors) (a : Nat) (p x y : Word)
    (hp : p=preJoin f 0 a++x) (hf : f a=x++y) :
    plen f a≤p.length ∧ p.length<plen f (a+1) := by
  rw [hp,plen_succ,hf]
  simp [plen]
  omega

theorem height_upper {w : CWord} {f : Factors} {n i : Nat}
    (hw : proj w=join f 0 n) (hd : ∀ j, Dyck (f j)) (hi : i≤n) :
    weight (w.take (plen f i))≤2*(cntU w:Int)-(i:Int) := by
  rw [weight_identity,proj_take,hw,preJoin_take f hi,preJoin_height f hd]
  have h := cntU_take_le w (plen f i)
  omega

theorem cntU_take_mono (w : CWord) {i j : Nat} (h : i≤j) :
    cntU (w.take i)≤cntU (w.take j) := by
  have hh := cntU_take_le (w.take j) i
  simpa [List.take_take,Nat.min_eq_left h] using hh

-- A step inserts weight-zero peak. Exact prefix alignment suffices.
theorem weight_A_left (pre suf : CWord) {i : Nat} (hi : i≤pre.length) :
    weight ((pre++suf).take i) = weight ((pre++[Color.L,Color.H]++suf).take i) := by
  rw [List.take_append_of_le_length hi]
  rw [List.append_assoc,List.take_append_of_le_length hi]

theorem take_after {α : Type} (p q : List α) {i : Nat} (hi : p.length≤i) :
    (p++q).take i=p++q.take (i-p.length) := by
  rw [List.take_append,List.take_of_length_le hi]

theorem weight_A_right (pre suf : CWord) {i : Nat} (hi : pre.length≤i) :
    weight ((pre++suf).take i)=weight ((pre++[Color.L,Color.H]++suf).take (i+2)) := by
  rw [take_after pre suf hi,
      take_after (pre++[Color.L,Color.H]) suf (by simp; omega)]
  simp only [List.length_append,List.length_cons,List.length_nil,weight_append]
  have h : weight [Color.L,Color.H]=0 := by decide
  rw [h,show i+2-(pre.length+(0+1+1))=i-pre.length by omega]
  omega

-- B step raises one earlier letter's weight by 2, then inserts
-- a pair of total weight -2. Existing prefix weights never decrease.
theorem weight_B_left (pre mid suf : CWord) {i : Nat}
    (hi : i≤(pre++[Color.H]++mid).length) :
    weight ((pre++[Color.H]++mid++suf).take i)≤
      weight ((pre++[Color.U]++mid++[Color.H,Color.H]++suf).take i) := by
  rw [List.take_append_of_le_length hi]
  rw [List.append_assoc (pre++[Color.U]++mid)]
  have hi' : i≤(pre++[Color.U]++mid).length := by simpa using hi
  rw [List.take_append_of_le_length hi']
  by_cases hp : i≤pre.length
  · rw [List.append_assoc pre [Color.H] mid,List.append_assoc pre [Color.U] mid,
        List.take_append_of_le_length hp,List.take_append_of_le_length hp]
    exact Int.le_refl _
  · have hh : pre.length<i := by omega
    rw [take_after (pre++[Color.H]) mid (by simp; omega),
        take_after (pre++[Color.U]) mid (by simp; omega)]
    simp only [List.length_append,List.length_cons,List.length_nil,weight_append]
    have hwH : weight [Color.H] = -1 := by decide
    have hwU : weight [Color.U]=1 := by decide
    rw [hwH,hwU]
    omega

theorem weight_B_right (pre mid suf : CWord) {i : Nat}
    (hi : (pre++[Color.H]++mid).length≤i) :
    weight ((pre++[Color.H]++mid++suf).take i)=
      weight ((pre++[Color.U]++mid++[Color.H,Color.H]++suf).take (i+2)) := by
  rw [take_after (pre++[Color.H]++mid) suf hi,
      take_after (pre++[Color.U]++mid++[Color.H,Color.H]) suf (by simp at hi ⊢; omega)]
  simp only [List.length_append,List.length_cons,List.length_nil,weight_append]
  have hH : weight [Color.H] = -1 := by decide
  have hU : weight [Color.U]=1 := by decide
  have hHH : weight [Color.H,Color.H] = -2 := by decide
  rw [hH,hU,hHH]
  rw [show i+2-(pre.length+(0+1)+mid.length+(0+1+1))=
      i-(pre.length+(0+1)+mid.length) by omega]
  omega

theorem cntU_B_middle (pre mid suf : CWord) {i j : Nat}
    (hi : i≤(pre++[Color.H]++mid).length)
    (hj : (pre++[Color.H]++mid).length≤j) :
    cntU ((pre++[Color.H]++mid++suf).take i)+1≤
      cntU ((pre++[Color.U]++mid++[Color.H,Color.H]++suf).take j) := by
  let k := (pre++[Color.H]++mid).length
  have h1 := cntU_take_mono (pre++[Color.H]++mid++suf) (i:=i) (j:=k) hi
  have h2 := cntU_take_mono (pre++[Color.U]++mid++[Color.H,Color.H]++suf) (i:=k) (j:=j) hj
  have hk : k=(pre++[Color.U]++mid).length := by simp [k]; omega
  rw [show k=(pre++[Color.H]++mid).length by rfl,prefix_take] at h1
  rw [hk,List.append_assoc (pre++[Color.U]++mid),prefix_take] at h2
  simp only [cntU_append] at h1 h2
  have hH : cntU [Color.H]=0 := by decide
  have hU : cntU [Color.U]=1 := by decide
  rw [hH] at h1
  rw [hU] at h2
  rw [List.append_assoc (pre++[Color.U]++mid)]
  omega

end LuckyFactor43
