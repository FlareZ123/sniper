// Agent 24 adaptive first-tail-hole robust quotient, 2026-12-13.
// A state records the exact age labels at low positions [0,L), and the
// subset of remaining ages in the initial occupied run of the tail [L,n).
// Every one-step row takes a minimum over ONE common physical completion.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <climits>
#include <vector>
#include <array>
#include <immintrin.h>
#include <omp.h>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using I=int64_t; using U=uint64_t; using M=uint32_t;
using boost::multiprecision::cpp_int;
constexpr I CAP=1000000000, INF=INT64_MAX;
constexpr int TMAX=12, LMAX=15, BMAX=1<<TMAX;
int n,t,L,G,sgn,A,D,phase; U C[LMAX+1][TMAX+1],W[LMAX+1][TMAX+1];
M all; vector<vector<int32_t>> v; int pc(M a){return __builtin_popcount(a);} int bit(M a){assert(a);return __builtin_ctz(a);} M low(M a){return a&-a;}
I fl(I x,I d){assert(d>0);return x/d-(x<0&&x%d);}
// Absolute circular age slots. At a phase o, occupied ages are the p slots
// immediately preceding o, with o-1 newest. A backward step inserts o-1 as
// the previous oldest when full and removes it when partial.
M ages(int o,int p){M a=0;for(int j=1;j<=p;j++)a|=1u<<((o+t-j)%t);return a;}
void prepare(){for(int a=0;a<=t;a++){C[0][a]=1;W[0][a]=1u<<a;}
 for(int l=1;l<=L;l++)for(int a=0;a<=t;a++){C[l][a]=C[l-1][a]+(a?a*C[l-1][a-1]:0);W[l][a]=W[l-1][a]+(a?a*W[l-1][a-1]:0);}
 all=(1u<<t)-1;G=n-L;assert(G>=t+2);}
// A low word has -1 for vacancy and an absolute age label otherwise.
// Each low-word block contains all subsets of the unused age labels, in
// pext order. Offsets and all fiber enumeration are exact mixed-radix counts.
U off(const int*q,M a){U z=0;for(int i=0;i<L;i++){int j=q[i],s=L-1-i,k=pc(a);if(j<0)continue;assert(a&(1u<<j));z+=W[s][k]+U(pc(a&((1u<<j)-1)))*W[s][k-1];a^=1u<<j;}return z;}
M unpackLow(U z,M a,int*q){assert(z<C[L][pc(a)]);for(int i=0;i<L;i++){int s=L-1-i,k=pc(a);U w=C[s][k];if(z<w){q[i]=-1;continue;}assert(k);z-=w;U d=z/C[s][k-1];z%=C[s][k-1];assert(d<U(k));M m=_pdep_u32(1u<<d,a);q[i]=bit(m);a^=m;}assert(z==0);return a;}
U insertBit(U x,int d,bool b){U m=(1u<<d)-1;return (x&m)|((x&~m)<<1)|(U(b)<<d);}
struct Stats{int32_t mn=INT32_MAX,mx=INT32_MIN;U N=0;void add(I x){assert(-CAP<=x&&x<=CAP);mn=min(mn,(int32_t)x);mx=max(mx,(int32_t)x);N++;}void merge(const Stats&s){mn=min(mn,s.mn);mx=max(mx,s.mx);N+=s.N;}};
Stats statAll(){Stats s;for(auto&a:v)for(auto x:a)s.add(x);return s;}
I initScale;
void init(){v.resize(t+1);initScale=CAP/max<I>(1,max<I>(A,abs(A-I(D)*t)));assert(initScale>0);U total=0;
 for(int p=0;p<=t;p++){M a=ages(phase,p);v[p].resize(W[L][p]);total+=v[p].size();
#pragma omp parallel for schedule(static)
  for(U i=0;i<C[L][p];i++){int q[LMAX];M b=unpackLow(i,a,q);U o=off(q,a);int h=pc(b),r=0;while(r<L&&q[r]>=0)r++;
   for(M s=0;s<(1u<<h);s++){int R=r==L?L+pc(s):r;I x=initScale*sgn*(A-I(D)*R);
#ifdef DUMP
    if(const char* seed=getenv("RUN24_TEST_SEED")){U y=strtoull(seed,nullptr,10)^U(p+1);for(int k=0;k<L;k++)y=(y^(U(q[k]+1)+0x9e3779b97f4a7c15ULL))*0xbf58476d1ce4e5b9ULL;y=(y^_pdep_u32(s,b))*0xbf58476d1ce4e5b9ULL;x=I(y%(2*CAP+1))-CAP;}
#endif
    assert(abs(x)<=CAP);v[p][o+s]=x;
   }
  }
 }
 fprintf(stderr,"n=%d t=%d L=%d full=%llu total=%llu\n",n,t,L,(unsigned long long)v[t].size(),(unsigned long long)total);
}
// One fixed assignment of frozen ages to low cells. The active slot a is
// absent at a partial predecessor, or is oldest/newest at a full step.
// Remaining frozen ages split into an arbitrary subset R in the leading
// tail run, and the others in the far tail. Terminal data for every R and
// possible active position are loaded before any full-fiber writes.
Stats pass(I div){int slot=(phase+t-1)%t;M a=1u<<slot;Stats total;
 for(int p=0;p<t;p++){bool full=p==t-1;M fm=ages(slot,p),tm=fm|a;assert(tm==ages(phase,p+1)&&!(fm&a));Stats st;
#pragma omp parallel
  {
   // Max-size per-thread scratch; actual fiber has 2^h entries.
   int32_t far[BMAX],run[BMAX]; I base[BMAX],slope[BMAX],ntail[BMAX],ftail[BMAX];
   int32_t lo[LMAX][BMAX]; Stats s;
#pragma omp for schedule(static)
   for(U id=0;id<C[L][p];id++){
    int q[LMAX],holes[LMAX],K=0;M b=unpackLow(id,fm,q);int h=pc(b),size=1<<h,mask=size-1,d=pc(b&(a-1));
    U po=off(q,fm),to=off(q,tm),idx[LMAX];
    for(int y=0;y<L;y++)if(q[y]<0){holes[K]=y;q[y]=slot;idx[K]=off(q,tm);q[y]=-1;memcpy(lo[K],v[p+1].data()+idx[K],size*sizeof(int32_t));K++;}
    for(M R=0;R<M(size);R++){far[R]=v[p+1][to+insertBit(R,d,false)];run[R]=v[p+1][to+insertBit(R,d,true)];}
    int gap[LMAX];for(int j=0;j<K;j++)gap[j]=(j+1<K?holes[j+1]:L)-holes[j];
    for(M R=0;R<M(size);R++){
     int r=pc(R);I v0=I(G)*far[R];for(int j=0;j<K;j++)v0+=I(gap[j])*lo[j][R];base[R]=v0;slope[R]=(K?I(lo[K-1][R]):0)-far[R];
     // Far-tail completion: B is the full occupied run immediately after
     // the first known tail vacancy, OR the part before a far oldest car.
     M rest=mask^R;int rem=h-r;I best=INF,old=INF;
     for(M S=rest;;S=(S-1)&rest){int k=pc(S);I diff=I(run[R|S])-far[R];I z=(k+1)*diff;best=min(best,z);
      if(full){ // oldest in far tail: either not in next run, or in it
       I z2=(diff>=0?k+2:rem+2)*diff;old=min(old,min(z,z2));}
      if(!S)break;
     }
     ntail[R]=I(G-r)*far[R]+best;if(full)ftail[R]=I(G-r)*far[R]+old;
     // Partial predecessor: no active oldest. Same low weights as for
     // an oldest in the far tail, but no possible release in next run.
     I lowrow=v0-I(G)*far[R]+I(r)*(K?lo[K-1][R]:0);
     I out=fl(lowrow+ntail[R],div);v[p][po+R]=out;s.add(out);
    }
    if(!full)continue;
    for(M R=0;R<M(size);R++){
     int r=pc(R);I ll=base[R]-I(G)*far[R]+I(r)*(K?lo[K-1][R]:0);
     // Oldest in the far tail, all low weights unchanged.
     I out=fl(ll+ftail[R],div);v[t][to+insertBit(R,d,false)]=out;s.add(out);
     // Oldest is a low hole occupied at the predecessor. Its gap is
     // redirected to the preceding hole (or fails), including r if last.
     for(int j=0;j<K;j++){I w=gap[j]+(j==K-1?r:0);I prev=j?lo[j-1][R]:0;I z=fl(ll+w*(prev-lo[j][R])+ntail[R],div);v[t][idx[j]+R]=z;s.add(z);}
     // Oldest in initial tail run: release creates an earlier vacancy.
     // B is the exact subset of frozen run ages preceding the oldest;
     // all choices of B are realizable, and B is common to all branches.
     I best=INF;for(M B=R;;B=(B-1)&R){best=min(best,base[B]+I(r+1)*slope[B]);if(!B)break;}
     I z=fl(best,div);v[t][to+insertBit(R,d,true)]=z;s.add(z);
    }
   }
#pragma omp critical
   {st.merge(s);}
  }
  U expected=v[p].size()+(full?v[t].size():0);assert(st.N==expected);total.merge(st);
 }
 phase=slot;U N=0;for(auto&a:v)N+=a.size();assert(total.N==N);return total;}
#ifdef DUMP
void dump(){for(int p=0;p<=t;p++){M am=ages(phase,p);printf("p=%d",p);for(U j=0;j<C[L][p];j++){int q[LMAX];M b=unpackLow(j,am,q);U o=off(q,am);for(M R=0;R<(1u<<pc(b));R++){printf(" ");for(int l=0;l<L;l++)printf("%d,",q[l]);printf("%u:%d",_pdep_u32(R,b),v[p][o+R]);}}puts("");}}
#endif
int main(int argc,char**argv){assert(argc==8);n=atoi(argv[1]);t=atoi(argv[2]);L=atoi(argv[3]);sgn=atoi(argv[4]);A=atoi(argv[5]);D=atoi(argv[6]);int H=atoi(argv[7]);assert(t>0&&t<=TMAX&&L>=0&&L<=LMAX&&L<n&&n<=1000&&abs(sgn)==1&&A>=0&&D>=0);prepare();init();Stats s=statAll();cpp_int scale=1;
 for(int h=0;h<=H;h++){I m=max(abs(I(s.mn)),abs(I(s.mx))),div=max<I>(1,(I(n)*m+CAP-1)/CAP);printf("h=%d phase=%d min=%d max=%d scale=%s div=%lld empty=%d init=%lld\n",h,phase,s.mn,s.mx,scale.convert_to<string>().c_str(),(long long)div,v[0][0],(long long)initScale);fflush(stdout);
#ifdef DUMP
  dump();
#endif
  if(h==H||(getenv("STOP")&&s.mn>0))break;s=pass(div);scale*=div;
 }
}
