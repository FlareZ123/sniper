// Exact exchange reachability for the Phi<=1 safe-flip question.
// Twin transpositions are exact graph automorphisms, used only to canonicalize states.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <queue>
#include <random>
#include <set>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint64_t;
struct Graph{
 int n; vector<U>a; vector<pair<int,int>> twins;
 U all,quasi;
 Graph(int n):n(n),a(n),all(n==64?~0ULL:((1ULL<<n)-1)),quasi(0){}
 void edge(int x,int y){if(x==y||(a[x]>>y&1)) throw 1; a[x]|=1ULL<<y;a[y]|=1ULL<<x;}
 void init(){
   for(U q:a)if(popcount(q)!=3)throw 2;
   U vis=1,front=1;while(front){int v=countr_zero(front);front&=front-1;U add=a[v]&~vis;vis|=add;front|=add;}
   if(vis!=all)throw 3;
   if(popcount(quasi)!=n/2+1)throw 4;
   for(int i=0;i<n;++i){U c=(quasi>>i&1)?quasi:(all^quasi);if(popcount(a[i]&c)>1)throw 5;}
   U used=0;for(int u=0;u<n;++u)if(!(used>>u&1))for(int v=u+1;v<n;++v)if(!(used>>v&1)&&((a[u]&~(1ULL<<v))==(a[v]&~(1ULL<<u)))){
     twins.emplace_back(u,v);used|=(1ULL<<u)|(1ULL<<v);break;}
 }
 U canon(U s)const{
   for(auto [u,v]:twins)if(!(s>>u&1)&&(s>>v&1))s^=(1ULL<<u)|(1ULL<<v);
   return s;
 }
 int phi(U s)const{
   int d[6]={};
   for(int c=0;c<2;++c){
     U mono=c?(all^s):s,rem=mono;
     while(rem){
       U f=rem&-rem,comp=f;int ec=0,size=0;
       while(f){
         int v=countr_zero(f);f&=f-1;U adj=a[v]&mono;
         int k=popcount(adj);if(k>2)return -1;
         ec+=k;if(++size>5)return -1;U z=adj&~comp;f|=z;comp|=z;
       }
       if(ec!=2*(size-1))return -1;
       d[size]+=c?-1:1;rem&=~comp;
     }
   }
   int x=abs(d[3])+abs(d[4])+abs(d[5]);
   if(x==0 && (d[1]||d[2]))throw 6;
   return x<=1?x:-1;
 }
 vector<int> safe()const{
   vector<int> z;for(int v=0;v<n;++v)if((quasi>>v&1)&&popcount(a[v]&quasi)==1){
     U b=a[v]&~quasi;while(b){int w=countr_zero(b);b&=b-1;if(!(a[w]&~quasi)){z.push_back(v);break;}}
   }return z;
 }
};
Graph chains(int p,int q,int mode){
 int L=p+q;Graph g(4*L+2);g.quasi=(1ULL<<(2*L+2))-1;
 g.edge(0,1);auto tip=[&](int i,int t){return 2*L+2+2*i+t;};
 for(int i=0;i<L;++i){int u=2+2*i,v=u+1;g.edge(u,v);for(int t=0;t<2;++t){g.edge(u,tip(i,t));g.edge(v,tip(i,t));}}
 for(int i=0;i<L-1;++i)if(i!=p-1)g.edge(tip(i,1),tip(i+1,0));
 g.edge(0,tip(0,0));g.edge(mode?0:1,tip(p-1,1));
 g.edge(mode?1:0,tip(p,0));g.edge(1,tip(L-1,1));
 g.init();return g;
}
Graph F34(int fix){
 Graph g(34);g.quasi=(1ULL<<18)-1;
 int e[][2]={{0,1},{0,21},{0,31},{1,21},{1,31},{2,3},{2,22},{2,27},{3,22},{3,27},{4,5},{4,26},{4,33},{5,26},{5,33},{6,7},{6,29},{6,30},{7,29},{7,30},{8,9},{8,20},{8,28},{9,20},{9,28},{10,11},{10,19},{10,32},{11,19},{11,32},{12,13},{12,18},{12,24},{13,18},{13,24},{14,15},{14,25},{14,32},{15,25},{15,32},{16,17},{16,23},{16,33},{17,23},{17,31},{18,19},{20,21},{22,23},{24,25},{26,27},{28,29}};
 for(auto &x:e){int w=x[1];if(fix>=0 && x[0]==fix && w==32)w=30;g.edge(x[0],w);}g.init();return g;
}
Graph randomG(int n,mt19937_64 &rng){
 int r=n/2+1,b=n/2-1;
 int er=3+rng()%(r/2-2),eb=er-3;
 for(int attempt=0;attempt<10000;++attempt){
  Graph g(n);g.quasi=(1ULL<<r)-1;
  for(int i=0;i<er;++i)g.edge(2*i,2*i+1);
  for(int i=0;i<eb;++i)g.edge(r+2*i,r+2*i+1);
  vector<int> R,B;
  for(int i=0;i<r;++i)for(int j=popcount(g.a[i]);j<3;++j)R.push_back(i);
  for(int i=r;i<n;++i)for(int j=popcount(g.a[i]);j<3;++j)B.push_back(i);
  if(R.size()!=B.size())throw 7;shuffle(B.begin(),B.end(),rng);
  try{for(size_t i=0;i<R.size();++i)g.edge(R[i],B[i]);g.init();if(g.safe().empty())continue;return g;}catch(int){}
 }
 throw 8;
}
Graph twinG(int n,int loss,mt19937_64 &rng){
 int r=n/2+1,b=n/2-1,m=r/2,t=m-loss;
 if(r%2||t<0||2*t>b)throw 10;
 for(int attempt=0;attempt<10000;++attempt){
  Graph g(n);g.quasi=(1ULL<<r)-1;
  for(int i=0;i<m;++i)g.edge(2*i,2*i+1);
  for(int i=0;i<m-3;++i)g.edge(r+2*i,r+2*i+1);
  vector<int> B;for(int i=r;i<n;++i)B.push_back(i);shuffle(B.begin(),B.end(),rng);
  for(int i=0;i<t;++i){for(int j=0;j<2;++j){g.edge(2*i,B[2*i+j]);g.edge(2*i+1,B[2*i+j]);}}
  B.clear();for(int i=r;i<n;++i)for(int j=popcount(g.a[i]);j<3;++j)B.push_back(i);
  if(B.size()!=4*loss)throw 11;shuffle(B.begin(),B.end(),rng);
  try{for(int j=0;j<4*loss;++j)g.edge(2*t+j/2,B[j]);g.init();if(g.safe().empty())continue;return g;}catch(int){}
 }
 throw 12;
}
void witness(const Graph&g,int flip,const vector<U>&states){
 cout<<"COUNTEREXAMPLE n="<<g.n<<" quasi="<<g.quasi<<" flip="<<flip<<" states="<<states.size()<<"\n";
 for(int v=0;v<g.n;++v)for(int w=v+1;w<g.n;++w)if(g.a[v]>>w&1)cout<<"EDGE "<<v<<" "<<w<<"\n";
 for(auto [u,v]:g.twins)cout<<"TWIN "<<u<<" "<<v<<"\n";
 for(U s:states)cout<<"STATE "<<s<<"\n";
}
enum Result{GOAL,CAP,TRAP};
Result bfs(const Graph&g,int flip,size_t cap, bool verbose){
 U s=g.canon(g.quasi^(1ULL<<flip));if(g.phi(s)!=1)throw 9;
 unordered_set<U> seen;vector<U> queue;vector<int> depth;
 seen.insert(s);queue.push_back(s);depth.push_back(0);
 for(size_t h=0;h<queue.size();++h){
   U cur=queue[h],R=cur;
   while(R){int u=countr_zero(R);R&=R-1;U B=g.all^cur;
     while(B){int v=countr_zero(B);B&=B-1;U ns=g.canon(cur^(1ULL<<u)^(1ULL<<v));
       if(seen.count(ns))continue;int ph=g.phi(ns);
       if(ph<0)continue;
       if(ph==0){if(verbose)cout<<"GOAL flip="<<flip<<" dist="<<depth[h]+1<<" explored="<<h+1<<" seen="<<seen.size()<<"\n";return GOAL;}
       seen.insert(ns);queue.push_back(ns);depth.push_back(depth[h]+1);
       if(queue.size()>=cap){if(verbose)cout<<"CAP flip="<<flip<<" explored="<<h+1<<" seen="<<seen.size()<<"\n";return CAP;}
     }
   }
 }
 witness(g,flip,queue);return TRAP;
}
int main(int argc,char**argv){
 if(argc<2)return 2;string mode=argv[1];size_t cap=argc>2?stoull(argv[2]):100000;
 if(mode=="F34"){auto g=F34(stoi(argv[3]));set<U> starts;for(int v:g.safe())if(starts.insert(g.canon(g.quasi^(1ULL<<v))).second){auto r=bfs(g,v,cap,true);if(r==TRAP)return 0;}return 0;}
 if(mode=="chain"){int lo=stoi(argv[3]),hi=stoi(argv[4]);int nGoal=0,nCap=0;
  for(int L=lo;L<=hi;++L)for(int p=1;p<=L/2;++p)for(int m=0;m<2;++m){int q=L-p;auto g=chains(p,q,m);set<U> starts;cout<<"CHAIN "<<p<<" "<<q<<" "<<m<<"\n";
   for(int v:g.safe())if(starts.insert(g.canon(g.quasi^(1ULL<<v))).second){auto r=bfs(g,v,cap,true);if(r==TRAP)return 0;if(r==GOAL)++nGoal;else ++nCap;}
  }cout<<"SUMMARY chain goals="<<nGoal<<" caps="<<nCap<<"\n";return 0;}
 if(mode=="twin"){
 int n=stoi(argv[3]),loss=stoi(argv[4]),trials=stoi(argv[5]);uint64_t seed=stoull(argv[6]);mt19937_64 rng(seed);
 int ng=0,nc=0;
 for(int t=0;t<trials;++t){auto g=twinG(n,loss,rng);auto s=g.safe();int v=s[rng()%s.size()];
   auto r=bfs(g,v,cap,false);if(r==TRAP){cout<<"TRIAL "<<t<<" seed="<<seed<<"\n";return 0;}if(r==GOAL)++ng;else ++nc;
   if(t%100==99)cout<<"PROGRESS n="<<n<<" loss="<<loss<<" done="<<t+1<<" goals="<<ng<<" caps="<<nc<<"\n";
 }
 cout<<"SUMMARY twin n="<<n<<" loss="<<loss<<" trials="<<trials<<" goals="<<ng<<" caps="<<nc<<"\n";return 0;
}
if(mode=="random"){int n=stoi(argv[3]),trials=stoi(argv[4]);uint64_t seed=stoull(argv[5]);mt19937_64 rng(seed);
   int nGoal=0,nCap=0;
   for(int t=0;t<trials;++t){auto g=randomG(n,rng);auto s=g.safe();int v=s[rng()%s.size()];
      auto r=bfs(g,v,cap,false);if(r==TRAP){cout<<"TRIAL "<<t<<" seed="<<seed<<"\n";return 0;}if(r==GOAL)++nGoal;else ++nCap;
      if(t%100==99)cout<<"PROGRESS n="<<n<<" done="<<t+1<<" goals="<<nGoal<<" caps="<<nCap<<"\n";
   }cout<<"SUMMARY random n="<<n<<" trials="<<trials<<" goals="<<nGoal<<" caps="<<nCap<<"\n";return 0;}
 return 2;
}
