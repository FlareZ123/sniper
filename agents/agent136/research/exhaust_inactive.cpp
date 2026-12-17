// Exhaustive exact continuous-parameter certificate for the inactive two-cycle metric.
// Fast path: bilinear corner bounds. Fallback: exact rational polygon clipping.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
#include <boost/rational.hpp>
using namespace std;
using I=int64_t;
using Z=boost::multiprecision::cpp_int;
using F=boost::rational<Z>;
struct Form { I a,b,c; }; // scaled qD=a*t+b*phi+c
struct Poly { I c,t,p,tp; }; // scaled 2qm*mu
struct Pt { F t,p; bool operator==(const Pt& o)const{return t==o.t&&p==o.p;} };
struct Seg {int la,lc,ra,rc,C1,C2;};
struct Slab {int pl,pr;vector<Seg> seg;}; // phase endpoints in half-units
struct Stats {I cells=0,fast=0,slow=0,parts=0,configs=0;};
static const vector<Slab> slabs={
 {0,0,{{0,0,0,1,0,0}}},
 {0,1,{{0,0,1,0,1,1},{1,0,2,0,0,1},{2,0,0,1,0,0}}},
 {1,1,{{0,0,1,0,1,1},{1,0,0,1,0,1}}},
 {1,2,{{0,0,2,-1,1,2},{2,-1,1,0,1,1},{1,0,0,1,0,1}}}
};
I form4(const Form& f,int t2,int p2){return 2*f.a*t2+2*f.b*p2+4*f.c;}
I poly4(const Poly& f,int t2,int p2){return 4*f.c+2*f.t*t2+2*f.p*p2+f.tp*t2*p2;}
F fv(const Form& f,const Pt& x){return F(f.a)*x.t+F(f.b)*x.p+F(f.c);}
F pv(const Poly& f,const Pt& x){return F(f.c)+F(f.t)*x.t+F(f.p)*x.p+F(f.tp)*x.t*x.p;}
vector<Pt> dedup(vector<Pt> a){vector<Pt>b;for(auto& x:a)if(b.empty()||!(x==b.back()))b.push_back(x);if(b.size()>1&&b.front()==b.back())b.pop_back();return b;}
vector<Pt> clip(const vector<Pt>& a,const Form& l){
 if(a.empty())return {};
 vector<Pt>b;Pt prev=a.back();F vp=fv(l,prev);
 for(auto& cur:a){F vc=fv(l,cur);if((vp<F(0))!=(vc<F(0))){F u=vp/(vp-vc);b.push_back({prev.t+u*(cur.t-prev.t),prev.p+u*(cur.p-prev.p)});}if(vc>=F(0))b.push_back(cur);prev=cur;vp=vc;}
 return dedup(move(b));
}
Poly difference(const Poly& P,const Form& f,int q,int m){I A=3LL*q*q,B=I(m)*(4LL*q*q-1);return {A*P.c-B*f.c,A*P.t-B*f.a,A*P.p-B*f.b,A*P.tp};}
bool nonpositive(const Poly& p,const vector<Pt>& a,Pt& wit){
 for(auto& x:a)if(pv(p,x)>F(0)){wit=x;return false;}
 for(size_t i=0;i<a.size();i++){const auto&u=a[i];const auto&v=a[(i+1)%a.size()];F dt=v.t-u.t,dp=v.p-u.p;
  F A=F(p.tp)*dt*dp,B=F(p.t)*dt+F(p.p)*dp+F(p.tp)*(u.t*dp+u.p*dt);
  if(A<F(0)){F l=-B/(2*A);if(l>F(0)&&l<F(1)){Pt x{u.t+l*dt,u.p+l*dp};if(pv(p,x)>F(0)){wit=x;return false;}}}
 }
 return true;
}
void prove_cell(int q,int m,int p,int z,const Slab& s,int j,const Poly& P,const vector<Form>& forms,Stats& st){
 if(j+s.pl>2*m)return; // t+phi>m throughout (equality boundary retained)
 ++st.cells;assert(!forms.empty());
 array<pair<int,int>,4> corners={{{j,s.pl},{j+1,s.pl},{j+1,s.pr},{j,s.pr}}};
 array<I,4> mass{};for(int i=0;i<4;i++)mass[i]=3LL*q*q*poly4(P,corners[i].first,corners[i].second);
 I fac=I(m)*(4LL*q*q-1);int best=0;I bv=INT64_MIN;
 for(int i=0;i<int(forms.size());i++){auto&f=forms[i];I v=f.a*(2*j+1)+f.b*(s.pl+s.pr)+4*f.c;if(v>bv){bv=v;best=i;}}
 auto covers=[&](int k){for(int i=0;i<4;i++)if(mass[i]>fac*form4(forms[k],corners[i].first,corners[i].second))return false;return true;};
 if(covers(best)){++st.fast;return;}
 for(int k=0;k<int(forms.size());k++)if(k!=best&&covers(k)){++st.fast;return;}
 ++st.slow;
 vector<array<I,4>> vals(forms.size());for(size_t k=0;k<forms.size();k++)for(int i=0;i<4;i++)vals[k][i]=form4(forms[k],corners[i].first,corners[i].second);
 vector<Form> keep;for(size_t k=0;k<forms.size();k++){bool dom=false;for(size_t l=0;l<forms.size()&&!dom;l++)if(k!=l){bool le=true;for(int i=0;i<4;i++)if(vals[k][i]>vals[l][i]){le=false;break;}if(le&&(vals[k]!=vals[l]||l<k))dom=true;}if(!dom)keep.push_back(forms[k]);}
 vector<Pt> a=dedup({{F(j,2),F(s.pl,2)},{F(j+1,2),F(s.pl,2)},{F(j+1,2),F(s.pr,2)},{F(j,2),F(s.pr,2)}});
 a=clip(a,{-1,-1,m});if(a.empty())return;
 for(auto& f:keep){auto b=a;for(auto& g:keep){b=clip(b,{f.a-g.a,f.b-g.b,f.c-g.c});if(b.empty())break;}if(b.empty())continue;++st.parts;Pt wit;
  if(!nonpositive(difference(P,f,q,m),b,wit)){
   cerr<<"COUNTEREXAMPLE candidate q="<<q<<" m="<<m<<" p="<<p<<" z="<<z<<" t="<<wit.t<<" phi="<<wit.p<<" mu="<<pv(P,wit)/F(2*q*m)<<" D="<<fv(f,wit)/F(q)<<" slab="<<s.pl<<","<<s.pr<<" cell="<<j<<"\n";
   throw runtime_error("positive exact maximum");
  }
 }
}
void prove_config(int q,int m,int p,int z,const vector<vector<int>>& d,const Slab& s,Stats& st){
 int T=2*m;vector<Poly> diff(T+1,{0,0,0,0});vector<vector<Form>> fs(T);
 // Generate winner intervals in the half-integer t grid, and accumulate
 // mean via difference arrays and diameter via max intercept per slope.
 for(int n=0;n<q;n++)for(const Seg& seg:s.seg){
  int la=seg.ra-seg.la,lc=seg.rc-seg.lc;vector<array<int,3>> maxC(T,{-1,-1,-1});
  int shift=(z+seg.C1)%m;const auto& d0=d[n];const auto& d1=d[min(n+q,m-1)];
  for(int ell=0;ell<m;ell++){
   int c[3]={d0[ell],d1[(ell-shift+m)%m]+seg.C1,seg.C2};
   int covered=0;
   for(int k=0;k<3;k++){
    int lo=0,hi=T;
    for(int l=0;l<3;l++)if(l!=k){int cross=2*(c[l]-c[k])/(k-l); // denominator divides 2 exactly
     if(k<l)lo=max(lo,cross);else hi=min(hi,cross);
    }
    if(lo>=hi)continue;
    assert(0<=lo&&hi<=T);covered+=hi-lo;
    Poly v{2LL*lc*c[k],2LL*lc*k,2LL*la*c[k],2LL*la*k};
    diff[lo].c+=v.c;diff[lo].t+=v.t;diff[lo].p+=v.p;diff[lo].tp+=v.tp;
    diff[hi].c-=v.c;diff[hi].t-=v.t;diff[hi].p-=v.p;diff[hi].tp-=v.tp;
    for(int j=lo;j<hi;j++)maxC[j][k]=max(maxC[j][k],c[k]);
   }
   assert(covered==T);
  }
  for(int j=0;j<T;j++)for(int k=0;k<3;k++)if(maxC[j][k]>=0)fs[j].push_back({I(q)*k+n,I(q)*seg.ra+n,I(q)*(maxC[j][k]+seg.rc)});
 }
 Poly P{I(q)*m,I(m)*(q-1),I(m)*(q-1),0};
 for(int j=0;j<T;j++){P.c+=diff[j].c;P.t+=diff[j].t;P.p+=diff[j].p;P.tp+=diff[j].tp;prove_cell(q,m,p,z,s,j,P,fs[j],st);}
 ++st.configs;
}
void prove(int q,int m){assert(q>=3&&q+2<=m&&m<=2*q+1);Stats st;
 for(int p=1;p<m;p++)if(gcd(p,m)==1){
  vector<vector<int>> d(m,vector<int>(m));iota(d[0].begin(),d[0].end(),0);
  for(int n=1;n<m;n++)for(int ell=0;ell<m;ell++)d[n][ell]=min(d[n-1][ell],(ell-int(I(n)*p%m)+m)%m);
  for(int z=0;z<m;z++)for(const Slab&s:slabs)prove_config(q,m,p,z,d,s,st);
 }
 assert(st.fast+st.slow==st.cells);
 cout<<"PASS q="<<q<<" m="<<m<<" configs="<<st.configs<<" cells="<<st.cells<<" fast="<<st.fast<<" fallback="<<st.slow<<" parts="<<st.parts<<"\n"<<flush;
}
int main(int argc,char**argv){if(argc<2){cerr<<"usage: exhaust q [m]\n";return 2;}int q=stoi(argv[1]);if(q<3||q>64)return 2; // bounded int64 arithmetic on fast path
 if(argc>=3)prove(q,stoi(argv[2]));else for(int m=q+2;m<=2*q+1;m++)prove(q,m);
}
