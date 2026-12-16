// Exact whole-row signed transfer: all ages' first-q run membership, and
// the first K positional ages of the leading run in their exact order.
// A38 run grouping + A60 ordered-prefix extension and far-weight endpoints.
// n>=t+q, q>=1; C++20 for atomic min on cross-fiber leading-oldest rows.
#include <algorithm>
#include <array>
#include <atomic>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <functional>
#include <limits>
#include <numeric>
#include <vector>
#include <omp.h>
using namespace std;
using U=uint32_t;using Z=uint64_t;using V=int16_t;
constexpr int CAP=32760,SENT=32767,MAXT=14,MAXQ=9;
int n,t,q,K,sign_,A,D,H,divi,offset;uint64_t magic;
Z powq[MAXT+1];
int pc(U x){return __builtin_popcount(x);}int lowbit(U x){return __builtin_ctz(x);}
Z falling(int a,int k){Z z=1;for(int i=0;i<k;i++)z*=a-i;return z;}
struct Layer {vector<Z> off;vector<V> f;};
vector<Layer> layer;
// Prefix permutation lists: a packed nibble per age, lexicographic order.
vector<array<vector<Z>,MAXT+1>> prefs;
const vector<Z>& seqs(U mask,int k){return prefs[mask][k];}
void prepare(){powq[0]=1;for(int p=1;p<=t;p++){assert(powq[p-1]<=UINT64_MAX/q);powq[p]=powq[p-1]*q;}
 prefs.resize(1u<<t);for(U m=0;m<(1u<<t);m++){int a=pc(m);prefs[m][0].push_back(0);for(int k=1;k<=min(a,K);k++){auto &v=prefs[m][k];for(U s=m;s;s&=s-1){int i=lowbit(s);for(Z x:prefs[m^(1u<<i)][k-1])v.push_back(Z(i)|(x<<4));}assert(v.size()==falling(a,k));}}
 layer.resize(t+1);for(int p=0;p<=t;p++){auto&l=layer[p];l.off.resize((1u<<p)+1);for(U m=0;m<(1u<<p);m++){int a=pc(m);Z z=falling(a,min(K,a))*powq[p-a];assert(l.off[m]<=UINT64_MAX-z);l.off[m+1]=l.off[m]+z;}l.f.resize(l.off.back());}}
Z prefrank(U m,Z s,int k){Z r=0;int a=pc(m);for(int i=0;i<k;i++){int j=s&15;s>>=4;assert(m>>j&1);r=r*(a-i)+pc(m&((1u<<j)-1));m^=1u<<j;}return r;}
void setdiv(int d){divi=d;offset=CAP*d;magic=((UINT64_C(1)<<32)+d-1)/d;assert(2ull*CAP*d*d<(1ull<<32));}
V down(int z){int v=z+offset;assert(v>=0);uint32_t y=(uint64_t(v)*magic)>>32;int r=int(y)-CAP;assert(-CAP<=r&&r<=CAP);return r;}
int floorDiv(int64_t x,int64_t d){return x/d-(x<0&&x%d);}
void amin(V&x,V y){atomic_ref<V> a(x);V old=a.load(memory_order_relaxed);while(y<old&&!a.compare_exchange_weak(old,y,memory_order_relaxed,memory_order_relaxed)){} }
struct Task{
 int p,a,m,pr,non,ext;U M0,remain,M1=0;const Layer& nxt;Layer& cur;vector<V>* full;
 int ct[MAXQ+2]{};Z codes[MAXQ+2]{};Z code1=0;int len1=0; // code[2..q+1], code1 excludes R1
 const vector<Z>&s0;Z stride0,strideN;Z newestBase,oldestBase,partBase;
 Task(int p_,U M,vector<V>* F):p(p_),a(pc(M)),m(p_-a),pr(min(a,K)),non(m),ext(q+1),M0(M),remain(((1u<<p_)-1)^M),nxt(layer[p_+1]),cur(layer[p_]),full(F),s0(seqs(M,pr)){
  stride0=powq[m];strideN=powq[m+1];newestBase=nxt.off[M0];oldestBase=nxt.off[M0<<1];partBase=cur.off[M0];ct[0]=a;
 }
 void leaf(){
  int farlen=ct[q+1],wfar=n-a;for(int j=1;j<=q;j++)wfar-=1+ct[j];assert(wfar>=1);
  Z baseNew[MAXQ+2]{},baseOld[MAXQ+2]{};
  for(int j=2;j<=q+1;j++){baseNew[j]=newestBase+codes[j]+Z(j-2)*stride0;baseOld[j]=oldestBase+Z(j-2)+q*codes[j];}
  Z part=partBase+codes[q+1];
  U M01=M0|M1, MN=M01|(1u<<p),MO=(M01<<1)|1;int len=pc(M01)+1,k1=min(K,len);Z stride1=powq[p+1-len];assert(stride1==powq[len1]);
  Z bas1N=nxt.off[MN]+code1,bas1O=nxt.off[MO]+code1;
  int need=min(ct[1],max(0,K-a-1));const auto&s1=seqs(M1,need);
  for(Z rank0=0;rank0<s0.size();rank0++){
   Z addN=rank0*strideN,addP=rank0*stride0;
   int val[MAXQ+2]{};int base=0;for(int j=2;j<=q+1;j++){val[j]=nxt.f[baseNew[j]+addN];base+=(j<=q?1+ct[j]:wfar)*val[j];}
   for(Z seq1:s1){Z seqN=s0[rank0];if(a<K)seqN|=(Z(p)<<(4*a))|(seq1<<(4*(a+1)));Z rankN=prefrank(MN,seqN,k1);val[1]=nxt.f[bas1N+rankN*stride1];int B=base+(1+ct[1])*val[1];
    V &partOut=cur.f[part+addP];partOut=min(partOut,down(B));
    if(full){
     for(int j=2;j<=q;j++){V &dst=(*full)[baseOld[j]+addN];dst=min(dst,down(B+(1+ct[j])*(val[j-1]-val[j])));}
     int slope=val[q]-val[q+1];int delta;
     // Frozen vacancies n-p >= q+1. First far vacancy's next run has
     // 0..farlen cars if another far hole exists, else exactly farlen.
     if(n-p==q+1)delta=(1+farlen)*slope;else delta=min(0,min(slope,(1+farlen)*slope));
     V &dst=(*full)[baseOld[q+1]+addN];dst=min(dst,down(B+delta));
     // Oldest insertion at first hole: prefix ranks shift old ages +1;
     // inserted oldest age is 0, not p. Cross-M0 outputs require atomic min.
     Z seqO=0;for(int k=0;k<k1;k++){int age=(seqN>>(4*k))&15;int old=(a<K&&k==a)?0:age+1;seqO|=Z(old)<<(4*k);}Z rankO=prefrank(MO,seqO,k1);
     amin((*full)[bas1O+rankO*stride1],down(B-(1+ct[1])*val[1]));
    }
   }
  }
 }
 void dfs(U left,int pos){if(!left){leaf();return;}int age=lowbit(left);U bit=1u<<age;left^=bit;Z place=powq[pos];
  for(int i=1;i<=q+1;i++){ct[i]++;if(i==1)M1|=bit;else{code1+=Z(i-2)*powq[len1];len1++;}
   for(int j=2;j<=q+1;j++)codes[j]+=Z(i-(i>=j)-1)*place;
   dfs(left,pos+1);
   for(int j=2;j<=q+1;j++)codes[j]-=Z(i-(i>=j)-1)*place;
   if(i==1)M1^=bit;else{len1--;code1-=Z(i-2)*powq[len1];}ct[i]--;
  }
 }
};
void step(){vector<V> full(layer[t].f.size(),SENT);for(int p=0;p<t;p++){fill(layer[p].f.begin(),layer[p].f.end(),SENT);
#pragma omp parallel for schedule(dynamic,1)
 for(U m=0;m<(1u<<p);m++){Task job(p,m,p==t-1?&full:nullptr);job.dfs(job.remain,0);}assert(find(layer[p].f.begin(),layer[p].f.end(),SENT)==layer[p].f.end());}
 assert(find(full.begin(),full.end(),SENT)==full.end());layer[t].f.swap(full);}
void init(){int scale=max({1,A,abs(A-D*t)});Z total=0;for(int p=0;p<=t;p++){auto&l=layer[p];total+=l.f.size();for(U m=0;m<(1u<<p);m++){int f=floorDiv(int64_t(CAP)*sign_*(A-D*pc(m)),scale);fill(l.f.begin()+l.off[m],l.f.begin()+l.off[m+1],V(f));}}
 printf("n=%d t=%d q=%d K=%d sign=%d A=%d D=%d cap=%d full=%llu total=%llu\n",n,t,q,K,sign_,A,D,CAP,(unsigned long long)layer[t].f.size(),(unsigned long long)total);fflush(stdout);}
#ifdef ORACLE
void dump(){for(auto&l:layer)for(auto x:l.f)printf("%d ",x);puts("");}
#endif
int main(int argc,char**argv){assert(argc==9);n=atoi(argv[1]);t=atoi(argv[2]);q=atoi(argv[3]);K=atoi(argv[4]);sign_=atoi(argv[5]);A=atoi(argv[6]);D=atoi(argv[7]);H=atoi(argv[8]);assert(n>t&&n<=50&&t>=1&&t<=12&&q>=1&&q<=MAXQ&&q<=n-t&&K>=0&&K<=t&&abs(sign_)==1&&A>=0&&D>=0);prepare();init();
#ifdef ORACLE
 dump();uint64_t rng=17;for(auto&l:layer)for(auto&x:l.f){rng=rng*48271%2147483647;x=int(rng%(2*CAP+1))-CAP;}dump();setdiv(n);step();dump();return 0;
#endif
 for(int h=0;h<=H;h++){int mn=SENT,mx=-SENT;for(auto&l:layer){
#pragma omp parallel for reduction(min:mn) reduction(max:mx) schedule(static)
 for(Z i=0;i<l.f.size();i++){mn=min(mn,int(l.f[i]));mx=max(mx,int(l.f[i]));}}
 assert(mn>=-CAP&&mx<=CAP);printf("%d %d %d %d %d\n",h,mn,mx,layer[0].f[0],h?divi:0);fflush(stdout);if(h==H||mn>0||(mx<0&&h>=23))break;setdiv(max(1,(n*max(abs(mn),abs(mx))+CAP-1)/CAP));step();}
}
