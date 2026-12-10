#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;using U=uint32_t;using V=uint16_t;using W=uint64_t;
const int INF=1000000;int pc(W x){return __builtin_popcountll(x);}int sb(W x){return __builtin_ctzll(x);}
template<class F> void en(U inc,U rem,const F& f){if(!rem){f(inc);return;}int x=31-__builtin_clz(rem);U bit=1u<<x;rem^=bit;if(inc&bit){en(inc,rem,f);return;}en(inc,rem,f);U next=inc|bit;for(U m=inc;m;m&=m-1)next|=1u<<(x&sb(m));en(next,rem,f);}
vector<U> fam[5];
struct DP{int n,co;vector<int>d0,d1;DP(int n_,int co_):n(n_),co(co_),d0(1<<(1<<n),INF),d1(d0){for(U F:fam[n]){int z=0;for(U m=F;m;m&=m-1)z+=co-2*pc(sb(m));d0[F]=z;if(F&1)d1[F]=z;}for(int i=0;i<(1<<n);i++)for(int x=0;x<(int)d0.size();x++)if(x>>i&1){d0[x]=min(d0[x],d0[x^(1<<i)]);d1[x]=min(d1[x],d1[x^(1<<i)]);}}};
// root domain T has r=bit0,s=bit1 (if omitted s is external bit5), u external. S has k parents.
void run(int k,int a,int den){int f=5-k, extFree=k==2, coeff=4-2*extFree;DP dp(f,coeff);int fibers=1<<k;
 int mn=INF,fail=0;uint64_t n=0,rough=0,exact=0,states=0;U wh=0;
 U base=1;for(int i=0;i<5;i++)base|=U(1)<<(1<<i);
 en(0,~U(0),[&](U H){if((H&base)!=base)return;++n;U A=0;int g=pc(H),b=0,pr=0;for(U m=H;m;m&=m-1){int x=sb(m);b+=4-2*pc(x>>k);pr+=pc(x&((1<<k)-1));}
  for(int x=0;x<32;x++){bool ok=true;for(U m=H;m;m&=m-1)if(!(H>>(x&sb(m))&1)){ok=false;break;}if(ok)A|=1u<<x;}
  U eligible=0;for(U m=A&~H;m;m&=m-1)if(sb(m)&((1<<k)-1))eligible|=m&-m;
  int z=den*b+a*(2*g-pr-pc(eligible));int uf[4]={};for(U m=A;m;m&=m-1){int x=sb(m);uf[x&((1<<k)-1)]|=1u<<(x>>k);}for(int i=0;i<fibers;i++)z+=den*(i?dp.d0:dp.d1)[uf[i]];
  if(z>=0){mn=min(mn,z);return;}++rough;
  // Absent trace uniqueness between u and p/q: if u takes eligible absent trace, subtracting its child capacity is no longer allowed. Use DP min with variable penalty.
  int z2=den*b+a*(2*g-pr-pc(eligible));for(int i=0;i<fibers;i++){
   if(!i){z2+=den*dp.d1[uf[i]];continue;}int lo=INF;for(U F:fam[f])if(!(F&~U(uf[i]))){int v=0;for(U m=F;m;m&=m-1){int x=(sb(m)<<k)|i;v+=den*(coeff-2*pc(sb(m)))+a*((eligible>>x)&1);}lo=min(lo,v);}z2+=lo;
  }if(z2>=0){mn=min(mn,z2);return;}++exact;
  // Enumerate each child extension family on four projected labels. For each such assignment, use exact fiber minima on compatible u traces.
  int exp[2][16]{};V Achild[2]{};for(int j=0;j<k;j++)for(int x=0;x<16;x++){int X=(x&((1<<j)-1))|((x>>j)<<(j+1))|(1<<j);exp[j][x]=X;if(A>>X&1)Achild[j]|=1u<<x;}
  U comp[2][16]{};V cp[16]{};for(int j=0;j<k;j++)for(int a=0;a<16;a++){for(int x=0;x<32;x++)if(H>>(exp[j][a]&x)&1)comp[j][a]|=1u<<x;}
  if(k==2)for(int a=0;a<16;a++)for(int t=0;t<16;t++)if(H>>(exp[0][a]&exp[1][t])&1)cp[a]|=1u<<t;
  int lo=INF;for(U E:fam[4])if((E&1)&&!(E&~U(Achild[0]))){U B=A;V Bq=k==2?Achild[1]:0;for(U m=E;m;m&=m-1){B&=comp[0][sb(m)];if(k==2)Bq&=cp[sb(m)];}int b0=den*b+a*(2*g-pc(E));int bs[4]={};for(U m=B;m;m&=m-1){int x=sb(m);bs[x&((1<<k)-1)]|=1u<<(x>>k);}int v0=b0;for(int i=0;i<fibers;i++)v0+=den*(i?dp.d0:dp.d1)[bs[i]];if(k==1){lo=min(lo,v0);continue;}if(v0-a*pc(Bq)>=lo)continue;
   for(U Q:fam[4])if((Q&1)&&!(Q&~U(Bq))){++states;U C=B;for(U m=Q;m;m&=m-1)C&=comp[1][sb(m)];int cf[4]={};for(U m=C;m;m&=m-1){int x=sb(m);cf[x&3]|=1u<<(x>>2);}int v=b0-a*pc(Q);for(int i=0;i<4;i++)v+=den*(i?dp.d0:dp.d1)[cf[i]];lo=min(lo,v);}
  }if(lo<mn){mn=lo;wh=H;}if(lo<0)++fail;
 });cout<<"a/den="<<a<<"/"<<den<<" k="<<k<<" n="<<n<<" rough="<<rough<<" exact="<<exact<<" states="<<states<<" min="<<mn<<" fail="<<fail<<" H="<<wh<<"\n";assert(n==1405050&&fail==0&&mn>=0);
}
int main(){for(int j=0;j<=4;j++)en(0,(1u<<(1<<j))-1,[&](U F){fam[j].push_back(F);});run(1,3,2);run(2,3,2);}
