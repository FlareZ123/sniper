#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <map>
#include <queue>
#include <set>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=uint16_t;
using State=array<Mask,5>;
struct Constraints {
 vector<Mask> classes,lines;
 bool operator<(const Constraints& b)const{return tie(classes,lines)<tie(b.classes,b.lines);}
};
int h,p,k,n,budget; Mask full; State src{};
vector<State> states; vector<vector<int>> edges;
unordered_map<uint64_t,int> ids;
vector<int> gd; int origin,goal;
vector<Mask> required;
vector<Mask> rowMasks;
vector<int> sizes;
uint64_t nodes=0; unordered_set<string> seen;
bool hard;
int bc(Mask m){return __builtin_popcount((unsigned)m);}
uint64_t key(const State&s){uint64_t z=0;for(int i=0;i<k;i++)z|=uint64_t(s[i])<<(n*i);return z;}
int nclasses(Mask m,const Constraints&c){int q=0;for(Mask t:c.classes)q+=bool(t&m);return q;}
bool forbidden(Mask m,const Constraints&c){if(nclasses(m,c)<bc(m))return true;if(bc(m)==3)for(Mask t:c.lines)if((m&t)==m)return true;return false;}
string ckey(const Constraints& c){string s;for(auto m:c.classes){s+=char(m&255);s+=char(m>>8);}s+='\0';s+='\0';for(auto m:c.lines){s+=char(m&255);s+=char(m>>8);}return s;}
void join(Constraints&c,Mask a,Mask b){c.classes.erase(find(c.classes.begin(),c.classes.end(),a));c.classes.erase(find(c.classes.begin(),c.classes.end(),b));c.classes.push_back(a|b);}
void normalize(Constraints c,vector<Constraints>&out){
 if(hard)for(auto m:c.classes)if(bc(m)>2)return;
 for(auto&l:c.lines)for(auto m:c.classes)if(l&m)l|=m;
 c.lines.erase(remove_if(c.lines.begin(),c.lines.end(),[&](Mask l){return nclasses(l,c)<3;}),c.lines.end());
 for(auto b:required)if(forbidden(b,c))return;
 for(size_t i=0;i<c.lines.size();i++)for(size_t j=i+1;j<c.lines.size();j++)if(nclasses(c.lines[i]&c.lines[j],c)>=2){
   vector<Mask> common;for(auto x:c.classes)if(x&c.lines[i]&c.lines[j])common.push_back(x);assert(common.size()>=2);
   // Common current classes may be actually parallel; otherwise two independent common points force one line.
   auto d=c;join(d,common[0],common[1]);normalize(move(d),out);
   c.lines[i]|=c.lines[j];c.lines.erase(c.lines.begin()+j);normalize(move(c),out);return;
 }
 sort(c.classes.begin(),c.classes.end());sort(c.lines.begin(),c.lines.end());out.push_back(move(c));
}
vector<Constraints> extend(const Constraints&old,Mask t){
 assert(!forbidden(t,old));vector<Constraints> out;
 if(bc(t)==2){vector<Mask> ps;for(auto m:old.classes)if(m&t)ps.push_back(m);assert(ps.size()==2);auto c=old;join(c,ps[0],ps[1]);normalize(move(c),out);}
 else {auto c=old;c.lines.push_back(t);normalize(move(c),out);}
 sort(out.begin(),out.end());out.erase(unique(out.begin(),out.end(),[](auto const&a,auto const&b){return !(a<b)&&!(b<a);}),out.end());return out;
}
void gen(int i,Mask left,State s){if(i==k-1){assert(bc(left)==sizes[i]);s[i]=left;ids[key(s)]=states.size();states.push_back(s);return;}for(Mask t=left;t;t=(t-1)&left)if(bc(t)==sizes[i]){s[i]=t;gen(i+1,left^t,s);}}
void setup(int holes,int q){h=holes;p=q;k=h+p;n=3*h+2*p;budget=n-3;full=(1<<n)-1;hard=p>=2;sizes.assign(h,3);for(int i=0;i<p;i++)sizes.push_back(2);int pos=0;for(int i=0;i<k;i++){src[i]=((1<<sizes[i])-1)<<pos;pos+=sizes[i];}gen(0,full,{});edges.resize(states.size());for(int u=0;u<(int)states.size();u++){auto s=states[u];for(int i=0;i<k;i++)for(int j=i+1;j<k;j++)for(Mask a=s[i];a;a&=a-1)for(Mask b=s[j];b;b&=b-1){Mask m=(a&-a)|(b&-b);auto t=s;t[i]^=m;t[j]^=m;edges[u].push_back(ids.at(key(t)));}}origin=ids.at(key(src));for(Mask t=1;t<=full;t++)if(bc(t)==2||bc(t)==3)rowMasks.push_back(t);}
void setgoal(int g){goal=g;gd.assign(states.size(),-1);queue<int>q;q.push(g);gd[g]=0;while(!q.empty()){int u=q.front();q.pop();for(int v:edges[u])if(gd[v]<0){gd[v]=gd[u]+1;q.push(v);}}
 required.clear();for(int i=0;i<k;i++){required.push_back(src[i]);required.push_back(states[g][i]);if(hard){Mask m=src[i]|states[g][i];for(Mask a=m;a;a&=a-1)for(Mask b=a&(a-1);b;b&=b-1)required.push_back((a&-a)|(b&-b));}}
 sort(required.begin(),required.end());required.erase(unique(required.begin(),required.end()),required.end());
}
// DP over paths of length <= budget. Nonnegative risk counts possible first-failure children.
vector<int> findpath(const Constraints&c,vector<vector<Constraints>>&ext){
 vector<int> risk(full+1,-2);ext.resize(full+1);
 for(auto m:rowMasks)if(!forbidden(m,c)){ext[m]=extend(c,m);risk[m]=ext[m].size();}
 vector<int> cr(states.size(),0);for(int u=0;u<(int)states.size();u++){for(int i=0;i<k;i++){int v=risk[states[u][i]];if(v<0){cr[u]=-1;break;}cr[u]+=v;}}
 const int INF=1000000;int best=INF,bestl=-1;vector<vector<int>>pred(budget+1,vector<int>(states.size(),-1));vector<int>d(states.size(),INF),e(states.size(),INF),active{origin};d[origin]=0;
 for(int l=1;l<=budget;l++){
  vector<int> next;
  for(int u:active)if(d[u]<best)for(int v:edges[u])if(cr[v]>=0&&gd[v]<=budget-l){int z=d[u]+cr[v];if(z>=best||z>=e[v])continue;if(e[v]==INF)next.push_back(v);e[v]=z;pred[l][v]=u;}
  if(e[goal]<best){best=e[goal];bestl=l;}if(best==0)break;
  for(int u:active)d[u]=INF;
  d.swap(e);active.swap(next);if(active.empty())break;
 }
 if(bestl<0)return {};
 vector<int>path;int u=goal;for(int l=bestl;l>0;l--){path.push_back(u);u=pred[l][u];assert(u>=0);}assert(u==origin);path.push_back(origin);reverse(path.begin(),path.end());return path;
}
bool solve(const Constraints&c){if(!seen.insert(ckey(c)).second)return true;nodes++;vector<vector<Constraints>>ext;auto path=findpath(c,ext);if(path.empty()){cerr<<"FAIL target=";for(int i=0;i<k;i++)cerr<<states[goal][i]<<',';cerr<<" classes=";for(auto m:c.classes)cerr<<m<<',';cerr<<" lines=";for(auto m:c.lines)cerr<<m<<',';cerr<<"\n";return false;}set<Constraints>children;for(int u:path)for(int i=0;i<k;i++)for(auto const&v:ext[states[u][i]])children.insert(v);for(auto const&v:children)if(!solve(v))return false;return true;}
vector<int> canon(const State&s){vector<int>a(k*k),best;for(int i=0;i<k;i++)for(int j=0;j<k;j++)a[i*k+j]=bc(src[i]&s[j]);best=a;vector<int> q(k);for(int i=0;i<k;i++)q[i]=i;do{bool ok=true;for(int i=0;i<k;i++)if(sizes[i]!=sizes[q[i]])ok=false;if(!ok)continue;vector<int>b(k*k);for(int i=0;i<k;i++)for(int j=0;j<k;j++)b[i*k+j]=a[q[i]*k+q[j]];best=min(best,b);}while(next_permutation(q.begin(),q.end()));return best;}
bool hardtype(const State&s){if(!hard)return true;for(int i=0;i<k;i++)if(src[i]&s[i])return false;Mask H=0,J=0;for(int i=0;i<h;i++){H|=src[i];J|=s[i];}for(int i=h;i<k;i++)if(!(s[i]&H)||!(src[i]&J))return false;return true;}
int main(int argc,char**argv){int holes=argc>1?atoi(argv[1]):1,q=argc>2?atoi(argv[2]):1;assert((holes==1&&q>=1&&q<=3)||(holes==2&&q>=1&&q<=2));setup(holes,q);int start=argc>3?atoi(argv[3]):0, end=argc>4?atoi(argv[4]):100000;map<vector<int>,int>roots;for(int g=0;g<(int)states.size();g++)if(hardtype(states[g]))roots.emplace(canon(states[g]),g);cerr<<"h="<<h<<" p="<<p<<" n="<<n<<" states="<<states.size()<<" roots="<<roots.size()<<" budget="<<budget<<"\n";uint64_t total=0;int t=0,passed=0;for(auto const&[typ,g]:roots){int index=t++;if(index<start||index>=end)continue;if(g==origin){cout<<"PASS "<<index<<" identity\n";passed++;continue;}setgoal(g);nodes=0;seen.clear();Constraints c;for(int i=0;i<n;i++)c.classes.push_back(1<<i);if(!solve(c))return 1;total+=nodes;passed++;cout<<"PASS "<<index<<" type=";for(auto x:typ)cout<<x;cout<<" nodes="<<nodes<<" relaxed="<<gd[origin]<<endl;}cout<<"PASS selected="<<passed<<" total_nodes="<<total<<endl;}
