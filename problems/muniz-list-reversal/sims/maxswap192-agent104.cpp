#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <unordered_map>
#include <unordered_set>
#include <string>
#include <chrono>
using namespace std;
// Exact 192-bit set, with no shifts beyond a limb's width.
struct Mask {
 __uint128_t lo; uint64_t hi;
 Mask(uint64_t x=0):lo(x),hi(0){}
 Mask(__uint128_t x,uint64_t y):lo(x),hi(y){}
 explicit operator bool() const { return lo||hi; }
 bool operator==(Mask b)const{return lo==b.lo&&hi==b.hi;}
 bool operator!=(Mask b)const{return !(*this==b);}
 Mask operator&(Mask b)const{return {lo&b.lo,hi&b.hi};}
 Mask operator|(Mask b)const{return {lo|b.lo,hi|b.hi};}
 Mask operator~()const{return {~lo,~hi};}
 Mask operator-()const{return {-lo,~hi+uint64_t(lo==0)};}
 Mask&operator|=(Mask b){lo|=b.lo;hi|=b.hi;return *this;}
 Mask&operator&=(Mask b){lo&=b.lo;hi&=b.hi;return *this;}
 Mask&operator-=(Mask b){hi-=b.hi+uint64_t(lo<b.lo);lo-=b.lo;return *this;}
};
using W=vector<int>;using Path=vector<W>;
struct Hash { size_t operator()(Mask m)const{return uint64_t(m.lo)^uint64_t(m.lo>>64)*0x9e3779b97f4a7c15ull^m.hi*0xc2b2ae3d27d4eb4full;} };
struct Cover {
 int n,a,b,r; vector<Mask> paths; uint64_t nodes=0; int uses[3]={}; unordered_set<Mask,Hash> memo; bool exact=false;
 Cover(int n_,int a_,int b_,int r_):n(n_),a(a_),b(b_),r(r_){}
 Mask bit(int x){assert(x>=1&&x<=n&&n<=192);return x<=128?Mask(__uint128_t(1)<<(x-1),0):Mask(0,uint64_t(1)<<(x-129));}
 bool valid(const W&w){Mask m=0;for(int x:w){if(x<1||x>n||(m&bit(x)))return false;m|=bit(x);}return !w.empty();}
 bool merge(const W&v,const W&w){if(v.size()!=w.size()+1)return false;for(size_t i=0;i+1<v.size();++i){bool ok=true;for(size_t j=0;j<w.size();++j){int want=j<i?v[j]:j==i?v[j]+v[j+1]:v[j+1];if(w[j]!=want){ok=false;break;}}if(ok)return true;}return false;}
 bool add(const Path&p){assert(p.front()==W({a,b})&&p.back()==W({b,a}));Mask m=0;for(size_t i=0;i<p.size();i++){if(!valid(p[i]))return false;if(i)assert(merge(p[i-1],p[i])||merge(p[i],p[i-1]));for(int x:p[i])m|=bit(x);}m&=~(bit(a)|bit(b));for(Mask v:paths)if((v&m)==v)return false;paths.erase(remove_if(paths.begin(),paths.end(),[&](Mask v){return (v&m)==m;}),paths.end());paths.push_back(m);return true;}
 int pc(Mask m){return __builtin_popcountll((uint64_t)m.lo)+__builtin_popcountll((uint64_t)(m.lo>>64))+__builtin_popcountll(m.hi);}
 bool hits(Mask chosen,int k,Mask&out){++nodes;if(memo.count(chosen))return false;Mask best=0;int sz=193;Mask dis=0;int dc=0;for(Mask m:paths)if(!(m&chosen)){int s=pc(m);if(s<sz){best=m;sz=s;}if(!(m&dis)){dis|=m;++dc;if(dc>k){memo.insert(chosen);return false;}}}if(sz==193){out=chosen;return true;}if(k==0||best==0){memo.insert(chosen);return false;}while(best){Mask low=best&(-best);best-=low;if(hits(chosen|low,k-1,out))return true;}memo.insert(chosen);return false;}
 void simple(){int s=a+b;for(int x=s-n;x<=n;x++){if(x<=0||x==a||x==b||x==s-x)continue;int y=s-x;int u=abs(x-a),v=abs(x-b);W p=x>a?W{a,u,y}:W{x,u,b};W q=b>x?W{x,v,a}:W{b,v,y};add({{a,b},p,{x,y},q,{b,a}});}
 for(int x=1;x<b;x++){int y=b-x;add({{a,b},{a,x,y},{a+x,y},{x,a,y},{x,a+y},{x,y,a},{b,a}});}
 int d=b-a;for(int p=1;p<a;p++){int x=a-p;add({{a,b},{x,p,b},{x,p,d,a},{x,p+d,a},{b,a}});}
 }
 bool buffer(Mask F){int d=b-a;for(int p=1;p<a;p++){int x=a-p;for(int q=1;q<a;q++){int y=a-q;int t=d+p+q;if(t>n)continue;int v[]={x,p,d+q,y,t,d+p,q};bool ok=true;for(int z:v)if(z<1||z>n||(F&bit(z))){ok=false;break;}if(!ok)continue;if(add({{a,b},{x,p,b},{x,p,d+q,y},{x,t,y},{x,d+p,q,y},{b,q,y},{b,a}}))return true;}}return false;}
 bool transfer(Mask F){int s=a+b;vector<int> prev(n+1,-1), queue{a};vector<W> via(n+1);prev[a]=a;for(size_t h=0;h<queue.size();h++){int x=queue[h],y=s-x;if(x==b){vector<int> chain;for(int z=b;;z=prev[z]){chain.push_back(z);if(z==a)break;}reverse(chain.begin(),chain.end());Path p{{a,b}};for(size_t i=1;i<chain.size();i++){int z=chain[i];p.push_back(via[z]);p.push_back({z,s-z});}return add(p);}
 for(int z=max(1,s-n);z<=n;z++){int w=s-z;if(prev[z]>=0||z==w||(F&(bit(z)|bit(w))))continue;int diff=abs(z-x);W t=z>x?W{x,diff,w}:W{z,diff,y};if(!valid(t))continue;bool ok=true;for(int v:t)if(F&bit(v)){ok=false;break;}if(!ok)continue;prev[z]=x;via[z]=t;queue.push_back(z);}}return false;}
 bool bfs(Mask F){using U=string;auto enc=[](const W&w){U z;for(int x:w)z.push_back((char)x);return z;};auto dec=[](const U&z){W w;for(unsigned char x:z)w.push_back(x);return w;};U start=enc({a,b}),target=enc({b,a});vector<U> queue{start};unordered_map<U,U> prev{{start,{}}};auto ins=[&](const U&x,W w){if(!valid(w))return;for(int v:w)if(F&bit(v))return;U z=enc(w);if(prev.emplace(z,x).second)queue.push_back(z);};for(size_t h=0;h<queue.size();h++){if(queue.size()>1000000){exact=false;return false;}U x=queue[h];if(x==target){Path p;for(U z=x;!z.empty();z=prev.at(z))p.push_back(dec(z));reverse(p.begin(),p.end());return this->add(p);}W w=dec(x);for(size_t i=0;i+1<w.size();i++){W v=w;v[i]+=v[i+1];v.erase(v.begin()+i+1);ins(x,v);}for(size_t i=0;i<w.size();i++)for(int t=1;t<w[i];t++){W v=w;v[i]-=t;v.insert(v.begin()+i,t);ins(x,v);}}exact=true;fprintf(stderr," complete component %zu states ",queue.size());return false;}
 bool run(){simple();Mask F=0;while(true){memo.clear();sort(paths.begin(),paths.end(),[&](Mask x,Mask y){return pc(x)<pc(y);});if(!hits(0,r,F))return true;if(buffer(F)){uses[0]++;continue;}if(transfer(F)){uses[1]++;continue;}if(bfs(F)){uses[2]++;continue;}fprintf(stderr,"FAIL n=%d a=%d b=%d exact=%d F=",n,a,b,exact);for(int x=1;x<=n;x++)if(F&bit(x))fprintf(stderr," %d",x);fputc('\n',stderr);return false;}}
};
int main(int argc,char**argv){assert(argc>=4);int lo=atoi(argv[1]),hi=atoi(argv[2]),r=atoi(argv[3]);bool maxonly=argc<5||atoi(argv[4])!=0;assert(lo>=3&&hi<=192&&lo<=hi&&r>=0);for(int n=lo;n<=hi;n++){uint64_t pairs=0,paths=0,nodes=0,u[3]={};for(int a=1;a<n;a++)for(int b=maxonly?n:a+1;b<=n;b++)if(a+b>n){Cover c(n,a,b,r);if(!c.run())return 1;++pairs;paths+=c.paths.size();nodes+=c.nodes;for(int i=0;i<3;i++)u[i]+=c.uses[i];}assert(pairs==(maxonly?uint64_t(n-1):uint64_t(n/2)*((n+1)/2)));printf("n=%d r=%d pairs=%llu paths=%llu nodes=%llu buffers=%llu transfers=%llu bfs=%llu PASS\n",n,r,(unsigned long long)pairs,(unsigned long long)paths,(unsigned long long)nodes,(unsigned long long)u[0],(unsigned long long)u[1],(unsigned long long)u[2]);fflush(stdout);}}
