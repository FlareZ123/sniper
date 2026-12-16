// Exact reversible pyramid pebbling by bidirectional BFS in reflection quotient.
// g++ -O3 -march=native -std=c++17 bfs.cpp -o bfs
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iomanip>
#include <iostream>
#include <limits>
#include <queue>
#include <string>
#include <vector>
using U=uint64_t; using R=uint64_t;
struct Pyramid {
 unsigned n,m,cap,L,H; U lowmask,full,goal,base; unsigned off[10]{}; U C[37][37]{}; U offset[37]{};
 std::vector<R> lowrank,highrank; std::vector<uint8_t> lowcount,highcount; std::vector<U> refL,refH;
 U states;
 Pyramid(unsigned n,unsigned cap):n(n),m(n*(n+1)/2),cap(cap),L(m/2),H(m-L){
  assert(n>=1&&n<=8&&cap>=1&&cap<=m);full=(U(1)<<m)-1;goal=U(1)<<(m-1);base=(U(1)<<n)-1;lowmask=(U(1)<<L)-1;
  for(unsigned i=1;i<n;i++)off[i]=off[i-1]+n-i+1;
  for(unsigned i=0;i<=m;i++){C[i][0]=1;for(unsigned j=1;j<=i;j++)C[i][j]=(i?C[i-1][j-1]+C[i-1][j]:0);}
  for(unsigned i=1;i<=cap;i++)offset[i]=offset[i-1]+C[m][i-1];states=offset[cap]+C[m][cap];assert(states<=std::numeric_limits<R>::max());
  U a=U(1)<<L,b=U(1)<<H;lowrank.resize(a);lowcount.resize(a);refL.resize(a);highcount.resize(b);refH.resize(b);highrank.resize((cap+1)*b);
  unsigned refl[36];for(unsigned l=0;l<n;l++)for(unsigned j=0;j<n-l;j++)refl[off[l]+j]=off[l]+n-l-1-j;
  for(U i=1;i<a;i++){U k=i&(i-1);unsigned p=__builtin_ctzll(i);lowcount[i]=lowcount[k]+1;refL[i]=refL[k]|(U(1)<<refl[p]);unsigned t=0;U rank=0;for(U x=i;x;x&=x-1)rank+=C[__builtin_ctzll(x)][++t];assert(rank<=std::numeric_limits<R>::max());lowrank[i]=rank;}
  for(U i=1;i<b;i++){U k=i&(i-1);unsigned p=__builtin_ctzll(i);highcount[i]=highcount[k]+1;refH[i]=refH[k]|(U(1)<<refl[L+p]);if(highcount[i]>cap)continue;for(unsigned c=0;c+highcount[i]<=cap;c++){U rank=0;unsigned t=c;for(U x=i;x;x&=x-1)rank+=C[L+__builtin_ctzll(x)][++t];assert(rank<=std::numeric_limits<R>::max());highrank[c*b+i]=rank;}}
 }
 inline U canon(U s)const{return std::min(s,refL[s&lowmask]|refH[s>>L]);}
 inline R rank(U s)const{U lo=s&lowmask,hi=s>>L;unsigned c=lowcount[lo],k=c+highcount[hi];assert(k<=cap);U r=offset[k]+lowrank[lo]+highrank[(U(c)<<H)+hi];assert(r<states);return R(r);}
 inline U legal(U s)const{
  U t=base;for(unsigned l=1;l<n;l++){unsigned len=n-l;U both=(s>>off[l-1])&(s>>(off[l-1]+1));t|=(both&((U(1)<<len)-1))<<off[l];}
  if(unsigned(__builtin_popcountll(s))==cap)t&=s;
  return t;
 }
 bool checkmove(U a,U b)const{
  U t=a^b;if(!t||(t&(t-1))||(b&~full)||unsigned(__builtin_popcountll(b))>cap)return false;
  unsigned p=__builtin_ctzll(t);if(p<n)return true;
  unsigned l=1;while(l+1<n&&p>=off[l+1])++l;
  U pr=U(3)<<(off[l-1]+p-off[l]);return (a&pr)==pr;
 }
};
// One nibble per rank, two two-bit colors (0 unseen, 1+distance modulo 3).
struct Colors {
 std::vector<uint8_t> a; Colors(U size):a((size+1)/2){}
 inline unsigned get(R r,unsigned dir)const{return (a[r>>1]>>(4*(r&1)+2*dir))&3;}
 inline void put(R r,unsigned dir,unsigned c){unsigned sh=4*(r&1)+2*dir;assert(!(a[r>>1]&(3<<sh)));a[r>>1]|=c<<sh;}
};
struct Result {bool reachable; unsigned dist; std::vector<U> path;};
Result search(Pyramid const& p){
 auto t=std::chrono::steady_clock::now();Colors seen(p.states);std::vector<U> front[2];front[0]={0};front[1]={p.goal};seen.put(p.rank(0),0,1);seen.put(p.rank(p.goal),1,1);
 unsigned depth[2]{};U total[2]{1,1};U meet=0;bool found=false;
 std::cout<<"n "<<p.n<<" cap "<<p.cap<<" vertices "<<p.m<<" ranks "<<p.states<<"\n";
 while(!front[0].empty()&&!front[1].empty()&&!found){
  unsigned d=front[0].size()<=front[1].size()?0:1;std::vector<U> next;
  unsigned nd=depth[d]+1;
  for(U a:front[d]){U lm=p.legal(a);for(;lm;lm&=lm-1){U b=p.canon(a^(lm&-lm));R r=p.rank(b);if(seen.get(r,d))continue;seen.put(r,d,1+nd%3);next.push_back(b);if(seen.get(r,d^1)){assert(seen.get(r,d^1)==1+depth[d^1]%3);meet=b;found=true;break;}}if(found)break;}
  depth[d]=nd;total[d]+=next.size();front[d]=std::move(next);
  std::cout<<"layer "<<d<<" "<<nd<<" front "<<front[d].size()<<" visited "<<total[d]<<" radii "<<depth[0]<<" "<<depth[1]<<" intersect "<<found<<" seconds "<<std::chrono::duration<double>(std::chrono::steady_clock::now()-t).count()<<std::endl;
 }
 if(!found){std::cout<<"UNREACHABLE\n";return {false,0,{}};}
 std::vector<U> chain[2];for(unsigned d=0;d<2;d++){
  U a=meet;chain[d].push_back(a);assert(seen.get(p.rank(p.canon(a)),d)==1+depth[d]%3);
  for(unsigned i=depth[d];i;i--){bool ok=false;for(U lm=p.legal(a);lm;lm&=lm-1){U b=a^(lm&-lm);if(seen.get(p.rank(p.canon(b)),d)==1+(i-1)%3){assert(p.checkmove(a,b));a=b;chain[d].push_back(a);ok=true;break;}}assert(ok);}
  assert(a==(d?p.goal:0));
 }
 std::reverse(chain[0].begin(),chain[0].end());chain[0].insert(chain[0].end(),chain[1].begin()+1,chain[1].end());assert(chain[0].size()==depth[0]+depth[1]+1);
 for(size_t i=1;i<chain[0].size();i++)assert(p.checkmove(chain[0][i-1],chain[0][i]));
 std::cout<<"DISTANCE "<<depth[0]+depth[1]<<" meet "<<std::hex<<meet<<std::dec<<"\nPATH";for(U a:chain[0])std::cout<<" "<<std::hex<<a;std::cout<<std::dec<<"\n";
 return {true,depth[0]+depth[1],chain[0]};
}
unsigned direct(Pyramid const& p){assert(p.m<=21);std::vector<int> d(U(1)<<p.m,-1);std::queue<U> q;q.push(0);d[0]=0;while(!q.empty()){U a=q.front();q.pop();if(a==p.goal)return d[a];for(unsigned i=0;i<p.m;i++){U b=a^(U(1)<<i);if(d[b]>=0||!p.checkmove(a,b))continue;d[b]=d[a]+1;q.push(b);}}return std::numeric_limits<unsigned>::max();}
int main(int argc,char**argv){unsigned n=argc>1?std::stoul(argv[1]):8,cap=argc>2?std::stoul(argv[2]):10;Pyramid p(n,cap);
 if(p.m<=21){std::vector<bool> used(p.states);for(U s=0;s<=p.full;s++)if(unsigned(__builtin_popcountll(s))<=p.cap){R r=p.rank(s);assert(!used[r]);used[r]=true;U l=p.legal(s);for(unsigned i=0;i<p.m;i++)assert(bool((l>>i)&1)==p.checkmove(s,s^(U(1)<<i)));assert(p.canon(p.canon(s))==p.canon(s));}assert(std::all_of(used.begin(),used.end(),[](bool x){return x;}));}
 auto z=search(p);if(p.m<=21){unsigned d=direct(p);assert(z.reachable==(d!=std::numeric_limits<unsigned>::max()));if(z.reachable)assert(z.dist==d);std::cout<<"direct exhaustive comparison PASS\n";}
}
