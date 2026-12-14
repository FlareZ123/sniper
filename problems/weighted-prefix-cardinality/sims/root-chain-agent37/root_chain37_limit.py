"""Exact checks for the two-orientation limitation of root-chain certificates."""
from root_chain37 import *

def spine(t):
    return {'a'*i+'b' for i in range(1,t)} | {'b'*i+'a' for i in range(1,t)}

def is_prefix(C):
    return all(not y.startswith(x) for x in C for y in C if x!=y)

def limit_family(M,h):
    return sorted(spine(M) | {c+'a'*M for c in spine(h)})

def run_limit():
    p=Q(2,3);q=1-p; rows=[]
    params={(M,h) for M in range(3,13) for h in range(2,M)}
    params|={(M,M//2) for M in range(13,33)}
    for M,h in sorted(params):
        C=limit_family(M,h); K=M+h
        R,N,delta,term,hor,weighted=certificates(C,p)
        assert R=={'a'*M}
        assert len(C)==2*(M+h-2)
        assert max(map(len,C))==K
        assert delta==p**(M+h)+p**M*q**h+q**M
        P=spine(M)|{'a'*M+c for c in spine(h)}
        assert is_prefix(P) and len(P)==len(C)
        signature=lambda D:sorted((len(c),c.count('a'),c.count('b')) for c in D)
        assert signature(C)==signature(P)
        for i in range(1,M):
            assert N['a'*i+'b']==({0,M} if i<h else {0})
            assert N['b'*i+'a']==({1,M+1} if i<h else {1})
        fs=1-p**h-q**h
        fwd_gap_bound=fs*p**(M-h)+(p**h-p**M)+(q**h-q**M)/p
        fwd_horizon_bound=fs*(p**(M-h)+p**M)/2+p**h+q**h-p**M-q**M
        fwd_term_bound=p**h+q**h-p**M-q**M+p**M*fs
        assert max(weighted)/p**K<=fwd_gap_bound
        assert hor/p**K==fwd_horizon_bound
        assert term/p**K==fwd_term_bound
        D=[c[::-1] for c in C]
        RR,NN,dd,tt,hh,ww=certificates(D,p)
        base={c[::-1] for c in spine(M)}
        for c in base:
            assert set(range(1,M))<=NN[c]
            assert gap(D,NN[c],p,True)<=p**(2*M+1)
        rev_gap_bound=(M*q-q**M)*p**(M-h+1)+p**M*(h*q-q**h)
        rev_horizon_bound=(M*q-q**M)/(M-1)*p**(M-h+1)+p**M
        rev_term_bound=q*p**(M-1)+q*p**(M+h-1)
        assert max(ww)/p**K<=rev_gap_bound
        assert hh/p**K<=rev_horizon_bound
        assert tt/p**K<=rev_term_bound
        if h==M//2:
            rows.append({'M':M,'h':h,'n':len(C),'K':K,
              'actual_deficit_over_pK':str(delta/p**K),
              'forward_uniform_rho_upper':str(fwd_gap_bound),
              'reverse_uniform_rho_upper':str(rev_gap_bound),
              'forward_uniform_rho_upper_decimal':float(fwd_gap_bound),
              'reverse_uniform_rho_upper_decimal':float(rev_gap_bound)})
    print(json.dumps({'status':'PASS','parameter_pairs':len(params),
      'oriented_codes':2*len(params),'exact_certificate_inequalities':10*len(params),
      'families':rows},indent=2))

if __name__=='__main__':run_limit()
