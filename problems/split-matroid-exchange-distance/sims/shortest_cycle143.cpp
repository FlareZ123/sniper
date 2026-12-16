#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <fstream>
#include <numeric>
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
bool forbidden(Mask m,const Constraints&c){for(auto t:c.classes)if(bc(m&t)>1)return true;if(bc(m)==3)for(Mask t:c.lines)if((m&t)==m)return true;return false;}
string ckey(const Constraints& c){string s;auto add=[&](Mask m){for(int j=0;j<4;j++)s+=char(m>>(8*j));};for(auto m:c.classes)add(m);add(0);for(auto m:c.lines)add(m);return s;}
void join(Constraints&c,Mask a,Mask b){c.classes.erase(find(c.classes.begin(),c.classes.end(),a));c.classes.erase(find(c.classes.begin(),c.classes.end(),b));c.classes.push_back(a|b);}
State dst;
Mask freeSrc,freeDst;
int mode,Winit,capmult; vector<Mask> reqAdj,reqTriples;
void normalize(Constraints c,vector<Constraints>&out){
 for(auto m:c.classes){if(bc(m)>capmult)return;if(mode==0&&(bc(m&freeSrc)>2||bc(m&freeDst)>2))return;for(Mask a=m;a;a&=a-1)if(m&reqAdj[__builtin_ctz(a)])return;}
 for(auto&l:c.lines)for(auto m:c.classes)if(l&m)l|=m;
 c.lines.erase(remove_if(c.lines.begin(),c.lines.end(),[&](Mask l){return nclasses(l,c)<3;}),c.lines.end());
 for(auto l:c.lines)for(auto b:reqTriples)if((l&b)==b)return;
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

bool rev; int selected=0; vector<State> bestpath; vector<Mask> bestmasks; int bestscore; uint64_t tests=0;
vector<int> risks,maskidx; vector<vector<Constraints>> exts;
int risk(Mask m,const Constraints&c){int j=maskidx[m];assert(j>=0);if(risks[j]!=-3)return risks[j];if(forbidden(m,c))return risks[j]=-1;exts[j]=extend(c,m);return risks[j]=exts[j].size();}
int relaxed(const State&s,const State&t,int sel){int D=0;vector<int> rows;for(int i=0;i<k;i++)if(sel>>i&1){D+=bc(t[i]&~s[i]);rows.push_back(i);}if(rows.size()==2){int i=rows[0],j=rows[1];D-=min(bc(s[i]&t[j]),bc(s[j]&t[i]));}return D;}
bool complete(const State&s,const State&t,int sel,int depth){
 for(int i=0;i<k;i++)if((sel>>i&1)&&s[i]!=t[i])return false;
 int rem=0,agree=0,maxd=0,W=0,R=0;for(int i=0;i<k;i++)if(!(sel>>i&1)){rem+=sizes[i];agree+=bc(s[i]&t[i]);maxd=max(maxd,bc(s[i]&~t[i]));W+=bc(s[i]&~t[i]);R++;}
 if(mode==2){int bound=R==2?(W==0?0:W==2?1:3):min(W,3*(R-1));return depth+bound<=Winit;}
 if((sel&((1<<h)-1))!=((1<<h)-1))return true; // one hole remains: inductive bound rem-3
 return depth+rem-agree-maxd<=n-3;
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
 for(int sel=1;sel<(1<<k);sel++)if(__builtin_popcount(sel)==cnt){int limit=0;for(int i=0;i<k;i++)if(sel>>i&1)limit+=sizes[i];vector<State>path{a};dfs(a,b,sel,limit,0,path,c,cnt==1);if(bestscore==0)return true;}}
 if(!bestpath.empty())return true;}
 return false;
}
// A cycle of individually valid wrong-to-target replacements through a free
// row, omitting another free row, saves one swap and leaves discrepancy two
// at the omitted row. Two further free-pivot cycles pay the sharp budget.
// A mutual hole-hole swap also supplies the additional saving.
bool findcredit(const Constraints& c){
 if(mode!=0||p<2)return false;
 risks.assign(rowMasks.size(),-3);exts.clear();exts.resize(rowMasks.size());
 bestmasks.clear();bestscore=100000000;
 auto offer=[&](vector<Mask> ms){int score=0;for(auto m:ms){int r=risk(m,c);if(r<0)return;score+=r;}if(score<bestscore){bestscore=score;bestmasks=move(ms);}};
 int cls[32];for(auto m:c.classes)for(Mask a=m;a;a&=a-1)cls[__builtin_ctz(a)]=__builtin_ctz(m);
 struct Arc{int a,b,row,r;Mask basis;};
 for(int ori=0;ori<2;ori++){
  const State &S=ori?dst:src,&T=ori?src:dst;
  for(int i=0;i<h;i++)for(int j=i+1;j<h;j++)for(Mask a=S[i]&T[j];a;a&=a-1)for(Mask b=S[j]&T[i];b;b&=b-1){Mask aa=a&-a,bb=b&-b;offer({S[i]^aa^bb,S[j]^aa^bb});if(bestscore==0)return true;}
  vector<Arc> arcs;
  for(int i=0;i<k;i++)for(Mask a=S[i]&~T[i];a;a&=a-1)for(Mask b=T[i]&~S[i];b;b&=b-1){Mask m=S[i]^(a&-a)^(b&-b);int r=risk(m,c);if(r>=0)arcs.push_back({cls[__builtin_ctz(a)],cls[__builtin_ctz(b)],i,r,m});}
  // Floyd-Warshall with weight 1024*risk+1 (risk first, then length).
  // A candidate closed walk contains the selected free arc. Decomposing at
  // further actual equalities still leaves a free cycle avoiding the omitted row.
  const int INF=100000000;
  for(int g=h;g<k;g++){
   int d[32][32],next[32][32];
   for(int a=0;a<n;a++)for(int b=0;b<n;b++){d[a][b]=a==b?0:INF;next[a][b]=-1;}
   for(int t=0;t<(int)arcs.size();t++){auto e=arcs[t];if(e.row==g)continue;int w=1024*e.r+1;if(w<d[e.a][e.b]){d[e.a][e.b]=w;next[e.a][e.b]=t;}}
   for(int j=0;j<n;j++)for(int a=0;a<n;a++)if(d[a][j]<INF)for(int b=0;b<n;b++)if(d[a][j]+d[j][b]<d[a][b]){d[a][b]=d[a][j]+d[j][b];next[a][b]=next[a][j];}
   for(auto e:arcs)if(e.row>=h&&e.row!=g&&d[e.b][e.a]<INF){
    int sc=e.r+d[e.b][e.a]/1024;if(sc>=bestscore)continue;
    vector<Mask> ms{e.basis};int a=e.b;
    while(a!=e.a){int t=next[a][e.a];assert(t>=0);ms.push_back(arcs[t].basis);a=arcs[t].b;assert(ms.size()<=n+1);}
    offer(move(ms));if(bestscore==0)return true;
   }
  }
 }
 return !bestmasks.empty();
}
// An already forced equality can violate a necessary hard-profile condition. In the actual completion,
// every free row needs a target label absent from all free source rows, and conversely.
bool violates(const Constraints&c){if(mode!=0||p==1)return false;Mask H=0,J=0;for(int i=h;i<k;i++){H|=src[i];J|=dst[i];}for(int i=h;i<k;i++){bool all=true;for(Mask m:c.classes)if((m&dst[i])&&!(m&H))all=false;if(all)return true;all=true;for(Mask m:c.classes)if((m&src[i])&&!(m&J))all=false;if(all)return true;}return false;}
uint64_t pairnodes=0;
bool solve(const Constraints&c){if(!seen.insert(ckey(c)).second)return true;nodes++;if(violates(c))return true;bool credit=findcredit(c);if(!credit&&!findlocal(c)){cerr<<"FAIL target=";for(int i=0;i<k;i++)cerr<<dst[i]<<',';cerr<<" classes=";for(auto m:c.classes)cerr<<m<<',';cerr<<" lines=";for(auto m:c.lines)cerr<<m<<',';cerr<<" tests="<<tests<<"\n";return false;}
 set<Constraints>children;auto branch=[&](Mask m){int v=risk(m,c);assert(v>=0);for(auto const&d:exts[maskidx[m]])children.insert(d);};if(credit){for(auto m:bestmasks)branch(m);}else for(auto&s:bestpath)for(int i=0;i<k;i++)branch(s[i]);for(auto const&d:children)if(!solve(d))return false;return true;}


vector<vector<int>> perms;vector<int> matrix;vector<vector<int>> roots;uint64_t raw=0;vector<int> cap;
// In a lexicographic canonical matrix the first row is sorted separately among
// the other holes and among the free columns. Enumerate only those first rows.
// Compare simultaneous row/column permutations (also reversal) at the leaves.
bool canonical(){
 for(auto&q:perms){for(int tr=0;tr<2;tr++){
  int cmp=0;for(int a=0;a<k&&!cmp;a++)for(int b=0;b<k;b++){
   int x=tr?matrix[q[b]*k+q[a]]:matrix[q[a]*k+q[b]],y=matrix[a*k+b];
   if(x!=y){cmp=x<y?-1:1;break;}}
  if(cmp<0)return false;
 }}return true;
}
bool defectflow(bool tr){
 // Each source-hole token can pay at its source hole, or at its target row
 // (exclusive hole incoming defect or exclusive free-target need).
 vector<pair<int,int>> arcs;for(int i=0;i<h;i++)for(int j=0;j<k;j++)for(int z=0;z<(tr?matrix[j*k+i]:matrix[i*k+j]);z++)arcs.emplace_back(i,j);
 vector<int> demand;for(int i=0;i<k;i++)for(int z=0;z<(i<h?2:1);z++)demand.push_back(i);
 vector<int> use(arcs.size(),-1);vector<char> seen(arcs.size());
 auto aug=[&](auto&&self,int d)->bool{for(int j=0;j<(int)arcs.size();j++)if(!seen[j]&&(arcs[j].first==demand[d]||arcs[j].second==demand[d])){seen[j]=1;if(use[j]<0||self(self,use[j])){use[j]=d;return true;}}return false;};
 for(int d=0;d<(int)demand.size();d++){fill(seen.begin(),seen.end(),0);if(!aug(aug,d))return false;}return true;
}
bool connected(){int vis=1;for(int j=0;j<k;j++)for(int a=0;a<k;a++)if(vis>>a&1)for(int b=0;b<k;b++)if(matrix[a*k+b]||matrix[b*k+a])vis|=1<<b;return vis==((1<<k)-1);}
bool rigid(){
 if(mode!=0||p<2)return true;
 int x=0;for(int i=0;i<h;i++){
  int a=0,b=0;for(int j=0;j<h;j++){a+=matrix[i*k+j];b+=matrix[j*k+i];}
  if(!a||!b)return false; // every hard hole needs an exclusive target in both orientations
  x+=3-a;
 }
 if(x>h)return false; // all H->F matched tokens are genuinely exclusive
 vector<int> succ(k,-1),pred(k,-1);
 for(int i=h;i<k;i++)for(int j=h;j<k;j++)if(matrix[i*k+j]){if(matrix[i*k+j]!=1||succ[i]>=0||pred[j]>=0)return false;succ[i]=j;pred[j]=i;}
 for(int i=h;i<k;i++){int u=i,seen=0;while(u>=0&&!(seen>>u&1)){seen|=1<<u;u=succ[u];}if(u>=0&&__builtin_popcount((unsigned)seen)<p)return false;}
 // Only H->H tokens may pay a defective hole slot. Each can pay at
 // source (nonexclusive) OR target (exclusive), never both.
 vector<pair<int,int>> arcs;for(int i=0;i<h;i++)for(int j=0;j<h;j++)for(int z=0;z<matrix[i*k+j];z++)arcs.emplace_back(i,j);
 vector<int> use(arcs.size(),-1);vector<char> seen(arcs.size());
 auto aug=[&](auto&&self,int d)->bool{for(int j=0;j<(int)arcs.size();j++)if(!seen[j]&&(arcs[j].first==d/2||arcs[j].second==d/2)){seen[j]=1;if(use[j]<0||self(self,use[j])){use[j]=d;return true;}}return false;};
 for(int d=0;d<2*h;d++){fill(seen.begin(),seen.end(),0);if(!aug(aug,d))return false;}return true;
}
void accept(){
 int T=0;for(int i=0;i<k;i++)T+=matrix[i*k+i];int W=n-T;
 if(mode==1&&W<=max(2*h+1,(9*h-1)/4))return;
 if(mode==2){if(W<7||W>2*h)return;for(int i=0;i<h;i++)if(matrix[i*k+i]<1||matrix[i*k+i]>=3)return;}
 raw++;if(!connected()||!rigid())return;if(mode==0&&p>=2&&(!defectflow(false)||!defectflow(true)))return;
 if(canonical())roots.push_back(matrix);
}
void generate(int i,int j,int left){
 if(i==k){for(int v:cap)if(v)return;accept();return;}
 if(j==k){if(left)return;
  if(mode==0&&p>1){if(i>=h){int a=0;for(int t=0;t<h;t++)a+=matrix[i*k+t];if(!a)return;int remaining=0;for(int t=0;t<h;t++)remaining+=cap[t];if(remaining<k-i-1)return;}
   if(i<h){int need=0;for(int f=h;f<k;f++)if(cap[f]==sizes[f])need++;if(need>3*(h-i-1))return;}
  }
  generate(i+1,0,i+1<k?sizes[i+1]:0);return;
 }
 int maxx=min(left,cap[j]),minx=0;
 if(i==j){if(mode==0){maxx=(p==1&&i>=h)?min(maxx,1):0;}else if(mode==2){minx=1;maxx=min(maxx,2);}}
 if(i==0&&((j>=2&&j<h)||(j>h)))minx=max(minx,matrix[j-1]);
 int later=0;for(int c=j+1;c<k;c++)if(!(mode==0&&c==i&&!(p==1&&i>=h)))later+=cap[c];minx=max(minx,left-later);
 if(mode==0&&p>1&&i>=h&&j==h){bool any=false;for(int c=0;c<h;c++)if(matrix[i*k+c])any=true;if(!any)return;}
 for(int x=minx;x<=maxx;x++){matrix[i*k+j]=x;cap[j]-=x;generate(i,j+1,left-x);cap[j]+=x;}matrix[i*k+j]=0;
}
void setup(int M,int H,int P){mode=M;h=H;p=P;k=h+p;n=3*h+2*p;assert(n<=30&&k<=12&&h>=2);assert((mode==0&&p>=1)||(mode!=0&&p==0));full=(1u<<n)-1;hard=mode==0;capmult=mode==0?min(h+p,h/2+2):h;sizes.assign(h,3);for(int i=0;i<p;i++)sizes.push_back(2);int pos=0;for(int i=0;i<k;i++){src[i]=((1u<<sizes[i])-1)<<pos;pos+=sizes[i];}freeSrc=0;for(int i=h;i<k;i++)freeSrc|=src[i];
 vector<int> hp(h),fp(p);iota(hp.begin(),hp.end(),0);iota(fp.begin(),fp.end(),h);do{do{vector<int>q=hp;q.insert(q.end(),fp.begin(),fp.end());perms.push_back(q);}while(next_permutation(fp.begin(),fp.end()));}while(next_permutation(hp.begin(),hp.end()));
 // Only pairs/triples are looked up. For n>=23 use a dense combinatorial index instead of 2^n entries.
 if(n<=22){maskidx.assign(full+1,-1);for(int a=0;a<n;a++)for(int b=a+1;b<n;b++){Mask m=(1u<<a)|(1u<<b);maskidx[m]=rowMasks.size();rowMasks.push_back(m);for(int c=b+1;c<n;c++){Mask t=m|(1u<<c);maskidx[t]=rowMasks.size();rowMasks.push_back(t);}}}else abort();
}
void setgoal(vector<int>const&a){dst={};for(int i=0;i<k;i++){Mask m=src[i];for(int j=0;j<k;j++)for(int c=0;c<a[i*k+j];c++){assert(m);Mask b=m&-m;dst[j]|=b;m^=b;}assert(!m);}freeDst=0;for(int i=h;i<k;i++)freeDst|=dst[i];required.clear();Mask moving=0;for(int i=0;i<k;i++){required.push_back(src[i]);required.push_back(dst[i]);Mask m=src[i]|dst[i];moving|=src[i]&~dst[i];for(Mask a=m;a;a&=a-1)for(Mask b=a&(a-1);b;b&=b-1)required.push_back((a&-a)|(b&-b));}Winit=bc(moving);
 if(mode==0&&p>=2){Mask F=freeSrc|freeDst;for(Mask a=F;a;a&=a-1)for(Mask b=a&(a-1);b;b&=b-1)required.push_back((a&-a)|(b&-b));}
 if(mode==2)for(Mask a=moving;a;a&=a-1)for(Mask b=a&(a-1);b;b&=b-1)required.push_back((a&-a)|(b&-b));
 sort(required.begin(),required.end());required.erase(unique(required.begin(),required.end()),required.end());reqAdj.assign(n,0);reqTriples.clear();for(Mask m:required)if(bc(m)==2){for(Mask a=m;a;a&=a-1)reqAdj[__builtin_ctz(a)]|=m^(a&-a);}else reqTriples.push_back(m);
}
// Enumerate feasible label-simple cycles with at most two slots per row.
// A legal cross at a doubled row splits into shorter feasible cycles; hence
// in a minimal length obstruction all crosses at doubled rows are forbidden.
vector<vector<int>> patterns;
vector<int> pat, cnt;
int L;
vector<int> rg(const vector<int>& a){vector<int> m(h,-1),b;int t=0;for(int x:a){if(m[x]<0)m[x]=t++;b.push_back(m[x]);}return b;}
bool canonpat(){for(int rev=0;rev<2;rev++)for(int shift=0;shift<L;shift++){vector<int>b;for(int i=0;i<L;i++)b.push_back(pat[(shift+(rev?L-i:i))%L]);if(rg(b)<pat)return false;}return true;}
void gp(int used){if((int)pat.size()==L){if(used==h&&pat.front()!=pat.back()&&canonpat())patterns.push_back(pat);return;}
 if(L-(int)pat.size()<h-used)return;
 for(int x=0;x<min(h,used+1);x++)if(cnt[x]<2&&(pat.empty()||pat.back()!=x)){cnt[x]++;pat.push_back(x);gp(max(used,x+1));pat.pop_back();cnt[x]--;}
}
vector<Constraints> setcycle(const vector<int>&r){L=r.size();src={};dst={};required.clear();vector<vector<int>>slots(h);
 for(int i=0;i<L;i++){src[r[i]]|=1u<<i;dst[r[i]]|=1u<<((i+1)%L);slots[r[i]].push_back(i);}
 int next=L;for(int i=0;i<h;i++){while(bc(src[i])<3){src[i]|=1u<<next;dst[i]|=1u<<next;next++;}assert(bc(src[i])==3&&bc(dst[i])==3);}assert(next==n);
 Constraints c;for(int i=0;i<n;i++)c.classes.push_back(1u<<i);
 for(int i=0;i<h;i++){
  assert(bc(src[i]&dst[i])==3-(int)slots[i].size());required.push_back(src[i]);required.push_back(dst[i]);Mask m=src[i]|dst[i];
  for(Mask a=m;a;a&=a-1)for(Mask b=a&(a-1);b;b&=b-1)required.push_back((a&-a)|(b&-b));
  for(int j:slots[i])required.push_back(src[i]^(1u<<j)^(1u<<((j+1)%L)));
  if(slots[i].size()==2){int a=slots[i][0],b=slots[i][1];c.lines.push_back(src[i]^(1u<<a)^(1u<<((b+1)%L)));c.lines.push_back(src[i]^(1u<<b)^(1u<<((a+1)%L)));}
 }
 for(int a=0;a<L;a++)for(int b=a+1;b<L;b++)required.push_back((1u<<a)|(1u<<b));
 Winit=L;freeSrc=freeDst=0;sort(required.begin(),required.end());required.erase(unique(required.begin(),required.end()),required.end());reqAdj.assign(n,0);reqTriples.clear();for(Mask m:required)if(bc(m)==2){for(Mask a=m;a;a&=a-1)reqAdj[__builtin_ctz(a)]|=m^(a&-a);}else reqTriples.push_back(m);
 vector<Constraints>out;normalize(c,out);sort(out.begin(),out.end());out.erase(unique(out.begin(),out.end(),[](auto const&a,auto const&b){return !(a<b)&&!(b<a);}),out.end());return out;
}
int main(int argc,char**argv){int H=argc>1?atoi(argv[1]):5,lo=argc>2?atoi(argv[2]):7,hi=argc>3?atoi(argv[3]):2*H;setup(2,H,0);cnt.assign(h,0);for(L=lo;L<=hi;L++)gp(0);sort(patterns.begin(),patterns.end(),[](auto&a,auto&b){return a.size()!=b.size()?a.size()<b.size():a<b;});
 cerr<<"patterns="<<patterns.size()<<"\n";int start=argc>4?atoi(argv[4]):0,end=argc>5?atoi(argv[5]):1000000;uint64_t total=0;int t=0,passed=0,empty=0;for(auto&r:patterns){int index=t++;if(index<start||index>=end)continue;auto seeds=setcycle(r);nodes=0;tests=0;seen.clear();if(seeds.empty())empty++;for(auto&c:seeds)if(!solve(c)){cerr<<"failed pattern="<<index<<" L="<<r.size()<<" R=";for(int x:r)cerr<<x;cerr<<"\n";return 1;}total+=nodes;passed++;cout<<"PASS "<<index<<" L="<<r.size()<<" R=";for(int x:r)cout<<x;cout<<" seeds="<<seeds.size()<<" nodes="<<nodes<<" tests="<<tests<<endl;}
 cout<<"PASS selected="<<passed<<" empty="<<empty<<" total_nodes="<<total<<endl;}
