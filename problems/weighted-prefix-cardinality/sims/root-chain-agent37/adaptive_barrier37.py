"""Exact all-mixed forward barrier to the adaptive root-chain certificate."""
from root_chain37 import *

def build(M,h):
    B={'a'*i+'b' for i in range(1,h)}
    B|={'b'+'a'*i+'b' for i in range(1,h)}
    B|={'b'*j+'a' for j in range(2,h+1)}
    Qc={'a'*i+'b' for i in range(h,M)}
    Qc|={'b'+'a'*s+'b' for s in range(M,M+h+1)}
    C=B|{c+'a'*M for c in B}|Qc
    return sorted(C),B,Qc

def run():
    p=Q(2,3);q=1-p;rows=[]
    for h in range(2,13):
        M=3*h;K=M+h+2;C,B,Qc=build(M,h)
        assert len(C)==M+6*h-5 and max(map(len,C))==K
        assert all('a' in c and 'b' in c for c in C)
        assert sp(C)=={'a'*M}
        N,W=forbidden_certificates(C,p)
        assert forbidden_gaps(C)==set(range(h))|set(range(M,M+h+1))
        for c in B:
            j=parts(c)[1]
            assert N[c]==N[c+'a'*M]=={j,j+M}
            assert gap_forbidden(C,N[c],p)==p**(2*M+j)
        for c in Qc:
            assert N[c]=={0}
            assert gap_forbidden(C,N[c],p)==p**(K-1)
        S=1-(1+q)*p**h-q**(h+1)
        T=p**h-p**M+q*p**M*(1-p**(h+1))
        assert sum((mu(c,p) for c in B),Q(0))==S
        assert sum((mu(c,p) for c in Qc),Q(0))==T
        U=S+T;delta=1-S*(1+p**M)-T
        assert prefix_union(C,p)==U
        exact=S*p**(2*M)+T*p**(K-1)
        assert all(w==exact for w in W)
        # Reversal is evaluated only as a boundary on the claim, not asserted bad.
        rev=[c[::-1] for c in C]
        RN,RW=forbidden_certificates(rev,p)
        ru=prefix_union(rev,p)
        rows.append({'h':h,'M':M,'K':K,'n':len(C),'source_mass':str(1-delta),
          'forward_normalized_certificate_over_pK':str(exact/(U*p**K)),
          'forward_n_times_ratio':float(len(C)*exact/(U*p**K)),
          'deficit_over_q_pH':float(delta/(q*p**h)),
          'reverse_best_sampled_normalized_over_pK':float(max(RW)/(ru*p**K))})
    print(json.dumps({'status':'PASS','parameter_pairs':len(rows),
      'families':rows},indent=2))

if __name__=='__main__':run()
