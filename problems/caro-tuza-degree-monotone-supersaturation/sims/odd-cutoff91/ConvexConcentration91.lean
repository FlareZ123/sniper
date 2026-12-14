/-! Convex concentration certificate for odd-order rank-two extremal graphs.
Agent 91, 14 December 2026. All numerical tests are exact rational kernel proofs.
The generic scalar saving, capped HH correction, row inference and table
connections are formalized. Literal graph counting and the final classification
remain separate analytic obligations. Only Lean 4.36.0-rc2 Init is required. -/
/-! Convex low-low charge certificate, Agent 91.
    No external imports; Rat, Fin, lists, and tactics come from Init.
    These statements formalize scalar implications, not the graph bridge. -/
namespace ConvexConcentration91
noncomputable section

theorem square_nonneg (x : Rat) : 0 ≤ x*x := by
  by_cases hx : 0 ≤ x
  · exact Rat.mul_nonneg hx hx
  · have hn : 0 ≤ -x := by grind
    have hp := Rat.mul_nonneg hn hn
    grind


def saving (H d z : Rat) : Rat :=
  if 2*z ≤ H*d then z*z else H*d*z-H*H*d*d/4

/-- The two-branch minimum of the high-end quadratic loss plus low-low gap.
The numerator is H times the unscaled saving. -/
theorem convex_saving (H d z ell Q : Rat)
    (hell : 0 ≤ ell) (hcauchy : (z-ell)*(z-ell) ≤ H*Q) :
    saving H d z ≤ H*(Q+d*ell) := by
  unfold saving
  split
  next h =>
    have hp := Rat.mul_nonneg (show 0 ≤ H*d-2*z by grind) hell
    have hs := Rat.mul_nonneg hell hell
    have hi : H*(Q+d*ell)-z*z =
        H*Q-(z-ell)*(z-ell)+(H*d-2*z)*ell+ell*ell := by grind
    grind
  next _ =>
    have hs := Rat.mul_nonneg
      (show 0 ≤ (z-ell-H*d/2)*(z-ell-H*d/2) by
        exact square_nonneg _) (show (0:Rat) ≤ 1 by decide)
    have hi : H*(Q+d*ell)-(H*d*z-H*H*d*d/4) =
        H*Q-(z-ell)*(z-ell)+(z-ell-H*d/2)*(z-ell-H*d/2) := by grind
    grind

/-- Bounded high-high restoration cost. This retains the smaller of the
quadratic derivative and its linear cap; no differentiability is assumed. -/
theorem saving_lipschitz (H d z m mu : Rat)
    (hH : 0 ≤ H) (hd : 0 ≤ d) (hz : 0 ≤ z)
    (hzm : z ≤ m) (hmu : m ≤ mu) :
    saving H d m-saving H d z ≤ 2*mu*(m-z) ∧
    saving H d m-saving H d z ≤ H*d*(m-z) := by
  have hw : 0 ≤ m-z := by grind
  have hm : 0 ≤ m := by grind
  have hHd := Rat.mul_nonneg hH hd
  have h1 : saving H d m-saving H d z ≤ 2*mu*(m-z) := by
    unfold saving
    split
    next hsmall =>
      have hzsmall : 2*z ≤ H*d := by grind
      simp only [ite_eq_left hzsmall]
      have hp := Rat.mul_nonneg (show 0 ≤ 2*mu-m-z by grind) hw
      have hi : 2*mu*(m-z)-(m*m-z*z) = (2*mu-m-z)*(m-z) := by grind
      grind
    next hlarge =>
      split
      next hzsmall =>
        have hs := square_nonneg (m-H*d/2)
        have hp := Rat.mul_nonneg (show 0 ≤ 2*mu-m-z by grind) hw
        have hi : 2*mu*(m-z)-(H*d*m-H*H*d*d/4-z*z) =
          (2*mu-m-z)*(m-z)+(m-H*d/2)*(m-H*d/2) := by grind
        grind
      next hzlarge =>
        have hp := Rat.mul_nonneg (show 0 ≤ 2*mu-H*d by grind) hw
        have hi : 2*mu*(m-z)-
            (H*d*m-H*H*d*d/4-(H*d*z-H*H*d*d/4)) =
            (2*mu-H*d)*(m-z) := by grind
        grind
  have h2 : saving H d m-saving H d z ≤ H*d*(m-z) := by
    unfold saving
    split
    next hsmall =>
      have hzsmall : 2*z ≤ H*d := by grind
      simp only [ite_eq_left hzsmall]
      have hp := Rat.mul_nonneg (show 0 ≤ H*d-m-z by grind) hw
      have hi : H*d*(m-z)-(m*m-z*z) = (H*d-m-z)*(m-z) := by grind
      grind
    next _ =>
      split
      next _ =>
        have hs := square_nonneg (z-H*d/2)
        have hi : H*d*(m-z)-(H*d*m-H*H*d*d/4-z*z) =
          (z-H*d/2)*(z-H*d/2) := by grind
        grind
      next _ => grind
  exact ⟨h1,h2⟩

structure Row where
  K : Rat
  alpha : Rat
  mu : Rat
  tau : Rat
  H : Nat
  theta : Rat
  C : Rat
  nextMu : Rat
  J : Nat
  Fmax : Rat
  deriving Inhabited

def Row.polynomial (r : Row) (j : Rat) : Rat :=
  1+r.C+r.mu+j*(r.mu+r.tau-r.alpha)-r.alpha*j*j

def Row.charge (r : Row) (p q : Nat) : Rat :=
  2*(p:Rat)*r.tau-2*(p:Rat)*(p:Rat)*r.theta+
  (p-q : Nat)*(p:Rat)*((p:Rat)-1)/r.K+
  (p:Rat)*(q:Rat)*(min (r.tau-r.alpha) (r.tau/2)+
    min (2*r.mu/(r.H:Rat)) (r.alpha-2*r.theta))

def Row.valid (r : Row) : Prop :=
  0 < r.K ∧ 0 < r.H ∧ 0 < r.nextMu ∧ 0 < r.theta ∧
  r.alpha = 5/6-1/(3*r.K) ∧
  (r.H+1:Nat)*r.theta > r.tau + (r.H:Rat)*((r.H:Rat)+1)/(2*r.K) ∧
  0 < r.alpha-2*r.theta ∧
  (∀ p q : Fin (r.H+1), q.val ≤ p.val → p.val+q.val≤r.H → r.charge p.val q.val ≤ r.C) ∧
  (∀ j : Fin (r.J+1), r.polynomial (j.val:Rat) ≤ r.Fmax) ∧
  r.polynomial ((r.J:Rat)+1)<0 ∧
  r.mu+r.tau-r.alpha ≤ 2*r.alpha*((r.J:Rat)+1) ∧
  (r.H:Rat)*r.Fmax ≤ r.K*saving r.H (r.alpha-2*r.theta) r.nextMu
instance (r : Row) : Decidable r.valid := by unfold Row.valid; infer_instance

def connected (rows : List Row) : Prop :=
  (∀ i : Fin rows.length, (rows.get i).valid) ∧
  (∀ i : Fin (rows.length-1),
    let r := rows[i.val]!
    let s := rows[i.val+1]!
    r.K=s.K ∧ r.alpha=s.alpha ∧ r.nextMu≤s.mu ∧
    min r.tau (1+r.nextMu+(r.J:Rat)*((r.J:Rat)+1)/r.K)≤s.tau)

-- GENERATED EXACT TABLES

instance (rs : List Row) : Decidable (connected rs) := by
  unfold connected
  infer_instance

def rows500 : List Row := [
  ⟨500,(1249/1500),1,2,5,(2137/6250),(12751/1000),(2011/5000),5,(48257/3000)⟩,
  ⟨500,(1249/1500),(2011/5000),(7311/5000),3,(7373/20000),(2177/500),(393/2000),3,(89329/15000)⟩,
  ⟨500,(1249/1500),(393/2000),(2441/2000),3,(18387/50000),(583/200),(197/1250),2,(8223/2000)⟩,
  ⟨500,(1249/1500),(197/1250),(731/625),3,(37023/100000),(2579/1000),(1503/10000),2,(18683/5000)⟩,
  ⟨500,(1249/1500),(1503/10000),(11623/10000),2,(38949/100000),(1929/1000),(177/1250),2,(30793/10000)⟩,
  ⟨500,(1249/1500),(177/1250),(721/625),2,(1933/5000),(383/200),(663/5000),2,(15283/5000)⟩,
  ⟨500,(1249/1500),(663/5000),(5723/5000),2,(959/2500),(19/10),(627/5000),2,(15163/5000)⟩,
  ⟨500,(1249/1500),(627/5000),(5687/5000),2,(38121/100000),(236/125),(121/1000),2,(15067/5000)⟩,
  ⟨500,(1249/1500),(121/1000),(1133/1000),2,(18987/50000),(1881/1000),(1187/10000),2,(1501/500)⟩
]

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem table500_exact : connected rows500 := by decide +kernel

#print axioms table500_exact

def rows400 : List Row := [
  ⟨400,(333/400),1,2,5,(16987/50000),(6409/500),(569/1250),5,(16153/1000)⟩,
  ⟨400,(333/400),(569/1250),(7651/5000),4,(17421/50000),(6667/1000),(2913/10000),3,(42213/5000)⟩,
  ⟨400,(333/400),(2913/10000),(13213/10000),3,(4461/12500),(3651/1000),(483/2500),2,(49423/10000)⟩,
  ⟨400,(333/400),(483/2500),(6041/5000),3,(9067/25000),(2903/1000),(22/125),2,(20481/5000)⟩,
  ⟨400,(333/400),(22/125),(1191/1000),3,(18179/50000),(2789/1000),(433/2500),2,(793/200)⟩,
  ⟨400,(333/400),(433/2500),(5941/5000),3,(36371/100000),(277/100),(1727/10000),2,(4929/1250)⟩
]

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem table400_exact : connected rows400 := by decide +kernel

#print axioms table400_exact

def rows350 : List Row := [
  ⟨350,(437/525),1,2,5,(34063/100000),(12793/1000),(4939/10000),5,(338693/21000)⟩,
  ⟨350,(437/525),(4939/10000),(110573/70000),4,(8527/25000),(359/50),(323/1000),4,(1907357/210000)⟩,
  ⟨350,(437/525),(323/1000),(9661/7000),3,(34959/100000),(1023/250),(2169/10000),3,(114521/21000)⟩,
  ⟨350,(437/525),(2169/10000),(87583/70000),3,(7129/20000),(809/250),(1961/10000),2,(44529/10000)⟩,
  ⟨350,(437/525),(1961/10000),(84927/70000),3,(17927/50000),(2983/1000),(1901/10000),2,(41791/10000)⟩,
  ⟨350,(437/525),(1901/10000),(84507/70000),3,(8971/25000),(368/125),(1891/10000),2,(41341/10000)⟩,
  ⟨350,(437/525),(1891/10000),(84437/70000),3,(35893/100000),(2937/1000),(1889/10000),2,(41261/10000)⟩
]

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem table350_exact : connected rows350 := by decide +kernel

#print axioms table350_exact

def rows300 : List Row := [
  ⟨300,(749/900),1,2,5,(17091/50000),(12759/1000),(1367/2500),5,(144851/9000)⟩,
  ⟨300,(749/900),(1367/2500),(4117/2500),4,(33619/100000),(1949/250),(1829/5000),4,(222119/22500)⟩,
  ⟨300,(749/900),(1829/5000),(21487/15000),3,(36323/100000),(4243/1000),(651/2500),3,(129209/22500)⟩,
  ⟨300,(749/900),(651/2500),(3251/2500),3,(17441/50000),(453/125),(111/500),2,(12211/2500)⟩,
  ⟨300,(749/900),(111/500),(621/500),3,(7041/20000),(647/200),(2121/10000),2,(4457/1000)⟩,
  ⟨300,(749/900),(2121/10000),(12321/10000),3,(17637/50000),(3167/1000),(2103/10000),2,(43791/10000)⟩,
  ⟨300,(749/900),(2103/10000),(12303/10000),3,(4411/12500),(1577/500),(2099/10000),2,(43643/10000)⟩
]

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem table300_exact : connected rows300 := by decide +kernel

#print axioms table300_exact

def rows250 : List Row := [
  ⟨250,(104/125),1,2,5,(8587/25000),(1589/125),(6239/10000),5,(2006/125)⟩,
  ⟨250,(104/125),(6239/10000),(17439/10000),4,(3569/10000),(8081/1000),(941/2000),4,(104087/10000)⟩,
  ⟨250,(104/125),(941/2000),(3101/2000),4,(6581/20000),(357/50),(1901/5000),4,(3587/400)⟩,
  ⟨250,(104/125),(1901/5000),(7301/5000),3,(18557/50000),(1079/250),(823/2500),3,(29363/5000)⟩,
  ⟨250,(104/125),(823/2500),(3443/2500),3,(8761/25000),(2033/500),(2643/10000),3,(6797/1250)⟩,
  ⟨250,(104/125),(2643/10000),(13123/10000),3,(427/1250),(3783/1000),(2473/10000),2,(50473/10000)⟩,
  ⟨250,(104/125),(2473/10000),(12713/10000),3,(34407/100000),(3507/1000),(2401/10000),2,(47543/10000)⟩,
  ⟨250,(104/125),(2401/10000),(12641/10000),3,(6887/20000),(3461/1000),(2387/10000),2,(47011/10000)⟩
]

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem table250_exact : connected rows250 := by decide +kernel

#print axioms table250_exact


structure Conditional where
 K : Rat
 alpha : Rat
 mu : Rat
 tau : Rat
 theta : Rat
 p : Nat
 q : Nat
 bound : Rat
 deriving Inhabited

def Conditional.charge (r : Conditional) : Rat :=
  let p : Rat := r.p
  let q : Rat := r.q
  let H : Rat := r.p+r.q
  2*p*r.tau-2*p*p*r.theta+(p-q)*p*(p-1)/r.K+
  p*q*(min (r.tau-r.alpha) (r.tau/2)+
       min (2*r.mu/H) (r.alpha-2*r.theta))

def Conditional.polynomial (r : Conditional) (j : Rat) : Rat :=
  if r.p+r.q=0 then 1+j*r.tau-r.alpha*j*(j+1)
  else 1+r.charge+r.mu+j*(r.mu+r.tau-r.alpha)-r.alpha*j*j

def Conditional.valid (r : Conditional) : Prop :=
  r.q≤r.p ∧ r.p+r.q≤3 ∧ 0<r.K ∧ 0<r.bound ∧
  r.alpha=5/6-1/(3*r.K) ∧
  4*r.theta>r.tau+6/r.K ∧ 0<r.alpha-2*r.theta ∧
  (∀ j : Fin 3,
    if r.p+r.q=0 then
      r.polynomial (j.val:Rat) ≤ r.K*(r.alpha-2*r.theta)*r.bound
    else
      ((r.p+r.q:Nat):Rat)*r.polynomial (j.val:Rat) ≤
        r.K*saving (r.p+r.q) (r.alpha-2*r.theta) r.bound)
instance (r : Conditional) : Decidable r.valid := by unfold Conditional.valid; infer_instance

def cases400 : List Conditional := [
  ⟨400,(333/400),(173/1000),(297/250),(1819/5000),0,0,(25/1049)⟩,
  ⟨400,(333/400),(173/1000),(297/250),(1819/5000),1,0,(187/2000)⟩,
  ⟨400,(333/400),(173/1000),(297/250),(1819/5000),1,1,(1307/10000)⟩,
  ⟨400,(333/400),(173/1000),(297/250),(1819/5000),2,0,(623/5000)⟩,
  ⟨400,(333/400),(173/1000),(297/250),(1819/5000),2,1,(863/5000)⟩,
  ⟨400,(333/400),(173/1000),(297/250),(1819/5000),3,0,(581/5000)⟩
]

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem cases400_exact : ∀ i : Fin cases400.length, (cases400.get i).valid := by decide +kernel
#print axioms cases400_exact

def cases350 : List Conditional := [
  ⟨350,(437/525),(189/1000),(8443/7000),(897/2500),0,0,(75/3013)⟩,
  ⟨350,(437/525),(189/1000),(8443/7000),(897/2500),1,0,(201/2000)⟩,
  ⟨350,(437/525),(189/1000),(8443/7000),(897/2500),1,1,(707/5000)⟩,
  ⟨350,(437/525),(189/1000),(8443/7000),(897/2500),2,0,(17/125)⟩,
  ⟨350,(437/525),(189/1000),(8443/7000),(897/2500),2,1,(118/625)⟩,
  ⟨350,(437/525),(189/1000),(8443/7000),(897/2500),3,0,(329/2500)⟩
]

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem cases350_exact : ∀ i : Fin cases350.length, (cases350.get i).valid := by decide +kernel
#print axioms cases350_exact

def cases300 : List Conditional := [
  ⟨300,(749/900),(21/100),(123/100),(441/1250),0,0,(75/2849)⟩,
  ⟨300,(749/900),(21/100),(123/100),(441/1250),1,0,(1097/10000)⟩,
  ⟨300,(749/900),(21/100),(123/100),(441/1250),1,1,(97/625)⟩,
  ⟨300,(749/900),(21/100),(123/100),(441/1250),2,0,(377/2500)⟩,
  ⟨300,(749/900),(21/100),(123/100),(441/1250),2,1,(2099/10000)⟩,
  ⟨300,(749/900),(21/100),(123/100),(441/1250),3,0,(1517/10000)⟩
]

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem cases300_exact : ∀ i : Fin cases300.length, (cases300.get i).valid := by decide +kernel
#print axioms cases300_exact

def cases250 : List Conditional := [
  ⟨250,(104/125),(239/1000),(1263/1000),(1723/5000),0,0,(10/357)⟩,
  ⟨250,(104/125),(239/1000),(1263/1000),(1723/5000),1,0,(1219/10000)⟩,
  ⟨250,(104/125),(239/1000),(1263/1000),(1723/5000),1,1,(1737/10000)⟩,
  ⟨250,(104/125),(239/1000),(1263/1000),(1723/5000),2,0,(1709/10000)⟩,
  ⟨250,(104/125),(239/1000),(1263/1000),(1723/5000),2,1,(477/2000)⟩,
  ⟨250,(104/125),(239/1000),(1263/1000),(1723/5000),3,0,(449/2500)⟩
]

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem cases250_exact : ∀ i : Fin cases250.length, (cases250.get i).valid := by decide +kernel
#print axioms cases250_exact

#print axioms convex_saving
#print axioms saving_lipschitz

end
end ConvexConcentration91


namespace ConvexConcentration91
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 10000

/-- Exact rational bootstrap valid at every scale k >= 200. -/
def rows200 : List Row := [
  ⟨(200),(499/600),(1),(2),5,(17299/50000),(12641/1000),(1493/2000),5,(47933/3000)⟩,
  ⟨(200),(499/600),(1493/2000),(3793/2000),5,(8219/25000),(6113/500),(647/1000),5,(89713/6000)⟩,
  ⟨(200),(499/600),(647/1000),(1797/1000),5,(31221/100000),(11827/1000),(603/1000),5,(10691/750)⟩,
  ⟨(200),(499/600),(603/1000),(1753/1000),4,(4509/12500),(4037/500),(5807/10000),4,(31109/3000)⟩,
  ⟨(200),(499/600),(5807/10000),(16807/10000),4,(8657/25000),(7871/1000),(1251/2500),4,(301493/30000)⟩,
  ⟨(200),(499/600),(1251/2500),(4001/2500),4,(16513/50000),(188/25),(179/400),4,(35467/3750)⟩,
  ⟨(200),(499/600),(179/400),(619/400),4,(3197/10000),(1453/200),(171/400),4,(10853/1200)⟩,
  ⟨(200),(499/600),(171/400),(611/400),4,(32031/100000),(887/125),(2109/5000),3,(52891/6000)⟩,
  ⟨(200),(499/600),(2109/5000),(7409/5000),4,(32319/100000),(1671/250),(2053/5000),3,(125191/15000)⟩,
  ⟨(200),(499/600),(2053/5000),(7353/5000),4,(32397/100000),(3291/500),(509/1250),3,(123157/15000)⟩,
  ⟨(200),(499/600),(509/1250),(917/625),4,(32431/100000),(6549/1000),(2031/5000),3,(122509/15000)⟩,
  ⟨(200),(499/600),(2031/5000),(7331/5000),4,(32437/100000),(327/50),(4059/10000),3,(122329/15000)⟩
]

theorem table200_exact : connected rows200 := by decide +kernel

/-- Positivity needed when maximizing the HH correction over w <= p*q. -/
def Row.hhCap (r : Row) : Rat :=
  min (r.tau-r.alpha) (r.tau/2)+min (2*r.mu/(r.H:Rat)) (r.alpha-2*r.theta)
def capsValid (rs : List Row) : Prop :=
  ∀ i : Fin rs.length, 0 ≤ (rs.get i).hhCap
instance (rs : List Row) : Decidable (capsValid rs) := by unfold capsValid; infer_instance

theorem all_caps_nonnegative : capsValid rows200 ∧ capsValid rows250 ∧ capsValid rows300 ∧
    capsValid rows350 ∧ capsValid rows400 ∧ capsValid rows500 := by decide +kernel

/-- Nonvacuous initial and terminal values of the twelve-row k>=200 bootstrap. -/
theorem endpoints200 :
    rows200.length=12 ∧ (rows200[0]!).K=200 ∧ (rows200[0]!).mu=1 ∧
    (rows200[0]!).tau=2 ∧ (rows200[11]!).nextMu=4059/10000 ∧
    (rows200[11]!).nextMu≤203/500 ∧ (rows200[11]!).J=3 ∧
    1+(rows200[11]!).nextMu+
      ((rows200[11]!).J:Rat)*(((rows200[11]!).J:Rat)+1)/(rows200[11]!).K≤733/500 := by
  decide +kernel

theorem endpoints250 :
    rows250.length=8 ∧ (rows250[0]!).K=250 ∧ (rows250[0]!).mu=1 ∧
    (rows250[0]!).tau=2 ∧ (rows250[7]!).nextMu=2387/10000 ∧
    (rows250[7]!).nextMu≤239/1000 ∧ (rows250[7]!).J=2 ∧
    1+(rows250[7]!).nextMu+
      ((rows250[7]!).J:Rat)*(((rows250[7]!).J:Rat)+1)/(rows250[7]!).K≤1263/1000 := by
  decide +kernel

theorem cases250_initial_budget : ∀ i : Fin cases250.length,
    (cases250.get i).K=250 ∧ (cases250.get i).mu=239/1000 ∧
    (cases250.get i).tau=1263/1000 := by decide +kernel

#print axioms table200_exact
#print axioms all_caps_nonnegative
#print axioms endpoints200
#print axioms endpoints250
#print axioms cases250_initial_budget
end
end ConvexConcentration91


namespace ConvexConcentration91
noncomputable section

set_option maxHeartbeats 0
set_option maxRecDepth 10000

/-- Nonnegative saving on the graph-relevant domain. -/
theorem saving_nonneg (H d z : Rat)
    (hH : 0 ≤ H) (hd : 0 ≤ d) (hz : 0 ≤ z) :
    0 ≤ saving H d z := by
  have hHd := Rat.mul_nonneg hH hd
  unfold saving
  split
  next _ => exact square_nonneg z
  next hlarge =>
    have hfactor : 0 ≤ z-H*d/4 := by grind
    have hp := Rat.mul_nonneg hHd hfactor
    have hid : H*d*z-H*H*d*d/4 = H*d*(z-H*d/4) := by grind
    grind

/-- Strict monotonicity survives the change from the quadratic to linear branch. -/
theorem saving_strict_mono (H d x y : Rat)
    (hH : 0 < H) (hd : 0 < d) (hx : 0 ≤ x) (hxy : x < y) :
    saving H d x < saving H d y := by
  have hHd := Rat.mul_pos hH hd
  by_cases hy : 2*y ≤ H*d
  · have hxsmall : 2*x ≤ H*d := by grind
    have hp := Rat.mul_pos (show 0 < y-x by grind) (show 0 < y+x by grind)
    have hid : (y-x)*(y+x)=y*y-x*x := by grind
    simp only [saving, hy, hxsmall, ite_true]
    grind
  · by_cases hxsmall : 2*x ≤ H*d
    · have hp := Rat.mul_pos hHd (show 0 < y-H*d/2 by grind)
      have hq := Rat.mul_nonneg (show 0 ≤ H*d/2-x by grind)
        (show 0 ≤ H*d/2+x by grind)
      have hid : H*d*y-H*H*d*d/4-x*x =
          H*d*(y-H*d/2)+(H*d/2-x)*(H*d/2+x) := by grind
      simp only [saving, hy, hxsmall, ite_false, ite_true]
      grind
    · have hp := Rat.mul_pos hHd (show 0 < y-x by grind)
      have hid : (H*d*y-H*H*d*d/4)-(H*d*x-H*H*d*d/4)=H*d*(y-x) := by grind
      simp only [saving, hy, hxsmall, ite_false]
      grind

/-- Two separately valid high-high correction caps, without division by H. -/
theorem convex_hh_correction (H d z m mu q ell Q : Rat)
    (hH : 0 ≤ H) (hd : 0 ≤ d) (hz : 0 ≤ z)
    (hq : 0 ≤ q) (hm : m=z+q) (hmu : m ≤ mu)
    (hell : 0 ≤ ell) (hcauchy : (z-ell)*(z-ell) ≤ H*Q) :
    saving H d m ≤ H*(Q+d*ell)+2*mu*q ∧
    saving H d m ≤ H*(Q+d*ell)+H*d*q := by
  have hs := convex_saving H d z ell Q hell hcauchy
  have hl := saving_lipschitz H d z m mu hH hd hz (by grind) hmu
  have hmz : m-z=q := by grind
  rcases hl with ⟨hl1,hl2⟩
  rw [hmz] at hl1 hl2
  constructor <;> grind

/-- The unscaled piecewise function used in the analytic manuscript. -/
def phi (H d z : Rat) : Rat :=
  if 2*z ≤ H*d then z*z/H else d*z-H*d*d/4

theorem saving_eq_H_phi (H d z : Rat) (hH : H ≠ 0) :
    saving H d z = H*phi H d z := by
  by_cases h : 2*z ≤ H*d
  · simp only [saving,phi,h,ite_true]
    have hc := Rat.div_mul_cancel (a:=z*z) hH
    grind
  · simp only [saving,phi,h,ite_false]
    grind

/-- The minimum of the two independently proved HH correction caps. -/
theorem convex_hh_min (H d z m mu q ell Q : Rat)
    (hH : 0 ≤ H) (hd : 0 ≤ d) (hz : 0 ≤ z)
    (hq : 0 ≤ q) (hm : m=z+q) (hmu : m ≤ mu)
    (hell : 0 ≤ ell) (hcauchy : (z-ell)*(z-ell) ≤ H*Q) :
    saving H d m ≤ H*(Q+d*ell)+q*min (2*mu) (H*d) := by
  have hc := convex_hh_correction H d z m mu q ell Q hH hd hz hq hm hmu hell hcauchy
  rcases hc with ⟨hc1,hc2⟩
  rw [Rat.min_def]
  split <;> grind

theorem scaled_min_cap (H d mu : Rat) (hH : 0 < H) :
    H*min (2*mu/H) d = min (2*mu) (H*d) := by
  have hc : H*(2*mu/H)=2*mu := by
    have hh := Rat.div_mul_cancel (a:=2*mu) (show H≠0 by grind)
    grind
  by_cases h : 2*mu/H ≤ d
  · have hp := Rat.mul_nonneg (Rat.le_of_lt hH) (show 0 ≤ d-2*mu/H by grind)
    have hs : 2*mu ≤ H*d := by grind
    simp only [Rat.min_def,h,hs,ite_true]
    exact hc
  · have hp := Rat.mul_pos hH (show 0 < 2*mu/H-d by grind)
    have hs : ¬2*mu ≤ H*d := by grind
    simp only [Rat.min_def,h,hs,ite_false]

/-- Exact unscaled graph-relevant saving with the capped high-high correction.
This is the algebraic inequality whose cap appears in Row.charge. -/
theorem phi_hh_correction (H d z m mu q ell Q : Rat)
    (hH : 0 < H) (hd : 0 ≤ d) (hz : 0 ≤ z)
    (hq : 0 ≤ q) (hm : m=z+q) (hmu : m ≤ mu)
    (hell : 0 ≤ ell) (hcauchy : (z-ell)*(z-ell) ≤ H*Q) :
    phi H d m ≤ Q+d*ell+q*min (2*mu/H) d := by
  have hc := convex_hh_min H d z m mu q ell Q
    (Rat.le_of_lt hH) hd hz hq hm hmu hell hcauchy
  rw [saving_eq_H_phi H d m (by grind), ← scaled_min_cap H d mu hH] at hc
  have he : H*(Q+d*ell)+q*(H*min (2*mu/H) d) =
      H*(Q+d*ell+q*min (2*mu/H) d) := by grind
  rw [he] at hc
  by_cases h : phi H d m ≤ Q+d*ell+q*min (2*mu/H) d
  · exact h
  · have hp := Rat.mul_pos hH
      (show 0 < phi H d m-(Q+d*ell+q*min (2*mu/H) d) by grind)
    have hid : H*(phi H d m-(Q+d*ell+q*min (2*mu/H) d)) =
      H*phi H d m-H*(Q+d*ell+q*min (2*mu/H) d) := by grind
    grind

/-- A concave quadratic is decreasing beyond a point with nonpositive slope. -/
theorem quadratic_tail (A B C t x : Rat)
    (hA : 0 ≤ A) (htx : t ≤ x) (hslope : B ≤ 2*A*t) :
    C+B*x-A*x*x ≤ C+B*t-A*t*t := by
  have hdx : 0 ≤ x-t := by grind
  have ha := Rat.mul_nonneg hA hdx
  have hfactor : 0 ≤ A*(x+t)-B := by grind
  have hp := Rat.mul_nonneg hdx hfactor
  have hid : (C+B*t-A*t*t)-(C+B*x-A*x*x) =
      (x-t)*(A*(x+t)-B) := by grind
  grind

/-- A valid finite row rules out all larger offsets and improves the normalized
missing-pair bound. The graph-to-scalar inequality is an explicit hypothesis. -/
theorem convex_row_step (r : Row) (hv : r.valid)
    (k y : Rat) (j : Nat) (hk : r.K ≤ k) (hy : 0 ≤ y)
    (hbound : k*saving r.H (r.alpha-2*r.theta) y ≤
      (r.H:Rat)*r.polynomial (j:Rat)) :
    j ≤ r.J ∧ y ≤ r.nextMu := by
  rcases hv with ⟨hK,hH,hmup,htheta,_,_,hd,_,hF,hneg,hslope,hthreshold⟩
  have hkpos : 0 < k := by grind
  have hHpos : (0:Rat) < (r.H:Rat) := by exact_mod_cast hH
  have hHnon : (0:Rat) ≤ (r.H:Rat) := Rat.le_of_lt hHpos
  have halpha : 0 ≤ r.alpha := by grind
  have hsave := saving_nonneg r.H (r.alpha-2*r.theta) y hHnon (Rat.le_of_lt hd) hy
  have hksave := Rat.mul_nonneg (Rat.le_of_lt hkpos) hsave
  have hj : j ≤ r.J := by
    by_cases hj : j ≤ r.J
    · exact hj
    · have hJ : r.J+1 ≤ j := by omega
      have hjrat : (r.J:Rat)+1 ≤ (j:Rat) := by
        simpa using Rat.natCast_le_natCast.mpr hJ
      have htail := quadratic_tail r.alpha (r.mu+r.tau-r.alpha) (1+r.C+r.mu)
        ((r.J:Rat)+1) (j:Rat) halpha hjrat hslope
      have hle : r.polynomial (j:Rat) ≤ r.polynomial ((r.J:Rat)+1) := by
        simpa [Row.polynomial,Rat.mul_comm] using htail
      have hprod := Rat.mul_pos hHpos (show 0 < -r.polynomial (j:Rat) by grind)
      have hid : (r.H:Rat)*(-r.polynomial (j:Rat)) = -((r.H:Rat)*r.polynomial (j:Rat)) := by grind
      grind
  refine ⟨hj, ?_⟩
  have hfinite := hF ⟨j, by omega⟩
  have hpoly : r.polynomial (j:Rat) ≤ r.Fmax := hfinite
  have hsaveNext := saving_nonneg r.H (r.alpha-2*r.theta) r.nextMu
    hHnon (Rat.le_of_lt hd) (Rat.le_of_lt hmup)
  have h1 := Rat.mul_nonneg hHnon (show 0 ≤ r.Fmax-r.polynomial (j:Rat) by grind)
  have h2 := Rat.mul_nonneg (show 0 ≤ k-r.K by grind) hsaveNext
  have htotal : k*saving r.H (r.alpha-2*r.theta) y ≤
      k*saving r.H (r.alpha-2*r.theta) r.nextMu := by grind
  by_cases hle : y ≤ r.nextMu
  · exact hle
  · have hstrict := saving_strict_mono r.H (r.alpha-2*r.theta) r.nextMu y
      hHpos hd (Rat.le_of_lt hmup) (by grind)
    have hp := Rat.mul_pos hkpos (show 0 <
      saving r.H (r.alpha-2*r.theta) y-saving r.H (r.alpha-2*r.theta) r.nextMu by grind)
    have hid : k*(saving r.H (r.alpha-2*r.theta) y-saving r.H (r.alpha-2*r.theta) r.nextMu) =
      k*saving r.H (r.alpha-2*r.theta) y-k*saving r.H (r.alpha-2*r.theta) r.nextMu := by grind
    grind

/-- The same row conclusion for an unnormalized missing-pair count m=k*y. -/
theorem convex_count_step (r : Row) (hv : r.valid)
    (k y m : Rat) (j : Nat) (hk : r.K ≤ k) (hy : 0 ≤ y)
    (hm : m=k*y)
    (hbound : k*saving r.H (r.alpha-2*r.theta) y ≤
      (r.H:Rat)*r.polynomial (j:Rat)) :
    j ≤ r.J ∧ m ≤ r.nextMu*k := by
  have hrow := convex_row_step r hv k y j hk hy hbound
  have hK : 0 < r.K := hv.1
  have hp := Rat.mul_nonneg (show 0 ≤ k by grind)
    (show 0 ≤ r.nextMu-y by grind)
  grind

/-- Sound conversion of the exact edge-count identity to the next row's
normalized edge budget, uniformly over k >= K. -/
theorem edge_budget_step (K k y mu t : Rat) (j J : Nat)
    (hK : 0 < K) (hk : K ≤ k) (hy : y ≤ mu) (hj : j ≤ J)
    (ht : k*t=k*(1+y)+(j:Rat)*((j:Rat)+1)) :
    t ≤ 1+mu+(J:Rat)*((J:Rat)+1)/K := by
  have hkpos : 0 < k := by grind
  have hJ0 : (0:Rat) ≤ (J:Rat) := by exact_mod_cast Nat.zero_le J
  have hJP := Rat.mul_nonneg hJ0 (show (0:Rat) ≤ (J:Rat)+1 by grind)
  have hcancel : K*((J:Rat)*((J:Rat)+1)/K)=(J:Rat)*((J:Rat)+1) := by
    have hh := Rat.div_mul_cancel (a:=(J:Rat)*((J:Rat)+1)) (show K≠0 by grind)
    grind
  have hratio : (0:Rat) ≤ (J:Rat)*((J:Rat)+1)/K := by
    by_cases h : (0:Rat) ≤ (J:Rat)*((J:Rat)+1)/K
    · exact h
    · have hp := Rat.mul_pos hK (show 0 < -((J:Rat)*((J:Rat)+1)/K) by grind)
      have he : K*(-((J:Rat)*((J:Rat)+1)/K)) = -(K*((J:Rat)*((J:Rat)+1)/K)) := by grind
      grind
  have hprod : (j:Rat)*((j:Rat)+1) ≤ (J:Rat)*((J:Rat)+1) := by
    have hn := Nat.mul_le_mul hj (Nat.add_le_add_right hj 1)
    exact_mod_cast hn
  have h1 := Rat.mul_nonneg (show 0 ≤ k-K by grind) hratio
  have h2 := Rat.mul_nonneg (Rat.le_of_lt hkpos) (show 0 ≤ mu-y by grind)
  have he : k*((1+mu+(J:Rat)*((J:Rat)+1)/K)-t) =
      k*(mu-y)+(k-K)*((J:Rat)*((J:Rat)+1)/K)+
      ((J:Rat)*((J:Rat)+1)-(j:Rat)*((j:Rat)+1)) := by grind
  have hnon : 0 ≤ k*((1+mu+(J:Rat)*((J:Rat)+1)/K)-t) := by grind
  by_cases h : t ≤ 1+mu+(J:Rat)*((J:Rat)+1)/K
  · exact h
  · have hp := Rat.mul_pos hkpos
      (show 0 < t-(1+mu+(J:Rat)*((J:Rat)+1)/K) by grind)
    have hh : k*(t-(1+mu+(J:Rat)*((J:Rat)+1)/K)) =
        -(k*((1+mu+(J:Rat)*((J:Rat)+1)/K)-t)) := by grind
    grind

theorem row_connection_step (r s : Row) (hv : r.valid)
    (k y t : Rat) (j : Nat) (hk : r.K ≤ k)
    (hy : y ≤ r.nextMu) (hj : j ≤ r.J) (htold : t ≤ r.tau)
    (ht : k*t=k*(1+y)+(j:Rat)*((j:Rat)+1))
    (hconn : min r.tau (1+r.nextMu+(r.J:Rat)*((r.J:Rat)+1)/r.K) ≤ s.tau) :
    t ≤ s.tau := by
  have hnew := edge_budget_step r.K k y r.nextMu t j r.J hv.1 hk hy hj ht
  rw [Rat.min_def] at hconn
  split at hconn <;> grind

/-- A tabulated convex threshold is valid at every larger scale. -/
theorem saving_threshold (H d K k y bound F : Rat)
    (hH : 0 < H) (hd : 0 < d) (hK : 0 < K) (hk : K ≤ k)
    (_hy : 0 ≤ y) (hb : 0 ≤ bound)
    (hin : k*saving H d y ≤ H*F)
    (hout : H*F ≤ K*saving H d bound) : y ≤ bound := by
  have hkpos : 0 < k := by grind
  have hs := saving_nonneg H d bound (Rat.le_of_lt hH) (Rat.le_of_lt hd) hb
  have hp := Rat.mul_nonneg (show 0 ≤ k-K by grind) hs
  have htotal : k*saving H d y ≤ k*saving H d bound := by grind
  by_cases h : y ≤ bound
  · exact h
  · have hstrict := saving_strict_mono H d bound y hH hd hb (by grind)
    have hmul := Rat.mul_pos hkpos (show 0 < saving H d y-saving H d bound by grind)
    have he : k*(saving H d y-saving H d bound)=k*saving H d y-k*saving H d bound := by grind
    grind

/-- Sound application of every actual-high-count conditional row, including
the distinct all-low case H=0. -/
theorem conditional_step (r : Conditional) (hv : r.valid)
    (k y : Rat) (j : Nat) (hk : r.K ≤ k) (hy : 0 ≤ y) (hj : j ≤ 2)
    (hin : if r.p+r.q=0 then
        k*(r.alpha-2*r.theta)*y ≤ r.polynomial (j:Rat)
      else
        k*saving (r.p+r.q) (r.alpha-2*r.theta) y ≤
          ((r.p+r.q:Nat):Rat)*r.polynomial (j:Rat)) :
    y ≤ r.bound := by
  rcases hv with ⟨_,_,hK,hb,_,_,hd,hfinite⟩
  have hf := hfinite ⟨j,by omega⟩
  have hkpos : 0 < k := by grind
  by_cases hz : r.p+r.q=0
  · simp only [hz,ite_true] at hin hf
    have hp := Rat.mul_nonneg (show 0 ≤ k-r.K by grind)
      (Rat.mul_nonneg (Rat.le_of_lt hd) (Rat.le_of_lt hb))
    have htotal : k*(r.alpha-2*r.theta)*y ≤ k*(r.alpha-2*r.theta)*r.bound := by grind
    by_cases h : y ≤ r.bound
    · exact h
    · have hmul := Rat.mul_pos (Rat.mul_pos hkpos hd) (show 0 < y-r.bound by grind)
      have he : (k*(r.alpha-2*r.theta))*(y-r.bound) =
          k*(r.alpha-2*r.theta)*y-k*(r.alpha-2*r.theta)*r.bound := by grind
      grind
  · simp only [hz,ite_false] at hin hf
    have hHnat : 0 < r.p+r.q := by omega
    have hH : (0:Rat) < ((r.p+r.q:Nat):Rat) := by exact_mod_cast hHnat
    exact saving_threshold ((r.p+r.q:Nat):Rat) (r.alpha-2*r.theta) r.K k y r.bound
      (r.polynomial (j:Rat)) hH hd hK hk hy (Rat.le_of_lt hb)
      (by simpa using hin) (by simpa using hf)

/-- Every unordered high-count profile at total at most three is represented. -/
theorem cases250_complete : ∀ p q : Fin 4, q.val ≤ p.val → p.val+q.val ≤ 3 →
    ∃ i : Fin cases250.length, (cases250.get i).p=p.val ∧ (cases250.get i).q=q.val := by
  decide +kernel

theorem cases300_complete : ∀ p q : Fin 4, q.val ≤ p.val → p.val+q.val ≤ 3 →
    ∃ i : Fin cases300.length, (cases300.get i).p=p.val ∧ (cases300.get i).q=q.val := by
  decide +kernel

#print axioms saving_nonneg
#print axioms saving_strict_mono
#print axioms convex_hh_correction
#print axioms saving_eq_H_phi
#print axioms convex_hh_min
#print axioms scaled_min_cap
#print axioms phi_hh_correction
#print axioms quadratic_tail
#print axioms convex_row_step
#print axioms convex_count_step
#print axioms edge_budget_step
#print axioms row_connection_step
#print axioms saving_threshold
#print axioms conditional_step
#print axioms cases250_complete
#print axioms cases300_complete

end
end ConvexConcentration91
