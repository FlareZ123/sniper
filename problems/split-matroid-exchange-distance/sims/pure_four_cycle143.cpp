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
using Mask=uint32_t;
using State=array<Mask,12>;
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

int nclasses(Mask m,const Constraints&c){int q=0;for(Mask t:c.classes)q+=bool(t&m);return q;}
bool forbidden(Mask m,const Constraints&c){if(nclasses(m,c)<bc(m))return true;if(bc(m)==3)for(Mask t:c.lines)if((m&t)==m)return true;return false;}
string ckey(const Constraints& c){string s;auto add=[&](Mask m){for(int j=0;j<4;j++)s+=char(m>>(8*j));};for(auto m:c.classes)add(m);add(0);for(auto m:c.lines)add(m);return s;}
void join(Constraints&c,Mask a,Mask b){c.classes.erase(find(c.classes.begin(),c.classes.end(),a));c.classes.erase(find(c.classes.begin(),c.classes.end(),b));c.classes.push_back(a|b);}
State dst;
Mask freeSrc,freeDst; int Winit;
void normalize(Constraints c,vector<Constraints>&out){
 for(auto m:c.classes)if(bc(m)>4)return;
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

bool rev; int selected=0; vector<State> bestpath; int bestscore; uint64_t tests=0;
vector<int> risks,maskidx; vector<vector<Constraints>> exts;
int risk(Mask m,const Constraints&c){int j=maskidx[m];assert(j>=0);if(risks[j]!=-3)return risks[j];if(forbidden(m,c))return risks[j]=-1;exts[j]=extend(c,m);return risks[j]=exts[j].size();}
int relaxed(const State&s,const State&t,int sel){int D=0;vector<int> rows;for(int i=0;i<k;i++)if(sel>>i&1){D+=bc(t[i]&~s[i]);rows.push_back(i);}if(rows.size()==2){int i=rows[0],j=rows[1];D-=min(bc(s[i]&t[j]),bc(s[j]&t[i]));}return D;}
bool complete(const State&s,const State&t,int sel,int depth){
 for(int i=0;i<k;i++)if((sel>>i&1)&&s[i]!=t[i])return false;
 int rem=0,W=0;for(int i=0;i<k;i++)if(!(sel>>i&1)){rem++;W+=bc(s[i]&~t[i]);}
 int bound=rem==2?(W==0?0:W==2?1:3):min(W,3*(rem-1));
 return depth+bound<=Winit;
}
void dfs(const State&s,const State&t,int sel,int left,int score,vector<State>&path,const Constraints&c,bool singles){tests++;if(score>=bestscore||relaxed(s,t,sel)>left)return;if(complete(s,t,sel,path.size()-1)){bestscore=score;bestpath=path;return;}if(!left)return;
 struct Move{State s;int score,L;};vector<Move>moves;
 
 for(int i=0;i<k;i++)for(int j=i+1;j<k;j++){
 if(singles&&!((sel>>i&1)||(sel>>j&1)))continue;
 for(Mask a=s[i];a;a&=a-1)for(Mask b=s[j];b;b&=b-1){Mask aa=a&-a,bb=b&-b;
 if(singles){if((sel>>i&1)&&((aa&t[i])||!(bb&t[i])))continue;if((sel>>j&1)&&((bb&t[j])||!(aa&t[j])))continue;}
 auto u=s;u[i]^=aa|bb;u[j]^=aa|bb;int L=relaxed(u,t,sel);if(L>left-1)continue;
 // Avoid cycles in the candidate path (not needed for proof soundness).
 if(find(path.begin(),path.end(),u)!=path.end())continue;
 int ri=risk(u[i],c),rj=risk(u[j],c);if(ri<0||rj<0||score+ri+rj>=bestscore)continue;
 moves.push_back({u,ri+rj,L});
 }}
 sort(moves.begin(),moves.end(),[](auto&a,auto&b){return tie(a.score,a.L)<tie(b.score,b.L);});
 for(auto&m:moves){if(score+m.score>=bestscore)break;path.push_back(m.s);dfs(m.s,t,sel,left-1,score+m.score,path,c,singles);path.pop_back();if(bestscore==0)return;}
}
// All single rows, both orientations; then pairs if necessary. Only require an actual witness path.
bool findlocal(const Constraints&c){bestscore=100000000;bestpath.clear();risks.assign(rowMasks.size(),-3);exts.clear();exts.resize(rowMasks.size());
 for(int cnt=1;cnt<=2;cnt++){
 for(int orientation=0;orientation<2;orientation++){const State&a=orientation?dst:src;const State&b=orientation?src:dst;
 for(int sel=1;sel<(1<<k);sel++)if(__builtin_popcount(sel)==cnt){int limit=0;for(int i=0;i<k;i++)if(sel>>i&1)limit+=sizes[i];limit=min(limit,Winit);vector<State>path{a};dfs(a,b,sel,limit,0,path,c,cnt==1);if(bestscore==0)return true;}}
 if(!bestpath.empty())return true;}
 return false;
}
// An already forced equality can violate a necessary hard-profile condition. In the actual completion,
// every free row needs a target label absent from all free source rows, and conversely.
bool violates(const Constraints&c){if(p<=1)return false;Mask H=0,J=0;for(int i=h;i<k;i++){H|=src[i];J|=dst[i];}for(int i=h;i<k;i++){bool all=true;for(Mask m:c.classes)if((m&dst[i])&&!(m&H))all=false;if(all)return true;all=true;for(Mask m:c.classes)if((m&src[i])&&!(m&J))all=false;if(all)return true;}return false;}
uint64_t pairnodes=0;
bool solve(const Constraints&c){if(!seen.insert(ckey(c)).second)return true;nodes++;if(violates(c))return true;if(!findlocal(c)){cerr<<"FAIL target=";for(int i=0;i<k;i++)cerr<<dst[i]<<',';cerr<<" classes=";for(auto m:c.classes)cerr<<m<<',';cerr<<" lines=";for(auto m:c.lines)cerr<<m<<',';cerr<<" tests="<<tests<<"\n";return false;}
 set<Constraints>children;for(auto&s:bestpath)for(int i=0;i<k;i++){int v=risk(s[i],c);assert(v>=0);for(auto const&d:exts[maskidx[s[i]]])children.insert(d);}for(auto const&d:children)if(!solve(d))return false;return true;}
vector<vector<int>> perms;vector<int> matrix;set<vector<int>> roots;uint64_t raw=0;vector<int> cap;
// Encode the sparse count matrix as one char per entry. Generate the entire orbit once per canonical root.
unordered_set<string> orbit;
void accept(){raw++;string code;for(int x:matrix)code+=char(x);if(orbit.count(code))return;vector<int>best=matrix;
 for(auto&q:perms){vector<int>m(k*k);string z;for(int a=0;a<k;a++)for(int b=0;b<k;b++){m[a*k+b]=matrix[q[a]*k+q[b]];z+=char(m[a*k+b]);}orbit.insert(z);best=min(best,m);}roots.insert(best);
}
void generate(int i,int j,int left){
 if(i==k){for(int v:cap)if(v)return;int W=0;for(int a=0;a<k;a++){if(matrix[a*k+a]<1)return;W+=sizes[a]-matrix[a*k+a];}if(W<7||W>8)return;accept();return;}
 if(j==k){if(left)return;if(p>1&&i>=h){int a=0;for(int t=0;t<h;t++)a+=matrix[i*k+t];if(!a)return;}
  if(p>1&&i==h-1)for(int f=h;f<k;f++){int b=0;for(int t=0;t<h;t++)b+=matrix[t*k+f];if(!b)return;}
  generate(i+1,0,i+1<k?sizes[i+1]:0);return;
 }
 int maxx=min(left,cap[j]);
 for(int x=0;x<=maxx;x++){matrix[i*k+j]=x;cap[j]-=x;generate(i,j+1,left-x);cap[j]+=x;}matrix[i*k+j]=0;
}
void setup(int q){h=4;p=0;k=h+p;n=3*h+2*p;assert(n<=24);full=(1u<<n)-1;hard=true;sizes.assign(h,3);for(int i=0;i<p;i++)sizes.push_back(2);int pos=0;for(int i=0;i<k;i++){src[i]=((1u<<sizes[i])-1)<<pos;pos+=sizes[i];}freeSrc=0;for(int i=h;i<k;i++)freeSrc|=src[i];
 vector<int> hp(h),fp(p);for(int i=0;i<h;i++)hp[i]=i;for(int i=0;i<p;i++)fp[i]=h+i;do{do{vector<int>q=hp;q.insert(q.end(),fp.begin(),fp.end());perms.push_back(q);}while(next_permutation(fp.begin(),fp.end()));}while(next_permutation(hp.begin(),hp.end()));
 matrix.assign(k*k,0);cap=sizes;generate(0,0,sizes[0]);orbit.clear();orbit.rehash(0);
 maskidx.assign(full+1,-1);for(int a=0;a<n;a++)for(int b=a+1;b<n;b++){Mask m=(1u<<a)|(1u<<b);maskidx[m]=rowMasks.size();rowMasks.push_back(m);for(int c=b+1;c<n;c++){Mask t=m|(1u<<c);maskidx[t]=rowMasks.size();rowMasks.push_back(t);}}
}
void setgoal(vector<int>const&a){dst={};for(int i=0;i<k;i++){Mask m=src[i];for(int j=0;j<k;j++)for(int c=0;c<a[i*k+j];c++){assert(m);Mask b=m&-m;dst[j]|=b;m^=b;}assert(!m);}freeDst=0;for(int i=h;i<k;i++)freeDst|=dst[i];required.clear();for(int i=0;i<k;i++){required.push_back(src[i]);required.push_back(dst[i]);Mask m=src[i]|dst[i];for(Mask a=m;a;a&=a-1)for(Mask b=a&(a-1);b;b&=b-1)required.push_back((a&-a)|(b&-b));}Mask moving=0;for(int i=0;i<k;i++)moving|=src[i]&~dst[i];Winit=bc(moving);for(Mask a=moving;a;a&=a-1)for(Mask b=a&(a-1);b;b&=b-1)required.push_back((a&-a)|(b&-b));sort(required.begin(),required.end());required.erase(unique(required.begin(),required.end()),required.end());}
int main(int argc,char**argv){int q=argc>1?atoi(argv[1]):0;assert(q==0);setup(q);int start=argc>2?atoi(argv[2]):0,end=argc>3?atoi(argv[3]):1000000;cerr<<"h=4 p="<<p<<" n="<<n<<" raw="<<raw<<" roots="<<roots.size()<<"\n";uint64_t total=0;int t=0,passed=0;for(auto const&a:roots){int index=t++;if(index<start||index>=end)continue;setgoal(a);nodes=0;tests=0;seen.clear();Constraints c;for(int i=0;i<n;i++)c.classes.push_back(1u<<i);if(!solve(c)){cerr<<"failed root="<<index<<" nodes="<<nodes<<endl;return 1;}total+=nodes;passed++;cout<<"PASS "<<index<<" nodes="<<nodes<<" tests="<<tests<<endl;}cout<<"PASS selected="<<passed<<" total_nodes="<<total<<endl;}

