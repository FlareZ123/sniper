// Exact small nonleaf-core classification for WOWII 395a.
// C++17; default: cores through 9, bounded check through order 14.
// Every graph is generated from a connected vertex-deletion predecessor.
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint64_t;
using Graph=vector<unsigned>;
static int pc(unsigned x){return __builtin_popcount(x);}
static int lo(unsigned x){return __builtin_ctz(x);}
static Graph decode(U x,int n){Graph g(n);for(int j=n-1;j>=0;--j){unsigned b=x&((1u<<j)-1);x>>=j;g[j]|=b;for(int i=0;i<j;++i)if(b>>i&1)g[i]|=1u<<j;}assert(x==0);return g;}
struct Canon {
 const Graph &g;int n;vector<int> colors,ord;vector<unsigned> cls;U best=0;bool got=false;
 Canon(const Graph &a):g(a),n(a.size()),colors(n),ord(n){}
 void refine(){
  for(int i=0;i<n;++i) colors[i]=pc(g[i]);
  while(true){
   vector<pair<vector<int>,int>> sig;for(int i=0;i<n;++i){vector<int> s(n+1);s[0]=colors[i];for(unsigned b=g[i];b;b&=b-1)++s[1+colors[lo(b)]];sig.push_back({move(s),i});}
   sort(sig.begin(),sig.end());vector<int> next(n);int c=0;for(int i=0;i<n;++i){if(i&&sig[i].first!=sig[i-1].first)++c;next[sig[i].second]=c;}
   if(next==colors)break;
   colors=move(next);
  }
  cls.assign(1+*max_element(colors.begin(),colors.end()),0);for(int i=0;i<n;++i)cls[colors[i]]|=1u<<i;
 }
 void dfs(int p,int c,unsigned left,U code){
  if(p==n){if(!got||code>best)best=code;got=true;return;}
  if(!left){++c;left=cls[c];}
  // Prefix comparison; all remaining bits lie strictly after this prefix.
  int remain=n*(n-1)/2-p*(p-1)/2;if(got&&code<(best>>remain))return;
  unsigned tried=0;
  for(unsigned b=left;b;b&=b-1){int v=lo(b);bool twin=false;for(unsigned t=tried;t;t&=t-1){int w=lo(t);if(((g[v]^g[w])&~((1u<<v)|(1u<<w)))==0){twin=true;break;}}
   if(twin)continue;
   tried|=1u<<v;unsigned a=0;for(int i=0;i<p;++i)if(g[v]>>ord[i]&1)a|=1u<<i;ord[p]=v;dfs(p+1,c,left^(1u<<v),(code<<p)|a);
  }
 }
 U run(){refine();dfs(0,0,cls[0],0);return best;}
};
static int matching(const Graph &g,unsigned s,vector<int>&memo){if(!s)return 0;int &r=memo[s];if(r>=0)return r;int v=lo(s);s^=1u<<v;r=matching(g,s,memo);for(unsigned b=g[v]&s;b;b&=b-1){int w=lo(b);r=max(r,1+matching(g,s^(1u<<w),memo));if(r==pc(s|1u<<v)/2)break;}return r;}
struct Req {unsigned a,b;};
struct Counts {U graphs=0,eligible=0,profiles=0,positive=0,bad=0,bounded=0,boundedBad=0;};
struct Test {
 const Graph &g;int n;unsigned all;vector<int> d;vector<vector<Req>> req;int mu;Counts &c;vector<int> leaves;int limit;bool allprofiles;unsigned mandatory;bool printWitness;
 Test(const Graph&a,Counts&counts,int lim,bool ap,bool pw):g(a),n(a.size()),all((1u<<n)-1),d(n),req(n+1),c(counts),leaves(n),limit(lim),allprofiles(ap),mandatory(0),printWitness(pw){
  for(int i=0;i<n;++i){d[i]=pc(g[i]);if(d[i]==1)mandatory|=1u<<i;}
  vector<int> m(1u<<n,-1);mu=matching(g,all,m);
  for(unsigned s=0;s<=all;++s){unsigned a=0,b=0;for(unsigned t=s;t;t&=t-1){int v=lo(t),r=2-pc(g[v]&~s);if(r>=1)a|=1u<<v;if(r>=2)b|=1u<<v;}req[pc(s)].push_back({a,b});}
 }
 bool exists(int size,unsigned a,unsigned b){if(size<=0)return true;if(size>n)return false;for(auto q:req[size])if(!(q.a&~a)&&!(q.b&~b))return true;return false;}
 int extra(unsigned a,unsigned b){for(int k=n;k>=0;--k)if(exists(k,a,b))return n-k;abort();}
 int matchingB(){
  Graph h=g;unsigned B=0;for(int i=0;i<n;++i){for(int j=0;j<leaves[i];++j){int k=h.size();assert(k<31);h.push_back(1u<<i);h[i]|=1u<<k;}}
  assert(h.size()<32);for(int i=0;i<n;++i)if(d[i]+leaves[i]==2)B|=h[i];
  // Isolates in B do not affect its matching number.
  vector<int> idx;for(unsigned s=B;s;s&=s-1){int v=lo(s);if(h[v]&B)idx.push_back(v);}
  Graph x(idx.size());for(int i=0;i<(int)idx.size();++i)for(int j=0;j<(int)idx.size();++j)if(h[idx[i]]>>idx[j]&1)x[i]|=1u<<j;
  vector<int> m(1u<<x.size(),-1);return matching(x,(1u<<x.size())-1,m);
 }
 void print(int gam,int mb,int L,int M,const char*kind){if(!printWitness)return;cout<<kind<<" k="<<n<<" L="<<L<<" M="<<M<<" extra="<<gam<<" mu="<<mu<<" muB="<<mb<<" edges=";for(int j=0;j<n;++j)for(int i=0;i<j;++i)if(g[j]>>i&1)cout<<i<<'-'<<j<<',';cout<<" leaves=";for(int x:leaves)cout<<x<<',';cout<<'\n';}
 void profile(int p,unsigned a,unsigned b,int L){
  // If the least possible completion already works, every completion works.
  if(exists(n-mu,a|(mandatory&~((1u<<p)-1)),b))return;
  if(p==n){
   if(!L)return;++c.profiles;++c.positive;int x=extra(a,b),mb=matchingB();
   if(x>mu+mb){
    ++c.bad;
    if(n<=9){
     assert(n==9&&x==5&&mu==4&&mb==0);
     Graph expected(9);const int edges[][2]={{0,2},{1,2},{3,4},{4,5},{3,6},{5,6},{1,7},{4,7},{6,7},{0,8},{3,8},{5,8}};
     for(auto &e:edges){expected[e[0]]|=1u<<e[1];expected[e[1]]|=1u<<e[0];}
     assert(g==expected&&L==leaves[2]&&(L==1||L==2));
    }
    print(x,mb,L,-1,"profile");
   }
   return;
  }
  int mn=(mandatory>>p)&1;for(int j=mn;j<=2;++j){leaves[p]=j;profile(p+1,a|(j>=1?1u<<p:0),b|(j>=2?1u<<p:0),L+j);}
 }
 void bounded(int p,unsigned a,unsigned b,int L){
  if(L+pc(mandatory&~((1u<<p)-1))>limit)return;
  if(exists(n-mu,a|(mandatory&~((1u<<p)-1)),b))return;
  if(p==n){if(!L)return;++c.bounded;int hist[32]={};hist[1]=L;int M=L;for(int i=0;i<n;++i)M=max(M,++hist[d[i]+leaves[i]]);int q=mu+M-L;if(q>=n||exists(n-q,a,b))return;int mb=matchingB();if(q+mb>=n||exists(n-q-mb,a,b))return;++c.boundedBad;print(extra(a,b),mb,L,M,"bounded");return;}
  int mn=(mandatory>>p)&1;for(int j=mn;j<=limit-L;++j){leaves[p]=j;bounded(p+1,a|(j>=1?1u<<p:0),b|(j>=2?1u<<p:0),L+j);}
 }
 void run(){++c.graphs; // least possible leaves: one at each degree-one core vertex
  if(exists(n-mu,mandatory,0))return;
  ++c.eligible;
  if(allprofiles)profile(0,0,0,0);
  if(limit>=pc(mandatory))bounded(0,0,0,0);
 }
};
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):9,maxorder=argc>2?atoi(argv[2]):14,profileMax=argc>3?atoi(argv[3]):9;bool printWitness=argc>4;assert(2<=maxn&&maxn<=10);assert(maxorder<=30);
 vector<U> prev{0};const U known[]={0,1,1,2,6,21,112,853,11117,261080,11716571};
 for(int n=2;n<=maxn;++n){auto start=chrono::steady_clock::now();unordered_set<U> uniq;uniq.reserve(known[n]);for(U code:prev){auto g=decode(code,n-1);g.push_back(0);for(unsigned s=1;s<(1u<<(n-1));++s){g[n-1]=s;for(int i=0;i<n-1;++i)g[i]=(g[i]&~(1u<<(n-1)))|((s>>i&1)<<(n-1));uniq.insert(Canon(g).run());}}
  assert(uniq.size()==known[n]);prev.assign(uniq.begin(),uniq.end());sort(prev.begin(),prev.end());Counts c;for(U code:prev){auto g=decode(code,n);Test(g,c,maxorder-n,n<=profileMax,printWitness).run();}
  cout<<"k="<<n<<" graphs="<<c.graphs<<" eligible="<<c.eligible<<" profiles="<<c.profiles<<" positive="<<c.positive<<" bad="<<c.bad<<" bounded="<<c.bounded<<" boundedBad="<<c.boundedBad<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
  const U pos[]={0,0,0,6,0,102,38,4394,8268,481156,2209906};
  if(n<=10&&n<=profileMax){assert(c.positive==pos[n]);assert(c.bad==(n==9?2:0));}
  if(n<=10&&maxorder==14)assert(c.boundedBad==0);
 }
}
