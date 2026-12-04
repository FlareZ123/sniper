#include <bits/stdc++.h>
using namespace std;using I=__int128_t;using LL=long long;
constexpr int Q=4096,W=1<<28,T=1<<18,MAX=51,STEP=16;
const LL U=4LL*T*T;
struct Pow {array<LL,MAX> lo{},hi{},lo1{},hi1{},lo2{},hi2{};};
Pow powers[Q+1];bool powready[Q+1]{};
void initpow(int z){if(powready[z])return;powready[z]=true;auto &p=powers[z];p.lo[0]=p.hi[0]=W;for(int j=1;j<MAX;j++){p.lo[j]=p.lo[j-1]*z/Q;p.hi[j]=(p.hi[j-1]*z+Q-1)/Q;}for(int j=0;j<MAX;j++){p.lo1[j]=p.lo[j]*j;p.hi1[j]=p.hi[j]*j;p.lo2[j]=p.lo1[j]*(j+1);p.hi2[j]=p.hi1[j]*(j+1);}}
struct Mom {LL lo,hi,e;}; // T*mean in [lo,hi], T^2*(E[J(J+1)]-mean^2) <= e
Mom moments(const int *h,int n,int z){initpow(z);auto&p=powers[z];LL l=0,u=0,l1=0,u1=0,u2=0;
 for(int j=0;j<n;j++){LL x=h[j];l+=x*p.lo[j];u+=x*p.hi[j];l1+=x*p.lo1[j];u1+=x*p.hi1[j];u2+=x*p.hi2[j];}
 assert(l>0&&u>=l);LL lo=I(T)*l1/u,hi=(I(T)*u1+l-1)/l,s=(I(T)*u2+l-1)/l;return {lo,hi,T*s-lo*lo};}
LL env(Mom a,Mom b,int d){LL dt=b.hi-a.lo;return 4*max(a.e,b.e)+dt*dt-U*d;}
vector<int> mul(const vector<int>&a,const vector<int>&b){vector<int> c(a.size()+b.size()-1);for(int i=0;i<(int)a.size();i++)for(int j=0;j<(int)b.size();j++)c[i+j]+=a[i]*b[j];return c;}
vector<int> theta(int a,int b,int c){auto h=mul(mul(vector<int>(a,1),vector<int>(b,1)),vector<int>(c,1));if(a>1){auto g=mul(mul(vector<int>(a-1,1),vector<int>(b-1,1)),vector<int>(c-1,1));for(int i=0;i<(int)g.size();i++)h[i+1]-=g[i];}return h;}
vector<vector<vector<int>>> low(50); // rank-two block complement profiles by exact d
void initlow(){for(int d=8;d<=20;d++){
 low[d].push_back(vector<int>(d,1));}}
struct Interval {int a,b;array<LL,42> lowmax{};};
map<pair<int,int>,Interval> cache;
const Interval& getint(int a,int b){auto key=make_pair(a,b);auto it=cache.find(key);if(it!=cache.end())return it->second;Interval t;t.a=a;t.b=b;array<LL,50> E;E.fill(LLONG_MIN/4);LL cur=LLONG_MIN/4;for(int d=8;d<=20;d++){for(auto &h:low[d])cur=max(cur,env(moments(h.data(),h.size(),a),moments(h.data(),h.size(),b),d));E[d]=cur;}for(int d=4;d<=41;d++)t.lowmax[d]=E[min(20,49-d)];return cache.emplace(key,t).first->second;}
bool safe(LL f,int a){return I(f)*(Q-a)*(Q-a)<I(U)*Q*Q;}
// ratio envelope for rank four; exact reference weights: h_0=1,h_1=5, tail ratios=min(q,(j+4)/j).
struct Rat{int n,d;};
bool lessr(Rat a,Rat b){return LL(a.n)*b.d<LL(b.n)*a.d;}
Mom ref(int d,int z,Rat q){LL l=W,u=W,l0=l,u0=u,l1=0,u1=0,u2=0;for(int j=1;j<d;j++){Rat r{j+4,j};if(j>1&&lessr(q,r))r=q;LL num=LL(z)*r.n,den=LL(Q)*r.d;l=I(l)*num/den;u=(I(u)*num+den-1)/den;l0+=l;u0+=u;l1+=l*j;u1+=u*j;u2+=u*j*(j+1);}LL lo=I(T)*l1/u0,hi=(I(T)*u1+l0-1)/l0,s=(I(T)*u2+l0-1)/l0;return {lo,hi,T*s-lo*lo};}
vector<vector<const Interval*>> residual(42);
void prefilter(){for(int d=4;d<=41;d++){
 vector<Rat> qs;for(int k=0;k<=384;k++)qs.push_back({k,128});for(int j=2;j<d;j++)qs.push_back({j+4,j});sort(qs.begin(),qs.end(),lessr);qs.erase(unique(qs.begin(),qs.end(),[](Rat a,Rat b){return !lessr(a,b)&&!lessr(b,a);}),qs.end());
 vector<Mom> prev(qs.size()),next(qs.size());for(int j=0;j<(int)qs.size();j++)prev[j]=ref(d,0,qs[j]);
 for(int a=0;a<Q;a+=STEP){int b=a+STEP;const auto&iv=getint(a,b);for(int j=0;j<(int)qs.size();j++)next[j]=ref(d,b,qs[j]);bool pass=true;if(iv.lowmax[d]<=0){swap(prev,next);continue;}
  for(int j=0;j+1<(int)qs.size();j++){LL hi=max({prev[j].hi,prev[j+1].hi,next[j].hi,next[j+1].hi}),lo=min({prev[j].lo,prev[j+1].lo,next[j].lo,next[j+1].lo}),e=max({prev[j].e,prev[j+1].e,next[j].e,next[j+1].e});LL f=4*e+(hi-lo)*(hi-lo)-U*d+iv.lowmax[d];if(!safe(f,a)){pass=false;break;}}
  if(!pass)residual[d].push_back(&iv);swap(prev,next);
 }
 cerr<<"prefilter d "<<d<<" residual "<<residual[d].size()<<"\n";
}}
int main(){initlow();prefilter();for(int d=4;d<=41;d++){if(residual[d].empty())continue;int a=residual[d].front()->a,b=residual[d].back()->b;cout<<"BAND "<<d<<" "<<a<<" "<<b<<"\n";for(int x=a;x<b;){int y=min(b,x+128);auto &i=getint(x,y);cout<<d<<" "<<x<<" "<<y<<" "<<i.lowmax[d]<<"\n";x=y;}}}
