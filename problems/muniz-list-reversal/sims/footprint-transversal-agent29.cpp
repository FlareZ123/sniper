// Independent high-sum pair certificate: find a family of legal local paths
// whose transient footprints have transversal number > r.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
using namespace std;
using Mask=__uint128_t;
using W=vector<int>;using Path=vector<W>;
struct Cover {
 int n,a,b,r; vector<Mask> paths; uint64_t nodes=0; int uses[3]={};
 Mask bit(int x){assert(x>=1&&x<=n&&n<=128);return Mask(1)<<(x-1);}
 bool valid(const W&w){Mask m=0;for(int x:w){if(x<1||x>n||(m&bit(x)))return false;m|=bit(x);}return !w.empty();}
 bool merge(const W&v,const W&w){if(v.size()!=w.size()+1)return false;for(size_t i=0;i+1<v.size();++i){bool ok=true;for(size_t j=0;j<w.size();++j){int want=j<i?v[j]:j==i?v[j]+v[j+1]:v[j+1];if(w[j]!=want){ok=false;break;}}if(ok)return true;}return false;}
 bool add(const Path&p){assert(p.front()==W({a,b})&&p.back()==W({b,a}));Mask m=0;for(size_t i=0;i<p.size();i++){if(!valid(p[i]))return false;if(i)assert(merge(p[i-1],p[i])||merge(p[i],p[i-1]));for(int x:p[i])m|=bit(x);}m&=~(bit(a)|bit(b));for(Mask v:paths)if((v&m)==v)return false;paths.erase(remove_if(paths.begin(),paths.end(),[&](Mask v){return (v&m)==m;}),paths.end());paths.push_back(m);return true;}
 int pc(Mask m){return __builtin_popcountll((uint64_t)m)+__builtin_popcountll((uint64_t)(m>>64));}
 // Returns true iff an at-most-k blocker set hitting all paths exists.
 // If yes, return one such set in out. Otherwise every blocker set misses a path.
 bool hits(Mask chosen,int k,Mask&out){++nodes;Mask best=0;int sz=129;for(Mask m:paths)if(!(m&chosen)){int s=pc(m);if(s<sz){best=m;sz=s;}}if(sz==129){out=chosen;return true;}if(k==0||best==0)return false;while(best){Mask low=best&(-best);best-=low;if(hits(chosen|low,k-1,out))return true;}return false;}
 // Enumerate 4-move routes via a 2-entry intermediate; 6-move one-buffer
 // routes; and 6-move two-buffer routes in arbitrary orientations.
 void simple(){int s=a+b;for(int x=s-n;x<=n;x++){if(x<=0||x==a||x==b||x==s-x)continue;int y=s-x;int u=abs(x-a),v=abs(x-b);W p=x>a?W{a,u,y}:W{x,u,b};W q=b>x?W{x,v,a}:W{b,v,y};add({{a,b},p,{x,y},q,{b,a}});}
 for(int x=1;x<b;x++){int y=b-x;add({{a,b},{a,x,y},{a+x,y},{x,a,y},{x,a+y},{x,y,a},{b,a}});}
 int d=b-a;for(int p=1;p<a;p++){int x=a-p;add({{a,b},{x,p,b},{x,p,d,a},{x,p+d,a},{b,a}});}
 }
 // Greedy extension on a current small hitting set. Only legal routes are
 // added. This search never treats a missed witness as success.
 bool buffer(Mask F){int d=b-a;for(int p=1;p<a;p++){int x=a-p;for(int q=1;q<a;q++){int y=a-q;int t=d+p+q;if(t>n)continue;int v[]={x,p,d+q,y,t,d+p,q};bool ok=true;for(int z:v)if(z<1||z>n||(F&bit(z))){ok=false;break;}if(!ok)continue;if(add({{a,b},{x,p,b},{x,p,d+q,y},{x,t,y},{x,d+p,q,y},{b,q,y},{b,a}}))return true;}}return false;}
 // Alternative 2-entry transfer graph, generated only for one explicit F.
 bool transfer(Mask F){int s=a+b;vector<int> prev(n+1,-1), queue{a};vector<W> via(n+1);prev[a]=a;for(size_t h=0;h<queue.size();h++){int x=queue[h],y=s-x;if(x==b){vector<int> chain;for(int z=b;;z=prev[z]){chain.push_back(z);if(z==a)break;}reverse(chain.begin(),chain.end());Path p{{a,b}};for(size_t i=1;i<chain.size();i++){int z=chain[i];p.push_back(via[z]);p.push_back({z,s-z});}return add(p);}
 for(int z=max(1,s-n);z<=n;z++){int w=s-z;if(prev[z]>=0||z==w||(F&(bit(z)|bit(w))))continue;int diff=abs(z-x);W t=z>x?W{x,diff,w}:W{z,diff,y};if(!valid(t))continue;bool ok=true;for(int v:t)if(F&bit(v)){ok=false;break;}if(!ok)continue;prev[z]=x;via[z]=t;queue.push_back(z);}}
 return false;}
 // Exact BFS fallback with at most six local entries; positive certificates
 // only. Packed encoding uses base 128 with 7 bits per entry, 0 terminator.
 bool bfs(Mask F);
 bool run(){simple();Mask F=0;while(hits(0,r,F)){if(buffer(F)){uses[0]++;continue;}if(transfer(F)){uses[1]++;continue;}if(bfs(F)){uses[2]++;continue;}fprintf(stderr,"FAIL n=%d a=%d b=%d F=",n,a,b);for(int x=1;x<=n;x++)if(F&bit(x))fprintf(stderr," %d",x);fputc('\n',stderr);return false;}return true;}
};
#include <unordered_map>
bool Cover::bfs(Mask F){using U=uint64_t;auto enc=[](const W&w){U z=0;for(int x:w)z=(z<<7)|x;return z;};auto dec=[](U z){W w;while(z){w.push_back(z&127);z>>=7;}reverse(w.begin(),w.end());return w;};assert(n<128);U start=enc({a,b}),target=enc({b,a});vector<U> queue{start};unordered_map<U,U> prev{{start,0}};auto add=[&](U x,W w){if(!valid(w))return;for(int v:w)if(F&bit(v))return;U z=enc(w);if(prev.emplace(z,x).second)queue.push_back(z);};for(size_t h=0;h<queue.size();h++){U x=queue[h];if(x==target){Path p;for(U z=x;z;z=prev.at(z))p.push_back(dec(z));reverse(p.begin(),p.end());return this->add(p);}W w=dec(x);for(size_t i=0;i+1<w.size();i++){W v=w;v[i]+=v[i+1];v.erase(v.begin()+i+1);add(x,v);}if(w.size()<6)for(size_t i=0;i<w.size();i++)for(int t=1;t<w[i];t++){W v=w;v[i]-=t;v.insert(v.begin()+i,t);add(x,v);}}return false;}
int main(int argc,char**argv){assert(argc==4);int lo=atoi(argv[1]),hi=atoi(argv[2]),r=atoi(argv[3]);assert(lo>=3&&hi<128&&lo<=hi&&r>=0);for(int n=lo;n<=hi;n++){uint64_t pairs=0,paths=0,nodes=0,u[3]={};for(int a=1;a<n;a++)for(int b=a+1;b<=n;b++)if(a+b>n){Cover c{n,a,b,r,{}};if(!c.run())return 1;++pairs;paths+=c.paths.size();nodes+=c.nodes;for(int i=0;i<3;i++)u[i]+=c.uses[i];}assert(pairs==uint64_t(n/2)*((n+1)/2));printf("n=%d r=%d pairs=%llu minimal_footprints=%llu transversal_nodes=%llu buffers=%llu transfers=%llu bfs=%llu PASS\n",n,r,(unsigned long long)pairs,(unsigned long long)paths,(unsigned long long)nodes,(unsigned long long)u[0],(unsigned long long)u[1],(unsigned long long)u[2]);fflush(stdout);}}
