#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <limits>
#include <numeric>
#include <random>
#include <stdexcept>
#include <string>
#include <vector>
using U=uint32_t;using I=int32_t;using L=int64_t;
static uint64_t mix(uint64_t x) { x += 0x9e3779b97f4a7c15ULL; x=(x^(x>>30))*0xbf58476d1ce4e5b9ULL; x=(x^(x>>27))*0x94d049bb133111ebULL; return x^(x>>31); }
struct Solver {
 int n,d,r,sweeps,weight_mode; U full; uint64_t seed;
 std::vector<uint32_t> count; std::vector<I> occ; std::vector<L> w;
 size_t covered=0;
 Solver(int n,int d,int sw,int wm,uint64_t sd):n(n),d(d),r(n-d),sweeps(sw),weight_mode(wm),full((U(1)<<n)-1),seed(sd),count(1ULL<<n),occ(1ULL<<n,-1),w((1ULL<<(d-1))+2){
  for(size_t c=0;c<w.size();++c){if(wm==0)w[c]=c==0?1000000:10000/(c+1); else if(wm==1)w[c]=c==0?100000:100000/((c+1)*(c+1)); else if(wm==2)w[c]=1000000/(c+1); else if(wm==3)w[c]=c==0?100000000:100000/(c+1); else w[c]=c==0?1000000:1000000/((c+1)*(c+1));}
 }
 template<class F> void enumerate(U rem,int budget,U S,F& fn){fn(S);if(budget){while(rem){U b=rem&-rem;rem^=b;enumerate(rem,budget-1,S|b,fn);}}}
 template<class F> void cone(U A,F fn){enumerate(full^A,r,0,fn);}
 void add(U A,int delta){cone(A,[&](U S){uint32_t c=count[S];assert(delta>=0||c>0);count[S]=c+delta;if(c==0&&delta>0)++covered;if(c==1&&delta<0)--covered;});}
 void addpair(U A,U x,U y,int sign){cone(A,[&](U S){int v=((S&x)==0)+((S&y)==0);uint32_t c=count[S];assert(sign>0||c>=unsigned(v));count[S]=c+sign*v;if(c==0&&v&&sign>0)++covered;if(c&&c==unsigned(v)&&sign<0)--covered;});}
 bool initialize(const std::vector<U>& p,std::vector<U>& c,int k){
  const int M=p.size()*2;c.assign(M,0);std::vector<int> order(M);std::iota(order.begin(),order.end(),0);std::mt19937_64 rng(mix(seed^k));std::shuffle(order.begin(),order.end(),rng);
  if(2ULL*M-2<=unsigned(n)){// all prefix edge labels can be distinct
   int first=M-2;std::vector<int> coords(n);std::iota(coords.begin(),coords.end(),0);std::mt19937_64 base(seed);std::shuffle(coords.begin(),coords.end(),base);
   for(int i=0;i<M;++i){c[i]=p[i/2]|(U(1)<<coords[first+i]);assert(__builtin_popcount(c[i])==k+1);assert(occ[c[i]]<0);occ[c[i]]=i;}return true;
  }
  std::vector<int> seen(M,0),prev(M,-1),queue;int stamp=0;
  auto cand=[&](int i,auto fn){U av=full^p[i/2];uint64_t s=mix(seed^mix(i)^mix(k));while(av){s=mix(s);int z=s%__builtin_popcount(av);U a=av;while(z--)a&=a-1;U b=a&-a;av^=b;if(fn(p[i/2]|b))return true;}return false;};
  for(int root:order){if(cand(root,[&](U B){if(occ[B]>=0)return false;occ[B]=root;c[root]=B;return true;}))continue;
   ++stamp;queue.clear();queue.push_back(root);seen[root]=stamp;prev[root]=-1;int end=-1;U free=0;
   for(size_t h=0;h<queue.size()&&end<0;++h){int i=queue[h];cand(i,[&](U B){int j=occ[B];if(j<0){end=i;free=B;return true;}if(seen[j]!=stamp){seen[j]=stamp;prev[j]=i;queue.push_back(j);}return false;});}
   if(end<0){std::cerr<<"rank "<<k+1<<" failed init at "<<root<<" reachable "<<queue.size()<<"\n";return false;}
   while(end>=0){U old=c[end];c[end]=free;occ[free]=end;free=old;end=prev[end];}assert(!free);
  }return true;
 }
 void improve(const std::vector<U>& p,std::vector<U>& c,int k,int pass){
  std::vector<int> order(p.size());std::iota(order.begin(),order.end(),0);std::mt19937_64 rng(mix(seed^mix(k)^mix(pass+100)));std::shuffle(order.begin(),order.end(),rng);
  for(int i:order){U A=p[i],x=A^c[2*i],y=A^c[2*i+1];assert(__builtin_popcount(x)==1&&__builtin_popcount(y)==1&&x!=y);
   occ[A|x]=occ[A|y]=-1;addpair(A,x,y,-1);
   U avail=full^A,free=0;for(U z=avail;z;z&=z-1){U b=z&-z;if(occ[A|b]<0)free|=b;}
   assert(__builtin_popcount(free)>=2);
   if(__builtin_popcount(free)>2){L s[32]={},q[32][32]={};
    cone(A,[&](U S){U m=S&free;if(!m)return;size_t c=count[S];L v=w[c+1],u=w[c]-v;while(m){int a=__builtin_ctz(m);m&=m-1;s[a]+=v;for(U t=m;t;t&=t-1){int b=__builtin_ctz(t);q[a][b]+=u;}}});
    L best=std::numeric_limits<L>::max();uint64_t bt=0;U bx=0,by=0;
    for(U t=free;t;t&=t-1){int a=__builtin_ctz(t);for(U v=t&(t-1);v;v&=v-1){int b=__builtin_ctz(v);L cost=s[a]+s[b]+q[a][b];uint64_t tie=mix(seed^mix(i)^mix(k)^mix(pass+1)^mix((1ULL<<a)|(1ULL<<b)));if(cost<best||(cost==best&&tie>bt)){best=cost;bt=tie;bx=U(1)<<a;by=U(1)<<b;}}}
    x=bx;y=by;
   }
   if(mix(seed^mix(i)^mix(pass+1))&1)std::swap(x,y);
   c[2*i]=A|x;c[2*i+1]=A|y;occ[A|x]=2*i;occ[A|y]=2*i+1;addpair(A,x,y,1);
  }
 }
 bool final_match(const std::vector<U>& p,std::vector<U>& c,bool weak){
  const int M=p.size()*2;c.assign(M,0);std::vector<int> order(M);std::iota(order.begin(),order.end(),0);std::mt19937_64 rng(mix(seed^d));std::shuffle(order.begin(),order.end(),rng);
  // Occupancy stores matching slot of actual leaf; use complement mask as vertex key.
  auto visit=[&](int i,auto fn){U av=full^p[i/2];if(weak){for(U s=av;s;s=(s-1)&av)if(fn(p[i/2]|s))return true;}else for(U t=av;t;t&=t-1)if(fn(p[i/2]|(t&-t)))return true;return false;};
  int matched=0;for(int i:order)if(visit(i,[&](U B){if(occ[B]>=0)return false;occ[B]=i;c[i]=B;return true;}))++matched;
  std::cerr<<"final greedy "<<matched<<" / "<<M<<"\n";
  std::vector<int> dist(M),queue;std::vector<U> cursor(M);int shortest;
  auto dfs=[&](auto&& self,int i)->bool{
   U av=full^p[i/2];while(cursor[i]){U s;if(weak){s=cursor[i];cursor[i]=(cursor[i]-1)&av;}else{s=cursor[i]&-cursor[i];cursor[i]^=s;}U B=p[i/2]|s;int j=occ[B];if((j<0&&dist[i]+1==shortest)||(j>=0&&dist[j]==dist[i]+1&&dist[j]<shortest&&self(self,j))){occ[B]=i;c[i]=B;return true;}}
   dist[i]=-1;return false;
  };
  while(matched<M){std::fill(dist.begin(),dist.end(),-1);queue.clear();shortest=M;for(int i:order)if(!c[i]){dist[i]=0;queue.push_back(i);}
   for(size_t h=0;h<queue.size();++h){int i=queue[h];if(dist[i]+1>shortest)break;visit(i,[&](U B){int j=occ[B];if(j<0){shortest=dist[i]+1;}else if(dist[j]<0&&dist[i]+1<shortest){dist[j]=dist[i]+1;queue.push_back(j);}return false;});}
   if(shortest==M){std::cerr<<"final maximum "<<matched<<" deficiency "<<M-matched<<"\n";return false;}
   for(int i:queue)cursor[i]=full^p[i/2];int prev=matched;for(int i:order)if(!c[i]&&dist[i]==0&&dfs(dfs,i))++matched;
   std::cerr<<"HK length "<<shortest<<" gained "<<matched-prev<<" now "<<matched<<" reached "<<queue.size()<<"\n";assert(matched>prev);
  }return true;
 }
 bool run(std::string path,bool weak){std::ofstream out(path,std::ios::binary);if(!out)return false;std::vector<U> p{0},c;auto output=[&](const std::vector<U>& v){for(U B:v){uint64_t a=B;out.write((char*)&a,8);}};output(p);
  for(int k=0;k<d;++k){auto start=std::chrono::steady_clock::now();if(k==d-1){if(!final_match(p,c,weak))return false;}else{if(!initialize(p,c,k))return false;for(U B:c)add(B,1);if(2ULL*c.size()-2>unsigned(n))for(int j=0;j<sweeps;++j){improve(p,c,k,j);std::cerr<<"rank "<<k+1<<" sweep "<<j+1<<" covered "<<covered<<"\n";}}
   for(size_t i=0;i<c.size();++i){U B=c[i],A=p[i/2];assert((B&A)==A&&B!=A&&B<=full);assert(occ[B]==int(i));assert(k==d-1&&weak?__builtin_popcount(B)>=d:__builtin_popcount(B)==k+1);}
   output(c);std::cerr<<"rank "<<k+1<<" size "<<c.size()<<" covered "<<covered<<" sec "<<std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count()<<"\n";
   for(U B:c){occ[B]=-1;if(k<d-1)add(B,-1);}assert(!covered);p.swap(c);
  }return true;
 }
};
int main(int argc,char**argv){if(argc!=8)return 2;int n=std::stoi(argv[1]),d=std::stoi(argv[2]);uint64_t seed=std::stoull(argv[3]);int sw=std::stoi(argv[4]),wm=std::stoi(argv[5]);bool weak=std::string(argv[6])=="weak-final";if(n>27||n<d||d<1)return 2;Solver s(n,d,sw,wm,seed);if(!s.run(argv[7],weak))return 1;std::cout<<"PASS "<<n<<" "<<d<<" "<<seed<<" "<<sw<<" "<<wm<<" "<<argv[6]<<"\n";}
