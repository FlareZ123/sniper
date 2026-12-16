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
using Mask=__uint128_t;
using W=vector<int>;using Path=vector<W>;
struct Hash { size_t operator()(Mask m)const{return uint64_t(m)^uint64_t(m>>64)*0x9e3779b97f4a7c15ull;} };
struct Cover {
 int n,a,b,r; bool triple; vector<Mask> paths; uint64_t nodes=0; int uses[4]={}; unordered_set<Mask,Hash> memo; bool exact=false;
 Cover(int n_,int a_,int b_,int r_,bool t):n(n_),a(a_),b(b_),r(r_),triple(t){}
 Mask bit(int x){assert(x>=1&&x<=n+int(triple)&&n+int(triple)<=128);return Mask(1)<<(x-1);}
 bool validCap(const W&w,int cap){Mask m=0;for(int x:w){if(x<1||x>cap||(m&bit(x)))return false;m|=bit(x);}return !w.empty();}
 bool valid(const W&w){return validCap(w,n);}
 bool merge(const W&v,const W&w){if(v.size()!=w.size()+1)return false;for(size_t i=0;i+1<v.size();++i){bool ok=true;for(size_t j=0;j<w.size();++j){int want=j<i?v[j]:j==i?v[j]+v[j+1]:v[j+1];if(w[j]!=want){ok=false;break;}}if(ok)return true;}return false;}
 bool add(const Path&p){assert(p.front()==W({a,b})&&p.back()==W({b,a}));Mask m=0;for(size_t i=0;i<p.size();i++){if(!valid(p[i]))return false;if(i)assert(merge(p[i-1],p[i])||merge(p[i],p[i-1]));for(int x:p[i])m|=bit(x);}m&=~(bit(a)|bit(b));for(Mask v:paths)if((v&m)==v)return false;paths.erase(remove_if(paths.begin(),paths.end(),[&](Mask v){return (v&m)==m;}),paths.end());paths.push_back(m);return true;}
 bool addTriple(const Path&p){assert(triple);assert(p.front()==W({n+1,a,b})&&p.back()==W({n+1,b,a}));Mask m=0;for(size_t i=0;i<p.size();i++){if(!validCap(p[i],n+1))return false;if(i)assert(merge(p[i-1],p[i])||merge(p[i],p[i-1]));for(int x:p[i])m|=bit(x);}m&=~(bit(a)|bit(b)|bit(n+1));for(Mask v:paths)if((v&m)==v)return false;paths.erase(remove_if(paths.begin(),paths.end(),[&](Mask v){return (v&m)==m;}),paths.end());paths.push_back(m);return true;}
 bool tripleBfs(Mask F){
  using U=string;auto enc=[](const W&w){U z;for(int x:w)z.push_back((char)x);return z;};auto dec=[](const U&z){W w;for(unsigned char x:z)w.push_back(x);return w;};
  U start=enc({n+1,a,b}),target=enc({n+1,b,a});vector<U> front[2]={{start},{target}};unordered_map<U,U> prev[2]={{{start,{}}},{{target,{}}}};
  while(!front[0].empty()&&!front[1].empty()){
   if(prev[0].size()+prev[1].size()>2000000){fprintf(stderr," TRIPLE CUTOFF ");return false;}
   int side=front[0].size()<=front[1].size()?0:1;vector<U> next;U meet;
   for(const U&x:front[side]){
    auto ins=[&](W w){if(!validCap(w,n+1))return;for(int v:w)if(F&bit(v))return;U z=enc(w);if(prev[side].emplace(z,x).second){if(prev[1-side].count(z))meet=z;next.push_back(z);}};
    W w=dec(x);
    for(size_t i=0;i+1<w.size()&&meet.empty();i++){W v=w;v[i]+=v[i+1];v.erase(v.begin()+i+1);ins(v);}
    for(size_t i=0;i<w.size()&&meet.empty();i++)for(int t=1;t<w[i]&&meet.empty();t++){W v=w;v[i]-=t;v.insert(v.begin()+i,t);ins(v);}
    if(!meet.empty())break;
   }
   if(!meet.empty()){
    Path p;for(U z=meet;!z.empty();z=prev[0].at(z))p.push_back(dec(z));reverse(p.begin(),p.end());for(U z=prev[1].at(meet);!z.empty();z=prev[1].at(z))p.push_back(dec(z));return addTriple(p);
   }
   front[side]=move(next);
  }
  fprintf(stderr," TRIPLE COMPONENT EXHAUSTED sizes=%zu,%zu ",prev[0].size(),prev[1].size());return false;
 }
 int pc(Mask m){return __builtin_popcountll((uint64_t)m)+__builtin_popcountll((uint64_t)(m>>64));}
 bool hits(Mask chosen,int k,Mask&out){++nodes;if(memo.count(chosen))return false;Mask best=0;int sz=129;Mask dis=0;int dc=0;for(Mask m:paths)if(!(m&chosen)){int s=pc(m);if(s<sz){best=m;sz=s;}if(!(m&dis)){dis|=m;++dc;if(dc>k){memo.insert(chosen);return false;}}}if(sz==129){out=chosen;return true;}if(k==0||best==0){memo.insert(chosen);return false;}while(best){Mask low=best&(-best);best-=low;if(hits(chosen|low,k-1,out))return true;}memo.insert(chosen);return false;}
 void simple(){int s=a+b;for(int x=s-n;x<=n;x++){if(x<=0||x==a||x==b||x==s-x)continue;int y=s-x;int u=abs(x-a),v=abs(x-b);W p=x>a?W{a,u,y}:W{x,u,b};W q=b>x?W{x,v,a}:W{b,v,y};add({{a,b},p,{x,y},q,{b,a}});}
 for(int x=1;x<b;x++){int y=b-x;add({{a,b},{a,x,y},{a+x,y},{x,a,y},{x,a+y},{x,y,a},{b,a}});}
 int d=b-a;for(int p=1;p<a;p++){int x=a-p;add({{a,b},{x,p,b},{x,p,d,a},{x,p+d,a},{b,a}});}
 }
 bool buffer(Mask F){int d=b-a;for(int p=1;p<a;p++){int x=a-p;for(int q=1;q<a;q++){int y=a-q;int t=d+p+q;if(t>n)continue;int v[]={x,p,d+q,y,t,d+p,q};bool ok=true;for(int z:v)if(z<1||z>n||(F&bit(z))){ok=false;break;}if(!ok)continue;if(add({{a,b},{x,p,b},{x,p,d+q,y},{x,t,y},{x,d+p,q,y},{b,q,y},{b,a}}))return true;}}return false;}
 bool transfer(Mask F){int s=a+b;vector<int> prev(n+1,-1), queue{a};vector<W> via(n+1);prev[a]=a;for(size_t h=0;h<queue.size();h++){int x=queue[h],y=s-x;if(x==b){vector<int> chain;for(int z=b;;z=prev[z]){chain.push_back(z);if(z==a)break;}reverse(chain.begin(),chain.end());Path p{{a,b}};for(size_t i=1;i<chain.size();i++){int z=chain[i];p.push_back(via[z]);p.push_back({z,s-z});}return add(p);}
 for(int z=max(1,s-n);z<=n;z++){int w=s-z;if(prev[z]>=0||z==w||(F&(bit(z)|bit(w))))continue;int diff=abs(z-x);W t=z>x?W{x,diff,w}:W{z,diff,y};if(!valid(t))continue;bool ok=true;for(int v:t)if(F&bit(v)){ok=false;break;}if(!ok)continue;prev[z]=x;via[z]=t;queue.push_back(z);}}return false;}
 bool bfs(Mask F){using U=string;auto enc=[](const W&w){U z;for(int x:w)z.push_back((char)x);return z;};auto dec=[](const U&z){W w;for(unsigned char x:z)w.push_back(x);return w;};U start=enc({a,b}),target=enc({b,a});vector<U> queue{start};unordered_map<U,U> prev{{start,{}}};auto ins=[&](const U&x,W w){if(!valid(w))return;for(int v:w)if(F&bit(v))return;U z=enc(w);if(prev.emplace(z,x).second)queue.push_back(z);};for(size_t h=0;h<queue.size();h++){if(queue.size()>1000000){exact=false;return false;}U x=queue[h];if(x==target){Path p;for(U z=x;!z.empty();z=prev.at(z))p.push_back(dec(z));reverse(p.begin(),p.end());return this->add(p);}W w=dec(x);for(size_t i=0;i+1<w.size();i++){W v=w;v[i]+=v[i+1];v.erase(v.begin()+i+1);ins(x,v);}for(size_t i=0;i<w.size();i++)for(int t=1;t<w[i];t++){W v=w;v[i]-=t;v.insert(v.begin()+i,t);ins(x,v);}}exact=true;if(!triple)fprintf(stderr," complete component %zu states ",queue.size());return false;}
 bool run(){simple();Mask F=0;while(true){memo.clear();sort(paths.begin(),paths.end(),[&](Mask x,Mask y){return pc(x)<pc(y);});if(!hits(0,r,F))return true;if(buffer(F)){uses[0]++;continue;}if(transfer(F)){uses[1]++;continue;}if(bfs(F)){uses[2]++;continue;}if(triple&&tripleBfs(F)){uses[3]++;continue;}fprintf(stderr,"FAIL n=%d a=%d b=%d exact=%d F=",n,a,b,exact);for(int x=1;x<=n;x++)if(F&bit(x))fprintf(stderr," %d",x);fputc('\n',stderr);return false;}}
};
int main(int argc,char**argv){assert(argc==4||argc==6);int lo=atoi(argv[1]),hi=atoi(argv[2]),r=atoi(argv[3]);assert(lo>=3&&hi<128&&lo<=hi&&r>=0);for(int N=lo;N<=hi;N++){uint64_t pairs=0,paths=0,nodes=0,u[4]={};int al=argc==6?atoi(argv[4]):1,ah=argc==6?atoi(argv[5]):N-2;for(int a=al;a<=ah;a++)for(int b=a+1;b<N;b++)if(a+b>N){Cover c(N-1,a,b,r,true);if(!c.run())return 1;++pairs;paths+=c.paths.size();nodes+=c.nodes;for(int i=0;i<4;i++)u[i]+=c.uses[i];}if(argc==4){uint64_t expect=0;for(int a=1;a<N-1;a++)for(int b=a+1;b<N;b++)if(a+b>N)++expect;assert(pairs==expect);}printf("N=%d r=%d pairs=%llu paths=%llu nodes=%llu buffers=%llu transfers=%llu pairbfs=%llu triplebfs=%llu PASS\n",N,r,(unsigned long long)pairs,(unsigned long long)paths,(unsigned long long)nodes,(unsigned long long)u[0],(unsigned long long)u[1],(unsigned long long)u[2],(unsigned long long)u[3]);fflush(stdout);}}
