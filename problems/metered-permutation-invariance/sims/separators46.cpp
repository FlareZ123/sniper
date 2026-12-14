#include <algorithm>
#include <array>
#include <atomic>
#include <cassert>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <limits>
#include <numeric>
#include <string>
#include <unordered_map>
#include <vector>
#include <omp.h>
using namespace std;
using I=int64_t; using V=int16_t;
constexpr V C=32760, SENT=32767;
constexpr int MAXQ=12, MAXK=8, MAXB=24, MAXJ=MAXQ+1;
I ipow(int b,int e){I x=1;while(e--)x*=b;return x;}
int flordiv(I x,int d){return x>=0?x/d:-((-x+d-1)/d);}
struct Skel {
 vector<vector<int>> marks; // q runs, then sorted far marks
 vector<int> slotrun; vector<vector<int>> slotids;
 string key; int base; I off,size;
};
string key_of(const vector<vector<int>>&m){string s; for(auto &v:m){for(int a:v)s+=char('A'+a);s+='|';}return s;}
struct Proj {
 int p,q,K,k;I total=0;vector<Skel> sk;unordered_map<string,int> ids;
 void add(vector<vector<int>> m){Skel s; s.marks=move(m);s.key=key_of(s.marks);s.slotids.resize(q+1);
  for(int r=0;r<q;r++)for(int j=0;j<=int(s.marks[r].size());j++){s.slotids[r].push_back(s.slotrun.size());s.slotrun.push_back(r);}
  s.slotids[q].push_back(s.slotrun.size());s.slotrun.push_back(q);
  s.base=s.slotrun.size();s.off=total;s.size=ipow(s.base,p-k); total+=s.size;ids.emplace(s.key,sk.size());sk.push_back(move(s)); }
 Proj(int p_,int q_,int K_):p(p_),q(q_),K(K_),k(min(p,K)){
  // Assign marked ages to runs and permute within each visible run.
  vector<vector<int>> m(q+1);
  function<void(int)> rec=[&](int a){if(a==k){add(m);return;}for(int r=0;r<q;r++)for(int j=0;j<=int(m[r].size());j++){m[r].insert(m[r].begin()+j,a);rec(a+1);m[r].erase(m[r].begin()+j);}m[q].push_back(a);rec(a+1);m[q].pop_back();};rec(0);
 }
};
// Tokens: input unmarked interval d as negative -(d+1), marked labels 0..k-1,
// and new car as special token NEW. Oldest/newest insertion can change marked status.
constexpr int NEW=100;
struct Addr { I origin;int base,shift;array<I,MAXB> jump{};};
struct RowMaps {
 int base,p,k,q;array<int,MAXB> slotrun{};array<int,MAXJ+1> initr{};
 vector<Addr> maps;
};
Addr mapping(const Proj&E,const Skel&s,const Proj&P,int kind,int hole){
 // kind 0=restrict only, 1=newest insertion, 2=oldest insertion.
 // hole 1..q, or q+1 for any far insertion. E has q+1 visible runs.
 int q=P.q;
 vector<vector<int>> runs(E.q+1);
 for(int r=0;r<E.q;r++){for(int j=0;j<int(s.marks[r].size());j++){runs[r].push_back(-1-s.slotids[r][j]);runs[r].push_back(s.marks[r][j]);}runs[r].push_back(-1-s.slotids[r].back());}
 runs[E.q].push_back(-1-s.slotids[E.q][0]); for(int a:s.marks[E.q])runs[E.q].push_back(a);
 if(kind && hole<=q){runs[hole-1].push_back(NEW);runs[hole-1].insert(runs[hole-1].end(),runs[hole].begin(),runs[hole].end());runs.erase(runs.begin()+hole);}
 vector<vector<int>> m(q+1); vector<int> sm(s.base,-1); vector<pair<int,int>> fixed; int slot=0;
 auto newlabel=[&](int token){if(token==NEW)return kind==1?E.p:0;return token+(kind==2);};
 auto consume=[&](int tok,int r,bool far){if(tok<0){sm[-tok-1]=slot;return;}int a=newlabel(tok);if(a<P.k){m[r].push_back(a);if(!far)slot++;}else fixed.emplace_back(a-P.k,slot);};
 for(int r=0;r<q;r++){for(int token:runs[r])consume(token,r,false);slot++;}
 for(int r=q;r<int(runs.size());r++)for(int token:runs[r])consume(token,q,true);
 if(kind&&hole>q)consume(NEW,q,true);
 sort(m[q].begin(),m[q].end());
 auto it=P.ids.find(key_of(m));assert(it!=P.ids.end());auto &out=P.sk[it->second]; assert(out.base==slot+1);
 Addr a; a.origin=out.off; a.base=out.base; a.shift=(kind==2 && E.p>=E.K)?1:0;
 // When K=0 oldest insertion is also unmarked, so shift=1 (covered).
 for(auto [i,d]:fixed){assert(i>=0&&i<P.p-P.k);a.origin+=d*ipow(a.base,i);}
 for(int d=0;d<s.base;d++){assert(sm[d]>=0);a.jump[d]=sm[d]*ipow(a.base,a.shift);}
 return a;
}
struct LayerPlan {int p;Proj ext;vector<RowMaps> rows;
 LayerPlan(int p_,int q,int K,const Proj&self,const Proj&next,bool full):p(p_),ext(p_,q+1,K){
  for(auto&s:ext.sk){RowMaps rm;rm.base=s.base;rm.p=p;rm.k=ext.k;rm.q=q;for(int d=0;d<s.base;d++)rm.slotrun[d]=s.slotrun[d];for(int j=0;j<=q+1;j++)rm.initr[j]=s.marks[j].size();
   for(int j=1;j<=q+1;j++)rm.maps.push_back(mapping(ext,s,next,1,j));
   if(full){for(int j=1;j<=q+1;j++)rm.maps.push_back(mapping(ext,s,next,2,j));}
   else rm.maps.push_back(mapping(ext,s,self,0,q+1));
   rows.push_back(move(rm));
  }
 }
};
inline void amin(V&dest,V val){atomic_ref<V>a(dest);V old=a.load(memory_order_relaxed);while(old>val&&!a.compare_exchange_weak(old,val,memory_order_relaxed,memory_order_relaxed)){} }
struct Runner {
 int n,t,q,K;vector<Proj>pr;vector<LayerPlan> plans;vector<vector<V>> a;vector<V> out;
 Runner(int n_,int t_,int q_,int K_):n(n_),t(t_),q(q_),K(K_){assert(n>t && q>=1 && q<=n-t && q<MAXQ && K<=MAXK);
  for(int p=0;p<=t;p++){pr.emplace_back(p,q,K);a.emplace_back(pr.back().total);}
  for(int p=0;p<t;p++){plans.emplace_back(p,q,K,pr[p],pr[p+1],false);}
  plans.emplace_back(t-1,q,K,pr[t-1],pr[t],true);
  out.resize(pr[t].total);
 }
 void init(int sign,int A,int D){int scale=max(abs(A),abs(A-D*t));if(!scale)scale=1;
  for(int p=0;p<=t;p++){
   auto &P=pr[p];auto &f=a[p];
   #pragma omp parallel for schedule(dynamic,1)
   for(int z=0;z<int(P.sk.size());z++){
    auto&s=P.sk[z];int marked=s.marks[0].size();int base=s.base,nd=p-P.k;vector<int>d(nd,0);int r=marked+nd;
    for(I i=0;i<s.size;i++){
     f[s.off+i]=flordiv(I(C)*sign*(A-D*r),scale);
     for(int b=0;b<nd;b++){int old=d[b]++;if(s.slotrun[old]==0)r--;if(d[b]==base)d[b]=0; if(s.slotrun[d[b]]==0)r++;if(old+1<base)break;}
    }
   }
  }
 }
 template<bool FULL> void layer(const LayerPlan&pl,const vector<V>&in,vector<V>&dest,int e){
  int p=pl.p, D=n-p;
  #pragma omp parallel for schedule(dynamic,1)
  for(int ss=0;ss<int(pl.rows.size());ss++){
   const RowMaps&m=pl.rows[ss];int k=m.k,base=m.base,nd=p-k,J=q+1,N=FULL?2*J:J+1;
   array<int,MAXJ+1> r=m.initr; r[m.slotrun[0]]+=nd;
   array<I,2*MAXJ+1> idx{},powr{};
   // increments for each digit position and each transition of the odometer.
   I inc[12][MAXB][2*MAXJ+1]{};
   for(int j=0;j<N;j++){
    auto &z=m.maps[j];idx[j]=z.origin;I pow=1;
    for(int b=0;b<nd;b++){
     idx[j]+=z.jump[0]*pow;
     for(int d=0;d<base;d++)inc[b][d][j]=(z.jump[(d+1)%base]-z.jump[d])*pow;
     pow*=z.base;
    }
   }
   array<int,12> digits{};I size=pl.ext.sk[ss].size;
   for(I i=0;i<size;i++){
    int U[MAXJ+1];U[0]=0;int sum=0,rem=n-r[0];
    for(int j=1;j<=q;j++){U[j]=in[idx[j-1]];int g=1+r[j];sum+=g*U[j];rem-=g;}
    assert(rem>0);int v=in[idx[q]];int B=sum+rem*v;
    if constexpr(FULL){for(int j=1;j<=q;j++)amin(dest[idx[J+j-1]],flordiv(B+(1+r[j])*(U[j-1]-U[j]),e));
      int d=U[q]-v;int delta=(D==q+1)?(1+r[q+1])*d:min(0,min(d,(1+r[q+1])*d));
      amin(dest[idx[J+q]],flordiv(B+delta,e));
    }else amin(dest[idx[J]],flordiv(B,e));
    for(int b=0;b<nd;b++){
     int d=digits[b]++,d2=(d+1)%base;digits[b]=d2;r[m.slotrun[d]]--;r[m.slotrun[d2]]++;
     for(int j=0;j<N;j++)idx[j]+=inc[b][d][j];
     if(d2)break;
    }
   }
  }
 }
 pair<int,int> range(const vector<V>&v){int lo=SENT,hi=-SENT;
  #pragma omp parallel for reduction(min:lo) reduction(max:hi)
  for(I i=0;i<I(v.size());i++){lo=min(lo,int(v[i]));hi=max(hi,int(v[i]));}return {lo,hi};}
 int step(int fixed=0){int ma=0;for(auto&f:a){auto [lo,hi]=range(f);ma=max(ma,max(abs(lo),abs(hi)));}int e=fixed?fixed:max(1,(n*ma+C-1)/C);
  // Partial layers: ascending order ensures the next layer is untouched.
  // The full output is computed from its original layer after all partial layers.
  for(int p=0;p<t;p++){
   vector<V>dst(a[p].size(),SENT);layer<false>(plans[p],a[p+1],dst,e);a[p].swap(dst);
  }
  fill(out.begin(),out.end(),SENT);layer<true>(plans.back(),a[t],out,e);a[t].swap(out);
  for(auto&f:a){auto [lo,hi]=range(f);assert(hi!=SENT);assert(lo>=-C&&hi<=C);}
  return e;
 }
 I project(const vector<int>&Q){int p=Q.size();auto&P=pr[p];vector<int>pos(n,-1);for(int a=0;a<p;a++)pos[Q[a]]=a;
  vector<vector<int>> m(q+1);vector<int> dig(p-P.k,-1);int run=0,slot=0;
  for(int x=0;x<n;x++){
   int a=pos[x];if(a<0){if(run<q){run++;slot++;}continue;}
   if(a<P.k){m[run].push_back(a);if(run<q)slot++;}else dig[a-P.k]=slot;
  }sort(m[q].begin(),m[q].end());auto &s=P.sk[P.ids.at(key_of(m))];I v=s.off,po=1;for(int d:dig){assert(d>=0&&d<s.base);v+=d*po;po*=s.base;}return v;
 }
};
int main(int argc,char**argv){if(argc<8){cerr<<"usage n t q K sign A D [H=100] [mode=hazard]\n";return 1;}int n=atoi(argv[1]),t=atoi(argv[2]),q=atoi(argv[3]),K=atoi(argv[4]),sign=atoi(argv[5]),A=atoi(argv[6]),D=atoi(argv[7]),H=argc>8?atoi(argv[8]):100;string mode=argc>9?argv[9]:"hazard";
 Runner R(n,t,q,K);for(int p=0;p<=t;p++)cout<<"layer "<<p<<" states "<<R.pr[p].total<<"\n";cout<<"frozen full "<<R.plans.back().ext.total<<endl;
 R.init(sign,A,D);
 if(mode=="oracle"){
  // Input per-layer values, output raw robust rows. Small values avoid saturation.
  for(auto&f:R.a)for(auto&v:f){int x;cin>>x;v=x;}
  R.step(1);for(auto&f:R.a){for(V v:f)cout<<v<<' ';cout<<'\n';}return 0;
 }
 if(mode=="count")for(auto&f:R.a)fill(f.begin(),f.end(),sign*C);
 for(int h=0;h<=H;h++){
  auto begin=chrono::steady_clock::now();int e=0;if(h)e=R.step();auto [lo,hi]=R.range(R.a[t]);int glo=lo,ghi=hi;for(int p=0;p<t;p++){auto [l,u]=R.range(R.a[p]);glo=min(glo,l);ghi=max(ghi,u);}double sec=chrono::duration<double>(chrono::steady_clock::now()-begin).count();
  cout<<"h "<<h<<" div "<<e<<" full "<<lo<<' '<<hi<<" all "<<glo<<' '<<ghi<<" empty "<<R.a[0][0]<<" sec "<<sec<<endl;
  if(mode=="hazard" && (glo>0||ghi<0))break;
 }
}
