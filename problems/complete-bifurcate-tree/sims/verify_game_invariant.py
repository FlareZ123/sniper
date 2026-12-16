from itertools import permutations

def canon(w):
    m={}
    return tuple(m.setdefault(x,len(m)) for x in w)

def patterns(q,n):
    def rec(w,d):
        if len(w)==n: yield w; return
        for x in range(min(q,d+1)):
            yield from rec(w+(x,),max(d,x+1))
    yield from rec((),0)

def good(w,p,F):
    return not any(w[s:s+k]==w[s+k:s+2*k] for k in range(1,p+1) for s in range(len(w)-2*k+1)) and not any(canon(w[s:s+len(f)])==f for f in F for s in range(len(w)-len(f)+1))

def ins(w,i,x): return w[:i]+(x,)+w[i:]
def witness(q,p,F):
    B={w+w for k in range(1,p+1) for w in patterns(q,k)}|set(F)
    W={(canon(w[:i]+w[i+1:]),i) for w in B for i in range(len(w)) if good(w[:i]+w[i+1:],p,F)}
    total=0; allowed=0; seen=set(); dead=[]; perms=list(permutations(range(q)))
    for a,i in sorted(W):
        for b,j in sorted(W):
            if i<j or len(a)-i>len(b)-j: continue
            for perm in perms:
                c=tuple(perm[x] for x in b)
                if a[i-j:]!=c[:len(a)-i+j]: continue
                w=a+c[len(a)-i+j:]
                key=(canon(w),i)
                if key in seen: continue
                seen.add(key); total+=1
                if not good(w,p,F):continue
                allowed+=1
                if not any(good(ins(w,i,x),p,F) for x in range(q)):dead.append(key)
    print('q,p',q,p,'forbidden',len(F),'witnesses',len(W),'unique contexts',total,'admissible',allowed,'dead',len(dead))
    return dead

def rank_lower():
    F=[]
    for round_,words in enumerate([['010232'],['01232'],['0121','0123'],['010','012'],['01'],['0']],1):
        fs={canon(tuple(map(int,w))) for w in F}
        fs|={canon(w[::-1]) for w in list(fs)}
        for word in words:
            w=tuple(map(int,word)); assert good(w,2,fs)
            gaps=[i for i in range(len(w)+1) if not any(good(ins(w,i,x),2,fs) for x in range(4))]
            assert gaps,(word,fs)
            print('rank',round_,word,'gap',gaps)
        F+=words
if __name__=='__main__':
    rank_lower()
    assert not witness(5,3,set())
    assert not witness(5,4,{tuple(map(int,'0102010'))})
    w=tuple(map(int,'01023204232'));F={tuple(map(int,'0102010'))}
    assert good(w,5,F) and not any(good(ins(w,3,x),5,F) for x in range(5))
    print('p5 counterexample confirmed')
