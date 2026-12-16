import QuadraticLiteral32

namespace Davenport32

-- A second polynomial ring: polynomials in the formal lift coefficients,
-- reduced as functions on F5^n using x^5=x. Exponent digits are base five.
abbrev SP := List (Nat × F)

def joinExp (a b : F) : F :=
  ⟨if a.val+b.val=0 then 0 else (a.val+b.val-1)%4+1, by split <;> omega⟩

theorem joinExpPow : ∀ a b x : F,
    fpow x (joinExp a b).val = fpow x a.val * fpow x b.val := by decide

def mulMon : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | n+1, a, b => (joinExp (f a) (f b)).val + 5 * mulMon n (a/5) (b/5)

def evalMon : Nat → Nat → List F → F
  | 0, _, _ => 1
  | n+1, a, xs => fpow (head xs) (a%5) * evalMon n (a/5) xs.tail

theorem fMulSwap : ∀ a b c d : F, (a*b)*(c*d) = (a*c)*(b*d) := by decide
theorem fOneMul : ∀ a : F, 1*a=a := by decide
theorem fMulOne : ∀ a : F, a*1=a := by decide
theorem fAddComm : ∀ a b : F, a+b=b+a := by decide
theorem fAddRotate : ∀ a b c : F, a+(b+c)=b+(a+c) := by decide

theorem evalMonMul (n a b : Nat) (xs : List F) :
    evalMon n (mulMon n a b) xs = evalMon n a xs * evalMon n b xs := by
  induction n generalizing a b xs with
  | zero => rfl
  | succ n ih =>
    let t := (joinExp (f a) (f b)).val
    let r := mulMon n (a/5) (b/5)
    have ht : t < 5 := (joinExp (f a) (f b)).isLt
    have hm : (t+5*r)%5=t := by omega
    have hd : (t+5*r)/5=r := by omega
    change fpow (head xs) ((t+5*r)%5) * evalMon n ((t+5*r)/5) xs.tail = _
    rw [hm, hd, ih]
    change fpow (head xs) (joinExp (f a) (f b)).val * _ = _
    rw [joinExpPow]
    exact fMulSwap _ _ _ _

theorem evalMonZero (n : Nat) (xs : List F) : evalMon n 0 xs = 1 := by
  induction n generalizing xs with
  | zero => rfl
  | succ n ih =>
    change 1 * evalMon n 0 xs.tail = 1
    rw [ih, fOneMul]

def evalSP (n : Nat) (xs : List F) : SP → F
  | [] => 0
  | (m,c)::ps => c * evalMon n m xs + evalSP n xs ps

theorem evalInsert (n : Nat) (xs : List F) (m : Nat) (c : F) (p : SP) :
    evalSP n xs (insertTerm m c p) = c*evalMon n m xs + evalSP n xs p := by
  induction p with
  | nil =>
    by_cases h : c=0
    · simp [insertTerm, evalSP, h, fZeroMul, fZeroAdd]
    · simp [insertTerm, evalSP, h]
  | cons a ps ih =>
    obtain ⟨k,d⟩ := a
    by_cases h : c=0
    · simp [insertTerm, evalSP, h, fZeroMul, fZeroAdd]
    · simp only [insertTerm, h, if_false]
      split
      · rename_i hmk
        subst k
        split
        · rename_i hcd
          simp only [evalSP]
          rw [← fAddAssoc, ← fAddMul, hcd, fZeroMul, fZeroAdd]
        · simp only [evalSP]
          rw [fAddMul, fAddAssoc]
      · split
        · rfl
        · simp only [evalSP, ih]
          exact fAddRotate _ _ _

theorem evalPadd (n : Nat) (xs : List F) (p q : SP) :
    evalSP n xs (padd p q) = evalSP n xs p + evalSP n xs q := by
  induction q generalizing p with
  | nil => simp [padd, evalSP, fAddZero]
  | cons a qs ih =>
    obtain ⟨m,c⟩ := a
    change evalSP n xs (padd (insertTerm m c p) qs) = _
    rw [ih, evalInsert]
    simp only [evalSP]
    rw [fAddComm (c*evalMon n m xs) (evalSP n xs p), fAddAssoc]

theorem evalPscale (n : Nat) (xs : List F) (c : F) (p : SP) :
    evalSP n xs (pscale c p) = c * evalSP n xs p := by
  by_cases h : c=0
  · simp [pscale, evalSP, h, fZeroMul]
  · simp only [pscale, h, if_false]
    induction p with
    | nil => simp [evalSP, fMulZero]
    | cons a ps ih =>
      obtain ⟨m,d⟩ := a
      simp only [List.map_cons, evalSP, ih]
      rw [fMulAssoc, ← fMulAdd]

def mulTerm (n m : Nat) (c : F) : SP → SP
  | [] => []
  | (k,d)::qs => insertTerm (mulMon n m k) (c*d) (mulTerm n m c qs)

def sMul (n : Nat) : SP → SP → SP
  | [], _ => []
  | (m,c)::ps, q => padd (mulTerm n m c q) (sMul n ps q)

theorem evalMulTerm (n : Nat) (xs : List F) (m : Nat) (c : F) (q : SP) :
    evalSP n xs (mulTerm n m c q) = c * evalMon n m xs * evalSP n xs q := by
  induction q with
  | nil => simp [mulTerm, evalSP, fMulZero]
  | cons a qs ih =>
    obtain ⟨k,d⟩ := a
    simp only [mulTerm, evalInsert, evalMonMul, ih, evalSP]
    rw [fMulSwap, ← fMulAdd]

theorem evalSMul (n : Nat) (xs : List F) (p q : SP) :
    evalSP n xs (sMul n p q) = evalSP n xs p * evalSP n xs q := by
  induction p with
  | nil => simp [sMul, evalSP, fZeroMul]
  | cons a ps ih =>
    obtain ⟨m,c⟩ := a
    simp only [sMul, evalPadd, evalMulTerm, ih, evalSP]
    rw [fAddMul]

def certificatePoly (n : Nat) (eq : Nat → SP) : List (Nat × SP) → SP
  | [] => []
  | (i,p)::cs => padd (sMul n p (eq i)) (certificatePoly n eq cs)

theorem certificateSound (n : Nat) (xs : List F) (eq : Nat → SP) (cs : List (Nat × SP))
    (h : ∀ c ∈ cs, evalSP n xs (eq c.1)=0) :
    evalSP n xs (certificatePoly n eq cs)=0 := by
  induction cs with
  | nil => rfl
  | cons a cs ih =>
    obtain ⟨i,p⟩ := a
    simp only [certificatePoly, evalPadd, evalSMul]
    rw [h (i,p) (List.mem_cons_self ..), fMulZero, fZeroAdd]
    exact ih (fun c hc => h c (List.mem_cons_of_mem _ hc))

theorem noSolutionOfCertificate (n : Nat) (eq : Nat → SP) (cs : List (Nat × SP))
    (hc : certificatePoly n eq cs = [(0,1)]) :
    ¬ ∃ xs : List F, ∀ c ∈ cs, evalSP n xs (eq c.1)=0 := by
  intro ⟨xs,h⟩
  have he := certificateSound n xs eq cs h
  rw [hc] at he
  simp [evalSP, evalMonZero, fOneMul, fAddZero] at he

end Davenport32

#print axioms Davenport32.evalMonMul
#print axioms Davenport32.evalInsert
#print axioms Davenport32.evalPadd
#print axioms Davenport32.evalPscale
#print axioms Davenport32.evalSMul
#print axioms Davenport32.noSolutionOfCertificate
