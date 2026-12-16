"""Exact rank-chamber closure of the 140 explicit narrow-MAK laws.
Each transformation uses a fixed cut length L in {1,2,3}, and any bijection
of the 24 orders of the four boundary letters. No 24! loop is needed.
"""
from boundary_rotation32 import *

class Chambers:
    def __init__(self):
        perm4=list(permutations(range(4)));As=[];Ms=[];At={L:[] for L in (1,3)};Mt={L:[] for L in (1,3)}
        for n in (4,5,6,7,8):
            Wn=W(n);Q=words(n);j=[0,1,n-2,n-1];b=Q[:,j];Q=Q[np.all(b[:,1:]>b[:,:-1],axis=1)];assert len(Q)==factorial(n)//24
            A=[];M=[]
            for sig in perm4:
                V=Q.copy();V[:,j]=Q[:,np.array(j)[list(sig)]];r=ranks(V);A.append(Wn[r][:,P]);M.append(Wn[r,50])
            As.append(np.array(A));Ms.append(np.array(M))
            for L in (1,3):
                B=[];N=[]
                for sig in perm4:
                    idx=tuple(j[i] for i in sig[:L])+tuple(range(2,n-2))+tuple(j[i] for i in sig[L:]);r=ranks(Q[:,idx]);B.append(Wn[r][:,P]);N.append(Wn[r,50])
                At[L].append(np.array(B));Mt[L].append(np.array(N))
        self.A=A=np.concatenate(As,axis=1);self.M=np.concatenate(Ms,axis=1);self.At={L:np.concatenate(v,axis=1) for L,v in At.items()};self.Mt={L:np.concatenate(v,axis=1) for L,v in Mt.items()};self.At[2]=A;self.Mt[2]=self.M
        self.rows=[];self.maps=[];self.den=[];local=[]
        for sig in range(24):
            B=sp.Matrix(A[sig,:246,:]);rr=B.T.rref()[1];assert len(rr)==18
            cc=B[list(rr),:].rref()[1];I=B[list(rr),list(cc)].inv();dd=sp.ilcm(*[z.q for z in I]);U=dot(A[sig][:,cc],integer(I*dd));assert np.array_equal(dot(U,A[sig,list(rr)]),int(dd)*A[sig]);self.rows.append(rr);self.maps.append(U);self.den.append(int(dd));local.append(A[sig,list(rr)])
        self.local=np.array(local);assert self.den==[1]*24
    def prep(self,base,L):
        F=dot(self.At[L],base)+self.Mt[L];choices=[];lookup=[]
        for sig in range(24):
            H=F-self.M[sig,None,:];b=H[:,self.rows[sig]]
            good=np.all(dot(self.maps[sig],b.T)==self.den[sig]*H.T,axis=0);D={}
            for tau in np.flatnonzero(good):D.setdefault(tuple(b[tau]),[]).append(int(tau))
            choices.append(list(D));lookup.append(D)
        return choices,lookup,F
    @lru_cache(None)
    def merge(self,cdata,j):
        C=np.frombuffer(cdata,dtype=np.int64).reshape(-1,34);B=self.local[j];E=sp.Matrix(np.vstack([C,B]));sel=list(E.T.rref()[1]);S=E[sel,:];cols=S.rref()[1];R=S[:,list(cols)].inv();L=E[:,list(cols)]*R;dd=sp.ilcm(*[z.q for z in L]);L=integer(L*dd);SS=integer(S);assert np.array_equal(dot(L,SS),int(dd)*integer(E));D=np.eye(E.rows,dtype=np.int64)*int(dd);D[:,sel]-=L
        return sel,D[np.any(D,axis=1)],SS
    def classify(self,base,L):
        ch,lookup,F=self.prep(base,L)
        if not all(ch):return {}
        first=min(range(24),key=lambda i:(len(ch[i]),i));used={first};C=self.local[first];states=set(ch[first])
        while len(C)<34:
            best=None
            for j in range(24):
                if j in used:continue
                sel,D,B=self.merge(C.tobytes(),j);gain=len(B)-len(C)
                if not gain:continue
                oldlen=len(C);L0=D[:,:oldlen];R=D[:,oldlen:];dct={}
                for b in ch[j]:dct.setdefault(tuple(dot(R,b)),[]).append(b)
                nxt=set()
                for a in states:
                    for b in dct.get(tuple(-dot(L0,a)),[]):
                        ab=a+b;nxt.add(tuple(ab[i] for i in sel))
                if best is None or (len(nxt),-gain,j)<best[0]:best=((len(nxt),-gain,j),j,B,nxt)
            assert best is not None
            _,j,C,states=best;used.add(j)
            if not states:return {}
        I=sp.Matrix(C).inv();dd=int(sp.ilcm(*[v.q for v in I]));I=integer(I*dd);out={}
        for b in states:
            x=dot(I,b)
            if np.any(x%dd):continue
            x=x//dd;sets=[]
            for sig in range(24):
                opts=lookup[sig].get(tuple(dot(self.local[sig],x)))
                if opts is None:break
                sets.append(opts)
            if len(sets)!=24:continue
            match=matching(sets)
            if match is None:continue
            assert np.array_equal(dot(self.A,x)+self.M,F[match]);out[tuple(x)]=match
        return out

def matching(sets):
    target=[-1]*24
    def aug(i,seen):
        for j in sets[i]:
            if j in seen:continue
            seen.add(j)
            if target[j]<0 or aug(target[j],seen):target[j]=i;return True
        return False
    for i in sorted(range(24),key=lambda j:len(sets[j])):
        if not aug(i,set()):return None
    ans=[-1]*24
    for j,i in enumerate(target):ans[i]=j
    assert sorted(ans)==list(range(24)) and all(j in sets[i] for i,j in enumerate(ans))
    return ans

def verify_chambers(paths,trans=None):
    C=Chambers();counts=Counter()
    if trans is None:
        # Only the three fixed transformations that succeed in this family are needed.
        data=setup();trans=defect_data(data)
    for i,x in enumerate(paths):
        for L,t in [(1,LEFT),(2,IDENT),(3,RIGHT)]:
            T,v,B=trans[t];expected={tuple(dot(T,x)+v)} if not np.any(dot(B,np.r_[x,1])) else set()
            found=C.classify(x,L);assert set(found)==expected and set(found)<=set(paths);counts[L,len(found)]+=1
        if (i+1)%20==0:print('chambers',i+1,flush=True)
    assert counts=={(1,1):52,(1,0):88,(2,1):140,(3,1):52,(3,0):88}
    print('PASS exact 24-chamber bijections, 140 laws, no additional narrow images',dict(counts),flush=True)

if __name__=='__main__':
    data=setup();S,norm=seeds(data);trans=defect_data(data);paths=close(S,norm,trans);verify_chambers(paths,trans)
