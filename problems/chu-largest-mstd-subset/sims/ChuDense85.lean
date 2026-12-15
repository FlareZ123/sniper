import Std

namespace ChuDense85

def count (n : Nat) (p : Nat → Bool) : Nat := (List.range n).countP p

theorem count_le (n : Nat) (p : Nat → Bool) : count n p ≤ n := by
  unfold count
  simpa using List.countP_le_length (p := p) (l := List.range n)

theorem count_congr {n : Nat} {p q : Nat → Bool}
    (h : ∀ i, i < n → p i = q i) : count n p = count n q := by
  unfold count
  apply List.countP_congr
  intro x hx
  rw [h x (List.mem_range.mp hx)]

theorem count_succ (n : Nat) (p : Nat → Bool) :
    count (n+1) p = count n p + if p n then 1 else 0 := by
  simp [count, List.range_succ, List.countP_append]

theorem count_compl (n : Nat) (p : Nat → Bool) :
    count n p + count n (fun x => !p x) = n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [count_succ, count_succ]
    cases h : p n <;> simp_all <;> omega

theorem count_split (a b : Nat) (p : Nat → Bool) :
    count (a+b) p = count a p + count b (fun x => p (a+x)) := by
  unfold count
  have hr : List.range (a+b) = List.range a ++ List.range' a b := by
    simp only [List.range_eq_range']
    have h := List.range'_append (s := 0) (m := a) (n := b) (step := 1)
    simpa using h.symm
  rw [hr, List.countP_append, List.range'_eq_map_range, List.countP_map]
  rfl

theorem count_all {n : Nat} {p : Nat → Bool} (h : ∀ x, x<n → p x=true) : count n p=n := by
  unfold count
  have hh : List.countP p (List.range n) = (List.range n).length := List.countP_eq_length.mpr (fun x hx => h x (List.mem_range.mp hx))
  simpa using hh

theorem count_none {n : Nat} {p : Nat → Bool} (h : ∀ x, x<n → p x=false) : count n p=0 := by
  unfold count
  apply List.countP_eq_zero.mpr
  intro x hx
  simp [h x (List.mem_range.mp hx)]

theorem count_mono {n : Nat} {p q : Nat → Bool}
    (h : ∀ x, x<n → p x=true → q x=true) : count n p ≤ count n q := by
  simp only [count, List.countP_eq_length_filter]
  apply List.Nodup.length_le_of_subset (List.Nodup.sublist List.filter_sublist List.nodup_range)
  intro x hx
  rcases List.mem_filter.mp hx with ⟨hr,hp⟩
  exact List.mem_filter.mpr ⟨hr,h x (List.mem_range.mp hr) hp⟩

def cross (m n : Nat) (p q : Nat → Bool) (s : Nat) : Bool :=
  (List.range m).any (fun x => p x && decide (x ≤ s) && decide (s-x<n) && q (s-x))

def diff (n : Nat) (p : Nat → Bool) (d : Nat) : Bool :=
  (List.range (n-d)).any (fun x => p x && p (x+d))

theorem cross_iff {m n : Nat} {p q : Nat → Bool} {s : Nat} :
    cross m n p q s = true ↔ ∃ x y, x<m ∧ y<n ∧ p x=true ∧ q y=true ∧ x+y=s := by
  simp only [cross, List.any_eq_true, List.mem_range, Bool.and_eq_true, decide_eq_true_eq]
  constructor
  · rintro ⟨x,hx,⟨⟨hp,hle⟩,hy⟩,hq⟩
    exact ⟨x,s-x,hx,hy,hp,hq,by omega⟩
  · rintro ⟨x,y,hx,hy,hp,hq,hs⟩
    have h : s-x=y := by omega
    exact ⟨x,hx,⟨⟨hp,by omega⟩,by simpa [h] using hy⟩,by simpa [h] using hq⟩

theorem diff_iff {n d : Nat} {p : Nat → Bool} :
    diff n p d = true ↔ ∃ x, x+d<n ∧ p x=true ∧ p (x+d)=true := by
  simp only [diff,List.any_eq_true,List.mem_range,Bool.and_eq_true]
  constructor <;> rintro ⟨x,hx,hp,hq⟩ <;> exact ⟨x,by omega,hp,hq⟩

theorem missing_pair {n d x : Nat} {p : Nat → Bool}
    (hd : diff n p d=false) (hx : x+d<n) (hp : p x=true) : p (x+d)=false := by
  cases h : p (x+d) with
  | false => rfl
  | true => have hh := diff_iff.mpr ⟨x,hx,hp,h⟩; simp [hd] at hh

theorem low_missing (n d : Nat) (p : Nat → Bool) (hd : 2*d<n)
    (hm : diff n p d=false) : count n p ≤ 2*count n (fun x=>!p x) := by
  let holes := (List.range n).filter (fun x => !p x)
  have hs : (List.range n).filter p ⊆ holes.map (fun x=>x+d) ++ holes.map (fun x=>x-d) := by
    intro x hx
    rcases List.mem_filter.mp hx with ⟨hx,hp⟩
    have hxn := List.mem_range.mp hx
    rw [List.mem_append]
    by_cases h : x+d<n
    · right
      apply List.mem_map.mpr
      refine ⟨x+d,?_,by omega⟩
      apply List.mem_filter.mpr
      exact ⟨List.mem_range.mpr h,by simp [missing_pair hm h hp]⟩
    · left
      have hd' : d≤x := by omega
      have hh : x-d+d=x := by omega
      have hp' : p (x-d)=false := by
        cases h' : p (x-d) with
        | false => rfl
        | true => have hc := missing_pair hm (show x-d+d<n by omega) h'; rw [hh,hp] at hc; contradiction
      apply List.mem_map.mpr
      exact ⟨x-d,List.mem_filter.mpr ⟨List.mem_range.mpr (by omega),by simp [hp']⟩,hh⟩
  have h := List.Nodup.length_le_of_subset (List.Nodup.sublist List.filter_sublist List.nodup_range) hs
  simp only [List.length_append,List.length_map,holes,← List.countP_eq_length_filter] at h
  unfold count
  omega

theorem high_missing (n d : Nat) (p : Nat → Bool) (hd : n≤2*d)
    (hm : diff n p d=false) : n-d ≤ count n (fun x=>!p x) := by
  let f := fun x => if p x then x+d else x
  let l := List.range (n-d)
  have hn : (l.map f).Nodup := by
    unfold List.Nodup
    rw [List.pairwise_map]
    apply List.Pairwise.imp_mem.mpr
    apply List.Pairwise.imp (R := fun a b => a ≠ b) _ (show l.Nodup by exact List.nodup_range)
    intro a b hab ha hb heq
    have ha' := List.mem_range.mp ha
    have hb' := List.mem_range.mp hb
    cases hpa : p a <;> cases hpb : p b <;> simp [f,hpa,hpb] at heq <;> omega
  have hsub : l.map f ⊆ (List.range n).filter (fun x=>!p x) := by
    intro y hy
    rcases List.mem_map.mp hy with ⟨x,hx,rfl⟩
    have hx' := List.mem_range.mp hx
    apply List.mem_filter.mpr
    cases hp : p x with
    | false => exact ⟨List.mem_range.mpr (by simp [f,hp]; omega),by simp [f,hp]⟩
    | true => exact ⟨List.mem_range.mpr (by simp [f,hp]; omega),by simp [f,hp,missing_pair hm (show x+d<n by omega) hp]⟩
  have h := List.Nodup.length_le_of_subset hn hsub
  simpa [l,count,List.countP_eq_length_filter] using h


def sumCount (n : Nat) (p : Nat → Bool) : Nat := count (2*n-1) (cross n n p p)
def diffCount (n : Nat) (p : Nat → Bool) : Nat := count (n-1) (fun k=>diff n p (n-1-k))
def reflect (n : Nat) (p : Nat → Bool) (x : Nat) : Bool := p (n-1-x)

theorem cross_congr {m n : Nat} {p q p' q' : Nat → Bool} {s : Nat}
    (hp : ∀ i, i<m → p i=p' i) (hq : ∀ i, i<n → q i=q' i) :
    cross m n p q s = cross m n p' q' s := by
  apply Bool.eq_iff_iff.mpr
  simp only [cross_iff]
  constructor <;> rintro ⟨x,y,hx,hy,hpx,hqy,hxy⟩
  · exact ⟨x,y,hx,hy,by rw [←hp x hx]; exact hpx,by rw [←hq y hy]; exact hqy,hxy⟩
  · exact ⟨x,y,hx,hy,by rw [hp x hx]; exact hpx,by rw [hq y hy]; exact hqy,hxy⟩

def five (b1 b2 b3 b4 b5 : Bool) : Nat → Bool
  | 0 => true
  | 1 => b1
  | 2 => b2
  | 3 => b3
  | 4 => b4
  | 5 => b5
  | _ => false

def fringeCard (p q : Nat → Bool) : Nat := count 6 (cross 6 6 p q)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem fringeCertificate : ∀ a1 a2 a3 a4 a5 b1 b2 b3 b4 b5 : Bool,
    let L := five a1 a2 a3 a4 a5
    let R := five b1 b2 b3 b4 b5
    fringeCard L L + fringeCard R R ≤ 2*fringeCard L R := by decide

theorem five_agree {p : Nat → Bool} (h : p 0=true) (i : Nat) (hi : i<6) :
    p i = five (p 1) (p 2) (p 3) (p 4) (p 5) i := by
  have hcase : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 := by omega
  rcases hcase with rfl|rfl|rfl|rfl|rfl|rfl <;> simp [five,h]

theorem fringeCard_congr {p q p' q' : Nat → Bool}
    (hp : ∀ i, i<6 → p i=p' i) (hq : ∀ i, i<6 → q i=q' i) :
    fringeCard p q = fringeCard p' q' := by
  apply count_congr
  intro i hi
  exact cross_congr hp hq

theorem fringe_bound_finite (p q : Nat → Bool) (hp : p 0=true) (hq : q 0=true) :
    fringeCard p p + fringeCard q q ≤ 2*fringeCard p q := by
  rw [fringeCard_congr (five_agree hp) (five_agree hp),
      fringeCard_congr (five_agree hq) (five_agree hq),
      fringeCard_congr (five_agree hp) (five_agree hq)]
  exact fringeCertificate _ _ _ _ _ _ _ _ _ _

theorem count_reverse (n : Nat) (p : Nat → Bool) :
    count n (fun x=>p (n-1-x)) = count n p := by
  induction n generalizing p with
  | zero => rfl
  | succ n ih =>
    rw [count_succ]
    have he : count n (fun x=>p (n+1-1-x)) = count n (fun x=>p (1+(n-1-x))) := by
      apply count_congr
      intro x hx
      congr 1 <;> omega
    rw [he, ih (fun x=>p (1+x))]
    have hsplit : count (n+1) p = count 1 p + count n (fun x=>p (1+x)) := by
      rw [←count_split]
      congr 1 <;> omega
    rw [show n+1-1-n=0 by omega, hsplit, count_succ 0 p]
    have hz : count 0 p=0 := rfl
    rw [hz]
    omega

theorem low_sum_fringe (n : Nat) (p : Nat → Bool) (hn : 6≤n) (k : Nat) (hk : k<6) :
    cross n n p p k = cross 6 6 p p k := by
  apply Bool.eq_iff_iff.mpr
  simp only [cross_iff]
  constructor <;> rintro ⟨x,y,hx,hy,hpx,hpy,hxy⟩ <;> exact ⟨x,y,by omega,by omega,hpx,hpy,hxy⟩

theorem high_sum_fringe (n : Nat) (p : Nat → Bool) (hn : 6≤n) (k : Nat) (hk : k<6) :
    cross n n p p (2*(n-1)-k) = cross 6 6 (reflect n p) (reflect n p) k := by
  apply Bool.eq_iff_iff.mpr
  simp only [cross_iff]
  constructor
  · rintro ⟨x,y,hx,hy,hpx,hpy,hxy⟩
    refine ⟨n-1-x,n-1-y,by omega,by omega,?_,?_,by omega⟩
    · unfold reflect; rwa [show n-1-(n-1-x)=x by omega]
    · unfold reflect; rwa [show n-1-(n-1-y)=y by omega]
  · rintro ⟨x,y,hx,hy,hpx,hpy,hxy⟩
    exact ⟨n-1-x,n-1-y,by omega,by omega,hpx,hpy,by omega⟩

theorem diff_fringe (n : Nat) (p : Nat → Bool) (hn : 6≤n) (k : Nat) (hk : k<6) :
    diff n p (n-1-k) = cross 6 6 p (reflect n p) k := by
  apply Bool.eq_iff_iff.mpr
  simp only [diff_iff,cross_iff]
  constructor
  · rintro ⟨x,hx,hpx,hpy⟩
    refine ⟨x,k-x,by omega,by omega,hpx,?_,by omega⟩
    unfold reflect
    rwa [show n-1-(k-x)=x+(n-1-k) by omega]
  · rintro ⟨x,y,hx,hy,hpx,hpy,hxy⟩
    refine ⟨x,by omega,hpx,?_⟩
    unfold reflect at hpy
    rwa [show x+(n-1-k)=n-1-y by omega]

theorem sum_fringe_upper (n : Nat) (p : Nat → Bool) (hn : 7≤n) :
    sumCount n p ≤ 2*n-13 + fringeCard p p + fringeCard (reflect n p) (reflect n p) := by
  unfold sumCount
  have he : 2*n-1=6+((2*n-13)+6) := by omega
  rw [he,count_split,count_split]
  have hl : count 6 (cross n n p p) = fringeCard p p := count_congr (low_sum_fringe n p (by omega))
  have hm := count_le (2*n-13) (fun x=>cross n n p p (6+x))
  have hr : count 6 (fun x=>cross n n p p (6+((2*n-13)+x))) = fringeCard (reflect n p) (reflect n p) := by
    rw [←count_reverse 6 (fun x=>cross n n p p (6+((2*n-13)+x)))]
    apply count_congr
    intro x hx
    have he' : 6+((2*n-13)+(6-1-x)) = 2*(n-1)-x := by omega
    rw [he']
    exact high_sum_fringe n p (by omega) x hx
  rw [hl,hr]
  omega

theorem diff_fringe_exact (n : Nat) (p : Nat → Bool) (hn : 7≤n)
    (hd : ∀ d, 0<d → d≤n-7 → diff n p d=true) :
    diffCount n p = fringeCard p (reflect n p) + (n-7) := by
  unfold diffCount
  have he : n-1=6+(n-7) := by omega
  rw [he,count_split]
  have hl : count 6 (fun k=>diff n p (6+(n-7)-k)) = fringeCard p (reflect n p) := by
    apply count_congr
    intro k hk
    rw [←he]
    exact diff_fringe n p (by omega) k hk
  have hr : count (n-7) (fun x=>diff n p (6+(n-7)-(6+x))) = n-7 := by
    apply count_all
    intro x hx
    apply hd <;> omega
  rw [hl,hr]

theorem no_mstd_fringe (n : Nat) (p : Nat → Bool) (hn : 7≤n)
    (h0 : p 0=true) (hN : p (n-1)=true)
    (hd : ∀ d, 0<d → d≤n-7 → diff n p d=true) :
    sumCount n p ≤ 1+2*diffCount n p := by
  have hs := sum_fringe_upper n p hn
  have h := fringe_bound_finite p (reflect n p) h0 (by simpa [reflect] using hN)
  rw [diff_fringe_exact n p hn hd]
  omega

theorem long_normalized_upper (n : Nat) (p : Nat → Bool) (hn : 19≤n)
    (hh : count n (fun x=>!p x) ≤ 6) (h0 : p 0=true) (hN : p (n-1)=true) :
    sumCount n p ≤ 1+2*diffCount n p := by
  apply no_mstd_fringe n p (by omega) h0 hN
  intro d hd hdn
  cases hm : diff n p d with
  | true => rfl
  | false =>
    by_cases h : 2*d<n
    · have hL := low_missing n d p h hm
      have hc := count_compl n p
      omega
    · have hH := high_missing n d p (by omega) hm
      omega


def endpoints (d : Nat) (l : List Nat) : List Nat := l.flatMap (fun x=>[x,x+d])
def chosen (d : Nat) (l : List Nat) (p : Nat → Bool) : List Nat := l.map (fun x=>if p x then x+d else x)

theorem chosen_sublist (d : Nat) (l : List Nat) (p : Nat → Bool) :
    (chosen d l p).Sublist (endpoints d l) := by
  induction l with
  | nil => exact List.Sublist.slnil
  | cons x l ih =>
    simp only [chosen,endpoints,List.map_cons,List.flatMap_cons,List.cons_append,List.nil_append] at *
    cases h : p x with
    | false => simpa [h] using List.Sublist.cons_cons x (List.Sublist.cons (x+d) ih)
    | true => simpa [h] using List.Sublist.cons x (List.Sublist.cons_cons (x+d) ih)

theorem chosen_subset (n d : Nat) (l : List Nat) (p : Nat → Bool)
    (hl : ∀ x∈l, x+d<n) (hm : diff n p d=false) :
    chosen d l p ⊆ (List.range n).filter (fun x=>!p x) := by
  intro y hy
  rcases List.mem_map.mp hy with ⟨x,hx,rfl⟩
  have hx' := hl x hx
  apply List.mem_filter.mpr
  cases hp : p x with
  | false => exact ⟨List.mem_range.mpr (by simp; omega),by simp [hp]⟩
  | true => exact ⟨List.mem_range.mpr (by simp; omega),by simp [missing_pair hm hx' hp]⟩

theorem matching_bound (n d : Nat) (l : List Nat) (p : Nat → Bool)
    (hl : ∀ x∈l, x+d<n) (hn : (endpoints d l).Nodup) (hm : diff n p d=false) :
    l.length ≤ count n (fun x=>!p x) := by
  have h := List.Nodup.length_le_of_subset (List.Nodup.sublist (chosen_sublist d l p) hn) (chosen_subset n d l p hl hm)
  simpa [chosen,count,List.countP_eq_length_filter] using h

def pattern (h : List Nat) (x : Nat) : Bool := !h.contains x

theorem matching_saturated (n d : Nat) (l : List Nat) (p : Nat → Bool)
    (hl : ∀ x∈l, x+d<n) (hn : (endpoints d l).Nodup) (hm : diff n p d=false)
    (hh : count n (fun x=>!p x) ≤ l.length) :
    ∀ x<n, p x=pattern (chosen d l p) x := by
  intro x hx
  have hn' := List.Nodup.sublist (chosen_sublist d l p) hn
  have hsub := chosen_subset n d l p hl hm
  have hiff : p x=false ↔ x∈chosen d l p := by
    constructor
    · intro hp
      by_cases hnot : x ∈ chosen d l p
      · exact hnot
      · exfalso
        have hnd : (x::chosen d l p).Nodup := by simp [hnot,hn']
        have hsub' : x::chosen d l p ⊆ (List.range n).filter (fun x=>!p x) := by
          intro y hy
          rcases List.mem_cons.mp hy with rfl|hy
          · exact List.mem_filter.mpr ⟨List.mem_range.mpr hx,by simp [hp]⟩
          · exact hsub hy
        have hlen := List.Nodup.length_le_of_subset hnd hsub'
        simp only [List.length_cons,chosen,List.length_map,←List.countP_eq_length_filter] at hlen
        change l.length+1 ≤ count n (fun x=>!p x) at hlen
        omega
    · intro hx'
      have h := (List.mem_filter.mp (hsub hx')).2
      simpa using h
  cases hp : p x with
  | false => simp [pattern,hiff.mp hp]
  | true =>
    have hnot : x∉chosen d l p := by intro hx'; have h := hiff.mpr hx'; rw [hp] at h; contradiction
    simp [pattern,hnot]

def selections (d : Nat) : List Nat → List (List Nat)
  | [] => [[]]
  | x::xs => (selections d xs).map (fun h=>x::h) ++ (selections d xs).map (fun h=>(x+d)::h)

theorem chosen_mem (d : Nat) (l : List Nat) (p : Nat → Bool) :
    chosen d l p ∈ selections d l := by
  induction l with
  | nil => simp [chosen,selections]
  | cons x xs ih =>
    simp only [chosen,List.map_cons,selections,List.mem_append,List.mem_map] at *
    cases hp : p x with
    | false => left; exact ⟨xs.map (fun x=>if p x then x+d else x),ih,by simp⟩
    | true => right; exact ⟨xs.map (fun x=>if p x then x+d else x),ih,by simp⟩

theorem sumCount_congr {n : Nat} {p q : Nat → Bool} (h : ∀ x<n, p x=q x) :
    sumCount n p=sumCount n q := by
  apply count_congr
  intro x hx
  exact cross_congr h h

theorem diff_congr {n d : Nat} {p q : Nat → Bool} (h : ∀ x<n, p x=q x) :
    diff n p d=diff n q d := by
  apply Bool.eq_iff_iff.mpr
  simp only [diff_iff]
  constructor <;> rintro ⟨x,hx,hp,hq⟩
  · exact ⟨x,hx,by rw [←h x (by omega)]; exact hp,by rw [←h (x+d) hx]; exact hq⟩
  · exact ⟨x,hx,by rw [h x (by omega)]; exact hp,by rw [h (x+d) hx]; exact hq⟩

theorem diffCount_congr {n : Nat} {p q : Nat → Bool} (h : ∀ x<n, p x=q x) :
    diffCount n p=diffCount n q := by
  apply count_congr
  intro x hx
  exact diff_congr h

def starts (n d : Nat) : List Nat := (List.range n).filter (fun x=>decide (x+d<n ∧ x/d%2=0))

theorem starts_bound (n d : Nat) : ∀ x∈starts n d, x+d<n := by
  intro x hx
  have h := (List.mem_filter.mp hx).2
  exact (of_decide_eq_true h).1

def exceptional (n d : Nat) : Prop :=
  (n=15 ∧ d=5) ∨ (n=16 ∧ d=5) ∨ (n=16 ∧ d=6) ∨ (n=17 ∧ d=6) ∨ (n=18 ∧ d=6)

instance (n d : Nat) : Decidable (exceptional n d) := by unfold exceptional; infer_instance

def shortOK (n d : Nat) (h : List Nat) : Bool :=
  let p := pattern h
  !(p 0 && p (n-1) && !diff n p d) || decide (sumCount n p ≤ 1+2*diffCount n p)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem shortCertificate : ∀ (n : Fin 19) (d : Fin 9),
    15≤n.val → 0<d.val → 2*d.val<n.val →
    (endpoints d.val (starts n.val d.val)).Nodup ∧
    (if exceptional n.val d.val then
      (starts n.val d.val).length=min 6 (n.val-10) ∧
      (selections d.val (starts n.val d.val)).all (shortOK n.val d.val)=true
     else min 6 (n.val-10)<(starts n.val d.val).length) := by decide

theorem short_normalized_upper (n : Nat) (p : Nat → Bool) (hn : n≤18)
    (hs : 10≤count n p) (hh : count n (fun x=>!p x)≤6)
    (h0 : p 0=true) (hN : p (n-1)=true) : sumCount n p ≤ 1+2*diffCount n p := by
  have hc := count_compl n p
  have hn' : 10≤n := by have := count_le n p; omega
  by_cases hf : ∀ d, 0<d → d≤n-7 → diff n p d=true
  · exact no_mstd_fringe n p (by omega) h0 hN hf
  · have hExists : ∃ d, 0<d ∧ d≤n-7 ∧ diff n p d=false := by
      apply Classical.byContradiction
      intro hneg
      apply hf
      intro d hd hdn
      cases h : diff n p d with
      | true => rfl
      | false => exact False.elim (hneg ⟨d,hd,hdn,h⟩)
    rcases hExists with ⟨d,hd,hdn,hm'⟩
    by_cases hhigh : n≤2*d
    · have h := high_missing n d p hhigh hm'; omega
    · have hlow := low_missing n d p (by omega) hm'
      have h15 : 15≤n := by omega
      have hd9 : d<9 := by omega
      have cert := shortCertificate ⟨n,by omega⟩ ⟨d,hd9⟩ h15 hd (show 2*d<n by omega)
      simp only at cert
      have hbound := matching_bound n d (starts n d) p (starts_bound n d) cert.1 hm'
      by_cases he : exceptional n d
      · have ht := cert.2
        simp [he] at ht
        have hsatur : count n (fun x=>!p x)≤(starts n d).length := by rw [ht.1]; omega
        have hagree := matching_saturated n d (starts n d) p (starts_bound n d) cert.1 hm' hsatur
        have hh' := ht.2 _ (chosen_mem d (starts n d) p)
        have h0' := hagree 0 (by omega)
        have hN' := hagree (n-1) (by omega)
        have hd' := diff_congr (d:=d) hagree
        rw [sumCount_congr hagree,diffCount_congr hagree]
        unfold shortOK at hh'
        dsimp only at hh'
        rw [←h0',←hN',←hd',h0,hN,hm'] at hh'
        simpa using hh'
      · have ht := cert.2
        simp [he] at ht
        omega


theorem diffCount_ascending (n : Nat) (p : Nat → Bool) (hn : 1≤n) :
    diffCount n p=count (n-1) (fun k=>diff n p (k+1)) := by
  unfold diffCount
  rw [←count_reverse (n-1) (fun k=>diff n p (n-1-k))]
  apply count_congr
  intro x hx
  congr 1 <;> omega

theorem reflect_sum (n : Nat) (p : Nat → Bool) (hn : 1≤n) (s : Nat) (hs : s<2*n-1) :
    cross n n (reflect n p) (reflect n p) s = cross n n p p (2*(n-1)-s) := by
  apply Bool.eq_iff_iff.mpr
  simp only [cross_iff]
  constructor
  · rintro ⟨x,y,hx,hy,hpx,hpy,hxy⟩
    exact ⟨n-1-x,n-1-y,by omega,by omega,hpx,hpy,by omega⟩
  · rintro ⟨x,y,hx,hy,hpx,hpy,hxy⟩
    refine ⟨n-1-x,n-1-y,by omega,by omega,?_,?_,by omega⟩
    · unfold reflect; rwa [show n-1-(n-1-x)=x by omega]
    · unfold reflect; rwa [show n-1-(n-1-y)=y by omega]

theorem reflect_sumCount (n : Nat) (p : Nat → Bool) (hn : 1≤n) :
    sumCount n (reflect n p)=sumCount n p := by
  unfold sumCount
  rw [←count_reverse (2*n-1) (cross n n p p)]
  apply count_congr
  intro x hx
  rw [reflect_sum n p hn x hx]
  congr 1 <;> omega

theorem reflect_diff (n : Nat) (p : Nat → Bool) (_hn : 1≤n) (d : Nat) :
    diff n (reflect n p) d = diff n p d := by
  apply Bool.eq_iff_iff.mpr
  simp only [diff_iff]
  constructor
  · rintro ⟨x,hx,hpx,hpy⟩
    refine ⟨n-1-(x+d),by omega,hpy,?_⟩
    unfold reflect at hpx
    rwa [show n-1-(x+d)+d=n-1-x by omega]
  · rintro ⟨x,hx,hpx,hpy⟩
    refine ⟨n-1-(x+d),by omega,?_,?_⟩
    · unfold reflect; rwa [show n-1-(n-1-(x+d))=x+d by omega]
    · unfold reflect; rwa [show n-1-(n-1-(x+d)+d)=x by omega]

theorem reflect_diffCount (n : Nat) (p : Nat → Bool) (hn : 1≤n) :
    diffCount n (reflect n p)=diffCount n p := by
  apply count_congr
  intro x hx
  exact reflect_diff n p hn _

theorem trim_count (n : Nat) (p : Nat → Bool) (hn : 1≤n) (hN : p (n-1)=false) :
    count n p=count (n-1) p := by
  have h := count_succ (n-1) p
  rw [show n-1+1=n by omega,hN] at h
  simpa using h

theorem trim_cross (n : Nat) (p : Nat → Bool) (hn : 1≤n) (hN : p (n-1)=false) (s : Nat) :
    cross n n p p s = cross (n-1) (n-1) p p s := by
  apply Bool.eq_iff_iff.mpr
  simp only [cross_iff]
  constructor
  · rintro ⟨x,y,hx,hy,hpx,hpy,hxy⟩
    have hx' : x≠n-1 := by intro he; rw [he,hN] at hpx; contradiction
    have hy' : y≠n-1 := by intro he; rw [he,hN] at hpy; contradiction
    exact ⟨x,y,by omega,by omega,hpx,hpy,hxy⟩
  · rintro ⟨x,y,hx,hy,hpx,hpy,hxy⟩
    exact ⟨x,y,by omega,by omega,hpx,hpy,hxy⟩

theorem trim_sumCount (n : Nat) (p : Nat → Bool) (hn : 2≤n) (hN : p (n-1)=false) :
    sumCount n p=sumCount (n-1) p := by
  unfold sumCount
  have h : count (2*n-1) (cross n n p p) = count (2*n-1) (cross (n-1) (n-1) p p) := count_congr (fun i _=>trim_cross n p (by omega) hN i)
  rw [h,show 2*n-1=(2*(n-1)-1)+2 by omega,count_split]
  have hz : count 2 (fun x=>cross (n-1) (n-1) p p ((2*(n-1)-1)+x))=0 := by
    apply count_none
    intro x hx
    cases h : cross (n-1) (n-1) p p ((2*(n-1)-1)+x) with
    | false => rfl
    | true => rcases cross_iff.mp h with ⟨a,b,ha,hb,_,_,hab⟩; omega
  rw [hz,Nat.add_zero]

theorem trim_diff (n : Nat) (p : Nat → Bool) (hn : 1≤n) (hN : p (n-1)=false) (d : Nat) :
    diff n p d=diff (n-1) p d := by
  apply Bool.eq_iff_iff.mpr
  simp only [diff_iff]
  constructor
  · rintro ⟨x,hx,hpx,hpy⟩
    have hy : x+d≠n-1 := by intro he; rw [he,hN] at hpy; contradiction
    exact ⟨x,by omega,hpx,hpy⟩
  · rintro ⟨x,hx,hpx,hpy⟩
    exact ⟨x,by omega,hpx,hpy⟩

theorem trim_diffCount (n : Nat) (p : Nat → Bool) (hn : 2≤n) (hN : p (n-1)=false) :
    diffCount n p=diffCount (n-1) p := by
  rw [diffCount_ascending n p (by omega),diffCount_ascending (n-1) p (by omega)]
  have he : count (n-1) (fun k=>diff n p (k+1))=count (n-1) (fun k=>diff (n-1) p (k+1)) := count_congr (fun k _=>trim_diff n p (by omega) hN (k+1))
  have hlen : n-1=(n-1-1)+1 := by omega
  have hcount := count_succ (n-1-1) (fun k=>diff (n-1) p (k+1))
  rw [←hlen] at hcount
  rw [he,hcount]
  have hz : diff (n-1) p (n-1)=false := by
    cases h : diff (n-1) p (n-1) with
    | false => rfl
    | true => rcases diff_iff.mp h with ⟨x,hx,_,_⟩; omega
  simp [hz]

theorem dense_upper (n : Nat) (p : Nat → Bool) (hs : 10≤count n p)
    (hh : count n (fun x=>!p x)≤6) : sumCount n p≤1+2*diffCount n p := by
  induction n using Nat.strongRecOn generalizing p with
  | ind n ih =>
    have hn : 10≤n := by have := count_le n p; omega
    have trim (q : Nat → Bool) (hqs : 10≤count n q) (hqh : count n (fun x=>!q x)≤6)
        (hqN : q (n-1)=false) : sumCount n q≤1+2*diffCount n q := by
      have hc := trim_count n q (by omega) hqN
      have hcom := count_compl n q
      have hcom' := count_compl (n-1) q
      have ht := ih (n-1) (by omega) q (by omega) (by omega)
      rwa [trim_sumCount n q (by omega) hqN,trim_diffCount n q (by omega) hqN]
    cases hN : p (n-1) with
    | false => exact trim p hs hh hN
    | true =>
      cases h0 : p 0 with
      | true =>
        by_cases h : 19≤n
        · exact long_normalized_upper n p h hh h0 hN
        · exact short_normalized_upper n p (by omega) hs hh h0 hN
      | false =>
        have hqs : count n (reflect n p)=count n p := count_reverse n p
        have hqh : count n (fun x=>!reflect n p x)=count n (fun x=>!p x) := count_reverse n (fun x=>!p x)
        have hqN : reflect n p (n-1)=false := by simpa [reflect] using h0
        have h := trim (reflect n p) (by omega) (by omega) hqN
        rwa [reflect_sumCount n p (by omega),reflect_diffCount n p (by omega)] at h

-- Literal signed difference cardinality: translation by n-1 turns x-y into x+(n-1-y).
def signedDiffCount (n : Nat) (p : Nat → Bool) : Nat := count (2*n-1) (cross n n p (reflect n p))

theorem signed_low (n : Nat) (p : Nat → Bool) (hn : 1≤n) (k : Nat) (hk : k≤n-1) :
    cross n n p (reflect n p) k = diff n p (n-1-k) := by
  apply Bool.eq_iff_iff.mpr
  simp only [cross_iff,diff_iff]
  constructor
  · rintro ⟨x,y,hx,hy,hpx,hpy,hxy⟩
    refine ⟨x,by omega,hpx,?_⟩
    unfold reflect at hpy
    rwa [show x+(n-1-k)=n-1-y by omega]
  · rintro ⟨x,hx,hpx,hpy⟩
    refine ⟨x,k-x,by omega,by omega,hpx,?_,by omega⟩
    unfold reflect
    rwa [show n-1-(k-x)=x+(n-1-k) by omega]

theorem signed_high (n : Nat) (p : Nat → Bool) (hn : 1≤n) (k : Nat) (_hk : k≤n-1) :
    cross n n p (reflect n p) (n-1+k) = diff n p k := by
  apply Bool.eq_iff_iff.mpr
  simp only [cross_iff,diff_iff]
  constructor
  · rintro ⟨x,y,hx,hy,hpx,hpy,hxy⟩
    refine ⟨n-1-y,by omega,hpy,?_⟩
    rwa [show n-1-y+k=x by omega]
  · rintro ⟨x,hx,hpx,hpy⟩
    refine ⟨x+k,n-1-x,by omega,by omega,hpy,?_,by omega⟩
    unfold reflect
    rwa [show n-1-(n-1-x)=x by omega]

theorem signedDiffCount_eq (n : Nat) (p : Nat → Bool) (hs : 0<count n p) :
    signedDiffCount n p=1+2*diffCount n p := by
  have hn : 1≤n := by have := count_le n p; omega
  unfold signedDiffCount
  rw [show 2*n-1=(n-1)+(1+(n-1)) by omega,count_split,count_split]
  have hl : count (n-1) (cross n n p (reflect n p))=diffCount n p := by
    apply count_congr
    intro k hk
    exact signed_low n p hn k (by omega)
  have hr : count (n-1) (fun x=>cross n n p (reflect n p) (n-1+(1+x)))=diffCount n p := by
    rw [diffCount_ascending n p hn]
    apply count_congr
    intro k hk
    rw [signed_high n p hn (1+k) (by omega),Nat.add_comm 1 k]
  have hm : count 1 (fun x=>cross n n p (reflect n p) (n-1+x))=1 := by
    apply count_all
    intro x hx
    rw [show x=0 by omega,Nat.add_zero,signed_low n p hn (n-1) (by omega),Nat.sub_self]
    have hExists : ∃ a, a<n ∧ p a=true := by
      apply Classical.byContradiction
      intro hno
      have hz : count n p=0 := by
        apply count_none
        intro a ha
        cases h : p a with
        | false => rfl
        | true => exact False.elim (hno ⟨a,ha,h⟩)
      omega
    rcases hExists with ⟨a,ha,hpa⟩
    exact diff_iff.mpr ⟨a,by omega,hpa,by simpa using hpa⟩
  rw [hl,hr,hm]
  omega

theorem chu_upper (n : Nat) (p : Nat → Bool) (hn : 16≤n)
    (hM : signedDiffCount n p<sumCount n p) : count n p≤n-7 := by
  have hc := count_compl n p
  by_cases h : count n p≤n-7
  · exact h
  · have hs : 10≤count n p := by omega
    have hh : count n (fun x=>!p x)≤6 := by omega
    have hupper := dense_upper n p hs hh
    rw [signedDiffCount_eq n p (by omega)] at hM
    omega


def witnessProp (m x : Nat) : Prop :=
  x=0 ∨ x=1 ∨ x=2 ∨ x=4 ∨ (7≤x ∧ x≤m) ∨ x=m+4 ∨ x=m+6 ∨ x=m+7
instance (m x : Nat) : Decidable (witnessProp m x) := by unfold witnessProp; infer_instance
def witness (m x : Nat) : Bool := decide (witnessProp m x)

theorem witness_sum (m : Nat) (hm : 9≤m) (s : Nat) (hs : s<2*m+15) :
    cross (m+8) (m+8) (witness m) (witness m) s=decide (s≠2*m+9) := by
  apply Bool.eq_iff_iff.mpr
  rw [decide_eq_true_eq,cross_iff]
  constructor
  · rintro ⟨x,y,hx,hy,hpx,hpy,hxy⟩
    simp only [witness,decide_eq_true_eq,witnessProp] at hpx hpy
    omega
  · intro hn
    have mk (a b : Nat) (ha : witnessProp m a) (hb : witnessProp m b) (hab : a+b=s) :
        ∃ x y, x<m+8 ∧ y<m+8 ∧ witness m x=true ∧ witness m y=true ∧ x+y=s := by
      refine ⟨a,b,?_,?_,by simpa [witness] using ha,by simpa [witness] using hb,hab⟩
      · unfold witnessProp at ha; omega
      · unfold witnessProp at hb; omega
    by_cases hsmall : s≤6
    · have h : s=0 ∨ s=1 ∨ s=2 ∨ s=3 ∨ s=4 ∨ s=5 ∨ s=6 := by omega
      rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl
      · apply mk 0 0 <;> (try unfold witnessProp) <;> omega
      · apply mk 0 1 <;> (try unfold witnessProp) <;> omega
      · apply mk 0 2 <;> (try unfold witnessProp) <;> omega
      · apply mk 1 2 <;> (try unfold witnessProp) <;> omega
      · apply mk 0 4 <;> (try unfold witnessProp) <;> omega
      · apply mk 1 4 <;> (try unfold witnessProp) <;> omega
      · apply mk 2 4 <;> (try unfold witnessProp) <;> omega
    · by_cases hmid : s≤m+4
      · by_cases h1 : s≤m
        · apply mk 0 s <;> (try unfold witnessProp) <;> omega
        · by_cases h2 : s≤m+1
          · apply mk 1 (s-1) <;> (try unfold witnessProp) <;> omega
          · by_cases h3 : s≤m+2
            · apply mk 2 (s-2) <;> (try unfold witnessProp) <;> omega
            · apply mk 4 (s-4) <;> (try unfold witnessProp) <;> omega
      · by_cases hbridge : s≤m+10
        · have h : s=m+5 ∨ s=m+6 ∨ s=m+7 ∨ s=m+8 ∨ s=m+9 ∨ s=m+10 := by omega
          rcases h with h|h|h|h|h|h
          · apply mk 1 (m+4) <;> (try unfold witnessProp) <;> omega
          · apply mk 0 (m+6) <;> (try unfold witnessProp) <;> omega
          · apply mk 0 (m+7) <;> (try unfold witnessProp) <;> omega
          · apply mk 1 (m+7) <;> (try unfold witnessProp) <;> omega
          · apply mk 2 (m+7) <;> (try unfold witnessProp) <;> omega
          · apply mk 4 (m+6) <;> (try unfold witnessProp) <;> omega
        · by_cases hfar : s≤2*m+7
          · by_cases h1 : s≤2*m+4
            · apply mk (m+4) (s-(m+4)) <;> (try unfold witnessProp) <;> omega
            · by_cases h2 : s≤2*m+6
              · apply mk (m+6) (s-(m+6)) <;> (try unfold witnessProp) <;> omega
              · apply mk (m+7) m <;> (try unfold witnessProp) <;> omega
          · have h : s=2*m+8 ∨ s=2*m+10 ∨ s=2*m+11 ∨ s=2*m+12 ∨ s=2*m+13 ∨ s=2*m+14 := by omega
            rcases h with h|h|h|h|h|h
            · apply mk (m+4) (m+4) <;> (try unfold witnessProp) <;> omega
            · apply mk (m+4) (m+6) <;> (try unfold witnessProp) <;> omega
            · apply mk (m+4) (m+7) <;> (try unfold witnessProp) <;> omega
            · apply mk (m+6) (m+6) <;> (try unfold witnessProp) <;> omega
            · apply mk (m+6) (m+7) <;> (try unfold witnessProp) <;> omega
            · apply mk (m+7) (m+7) <;> (try unfold witnessProp) <;> omega

theorem witness_diff (m : Nat) (hm : 9≤m) (d : Nat) (hd : 0<d) (hdn : d≤m+7) :
    diff (m+8) (witness m) d=decide (d≠m+1) := by
  apply Bool.eq_iff_iff.mpr
  rw [decide_eq_true_eq,diff_iff]
  constructor
  · rintro ⟨x,hx,hpx,hpy⟩
    simp only [witness,decide_eq_true_eq,witnessProp] at hpx hpy
    omega
  · intro hn
    have mk (a : Nat) (ha : witnessProp m a) (hb : witnessProp m (a+d)) :
        ∃ x, x+d<m+8 ∧ witness m x=true ∧ witness m (x+d)=true := by
      refine ⟨a,?_,by simpa [witness] using ha,by simpa [witness] using hb⟩
      unfold witnessProp at hb; omega
    by_cases hsmall : d≤2
    · apply mk 0 <;> (try unfold witnessProp) <;> omega
    · by_cases hmid : d≤m
      · by_cases h1 : d≤m-4
        · apply mk 4 <;> (try unfold witnessProp) <;> omega
        · by_cases h2 : d≤m-2
          · apply mk 2 <;> (try unfold witnessProp) <;> omega
          · by_cases h3 : d≤m-1
            · apply mk 1 <;> (try unfold witnessProp) <;> omega
            · apply mk 0 <;> (try unfold witnessProp) <;> omega
      · have h : d=m+2 ∨ d=m+3 ∨ d=m+4 ∨ d=m+5 ∨ d=m+6 ∨ d=m+7 := by omega
        rcases h with h|h|h|h|h|h
        · apply mk 2 <;> (try unfold witnessProp) <;> omega
        · apply mk 1 <;> (try unfold witnessProp) <;> omega
        · apply mk 0 <;> (try unfold witnessProp) <;> omega
        · apply mk 1 <;> (try unfold witnessProp) <;> omega
        · apply mk 0 <;> (try unfold witnessProp) <;> omega
        · apply mk 0 <;> (try unfold witnessProp) <;> omega

theorem witness_count (m : Nat) (hm : 9≤m) : count (m+8) (witness m)=m+1 := by
  have hlen : m+8=7+((m-6)+7) := by omega
  rw [hlen,count_split,count_split]
  have hlow : count 7 (witness m)=4 := by
    have h : count 7 (witness m)=count 7 (fun x=>decide (x=0 ∨ x=1 ∨ x=2 ∨ x=4)) := by
      apply count_congr
      intro x hx
      apply Bool.eq_iff_iff.mpr
      simp only [witness,witnessProp,decide_eq_true_eq]
      omega
    rw [h]; decide
  have hmid : count (m-6) (fun x=>witness m (7+x))=m-6 := by
    apply count_all
    intro x hx
    simp only [witness,witnessProp,decide_eq_true_eq]
    omega
  have hhigh : count 7 (fun x=>witness m (7+((m-6)+x)))=3 := by
    have h : count 7 (fun x=>witness m (7+((m-6)+x)))=count 7 (fun x=>decide (x=3∨x=5∨x=6)) := by
      apply count_congr
      intro x hx
      apply Bool.eq_iff_iff.mpr
      simp only [witness,witnessProp,decide_eq_true_eq]
      omega
    rw [h]; decide
  rw [hlow,hmid,hhigh]
  omega

theorem count_except (n t : Nat) (ht : t<n) : count n (fun x=>decide (x≠t))=n-1 := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [count_succ]
    by_cases h : t=n
    · subst t
      have hc : count n (fun x=>decide (x≠n))=n := by
        apply count_all
        intro x hx
        simp; omega
      rw [hc]; simp
    · have hlt : t<n := by omega
      rw [ih hlt]
      have hn : n≠t := by omega
      simp [hn]
      omega

theorem witness_sumCount (m : Nat) (hm : 9≤m) : sumCount (m+8) (witness m)=2*m+14 := by
  unfold sumCount
  have h : count (2*(m+8)-1) (cross (m+8) (m+8) (witness m) (witness m)) =
      count (2*(m+8)-1) (fun x=>decide (x≠2*m+9)) := by
    apply count_congr
    intro x hx
    exact witness_sum m hm x (by omega)
  rw [h,count_except _ _ (by omega)]
  omega

theorem witness_diffCount (m : Nat) (hm : 9≤m) : diffCount (m+8) (witness m)=m+6 := by
  rw [diffCount_ascending _ _ (by omega)]
  have h : count (m+8-1) (fun k=>diff (m+8) (witness m) (k+1)) = count (m+8-1) (fun k=>decide (k≠m)) := by
    apply count_congr
    intro k hk
    rw [witness_diff m hm (k+1) (by omega) (by omega)]
    apply Bool.eq_iff_iff.mpr
    simp only [decide_eq_true_eq]
    omega
  rw [h,count_except _ _ (by omega)]
  omega

theorem witness16 : count 16 (witness 8)=9 ∧ signedDiffCount 16 (witness 8)<sumCount 16 (witness 8) := by decide

theorem chu_lower (n : Nat) (hn : 16≤n) :
    ∃ p : Nat → Bool, count n p=n-7 ∧ signedDiffCount n p<sumCount n p := by
  by_cases h : n=16
  · subst n; exact ⟨witness 8,witness16⟩
  · let m:=n-8
    have hm : 9≤m := by omega
    have he : n=m+8 := by omega
    have hc := witness_count m hm
    have hS := witness_sumCount m hm
    have hD := witness_diffCount m hm
    refine ⟨witness m,?_,?_⟩
    · rw [he,hc]; omega
    · rw [he,signedDiffCount_eq _ _ (by omega),hS,hD]
      omega

-- Literal integer-difference semantics, not just a counting recurrence.
theorem signed_literal (n s : Nat) (p : Nat → Bool) :
    cross n n p (reflect n p) s = true ↔
      ∃ x y : Nat, x<n ∧ y<n ∧ p x=true ∧ p y=true ∧
        (x : Int)-(y : Int)+(n : Int)-1=(s : Int) := by
  rw [cross_iff]
  constructor
  · rintro ⟨x,z,hx,hz,hp,hq,hs⟩
    exact ⟨x,n-1-z,hx,by omega,hp,hq,by omega⟩
  · rintro ⟨x,y,hx,hy,hp,hq,hs⟩
    refine ⟨x,n-1-y,hx,by omega,hp,?_,by omega⟩
    unfold reflect
    have he : n-1-(n-1-y)=y := by omega
    simpa [he] using hq

-- Exact original conjecture: Boolean predicates range over every subset of [0,n-1].
-- signedDiffCount counts the translate (S-S)+(n-1), so it is the literal difference cardinality.
theorem chu_conjecture_1_3 (n : Nat) (hn : 16≤n) :
    (∀ p : Nat → Bool, signedDiffCount n p<sumCount n p → count n p≤n-7) ∧
    (∃ p : Nat → Bool, count n p=n-7 ∧ signedDiffCount n p<sumCount n p) :=
  ⟨fun p h=>chu_upper n p hn h,chu_lower n hn⟩

#print axioms ChuDense85.fringeCertificate
#print axioms ChuDense85.shortCertificate
#print axioms ChuDense85.dense_upper
#print axioms ChuDense85.signedDiffCount_eq
#print axioms ChuDense85.witness_sum
#print axioms ChuDense85.witness_diff
#print axioms ChuDense85.signed_literal
#print axioms ChuDense85.chu_conjecture_1_3
end ChuDense85
