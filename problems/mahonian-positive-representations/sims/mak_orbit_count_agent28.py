"""Independent exact macro-shell orbit cardinalities, without A7/A13 filters."""
import subprocess as sub
import tempfile
from pathlib import Path
from functools import reduce
import sympy as sp
from mak_shell_orbit_agent28 import symmetry, pins
def count(q):
    assert 0<=q<=1728
    _,_,G,*_,Y,Z=symmetry()
    L,D=G.LDLdecomposition(hermitian=False)
    assert G==L*D*L.T
    T=L.T
    W=[]
    for i in range(15):
        c=reduce(sp.ilcm,(x.q for x in T[i,:]),1)
        T[i,:]=T[i,:]*c
        W.append(D[i,i]/(c*c))
    den=reduce(sp.ilcm,(x.q for x in W),1)
    W=[int(x*den) for x in W]
    assert T.T*sp.diag(*W)*T==den*G
    assert 0<den<2**63 and all(0<w<2**63 for w in W)
    assert max(map(abs,T))<2**20
    assert all(v>=1 for v in T.diagonal())
    assert max(q*v for v in G.inv().diagonal())<54**2
    def emit(name,M):
        return 'const long long '+name+'[15][15]={'+','.join('{'+','.join(map(str,row))+'}' for row in M.tolist())+'};\n'
    s='const long long den='+str(den)+';\n'+emit('T',T)+emit('Y',Y)
    s+='const long long W[15]={'+','.join(map(str,W))+'};\n'
    s+=r'''
#include <cstdio>
#include <cstdint>
#include <cmath>
#include <cstdlib>
#include <cassert>
using I=long long; using B=__int128_t;
I y[15]={}; I all=0,fixed=0,canon=0,sh[8]={},ns=0;
int order[15]={5,6,14,13,12,11,10,9,8,7,4,3,2,1,0};
I fl(I x,I d){return x>=0?x/d:-((-x+d-1)/d);}
I ce(I x,I d){return -fl(-x,d);}
I root(B n){I r=sqrtl((long double)n);while(B(r+1)*(r+1)<=n)++r;while(B(r)*r>n)--r;return r;}
void handle(){
    ++all;I r[15]={};
    for(int i=0;i<15;i++)for(int j=0;j<15;j++)r[i]+=Y[i][j]*y[j];
    bool f=true;
    for(int i:order)if(y[i]!=r[i]){f=false;if(y[i]>r[i])return;break;}
    fixed+=f;++canon;
    I id=0;for(int j=11;j<15;++j){assert(-53<=y[j]&&y[j]<=53);id=107*id+y[j]+53;}
    ++sh[id%8];
}
void rec(int k,B rem){
    ++ns;if(k<0){if(!rem)handle();return;}
    I c=0;for(int j=k+1;j<15;j++)c+=T[k][j]*y[j];
    I r=root(rem/W[k]);
    if(k==0){
        if(B(W[k])*r*r!=rem)return;
        for(int s=1;s>=-1;s-=2){
            if(!r&&s==-1)continue;
            I d=s*r-c;if(d%T[0][0])continue;y[0]=d/T[0][0];handle();
        }
        return;
    }
    I lo=ce(-r-c,T[k][k]),hi=fl(r-c,T[k][k]);
    for(I v=lo;v<=hi;v++){y[k]=v;I a=T[k][k]*v+c;rec(k-1,rem-B(W[k])*a*a);}
}
int main(int argc,char**argv){
    I q=atoll(argv[1]);rec(14,B(q)*den);
    printf("q=%lld all=%lld fixed=%lld canonical=%lld nodes=%lld\n",q,all,fixed,canon,ns);
    for(int i=0;i<8;i++)printf("%lld ",sh[i]);puts("");
    assert(2*canon-fixed==all);
}
'''
    with tempfile.TemporaryDirectory() as td:
        p=Path(td)/'count.cpp';p.write_text(s)
        exe=Path(td)/'count'
        sub.run(['g++','-std=c++17','-O3',str(p),'-o',str(exe)],check=True)
        sub.run([str(exe),str(q)],check=True)
if __name__=='__main__':
    import sys
    pins()
    count(int(sys.argv[1]) if len(sys.argv)>1 else 360)
