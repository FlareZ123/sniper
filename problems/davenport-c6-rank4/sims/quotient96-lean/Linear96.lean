import Cover96

namespace Linear96
open Quotient96 Mask96 Checker96 Cover96

abbrev Form := F × V

def eval (f : Form) (n : Nat) (v : V) : F :=
  f.1 * Fin.ofNat 5 n + (f.2.1*v.1 + (f.2.2.1*v.2.1 + (f.2.2.2.1*v.2.2.1 + f.2.2.2.2*v.2.2.2)))

theorem f_mul_distrib : ∀ a b c : F, a*(b+c)=a*b+a*c := by decide
theorem f_zero : ∀ a : F, a+0=a ∧ 0+a=a ∧ a*0=0 ∧ a*1=a := by decide

theorem ofNat_add (n m : Nat) : Fin.ofNat 5 (n+m)=Fin.ofNat 5 n+Fin.ofNat 5 m := by
  apply Fin.ext
  change (n+m)%5=(n%5+m%5)%5
  exact Nat.add_mod n m 5

theorem eval_add (f : Form) (n m : Nat) (v w : V) :
    eval f (n+m) (add v w)=eval f n v+eval f m w := by
  simp only [eval,ofNat_add,add,f_mul_distrib,f_shuffle]

theorem eval_zero (f : Form) : eval f 0 zero=0 := by
  simp [eval,zero,Fin.ofNat_zero,(f_zero _).2.2.1,(f_zero _).1]

theorem eval_scale (f : Form) (n : Nat) (v : V) :
    eval f n (scale n v)=Fin.ofNat 5 n * eval f 1 v := by
  induction n with
  | zero => simp [scale,eval_zero,Fin.ofNat_zero,Fin.zero_mul]
  | succ n ih =>
    have he : n+1=1+n := by omega
    calc
      eval f (n+1) (scale (n+1) v) = eval f 1 v + eval f n (scale n v) := by
        conv => lhs; arg 2; rw [he]
        exact eval_add f 1 n v (scale n v)
      _ = Fin.ofNat 5 (n+1) * eval f 1 v := by
        rw [ih,he,ofNat_add,f_distrib]
        simp [Fin.ofNat,Fin.one_mul]

theorem eval_all_zero (f : Form) (gs : List Fiber) (ns : List Nat)
    (hl : ns.length=gs.length) (hz : ∀ g ∈ gs, eval f 1 g.representative=0) :
    eval f ns.sum (profileTotal gs ns)=0 := by
  induction gs generalizing ns with
  | nil =>
    have he : ns=[] := List.length_eq_zero_iff.mp (by simpa using hl)
    subst ns; exact eval_zero f
  | cons g gs ih =>
    cases ns with
    | nil => simp at hl
    | cons n ns =>
      simp only [List.sum_cons,profileTotal,eval_add,eval_scale,hz g (by simp)]
      rw [ih ns (by simpa using hl) (fun g hg => hz g (by simp [hg]))]
      simp [Fin.mul_zero]

def validForm (g : Fiber) (gs : List Fiber) (f : Form) : Bool :=
  decide (eval f 1 g.representative=1) && gs.all (fun r => decide (eval f 1 r.representative=0))

theorem pivot_value (f : Form) (g : Fiber) (gs : List Fiber) (n : Nat) (ns : List Nat)
    (hl : ns.length=gs.length) (hf : validForm g gs f=true) :
    eval f (n::ns).sum (profileTotal (g::gs) (n::ns))=Fin.ofNat 5 n := by
  have h1 : eval f 1 g.representative=1 := of_decide_eq_true (Bool.and_eq_true_iff.mp hf).1
  have hz : ∀ g ∈ gs, eval f 1 g.representative=0 :=
    fun g hg => of_decide_eq_true (List.all_eq_true.mp (Bool.and_eq_true_iff.mp hf).2 g hg)
  simp only [List.sum_cons,profileTotal,eval_add,eval_scale,h1,eval_all_zero f gs ns hl hz]
  simp [(f_zero _).1,(f_zero _).2.2.2]

-- If the supplied form is not valid, do not prune any choices. Soundness
-- therefore needs no separate trust in the row reduction used to choose forms.
def candidate (S acc : V) (rem : Nat) (g : Fiber) (gs : List Fiber) (f : Option Form) (n : Nat) : Bool :=
  match f with
  | none => true
  | some f => !validForm g gs f || decide (eval f rem S=eval f 0 acc+Fin.ofNat 5 n)

theorem candidate_sound (S acc : V) (rem : Nat) (g : Fiber) (gs : List Fiber) (f : Option Form)
    (n : Nat) (ns : List Nat) (hl : ns.length=gs.length) (hr : (n::ns).sum=rem)
    (ht : add acc (profileTotal (g::gs) (n::ns))=S) : candidate S acc rem g gs f n=true := by
  cases f with
  | none => rfl
  | some f =>
    by_cases hf : validForm g gs f=true
    · have h : eval f rem S=eval f 0 acc+Fin.ofNat 5 n := by
        rw [←ht,←hr]
        have he : (n::ns).sum=0+(n::ns).sum := by simp
        conv => lhs; arg 2; rw [he]
        rw [eval_add,pivot_value f g gs n ns hl hf]
      simp [candidate,hf,h]
    · simp [candidate,hf]

-- Forms can be omitted for any group. A checked unit-pivot row eliminates
-- all but one residue class modulo 5 for that group given the prefix.
def pivotGo (S : V) : List Fiber → List (Option Form) → Nat → V → List (List Nat) → Bool
  | gs, fs, rem, acc, bs =>
    if bs.any (zeroBlock gs.length) then true else
      match gs with
      | [] => decide (rem≠0 ∨ acc≠S)
      | g::rest => (List.range (rem+1)).all fun n =>
        !candidate S acc rem g rest (fs.headD none) n ||
          pivotGo S rest fs.tail (rem-n) (add acc (scale n g.representative)) (restrict n bs)

theorem pivotGo_sound (S : V) (gs : List Fiber) (fs : List (Option Form)) (ns : List Nat)
    (rem : Nat) (acc : V) (bs : List (List Nat))
    (hlen : ns.length=gs.length) (hrem : ns.sum=rem)
    (ht : add acc (profileTotal gs ns)=S) (hc : pivotGo S gs fs rem acc bs=true) :
    ∃ b ∈ bs, CountsLE b ns := by
  induction gs generalizing ns fs rem acc bs with
  | nil =>
    have he : ns=[] := List.length_eq_zero_iff.mp (by simpa using hlen)
    subst ns
    by_cases hz : bs.any (zeroBlock 0)=true
    · obtain ⟨b,hb,hz'⟩ := List.any_eq_true.mp hz
      exact ⟨b,hb,zeroBlock_sound (ns:=[]) hz'⟩
    · simp [pivotGo,hz] at hc
      simp [profileTotal,add_zero] at ht
      have hr : rem=0 := by simpa using hrem.symm
      exact False.elim (hc.elim (fun h => h hr) (fun h => h ht))
  | cons g gs ih =>
    cases ns with
    | nil => simp at hlen
    | cons n ns =>
      by_cases hz : bs.any (zeroBlock (g::gs).length)=true
      · obtain ⟨b,hb,hz'⟩ := List.any_eq_true.mp hz
        exact ⟨b,hb,zeroBlock_sound (hlen.symm ▸ hz')⟩
      · have hn : n<rem+1 := by simp at hrem; omega
        have hs : pivotGo S gs fs.tail (rem-n) (add acc (scale n g.representative)) (restrict n bs)=true := by
          rw [pivotGo,if_neg hz] at hc
          have h := List.all_eq_true.mp hc n (List.mem_range.mpr hn)
          rw [candidate_sound S acc rem g gs (fs.headD none) n ns (by simpa using hlen) hrem ht] at h
          exact h
        have ht' : add (add acc (scale n g.representative)) (profileTotal gs ns)=S := by
          simpa [profileTotal,add_assoc] using ht
        have hrem' : ns.sum=rem-n := by simp at hrem; omega
        obtain ⟨b,hb,hle⟩ := ih fs.tail ns _ _ _ (by simpa using hlen) hrem' ht' hs
        obtain ⟨a,ha,hab⟩ := restrict_sound hb
        exact ⟨a::b,hab,.cons ha hle⟩

def pivotCheck (S : V) (gs : List Fiber) (fs : List (Option Form)) (bs : List (List Nat)) : Bool :=
  pivotGo S gs fs 13 zero bs

theorem pivot_sound (S : V) (gs : List Fiber) (fs : List (Option Form)) (bs : List (List Nat)) (hc : pivotCheck S gs fs bs=true)
    (ns : List Nat) (hlen : ns.length=gs.length) (hrem : ns.sum=13) (ht : profileTotal gs ns=S) :
    ∃ b ∈ bs, CountsLE b ns := pivotGo_sound S gs fs ns 13 zero bs hlen hrem (by simpa [zero_add] using ht) hc

#print axioms eval_scale
#print axioms candidate_sound
#print axioms pivot_sound
end Linear96
