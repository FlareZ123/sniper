import Std

namespace GBReview7

/-- An odd multiplier is coprime to every power of two. -/
theorem odd_coprime_pow2 (v a : Nat) (hv : v % 2 = 1) : Nat.Coprime (2^a) v := by
  have h : Nat.Coprime 2 v := by
    change Nat.gcd 2 v = 1
    rw [Nat.gcd_rec, hv]
    decide
  exact h.pow_left a

/-- The residue permutation underlying the independent counting proof. -/
theorem residue_injective (A t x y : Nat) (hA : 0 < A) (ht : A.Coprime t)
    (hx : x < A) (hy : y < A) (he : x*t%A = y*t%A) : x=y := by
  have ordered (x y : Nat) (hx : x<A) (hy : y<A) (he : x*t%A=y*t%A) (hxy : y≤x) : x=y := by
    have hm := Nat.mod_add_div (x*t) A
    have hn := Nat.mod_add_div (y*t) A
    have hq : y*t/A ≤ x*t/A := Nat.div_le_div_right (Nat.mul_le_mul_right t hxy)
    have heq : (x-y)*t = A*((x*t/A)-(y*t/A)) := by
      rw [Nat.sub_mul, Nat.mul_sub]
      omega
    have hd : A ∣ (x-y)*t := ⟨_,heq⟩
    have hd' := ht.dvd_of_dvd_mul_right hd
    have h0 := Nat.mod_eq_zero_of_dvd hd'
    rw [Nat.mod_eq_of_lt (by omega : x-y<A)] at h0
    omega
  by_cases h : y≤x
  · exact ordered x y hx hy he h
  · exact (ordered y x hy hx he.symm (by omega)).symm

/-- Two powers of two give an odd multiplier (T-1). -/
theorem dyadic_residue_injective (a b x y : Nat) (hb : 0 < b)
    (hx : x < 2^a) (hy : y < 2^a)
    (he : x*(2^b-1) % (2^a) = y*(2^b-1) % (2^a)) : x=y := by
  have hh : (2^b-1)%2=1 := by
    cases b with
    | zero => omega
    | succ b => rw [Nat.pow_succ]; have h := Nat.pow_pos (a:=2) (n:=b) (by decide); omega
  exact residue_injective (2^a) (2^b-1) x y (Nat.pow_pos (by decide)) (odd_coprime_pow2 _ _ hh) hx hy he

/-- Floor-division identity for the exact difference of binary prefixes. -/
theorem floor_identity (N A T : Int) (hA : 0<A) (hT : 0<T) :
    A*T*(N/A-N/(A*T)) = N*(T-1)+N%(A*T)-T*(N%A) := by
  have e1 := (Int.ediv_emod_unique (a:=N) (b:=A) hA).mp ⟨rfl,rfl⟩
  have hp := Int.mul_pos hA hT
  have e2 := (Int.ediv_emod_unique (a:=N) (b:=A*T) hp).mp ⟨rfl,rfl⟩
  have e3 := congrArg (fun z : Int => z*T) e1.1
  grind

/-- A forbidden prefix residue forces the exact scaled near-integer inequalities. -/
theorem bad_prefix_near (p Q A T m delta : Int) (hp : 0<p) (hA : 2≤A) (hT : 2≤T)
    (hd : -1≤delta ∧ delta≤1)
    (he : (p*Q+1)/A-(p*Q+1)/(A*T)=m*p+delta) :
    -3*(A*T) < p*(Q*(T-1)-m*(A*T)) ∧ p*(Q*(T-1)-m*(A*T)) < 3*(A*T) := by
  have hB : 0<A*T := Int.mul_pos (by omega) (by omega)
  have h1 := floor_identity (p*Q+1) A T (by omega) (by omega)
  rw [he] at h1
  have h2 := Int.emod_nonneg (p*Q+1) (b:=A) (by omega)
  have h3 := Int.emod_lt_of_pos (p*Q+1) (b:=A) (by omega)
  have h4 := Int.emod_nonneg (p*Q+1) (b:=A*T) (by omega)
  have h5 := Int.emod_lt_of_pos (p*Q+1) (b:=A*T) hB
  have h6 := Int.mul_nonneg (a:=T) (b:=(p*Q+1)%A) (by omega) h2
  have h7 := Int.mul_lt_mul_of_pos_left h3 (by omega : 0<T)
  have h8 := Int.mul_le_mul_of_nonneg_left hd.1 (by omega : 0≤A*T)
  have h9 := Int.mul_le_mul_of_nonneg_left hd.2 (by omega : 0≤A*T)
  have h10 := Int.mul_le_mul_of_nonneg_right (a:=1) (b:=A) (c:=T) (by omega) (by omega)
  grind

/-- For B>Q and small A, the nearby integer has to be the quotient Q/A. -/
theorem small_A_near (p Q A T m : Int) (hp : 0<p) (hA : 0<A) (hT : 2≤T)
    (hq : 0<Q ∧ Q<A*T) (hv : 0<Q%A) (ha : 6*A<p)
    (hn : -3*(A*T) < p*(Q*(T-1)-m*(A*T)) ∧ p*(Q*(T-1)-m*(A*T)) < 3*(A*T)) :
    m=Q/A := by
  have hB := Int.mul_pos hA (by omega : 0<T)
  have he := (Int.ediv_emod_unique (a:=Q) (b:=A) hA).mp ⟨rfl,rfl⟩
  have h1 : Q*(T-1)-m*(A*T) = (Q/A-m)*(A*T)+(Q%A)*T-Q := by grind
  rw [h1] at hn
  have hr := Int.emod_lt_of_pos Q hA
  have hlow : -(A*T)+T < (Q%A)*T-Q := by
    have hl := Int.mul_le_mul_of_nonneg_right (a:=1) (b:=Q%A) (c:=T) (by omega) (by omega)
    omega
  have hhi : (Q%A)*T-Q < A*T-T := by
    have hh := Int.mul_le_mul_of_nonneg_right (a:=Q%A) (b:=A-1) (c:=T) (by omega) (by omega)
    grind
  by_cases heq : m=Q/A
  · exact heq
  rcases (show m<Q/A ∨ Q/A<m by omega) with hm | hm
  · have hh := Int.mul_le_mul_of_nonneg_right (a:=1) (b:=Q/A-m) (c:=A*T) (by omega) (by omega)
    have ht := Int.mul_lt_mul_of_pos_left (show T<(Q/A-m)*(A*T)+(Q%A)*T-Q by omega) hp
    have hh' := Int.mul_lt_mul_of_pos_right (show 3*A<p by omega) (show 0<T by omega)
    grind
  · have hh := Int.mul_le_mul_of_nonneg_right (a:=Q/A-m) (b:=-1) (c:=A*T) (by omega) (by omega)
    have ht := Int.mul_lt_mul_of_pos_left (show (Q/A-m)*(A*T)+(Q%A)*T-Q < -T by omega) hp
    have hh' := Int.mul_lt_mul_of_pos_right (show 3*A<p by omega) (show 0<T by omega)
    grind

/-- A nonexceptional bad difference (at least 2) gives the finite A bound. -/
theorem bad_A_bound (p Q A T m delta : Int) (hp : 3≤p) (hq : 1≤Q)
    (hA : 2≤A) (hT : 2≤T) (hd : -1≤delta ∧ delta≤1)
    (he : (p*Q+1)/A-(p*Q+1)/(A*T)=m*p+delta)
    (hpos : 2≤m*p+delta) : 1≤m ∧ A≤2*Q := by
  have hm : 1≤m := by
    by_cases hm : m≤0
    · have h := Int.mul_nonneg (a:=-m) (b:=p) (by omega) (by omega)
      grind
    · omega
  have hB := Int.mul_pos (show 0<A by omega) (show 0<T by omega)
  have hpq := Int.mul_nonneg (a:=p) (b:=Q) (by omega) (by omega)
  have hq0 : 0≤(p*Q+1)/(A*T) := Int.ediv_nonneg (by omega) (by omega)
  have hq1 := (Int.ediv_emod_unique (a:=p*Q+1) (b:=A) (by omega)).mp ⟨rfl,rfl⟩
  have hmp := Int.mul_le_mul_of_nonneg_right hm (by omega : 0≤p)
  have hh : p-1≤(p*Q+1)/A := by omega
  have h1 := Int.mul_le_mul_of_nonneg_right hh (show 0≤A by omega)
  have h2 := Int.mul_le_mul_of_nonneg_right (a:=1) (b:=p-2) (c:=Q) (by omega) (by omega)
  have h3 : (p-1)*A≤(p-1)*(2*Q) := by grind
  constructor
  · exact hm
  · exact (Int.mul_le_mul_right (show 0<p-1 by omega)).mp (by grind : A*(p-1)≤(2*Q)*(p-1))

/-- Integer formulation: a distance to a multiple implies a near-endpoint remainder. -/
theorem near_mod (x B m D : Nat) (hB : 0<B)
    (h1 : x≤m*B+D) (h2 : m*B≤x+D) : x%B≤D ∨ B-x%B≤D := by
  have he := Nat.mod_add_div x B
  have hr := Nat.mod_lt x hB
  by_cases hm : m≤x/B
  · have hh := Nat.mul_le_mul_left B hm
    rw [Nat.mul_comm m B] at h1 h2
    left
    omega
  · have hh := Nat.mul_le_mul_left B (show x/B+1≤m by omega)
    rw [Nat.mul_add, Nat.mul_one] at hh
    rw [Nat.mul_comm m B] at h1 h2
    right
    omega

/-- For one dyadic period, the permitted residues lie in two short intervals. -/
def tails (B D : Nat) : List Nat := List.range (D+1) ++ List.range' (B-D) (D+1)

theorem near_mem_tails (x B D : Nat) (hB : 0<B) (h : x≤D ∨ B-x≤D) (hx : x<B) : x∈tails B D := by
  unfold tails
  rw [List.mem_append]
  rcases h with h | h
  · left; simp; omega
  · right; rw [List.mem_range']; exact ⟨x-(B-D),by omega,by omega⟩

theorem tails_len (B D : Nat) : (tails B D).length=2*(D+1) := by
  simp [tails]; omega

/-- A simple injective list cardinality bound, used for both period and short-interval cases. -/
theorem count_of_injection {α β : Type} (xs : List α) (ys : List β) (f : α→β)
    (hn : xs.Nodup) (hi : ∀ a∈xs, ∀ b∈xs, f a=f b→a=b)
    (hm : ∀ a∈xs, f a∈ys) : xs.length≤ys.length := by
  have hp : (xs.map f).Nodup := by
    unfold List.Nodup at *
    rw [List.pairwise_map]
    exact hn.imp_of_mem (by intro a b ha hb hne he; exact hne (hi a ha b hb he))
  have hsub : xs.map f ⊆ ys := by
    intro b hb
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hb
    exact hm a ha
  simpa using hp.length_le_of_subset hsub

def rect (xs ys : List Nat) : List (Nat×Nat) := xs.flatMap fun x => ys.map fun y => (x,y)

theorem rect_len (xs ys : List Nat) : (rect xs ys).length=xs.length*ys.length := by
  induction xs with
  | nil => simp [rect]
  | cons x xs ih =>
    change ((ys.map fun y => (x,y)) ++ rect xs ys).length = (xs.length+1)*ys.length
    rw [List.length_append,List.length_map,ih,Nat.add_mul,Nat.one_mul,Nat.add_comm]

theorem rect_mem (xs ys : List Nat) (x y : Nat) (hx : x∈xs) (hy : y∈ys) : (x,y)∈rect xs ys := by
  exact List.mem_flatMap.mpr ⟨x,hx,List.mem_map.mpr ⟨y,hy,rfl⟩⟩

/-- Exact periodic counting bound for all Q<=Y satisfying the near-multiple condition. -/
theorem period_count (B t Y D : Nat) (hB : 0<B) (ht : B.Coprime t)
    (xs : List Nat) (hn : xs.Nodup)
    (h : ∀ Q∈xs, Q≤Y ∧ ∃ m : Nat, Q*t≤m*B+D ∧ m*B≤Q*t+D) :
    xs.length≤(Y/B+1)*(2*(D+1)) := by
  let f := fun Q : Nat => (Q/B,(Q*t)%B)
  have hcnt := count_of_injection xs (rect (List.range (Y/B+1)) (tails B D)) f hn ?_ ?_
  · simpa [rect_len,tails_len] using hcnt
  · intro x hx y hy he
    have hq := congrArg Prod.fst he
    have hr := congrArg Prod.snd he
    change x/B=y/B at hq
    change x*t%B=y*t%B at hr
    have hx1 := Nat.mod_lt x hB
    have hy1 := Nat.mod_lt y hB
    have hr' : (x%B)*t%B=(y%B)*t%B := by
      rw [Nat.mul_mod (x%B) t B,Nat.mod_mod,Nat.mul_mod (y%B) t B,Nat.mod_mod]
      rwa [Nat.mul_mod x t B,Nat.mul_mod y t B] at hr
    have hre := residue_injective B t (x%B) (y%B) hB ht hx1 hy1 hr'
    have he1 := Nat.mod_add_div x B
    have he2 := Nat.mod_add_div y B
    rw [hq,hre] at he1
    omega
  · intro Q hQ
    obtain ⟨hQY,m,h1,h2⟩ := h Q hQ
    apply rect_mem
    · have hdiv := Nat.div_le_div_right (c:=B) hQY
      simp; omega
    · exact near_mem_tails _ _ _ hB (near_mod _ _ _ _ hB h1 h2) (Nat.mod_lt _ hB)

/-- For fixed residue v, the quotient u lies in a bounded integer interval around floor(vt/A). -/
theorem quotient_radius (A t v u D : Nat) (hA : 0<A)
    (h1 : v*t≤u*A+D) (h2 : u*A≤v*t+D) :
    (v*t)/A≤u+(D/A+1) ∧ u≤(v*t)/A+(D/A+1) := by
  rw [Nat.mul_comm u A] at h1 h2
  have hq := Nat.mod_add_div (v*t) A
  have hr := Nat.mod_lt (v*t) hA
  have hd := Nat.mod_add_div D A
  have hdr := Nat.mod_lt D hA
  constructor
  · by_cases hh : v*t/A≤u+D/A+1
    · exact hh
    · have hh' := Nat.mul_le_mul_left A (show u+D/A+2≤v*t/A by omega)
      simp only [Nat.mul_add] at hh'
      omega
  · by_cases hh : u≤v*t/A+D/A+1
    · exact hh
    · have hh' := Nat.mul_le_mul_left A (show v*t/A+D/A+2≤u by omega)
      simp only [Nat.mul_add] at hh'
      omega

/-- Counting from both a bound on v and the injective residual map. -/
theorem small_count (A t D V : Nat) (hA : 0<A) (ht : A.Coprime t)
    (xs : List Nat) (hn : xs.Nodup)
    (h : ∀ Q∈xs, Q%A≤V ∧ (Q%A)*t≤(Q/A)*A+D ∧ (Q/A)*A≤(Q%A)*t+D) :
    xs.length≤(V+1)*(2*(D/A+1)+1) ∧ xs.length≤(2*(D+1))*(2*(D/A+1)+1) := by
  let R := D/A+1
  let center := fun Q : Nat => ((Q%A)*t)/A
  let off := fun Q : Nat => Q/A+R-center Q
  have hoff (Q : Nat) (hQ : Q∈xs) : center Q≤Q/A+R ∧ off Q<2*R+1 := by
    have hh := h Q hQ
    have hr := quotient_radius A t (Q%A) (Q/A) D hA hh.2.1 hh.2.2
    change ((Q%A)*t)/A≤Q/A+(D/A+1) ∧ Q/A+(D/A+1)-((Q%A)*t)/A<2*(D/A+1)+1
    omega
  have inj (f : Nat→Nat) (hf : ∀ v w : Nat, v<A→w<A→f v=f w→v=w) :
      ∀ a∈xs, ∀ b∈xs, (f (a%A),off a)=(f (b%A),off b)→a=b := by
    intro a ha b hb he
    have hv := hf (a%A) (b%A) (Nat.mod_lt _ hA) (Nat.mod_lt _ hA) (congrArg Prod.fst he)
    have ho := congrArg Prod.snd he
    have hc : center a=center b := by simp [center,hv]
    have h1 := (hoff a ha).1
    have h2 := (hoff b hb).1
    change a/A+R-center a=b/A+R-center b at ho
    have hq : a/A=b/A := by omega
    have he1 := Nat.mod_add_div a A
    have he2 := Nat.mod_add_div b A
    rw [hq,hv] at he1
    omega
  constructor
  · have hcnt := count_of_injection xs (rect (List.range (V+1)) (List.range (2*R+1)))
      (fun Q => (Q%A,off Q)) hn (inj id (by intros; assumption)) (by
        intro Q hQ
        apply rect_mem
        · have hh := (h Q hQ).1; simp; omega
        · exact List.mem_range.mpr (hoff Q hQ).2)
    simpa [rect_len,R] using hcnt
  · have hcnt := count_of_injection xs (rect (tails A D) (List.range (2*R+1)))
      (fun Q => ((Q%A)*t%A,off Q)) hn (inj (fun v => v*t%A) (by
        intro v w hv hw he; exact residue_injective A t v w hA ht hv hw he)) (by
        intro Q hQ
        apply rect_mem
        · have hh := h Q hQ
          exact near_mem_tails _ _ _ hA (near_mod _ _ _ _ hA (by simpa [Nat.mul_comm] using hh.2.1) (by simpa [Nat.mul_comm] using hh.2.2)) (Nat.mod_lt _ hA)
        · exact List.mem_range.mpr (hoff Q hQ).2)
    simpa [rect_len,tails_len,R] using hcnt

/-- Integer strict distance converts to an exact natural interval. -/
theorem nat_near (p x B m : Nat) (hp : 0<p)
    (h1 : p*x < p*(m*B)+3*B) (h2 : p*(m*B)<p*x+3*B) :
    x≤m*B+3*B/p ∧ m*B≤x+3*B/p := by
  have hd := Nat.mod_add_div (3*B) p
  have hr := Nat.mod_lt (3*B) hp
  constructor
  · by_cases h : x≤m*B+3*B/p
    · exact h
    have hh := Nat.mul_le_mul_left p (show m*B+3*B/p+1≤x by omega)
    simp only [Nat.mul_add,Nat.mul_one] at hh
    omega
  · by_cases h : m*B≤x+3*B/p
    · exact h
    have hh := Nat.mul_le_mul_left p (show x+3*B/p+1≤m*B by omega)
    simp only [Nat.mul_add,Nat.mul_one] at hh
    omega

/-- The nonzero odd residue excludes too small a denominator. -/
theorem odd_denominator (p x B m : Nat) (hp : 0<p) (hx : x%2=1) (hB : B%2=0)
    (h1 : p*x < p*(m*B)+3*B) (h2 : p*(m*B)<p*x+3*B) : p<3*B := by
  have hh : m*B%2=0 := by rw [Nat.mul_mod,hB]; simp
  have hn : x≠m*B := by intro he; omega
  rcases Nat.lt_or_gt_of_ne hn with h | h
  · have hh := Nat.mul_le_mul_left p (show x+1≤m*B by omega)
    simp only [Nat.mul_add,Nat.mul_one] at hh
    omega
  · have hh := Nat.mul_le_mul_left p (show m*B+1≤x by omega)
    simp only [Nat.mul_add,Nat.mul_one] at hh
    omega

/-- In the small-A branch the prefix residue supplies both the quotient interval
    and a size bound on the residue itself. -/
theorem small_branch (p Q A T m : Nat) (hp : 0<p) (hA : 0<A) (hT : 2≤T)
    (hq : 0<Q ∧ Q<A*T) (hv : 0<Q%A) (ha : 6*A<p)
    (hn1 : p*(Q*(T-1))<p*(m*(A*T))+3*(A*T))
    (hn2 : p*(m*(A*T))<p*(Q*(T-1))+3*(A*T)) :
    m=Q/A ∧ (Q%A)*(T-1)≤(Q/A)*A+3*(A*T)/p ∧
    (Q/A)*A≤(Q%A)*(T-1)+3*(A*T)/p ∧ (Q%A)*T≤Q+3*(A*T)/p := by
  have hm := small_A_near (p:Int) (Q:Int) (A:Int) (T:Int) (m:Int)
    (by omega) (by omega) (by omega) (by exact_mod_cast hq) (by exact_mod_cast hv)
    (by exact_mod_cast ha) (by
      have htcast : ((T-1:Nat):Int) = (T:Int)-1 := Int.ofNat_sub (by omega)
      have hn1' : (p:Int)*((Q:Int)*((T-1:Nat):Int))<(p:Int)*((m:Int)*((A:Int)*(T:Int)))+3*((A:Int)*(T:Int)) := by exact_mod_cast hn1
      have hn2' : (p:Int)*((m:Int)*((A:Int)*(T:Int)))<(p:Int)*((Q:Int)*((T-1:Nat):Int))+3*((A:Int)*(T:Int)) := by exact_mod_cast hn2
      rw [htcast] at hn1' hn2'
      grind)
  have he : m=Q/A := by exact_mod_cast hm
  have hd := Nat.mod_add_div Q A
  have hsub : T-1+1=T := by omega
  have heq : Q*(T-1)+(Q/A)*A=(Q/A)*(A*T)+(Q%A)*(T-1) := by
    have h := congrArg (fun x : Nat => x*(T-1)) hd
    simp only [Nat.add_mul] at h
    rw [Nat.mul_comm A (Q/A)] at h
    calc
      Q*(T-1)+(Q/A)*A = ((Q%A)*(T-1)+((Q/A)*A)*(T-1))+(Q/A)*A := by rw [h]
      _ = (Q%A)*(T-1)+((Q/A)*A)*((T-1)+1) := by simp [Nat.mul_add,Nat.add_assoc]
      _ = _ := by rw [hsub,Nat.mul_assoc,Nat.add_comm]
  have hi := nat_near p (Q*(T-1)) (A*T) m hp hn1 hn2
  rw [he] at hi
  have h1 : (Q%A)*(T-1)≤(Q/A)*A+3*(A*T)/p := by omega
  have h2 : (Q/A)*A≤(Q%A)*(T-1)+3*(A*T)/p := by omega
  have hvT : (Q%A)*T=(Q%A)*(T-1)+Q%A := by calc
    (Q%A)*T = (Q%A)*((T-1)+1) := by rw [hsub]
    _ = _ := by rw [Nat.mul_add,Nat.mul_one]
  rw [Nat.mul_comm A (Q/A)] at hd
  exact ⟨he,h1,h2,by omega⟩

end GBReview7
