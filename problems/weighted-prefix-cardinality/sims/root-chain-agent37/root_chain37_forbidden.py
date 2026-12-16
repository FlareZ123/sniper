"""Exact diagnostics for missing-factor adaptive first-b root certificates."""
from root_chain37 import *
from root_chain37_limit import limit_family,spine

def run_forbidden():
    W=[''.join(t) for k in range(1,5) for t in product('ab',repeat=k) if 'b' in t]
    test=[]
    for n in range(1,4):
        for C in combinations(W,n):
            if sp(C) is not None:test.append(C)
    rng=random.Random(370062)
    for _ in range(300):
        C=set()
        for _ in range(12):
            k=rng.randrange(2,10)
            c=''.join(rng.choice('ab') for _ in range(k))
            if 'b' in c and sp(C|{c}) is not None:C.add(c)
        if C:test.append(tuple(sorted(C)))
    count=0; strict=0; minimum=None; sample=None
    p=Q(2,3)
    for C0 in test:
      for C in (C0,tuple(c[::-1] for c in C0)):
        count+=1
        for bias in (Q(1,3),Q(1,2),Q(2,3)):
            N,B=forbidden_certificates(C,bias)
        if any(gap_forbidden(C,N[c],p)>gap(C,N[c],p,True) for c in C):strict+=1
        ratio=len(C)*max(B)/(prefix_union(C,p)*p**max(map(len,C)))
        if minimum is None or ratio<minimum:minimum=ratio;sample=C
    fam=[]
    for M in range(4,33):
        h=M//2;C=limit_family(M,h);K=M+h
        N,B=forbidden_certificates(C,p)
        contribution=sum((mu('a'*i+'b',p)*gap_forbidden(C,N['a'*i+'b'],p) for i in range(h,M)),Q(0))
        assert contribution==(p**h-p**M)*p**M
        assert min(B)>=contribution
        fam.append({'M':M,'h':h,'unselected_a_chain_normalized':str(contribution/p**K),
                    'smallest_tested_certificate_normalized':str(min(B)/p**K)})
    print(json.dumps({'status':'PASS','oriented_codes':count,'exact_rational_inequalities':9*count,
      'strict_improvement_instances':strict,'smallest_sampled_n_normalized_certificate_over_pK':str(minimum),
      'smallest_sampled_dictionary':list(sample),'families':fam},indent=2))

if __name__=='__main__':run_forbidden()
