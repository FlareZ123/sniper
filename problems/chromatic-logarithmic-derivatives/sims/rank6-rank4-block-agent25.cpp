#include <bits/stdc++.h>
using namespace std;using I=__int128_t;using LL=long long;
constexpr int Q=4096,W=1<<28,T=1<<18,MAX=51,STEP=32;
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
void initlow(){for(int d=14;d<=45;d++){
 for(int a=1;3*a<=d+2;a++)for(int b=max(a,2);a+2*b<=d+2;b++)low[d].push_back(theta(a,b,d+2-a-b));
 for(int a=2;2*a<=d;a++)low[d].push_back(mul(vector<int>(a,1),vector<int>(d-a,1)));}}
struct Interval {int a,b;array<LL,36> lowmax{};};
map<pair<int,int>,Interval> cache;
const Interval& getint(int a,int b){auto key=make_pair(a,b);auto it=cache.find(key);if(it!=cache.end())return it->second;Interval t;t.a=a;t.b=b;array<LL,50> E;E.fill(LLONG_MIN/4);LL cur=LLONG_MIN/4;for(int d=14;d<=45;d++){for(auto &h:low[d])cur=max(cur,env(moments(h.data(),h.size(),a),moments(h.data(),h.size(),b),d));E[d]=cur;}for(int d=4;d<=35;d++)t.lowmax[d]=E[49-d];return cache.emplace(key,t).first->second;}
bool safe(LL f,int a){return I(f)*(Q-a)*(Q-a)<I(U)*Q*Q;}
// ratio envelope for rank four; exact reference weights: h_0=1,h_1=4, tail ratios=min(q,(j+3)/j).
struct Rat{int n,d;};
bool lessr(Rat a,Rat b){return LL(a.n)*b.d<LL(b.n)*a.d;}
Mom ref(int d,int z,Rat q){LL l=W,u=W,l0=l,u0=u,l1=0,u1=0,u2=0;for(int j=1;j<d;j++){Rat r{j+3,j};if(j>1&&lessr(q,r))r=q;LL num=LL(z)*r.n,den=LL(Q)*r.d;l=I(l)*num/den;u=(I(u)*num+den-1)/den;l0+=l;u0+=u;l1+=l*j;u1+=u*j;u2+=u*j*(j+1);}LL lo=I(T)*l1/u0,hi=(I(T)*u1+l0-1)/l0,s=(I(T)*u2+l0-1)/l0;return {lo,hi,T*s-lo*lo};}
vector<vector<const Interval*>> residual(36);
void prefilter(){for(int d=4;d<=35;d++){
 vector<Rat> qs;for(int k=0;k<=320;k++)qs.push_back({k,128});for(int j=2;j<d;j++)qs.push_back({j+3,j});sort(qs.begin(),qs.end(),lessr);qs.erase(unique(qs.begin(),qs.end(),[](Rat a,Rat b){return !lessr(a,b)&&!lessr(b,a);}),qs.end());
 vector<Mom> prev(qs.size()),next(qs.size());for(int j=0;j<(int)qs.size();j++)prev[j]=ref(d,0,qs[j]);
 for(int a=0;a<Q;a+=STEP){int b=a+STEP;const auto&iv=getint(a,b);for(int j=0;j<(int)qs.size();j++)next[j]=ref(d,b,qs[j]);bool pass=true;
  for(int j=0;j+1<(int)qs.size();j++){LL hi=max({prev[j].hi,prev[j+1].hi,next[j].hi,next[j+1].hi}),lo=min({prev[j].lo,prev[j+1].lo,next[j].lo,next[j+1].lo}),e=max({prev[j].e,prev[j+1].e,next[j].e,next[j+1].e});LL f=4*e+(hi-lo)*(hi-lo)-U*d+iv.lowmax[d];if(!safe(f,a)){pass=false;break;}}
  if(!pass)residual[d].push_back(&iv);swap(prev,next);
 }
 cerr<<"prefilter d "<<d<<" residual "<<residual[d].size()<<"\n";
}}
struct Term{int s,k,c;};
struct Core{int id,p;vector<int> sig;vector<vector<int>> aut;vector<Term> terms;vector<int> small;};
vector<Core> load(string path){ifstream in(path);int r,n;in>>r>>n;assert(r==4&&n==16);vector<Core> cores;for(int z=0;z<n;z++){Core c;int na,nt,nw;in>>c.id>>c.p>>na>>nt>>nw;c.sig.resize(c.p);for(int &x:c.sig)in>>x;c.aut.assign(na,vector<int>(c.p));for(auto&v:c.aut)for(int &x:v)in>>x;c.terms.resize(nt);for(auto&t:c.terms)in>>t.s>>t.k>>t.c;for(int i=0;i<nw;i++){int w;in>>w;if(__builtin_popcount((unsigned)w)<=2)c.small.push_back(w);}cores.push_back(c);}return cores;}
LL orbits=0,simple=0,tested=0,nodes=0,fail=0;int maxdepth=0;
bool interval(const int*h,int d,const Interval&iv,int depth=0){nodes++;maxdepth=max(maxdepth,depth);LL f=env(moments(h,d,iv.a),moments(h,d,iv.b),d)+iv.lowmax[d];if(safe(f,iv.a))return true;if(iv.b-iv.a<=1)return false;int m=(iv.a+iv.b)/2;return interval(h,d,getint(iv.a,m),depth+1)&&interval(h,d,getint(m,iv.b),depth+1);}
void run(const Core&c,int first,int last){int l[10]={};int cap=39;int p=c.p;int split=p/2,sz1=1<<split,sz2=1<<(p-split);struct Sterm{int a,b,k,c;};vector<Sterm> ts;for(auto t:c.terms)ts.push_back({t.s&(sz1-1),t.s>>split,t.k,t.c});
 orbits=simple=tested=nodes=fail=0;maxdepth=0;
 auto visit=[&](int M){orbits++;for(int w:c.small){int s=0;while(w){int i=__builtin_ctz((unsigned)w);s+=l[i];w&=w-1;}if(s<3)return;}simple++;int d=M-4;if(residual[d].empty())return;tested++;
  int s1[32]={},s2[32]={};for(int m=1;m<sz1;m++)s1[m]=s1[m&(m-1)]+l[__builtin_ctz((unsigned)m)];for(int m=1;m<sz2;m++)s2[m]=s2[m&(m-1)]+l[split+__builtin_ctz((unsigned)m)];
  int h[MAX]={};for(auto t:ts){int a=s1[t.a]+s2[t.b]-t.k;assert(a>=0&&a<MAX);h[a]+=t.c;}
  for(int k=0;k<4;k++)for(int j=1;j<MAX;j++)h[j]+=h[j-1];assert(h[0]==1);for(int j=0;j<d;j++)assert(h[j]>=0);for(int j=d;j<MAX;j++)assert(h[j]==0);
  for(const Interval*iv:residual[d])if(!interval(h,d,*iv)){fail++;cerr<<"FAIL "<<c.id<<" "<<M;for(int j=0;j<p;j++)cerr<<" "<<l[j];cerr<<" interval "<<iv->a<<" "<<iv->b<<"\n";return;}
 };
 // lex-leader with partial comparison only when both sides assigned
 auto dfs=[&](auto&&self,int i,int sum)->void{if(i==p){visit(sum);return;}int low=i==0?first:1,hi=cap-sum-(p-i-1);if(i==0)hi=min(hi,last);for(int x=low;x<=hi;x++){l[i]=x;bool ok=true;for(auto&a:c.aut){for(int j=0;j<=i;j++){if(a[j]>i)break;int v=l[j],w=l[a[j]];if(v<w)break;if(v>w){ok=false;break;}}if(!ok)break;}if(ok)self(self,i+1,sum+x);}};dfs(dfs,0,0);
 cout<<"core "<<c.id<<" first "<<first<<" last "<<last<<" orbits "<<orbits<<" simple "<<simple<<" tested "<<tested<<" nodes "<<nodes<<" fail "<<fail<<" maxdepth "<<maxdepth<<"\n";
}
int main(int argc,char**argv){initlow();prefilter();auto cores=load(argv[1]);int core=atoi(argv[2]),first=atoi(argv[3]),last=atoi(argv[4]);if(core<0)return 0;run(cores[core],first,last);return fail!=0;}
