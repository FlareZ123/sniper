#!/usr/bin/env python3
"""Generate a standalone Lean certificate from the exact integer data."""
import collections,sys
from pathlib import Path
from check_roots210_weights59 import FARKAS,linear_rows,dot,POW,rot,candidate,N,P,Q,L,U

def matrices_and_jobs():
    cols=list(zip(*linear_rows()));coefs=[tuple(dot(y,c) for c in cols) for y in FARKAS]
    jobs=[collections.defaultdict(int) for _ in FARKAS]
    for m in range(3,N-1,2):
        C=candidate(N,m)
        for j in range(N):
            if j in C or (j==69 and m>=141):continue
            k=next(k for k,(y,d) in enumerate(zip(FARKAS,coefs)) if m*y[-1]>sum(d[i] for i in C if i<j)+d[j]+sum(max(0,d[i])for i in range(j+1,N)))
            jobs[k][m]|=1<<j
    for k,(y,d) in enumerate(zip(FARKAS,coefs)):
        T=[tuple(sum(y[12*(a-1)+2*(b-1)+z]*((x==a)-(x==0))*((v==b)-(v==0)) for a in range(1,P) for b in range(1,Q)) for z in range(2)) for x in range(P) for v in range(Q)]
        assert all(d[i]==y[-1]+dot(T[(i%35%5)*7+i%35%7],rot(POW[i//35],5*(i%35))) for i in range(N))
        yield T,y[-1],d,jobs[k]

def generate(core):
    base=Path(core).read_text().rsplit('end Roots210Matrix59',1)[0]
    out=[base,'\nset_option maxRecDepth 100000\nset_option maxHeartbeats 0\n']
    for k,(T,w,d,jobs) in enumerate(matrices_and_jobs()):
        out.append(f'def t{k} : Array Z2 := #['+','.join(f'({a},{b})'for a,b in T)+']\n')
        out.append(f'def d{k} : Array Int := #['+','.join(map(str,d))+']\n')
        out.append(f'def cert{k} : Cert := ⟨fun a b => t{k}[a*7+b]!, {w}, fun i => d{k}[i]!, ['+','.join(f'({m},{mask})'for m,mask in sorted(jobs.items()))+']⟩\n')
        out.append(f'theorem check_{k} : checkCert cert{k} = true := by decide +kernel\n')
    out.append('def certs : List Cert := ['+','.join(f'cert{k}' for k in range(len(FARKAS)))+']\n')
    out.append('theorem all_certs_checked : certs.all checkCert = true := by\n  simp only [certs, List.all_cons, List.all_nil, Bool.true_and, '+', '.join(f'check_{k}' for k in range(len(FARKAS)))+']\n')
    for m in range(3,N-1,2):out.append(f'theorem cov_{m} : checkCoverage certs {m} = true := by decide +kernel\n')
    out.append('def weights : List Nat := (List.range 103).map (fun k => 2*k+3)\n')
    out.append('theorem weights_literal : weights = ['+','.join(map(str,range(3,N-1,2)))+'] := by decide\n')
    out.append('theorem all_coverage : weights.all (checkCoverage certs) = true := by\n  rw [weights_literal]\n  simp only [List.all_cons,List.all_nil,Bool.true_and,'+', '.join(f'cov_{m}'for m in range(3,N-1,2))+']\n')
    out.append('''theorem first_difference_excluded (m j : Nat) (hm : 3≤m ∧ m≤207 ∧ m%2=1)
    (hj : j<210) (hr : required m j=true) (x : Nat → Int) (hX : additive x)
    (hM : sumN 210 x = (m : Int)) (bits : ∀ i<210, 0≤x i ∧ x i≤1)
    (pref : ∀ i<j, x i=cbit m i) (here : x j=1) : False := by
  have hw : m∈weights := by
    apply List.mem_map.mpr
    exact ⟨(m-3)/2,List.mem_range.mpr (by omega),by omega⟩
  exact covered_exclusion certs all_certs_checked m j (List.all_eq_true.mp all_coverage m hw) hj hr x hX hM bits pref here

#print axioms lin_identity
#print axioms exact_certificate_excludes
#print axioms scan_sound
#print axioms checkCert_sound
#print axioms all_certs_checked
#print axioms all_coverage
#print axioms first_difference_excluded

end Roots210Matrix59
''')
    return ''.join(out)

if __name__=='__main__':
    core=sys.argv[1] if len(sys.argv)>1 else 'Roots210Matrix59.lean'
    output=sys.argv[2] if len(sys.argv)>2 else 'Roots210Full59.lean'
    Path(output).write_text(generate(core))
