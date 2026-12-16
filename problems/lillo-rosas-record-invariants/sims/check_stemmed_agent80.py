from check_bonsai_agent80 import *

def stemmed(s,p):
    t=spider(p)
    for _ in range(s-1): t=(t,)
    return t

if __name__=='__main__':
    import sys
    limit=int(sys.argv[1]) if len(sys.argv)>1 else 15
    total=0; stem_ties=0
    for n in range(1,limit+1):
        seen={signature(path(n),n): (n,())}
        for s in range(1,n-1):
            for p in parts(n-s):
                if len(p)<2:continue
                sig=signature(stemmed(s,p),n)
                assert sig not in seen,(n,s,p,seen.get(sig))
                seen[sig]=(s,p); total+=1
        for sig,(s,p) in seen.items():
            if not p: continue
            for sig2,(s2,p2) in seen.items():
                if s2<=s or len(p2)!=len(p):continue
                diff=Counter(p);diff.subtract(p2)
                t=min(k for k,v in diff.items() if v)
                k=min(s,t+1);m=n-k
                pred= -Fraction(1,n)*(k==s)-Fraction(diff[t],m*(m+1))*(k==t+1)
                assert sig[m-1]-sig2[m-1]==pred,(n,s,p,s2,p2,m,pred,sig[m-1]-sig2[m-1])
                assert pred
                stem_ties+=k==s==t+1
    print(f'PASS {total} stemmed spiders, {stem_ties} tied first-discrepancy pairs through n={limit}')
