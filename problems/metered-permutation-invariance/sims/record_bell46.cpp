#include <algorithm>
#include <array>
#include <atomic>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
#include <omp.h>
using namespace std; using I=int64_t;using V=int16_t;using M=uint16_t;
constexpr V C=32760,SENT=32767;constexpr int MAXT=12,MAXQ=10;
I ipow(int b,int e){I x=1;while(e--)x*=b;return x;}
int pc(M m){return __builtin_popcount(m);} int low(M m){return __builtin_ctz(m);} M bit(int a){return M(1u<<a);}
int flordiv(I x,int d){return x>=0?x/d:-((-x+d-1)/d);}
struct Part{array<M,MAXT> b{};int k=0;};
// blocks stored in ascending order of their minima. Spatial order is reverse.
struct Bell{
 I ways[MAXT+1][MAXT+2]{};vector<Part> parts[MAXT+1];
 Bell(int maxp){for(int k=0;k<=MAXT+1;k++)ways[0][k]=1;for(int r=1;r<=MAXT;r++)for(int k=0;k<=MAXT-r+1;k++)ways[r][k]=k*ways[r-1][k]+ways[r-1][k+1];
 for(int p=0;p<=maxp;p++){Part x;function<void(int)>rec=[&](int a){if(a==p){parts[p].push_back(x);return;}for(int j=0;j<x.k;j++){x.b[j]|=bit(a);rec(a+1);x.b[j]^=bit(a);}x.b[x.k++]=bit(a);rec(a+1);x.b[--x.k]=0;};rec(0);assert(I(parts[p].size())==ways[p][0]);}}
 I rank(const Part&x,M mask)const{array<int,MAXT> group{};for(int j=0;j<x.k;j++)for(M z=x.b[j];z;z&=z-1)group[low(z)]=j;
  int k=0,rem=pc(mask);I rank=0;for(M z=mask;z;z&=z-1){int j=group[low(z)];assert(j<=k);rank+=j*ways[--rem][k];if(j==k)k++;}assert(k==x.k);return rank;}
 Part expand(const Part&x,M mask)const{array<M,MAXT> b{};int i=0;for(M z=mask;z;z&=z-1)b[i++]=bit(low(z));Part out;out.k=x.k;for(int j=0;j<x.k;j++)for(M z=x.b[j];z;z&=z-1)out.b[j]|=b[low(z)];return out;}
};
struct Proj{int p,q;I total=0;vector<I> off,powers;Proj(int p_,int q_,const Bell&b):p(p_),q(q_),off(1<<p),powers(p+1){for(int j=0;j<=p;j++)powers[j]=ipow(q,j);for(int m=0;m<(1<<p);m++){off[m]=total;total+=b.parts[pc(m)].size()*powers[p-pc(m)];}}};
inline void amin(V&dest,V val){atomic_ref<V>a(dest);V old=a.load(memory_order_relaxed);while(old>val&&!a.compare_exchange_weak(old,val,memory_order_relaxed,memory_order_relaxed)){} }
struct Runner {
 int n,t,q;Bell bell;vector<Proj>pr;vector<vector<V>> a;vector<V> out;
 Runner(int n_,int t_,int q_):n(n_),t(t_),q(q_),bell(t_){assert(n>t&&q>=1&&q<=n-t&&q<MAXQ&&t<=MAXT);for(int p=0;p<=t;p++){pr.emplace_back(p,q,bell);a.emplace_back(pr.back().total);}out.resize(pr[t].total);}
 void init(int sign,int A,int D){int scale=max(abs(A),abs(A-D*t));if(!scale)scale=1;for(int p=0;p<=t;p++){auto&P=pr[p];auto&v=a[p];
  #pragma omp parallel for schedule(dynamic,1)
  for(int m=0;m<(1<<p);m++){I end=m+1<(1<<p)?P.off[m+1]:P.total;fill(v.begin()+P.off[m],v.begin()+end,flordiv(I(C)*sign*(A-D*pc(m)),scale));}}}
 // Exact new leading record partitions from R0's recorded blocks and the
 // age set N of R1. The truncated R1 record blocks have minima below h.
 template<class F> void merged_ranks(M M0,const Part&P0,M N,int p,F emit){int h=M0?low(M0):p;M mask=M0|N|bit(p);Part x;M pref=0;
  auto rec=[&](auto&&self,M rest)->void{if(!rest){Part y=x;int first=y.k;for(int j=0;j<P0.k;j++)y.b[y.k++]=P0.b[j];if(P0.k)y.b[first]|=pref|bit(p);else y.b[y.k++]=pref|bit(p);emit(bell.rank(y,mask));return;}int a=low(rest);M b=bit(a);rest^=b;
   for(int j=0;j<x.k;j++){x.b[j]|=b;self(self,rest);x.b[j]^=b;}
   if(a<h){x.b[x.k++]=b;self(self,rest);x.b[--x.k]=0;}else{pref|=b;self(self,rest);pref^=b;}};
  rec(rec,N);
 }
 template<bool FULL> void layer(int p,const vector<V>&in,vector<V>&dest,int e){auto&P=pr[p];auto&Q=pr[p+1];M all=bit(p)-1;int D=n-p;
  #pragma omp parallel for schedule(dynamic,1)
  for(int mm=0;mm<=all;mm++){
   M M0=mm,rest=all^M0;int r0=pc(M0),u=p-r0;I stride=P.powers[u],ns=Q.powers[u+1];
   for(M N=rest;;N=(N-1)&rest){int r1=pc(N),nd=u-r1;I size=P.powers[nd];
    // Digits of ages not in the leading run: group 0=R1, 1..q-1=R2..Rq,
    // q=far. Those assigned N are fixed zero; remaining digits vary 1..q.
    int aidx[MAXT],k=0;I mult[MAXT],pow=1;for(M z=rest;z;z&=z-1){int a=low(z);if(!(N&bit(a)))aidx[k++]=a;pow*=q;}assert(k==nd);
    // For nonleading insertions j=2..q+1, compute code affine maps.
    // Code order for remaining digits equals the merged-leading tail code.
    I oldcode[MAXQ+1]{},newcode[MAXQ+1]{},partcode=0;
    I dn[MAXT][MAXQ][MAXQ+1]{},doo[MAXT][MAXQ][MAXQ+1]{},dp[MAXT][MAXQ]{};
    int pos=0,ix=0;I power=1;
    auto merge_digit=[&](int d,int j){if(j==q+1)return min(d,q-1);int b=j-1;return d>=b?d-1:d;};
    for(M z=rest;z;z&=z-1){int a=low(z);bool fixed=N&bit(a);int d0=fixed?0:1;
      for(int j=2;j<=q+1;j++){int d=merge_digit(d0,j);newcode[j-1]+=d*power;oldcode[j-1]+=d*power*q;
       if(!fixed)for(int c=0;c<q;c++){int v0=merge_digit(c+1,j),v1=merge_digit((c+1)%q+1,j);dn[ix][c][j-1]=(v1-v0)*power;doo[ix][c][j-1]=(v1-v0)*power*q;}}
      partcode+=min(d0,q-1)*power;if(!fixed){for(int c=0;c<q;c++)dp[ix][c]=(min((c+1)%q+1,q-1)-min(c+1,q-1))*power;ix++;}pos++;power*=q;
    }
    for(int j=2;j<=q+1;j++){int ins=j==q+1?q-1:j-2;newcode[j-1]+=ins*stride;oldcode[j-1]+=ins;}
    vector<V> U1(size);
    I partnum=bell.parts[r0].size();
    for(I rank=0;rank<partnum;rank++){
     Part P0=bell.expand(bell.parts[r0][rank],M0);M newmask=M0|N|bit(p);I mergedoff=Q.off[newmask];
     bool first=true;merged_ranks(M0,P0,N,p,[&](I R){const V*src=in.data()+mergedoff+R*size;if(first){copy(src,src+size,U1.begin());first=false;}else for(I i=0;i<size;i++)U1[i]=min(U1[i],src[i]);});assert(!first);
     I origin_new=Q.off[M0]+rank*ns;I origin_old=Q.off[M0<<1]+rank*ns;I origin_partial=P.off[M0]+rank*stride;
     I leadold=0;if constexpr(FULL){Part a;a.b[a.k++]=(N<<1)|1;for(int j=0;j<P0.k;j++)a.b[a.k++]=P0.b[j]<<1;M oldmask=((M0|N)<<1)|1;leadold=Q.off[oldmask]+bell.rank(a,oldmask)*size;}
     I ni[MAXQ+1]{},oi[MAXQ+1]{},pi=origin_partial+partcode;for(int j=2;j<=q+1;j++){ni[j-1]=origin_new+newcode[j-1];oi[j-1]=origin_old+oldcode[j-1];}
     int r[MAXQ+2]{};r[0]=r0;r[1]=r1;r[2]=nd;int digits[MAXT]{};
     for(I i=0;i<size;i++){
      int U[MAXQ+2]{};U[1]=U1[i];int B=(1+r1)*U[1],rem=n-r0-(1+r1);for(int j=2;j<=q;j++){U[j]=in[ni[j-1]];int g=1+r[j];B+=g*U[j];rem-=g;}
      assert(rem>0);int v=in[ni[q]];B+=rem*v;
      if constexpr(FULL){amin(dest[leadold+i],flordiv(B-(1+r1)*U[1],e));for(int j=2;j<=q;j++)amin(dest[oi[j-1]],flordiv(B+(1+r[j])*(U[j-1]-U[j]),e));
       int d=U[q]-v;int delta=(D==q+1)?(1+r[q+1])*d:min(0,min(d,(1+r[q+1])*d));amin(dest[oi[q]],flordiv(B+delta,e));
      }else amin(dest[pi],flordiv(B,e));
      for(int b=0;b<nd;b++){int d=digits[b],d2=(d+1)%q;digits[b]=d2;r[d+2]--;r[d2+2]++;for(int j=2;j<=q+1;j++){ni[j-1]+=dn[b][d][j-1];if constexpr(FULL)oi[j-1]+=doo[b][d][j-1];}if constexpr(!FULL)pi+=dp[b][d];if(d2)break;}
     }
    }
    if(!N)break;
   }
  }
 }
 pair<int,int> range(const vector<V>&v){int lo=SENT,hi=-SENT;
  #pragma omp parallel for reduction(min:lo) reduction(max:hi)
  for(I i=0;i<I(v.size());i++){lo=min(lo,int(v[i]));hi=max(hi,int(v[i]));}return {lo,hi};}
 int step(int fixed=0){int ma=0;for(auto&f:a){auto [lo,hi]=range(f);ma=max(ma,max(abs(lo),abs(hi)));}int e=fixed?fixed:max(1,(n*ma+C-1)/C);for(int p=0;p<t;p++){vector<V>dst(a[p].size(),SENT);layer<false>(p,a[p+1],dst,e);a[p].swap(dst);}fill(out.begin(),out.end(),SENT);layer<true>(t-1,a[t],out,e);a[t].swap(out);for(auto&f:a){auto [lo,hi]=range(f);assert(hi!=SENT);assert(lo>=-C&&hi<=C);}return e;}
};
int main(int argc,char**argv){if(argc<7){cerr<<"usage n t q sign A D [H=100] [mode=hazard]\n";return 1;}int n=atoi(argv[1]),t=atoi(argv[2]),q=atoi(argv[3]),sign=atoi(argv[4]),A=atoi(argv[5]),D=atoi(argv[6]),H=argc>7?atoi(argv[7]):100;string mode=argc>8?argv[8]:"hazard";Runner R(n,t,q);for(int p=0;p<=t;p++)cout<<"layer "<<p<<" states "<<R.pr[p].total<<"\n";R.init(sign,A,D);
 if(mode=="oracle"){for(auto&f:R.a)for(auto&v:f){int x;cin>>x;v=x;}R.step(1);for(auto&f:R.a){for(V v:f)cout<<v<<' ';cout<<'\n';}return 0;}
 if(mode=="count")for(auto&f:R.a)fill(f.begin(),f.end(),sign*C);
 for(int h=0;h<=H;h++){auto begin=chrono::steady_clock::now();int e=0;if(h)e=R.step();auto [lo,hi]=R.range(R.a[t]);int glo=lo,ghi=hi;for(int p=0;p<t;p++){auto [l,u]=R.range(R.a[p]);glo=min(glo,l);ghi=max(ghi,u);}double sec=chrono::duration<double>(chrono::steady_clock::now()-begin).count();cout<<"h "<<h<<" div "<<e<<" full "<<lo<<' '<<hi<<" all "<<glo<<' '<<ghi<<" empty "<<R.a[0][0]<<" sec "<<sec<<endl;if(mode=="hazard"&&(glo>0||ghi<0))break;}
}
