// Independent cofree external arc positive path constructor (rank 3, distinct labels).
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
using M=uint32_t;using Rows=vector<M>;
int pc(M a){return __builtin_popcount(a);} int low(M a){return __builtin_ctz(a);} M bit(int i){return M(1)<<i;}
M mk(initializer_list<int> xs){M r=0;for(int x:xs)r|=bit(x);return r;}
struct Line{M p,f;};struct World{vector<Line> lines;vector<M> bases;};
struct Root{int s,t;Rows x;array<M,2> y,a,d;M ps,pt;};
vector<M> pairs(M r){vector<M> p;for(M v=r;v;v&=v-1)p.push_back(r^bit(low(v)));return p;}
bool legal(const World&w,M r){for(auto l:w.lines)if((l.p&r)==r)return false;return true;}
bool known(const World&w,M r){return find(w.bases.begin(),w.bases.end(),r)!=w.bases.end();}
bool line_ok(const Root&r,const World&w,Line l){if(l.p&l.f)return false;for(M b:w.bases)if((b&l.p)==b)return false;
 M paired=0;for(M a:r.x)if(pc(a&l.p)==2)paired|=a&l.p;
 for(int i=0;i<2;i++){if((paired&r.d[i])==r.d[i])return false;if((l.p&r.a[i])==r.a[i]&&(l.p&r.d[i]))return false;}
 if(r.s/3!=0&&(l.p&r.ps)==r.ps&&(l.p&bit(1)))return false;
 if(r.t/3!=1&&(l.p&r.pt)==r.pt&&(l.p&r.a[1])==r.a[1])return false;
 return true;}
bool add_line(const Root&r,World&w,Line l){bool again=true;while(again){again=false;for(int j=0;j<(int)w.lines.size();j++)if(pc(l.p&w.lines[j].p)>=2){l.p|=w.lines[j].p;l.f|=w.lines[j].f;w.lines.erase(w.lines.begin()+j);again=true;break;}}
 if(!line_ok(r,w,l))return false;w.lines.push_back(l);return true;}
vector<Line> reverse_options(const Root&r,const World&w,int i){vector<Line> opt;int j=1-i;bool hit=false;for(auto l:w.lines)if((l.p&r.a[i])==r.a[i]&&(l.p&r.y[i]))hit=true;
 for(M p:pairs(r.y[i]))for(M q:pairs(r.x[i])){if(q&r.y[i])continue;bool matching=p==r.d[i]&&q==r.a[i];if(hit&&!matching)continue;if(pc(q&r.y[j])==2)continue;
 M f=q|r.a[i];if(!matching||(r.x[i]&r.y[i]))f|=r.x[i];M points=p;if(q&r.y[j])points|=r.y[j]^(q&r.y[j]);World z=w;Line l{points,f};if(add_line(r,z,l))opt.push_back(l);}return opt;}
bool reverse_ok(const Root&r,const World&w){auto a=reverse_options(r,w,0);if(a.empty())return false;auto b=reverse_options(r,w,1);if(b.empty())return false;for(auto x:a){World z=w;if(!add_line(r,z,x))continue;for(auto y:b){World zz=z;if(add_line(r,zz,y))return true;}}return false;}
int relaxed(const Rows&x,const Root&r,int goal){if(goal<2)return 3-pc(x[goal]&r.y[goal]);int q[3][3]={};M xx=x[0]|x[1];for(int i=0;i<2;i++)for(M z=x[i];z;z&=z-1){M p=bit(low(z));int j=(p&r.y[0])?0:(p&r.y[1])?1:2;q[i][j]++;}for(int j=0;j<2;j++)for(M z=r.y[j];z;z&=z-1){M p=bit(low(z));if(!(p&xx))q[2][j]++;}int n=0,c=0;for(int i=0;i<3;i++)for(int j=0;j<3;j++)if(i!=j)n+=q[i][j];for(int i=0;i<3;i++)for(int j=i+1;j<3;j++)c+=min(q[i][j],q[j][i]);assert((n-2*c)%3==0);return n-c-(n-2*c)/3;}
string key(const Rows&x,int rem){string s;s.push_back(rem);Rows v=x;sort(v.begin()+2,v.end());for(M r:v)for(int z=0;z<4;z++)s.push_back((r>>(8*z))&255);return s;}
struct Move{int i,j,a,b;M tr1,tr2;};struct Stats{long long nodes=0,branches=0,leaves=0,dfs=0;int depth=0;};
struct Solver{Root r;Stats st;long long nodeLimit=2000000,dfsLimit=10000000;vector<Move> path;unordered_set<string> seen;long long currentDFS=0;bool limit=false;int goal=2;Solver(Root rr):r(move(rr)){}
 bool dfs(Rows&x,const World&w,int rem){st.dfs++;if(++currentDFS>dfsLimit){limit=true;return false;}int lb=relaxed(x,r,goal);if(!lb)return true;if(lb>rem||!rem)return false;if(!seen.insert(key(x,rem)).second)return false;
  struct C{Move m;int lb,unknown;};vector<C> cand;for(int i=0;i<(int)x.size();i++)for(int j=i+1;j<(int)x.size();j++){if(goal<2&&i!=goal&&j!=goal&&lb==rem)continue;if(goal==2&&i>=2&&lb==rem)continue;M ri=x[i],rj=x[j];for(M ai=ri;ai;ai&=ai-1)for(M bj=rj;bj;bj&=bj-1){int a=low(ai),b=low(bj);M t1=ri^bit(a)^bit(b),t2=rj^bit(a)^bit(b);if(!legal(w,t1)||!legal(w,t2))continue;x[i]=t1;x[j]=t2;int nl=relaxed(x,r,goal);x[i]=ri;x[j]=rj;if(nl>rem-1)continue;cand.push_back({{i,j,a,b,t1,t2},nl,(!known(w,t1))+(!known(w,t2))});}}
  sort(cand.begin(),cand.end(),[](auto a,auto b){return a.lb<b.lb||(a.lb==b.lb&&a.unknown<b.unknown);});for(auto c:cand){Move m=c.m;M ri=x[m.i],rj=x[m.j];x[m.i]=m.tr1;x[m.j]=m.tr2;path.push_back(m);if(dfs(x,w,rem-1))return true;path.pop_back();x[m.i]=ri;x[m.j]=rj;if(limit)return false;}return false;}
 bool find(const World&w){for(int g:{0,1,2}){goal=g;Rows x=r.x;path.clear();seen.clear();currentDFS=0;limit=false;if(dfs(x,w,g<2?3:6))return true;if(limit&&g==2)return false;}return false;}
 bool prove(World w,int depth,ostream&cert){if(++st.nodes>nodeLimit){limit=true;return false;}st.depth=max(st.depth,depth);if(!find(w)){cerr<<"RESIDUAL "<<r.s<<' '<<r.t<<" depth "<<depth<<" limit "<<limit<<" L ";for(auto l:w.lines)cerr<<l.p<<':'<<l.f<<' ';cerr<<" B ";for(M b:w.bases)cerr<<b<<' ';cerr<<'\n';return false;}
  vector<Move> moves=path;cert<<"P "<<goal<<' '<<moves.size();for(auto m:moves)cert<<' '<<m.i<<' '<<m.j<<' '<<m.a<<' '<<m.b;cert<<'\n';bool any=false;for(auto m:moves)for(M tr:{m.tr1,m.tr2}){if(known(w,tr))continue;World child=w;if(add_line(r,child,{tr,0})&&reverse_ok(r,child)){any=true;st.branches++;cert<<"B "<<tr<<'\n';if(!prove(child,depth+1,cert))return false;}w.bases.push_back(tr);assert(legal(w,tr));}if(!any)st.leaves++;cert<<"E\n";return true;}
};
Root make_root(int s,int t,int extra){Root r={};r.s=s;r.t=t;int n=max(5,max(s/3,t/3)+1)+extra;for(int i=0;i<n;i++)r.x.push_back(mk({3*i,3*i+1,3*i+2}));r.a={mk({0,1}),mk({3,4})};r.d={mk({6,9}),mk({0,12})};r.y={r.d[0]|bit(s),r.d[1]|bit(t)};r.ps=r.x[s/3]^bit(s);r.pt=r.x[t/3]^bit(t);return r;}
bool init(const Root&r,World&w){if(pc(r.y[0])!=3||pc(r.y[1])!=3||(r.y[0]&r.y[1]))return false;if((r.x[0]&r.y[0]&r.a[0])||(r.x[1]&r.y[1]&r.a[1]))return false;w.bases=r.x;w.bases.push_back(r.y[0]);w.bases.push_back(r.y[1]);if(r.s/3!=0&&(r.ps&bit(1)))return false;if(!add_line(r,w,{mk({0,1,7,8,10,11}),0})||!add_line(r,w,{mk({1,2,3,4,13,14}),0}))return false;return reverse_ok(r,w);}
int main(int argc,char**argv){int skip=argc>1?atoi(argv[1]):0,end=argc>2?atoi(argv[2]):1000,extra=argc>3?atoi(argv[3]):0;int ix=0,pass=0,excluded=0,failed=0;long long total=0;
 for(int s=0;s<=15;s++)for(int t=0;t<=16;t++){if(s==t||s/3!=t/3||((bit(s)|bit(t))&mk({0,6,9,12})))continue;if(s>=15&&(s!=15||t!=16))continue;Root r=make_root(s,t,extra);World w;if(!init(r,w)){excluded++;cout<<"EXCLUDED "<<s<<' '<<t<<endl;continue;}int n=ix++;if(n<skip||n>=end)continue;
 Solver sol(r);ofstream cert("cofree-"+to_string(s)+"-"+to_string(t)+"-"+to_string(extra)+".cert");cert<<"R "<<n<<' '<<s<<' '<<t<<'\n';bool ans=sol.prove(w,0,cert);cert<<"Z "<<ans<<'\n';cout<<"ROOT "<<n<<' '<<s<<' '<<t<<" ans "<<ans<<" nodes "<<sol.st.nodes<<" branches "<<sol.st.branches<<" leaves "<<sol.st.leaves<<" depth "<<sol.st.depth<<" dfs "<<sol.st.dfs<<" limit "<<sol.limit<<endl;total+=sol.st.nodes;if(ans)pass++;else failed++;}
 cout<<"TOTAL roots "<<ix<<" excluded "<<excluded<<" pass "<<pass<<" failed "<<failed<<" nodes "<<total<<endl;return failed?2:0;}
