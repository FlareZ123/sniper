
import Std
set_option maxHeartbeats 0

def local3 (v x : Nat) : Nat :=
  if v=0 then (x+1)%3 else (x+2)%3

def local5 (v x : Nat) : Nat :=
  if v=0 then (x+2)%5 else (2*x+2)%5

def tail3 (s x : Nat) : Nat :=
  match s with
  | 0 => ([1,2,0] : List Nat)[x]?.getD 0
  | 1 => ([1,3,0,2] : List Nat)[x]?.getD 0
  | _ => ([1,3,0,4,2] : List Nat)[x]?.getD 0

def tail5 (s x : Nat) : Nat :=
  match s with
  | 0 => ([2,3,4,0,1] : List Nat)[x]?.getD 0
  | 1 => ([2,3,5,0,4,1] : List Nat)[x]?.getD 0
  | 2 => ([2,3,1,5,6,4,0] : List Nat)[x]?.getD 0
  | 3 => ([2,3,1,5,6,7,0,4] : List Nat)[x]?.getD 0
  | _ => ([2,3,1,5,6,8,0,7,4] : List Nat)[x]?.getD 0

def LocalOK (b a : Nat) (f : Nat → Nat) : Prop :=
  (∀ x : Fin b, f x < b ∧ a ≤ x.val + f x ∧ x.val + f x < a+b) ∧
  (∀ x y : Fin b, f x = f y → x = y) ∧
  (∀ x y : Fin b, x.val + f x = y.val + f y → x = y)

def TailOK (b a s : Nat) (f : Nat → Nat) : Prop :=
  (∀ x : Fin (b+s), f x < b+s ∧ a ≤ x.val + f x ∧ x.val + f x < a+b+2*s) ∧
  (∀ x y : Fin (b+s), f x = f y → x = y) ∧
  (∀ x y : Fin (b+s), x.val + f x = y.val + f y → x = y) ∧
  (∀ (x : Fin (b+s)) (y : Fin s), x.val + f x ≠ 2*y.val+2*a+1) ∧
  (∀ y : Fin s, 2*y.val+a+1 < b+2*s)

theorem local3ok (v : Nat) : LocalOK 3 1 (local3 v) := by
  by_cases h : v=0
  · subst v; unfold LocalOK; decide
  · have hh : local3 v = local3 1 := by funext x; simp [local3,h]
    rw [hh]; unfold LocalOK; decide

theorem local5ok (v : Nat) : LocalOK 5 2 (local5 v) := by
  by_cases h : v=0
  · subst v; unfold LocalOK; decide
  · have hh : local5 v = local5 1 := by funext x; simp [local5,h]
    rw [hh]; unfold LocalOK; decide

theorem tail3ok (s : Nat) (hs : s<3) : TailOK 3 1 s (tail3 s) := by
  have h : s=0 ∨ s=1 ∨ s=2 := by omega
  rcases h with h|h|h <;> subst s <;> unfold TailOK <;> decide

theorem tail5ok (s : Nat) (hs : s<5) : TailOK 5 2 s (tail5 s) := by
  have h : s=0 ∨ s=1 ∨ s=2 ∨ s=3 ∨ s=4 := by omega
  rcases h with h|h|h|h|h <;> subst s <;> unfold TailOK <;> decide

-- We use column f(i) and raw sum i+f(i), shifted by t=(n−1)/2.
def Additive (n t : Nat) (f : Nat → Nat) : Prop :=
  (∀ i, i<n → f i<n ∧ t ≤ i+f i ∧ i+f i<n+t) ∧
  (∀ i j, i<n → j<n → f i=f j → i=j) ∧
  (∀ i j, i<n → j<n → i+f i=j+f j → i=j)

def block (b _a L s : Nat) (lo tail : Nat → Nat) (variant : Nat → Nat) (i : Nat) : Nat :=
  if i<L then
    L+s+b*(i/b)+(if i<b then variant (i%b) else lo (i%b))
  else if i<L+b+s then
    2*L+s+tail (i-L)
  else if i<2*L+b+s then
    let x := i-(L+b+s)
    b*(x/b)+lo (x%b)
  else
    L+(i-(2*L+b+s))

theorem block3valid (L s v : Nat) (hs:s<3) (hL:L%3=0) :
    Additive (2*L+3+2*s) (L+s+1) (block 3 1 L s (local3 0) (tail3 s) (local3 v)) := by
  let f := block 3 1 L s (local3 0) (tail3 s) (local3 v)
  let d := fun i : Nat => local3 (if i<3 then v else 0) (i%3)
  change Additive (2*L+3+2*s) (L+s+1) f
  have hd (i : Nat) (hi : i<L) : (i<L ∧ f i = L+s+3*(i/3)+d i ∧ d i<3 ∧ 1≤i%3+d i ∧ i%3+d i<4) := by
    have H := (local3ok (if i<3 then v else 0)).1 ⟨i%3, by omega⟩
    refine ⟨hi, ?_, ?_⟩
    · simp [f,block,hi,d]; split <;> simp_all
    · simpa [d] using H
  have hr (i : Nat) (hi : L≤i) (hj:i<L+3+s) : (L≤i ∧ i<L+3+s ∧ f i=2*L+s+tail3 s (i-L) ∧ tail3 s (i-L)<3+s ∧ 1≤i-L+tail3 s (i-L) ∧ i-L+tail3 s (i-L)<4+2*s) := by
    have H := (tail3ok s hs).1 ⟨i-L, by omega⟩
    refine ⟨hi,hj,?_,?_⟩
    · simp [f,block,show ¬i<L by omega,hj]
    · simpa using H
  have he (i : Nat) (hi : L+3+s≤i) (hj:i<2*L+3+s) : (L+3+s≤i ∧ i<2*L+3+s ∧ f i=3*((i-(L+3+s))/3)+local3 0 ((i-(L+3+s))%3) ∧ local3 0 ((i-(L+3+s))%3)<3 ∧ 1≤(i-(L+3+s))%3+local3 0 ((i-(L+3+s))%3) ∧ (i-(L+3+s))%3+local3 0 ((i-(L+3+s))%3)<4) := by
    have H := (local3ok 0).1 ⟨(i-(L+3+s))%3, by omega⟩
    refine ⟨hi,hj,?_,?_⟩
    · simp [f,block,show ¬i<L by omega,show ¬i<L+3+s by omega,hj]
    · simpa using H
  have hz (i : Nat) (hi : 2*L+3+s≤i) : (2*L+3+s≤i ∧ f i=L+(i-(2*L+3+s))) := by
    refine ⟨hi,?_⟩
    simp [f,block,show ¬i<L by omega,show ¬i<L+3+s by omega,show ¬i<2*L+3+s by omega]
  have desc (i : Nat) : (i<L ∧ f i = L+s+3*(i/3)+d i ∧ d i<3 ∧ 1≤i%3+d i ∧ i%3+d i<4) ∨ (L≤i ∧ i<L+3+s ∧ f i=2*L+s+tail3 s (i-L) ∧ tail3 s (i-L)<3+s ∧ 1≤i-L+tail3 s (i-L) ∧ i-L+tail3 s (i-L)<4+2*s) ∨ (L+3+s≤i ∧ i<2*L+3+s ∧ f i=3*((i-(L+3+s))/3)+local3 0 ((i-(L+3+s))%3) ∧ local3 0 ((i-(L+3+s))%3)<3 ∧ 1≤(i-(L+3+s))%3+local3 0 ((i-(L+3+s))%3) ∧ (i-(L+3+s))%3+local3 0 ((i-(L+3+s))%3)<4) ∨ (2*L+3+s≤i ∧ f i=L+(i-(2*L+3+s))) := by
    by_cases H:i<L
    · exact Or.inl (hd i H)
    · by_cases H2:i<L+3+s
      · exact Or.inr (Or.inl (hr i (by omega) H2))
      · by_cases H3:i<2*L+3+s
        · exact Or.inr (Or.inr (Or.inl (he i (by omega) H3)))
        · exact Or.inr (Or.inr (Or.inr (hz i (by omega))))
  refine ⟨?_,?_,?_⟩
  · intro i hi
    rcases desc i with ⟨h1,h2,h3,h4,h5⟩|⟨h1,h2,h3,h4,h5,h6⟩|⟨h1,h2,h3,h4,h5,h6⟩|⟨h1,h2⟩
    all_goals omega
  · intro i j hi hj eq
    rcases desc i with ⟨i1,i2,i3,i4,i5⟩|⟨i1,i2,i3,i4,i5,i6⟩|⟨i1,i2,i3,i4,i5,i6⟩|⟨i1,i2⟩
    all_goals rcases desc j with ⟨j1,j2,j3,j4,j5⟩|⟨j1,j2,j3,j4,j5,j6⟩|⟨j1,j2,j3,j4,j5,j6⟩|⟨j1,j2⟩
    all_goals try omega
    · have hq : i/3=j/3 := by omega
      have hv : (if i<3 then v else 0) = (if j<3 then v else 0) := by
        by_cases H:i<3 <;> simp [H,show (j<3) ↔ (i<3) by omega]
      have hval : local3 (if i<3 then v else 0) (i%3) = local3 (if i<3 then v else 0) (j%3) := by
        have h : d i=d j := by omega
        simpa [d,←hv] using h
      have HH := (local3ok (if i<3 then v else 0)).2.1 ⟨i%3,by omega⟩ ⟨j%3,by omega⟩ hval
      have H := congrArg Fin.val HH
      change i%3=j%3 at H
      omega
    · have hval : tail3 s (i-L)=tail3 s (j-L) := by omega
      have HH := (tail3ok s hs).2.1 ⟨i-L,by omega⟩ ⟨j-L,by omega⟩ hval
      have H := congrArg Fin.val HH
      change i-L=j-L at H
      omega
    · have hq : (i-(L+3+s))/3=(j-(L+3+s))/3 := by omega
      have hval : local3 0 ((i-(L+3+s))%3)=local3 0 ((j-(L+3+s))%3) := by omega
      have HH := (local3ok 0).2.1 ⟨(i-(L+3+s))%3,by omega⟩ ⟨(j-(L+3+s))%3,by omega⟩ hval
      have H := congrArg Fin.val HH
      change (i-(L+3+s))%3=(j-(L+3+s))%3 at H
      omega
  · intro i j hi hj eq
    rcases desc i with ⟨i1,i2,i3,i4,i5⟩|⟨i1,i2,i3,i4,i5,i6⟩|⟨i1,i2,i3,i4,i5,i6⟩|⟨i1,i2⟩
    all_goals rcases desc j with ⟨j1,j2,j3,j4,j5⟩|⟨j1,j2,j3,j4,j5,j6⟩|⟨j1,j2,j3,j4,j5,j6⟩|⟨j1,j2⟩
    all_goals try omega
    · have hq : i/3=j/3 := by omega
      have hv : (if i<3 then v else 0) = (if j<3 then v else 0) := by
        by_cases H:i<3 <;> simp [H,show (j<3) ↔ (i<3) by omega]
      have hval : i%3+local3 (if i<3 then v else 0) (i%3) = j%3+local3 (if i<3 then v else 0) (j%3) := by
        have h : i%3+d i=j%3+d j := by omega
        simpa [d,←hv] using h
      have HH := (local3ok (if i<3 then v else 0)).2.2 ⟨i%3,by omega⟩ ⟨j%3,by omega⟩ hval
      have H := congrArg Fin.val HH
      change i%3=j%3 at H
      omega
    · have hval : i-L+tail3 s (i-L)=j-L+tail3 s (j-L) := by omega
      have HH := (tail3ok s hs).2.2.1 ⟨i-L,by omega⟩ ⟨j-L,by omega⟩ hval
      have H := congrArg Fin.val HH
      change i-L=j-L at H
      omega
    · have H := (tail3ok s hs).2.2.2.1 ⟨i-L,by omega⟩ ⟨j-(2*L+3+s),by omega⟩
      apply False.elim
      apply H
      simp
      omega
    · have hq : (i-(L+3+s))/3=(j-(L+3+s))/3 := by omega
      have hval : (i-(L+3+s))%3+local3 0 ((i-(L+3+s))%3)=(j-(L+3+s))%3+local3 0 ((j-(L+3+s))%3) := by omega
      have HH := (local3ok 0).2.2 ⟨(i-(L+3+s))%3,by omega⟩ ⟨(j-(L+3+s))%3,by omega⟩ hval
      have H := congrArg Fin.val HH
      change (i-(L+3+s))%3=(j-(L+3+s))%3 at H
      omega
    · have H := (tail3ok s hs).2.2.2.1 ⟨j-L,by omega⟩ ⟨i-(2*L+3+s),by omega⟩
      apply False.elim
      apply H
      simp
      omega

theorem block5valid (L s v : Nat) (hs:s<5) (hL:L%5=0) :
    Additive (2*L+5+2*s) (L+s+2) (block 5 2 L s (local5 0) (tail5 s) (local5 v)) := by
  let f := block 5 2 L s (local5 0) (tail5 s) (local5 v)
  let d := fun i : Nat => local5 (if i<5 then v else 0) (i%5)
  change Additive (2*L+5+2*s) (L+s+2) f
  have hd (i : Nat) (hi : i<L) : (i<L ∧ f i = L+s+5*(i/5)+d i ∧ d i<5 ∧ 2≤i%5+d i ∧ i%5+d i<7) := by
    have H := (local5ok (if i<5 then v else 0)).1 ⟨i%5, by omega⟩
    refine ⟨hi, ?_, ?_⟩
    · simp [f,block,hi,d]; split <;> simp_all
    · simpa [d] using H
  have hr (i : Nat) (hi : L≤i) (hj:i<L+5+s) : (L≤i ∧ i<L+5+s ∧ f i=2*L+s+tail5 s (i-L) ∧ tail5 s (i-L)<5+s ∧ 2≤i-L+tail5 s (i-L) ∧ i-L+tail5 s (i-L)<7+2*s) := by
    have H := (tail5ok s hs).1 ⟨i-L, by omega⟩
    refine ⟨hi,hj,?_,?_⟩
    · simp [f,block,show ¬i<L by omega,hj]
    · simpa using H
  have he (i : Nat) (hi : L+5+s≤i) (hj:i<2*L+5+s) : (L+5+s≤i ∧ i<2*L+5+s ∧ f i=5*((i-(L+5+s))/5)+local5 0 ((i-(L+5+s))%5) ∧ local5 0 ((i-(L+5+s))%5)<5 ∧ 2≤(i-(L+5+s))%5+local5 0 ((i-(L+5+s))%5) ∧ (i-(L+5+s))%5+local5 0 ((i-(L+5+s))%5)<7) := by
    have H := (local5ok 0).1 ⟨(i-(L+5+s))%5, by omega⟩
    refine ⟨hi,hj,?_,?_⟩
    · simp [f,block,show ¬i<L by omega,show ¬i<L+5+s by omega,hj]
    · simpa using H
  have hz (i : Nat) (hi : 2*L+5+s≤i) : (2*L+5+s≤i ∧ f i=L+(i-(2*L+5+s))) := by
    refine ⟨hi,?_⟩
    simp [f,block,show ¬i<L by omega,show ¬i<L+5+s by omega,show ¬i<2*L+5+s by omega]
  have desc (i : Nat) : (i<L ∧ f i = L+s+5*(i/5)+d i ∧ d i<5 ∧ 2≤i%5+d i ∧ i%5+d i<7) ∨ (L≤i ∧ i<L+5+s ∧ f i=2*L+s+tail5 s (i-L) ∧ tail5 s (i-L)<5+s ∧ 2≤i-L+tail5 s (i-L) ∧ i-L+tail5 s (i-L)<7+2*s) ∨ (L+5+s≤i ∧ i<2*L+5+s ∧ f i=5*((i-(L+5+s))/5)+local5 0 ((i-(L+5+s))%5) ∧ local5 0 ((i-(L+5+s))%5)<5 ∧ 2≤(i-(L+5+s))%5+local5 0 ((i-(L+5+s))%5) ∧ (i-(L+5+s))%5+local5 0 ((i-(L+5+s))%5)<7) ∨ (2*L+5+s≤i ∧ f i=L+(i-(2*L+5+s))) := by
    by_cases H:i<L
    · exact Or.inl (hd i H)
    · by_cases H2:i<L+5+s
      · exact Or.inr (Or.inl (hr i (by omega) H2))
      · by_cases H3:i<2*L+5+s
        · exact Or.inr (Or.inr (Or.inl (he i (by omega) H3)))
        · exact Or.inr (Or.inr (Or.inr (hz i (by omega))))
  refine ⟨?_,?_,?_⟩
  · intro i hi
    rcases desc i with ⟨h1,h2,h3,h4,h5⟩|⟨h1,h2,h3,h4,h5,h6⟩|⟨h1,h2,h3,h4,h5,h6⟩|⟨h1,h2⟩
    all_goals omega
  · intro i j hi hj eq
    rcases desc i with ⟨i1,i2,i3,i4,i5⟩|⟨i1,i2,i3,i4,i5,i6⟩|⟨i1,i2,i3,i4,i5,i6⟩|⟨i1,i2⟩
    all_goals rcases desc j with ⟨j1,j2,j3,j4,j5⟩|⟨j1,j2,j3,j4,j5,j6⟩|⟨j1,j2,j3,j4,j5,j6⟩|⟨j1,j2⟩
    all_goals try omega
    · have hq : i/5=j/5 := by omega
      have hv : (if i<5 then v else 0) = (if j<5 then v else 0) := by
        by_cases H:i<5 <;> simp [H,show (j<5) ↔ (i<5) by omega]
      have hval : local5 (if i<5 then v else 0) (i%5) = local5 (if i<5 then v else 0) (j%5) := by
        have h : d i=d j := by omega
        simpa [d,←hv] using h
      have HH := (local5ok (if i<5 then v else 0)).2.1 ⟨i%5,by omega⟩ ⟨j%5,by omega⟩ hval
      have H := congrArg Fin.val HH
      change i%5=j%5 at H
      omega
    · have hval : tail5 s (i-L)=tail5 s (j-L) := by omega
      have HH := (tail5ok s hs).2.1 ⟨i-L,by omega⟩ ⟨j-L,by omega⟩ hval
      have H := congrArg Fin.val HH
      change i-L=j-L at H
      omega
    · have hq : (i-(L+5+s))/5=(j-(L+5+s))/5 := by omega
      have hval : local5 0 ((i-(L+5+s))%5)=local5 0 ((j-(L+5+s))%5) := by omega
      have HH := (local5ok 0).2.1 ⟨(i-(L+5+s))%5,by omega⟩ ⟨(j-(L+5+s))%5,by omega⟩ hval
      have H := congrArg Fin.val HH
      change (i-(L+5+s))%5=(j-(L+5+s))%5 at H
      omega
  · intro i j hi hj eq
    rcases desc i with ⟨i1,i2,i3,i4,i5⟩|⟨i1,i2,i3,i4,i5,i6⟩|⟨i1,i2,i3,i4,i5,i6⟩|⟨i1,i2⟩
    all_goals rcases desc j with ⟨j1,j2,j3,j4,j5⟩|⟨j1,j2,j3,j4,j5,j6⟩|⟨j1,j2,j3,j4,j5,j6⟩|⟨j1,j2⟩
    all_goals try omega
    · have hq : i/5=j/5 := by omega
      have hv : (if i<5 then v else 0) = (if j<5 then v else 0) := by
        by_cases H:i<5 <;> simp [H,show (j<5) ↔ (i<5) by omega]
      have hval : i%5+local5 (if i<5 then v else 0) (i%5) = j%5+local5 (if i<5 then v else 0) (j%5) := by
        have h : i%5+d i=j%5+d j := by omega
        simpa [d,←hv] using h
      have HH := (local5ok (if i<5 then v else 0)).2.2 ⟨i%5,by omega⟩ ⟨j%5,by omega⟩ hval
      have H := congrArg Fin.val HH
      change i%5=j%5 at H
      omega
    · have hval : i-L+tail5 s (i-L)=j-L+tail5 s (j-L) := by omega
      have HH := (tail5ok s hs).2.2.1 ⟨i-L,by omega⟩ ⟨j-L,by omega⟩ hval
      have H := congrArg Fin.val HH
      change i-L=j-L at H
      omega
    · have H := (tail5ok s hs).2.2.2.1 ⟨i-L,by omega⟩ ⟨j-(2*L+5+s),by omega⟩
      apply False.elim
      apply H
      simp
      omega
    · have hq : (i-(L+5+s))/5=(j-(L+5+s))/5 := by omega
      have hval : (i-(L+5+s))%5+local5 0 ((i-(L+5+s))%5)=(j-(L+5+s))%5+local5 0 ((j-(L+5+s))%5) := by omega
      have HH := (local5ok 0).2.2 ⟨(i-(L+5+s))%5,by omega⟩ ⟨(j-(L+5+s))%5,by omega⟩ hval
      have H := congrArg Fin.val HH
      change (i-(L+5+s))%5=(j-(L+5+s))%5 at H
      omega
    · have H := (tail5ok s hs).2.2.2.1 ⟨j-L,by omega⟩ ⟨i-(2*L+5+s),by omega⟩
      apply False.elim
      apply H
      simp
      omega

theorem block_same_outside (b a L s : Nat) (lo tail v w : Nat → Nat)
    (i : Nat) (hi : b≤i) :
    block b a L s lo tail v i = block b a L s lo tail w i := by
  simp [block,show ¬i<b by omega]

theorem block_first3 (L s v i : Nat) (hL:3≤L) (hi:i<3) :
    block 3 1 L s (local3 0) (tail3 s) (local3 v) i=L+s+local3 v i := by
  have hh : i<L := by omega
  have hdiv:i/3=0 := by omega
  have hmod:i%3=i := by omega
  simp [block,hh,hi,hdiv,hmod]

theorem block_first5 (L s v i : Nat) (hL:5≤L) (hi:i<5) :
    block 5 2 L s (local5 0) (tail5 s) (local5 v) i=L+s+local5 v i := by
  have hh : i<L := by omega
  have hdiv:i/5=0 := by omega
  have hmod:i%5=i := by omega
  simp [block,hh,hi,hdiv,hmod]

theorem all_orders3 (t v : Nat) (ht:4≤t) :
    let L:=3*((t-1)/3)
    let s:=(t-1)%3
    Additive (2*t+1) t (block 3 1 L s (local3 0) (tail3 s) (local3 v)) ∧ 3≤L := by
  dsimp
  have h := block3valid (3*((t-1)/3)) ((t-1)%3) v (by omega) (by omega)
  have hn : 2*(3*((t-1)/3))+3+2*((t-1)%3)=2*t+1 := by omega
  have hh : 3*((t-1)/3)+(t-1)%3+1=t := by omega
  rw [hn,hh] at h
  exact ⟨h,by omega⟩

theorem all_orders5 (t v : Nat) (ht:7≤t) :
    let L:=5*((t-2)/5)
    let s:=(t-2)%5
    Additive (2*t+1) t (block 5 2 L s (local5 0) (tail5 s) (local5 v)) ∧ 5≤L := by
  dsimp
  have h := block5valid (5*((t-2)/5)) ((t-2)%5) v (by omega) (by omega)
  have hn : 2*(5*((t-2)/5))+5+2*((t-2)%5)=2*t+1 := by omega
  have hh : 5*((t-2)/5)+(t-2)%5+2=t := by omega
  rw [hn,hh] at h
  exact ⟨h,by omega⟩

#print axioms all_orders3
#print axioms all_orders5
#print axioms block_same_outside
#print axioms block_first3
#print axioms block_first5
