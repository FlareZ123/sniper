import Std

namespace OmegaCongruence35

abbrev Vec (d : Nat) := Fin d → Nat

def total {d : Nat} (x : Vec d) : Nat := (List.ofFn x).sum

def point {d : Nat} (i : Fin d) : Vec d := fun j => if j=i then 1 else 0

def weight {d : Nat} (l : List (Vec d)) : Vec d := fun j => (l.map (fun a => a j)).sum

theorem total_zero (d : Nat) : total (fun _ : Fin d => 0) = 0 := by
  induction d with
  | zero => simp [total,List.ofFn_zero]
  | succ d ih => simp [total,List.ofFn_succ] at ih ⊢; exact ih

theorem total_add {d : Nat} (x y : Vec d) : total (fun i => x i+y i)=total x+total y := by
  induction d with
  | zero => simp [total,List.ofFn_zero]
  | succ d ih =>
    simp only [total,List.ofFn_succ,List.sum_cons]
    have he := ih (fun i => x i.succ) (fun i => y i.succ)
    unfold total at he
    omega

theorem total_mono {d : Nat} (x y : Vec d) (h : ∀ i, x i≤y i) : total x≤total y := by
  induction d with
  | zero => simp [total,List.ofFn_zero]
  | succ d ih =>
    simp only [total,List.ofFn_succ,List.sum_cons]
    have he := ih (fun i => x i.succ) (fun i => y i.succ) (fun i => h i.succ)
    unfold total at he
    have h0 := h 0
    omega

theorem total_const (d t : Nat) : total (fun _ : Fin d => t)=d*t := by
  induction d with
  | zero => simp [total,List.ofFn_zero]
  | succ d ih =>
    simp only [total,List.ofFn_succ,List.sum_cons] at ih ⊢
    rw [ih,Nat.succ_mul]
    omega

theorem total_point {d : Nat} (i : Fin d) : total (point i)=1 := by
  induction d with
  | zero => exact Fin.elim0 i
  | succ d ih =>
    obtain h | ⟨j,h⟩ := Fin.eq_zero_or_eq_succ i
    · subst i
      simp only [total,List.ofFn_succ,List.sum_cons,point,ite_true]
      have he : (fun k : Fin d => if k.succ=(0 : Fin (d+1)) then 1 else 0) = fun _ => 0 := by
        funext k
        simp [Fin.succ_ne_zero]
      rw [he]
      have hz := total_zero d
      unfold total at hz
      rw [hz]
    · subst i
      simp only [total,List.ofFn_succ,List.sum_cons,point]
      have h0 : (0 : Fin (d+1)) ≠ j.succ := Ne.symm (Fin.succ_ne_zero j)
      simp only [if_neg h0,Fin.succ_inj,Nat.zero_add]
      exact ih j

theorem total_weight {d : Nat} (l : List (Vec d)) : total (weight l)=(l.map total).sum := by
  induction l with
  | nil =>
    change total (fun _ : Fin d => 0) = 0
    exact total_zero d
  | cons a l ih =>
    have he : weight (a::l) = fun j => a j+weight l j := by
      funext j
      simp [weight]
    rw [he,total_add,ih]
    simp

theorem total_weight_uniform {d m : Nat} (l : List (Vec d)) (h : ∀ a ∈ l, total a=m) :
    total (weight l)=m*l.length := by
  rw [total_weight]
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := h a (by simp)
    have hl := ih (fun a ha => h a (by simp [ha]))
    simp only [List.map_cons,List.sum_cons,List.length_cons,ha,hl,Nat.mul_succ]
    omega

theorem total_weight_lower {d h : Nat} (l : List (Vec d)) (hl : ∀ a∈l, h≤total a) :
    h*l.length≤total (weight l) := by
  rw [total_weight]
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := hl a (by simp)
    have ht := ih (fun a ha => hl a (by simp [ha]))
    simp only [List.map_cons,List.sum_cons,List.length_cons,Nat.mul_succ]
    omega

def Tight {d : Nat} (a y : Vec d) : Prop := ∃ i, y i<a i

-- Choose a tight coordinate for each occupied atom. Each chosen index
-- consumes at least y_i+1 of the available weight in that coordinate.
theorem tight_assignment {d : Nat} (l : List (Vec d)) (y : Vec d)
    (h : ∀ a∈l, Tight a y) :
    ∃ c : Vec d, total c=l.length ∧ ∀ i, (y i+1)*c i≤weight l i := by
  induction l with
  | nil =>
    refine ⟨fun _ => 0,by simp [total_zero],?_⟩
    intro i
    simp [weight]
  | cons a l ih =>
    obtain ⟨j,hj⟩ := h a (by simp)
    obtain ⟨c,hc,hcap⟩ := ih (fun a ha => h a (by simp [ha]))
    refine ⟨fun i => c i+point j i,?_,?_⟩
    · rw [total_add,hc,total_point]
      rfl
    · intro i
      simp only [Nat.mul_add,weight,List.map_cons,List.sum_cons]
      have hi := hcap i
      by_cases he : i=j
      · subst i
        simp [point]
        unfold weight at hi
        omega
      · simp [point,he]
        unfold weight at hi
        omega

theorem local_count_bound (x y c : Nat) (h : (y+1)*c≤x+y) : c≤x := by
  by_cases hn : c≤x
  · exact hn
  · have h1 := Nat.mul_le_mul_left (y+1) (show x+1≤c by omega)
    rw [Nat.mul_succ,Nat.add_mul,Nat.one_mul] at h1
    omega

theorem count_le_target {d : Nat} (l : List (Vec d)) (x y : Vec d)
    (hw : ∀ i, weight l i=x i+y i) (h : ∀ a∈l, Tight a y) : l.length≤total x := by
  obtain ⟨c,hc,hcap⟩ := tight_assignment l y h
  have hcx : ∀ i, c i≤x i := by
    intro i
    apply local_count_bound (x i) (y i) (c i)
    simpa [hw i] using hcap i
  rw [← hc]
  exact total_mono c x hcx

-- If some coordinate can never be tight, all length can be charged to
-- the others. The formal bound retains that actual excluded coordinate.
theorem tight_assignment_excluding {d : Nat} (l : List (Vec d)) (y : Vec d) (j : Fin d)
    (h : ∀ a∈l, ∃ i, i≠j ∧ y i<a i) :
    ∃ c : Vec d, total c=l.length ∧ c j=0 ∧ ∀ i, (y i+1)*c i≤weight l i := by
  induction l with
  | nil =>
    refine ⟨fun _ => 0,by simp [total_zero],rfl,?_⟩
    intro i
    simp [weight]
  | cons a l ih =>
    obtain ⟨k,hkj,hk⟩ := h a (by simp)
    obtain ⟨c,hc,hcj,hcap⟩ := ih (fun a ha => h a (by simp [ha]))
    refine ⟨fun i => c i+point k i,?_,?_,?_⟩
    · rw [total_add,hc,total_point]
      rfl
    · simp [point,hcj,Ne.symm hkj]
    · intro i
      simp only [Nat.mul_add,weight,List.map_cons,List.sum_cons]
      have hi := hcap i
      by_cases he : i=k
      · subst i
        simp [point]
        unfold weight at hi
        omega
      · simp [point,he]
        unfold weight at hi
        omega

theorem total_scaled_point {d : Nat} (i : Fin d) (t : Nat) :
    total (fun j => t*point i j)=t := by
  induction t with
  | zero => simpa [Nat.zero_mul] using total_zero d
  | succ t ih =>
    have he : (fun j => (t+1)*point i j) = fun j => t*point i j+point i j := by
      funext j
      simp [Nat.add_mul]
    rw [he,total_add,ih,total_point]

theorem excluded_bound {d : Nat} (l : List (Vec d)) (x y : Vec d) (j : Fin d)
    (hw : ∀ i, weight l i=x i+y i) (h : ∀ a∈l, ∃ i, i≠j ∧ y i<a i) :
    l.length+x j≤total x := by
  obtain ⟨c,hc,hcj,hcap⟩ := tight_assignment_excluding l y j h
  have hcx : ∀ i, c i+x j*point j i≤x i := by
    intro i
    by_cases he : i=j
    · subst i
      simp [point,hcj]
    · simp [point,he]
      apply local_count_bound (x i) (y i) (c i)
      simpa [hw i] using hcap i
  have hs := total_mono (fun i => c i+x j*point j i) x hcx
  rw [total_add,hc,total_scaled_point] at hs
  exact hs

-- Uniform coordinate bounds: a large excess coordinate is never tight.
theorem large_coordinate_bound {d m : Nat} (l : List (Vec d)) (x y : Vec d) (j : Fin d)
    (hw : ∀ i, weight l i=x i+y i) (h : ∀ a∈l, Tight a y)
    (ha : ∀ a∈l, ∀ i, a i≤m) (hy : m≤y j) : l.length+x j≤total x := by
  apply excluded_bound l x y j hw
  intro a hm
  obtain ⟨i,hi⟩ := h a hm
  refine ⟨i,?_,hi⟩
  intro he
  subst i
  have hb := ha a hm j
  omega

theorem bounded_excess_weight {d m h : Nat} (l : List (Vec d)) (x y : Vec d)
    (hw : ∀ i, weight l i=x i+y i) (ha : ∀ a∈l, h≤total a)
    (hy : ∀ i, y i<m) : h*l.length≤total x+d*(m-1) := by
  have he : weight l = fun i => x i+y i := funext hw
  have h1 := total_weight_lower l ha
  rw [he,total_add] at h1
  have h2 := total_mono y (fun _ => m-1) (fun i => by have := hy i; omega)
  rw [total_const] at h2
  omega

#print axioms tight_assignment
#print axioms count_le_target
#print axioms excluded_bound
#print axioms large_coordinate_bound
#print axioms bounded_excess_weight


-- Semantic definition: the uniform congruence monoid is {x : m | sum x_i}.
def Member {d : Nat} (m : Nat) (x : Vec d) : Prop := m ∣ total x

def Atom {d : Nat} (m : Nat) (a : Vec d) : Prop :=
    Member m a ∧ 0<total a ∧ ¬ ∃ u v : Vec d,
      Member m u ∧ Member m v ∧ 0<total u ∧ 0<total v ∧
      (∀ i, a i=u i+v i)

def LiteralBullet {d : Nat} (m : Nat) (x : Vec d) (l : List (Vec d)) : Prop :=
    ∃ y : Vec d, Member m y ∧ (∀ i, weight l i=x i+y i) ∧
      ∀ a∈l, Atom m a ∧ ¬ ∃ z : Vec d, Member m z ∧ ∀ i, y i=a i+z i

def UniformBullet {d : Nat} (m : Nat) (x : Vec d) (l : List (Vec d)) : Prop :=
    ∃ y : Vec d, Member m y ∧ (∀ i, weight l i=x i+y i) ∧
      ∀ a∈l, total a=m ∧ Tight a y

theorem total_cons {d : Nat} (x : Vec (d+1)) :
    total x=x 0+total (fun i => x i.succ) := by
  simp [total,List.ofFn_succ]

theorem subvector_exact {d : Nat} (x : Vec d) (t : Nat) (h : t≤total x) :
    ∃ y : Vec d, (∀ i, y i≤x i) ∧ total y=t := by
  induction d generalizing t with
  | zero =>
    refine ⟨fun _ => 0,fun i => Fin.elim0 i,?_⟩
    simp [total,List.ofFn_zero] at h ⊢
    omega
  | succ d ih =>
    rw [total_cons] at h
    let b := min t (x 0)
    have hb : t-b≤total (fun i => x i.succ) := by
      dsimp [b]
      omega
    obtain ⟨z,hz,hzt⟩ := ih (fun i => x i.succ) (t-b) hb
    let y : Vec (d+1) := Fin.cases b z
    refine ⟨y,?_,?_⟩
    · intro i
      obtain he | ⟨j,he⟩ := Fin.eq_zero_or_eq_succ i
      · subst i
        simp [y,b]
        exact Nat.min_le_right _ _
      · subst i
        simpa [y] using hz j
    · rw [total_cons]
      have he : (fun i : Fin d => y i.succ)=z := by funext i; simp [y]
      rw [he,hzt]
      simp [y,b]
      omega

theorem total_diff {d : Nat} (x y : Vec d) (h : ∀ i, y i≤x i) :
    total (fun i => x i-y i)+total y=total x := by
  rw [← total_add]
  congr 1
  funext i
  exact Nat.sub_add_cancel (h i)

theorem atom_iff_weight {d m : Nat} (a : Vec d) (hm : 0<m) : Atom m a ↔ total a=m := by
  constructor
  · rintro ⟨hmem,hpos,hind⟩
    obtain ⟨k,hk⟩ := hmem
    have hkpos : 0<k := by
      by_cases hz : k=0
      · simp [hz] at hk; omega
      · omega
    by_cases h1 : k=1
    · simpa [h1] using hk
    · exfalso
      have hkm : m≤total a := by
        rw [hk]
        simpa using Nat.mul_le_mul_left m (show 1≤k by omega)
      obtain ⟨u,hu,hut⟩ := subvector_exact a m hkm
      let v : Vec d := fun i => a i-u i
      have hv : total v+total u=total a := total_diff a u hu
      have he : total v=m*(k-1) := by
        rw [Nat.mul_sub,Nat.mul_one]
        omega
      have hvpos : 0<total v := by rw [he]; exact Nat.mul_pos hm (by omega)
      apply hind
      refine ⟨u,v,⟨1,by simp [hut]⟩,⟨k-1,he⟩,by omega,hvpos,?_⟩
      intro i
      dsimp [v]
      have hi := hu i
      omega
  · intro ht
    refine ⟨⟨1,by simpa using ht⟩,by omega,?_⟩
    rintro ⟨u,v,⟨p,hp⟩,⟨q,hq⟩,hu,hv,he⟩
    have hsum : total a=total u+total v := by rw [show a=(fun i => u i+v i) from funext he,total_add]
    have hp' : 1≤p := by
      by_cases hz : p=0
      · simp [hz] at hp; omega
      · omega
    have hq' : 1≤q := by
      by_cases hz : q=0
      · simp [hz] at hq; omega
      · omega
    have hh1 := Nat.mul_le_mul_left m hp'
    have hh2 := Nat.mul_le_mul_left m hq'
    simp at hh1 hh2
    omega

theorem member_diff {d m : Nat} (y a : Vec d) (hy : Member m y) (ha : Member m a)
    (hle : ∀ i, a i≤y i) : Member m (fun i => y i-a i) := by
  obtain ⟨p,hp⟩ := hy
  obtain ⟨q,hq⟩ := ha
  have he := total_diff y a hle
  have hd : total (fun i => y i-a i)=m*p-m*q := by omega
  exact ⟨p-q,by rw [Nat.mul_sub]; exact hd⟩

theorem tight_iff_no_delete {d m : Nat} (y a : Vec d) (hy : Member m y) (ha : Member m a) :
    Tight a y ↔ ¬ ∃ z : Vec d, Member m z ∧ ∀ i, y i=a i+z i := by
  constructor
  · rintro ⟨i,hi⟩ ⟨z,_,he⟩
    have h := he i
    omega
  · intro h
    by_cases ht : Tight a y
    · exact ht
    · exfalso
      have hle : ∀ i, a i≤y i := by
        intro i
        by_cases hi : a i≤y i
        · exact hi
        · exact False.elim (ht ⟨i,by omega⟩)
      apply h
      refine ⟨fun i => y i-a i,member_diff y a hy ha hle,?_⟩
      intro i
      have hi := hle i
      simp only
      omega

theorem literal_iff_uniform {d m : Nat} (x : Vec d) (l : List (Vec d)) (hm : 0<m) :
    LiteralBullet m x l ↔ UniformBullet m x l := by
  constructor
  · rintro ⟨y,hy,hw,h⟩
    refine ⟨y,hy,hw,?_⟩
    intro a ha
    obtain ⟨hat,hdel⟩ := h a ha
    exact ⟨(atom_iff_weight a hm).1 hat,(tight_iff_no_delete y a hy hat.1).2 hdel⟩
  · rintro ⟨y,hy,hw,h⟩
    refine ⟨y,hy,hw,?_⟩
    intro a ha
    obtain ⟨hat,ht⟩ := h a ha
    have hat' := (atom_iff_weight a hm).2 hat
    exact ⟨hat',(tight_iff_no_delete y a hy hat'.1).1 ht⟩

theorem coord_le_total {d : Nat} (x : Vec d) (i : Fin d) : x i≤total x := by
  have h := total_mono (fun j => x i*point i j) x (fun j => by
    by_cases he : j=i
    · subst j; simp [point]
    · simp [point,he])
  rwa [total_scaled_point] at h

theorem total_const_eq {d t : Nat} (x : Vec d) (h : ∀ i, t≤x i) (he : total x=d*t) :
    ∀ i, x i=t := by
  intro i
  have hd := total_diff x (fun _ => t) h
  rw [total_const,he] at hd
  have hi := coord_le_total (fun j => x j-t) i
  have hti := h i
  omega

theorem total_scale {d : Nat} (x : Vec d) (k : Nat) : total (fun i => k*x i)=k*total x := by
  induction k with
  | zero => simp [total_zero]
  | succ k ih =>
    have he : (fun i => (k+1)*x i) = fun i => k*x i+x i := by funext i; simp [Nat.add_mul]
    rw [he,total_add,ih,Nat.succ_mul]

theorem weight_append {d : Nat} (l r : List (Vec d)) :
    weight (l++r)=fun i => weight l i+weight r i := by
  funext i
  simp [weight,List.sum_append]

theorem weight_replicate {d : Nat} (a : Vec d) (n : Nat) :
    weight (List.replicate n a)=fun i => n*a i := by
  induction n with
  | zero => funext i; simp [weight]
  | succ n ih =>
    funext i
    rw [List.replicate_succ]
    have he : weight (a::List.replicate n a) i=a i+weight (List.replicate n a) i := by simp [weight]
    rw [he,ih,Nat.succ_mul]
    simp only
    omega

-- A list with exactly the requested counts of one specified vector per index.
theorem vector_list {d : Nat} (c : Vec d) (A : Fin d → Vec d) :
    ∃ l : List (Vec d), l.length=total c ∧
      (∀ a∈l, ∃ i, 0<c i ∧ a=A i) ∧
      (∀ k, weight l k=total (fun i => c i*A i k)) := by
  -- Induct on the total requested count, reducing a single nonzero count.
  let P := fun n => ∀ c : Vec d, total c=n → ∃ l : List (Vec d), l.length=total c ∧
      (∀ a∈l, ∃ i, 0<c i ∧ a=A i) ∧
      (∀ k, weight l k=total (fun i => c i*A i k))
  have main : ∀ n, P n := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro c hc
      by_cases hz : n=0
      · refine ⟨[],by simp [hc,hz],by simp,?_⟩
        intro k
        have he : (fun i => c i*A i k) = (fun _ => 0) := by
          funext i
          have hh := coord_le_total c i
          have hci : c i=0 := by omega
          simp [hci]
        rw [he,total_zero]
        rfl
      · have hi : ∃ i, 0<c i := by
          by_cases he : ∃ i, 0<c i
          · exact he
          · exfalso
            have hh : c=(fun _ => 0) := by
              funext i
              by_cases h : c i=0
              · exact h
              · exact False.elim (he ⟨i,by omega⟩)
            rw [hh,total_zero] at hc
            omega
        obtain ⟨i,hi⟩ := hi
        let b : Vec d := fun j => c j-point i j
        have hle : ∀ j, point i j≤c j := by
          intro j
          by_cases hj : j=i
          · subst j; simp [point]; omega
          · simp [point,hj]
        have ht := total_diff c (point i) hle
        change total b+total (point i)=total c at ht
        rw [total_point] at ht
        have hlt : total b<n := by omega
        obtain ⟨l,hl,hmem,hw⟩ := ih (total b) hlt b rfl
        refine ⟨A i::l,by simp [hl]; omega,?_,?_⟩
        · intro a ha
          rcases List.mem_cons.1 ha with he | ha
          · exact ⟨i,hi,he⟩
          · obtain ⟨j,hj,he⟩ := hmem a ha
            refine ⟨j,?_,he⟩
            dsimp [b] at hj
            omega
        · intro k
          have hrep : (fun j => c j*A j k) = fun j => b j*A j k+A i k*point i j := by
            funext j
            by_cases hj : j=i
            · subst j
              have hci : c i-1+1=c i := by omega
              simp only [b,point,ite_true,Nat.mul_one]
              calc
                c i * A i k = (c i-1+1)*A i k := congrArg (fun z => z*A i k) hci.symm
                _ = _ := by simp [Nat.add_mul]
            · simp [b,point,hj]
          rw [hrep,total_add,total_scaled_point]
          have he : weight (A i::l) k=A i k+weight l k := by simp [weight]
          rw [he,hw]
          omega
  exact main (total c) c rfl

#print axioms atom_iff_weight
#print axioms literal_iff_uniform
#print axioms vector_list


theorem total_pick {d : Nat} (c : Vec d) (k : Fin d) :
    total (fun i => c i*point i k)=c k := by
  have he : (fun i => c i*point i k) = fun i => c k*point k i := by
    funext i
    by_cases h : i=k
    · subst i; simp [point]
    · simp [point,h,Ne.symm h]
  rw [he,total_scaled_point]

def sinkAtom {d : Nat} (m : Nat) (j i : Fin d) : Vec d :=
    fun k => point i k+(m-1)*point j k

theorem sink_atom_weight {d m : Nat} (j i : Fin d) (hm : 1≤m) : total (sinkAtom m j i)=m := by
  unfold sinkAtom
  rw [total_add,total_point,total_scaled_point]
  omega

theorem sink_witness {d m : Nat} (x : Vec d) (j : Fin d) (hd : 2≤d) (hm : 2≤m)
    (hx : Member m x) (hmin : ∀ i, x j≤x i) :
    ∃ l : List (Vec d), LiteralBullet m x l ∧ l.length+x j=total x := by
  let c : Vec d := fun i => if i=j then 0 else x i
  have hc : total c+x j=total x := by
    have he : (fun i => c i+x j*point j i)=x := by
      funext i
      by_cases h : i=j
      · subst i; simp [c,point]
      · simp [c,point,h]
    have he' := congrArg total he
    rw [total_add,total_scaled_point] at he'
    exact he'
  have hT := total_mono (fun _ => x j) x hmin
  rw [total_const] at hT
  have h2 := Nat.mul_le_mul_right (x j) hd
  have hcover : x j≤total c := by omega
  obtain ⟨l,hl,ha,hw⟩ := vector_list c (sinkAtom m j)
  have hweight : ∀ k, weight l k=c k+((m-1)*point j k)*total c := by
    intro k
    rw [hw]
    have he : (fun i => c i*sinkAtom m j i k) =
        fun i => c i*point i k+((m-1)*point j k)*c i := by
      funext i
      simp only [sinkAtom,Nat.mul_add]
      rw [Nat.mul_comm (c i) ((m-1)*point j k)]
    rw [he,total_add,total_pick,total_scale]
  have htotal : ∀ a∈l, total a=m := by
    intro a h
    obtain ⟨i,_,he⟩ := ha a h
    rw [he,sink_atom_weight j i (by omega)]
  have hwge : ∀ k, x k≤weight l k := by
    intro k
    rw [hweight]
    by_cases h : k=j
    · subst k
      simp [c,point]
      change x j≤(m-1)*total c
      have hprod := Nat.mul_le_mul_right (total c) (show 1≤m-1 by omega)
      simp at hprod
      omega
    · simp [c,point,h]
  let y : Vec d := fun i => weight l i-x i
  have hy : Member m y := by
    apply member_diff (weight l) x _ hx hwge
    exact ⟨l.length,total_weight_uniform l htotal⟩
  have hbul : UniformBullet m x l := by
    refine ⟨y,hy,?_,?_⟩
    · intro i
      have hh := hwge i
      dsimp [y]
      omega
    · intro a h
      obtain ⟨i,hi,he⟩ := ha a h
      have hine : i≠j := by
        intro hh; subst i; simp [c] at hi
      refine ⟨htotal a h,i,?_⟩
      rw [he]
      have hwi := hweight i
      simp [c,point,hine] at hwi
      simp [y,sinkAtom,point,hine,hwi]
  exact ⟨l,(literal_iff_uniform x l (by omega)).2 hbul,by omega⟩

theorem all_ones_witness {d m : Nat} (x : Vec d) (hm : 2≤m) (hx : ∀ i, x i=1)
    (hd : m∣d) : ∃ l : List (Vec d), LiteralBullet m x l ∧ l.length=d := by
  let c : Vec d := fun _ => 1
  let A : Fin d → Vec d := fun i k => m*point i k
  obtain ⟨l,hl,ha,hw⟩ := vector_list c A
  have hlen : l.length=d := by rw [hl]; simp [c,total_const]
  have hweight : ∀ k, weight l k=m := by
    intro k
    rw [hw]
    have he : (fun i => c i*A i k)=fun i => m*point k i := by
      funext i
      by_cases h : i=k
      · subst i; simp [c,A,point]
      · simp [c,A,point,h,Ne.symm h]
    rw [he,total_scaled_point]
  have hy : Member m (fun _ : Fin d => m-1) := by
    unfold Member
    rw [total_const]
    obtain ⟨q,hq⟩ := hd
    refine ⟨q*(m-1),?_⟩
    rw [hq,Nat.mul_assoc]
  have hb : UniformBullet m x l := by
    refine ⟨fun _ => m-1,hy,?_,?_⟩
    · intro i
      rw [hweight,hx i]
      change m=1+(m-1)
      omega
    · intro a h
      obtain ⟨i,_,he⟩ := ha a h
      rw [he]
      refine ⟨total_scaled_point i m,i,?_⟩
      simp [A,point]
      change m-1<m
      omega
  exact ⟨l,(literal_iff_uniform x l (by omega)).2 hb,hlen⟩

#print axioms sink_witness
#print axioms all_ones_witness


theorem bound_min_one (d m T L : Nat) (hm : 2≤m) (hT : d<T)
    (h : m*L≤T+d*(m-1)) : L+1≤T := by
  by_cases hn : L<T
  · omega
  · have h1 := Nat.mul_le_mul_left m (show T≤L by omega)
    have he : m=(m-1)+1 := by omega
    have h2 : (m-1)*T+T=m*T := by
      calc
        (m-1)*T+T=((m-1)+1)*T := by simp [Nat.add_mul]
        _ = m*T := by rw [← he]
    have h3 : (m-1)*T≤(m-1)*d := by
      rw [Nat.mul_comm (m-1) d]
      omega
    have h4 := Nat.le_of_mul_le_mul_left h3 (show 0<m-1 by omega)
    omega

theorem bound_min_ge_two (d m T t L : Nat) (hm : 2≤m) (ht : 2≤t)
    (hT : d*t≤T) (hsize : 2*m≤d*(m-1)) (h : m*L≤T+d*(m-1)) : L+t≤T := by
  let A := d*(m-1)
  let B := A-m
  have hA : 2*m≤A := hsize
  have hB : B+m=A := by dsimp [B]; omega
  have h2B : A≤2*B := by dsimp [B]; omega
  have hmul := Nat.mul_le_mul_right B ht
  rw [Nat.mul_comm 2 B,Nat.mul_comm t B] at hmul
  have hAb : A≤B*t := by omega
  have hBt : B*t+m*t=A*t := by rw [← Nat.add_mul,hB]
  have hAt : A+m*t≤A*t := by omega
  have hProd := Nat.mul_le_mul_left (m-1) hT
  have hAssoc : (m-1)*(d*t)=A*t := by
    rw [← Nat.mul_assoc,Nat.mul_comm (m-1) d]
  rw [hAssoc] at hProd
  have hmt : m*T=(m-1)*T+T := by
    calc
      m*T=((m-1)+1)*T := by rw [show (m-1)+1=m by omega]
      _ = _ := by simp [Nat.add_mul]
  have hsum : m*(L+t)≤m*T := by
    rw [Nat.mul_add,hmt]
    change m*L≤T+A at h
    omega
  exact Nat.le_of_mul_le_mul_left hsum (by omega)

theorem size_condition (d m : Nat) (hd : 3≤d) (hm : 2≤m) (hex : ¬ (d=3 ∧ m=2)) :
    2*m≤d*(m-1) := by
  by_cases h : m=2
  · subst m
    simp
    omega
  · have hm3 : 3≤m := by omega
    have hh := Nat.mul_le_mul_right (m-1) hd
    omega

theorem uniform_upper_nonexception {d m : Nat} (x : Vec d) (j : Fin d)
    (hd : 3≤d) (hm : 2≤m) (hmin : ∀ i, x j≤x i) (hnot : ¬ ∀ i, x i=1)
    (l : List (Vec d)) (hbul : LiteralBullet m x l) : l.length+x j≤total x := by
  obtain ⟨y,hy,hw,ha⟩ := (literal_iff_uniform x l (by omega)).1 hbul
  have htight : ∀ a∈l, Tight a y := fun a ha' => (ha a ha').2
  have hatom : ∀ a∈l, total a=m := fun a ha' => (ha a ha').1
  have hcoord : ∀ a∈l, ∀ i, a i≤m := by
    intro a ha' i
    have h := coord_le_total a i
    rw [hatom a ha'] at h
    exact h
  have hT := total_mono (fun _ => x j) x hmin
  rw [total_const] at hT
  by_cases hz : x j=0
  · have h := count_le_target l x y hw htight
    omega
  · by_cases hlarge : ∃ k, m≤y k
    · obtain ⟨k,hk⟩ := hlarge
      have h := large_coordinate_bound l x y k hw htight hcoord hk
      have hmin' := hmin k
      omega
    · have hbounded : ∀ k, y k<m := by
        intro k
        by_cases h : y k<m
        · exact h
        · exact False.elim (hlarge ⟨k,by omega⟩)
      have hbound := bounded_excess_weight (h:=m) l x y hw (fun a ha' => Nat.le_of_eq (hatom a ha').symm) hbounded
      by_cases h1 : x j=1
      · have hTd : d<total x := by
          by_cases h : total x=d
          · have hall := total_const_eq x (t:=1) (fun i => by have hi := hmin i; omega) (by omega)
            exact False.elim (hnot hall)
          · simp [h1] at hT
            omega
        have h := bound_min_one d m (total x) l.length hm hTd hbound
        omega
      · have ht2 : 2≤x j := by omega
        by_cases he : d=3 ∧ m=2
        · obtain ⟨rfl,rfl⟩ := he
          have hY := total_mono y (fun _ => 1) (fun k => by have h := hbounded k; omega)
          rw [total_const] at hY
          obtain ⟨k,hk⟩ := hy
          have hY2 : total y≤2 := by omega
          have hW := total_weight_uniform l hatom
          have he : weight l=(fun i => x i+y i) := funext hw
          rw [he,total_add] at hW
          omega
        · exact bound_min_ge_two d m (total x) (x j) l.length hm ht2 hT (size_condition d m hd hm he) hbound

def Maximum {d : Nat} (m : Nat) (x : Vec d) (N : Nat) : Prop :=
    (∃ l : List (Vec d), LiteralBullet m x l ∧ l.length=N) ∧
    (∀ l : List (Vec d), LiteralBullet m x l → l.length≤N)

theorem exact_uniform_nonexception {d m : Nat} (x : Vec d) (j : Fin d)
    (hd : 3≤d) (hm : 2≤m) (hx : Member m x) (hmin : ∀ i, x j≤x i)
    (hnot : ¬ ∀ i, x i=1) : Maximum m x (total x-x j) := by
  constructor
  · obtain ⟨l,hl,h⟩ := sink_witness x j (by omega) hm hx hmin
    exact ⟨l,hl,by omega⟩
  · intro l hl
    have h := uniform_upper_nonexception x j hd hm hmin hnot l hl
    omega

theorem exact_uniform_all_ones {d m : Nat} (x : Vec d) (hm : 2≤m)
    (hx : Member m x) (hones : ∀ i, x i=1) : Maximum m x d := by
  have ht : total x=d := by
    rw [show x=(fun _ => 1) from funext hones,total_const,Nat.mul_one]
  have hd : m∣d := by simpa [Member,ht] using hx
  constructor
  · exact all_ones_witness x hm hones hd
  · intro l hl
    obtain ⟨y,_,hw,ha⟩ := (literal_iff_uniform x l (by omega)).1 hl
    have h := count_le_target l x y hw (fun a ha' => (ha a ha').2)
    omega

#print axioms bound_min_one
#print axioms bound_min_ge_two
#print axioms uniform_upper_nonexception
#print axioms exact_uniform_nonexception
#print axioms exact_uniform_all_ones


theorem min_exists (d : Nat) (x : Vec (d+1)) : ∃ j : Fin (d+1), ∀ i, x j≤x i := by
  induction d with
  | zero =>
    refine ⟨0,?_⟩
    intro i
    have he : i=0 := Fin.eq_of_val_eq (by have := i.isLt; omega)
    rw [he]
    exact Nat.le_refl _
  | succ d ih =>
    obtain ⟨j,hj⟩ := ih (fun i => x i.succ)
    by_cases h : x 0≤x j.succ
    · refine ⟨0,?_⟩
      intro i
      obtain he | ⟨k,he⟩ := Fin.eq_zero_or_eq_succ i
      · rw [he]
        exact Nat.le_refl _
      · rw [he]
        exact Nat.le_trans h (hj k)
    · refine ⟨j.succ,?_⟩
      intro i
      obtain he | ⟨k,he⟩ := Fin.eq_zero_or_eq_succ i
      · rw [he]
        omega
      · rw [he]
        exact hj k

theorem exact_uniform_two_dim {m : Nat} (x : Vec 2) (j : Fin 2) (hm : 3≤m)
    (hx : Member m x) (hmin : ∀ i, x j≤x i) : Maximum m x (total x-x j) := by
  constructor
  · obtain ⟨l,hl,h⟩ := sink_witness x j (by omega) (by omega) hx hmin
    exact ⟨l,hl,by omega⟩
  · intro l hl
    obtain ⟨y,hy,hw,ha⟩ := (literal_iff_uniform x l (by omega)).1 hl
    have htight : ∀ a∈l, Tight a y := fun a ha' => (ha a ha').2
    have hatom : ∀ a∈l, total a=m := fun a ha' => (ha a ha').1
    have hcoord : ∀ a∈l, ∀ i, a i≤m := by
      intro a ha' i
      have h := coord_le_total a i
      rw [hatom a ha'] at h
      exact h
    by_cases hmin0 : x j=0
    · have h := count_le_target l x y hw htight
      omega
    · by_cases hlarge : ∃ i, m≤y i
      · obtain ⟨i,hi⟩ := hlarge
        have h := large_coordinate_bound l x y i hw htight hcoord hi
        have hmin' := hmin i
        omega
      · have hY := total_mono y (fun _ => m-1) (fun i => by
          by_cases h : m≤y i
          · exact False.elim (hlarge ⟨i,h⟩)
          · omega)
        rw [total_const] at hY
        obtain ⟨p,hp⟩ := hy
        have hp1 : p≤1 := by
          by_cases h : p≤1
          · exact h
          · have h2 := Nat.mul_le_mul_left m (show 2≤p by omega)
            omega
        have hY' : total y≤m := by
          have h := Nat.mul_le_mul_left m hp1
          omega
        obtain ⟨k,hk⟩ := hx
        have hT := total_mono (fun _ => x j) x hmin
        rw [total_const] at hT
        have hk1 : 1≤k := by
          by_cases h : k=0
          · simp [h] at hk; omega
          · omega
        have hW := total_weight_uniform l hatom
        rw [show weight l=(fun i => x i+y i) from funext hw,total_add] at hW
        have hL : m*l.length≤m*(k+1) := by
          rw [Nat.mul_add,Nat.mul_one]
          omega
        have hL' := Nat.le_of_mul_le_mul_left hL (show 0<m by omega)
        have h3 := Nat.mul_le_mul_right k hm
        omega

#print axioms min_exists
#print axioms exact_uniform_two_dim

theorem total_two (x : Vec 2) : total x=x 0+x 1 := by
  simp [total,List.ofFn_succ,List.ofFn_zero]

theorem fin_two (i : Fin 2) : i=0 ∨ i=1 := by
  by_cases h : i.val=0
  · left; exact Fin.eq_of_val_eq h
  · right; apply Fin.eq_of_val_eq; have := i.isLt; omega

theorem even_weight_zero (l : List (Vec 2)) (h : ∀ a∈l, a 0%2=0) : weight l 0%2=0 := by
  induction l with
  | nil => simp [weight]
  | cons a r ih =>
    have hA := h a (by simp)
    have hR := ih (fun b hb => h b (by simp [hb]))
    have he : weight (a::r) 0=a 0+weight r 0 := by simp [weight]
    rw [he]
    omega

theorem even_two_upper (x : Vec 2) (j : Fin 2) (hx : Member 2 x)
    (hmin : ∀ i, x j≤x i) (l : List (Vec 2)) (hl : LiteralBullet 2 x l) :
    l.length ≤ total x-x j + (if x 0=x 1 ∧ x 0%2=1 then 1 else 0) := by
  obtain ⟨y,hy,hw,ha⟩ := (literal_iff_uniform x l (by omega)).1 hl
  have htight : ∀ a∈l, Tight a y := fun a ha' => (ha a ha').2
  have hatom : ∀ a∈l, total a=2 := fun a ha' => (ha a ha').1
  have hcoord : ∀ a∈l, ∀ i, a i≤2 := by
    intro a ha' i
    have h := coord_le_total a i
    rw [hatom a ha'] at h
    exact h
  by_cases hlarge : ∃ i, 2≤y i
  · obtain ⟨i,hi⟩ := hlarge
    have h := large_coordinate_bound l x y i hw htight hcoord hi
    have hmin' := hmin i
    omega
  · have hy0 : y 0≤1 := by
      by_cases h : y 0≤1
      · exact h
      · exact False.elim (hlarge ⟨0,by omega⟩)
    have hy1 : y 1≤1 := by
      by_cases h : y 1≤1
      · exact h
      · exact False.elim (hlarge ⟨1,by omega⟩)
    have hY : 2∣y 0+y 1 := by simpa [Member,total_two] using hy
    have hX : 2∣x 0+x 1 := by simpa [Member,total_two] using hx
    have hW := total_weight_uniform l hatom
    rw [show weight l=(fun i => x i+y i) from funext hw,total_add,total_two x,total_two y] at hW
    have hm0 := hmin 0
    have hm1 := hmin 1
    have hj := fin_two j
    by_cases hz : y 0+y 1=0
    · rw [total_two]
      split <;> omega
    · have hys : y 0=1 ∧ y 1=1 := by omega
      have heven : ∀ a∈l, a 0%2=0 := by
        intro a ha'
        have ht := htight a ha'
        have hwt := hatom a ha'
        rw [total_two] at hwt
        obtain ⟨i,hi⟩ := ht
        rcases fin_two i with rfl | rfl <;> omega
      have hweven := even_weight_zero l heven
      have hw0 := hw 0
      have hxodd : x 0%2=1 := by omega
      rw [total_two]
      split <;> omega

theorem even_two_witness (x : Vec 2) (he : x 0=x 1 ∧ x 0%2=1) :
    ∃ l : List (Vec 2), LiteralBullet 2 x l ∧ l.length=x 0+1 := by
  let a : Vec 2 := fun i => 2*point 0 i
  let b : Vec 2 := fun i => 2*point 1 i
  let n := x 0/2+1
  let l := List.replicate n a ++ List.replicate n b
  refine ⟨l,(literal_iff_uniform x l (by omega)).2 ?_,?_⟩
  · refine ⟨fun _ => 1,⟨1,by simp [total_const]⟩,?_,?_⟩
    · intro i
      dsimp [l]
      rw [weight_append,weight_replicate,weight_replicate]
      rcases fin_two i with rfl | rfl <;> simp [a,b,point,n] <;> omega
    · intro v hv
      have hm : v=a ∨ v=b := by
        simpa [l] using hv
      rcases hm with rfl | rfl
      · refine ⟨by simp [a,total_scaled_point],0,?_⟩
        simp [a,point]
      · refine ⟨by simp [b,total_scaled_point],1,?_⟩
        simp [b,point]
  · simp [l,n]
    omega

theorem exact_uniform_two_dim_even (x : Vec 2) (j : Fin 2) (hx : Member 2 x)
    (hmin : ∀ i, x j≤x i) :
    Maximum 2 x (total x-x j + (if x 0=x 1 ∧ x 0%2=1 then 1 else 0)) := by
  constructor
  · by_cases he : x 0=x 1 ∧ x 0%2=1
    · obtain ⟨l,hl,hlen⟩ := even_two_witness x he
      refine ⟨l,hl,?_⟩
      rw [if_pos he,total_two]
      rcases fin_two j with rfl | rfl <;> omega
    · obtain ⟨l,hl,hlen⟩ := sink_witness x j (by omega) (by omega) hx hmin
      exact ⟨l,hl,by rw [if_neg he]; omega⟩
  · intro l hl
    exact even_two_upper x j hx hmin l hl

#print axioms exact_uniform_two_dim_even

-- Strong charging retains the fact that every atom has weight at least two.
theorem strong_assignment {d : Nat} (l : List (Vec d)) (y : Vec d)
    (h : ∀ a∈l, Tight a y) (ha : ∀ a∈l, 2≤total a) :
    ∃ c : Vec d, total c=l.length ∧
      (∀ i, (y i+1)*c i≤weight l i) ∧
      total (fun i => max 2 (y i+1)*c i)≤total (weight l) := by
  induction l with
  | nil =>
    refine ⟨fun _ => 0,total_zero d,?_,?_⟩
    · intro i; simp [weight]
    · simp [Nat.mul_zero,total_zero]
  | cons a l ih =>
    obtain ⟨j,hj⟩ := h a (by simp)
    obtain ⟨c,hc,hcap,hstrong⟩ := ih (fun a ha' => h a (by simp [ha'])) (fun a ha' => ha a (by simp [ha']))
    have hw : weight (a::l) = fun i => a i+weight l i := by funext i; simp [weight]
    refine ⟨fun i => c i+point j i,?_,?_,?_⟩
    · rw [total_add,hc,total_point]
      rfl
    · intro i
      simp only [Nat.mul_add,hw]
      have hi := hcap i
      by_cases he : i=j
      · subst i; simp [point]; omega
      · simp [point,he]; omega
    · have he : (fun i => max 2 (y i+1)*(c i+point j i)) =
          fun i => max 2 (y i+1)*c i+(max 2 (y j+1))*point j i := by
        funext i
        by_cases hi : i=j
        · subst i; simp [point,Nat.mul_add]
        · simp [point,hi]
      rw [he,total_add,total_scaled_point,hw,total_add]
      have hA := ha a (by simp)
      have hj' := coord_le_total a j
      have hm : max 2 (y j+1)≤total a := Nat.max_le.mpr ⟨hA,by omega⟩
      omega

theorem total_strict {d : Nat} (u v : Vec d) (hle : ∀ i, u i≤v i) (j : Fin d)
    (hlt : u j<v j) : total u<total v := by
  have he := total_diff v u hle
  have hj := coord_le_total (fun i => v i-u i) j
  omega

theorem local_mult_reduce (x y c k : Nat) (hy : k≤y) (hc : (y+1)*c≤x+y) :
    (k+1)*c≤x+k := by
  by_cases hc0 : c=0
  · simp [hc0]
  · have hprod := Nat.mul_le_mul_right (y-k) (show 1≤c by omega)
    simp only [Nat.one_mul] at hprod
    rw [Nat.mul_comm c (y-k)] at hprod
    have he : (y+1)*c=(k+1)*c+(y-k)*c := by
      rw [← Nat.add_mul]
      congr 1
      omega
    omega

theorem local_half_loss (x y c : Nat) (hy : 0<y) (hc : (y+1)*c≤x+y) :
    x/2≤x-c := by
  have h := local_mult_reduce x y c 1 (by omega) hc
  omega

theorem local_tight_loss (x y c t : Nat) (ht : 3≤t) (htodd : t%2=1) (hx : t≤x)
    (hy : 0<y) (hc : (y+1)*c≤x+y) (hdef : x-c=t/2) :
    x=t ∧ y=1 := by
  have hhalf := local_half_loss x y c hy hc
  have hcx := local_count_bound x y c hc
  have hxt : x=t := by omega
  constructor
  · exact hxt
  · by_cases hy1 : y=1
    · exact hy1
    · have h := local_mult_reduce x y c 2 (by omega) hc
      omega

theorem two_charge {d : Nat} (u : Vec d) (i j : Fin d) (hne : i≠j) :
    u i+u j≤total u := by
  have h := total_mono (fun k => u i*point i k+u j*point j k) u (fun k => by
    by_cases hki : k=i
    · subst k; simp [point,hne]
    · by_cases hkj : k=j
      · subst k; simp [point,Ne.symm hne]
      · simp [point,hki,hkj])
  rw [total_add,total_scaled_point,total_scaled_point] at h
  exact h

theorem three_charge {d : Nat} (u : Vec d) (i j k : Fin d)
    (hij : i≠j) (hik : i≠k) (hjk : j≠k) : u i+u j+u k≤total u := by
  have h := total_mono (fun q => u i*point i q+u j*point j q+u k*point k q) u (fun q => by
    by_cases hqi : q=i
    · subst q; simp [point,hij,hik]
    · by_cases hqj : q=j
      · subst q; simp [point,Ne.symm hij,hjk]
      · by_cases hqk : q=k
        · subst q; simp [point,Ne.symm hik,Ne.symm hjk]
        · simp [point,hqi,hqj,hqk])
  rw [total_add,total_add,total_scaled_point,total_scaled_point,total_scaled_point] at h
  exact h

theorem exists_third {d : Nat} (hd : 3≤d) (i j : Fin d) : ∃ k : Fin d, k≠i ∧ k≠j := by
  let a : Fin d := ⟨0,by omega⟩
  let b : Fin d := ⟨1,by omega⟩
  let c : Fin d := ⟨2,by omega⟩
  have hab : a≠b := by intro h; have he := congrArg Fin.val h; simp [a,b] at he
  have hac : a≠c := by intro h; have he := congrArg Fin.val h; simp [a,c] at he
  have hbc : b≠c := by intro h; have he := congrArg Fin.val h; simp [b,c] at he
  by_cases hai : a=i
  · by_cases hbj : b=j
    · exact ⟨c,by intro h; exact hac (hai.trans h.symm),by intro h; exact hbc (hbj.trans h.symm)⟩
    · exact ⟨b,by intro h; exact hab (hai.trans h.symm),hbj⟩
  · by_cases haj : a=j
    · by_cases hbi : b=i
      · exact ⟨c,by intro h; exact hbc (hbi.trans h.symm),by intro h; exact hac (haj.trans h.symm)⟩
      · exact ⟨b,hbi,by intro h; exact hab (haj.trans h.symm)⟩
    · exact ⟨a,hai,haj⟩

-- If the budget inequality is saturated in a coordinate with y=0,
-- at least one unit of additional cross-coordinate weight is mandatory.
theorem charge_saturation_contradiction {d : Nat} (x y c : Vec d)
    (hs : total (fun i => max 2 (y i+1)*c i)≤total x+total y)
    (heq : ∀ i, (y i+1)*c i=x i+y i)
    (j : Fin d) (hy : y j=0) (hc : 0<c j) : False := by
  have hm : ∀ i, x i+y i≤max 2 (y i+1)*c i := by
    intro i
    rw [← heq]
    exact Nat.mul_le_mul_right _ (Nat.le_max_right _ _)
  have hlt : x j+y j<max 2 (y j+1)*c j := by
    rw [← heq,hy]
    simp
    omega
  have h := total_strict (fun i => x i+y i) (fun i => max 2 (y i+1)*c i) hm j hlt
  rw [total_add] at h
  omega

-- All no-unit finite-index lattice monoids satisfy the same universal
-- upper bound. Only the single-coordinate excess condition uses the
-- congruence, and this condition is isolated here.
theorem strong_upper_nonexception_general {d m : Nat} (l : List (Vec d)) (x y : Vec d) (j : Fin d)
    (hd : 2≤d) (hdalt : 3≤d ∨ (∀ a∈l, (∀ i, y i=1) → 3≤total a))
    (hw : ∀ i, weight l i=x i+y i)
    (htight : ∀ a∈l, Tight a y) (hatom : ∀ a∈l, 2≤total a)
    (hcoord : ∀ a∈l, ∀ i, a i≤m)
    (hsolo : ∀ i, 0<y i → (∀ k, k≠i → y k=0) → m≤y i)
    (hmin : ∀ i, x j≤x i) (hnot : ¬ ∀ i, x i=1) :
    l.length+x j≤total x := by
  obtain ⟨c,hc,hcap',hstrong'⟩ := strong_assignment l y htight hatom
  have hcap : ∀ i, (y i+1)*c i≤x i+y i := by intro i; simpa [hw i] using hcap' i
  have hs : total (fun i => max 2 (y i+1)*c i)≤total x+total y := by
    rw [← total_add,← show weight l=(fun i => x i+y i) from funext hw]
    exact hstrong'
  have hcx : ∀ i, c i≤x i := fun i => local_count_bound (x i) (y i) (c i) (hcap i)
  let delta : Vec d := fun i => x i-c i
  have hdtotal : total delta+l.length=total x := by
    rw [← hc]
    exact total_diff x c hcx
  by_cases hgood : l.length+x j≤total x
  · exact hgood
  · exfalso
    let t := x j
    have hbad : total delta<t := by dsimp [t]; omega
    have htpos : 0<t := by omega
    have hmt : ∀ i, t≤x i := hmin
    by_cases ht1 : t=1
    · have hdz : total delta=0 := by omega
      have hc_eq : ∀ i, c i=x i := by
        intro i
        have hdi := coord_le_total delta i
        rw [hdz] at hdi
        dsimp [delta] at hdi
        have hci := hcx i
        omega
      have hzero : ∀ i, y i=0 ∨ x i=1 := by
        intro i
        by_cases hy : y i=0
        · exact Or.inl hy
        · right
          have hh := local_half_loss (x i) (y i) (c i) (by omega) (hcap i)
          rw [hc_eq i] at hh
          have hxi := hmt i
          omega
      have heq : ∀ i, (y i+1)*c i=x i+y i := by
        intro i
        rw [hc_eq i]
        rcases hzero i with he | he <;> simp [he,Nat.add_comm]
      have hn : ∃ k, x k≠1 := by
        by_cases h : ∃ k, x k≠1
        · exact h
        · exfalso
          apply hnot
          intro i
          by_cases hi : x i=1
          · exact hi
          · exact False.elim (h ⟨i,hi⟩)
      obtain ⟨k,hk⟩ := hn
      have hyk : y k=0 := (hzero k).resolve_right hk
      have hck : 0<c k := by rw [hc_eq k]; have := hmt k; omega
      exact charge_saturation_contradiction x y c hs heq k hyk hck
    · have ht2 : 2≤t := by omega
      by_cases hypos : ∃ i, 0<y i
      · obtain ⟨i,hi⟩ := hypos
        by_cases htwo : ∃ k, k≠i ∧ 0<y k
        · obtain ⟨k,hki,hk⟩ := htwo
          have hik : i≠k := Ne.symm hki
          have hhalf : ∀ r, 0<y r → t/2≤delta r := by
            intro r hr
            have hh := local_half_loss (x r) (y r) (c r) hr (hcap r)
            have hx := hmt r
            dsimp [delta]
            omega
          have hdi := hhalf i hi
          have hdk := hhalf k hk
          have hsum := two_charge delta i k hik
          have htodd : t%2=1 := by omega
          have ht3 : 3≤t := by omega
          have hdieq : delta i=t/2 := by omega
          have hdkeq : delta k=t/2 := by omega
          have hz : ∀ r, r≠i → r≠k → delta r=0 := by
            intro r hri hrk
            have h := three_charge delta i k r hik (Ne.symm hri) (Ne.symm hrk)
            omega
          have hyz : ∀ r, r≠i → r≠k → y r=0 := by
            intro r hri hrk
            have h := hz r hri hrk
            by_cases hr : y r=0
            · exact hr
            · have hh := hhalf r (by omega)
              omega
          have hii := local_tight_loss (x i) (y i) (c i) t ht3 htodd (hmt i) hi (hcap i) hdieq
          have hkk := local_tight_loss (x k) (y k) (c k) t ht3 htodd (hmt k) hk (hcap k) hdkeq
          have heq : ∀ r, (y r+1)*c r=x r+y r := by
            intro r
            by_cases hr : r=i
            · subst r
              dsimp [delta] at hdieq
              have hci := hcx i
              rw [hii.1,hii.2]
              omega
            · by_cases hrk : r=k
              · subst r
                dsimp [delta] at hdkeq
                have hck := hcx k
                rw [hkk.1,hkk.2]
                omega
              · have hzr := hz r hr hrk
                have hyr := hyz r hr hrk
                have hcr := hcx r
                dsimp [delta] at hzr
                rw [hyr]
                simp
                omega
          by_cases hd3 : 3≤d
          · obtain ⟨r,hri,hrk⟩ := exists_third hd3 i k
            have hzr := hz r hri hrk
            have hyr := hyz r hri hrk
            have hcr := hcx r
            have hxr := hmt r
            dsimp [delta] at hzr
            exact charge_saturation_contradiction x y c hs heq r hyr (by omega)
          · have hd2 : d=2 := by omega
            subst d
            have hall : ∀ r : Fin 2, r=i ∨ r=k := by
              intro r
              rcases fin_two i with hi0 | hi1 <;>
                rcases fin_two k with hk0 | hk1 <;>
                rcases fin_two r with hr0 | hr1 <;>
                simp_all
            have hones : ∀ r, y r=1 := by
              intro r
              rcases hall r with rfl | rfl
              · exact hii.2
              · exact hkk.2
            have hxt : ∀ r, x r=t := by
              intro r
              rcases hall r with rfl | rfl
              · exact hii.1
              · exact hkk.1
            have h3 := total_weight_lower l (fun a ha => (hdalt.resolve_left hd3) a ha hones)
            rw [show weight l=(fun i => x i+y i) from funext hw,total_add,total_two x,total_two y,hxt 0,hxt 1,hones 0,hones 1] at h3
            have htotal : total x=2*t := by rw [total_two,hxt 0,hxt 1]; omega
            omega
        · have hz : ∀ k, k≠i → y k=0 := by
            intro k hki
            by_cases hk : y k=0
            · exact hk
            · exact False.elim (htwo ⟨k,hki,by omega⟩)
          have hlarge := hsolo i hi hz
          have h := large_coordinate_bound l x y i hw htight hcoord hlarge
          have hxi := hmt i
          omega
      · have hy : y=(fun _ => 0) := by
          funext i
          by_cases hi : y i=0
          · exact hi
          · exact False.elim (hypos ⟨i,by omega⟩)
        have hW := total_weight_lower l hatom
        rw [show weight l=(fun i => x i+y i) from funext hw,total_add,hy,total_zero] at hW
        have hT := total_mono (fun _ => t) x hmt
        rw [total_const] at hT
        have hd2 := Nat.mul_le_mul_right t (show 2≤d by omega)
        omega

theorem strong_upper_nonexception {d m : Nat} (l : List (Vec d)) (x y : Vec d) (j : Fin d)
    (hd : 3≤d) (hw : ∀ i, weight l i=x i+y i)
    (htight : ∀ a∈l, Tight a y) (hatom : ∀ a∈l, 2≤total a)
    (hcoord : ∀ a∈l, ∀ i, a i≤m)
    (hsolo : ∀ i, 0<y i → (∀ k, k≠i → y k=0) → m≤y i)
    (hmin : ∀ i, x j≤x i) (hnot : ¬ ∀ i, x i=1) :
    l.length+x j≤total x :=
  strong_upper_nonexception_general l x y j (by omega) (Or.inl hd) hw htight hatom hcoord hsolo hmin hnot

#print axioms strong_assignment
#print axioms strong_upper_nonexception_general
#print axioms strong_upper_nonexception

-- A weighted cyclic congruence: all coefficients coprime to the modulus.
def lin {d : Nat} (c x : Vec d) : Nat := total (fun i => c i*x i)

def CMember {d : Nat} (m : Nat) (c x : Vec d) : Prop := m ∣ lin c x

def CAtom {d : Nat} (m : Nat) (c a : Vec d) : Prop :=
    CMember m c a ∧ 0<total a ∧ ¬ ∃ u v : Vec d,
      CMember m c u ∧ CMember m c v ∧ 0<total u ∧ 0<total v ∧
      (∀ i, a i=u i+v i)

def CBullet {d : Nat} (m : Nat) (c x : Vec d) (l : List (Vec d)) : Prop :=
    ∃ y : Vec d, CMember m c y ∧ (∀ i, weight l i=x i+y i) ∧
      ∀ a∈l, CAtom m c a ∧ ¬ ∃ z : Vec d, CMember m c z ∧ ∀ i, y i=a i+z i

def CMaximum {d : Nat} (m : Nat) (c x : Vec d) (N : Nat) : Prop :=
    (∃ l : List (Vec d), CBullet m c x l ∧ l.length=N) ∧
    (∀ l : List (Vec d), CBullet m c x l → l.length≤N)

theorem lin_add {d : Nat} (c x y : Vec d) :
    lin c (fun i => x i+y i)=lin c x+lin c y := by
  simp only [lin,Nat.mul_add,total_add]

theorem lin_zero {d : Nat} (c : Vec d) : lin c (fun _ => 0)=0 := by
  simp [lin,total_zero]

theorem lin_axis {d : Nat} (c : Vec d) (i : Fin d) (n : Nat) :
    lin c (fun k => n*point i k)=c i*n := by
  unfold lin
  have he : (fun k => c k*(n*point i k)) = fun k => (c i*n)*point i k := by
    funext k
    by_cases h : k=i
    · subst k; simp [point]
    · simp [point,h]
  rw [he,total_scaled_point]

theorem CMember_add {d m : Nat} (c x y : Vec d) (hx : CMember m c x) (hy : CMember m c y) :
    CMember m c (fun i => x i+y i) := by
  unfold CMember at *
  rw [lin_add]
  exact Nat.dvd_add hx hy

theorem CMember_diff {d m : Nat} (c x y : Vec d) (hx : CMember m c x) (hy : CMember m c y)
    (hle : ∀ i, y i≤x i) : CMember m c (fun i => x i-y i) := by
  have he : (fun i => (x i-y i)+y i)=x := by funext i; exact Nat.sub_add_cancel (hle i)
  have he' := congrArg (lin c) he
  rw [lin_add] at he'
  unfold CMember at *
  have hd := Nat.dvd_sub hx hy
  have hh : lin c (fun i => x i-y i)=lin c x-lin c y := by omega
  rwa [hh]

theorem CMember_weight {d m : Nat} (c : Vec d) (l : List (Vec d))
    (h : ∀ a∈l, CMember m c a) : CMember m c (weight l) := by
  induction l with
  | nil =>
    change m∣lin c (fun _ => 0)
    rw [lin_zero]
    exact Nat.dvd_zero m
  | cons a r ih =>
    have he : weight (a::r)=fun i => a i+weight r i := by funext i; simp [weight]
    rw [he]
    exact CMember_add c a (weight r) (h a (by simp)) (ih (fun a ha => h a (by simp [ha])))

theorem CMember_axis {d m : Nat} (c : Vec d) (i : Fin d) :
    CMember m c (fun k => m*point i k) := by
  unfold CMember
  rw [lin_axis]
  exact Nat.dvd_mul_left m (c i)

theorem axis_divisible {d m : Nat} (c : Vec d) (i : Fin d) (n : Nat)
    (hc : Nat.Coprime m (c i)) (hx : CMember m c (fun k => n*point i k)) : m∣n := by
  unfold CMember at hx
  rw [lin_axis] at hx
  exact hc.dvd_of_dvd_mul_left hx

theorem total_zero_imp {d : Nat} (x : Vec d) (h : total x=0) : ∀ i, x i=0 := by
  intro i
  have hi := coord_le_total x i
  omega

theorem positive_coordinate {d : Nat} (x : Vec d) (h : 0<total x) : ∃ i, 0<x i := by
  by_cases hpos : ∃ i, 0<x i
  · exact hpos
  · exfalso
    have he : x=(fun _ => 0) := by
      funext i
      by_cases hi : x i=0
      · exact hi
      · exact False.elim (hpos ⟨i,by omega⟩)
    rw [he,total_zero] at h
    omega

theorem axis_support {d : Nat} (x : Vec d) (i : Fin d) (h : ∀ j, j≠i → x j=0) :
    x=(fun k => x i*point i k) := by
  funext k
  by_cases hk : k=i
  · subst k; simp [point]
  · simp [point,hk,h k hk]

theorem CAtom_min_two {d m : Nat} (c a : Vec d) (hm : 2≤m)
    (hc : ∀ i, Nat.Coprime m (c i)) (ha : CAtom m c a) : 2≤total a := by
  obtain ⟨hmem,hpos,_⟩ := ha
  by_cases ht : 2≤total a
  · exact ht
  · exfalso
    have h1 : total a=1 := by omega
    obtain ⟨i,hi⟩ := positive_coordinate a hpos
    have hai := coord_le_total a i
    have hother : ∀ j, j≠i → a j=0 := by
      intro j hj
      have hh := two_charge a i j (Ne.symm hj)
      omega
    have he := axis_support a i hother
    rw [he] at hmem
    have hdiv := axis_divisible c i (a i) (hc i) hmem
    have hle := Nat.le_of_dvd hi hdiv
    omega

theorem CAtom_coord_bound {d m : Nat} (c a : Vec d) (hm : 0<m)
    (ha : CAtom m c a) : ∀ i, a i≤m := by
  intro i
  by_cases hi : a i≤m
  · exact hi
  · exfalso
    let u : Vec d := fun k => m*point i k
    let v : Vec d := fun k => a k-u k
    have hu : ∀ k, u k≤a k := by
      intro k
      by_cases hk : k=i
      · subst k; simp [u,point]; omega
      · simp [u,point,hk]
    have hum : CMember m c u := CMember_axis c i
    have hvm : CMember m c v := CMember_diff c a u ha.1 hum hu
    have hut : total u=m := total_scaled_point i m
    have hvi : 0<v i := by simp [v,u,point]; omega
    have hvt : 0<total v := by have h := coord_le_total v i; omega
    apply ha.2.2
    refine ⟨u,v,hum,hvm,by omega,hvt,?_⟩
    intro k
    have hk := hu k
    dsimp [v]
    omega

theorem CAtom_axis {d m : Nat} (c : Vec d) (hm : 0<m) (i : Fin d)
    (hc : Nat.Coprime m (c i)) : CAtom m c (fun k => m*point i k) := by
  refine ⟨CMember_axis c i,by rw [total_scaled_point]; exact hm,?_⟩
  rintro ⟨u,v,hu,hv,hup,hvp,he⟩
  have hus : ∀ k, k≠i → u k=0 := by
    intro k hk
    have h := he k
    simp [point,hk] at h
    omega
  have hvs : ∀ k, k≠i → v k=0 := by
    intro k hk
    have h := he k
    simp [point,hk] at h
    omega
  have hue := axis_support u i hus
  have hve := axis_support v i hvs
  rw [hue] at hu hup
  rw [hve] at hv hvp
  rw [total_scaled_point] at hup hvp
  have hud := axis_divisible c i (u i) hc hu
  have hvd := axis_divisible c i (v i) hc hv
  have h1 := Nat.le_of_dvd hup hud
  have h2 := Nat.le_of_dvd hvp hvd
  have h := he i
  simp [point] at h
  omega

theorem CMember_tight {d m : Nat} (c y a : Vec d) (hy : CMember m c y) (ha : CMember m c a) :
    Tight a y ↔ ¬ ∃ z : Vec d, CMember m c z ∧ ∀ i, y i=a i+z i := by
  constructor
  · rintro ⟨i,hi⟩ ⟨z,_,he⟩
    have h := he i
    omega
  · intro hn
    by_cases ht : Tight a y
    · exact ht
    · exfalso
      have hle : ∀ i, a i≤y i := by
        intro i
        by_cases h : a i≤y i
        · exact h
        · exact False.elim (ht ⟨i,by omega⟩)
      apply hn
      refine ⟨fun i => y i-a i,CMember_diff c y a hy ha hle,?_⟩
      intro i
      have h := hle i
      simp only
      omega

theorem congruence_upper_nonexception {d m : Nat} (c x : Vec d) (j : Fin d)
    (hd : 3≤d) (hm : 2≤m) (hc : ∀ i, Nat.Coprime m (c i))
    (hmin : ∀ i, x j≤x i) (hnot : ¬ ∀ i, x i=1)
    (l : List (Vec d)) (hl : CBullet m c x l) : l.length+x j≤total x := by
  obtain ⟨y,hy,hw,ha⟩ := hl
  apply strong_upper_nonexception l x y j hd hw
  · intro a ha'
    exact (CMember_tight c y a hy (ha a ha').1.1).2 (ha a ha').2
  · intro a ha'
    exact CAtom_min_two c a hm hc (ha a ha').1
  · intro a ha' i
    exact CAtom_coord_bound c a (by omega) (ha a ha').1 i
  · intro i hi hs
    have he := axis_support y i hs
    rw [he] at hy
    exact Nat.le_of_dvd hi (axis_divisible c i (y i) (hc i) hy)
  · exact hmin
  · exact hnot

#print axioms CAtom_min_two
#print axioms CAtom_coord_bound
#print axioms CAtom_axis
#print axioms congruence_upper_nonexception

theorem residue_injective_ordered (m b u v : Nat) (hc : Nat.Coprime m b)
    (hu : u<m) (hv : v≤u) (he : (b*u)%m=(b*v)%m) : u=v := by
  have h1 := Nat.dvd_sub_mod (n:=m) (b*u)
  have h2 := Nat.dvd_sub_mod (n:=m) (b*v)
  have hd := Nat.dvd_sub h1 h2
  have hbu := Nat.mod_le (b*u) m
  have hbv := Nat.mod_le (b*v) m
  have hle := Nat.mul_le_mul_left b hv
  have heq : (b*u-(b*u)%m)-(b*v-(b*v)%m)=b*u-b*v := by omega
  rw [heq,← Nat.mul_sub] at hd
  have hd' := hc.dvd_of_dvd_mul_left hd
  by_cases huv : u=v
  · exact huv
  · have hlt : 0<u-v := by omega
    have h := Nat.le_of_dvd hlt hd'
    omega

theorem residue_injective (m b u v : Nat) (hc : Nat.Coprime m b)
    (hu : u<m) (hv : v<m) (he : (b*u)%m=(b*v)%m) : u=v := by
  by_cases huv : v≤u
  · exact residue_injective_ordered m b u v hc hu huv he
  · exact (residue_injective_ordered m b v u hc hv (by omega) he.symm).symm

theorem residue_surjective (m b r : Nat) (hm : 0<m) (hc : Nat.Coprime m b) (hr : r<m) :
    ∃ k, k<m ∧ (b*k)%m=r := by
  let L := (List.range m).map (fun k => (b*k)%m)
  have hnd : L.Nodup := by
    change List.Pairwise (fun a b => a≠b) L
    dsimp [L]
    rw [List.pairwise_map]
    -- Induct on a range prefix to retain the bounds in pairwise proof.
    have hp : ∀ n, n≤m → List.Pairwise (fun a b' => (b*a)%m≠(b*b')%m) (List.range n) := by
      intro n
      induction n with
      | zero => simp
      | succ n ih =>
        intro hn
        rw [List.range_succ,List.pairwise_append]
        refine ⟨ih (by omega),by simp,?_⟩
        intro a ha b' hb'
        have ha' := List.mem_range.1 ha
        simp at hb'
        subst b'
        intro he
        have h := residue_injective m b a n hc (by omega) (by omega) he
        omega
    exact hp m (Nat.le_refl _)
  by_cases h : ∃ k, k<m ∧ (b*k)%m=r
  · exact h
  · exfalso
    have hsub : L ⊆ (List.range m).erase r := by
      intro q hq
      obtain ⟨k,hk,hke⟩ := List.mem_map.1 hq
      have hk' := List.mem_range.1 hk
      have hqr : q≠r := by
        intro he
        apply h
        exact ⟨k,hk',hke.trans he⟩
      apply (List.mem_erase_of_ne hqr).2
      apply List.mem_range.2
      rw [← hke]
      exact Nat.mod_lt _ hm
    have hlen := hnd.length_le_of_subset hsub
    dsimp [L] at hlen
    rw [List.length_map,List.length_range,List.length_erase_of_mem (List.mem_range.2 hr),List.length_range] at hlen
    omega

theorem pair_residue (m a b : Nat) (hm : 2≤m) (ha : Nat.Coprime m a) (hb : Nat.Coprime m b) :
    ∃ k, 1≤k ∧ k<m ∧ m∣a+b*k := by
  have hrempos : 0<a%m := by
    by_cases h : a%m=0
    · have hdiv := Nat.dvd_of_mod_eq_zero h
      have hcop := ha.eq_one_of_dvd hdiv
      omega
    · omega
  have hremlt := Nat.mod_lt a (show 0<m by omega)
  let r := m-a%m
  have hr : r<m := by dsimp [r]; omega
  have hrpos : 0<r := by dsimp [r]; omega
  obtain ⟨k,hk,hke⟩ := residue_surjective m b r (by omega) hb hr
  have hkpos : 1≤k := by
    by_cases hz : k=0
    · simp [hz] at hke; omega
    · omega
  refine ⟨k,hkpos,hk,Nat.dvd_of_mod_eq_zero ?_⟩
  rw [Nat.add_mod,hke]
  have he : a%m+r=m := by dsimp [r]; omega
  rw [he,Nat.mod_self]

#print axioms pair_residue

def pairAtom {d : Nat} (j i : Fin d) (k : Nat) : Vec d :=
    fun q => point i q+k*point j q

theorem pair_component_impossible {d m : Nat} (c u : Vec d) (i j : Fin d) (k : Nat)
    (hij : i≠j) (hk : k<m) (hc : Nat.Coprime m (c j))
    (hu : CMember m c u) (hp : 0<total u)
    (hle : ∀ q, u q≤pairAtom j i k q) (hzero : u i=0) : False := by
  have hsup : ∀ q, q≠j → u q=0 := by
    intro q hq
    by_cases hqi : q=i
    · rwa [hqi]
    · have h := hle q
      simp [pairAtom,point,hq,hqi] at h
      exact h
  have he := axis_support u j hsup
  rw [he] at hu hp
  rw [total_scaled_point] at hp
  have hdiv := axis_divisible c j (u j) hc hu
  have h := Nat.le_of_dvd hp hdiv
  have h1 := hle j
  simp [pairAtom,point,Ne.symm hij] at h1
  omega

theorem CAtom_pair {d m : Nat} (c : Vec d) (i j : Fin d) (k : Nat)
    (hij : i≠j) (hk : k<m) (hc : Nat.Coprime m (c j))
    (hm : m∣c i+c j*k) : CAtom m c (pairAtom j i k) := by
  have hlin : lin c (pairAtom j i k)=c i+c j*k := by
    unfold pairAtom
    rw [lin_add,lin_axis]
    have he : (point i : Vec d)=(fun q => 1*point i q) := by funext q; simp
    rw [he,lin_axis,Nat.mul_one]
  refine ⟨by unfold CMember; rwa [hlin],?_,?_⟩
  · unfold pairAtom
    rw [total_add,total_point,total_scaled_point]
    omega
  · rintro ⟨u,v,hu,hv,hup,hvp,he⟩
    have hui : u i+v i=1 := by
      have h := he i
      simp [pairAtom,point,hij] at h
      omega
    by_cases hz : u i=0
    · exact pair_component_impossible c u i j k hij hk hc hu hup
        (fun q => by rw [he q]; omega) hz
    · exact pair_component_impossible c v i j k hij hk hc hv hvp
        (fun q => by rw [he q]; omega) (by omega)

theorem weighted_sink_witness {d m : Nat} (c x : Vec d) (j : Fin d) (hd : 2≤d)
    (hm : 2≤m) (hc : ∀ i, Nat.Coprime m (c i)) (hx : CMember m c x)
    (hmin : ∀ i, x j≤x i) :
    ∃ l : List (Vec d), CBullet m c x l ∧ l.length+x j=total x := by
  classical
  have hex : ∀ i, ∃ k, 1≤k ∧ k<m ∧ m∣c i+c j*k := fun i => pair_residue m (c i) (c j) hm (hc i) (hc j)
  let k : Vec d := fun i => Classical.choose (hex i)
  have hk : ∀ i, 1≤k i ∧ k i<m ∧ m∣c i+c j*k i := fun i => Classical.choose_spec (hex i)
  let n : Vec d := fun i => if i=j then 0 else x i
  have hn : total n+x j=total x := by
    have he : (fun i => n i+x j*point j i)=x := by
      funext i
      by_cases h : i=j
      · subst i; simp [n,point]
      · simp [n,point,h]
    have he' := congrArg total he
    rw [total_add,total_scaled_point] at he'
    exact he'
  have hT := total_mono (fun _ => x j) x hmin
  rw [total_const] at hT
  have h2 := Nat.mul_le_mul_right (x j) hd
  have hcover : x j≤total n := by omega
  obtain ⟨l,hl,ha,hw⟩ := vector_list n (fun i => pairAtom j i (k i))
  have hweight : ∀ q, weight l q=n q+point j q*total (fun i => n i*k i) := by
    intro q
    rw [hw]
    have he : (fun i => n i*pairAtom j i (k i) q) =
        fun i => n i*point i q+point j q*(n i*k i) := by
      funext i
      simp only [pairAtom,Nat.mul_add]
      rw [← Nat.mul_assoc,Nat.mul_comm (n i*k i)]
    rw [he,total_add,total_pick,total_scale]
  have hsum : total n≤total (fun i => n i*k i) := by
    apply total_mono
    intro i
    have h := Nat.mul_le_mul_left (n i) (hk i).1
    simpa using h
  have hatom : ∀ a∈l, CAtom m c a := by
    intro a ha'
    obtain ⟨i,hi,he⟩ := ha a ha'
    have hine : i≠j := by intro h; subst i; simp [n] at hi
    rw [he]
    exact CAtom_pair c i j (k i) hine (hk i).2.1 (hc j) (hk i).2.2
  have hwge : ∀ q, x q≤weight l q := by
    intro q
    rw [hweight]
    by_cases h : q=j
    · subst q
      have hn0 : n j=0 := by simp [n]
      rw [hn0]
      simp [point]
      omega
    · simp [n,point,h]
  let y : Vec d := fun i => weight l i-x i
  have hy : CMember m c y := CMember_diff c (weight l) x
    (CMember_weight c l (fun a ha' => (hatom a ha').1)) hx hwge
  refine ⟨l,⟨y,hy,?_,?_⟩,by omega⟩
  · intro i
    have hh := hwge i
    dsimp [y]
    omega
  · intro a ha'
    have hat := hatom a ha'
    refine ⟨hat,(CMember_tight c y a hy hat.1).1 ?_⟩
    obtain ⟨i,hi,he⟩ := ha a ha'
    have hine : i≠j := by intro h; subst i; simp [n] at hi
    refine ⟨i,?_⟩
    rw [he]
    have hwi := hweight i
    simp [n,point,hine] at hwi
    simp [y,pairAtom,point,hine,hwi]

theorem weighted_allones_witness {d m : Nat} (c x : Vec d) (hm : 2≤m)
    (hc : ∀ i, Nat.Coprime m (c i)) (hx : CMember m c x) (hones : ∀ i, x i=1) :
    ∃ l : List (Vec d), CBullet m c x l ∧ l.length=d := by
  let n : Vec d := fun _ => 1
  let A : Fin d → Vec d := fun i k => m*point i k
  obtain ⟨l,hl,ha,hw⟩ := vector_list n A
  have hlen : l.length=d := by rw [hl]; simp [n,total_const]
  have hat : ∀ a∈l, CAtom m c a := by
    intro a ha'
    obtain ⟨i,_,he⟩ := ha a ha'
    rw [he]
    exact CAtom_axis c (by omega) i (hc i)
  have hweight : ∀ k, weight l k=m := by
    intro k
    rw [hw]
    have he : (fun i => n i*A i k)=fun i => m*point k i := by
      funext i
      by_cases h : i=k
      · subst i; simp [n,A,point]
      · simp [n,A,point,h,Ne.symm h]
    rw [he,total_scaled_point]
  let y : Vec d := fun i => weight l i-x i
  have hwge : ∀ i, x i≤weight l i := by intro i; rw [hweight,hones]; omega
  have hy : CMember m c y := CMember_diff c (weight l) x
    (CMember_weight c l (fun a ha' => (hat a ha').1)) hx hwge
  refine ⟨l,⟨y,hy,?_,?_⟩,hlen⟩
  · intro i; have := hwge i; dsimp [y]; omega
  · intro a ha'
    have hA := hat a ha'
    refine ⟨hA,(CMember_tight c y a hy hA.1).1 ?_⟩
    obtain ⟨i,_,he⟩ := ha a ha'
    refine ⟨i,?_⟩
    rw [he]
    simp [y,hweight,hones,A,point]
    omega

theorem exact_weighted_nonexception {d m : Nat} (c x : Vec d) (j : Fin d)
    (hd : 3≤d) (hm : 2≤m) (hc : ∀ i, Nat.Coprime m (c i)) (hx : CMember m c x)
    (hmin : ∀ i, x j≤x i) (hnot : ¬ ∀ i, x i=1) : CMaximum m c x (total x-x j) := by
  constructor
  · obtain ⟨l,hl,he⟩ := weighted_sink_witness c x j (by omega) hm hc hx hmin
    exact ⟨l,hl,by omega⟩
  · intro l hl
    have h := congruence_upper_nonexception c x j hd hm hc hmin hnot l hl
    omega

theorem exact_weighted_allones {d m : Nat} (c x : Vec d) (hm : 2≤m)
    (hc : ∀ i, Nat.Coprime m (c i)) (hx : CMember m c x) (hones : ∀ i, x i=1) : CMaximum m c x d := by
  constructor
  · exact weighted_allones_witness c x hm hc hx hones
  · intro l hl
    obtain ⟨y,hy,hw,ha⟩ := hl
    have h := count_le_target l x y hw (fun a ha' => (CMember_tight c y a hy (ha a ha').1.1).2 (ha a ha').2)
    have ht : total x=d := by rw [show x=(fun _ => 1) from funext hones,total_const,Nat.mul_one]
    omega

#print axioms CAtom_pair
#print axioms weighted_sink_witness
#print axioms weighted_allones_witness
#print axioms exact_weighted_nonexception
#print axioms exact_weighted_allones

theorem no_small_tight_atom {d m : Nat} (c a y : Vec d) (hm : 3≤m)
    (hc : ∀ i, Nat.Coprime m (c i)) (ha : CAtom m c a) (htight : Tight a y)
    (hones : ∀ i, y i=1) : 3≤total a := by
  by_cases h : 3≤total a
  · exact h
  · exfalso
    obtain ⟨i,hi⟩ := htight
    have h1 := hones i
    have h2 := coord_le_total a i
    have hai : a i=2 := by omega
    have hs : ∀ k, k≠i → a k=0 := by
      intro k hk
      have hh := two_charge a i k (Ne.symm hk)
      omega
    have hmem := ha.1
    rw [axis_support a i hs] at hmem
    have hdiv := axis_divisible c i (a i) (hc i) hmem
    have hle := Nat.le_of_dvd (show 0<a i by omega) hdiv
    omega

theorem congruence_upper_general {d m : Nat} (c x : Vec d) (j : Fin d)
    (hd : 2≤d) (hm : 2≤m) (hdalt : 3≤d ∨ 3≤m) (hc : ∀ i, Nat.Coprime m (c i))
    (hmin : ∀ i, x j≤x i) (hnot : ¬ ∀ i, x i=1)
    (l : List (Vec d)) (hl : CBullet m c x l) : l.length+x j≤total x := by
  obtain ⟨y,hy,hw,ha⟩ := hl
  have htight : ∀ a∈l, Tight a y := fun a ha' =>
    (CMember_tight c y a hy (ha a ha').1.1).2 (ha a ha').2
  refine strong_upper_nonexception_general (m:=m) l x y j hd ?_ hw htight ?_ ?_ ?_ hmin hnot
  · rcases hdalt with h | h
    · exact Or.inl h
    · right
      intro a ha' hones
      exact no_small_tight_atom c a y h hc (ha a ha').1 (htight a ha') hones
  · intro a ha'
    exact CAtom_min_two c a hm hc (ha a ha').1
  · intro a ha' i
    exact CAtom_coord_bound c a (by omega) (ha a ha').1 i
  · intro i hi hs
    rw [axis_support y i hs] at hy
    exact Nat.le_of_dvd hi (axis_divisible c i (y i) (hc i) hy)

theorem exact_weighted_general {d m : Nat} (c x : Vec d) (j : Fin d)
    (hd : 2≤d) (hm : 2≤m) (hdalt : 3≤d ∨ 3≤m)
    (hc : ∀ i, Nat.Coprime m (c i)) (hx : CMember m c x)
    (hmin : ∀ i, x j≤x i) :
    CMaximum m c x (total x-x j + (if ∀ i, x i=1 then 1 else 0)) := by
  classical
  by_cases hones : ∀ i, x i=1
  · rw [if_pos hones]
    have ht : total x=d := by rw [show x=(fun _ => 1) from funext hones,total_const,Nat.mul_one]
    rw [ht,hones j,show d-1+1=d by omega]
    exact exact_weighted_allones c x hm hc hx hones
  · rw [if_neg hones,Nat.add_zero]
    constructor
    · obtain ⟨l,hl,he⟩ := weighted_sink_witness c x j hd hm hc hx hmin
      exact ⟨l,hl,by omega⟩
    · intro l hl
      have h := congruence_upper_general c x j hd hm hdalt hc hmin hones l hl
      omega

theorem odd_coefficients_mod2 {d : Nat} (c x : Vec d) (hc : ∀ i, Nat.Coprime 2 (c i)) :
    lin c x%2=total x%2 := by
  induction d with
  | zero => simp [lin,total,List.ofFn_zero]
  | succ d ih =>
    have hc0 : c 0%2=1 := by
      by_cases h : c 0%2=0
      · have hdiv := Nat.dvd_of_mod_eq_zero h
        have he := (hc 0).eq_one_of_dvd hdiv
        omega
      · omega
    have he := ih (fun i => c i.succ) (fun i => x i.succ) (fun i => hc i.succ)
    unfold lin at he ⊢
    rw [total_cons,total_cons x]
    rw [Nat.add_mod (c 0*x 0),Nat.mul_mod,hc0,Nat.one_mul,Nat.mod_mod,he,← Nat.add_mod]

theorem CMember_two_iff {d : Nat} (c x : Vec d) (hc : ∀ i, Nat.Coprime 2 (c i)) :
    CMember 2 c x ↔ Member 2 x := by
  unfold CMember Member
  rw [Nat.dvd_iff_mod_eq_zero,Nat.dvd_iff_mod_eq_zero,odd_coefficients_mod2 c x hc]

theorem CAtom_two_iff {d : Nat} (c a : Vec d) (hc : ∀ i, Nat.Coprime 2 (c i)) :
    CAtom 2 c a ↔ Atom 2 a := by
  simp only [CAtom,Atom,CMember_two_iff c _ hc]

theorem CBullet_two_iff {d : Nat} (c x : Vec d) (l : List (Vec d))
    (hc : ∀ i, Nat.Coprime 2 (c i)) : CBullet 2 c x l ↔ LiteralBullet 2 x l := by
  simp only [CBullet,LiteralBullet,CMember_two_iff c _ hc,CAtom_two_iff c _ hc]

theorem exact_weighted_two_dim_even (c x : Vec 2) (j : Fin 2)
    (hc : ∀ i, Nat.Coprime 2 (c i)) (hx : CMember 2 c x) (hmin : ∀ i, x j≤x i) :
    CMaximum 2 c x (total x-x j+(if x 0=x 1 ∧ x 0%2=1 then 1 else 0)) := by
  have h := exact_uniform_two_dim_even x j ((CMember_two_iff c x hc).1 hx) hmin
  simpa only [CMaximum,CBullet_two_iff c x _ hc,Maximum] using h

#print axioms exact_weighted_general
#print axioms exact_weighted_two_dim_even

end OmegaCongruence35
