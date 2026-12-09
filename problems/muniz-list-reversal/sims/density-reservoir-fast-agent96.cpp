#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <unordered_map>
#include <unordered_set>
#include <string>
#include <utility>
using namespace std;
using U128=__uint128_t;
struct Mask {
 U128 lo,hi;
 Mask(uint64_t x=0):lo(x),hi(0){}
 Mask(U128 x,U128 y):lo(x),hi(y){}
 explicit operator bool() const { return lo||hi; }
 bool operator==(Mask b)const{return lo==b.lo&&hi==b.hi;}
 bool operator!=(Mask b)const{return !(*this==b);}
 Mask operator&(Mask b)const{return {lo&b.lo,hi&b.hi};}
 Mask operator|(Mask b)const{return {lo|b.lo,hi|b.hi};}
 Mask operator~()const{return {~lo,~hi};}
 Mask operator-()const{return {-lo,~hi+U128(lo==0)};}
 Mask&operator|=(Mask b){lo|=b.lo;hi|=b.hi;return *this;}
 Mask&operator&=(Mask b){lo&=b.lo;hi&=b.hi;return *this;}
 Mask&operator-=(Mask b){hi-=b.hi+U128(lo<b.lo);lo-=b.lo;return *this;}
};
using W=vector<int>;using Path=vector<W>;
struct Hash { size_t operator()(Mask m)const{return uint64_t(m.lo)^uint64_t(m.lo>>64)*0x9e3779b97f4a7c15ull^uint64_t(m.hi)*0xc2b2ae3d27d4eb4full^uint64_t(m.hi>>64)*0x165667b19e3779f9ull;} };
int pc(Mask m){return __builtin_popcountll((uint64_t)m.lo)+__builtin_popcountll((uint64_t)(m.lo>>64))+__builtin_popcountll((uint64_t)m.hi)+__builtin_popcountll((uint64_t)(m.hi>>64));}
struct Cover {
 int n,a,b,r; bool triple; vector<Mask> paths; uint64_t nodes=0; uint64_t uses[7]={}; unordered_set<Mask,Hash> memo; bool exact=false;
 Cover(int n_,int a_,int b_,int r_,bool t):n(n_),a(a_),b(b_),r(r_),triple(t){}
 int cap()const{return n+int(triple);}
 Mask bit(int x){assert(x>=1&&x<=cap()&&cap()<=255);return x<=128?Mask(U128(1)<<(x-1),0):Mask(0,U128(1)<<(x-129));}
 bool validCap(const W&w,int c){Mask m=0;for(int x:w){if(x<1||x>c||(m&bit(x)))return false;m|=bit(x);}return !w.empty();}
 bool merge(const W&v,const W&w){if(v.size()!=w.size()+1)return false;for(size_t i=0;i+1<v.size();++i){bool ok=true;for(size_t j=0;j<w.size();++j){int want=j<i?v[j]:j==i?v[j]+v[j+1]:v[j+1];if(w[j]!=want){ok=false;break;}}if(ok)return true;}return false;}
 bool addAny(const Path&p,bool t){assert(p.front()==(t?W{n+1,a,b}:W{a,b})&&p.back()==(t?W{n+1,b,a}:W{b,a}));Mask m=0;for(size_t i=0;i<p.size();i++){if(!validCap(p[i],n+int(t)))return false;if(i)assert(merge(p[i-1],p[i])||merge(p[i],p[i-1]));for(int x:p[i])m|=bit(x);}m&=~(bit(a)|bit(b)|(t?bit(n+1):Mask(0)));for(Mask v:paths)if((v&m)==v)return false;paths.erase(remove_if(paths.begin(),paths.end(),[&](Mask v){return (v&m)==m;}),paths.end());paths.push_back(m);return true;}
 bool add(const Path&p){return addAny(p,false);}
 bool addTriple(const Path&p){assert(triple);return addAny(p,true);}
 // Exact hit recursion: each branch contains one element of a missed footprint.
 // A previously impossible hitting extension remains impossible as witnesses
 // are added (removing supersets preserves the hitting condition).
 bool hits(Mask chosen,int k,Mask&out){++nodes;if(memo.count(chosen))return false;Mask best=0;int sz=257;Mask dis=0;int dc=0;for(Mask m:paths)if(!(m&chosen)){int s=pc(m);if(s<sz){best=m;sz=s;}if(!(m&dis)){dis|=m;++dc;if(dc>k){memo.insert(chosen);return false;}}}if(sz==257){out=chosen;return true;}if(k==0||best==0){memo.insert(chosen);return false;}
  // High-coverage choices first; correctness unchanged.
  vector<pair<int,Mask>> opts;while(best){Mask low=best&(-best);best-=low;int cnt=0;for(Mask m:paths)if(!(m&chosen)&&(m&low))++cnt;opts.push_back({cnt,low});}
  sort(opts.begin(),opts.end(),[](auto x,auto y){return x.first>y.first;});
  for(auto [cnt,low]:opts)if(hits(chosen|low,k-1,out))return true;
  memo.insert(chosen);return false;
 }
 void simple(){int s=a+b;for(int x=s-n;x<=n;x++){if(x<=0||x==a||x==b||x==s-x)continue;int y=s-x;int u=abs(x-a),v=abs(x-b);W p=x>a?W{a,u,y}:W{x,u,b};W q=b>x?W{x,v,a}:W{b,v,y};add({{a,b},p,{x,y},q,{b,a}});}
 for(int x=1;x<b;x++){int y=b-x;add({{a,b},{a,x,y},{a+x,y},{x,a,y},{x,a+y},{x,y,a},{b,a}});}
 int d=b-a;for(int p=1;p<a;p++){int x=a-p;add({{a,b},{x,p,b},{x,p,d,a},{x,p+d,a},{b,a}});}
 if(triple)for(int x=1;x<=n+1-b;x++)addTriple({{n+1,a,b},{n+1-x,x,a,b},{n+1-x,a+x,b},{n+1-x,a+x,d,a},{n+1-x,b+x,a},{n+1-x,x,b,a},{n+1,b,a}});
 }
 bool allowed(Mask F,initializer_list<int> xs){for(int z:xs)if(z<1||z>cap()||(F&bit(z)))return false;return true;}
 bool buffer(Mask F){int d=b-a;for(int p=1;p<a;p++){int x=a-p;if(!allowed(F,{p,x,d+p}))continue;for(int q=1;q<a;q++){int y=a-q;int t=d+p+q;if(t>n)continue;if(!allowed(F,{d+q,y,t,q}))continue;if(add({{a,b},{x,p,b},{x,p,d+q,y},{x,t,y},{x,d+p,q,y},{b,q,y},{b,a}}))return true;}}return false;}
 // NEW: split the larger entry into 3 ordered pieces and commute a across each.
 bool three(Mask F){int h=n-a;for(int x=1;x<b;x++){if(x>h||!allowed(F,{x,a+x,b-x}))continue;for(int y=1;y<b-x;y++){int z=b-x-y;if(y>h||z>h||!allowed(F,{y,z,a+y,a+z}))continue;if(add({{a,b},{a,x,b-x},{a,x,y,z},{a+x,y,z},{x,a,y,z},{x,a+y,z},{x,y,a,z},{x,y,a+z},{x,y,z,a},{x,b-x,a},{b,a}}))return true;}}return false;}
 bool transfer(Mask F){int s=a+b;vector<int> prev(n+1,-1), queue{a};vector<W> via(n+1);prev[a]=a;for(size_t h=0;h<queue.size();h++){int x=queue[h],y=s-x;if(x==b){vector<int> chain;for(int z=b;;z=prev[z]){chain.push_back(z);if(z==a)break;}reverse(chain.begin(),chain.end());Path p{{a,b}};for(size_t i=1;i<chain.size();i++){int z=chain[i];p.push_back(via[z]);p.push_back({z,s-z});}return add(p);}
 for(int z=max(1,s-n);z<=n;z++){int w=s-z;if(prev[z]>=0||z==w||(F&(bit(z)|bit(w))))continue;int diff=abs(z-x);W t=z>x?W{x,diff,w}:W{z,diff,y};if(!validCap(t,n))continue;bool ok=true;for(int v:t)if(F&bit(v)){ok=false;break;}if(!ok)continue;prev[z]=x;via[z]=t;queue.push_back(z);}}return false;}
 // NEW: simultaneous two-front literal search, pair or movable-maximum triple.
 bool bfs(Mask F,bool t){using U=string;auto enc=[](const W&w){U z;for(int x:w)z.push_back((char)x);return z;};auto dec=[](const U&z){W w;for(unsigned char x:z)w.push_back(x);return w;};
 U start=enc(t?W{n+1,a,b}:W{a,b}),target=enc(t?W{n+1,b,a}:W{b,a});vector<U> front[2]={{start},{target}};unordered_map<U,U> prev[2]={{{start,{}}},{{target,{}}}};
 while(!front[0].empty()&&!front[1].empty()){
  if(prev[0].size()+prev[1].size()>2000000){exact=false;return false;}
  int side=front[0].size()<=front[1].size()?0:1;vector<U> next;U meet;
  for(const U&x:front[side]){
   auto ins=[&](W w){if(!validCap(w,n+int(t)))return;for(int v:w)if(F&bit(v))return;U z=enc(w);if(prev[side].emplace(z,x).second){if(prev[1-side].count(z))meet=z;next.push_back(z);}};
   W w=dec(x);
   for(size_t i=0;i+1<w.size()&&meet.empty();i++){W v=w;v[i]+=v[i+1];v.erase(v.begin()+i+1);ins(v);}
   for(size_t i=0;i<w.size()&&meet.empty();i++)for(int x=1;x<w[i]&&meet.empty();x++){W v=w;v[i]-=x;v.insert(v.begin()+i,x);ins(v);}
   if(!meet.empty())break;
  }
  if(!meet.empty()){
   Path p;for(U z=meet;!z.empty();z=prev[0].at(z))p.push_back(dec(z));reverse(p.begin(),p.end());for(U z=prev[1].at(meet);!z.empty();z=prev[1].at(z))p.push_back(dec(z));return addAny(p,t);
  }
  front[side]=move(next);
 }
 exact=true;return false;
 }
 bool run(){simple();Mask F=0;while(true){sort(paths.begin(),paths.end(),[](Mask x,Mask y){return pc(x)<pc(y);});if(!hits(0,r,F))return true;if(buffer(F)){uses[0]++;continue;}if(transfer(F)){uses[1]++;continue;}if(three(F)){uses[2]++;continue;}if(bfs(F,false)){uses[3]++;continue;}if(triple&&bfs(F,true)){uses[4]++;continue;}fprintf(stderr,"FAIL n=%d a=%d b=%d triple=%d exact=%d F=",n,a,b,triple,exact);for(int x=1;x<=cap();x++)if(F&bit(x))fprintf(stderr," %d",x);fputc('\n',stderr);return false;}}
};
int main(int argc,char**argv){assert(argc>=5);int lo=atoi(argv[1]),hi=atoi(argv[2]),r=atoi(argv[3]),mode=atoi(argv[4]);assert(lo>=3&&hi<=255&&lo<=hi&&r>=0&&mode>=0&&mode<=2);for(int N=lo;N<=hi;N++){uint64_t pairs=0,paths=0,nodes=0,u[7]={};bool tr=mode==2;int n=N-int(tr);int amin=argc>5?atoi(argv[5]):1,amax=argc>6?atoi(argv[6]):n-1;
 for(int a=amin;a<=min(amax,n-1);a++)for(int b=mode==1?n:a+1;b<=n;b++)if(a+b>N){Cover c(n,a,b,r,tr);if(!c.run())return 1;++pairs;paths+=c.paths.size();nodes+=c.nodes;for(int i=0;i<7;i++)u[i]+=c.uses[i];}
 if(argc==5){uint64_t want=0;for(int a=1;a<n;a++)for(int b=mode==1?n:a+1;b<=n;b++)if(a+b>N)++want;assert(pairs==want);}
 printf("N=%d r=%d mode=%d pairs=%llu paths=%llu nodes=%llu buffers=%llu transfers=%llu three=%llu pairbfs=%llu triplebfs=%llu PASS\n",N,r,mode,(unsigned long long)pairs,(unsigned long long)paths,(unsigned long long)nodes,(unsigned long long)u[0],(unsigned long long)u[1],(unsigned long long)u[2],(unsigned long long)u[3],(unsigned long long)u[4]);fflush(stdout);}}
