import Std

namespace CircularChains10
abbrev Word := List Bool

def wrap (w : Word) : Word := [true] ++ w ++ [false]

inductive Dyck : Word → Prop where
  | nil : Dyck []
  | join {a b : Word} : Dyck a → Dyck b → Dyck (wrap a ++ b)

theorem dyck_wrap {a : Word} (ha : Dyck a) : Dyck (wrap a) := by
  have h := Dyck.join ha Dyck.nil
  simpa using h

theorem dyck_append {a b : Word} (ha : Dyck a) (hb : Dyck b) : Dyck (a++b) := by
  induction ha with
  | nil => simpa using hb
  | @join a c ha hc iha ihc =>
    rw [List.append_assoc]
    exact Dyck.join ha ihc

theorem dyck_even {a : Word} (ha : Dyck a) : a.length % 2 = 0 := by
  induction ha with
  | nil => rfl
  | @join a b ha hb ia ib =>
    simp [wrap] at *
    omega

structure NF where
  zeros : List Word
  center : Word
  ones : List Word
  deriving Repr, DecidableEq

def empty : NF := ⟨[],[],[]⟩

def good (n : NF) : Prop := (∀ b ∈ n.zeros, Dyck b) ∧ Dyck n.center ∧ (∀ b ∈ n.ones, Dyck b)

def zrender (zs : List Word) : Word := zs.reverse.flatMap (fun b => b ++ [false])
def orender (os : List Word) : Word := os.reverse.flatMap (fun b => true :: b)

def render (n : NF) : Word := zrender n.zeros ++ n.center ++ orender n.ones

def signature (n : NF) : List Word := n.zeros.reverse ++ [n.center] ++ n.ones.reverse

def addBlock (n : NF) (b : Word) : NF :=
  match n.ones with
  | [] => {n with center := n.center ++ b}
  | a::os => {n with ones := (a++b)::os}

def push (n : NF) (x : Bool) : NF :=
  if x then {n with ones := []::n.ones}
  else match n.ones with
    | [] => ⟨n.center::n.zeros,[],[]⟩
    | b::os => addBlock {n with ones := os} (wrap b)

def run (n : NF) (w : Word) : NF := w.foldl push n

def normal (w : Word) : NF := run empty w

theorem render_addBlock (n : NF) (b : Word) : render (addBlock n b) = render n ++ b := by
  rcases n with ⟨zs,c,os⟩
  cases os <;> simp [render,addBlock,zrender,orender,List.append_assoc]

theorem render_push (n : NF) (x : Bool) : render (push n x) = render n ++ [x] := by
  cases x
  · rcases n with ⟨zs,c,os⟩
    cases os with
    | nil => simp [push,render,zrender,orender,List.append_assoc]
    | cons b os =>
      change render (addBlock ⟨zs,c,os⟩ (wrap b)) = _
      rw [render_addBlock]
      simp [render,zrender,orender,wrap,List.append_assoc]
  · rcases n with ⟨zs,c,os⟩
    simp [push,render,zrender,orender,List.append_assoc]

theorem render_run (n : NF) (w : Word) : render (run n w) = render n ++ w := by
  induction w generalizing n with
  | nil => simp [run]
  | cons x w ih =>
    change render (run (push n x) w) = _
    rw [ih,render_push]
    simp

theorem normal_render (w : Word) : render (normal w) = w := by
  rw [normal,render_run]
  simp [empty,render,zrender,orender]

theorem good_addBlock (n : NF) (b : Word) (hn : good n) (hb : Dyck b) : good (addBlock n b) := by
  rcases n with ⟨zs,c,os⟩
  cases os with
  | nil =>
    simp [addBlock,good] at hn ⊢
    exact ⟨hn.1,dyck_append hn.2 hb⟩
  | cons a os =>
    simp [addBlock,good] at hn ⊢
    exact ⟨hn.1,hn.2.1,dyck_append hn.2.2.1 hb,hn.2.2.2⟩

theorem good_push (n : NF) (x : Bool) (hn : good n) : good (push n x) := by
  rcases n with ⟨zs,c,os⟩
  cases x
  · cases os with
    | nil =>
      simp [push,good] at hn ⊢
      exact ⟨⟨hn.2,hn.1⟩,Dyck.nil⟩
    | cons b os =>
      simp [push]
      apply good_addBlock
      · simp [good] at hn ⊢
        exact ⟨hn.1,hn.2.1,hn.2.2.2⟩
      · apply dyck_wrap
        exact hn.2.2 b (by simp)
  · simp [push,good] at hn ⊢
    exact ⟨hn.1,hn.2.1,Dyck.nil,hn.2.2⟩

theorem good_run (n : NF) (w : Word) (hn : good n) : good (run n w) := by
  induction w generalizing n with
  | nil => exact hn
  | cons x w ih => exact ih (push n x) (good_push n x hn)

theorem normal_good (w : Word) : good (normal w) := by
  apply good_run
  simp [empty,good,Dyck.nil]

theorem addBlock_assoc (n : NF) (a b : Word) : addBlock (addBlock n a) b = addBlock n (a++b) := by
  rcases n with ⟨zs,c,os⟩
  cases os <;> simp [addBlock,List.append_assoc]

theorem addBlock_nil (n : NF) : addBlock n [] = n := by
  rcases n with ⟨zs,c,os⟩
  cases os <;> simp [addBlock]

theorem run_append (n : NF) (a b : Word) : run n (a++b) = run (run n a) b := by
  simp [run,List.foldl_append]

theorem run_dyck (n : NF) (w : Word) (hw : Dyck w) : run n w = addBlock n w := by
  induction hw generalizing n with
  | nil => simp [run,addBlock_nil]
  | @join a b ha hb ia ib =>
    rw [run_append,ib,wrap,run_append,run_append,ia]
    have h : run (addBlock (run n [true]) a) [false] = addBlock n (wrap a) := by
      rcases n with ⟨zs,c,os⟩
      simp [run,push,addBlock]
    rw [h,addBlock_assoc]
    rfl

#print axioms dyck_even
#print axioms normal_render
#print axioms normal_good
#print axioms run_dyck

theorem run_zblocks (start : List Word) (bs : List Word) (h : ∀ b ∈ bs, Dyck b) :
    run ⟨start,[],[]⟩ (bs.flatMap (fun b => b ++ [false])) = ⟨bs.reverse ++ start,[],[]⟩ := by
  induction bs generalizing start with
  | nil => simp [run]
  | cons b bs ih =>
    have hb := h b (by simp)
    have ht : ∀ z ∈ bs, Dyck z := fun z hz => h z (by simp [hz])
    simp only [List.flatMap_cons,run_append]
    rw [run_dyck _ _ hb]
    change run ⟨b::start,[],[]⟩ _ = _
    rw [ih _ ht]
    simp [List.reverse_cons,List.append_assoc]

theorem run_oblocks (n : NF) (bs : List Word) (h : ∀ b ∈ bs, Dyck b) :
    run n (bs.flatMap (fun b => true :: b)) = {n with ones := bs.reverse ++ n.ones} := by
  induction bs generalizing n with
  | nil => cases n; simp [run]
  | cons b bs ih =>
    have hb := h b (by simp)
    have ht : ∀ z ∈ bs, Dyck z := fun z hz => h z (by simp [hz])
    simp only [List.flatMap_cons,run_append]
    change run (run (push n true) b) _ = _
    rw [run_dyck _ _ hb,ih _ ht]
    cases n
    simp [push,addBlock,List.reverse_cons,List.append_assoc]

theorem normal_of_render (n : NF) (hn : good n) : normal (render n) = n := by
  rcases n with ⟨zs,c,os⟩
  unfold normal render zrender orender
  rw [run_append,run_append]
  have hz : ∀ b ∈ zs.reverse, Dyck b := by
    intro b hb
    exact hn.1 b (by simpa using hb)
  have ho : ∀ b ∈ os.reverse, Dyck b := by
    intro b hb
    exact hn.2.2 b (by simpa using hb)
  change run (run (run ⟨[],[],[]⟩ _ ) c) _ = _
  rw [run_zblocks _ _ hz,run_dyck _ _ hn.2.1,run_oblocks _ _ ho]
  simp [addBlock]

theorem signature_rank_unique (n m : NF) (hs : signature n = signature m)
    (hr : n.ones.length = m.ones.length) : n=m := by
  rcases n with ⟨zs,c,os⟩; rcases m with ⟨zs',c',os'⟩
  have hl := congrArg List.length hs
  simp [signature] at hl hs
  simp at hr
  have hz : zs.reverse.length = zs'.reverse.length := by simp; omega
  have h := List.append_inj (by simpa [List.append_assoc] using hs) hz
  have hzz := List.reverse_inj.mp h.1
  have hcc : c=c' ∧ os.reverse=os'.reverse := by simpa using h.2
  have hoo := List.reverse_inj.mp hcc.2
  simp [hzz,hcc.1,hoo]

def before (zs : List Word) (c b : Word) (tail : List Word) : NF := ⟨zs,c,(b::tail).reverse⟩
def after (zs : List Word) (c b : Word) (tail : List Word) : NF := ⟨c::zs,b,tail.reverse⟩

theorem step_signature (zs : List Word) (c b : Word) (tail : List Word) :
    signature (before zs c b tail) = signature (after zs c b tail) := by
  simp [signature,before,after,List.reverse_cons,List.append_assoc]

theorem step_rank (zs : List Word) (c b : Word) (tail : List Word) :
    (before zs c b tail).ones.length = (after zs c b tail).ones.length+1 := by
  simp [before,after,Nat.add_comm]

theorem step_good (zs : List Word) (c b : Word) (tail : List Word)
    (h : good (before zs c b tail)) : good (after zs c b tail) := by
  simp [before,after,good] at h ⊢
  exact ⟨⟨h.2.1,h.1⟩,h.2.2 b (Or.inr rfl),fun w hw => h.2.2 w (Or.inl hw)⟩

theorem step_word (zs : List Word) (c b : Word) (tail : List Word) :
    ∃ p s : Word, render (before zs c b tail) = p ++ [true] ++ s ∧
      render (after zs c b tail) = p ++ [false] ++ s := by
  refine ⟨zrender zs++c,b++tail.flatMap (fun w => true::w),?_,?_⟩ <;>
    simp [before,after,render,zrender,orender,List.reverse_cons,List.append_assoc]

/- Every word has a canonical balanced-block normal form. Its signature is unchanged
   by the rank-lowering move, and that move alters exactly one one-bit to zero.
   These theorems prove disjointness of the chains, not merely a cardinal identity. -/
theorem normal_step (zs : List Word) (c b : Word) (tail : List Word)
    (h : good (before zs c b tail)) :
    signature (normal (render (before zs c b tail))) = signature (normal (render (after zs c b tail))) ∧
    (normal (render (before zs c b tail))).ones.length = (normal (render (after zs c b tail))).ones.length+1 ∧
    (∃ p s : Word, render (before zs c b tail) = p ++ [true] ++ s ∧
      render (after zs c b tail) = p ++ [false] ++ s) := by
  rw [normal_of_render _ h,normal_of_render _ (step_good _ _ _ _ h)]
  exact ⟨step_signature _ _ _ _,step_rank _ _ _ _,step_word _ _ _ _⟩

#print axioms normal_of_render
#print axioms signature_rank_unique
#print axioms normal_step

def weight (w : Word) : Nat := w.count true

theorem dyck_weight {w : Word} (h : Dyck w) : 2*weight w = w.length := by
  induction h with
  | nil => rfl
  | @join a b ha hb ia ib =>
    simp [weight,wrap,List.count_append,List.count_cons] at *
    omega

theorem zrender_weight (bs : List Word) (hb : ∀ b ∈ bs, Dyck b) :
    2*weight (bs.flatMap (fun b => b++[false])) + bs.length = (bs.flatMap (fun b => b++[false])).length := by
  induction bs with
  | nil => rfl
  | cons b bs ih =>
    have h := dyck_weight (hb b (by simp))
    have ht := ih (fun w hw => hb w (by simp [hw]))
    simp [weight,List.count_append,List.count_cons] at *
    omega

theorem orender_weight (bs : List Word) (hb : ∀ b ∈ bs, Dyck b) :
    2*weight (bs.flatMap (fun b => true::b)) = (bs.flatMap (fun b => true::b)).length + bs.length := by
  induction bs with
  | nil => rfl
  | cons b bs ih =>
    have h := dyck_weight (hb b (by simp))
    have ht := ih (fun w hw => hb w (by simp [hw]))
    simp [weight,List.count_append,List.count_cons] at *
    omega

theorem render_weight (n : NF) (hn : good n) :
    2*weight (render n) + n.zeros.length = (render n).length + n.ones.length := by
  have hz := zrender_weight n.zeros.reverse (fun b h => hn.1 b (by simpa using h))
  have ho := orender_weight n.ones.reverse (fun b h => hn.2.2 b (by simpa using h))
  have hc := dyck_weight hn.2.1
  change 2*weight (zrender n.zeros) + n.zeros.reverse.length = (zrender n.zeros).length at hz
  change 2*weight (orender n.ones) = (orender n.ones).length + n.ones.reverse.length at ho
  rw [List.length_reverse] at hz ho
  simp only [render,weight,List.count_append,List.length_append] at hz ho hc ⊢
  omega

theorem normal_weight (w : Word) : 2*weight w+(normal w).zeros.length = w.length+(normal w).ones.length := by
  have h := render_weight (normal w) (normal_good w)
  simpa only [normal_render] using h

/- Count-only scan; a Dyck block acts trivially even with prior pending ones. -/
def countStep (n : Nat) (b : Bool) : Nat := if b then n+1 else n-1
def scan (n : Nat) (w : Word) : Nat := w.foldl countStep n

theorem push_count (n : NF) (b : Bool) : (push n b).ones.length = countStep n.ones.length b := by
  rcases n with ⟨zs,c,os⟩
  cases b
  · cases os with
    | nil => rfl
    | cons b os => cases os <;> simp [push,countStep,addBlock]
  · simp [push,countStep]

theorem run_count (n : NF) (w : Word) : (run n w).ones.length = scan n.ones.length w := by
  induction w generalizing n with
  | nil => rfl
  | cons b w ih =>
    change (run (push n b) w).ones.length = scan (countStep n.ones.length b) w
    rw [ih,push_count]

theorem scan_append (n : Nat) (a b : Word) : scan n (a++b) = scan (scan n a) b := by
  simp [scan,List.foldl_append]

theorem scan_true (n t : Nat) : scan n (List.replicate t true) = n+t := by
  induction t generalizing n with
  | zero => rfl
  | succ t ih =>
    change scan (n+1) (List.replicate t true) = n+(t+1)
    rw [ih]; omega

theorem scan_false (n t : Nat) : scan n (List.replicate t false) = n-t := by
  induction t generalizing n with
  | zero => simp [scan]
  | succ t ih =>
    change scan (n-1) (List.replicate t false) = n-(t+1)
    rw [ih]; omega

theorem scan_dyck (n : Nat) (w : Word) (hw : Dyck w) : scan n w = n := by
  induction hw generalizing n with
  | nil => rfl
  | @join a b ha hb ia ib =>
    rw [scan_append,ib,wrap,scan_append,scan_append,ia]
    simp [scan,countStep]

theorem same_parity_endpoint (d : Nat) :
    scan 0 (List.replicate d true ++ [false] ++ List.replicate d false)=0 := by
  simp only [scan_append,scan_true,scan_false]
  simp [scan,countStep]

theorem opposite_u_first (t l : Nat) (h : t=l+1) :
    scan 0 (List.replicate t true ++ [false,false] ++ List.replicate l false)=0 := by
  simp only [scan_append,scan_true,scan_false]
  simp [scan,countStep]; omega

theorem opposite_u_second (t l : Nat) (h : t=l+1) (ht : 2≤t) :
    scan 0 ([false] ++ List.replicate (t-1) true ++ [false,true] ++ List.replicate l false)=0 := by
  simp only [scan_append,scan_true,scan_false]
  simp [scan,countStep]; omega

theorem opposite_v_first (t l : Nat) (h : l=t+1) :
    scan 0 ([false] ++ List.replicate l true ++ [false] ++ List.replicate t false)=0 := by
  simp only [scan_append,scan_true,scan_false]
  simp [scan,countStep]; omega

theorem opposite_v_second (t l : Nat) (h : l=t+1) :
    scan 0 ([true,false] ++ List.replicate (l-1) true ++ [false] ++ List.replicate t false)=0 := by
  simp only [scan_append,scan_true,scan_false]
  simp [scan,countStep]; omega

#print axioms normal_weight
#print axioms scan_dyck
#print axioms same_parity_endpoint
#print axioms opposite_u_first
#print axioms opposite_u_second
#print axioms opposite_v_first
#print axioms opposite_v_second
end CircularChains10
