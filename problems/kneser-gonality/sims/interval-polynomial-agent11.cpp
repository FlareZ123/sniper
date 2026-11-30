#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <queue>
#include <random>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>
#include <chrono>
#include <immintrin.h>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using I=__int128_t; using U=__uint128_t;
string str(I x){if(!x)return "0";bool neg=x<0;U a=neg?U(-x):U(x);string s;while(a){s.push_back('0'+a%10);a/=10;}if(neg)s.push_back('-');reverse(s.begin(),s.end());return s;}
I C(int n,int k){if(k<0||k>n||n<0)return 0;k=min(k,n-k);I x=1;for(int j=1;j<=k;j++){x=x*(n-j+1)/j;}return x;}
struct Path{array<uint8_t,64> h{}; uint64_t bits=0;};
struct Interval{Path l,u;};
struct Stats{I count=0,w=0;};
struct Key{uint64_t l,u;bool operator==(const Key&o)const{return l==o.l&&u==o.u;}};
struct Hash{size_t operator()(const Key&k)const{uint64_t a=k.l*0x9e3779b97f4a7c15ULL;return (a^(a>>29))+(k.u*0xbf58476d1ce4e5b9ULL);}};
struct Edge{int v,rev;I cap,orig;};
struct Dinic{
 vector<vector<Edge>> g;vector<int> level,ptr;Dinic(int n):g(n),level(n),ptr(n){}
 void add(int u,int v,I c){if(c==0)return;g[u].push_back({v,(int)g[v].size(),c,c});g[v].push_back({u,(int)g[u].size()-1,0,0});}
 bool bfs(int s,int t){fill(level.begin(),level.end(),-1);vector<int> q{s};level[s]=0;for(size_t i=0;i<q.size();i++)for(const auto&e:g[q[i]])if(e.cap>0&&level[e.v]<0){level[e.v]=level[q[i]]+1;q.push_back(e.v);}return level[t]>=0;}
 I dfs(int v,int t,I f){if(v==t)return f;for(int&i=ptr[v];i<(int)g[v].size();i++){auto&e=g[v][i];if(e.cap&&level[e.v]==level[v]+1){I d=dfs(e.v,t,min(f,e.cap));if(d){e.cap-=d;g[e.v][e.rev].cap+=d;return d;}}}return 0;}
 I run(int s,int t,I lim){I f=0;while(f<lim&&bfs(s,t)){fill(ptr.begin(),ptr.end(),0);while(f<lim){I d=dfs(s,t,lim-f);if(!d)break;f+=d;}}bfs(s,t);vector<I> b(g.size());for(int v=0;v<(int)g.size();v++)for(const auto&e:g[v])if(e.orig){I x=e.orig-e.cap;assert(x>=0&&x<=e.orig&&g[e.v][e.rev].cap==x);b[v]-=x;b[e.v]+=x;}for(int v=0;v<(int)g.size();v++)assert(b[v]==(v==s?-f:v==t?f:0));return f;}
};
struct Solver{
 int m,t,D,h,depthCap,classCap,refine;I beta,alpha;Path L,T,invalid;vector<I> factors,tails;vector<vector<I>> weights;bool polymode=false;unordered_map<Key,Stats,Hash> cache;int calls=0,maxSeen=0;long long refinements=0;int mode=0;
 Solver(int m_,int t_,int n_,int ref_,int dep_,int cc_,int mode_):m(m_),t(t_),D(2*m),h(n_-(2*m+t-1)),depthCap(dep_),classCap(cc_),refine(ref_),mode(mode_){assert(m>=2&&D<=62&&h>=0);beta=C(2*m,m)/2;alpha=C(h+2*m-1,m-1);factors.resize(D+1);tails.resize(m+1);for(int a=0;a<=D;a++)factors[a]=C(a+t-1,t-1);for(int z=0;z<=m;z++)tails[z]=C(h+z,z);L=fromBits(((1ULL<<m)-1)<<m);T=fromBits((1ULL<<m)-1);uint64_t inv=0;for(int i=1;i<D;i+=2)inv|=1ULL<<i;invalid=fromBits(inv);cache.reserve(300000);}
 Path fromBits(uint64_t b)const{Path p;p.bits=b;for(int i=0;i<D;i++)p.h[i+1]=p.h[i]+((b>>i)&1);assert(p.h[D]==m);return p;}
 Path fromH(array<uint8_t,64>a)const{Path p;p.h=a;assert(a[0]==0&&a[D]==m);for(int i=0;i<D;i++){assert(a[i+1]==a[i]||a[i+1]==a[i]+1);p.bits|=uint64_t(a[i+1]-a[i])<<i;}for(int i=D+1;i<64;i++)p.h[i]=0;return p;}
 bool le(const Path&a,const Path&b)const{
#ifdef __AVX512BW__
 auto A=_mm512_loadu_si512(a.h.data()),B=_mm512_loadu_si512(b.h.data());return _mm512_cmpgt_epu8_mask(A,B)==0;
#else
 for(int i=1;i<D;i++)if(a.h[i]>b.h[i])return false;return true;
#endif
 }
 Path comp(const Path&p)const{return fromBits(((1ULL<<D)-1)^p.bits);}
 bool tighten(array<uint8_t,64>l,array<uint8_t,64>u,Interval&out)const{
  for(int i=1;i<=D;i++){l[i]=max(l[i],l[i-1]);u[i]=min<int>(u[i],u[i-1]+1);}for(int i=D-1;i>=0;i--){l[i]=max<int>(l[i],int(l[i+1])-1);u[i]=min(u[i],u[i+1]);}for(int i=0;i<=D;i++)if(l[i]>u[i])return false;out={fromH(l),fromH(u)};return true;
 }
 bool meetLower(const Interval&g,const Path&bar,Interval&out)const{if(!le(g.l,bar))return false;auto u=g.u.h;for(int i=0;i<=D;i++)u[i]=min(u[i],bar.h[i]);return tighten(g.l.h,u,out);}
 bool meetUpper(const Interval&g,const Path&bar,Interval&out)const{if(!le(bar,g.u))return false;auto l=g.l.h;for(int i=0;i<=D;i++)l[i]=max(l[i],bar.h[i]);return tighten(l,g.u.h,out);}
 bool intersection(const Interval&a,const Interval&b,Interval&out)const{if(!le(a.l,b.u)||!le(b.l,a.u))return false;auto l=a.l.h,u=a.u.h;for(int i=0;i<=D;i++){l[i]=max(l[i],b.l.h[i]);u[i]=min(u[i],b.u.h[i]);}return tighten(l,u,out);}
 Stats stats(const Interval&g){Key k{g.l.bits,g.u.bits};auto it=cache.find(k);if(it!=cache.end())return it->second;
  if(polymode){
   array<I,33> c{},nc{}; I count=0,total=0;
   // Fix initial zero run a, followed by the first 1. Count all suffixes by last zero position.
   int amin=__builtin_ctzll(g.u.bits),amax=__builtin_ctzll(g.l.bits);
   for(int a=amin;a<=amax;a++){
    bool ok=true; for(int i=0;i<=a;i++)if(g.l.h[i]>0)ok=false;
    if(!ok||g.l.h[a+1]>1||g.u.h[a+1]<1)continue;
    c.fill(0);c[1]=1;
    for(int i=a+2;i<=D;i++){
     int z=D-i,v=m-z;if(a+z<m&&v>=1&&v<=m&&g.l.h[i]<=v&&v<=g.u.h[i]&&g.l.h[i-1]<=v&&v<=g.u.h[i-1]&&c[v]){
      bool ok=true;for(int j=i;j<=D;j++)if(v+j-i<g.l.h[j]||v+j-i>g.u.h[j]){ok=false;break;}
      if(ok){count+=c[v];total+=c[v]*weights[a][z];}
     }
     nc.fill(0);for(int j=g.l.h[i];j<=g.u.h[i];j++)nc[j]=c[j]+(j?c[j-1]:0);c=nc;
    }
   }
   Stats s{count,total};assert(s.count>0);if(cache.size()<1200000)cache.emplace(k,s);return s;
  }
  array<I,33> c{},w{},nc{},nw{};c[0]=w[0]=1;I total=0;for(int i=1;i<=D;i++){
   int z=D-i,v=m-z;if(v>=0&&v<=m&&g.l.h[i]<=v&&v<=g.u.h[i]&&g.l.h[i-1]<=v&&v<=g.u.h[i-1]){
    bool ok=true;for(int j=i;j<=D;j++)if(v+j-i<g.l.h[j]||v+j-i>g.u.h[j]){ok=false;break;}if(ok)total+=w[v]*(v==0?factors[i]:1)*tails[z];
   }
   nc.fill(0);nw.fill(0);for(int j=g.l.h[i];j<=g.u.h[i];j++){nc[j]=c[j]+(j?c[j-1]:0);nw[j]=w[j]+(j?w[j-1]*(j==1?factors[i-1]:1):0);}c=nc;w=nw;
  }Stats s{c[m],beta*total-alpha*c[m]};assert(s.count>0);if(cache.size()<1200000)cache.emplace(k,s);return s;
 }
 vector<Interval> splitLowerOut(const Interval&g,const Path&bar)const{ // h not <= bar
  if(!le(g.l,bar))return {g};if(le(g.u,bar))return {};auto cap=g.u.h;vector<Interval> out;
  for(int i=1;i<D;i++){if(bar.h[i]==bar.h[i-1]&&g.u.h[i]>bar.h[i]){auto fl=g.l.h;fl[i]=max<int>(fl[i],bar.h[i]+1);Interval q;if(tighten(fl,cap,q))out.push_back(q);}cap[i]=min(cap[i],bar.h[i]);if(cap[i]<g.l.h[i])break;}return out;
 }
 vector<Interval> splitUpperOut(const Interval&g,const Path&bar)const{ // h not >= bar
  if(!le(bar,g.u))return {g};if(le(bar,g.l))return {};auto cap=g.l.h;vector<Interval>out;
  for(int i=1;i<D;i++){if(bar.h[i]>bar.h[i-1]&&g.l.h[i]<bar.h[i]){auto fl=g.u.h;fl[i]=min<int>(fl[i],bar.h[i]-1);Interval q;if(tighten(cap,fl,q))out.push_back(q);}cap[i]=max(cap[i],bar.h[i]);if(cap[i]>g.u.h[i])break;}return out;
 }
 vector<Interval> remove(const vector<Interval>&gs,const Path&p){vector<Interval>out;for(const auto&g:gs){auto a=splitLowerOut(g,p);Interval q;I cnt=0;for(auto&v:a)cnt+=stats(v).count;if(meetLower(g,p,q))cnt+=stats(q).count;assert(cnt==stats(g).count);out.insert(out.end(),a.begin(),a.end());}return out;}
 vector<Interval> partition(){vector<Interval>gs=splitLowerOut({L,T},invalid);vector<int> coords;for(int i=1;i<=refine;i++)coords.push_back(i);for(int i=D-refine;i<D;i++)coords.push_back(i);for(int i:coords){vector<Interval>out;for(const auto&g:gs){for(int j=g.l.h[i];j<=g.u.h[i];j++){auto l=g.l.h,u=g.u.h;l[i]=u[i]=j;Interval q;if(tighten(l,u,q))out.push_back(q);}}gs=move(out);}return gs;}
 bool frankl(const vector<Interval>&gs)const{for(int s=1;s<=m;s++){bool ok=true;for(const auto&g:gs)if(g.l.h[2*s-1]<s){ok=false;break;}if(ok)return true;}return false;}
 struct Closure{I val;vector<int> sel;vector<Stats>st;};
 Closure closure(const vector<Interval>&gs){int V=gs.size();vector<Stats>st;st.reserve(V);vector<int>pos,neg;I sum=0;for(int i=0;i<V;i++){st.push_back(stats(gs[i]));if(st.back().w>0){pos.push_back(i);sum+=st.back().w;}else if(st.back().w<0)neg.push_back(i);}if(!sum)return {0,{},move(st)};Dinic f(V+2);int s=V,t=V+1;for(int i:pos){f.add(s,i,st[i].w);for(int j:neg)if(le(gs[i].l,gs[j].l)&&le(gs[i].u,gs[j].u))f.add(i,j,sum+1);}for(int j:neg)f.add(j,t,-st[j].w);I v=sum-f.run(s,t,sum);if(!v)return {0,{},move(st)};vector<int>sel,ps;for(int i:pos)if(f.level[i]>=0)ps.push_back(i);I check=0;for(int j=0;j<V;j++){bool yes=false;for(int i:ps)if(le(gs[i].l,gs[j].l)&&le(gs[i].u,gs[j].u)){yes=true;break;}if(yes){sel.push_back(j);check+=st[j].w;}}assert(check==v);return {v,move(sel),move(st)};}
 I removedWeight(const vector<Interval>&gs,const Closure&cl,const Path&p){I w=0;for(int i:cl.sel){if(le(gs[i].u,p))w+=cl.st[i].w;else{Interval q;if(meetLower(gs[i],p,q))w+=stats(q).w;}}return w;}
 bool choosePair(const vector<Interval>&gs,const Closure&cl,Path&p,Path&q){
  // Every sampled pair is exact complementary; sampling affects only choice, not proof.
  unordered_set<uint64_t> cand;vector<pair<I,Interval>> ints;for(int i:cl.sel){for(int j:cl.sel){if(i>j)continue;Interval cj{comp(gs[j].u),comp(gs[j].l)},a;if(intersection(gs[i],cj,a)){auto st=stats(a);ints.push_back({st.count,a});}}}if(ints.empty())return false;
  sort(ints.begin(),ints.end(),[](auto&a,auto&b){return a.first>b.first;});if(ints.size()>80)ints.resize(80);mt19937_64 rng(141+calls*17+refinements*13);for(auto&it:ints){auto&g=it.second;cand.insert(g.l.bits);cand.insert(g.u.bits);for(int a=1;a<=3;a++){array<uint8_t,64> v{};for(int i=0;i<=D;i++)v[i]=(a*g.l.h[i]+(4-a)*g.u.h[i])/4;cand.insert(fromH(v).bits);}for(int r=0;r<8;r++){array<uint8_t,64>v{};for(int i=1;i<=D;i++){int l=max<int>(g.l.h[i],v[i-1]),u=min<int>(g.u.h[i],v[i-1]+1);assert(l<=u);v[i]=l+(rng()%(u-l+1));}cand.insert(fromH(v).bits);}}
  bool any=false;I best1=0,best2=0;for(auto b:cand){Path a=fromBits(b),c=comp(a);I w1=removedWeight(gs,cl,a),w2=removedWeight(gs,cl,c);I l=min(w1,w2),u=max(w1,w2);if(!any||l>best1||(l==best1&&u>best2)){any=true;best1=l;best2=u;p=a;q=c;}}
  assert(any);return true;
 }
 bool doRefine(vector<Interval>&gs,const Closure&cl){vector<bool>S(gs.size());for(int i:cl.sel)S[i]=true;struct Cand{I score,sz;int i,j;};vector<Cand> v;for(int i:cl.sel)for(int j=0;j<(int)gs.size();j++)if(!S[j]&&le(gs[i].l,gs[j].u)){I a=max<I>(0,cl.st[i].w),b=max<I>(0,-cl.st[j].w);v.push_back({min(a,b),min(cl.st[i].count,cl.st[j].count),i,j});}if(v.empty())return false;
  auto cmp=[](const Cand&a,const Cand&b){return a.score!=b.score?a.score>b.score:a.sz>b.sz;};size_t lim=min<size_t>(v.size(),128);partial_sort(v.begin(),v.begin()+lim,v.end(),cmp);v.resize(lim);bool any=false;I best1=0,best2=0;int bi=-1,bj=-1;Interval bx,by;for(auto z:v){Interval x,y;assert(meetLower(gs[z.i],gs[z.j].u,x)&&meetUpper(gs[z.j],gs[z.i].l,y));assert(le(x.l,y.l)&&le(x.u,y.u));auto a=stats(x),b=stats(y);I sc=min(max<I>(0,a.w),max<I>(0,-b.w)),sz=min(a.count,b.count);if(!any||sc>best1||(sc==best1&&sz>best2)){any=true;best1=sc;best2=sz;bi=z.i;bj=z.j;bx=x;by=y;}}assert(any);auto xo=splitLowerOut(gs[bi],gs[bj].u),yo=splitUpperOut(gs[bj],gs[bi].l);assert(!xo.empty()||!yo.empty());I ct=stats(bx).count;for(auto&g:xo)ct+=stats(g).count;assert(ct==cl.st[bi].count);ct=stats(by).count;for(auto&g:yo)ct+=stats(g).count;assert(ct==cl.st[bj].count);vector<Interval>out;out.reserve(gs.size()+xo.size()+yo.size());for(int i=0;i<(int)gs.size();i++)if(i!=bi&&i!=bj)out.push_back(gs[i]);out.push_back(bx);out.push_back(by);out.insert(out.end(),xo.begin(),xo.end());out.insert(out.end(),yo.begin(),yo.end());gs=move(out);refinements++;return true;
 }
 string word(const Path&p)const{string s;for(int i=0;i<D;i++)s+=((p.bits>>i)&1)?'1':'0';return s;}
 bool go(vector<Interval>gs,int dep){++calls;int nr=0;while(true){maxSeen=max(maxSeen,(int)gs.size());if((int)gs.size()>classCap||dep>depthCap){cout<<"CAP depth "<<dep<<" classes "<<gs.size()<<endl;return false;}if(frankl(gs)){cout<<"node "<<calls<<" depth "<<dep<<" classes "<<gs.size()<<" Frankl leaf"<<endl;return true;}Closure cl=closure(gs);if(!cl.val){cout<<"node "<<calls<<" depth "<<dep<<" classes "<<gs.size()<<" refinements "<<nr<<" zero"<<endl;return true;}Path p,q;
   bool pair=false;if(mode==1 || (mode==0&&nr>=2))pair=choosePair(gs,cl,p,q);
   if(!pair){bool changed=doRefine(gs,cl);if(changed){nr++;if(nr%20==0)cout<<"refine node "<<calls<<" depth "<<dep<<" n "<<nr<<" classes "<<gs.size()<<" val "<<str(cl.val)<<endl;continue;}pair=choosePair(gs,cl,p,q);if(!pair){cout<<"COUNTEREXAMPLE value "<<str(cl.val)<<" classes "<<gs.size()<<endl;for(int i:cl.sel)cout<<word(gs[i].l)<<" "<<word(gs[i].u)<<endl;return false;}}
   cout<<"node "<<calls<<" depth "<<dep<<" classes "<<gs.size()<<" refinements "<<nr<<" val "<<str(cl.val)<<" pair "<<word(p)<<" "<<word(q)<<endl;assert(q.bits==comp(p).bits);if(dep>=depthCap)return false;auto a=remove(gs,p),b=remove(gs,q);assert(a.size()||b.size());if(!go(move(a),dep+1))return false;return go(move(b),dep+1);
  }}
};
int main(int argc,char**argv){if(argc<3){cerr<<"m t [n=threshold] [mode=0] [refine=2] [depth=40] [maxclasses=16000]\n";return 2;}int m=stoi(argv[1]),t=stoi(argv[2]),n=argc>3?stoi(argv[3]):(t+1)*m,mode=argc>4?stoi(argv[4]):0,ref=argc>5?stoi(argv[5]):2,dep=argc>6?stoi(argv[6]):40,cc=argc>7?stoi(argv[7]):16000;
 // Exact arithmetic guard: bound all absolute objective sums and binomial products by 2^125.
 using boost::multiprecision::cpp_int;auto bigC=[](int n,int k){cpp_int x=1;if(k<0||k>n)return cpp_int(0);k=min(k,n-k);for(int j=1;j<=k;j++)x=x*(n-j+1)/j;return x;};if(m<2||m>31||t<2||n<max(2*m+t-1,(t+1)*m)||n>500||ref<0||2*ref>2*m||mode<0||mode>2){cerr<<"unsupported parameters\n";return 2;}cpp_int B=bigC(2*m,m)/2,A=bigC(n-t,m-1),N=bigC(n,m+t-1);cpp_int bound=B*N+2*B*A;assert(bound<(cpp_int(1)<<125));assert(n*bigC(n,(min(n/2,m+t-1)))<(cpp_int(1)<<125));auto start=chrono::steady_clock::now();Solver s(m,t,n,ref,dep,cc,mode);if(argc>8){s.polymode=true;s.weights.resize(m,vector<I>(m));cpp_int b=0;for(int a=0;a<m;a++)for(int z=0;a+z<m;z++){string v;cin>>v;cpp_int x(v);b=max(b,x<0?-x:x);s.weights[a][z]=x.convert_to<I>();assert(cpp_int(s.weights[a][z])==x);}assert(bigC(2*m,m)*b<(cpp_int(1)<<124));for(int j=1;j<=m;j++){auto l=s.L.h;l[2*j-1]=j;Interval g;assert(s.tighten(l,s.T.h,g));auto z=s.stats(g);assert(z.count==s.beta&&z.w<=0);}}bool ok=s.go(s.partition(),0);cout<<"FINAL "<<m<<" "<<t<<" "<<n<<" "<<ok<<" nodes "<<s.calls<<" maxClasses "<<s.maxSeen<<" refinements "<<s.refinements<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;return ok?0:1;}
