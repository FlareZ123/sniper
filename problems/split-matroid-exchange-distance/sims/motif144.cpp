// Three-target two-edge cofree good-arc motifs; positive paths.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;using M=uint32_t;using Rows=vector<M>;
int pc(M a){return __builtin_popcount(a);}int low(M a){return __builtin_ctz(a);}M bit(int i){return M(1)<<i;}M mk(initializer_list<int> xs){M r=0;for(int x:xs)r|=bit(x);return r;}
struct Line{M p,f;};struct World{vector<Line> lines;vector<M>bases;};
struct Root{Rows x;array<M,3>y,a,d,fp;array<int,3>s;array<M,3>b;int owner;vector<M> h;string name;};
vector<M>pairs(M r){vector<M>p;for(M v=r;v;v&=v-1)p.push_back(r^bit(low(v)));return p;}
bool legal(const World&w,M r){for(auto l:w.lines)if((l.p&r)==r)return false;return true;}bool known(const World&w,M r){return find(w.bases.begin(),w.bases.end(),r)!=w.bases.end();}
bool line_ok(const Root&r,const World&w,Line l){if(l.p&l.f)return false;for(M b:w.bases)if((b&l.p)==b)return false;M paired=0;for(M a:r.x)if(pc(a&l.p)==2)paired|=a&l.p;
 for(int i=0;i<3;i++){if((paired&r.d[i])==r.d[i])return false;if((l.p&r.a[i])==r.a[i]&&(l.p&r.d[i]))return false;if((l.p&r.fp[i])==r.fp[i]&&(l.p&r.b[i]))return false;if((l.p&r.fp[i])==r.fp[i]&&(l.p&r.a[i])==r.a[i])return false;}
 return true;}
bool add_line(const Root&r,World&w,Line l){bool again=true;while(again){again=false;for(int j=0;j<(int)w.lines.size();j++)if(pc(l.p&w.lines[j].p)>=2){l.p|=w.lines[j].p;l.f|=w.lines[j].f;w.lines.erase(w.lines.begin()+j);again=true;break;}}
 if(!line_ok(r,w,l))return false;w.lines.push_back(l);return true;}
vector<Line>reverse_options(const Root&r,const World&w,int i){vector<Line>opt;
 if(i==3){for(M q:pairs(r.x[r.owner])){M p=0;for(M y:r.y)if(q&y)p|=y^(q&y);World z=w;Line l{p,q};if(add_line(r,z,l))opt.push_back(l);}return opt;}
 bool hit=false;for(auto l:w.lines)if((l.p&r.a[i])==r.a[i]&&(l.p&r.y[i]))hit=true;
 for(M p:pairs(r.y[i]))for(M q:pairs(r.x[i])){if(q&r.y[i])continue;bool matching=p==r.d[i]&&q==r.a[i];if(hit&&!matching)continue;M f=q|r.a[i];if(!matching||(r.x[i]&r.y[i]))f|=r.x[i];M pts=p;bool ok=true;for(int j=0;j<3;j++)if(j!=i){if(pc(q&r.y[j])==2){ok=false;break;}if(q&r.y[j])pts|=r.y[j]^(q&r.y[j]);}if(!ok)continue;World z=w;Line l{pts,f};if(add_line(r,z,l))opt.push_back(l);}return opt;}
bool rev_rec(const Root&r,World&w,int i){if(i==4)return true;for(auto l:reverse_options(r,w,i)){World z=w;if(add_line(r,z,l)&&rev_rec(r,z,i+1))return true;}return false;}
bool reverse_ok(const Root&r,const World&w){World z=w;return rev_rec(r,z,0);}
// Mismatch lower bound after lumping all non-target rows into one reservoir.
int relaxed(const Rows&x,const Root&r,int goal){int inds[3],g=0;for(int i=0;i<3;i++)if(goal>>i&1)inds[g++]=i;int q[4][4]={};M xx=0;for(int z=0;z<g;z++){int i=inds[z];xx|=x[i];for(M a=x[i];a;a&=a-1){M p=bit(low(a));int j=g;for(int t=0;t<g;t++)if(p&r.y[inds[t]])j=t;q[z][j]++;}}
 for(int t=0;t<g;t++)for(M z=r.y[inds[t]];z;z&=z-1){M p=bit(low(z));if(!(p&xx))q[g][t]++;}
 int n=0,c=0;for(int i=0;i<=g;i++)for(int j=0;j<=g;j++)if(i!=j)n+=q[i][j];for(int i=0;i<=g;i++)for(int j=i+1;j<=g;j++)c+=min(q[i][j],q[j][i]);return n-c-(n-2*c)/3;}
string key(const Rows&x,int rem,int goal){string s;s.push_back(rem);Rows rest;for(int i=0;i<(int)x.size();i++){if(i<3&&(goal>>i&1)){for(int z=0;z<4;z++)s.push_back((x[i]>>(8*z))&255);}else rest.push_back(x[i]);}sort(rest.begin(),rest.end());for(M r:rest)for(int z=0;z<4;z++)s.push_back((r>>(8*z))&255);return s;}
struct Move{int i,j,a,b;M tr1,tr2;};struct Stats{long long nodes=0,branches=0,leaves=0,dfs=0;int depth=0;};
struct Solver{Root r;Stats st;long long nodeLimit=2000000,dfsLimit=4000000;vector<Move>path;unordered_set<string>seen;long long currentDFS=0;bool limit=false;int goal=7;Solver(Root rr):r(move(rr)){}
 bool dfs(Rows&x,const World&w,int rem){st.dfs++;if(++currentDFS>dfsLimit){limit=true;return false;}int lb=relaxed(x,r,goal);if(!lb)return true;if(lb>rem||!rem)return false;if(!seen.insert(key(x,rem,goal)).second)return false;
 struct C{Move m;int lb,u;};vector<C>cand;for(int i=0;i<(int)x.size();i++)for(int j=i+1;j<(int)x.size();j++){if(!(goal>>i&1)&&!(goal>>j&1)&&lb==rem)continue;M ri=x[i],rj=x[j];for(M ai=ri;ai;ai&=ai-1)for(M bj=rj;bj;bj&=bj-1){int a=low(ai),b=low(bj);M t1=ri^bit(a)^bit(b),t2=rj^bit(a)^bit(b);if(!legal(w,t1)||!legal(w,t2))continue;x[i]=t1;x[j]=t2;int nl=relaxed(x,r,goal);x[i]=ri;x[j]=rj;if(nl>rem-1)continue;cand.push_back({{i,j,a,b,t1,t2},nl,(!known(w,t1))+(!known(w,t2))});}}
 sort(cand.begin(),cand.end(),[](auto a,auto b){return a.lb<b.lb||(a.lb==b.lb&&a.u<b.u);});for(auto c:cand){Move m=c.m;M ri=x[m.i],rj=x[m.j];x[m.i]=m.tr1;x[m.j]=m.tr2;path.push_back(m);if(dfs(x,w,rem-1))return true;path.pop_back();x[m.i]=ri;x[m.j]=rj;if(limit)return false;}return false;}
 bool find(const World&w){for(int g:{1,2,4,3,5,6,7}){goal=g;Rows x=r.x;path.clear();seen.clear();currentDFS=0;limit=false;if(dfs(x,w,3*pc(g)))return true;if(limit&&g==7)return false;}return false;}
 bool prove(World w,int depth,ostream&cert){if(++st.nodes>nodeLimit){limit=true;return false;}st.depth=max(st.depth,depth);if(st.nodes%10000==0)cerr<<"progress "<<st.nodes<<' '<<st.depth<<endl;if(!find(w)){cerr<<"RESIDUAL depth "<<depth<<" limit "<<limit<<" L ";for(auto l:w.lines)cerr<<l.p<<':'<<l.f<<' ';cerr<<" B ";for(M b:w.bases)cerr<<b<<' ';cerr<<'\n';return false;}
 vector<Move>moves=path;cert<<"P "<<goal<<' '<<moves.size();for(auto m:moves)cert<<' '<<m.i<<' '<<m.j<<' '<<m.a<<' '<<m.b;cert<<'\n';bool any=false;for(auto m:moves)for(M tr:{m.tr1,m.tr2}){if(known(w,tr))continue;World child=w;if(add_line(r,child,{tr,0})&&reverse_ok(r,child)){any=true;st.branches++;cert<<"B "<<tr<<'\n';if(!prove(child,depth+1,cert))return false;}w.bases.push_back(tr);assert(legal(w,tr));}if(!any)st.leaves++;cert<<"E\n";return true;}
};
Root make_root(int typ){Root r={};r.name=to_string(typ);r.a={mk({0,1}),mk({3,4}),mk({6,7})};
 if(typ==0){ // out-star: 0->1,0->2
  r.owner=7;r.d={mk({9,12}),mk({0,15}),mk({1,18})};r.b={mk({0,1}),0,0};
  r.h={mk({0,1,10,11,13,14}),mk({1,2,3,4,16,17}),mk({0,2,6,7,19,20})};
 }else if(typ==1){ // in-star: 1->0,2->0, separate donors
  r.owner=7;r.d={mk({3,6}),mk({9,12}),mk({15,18})};r.b={0,bit(4),bit(7)};
  r.h={mk({0,1,4,5,7,8}),mk({3,4,10,11,13,14}),mk({6,7,16,17,19,20})};
 }else if(typ==2){ // in-star, one shared donor row3
  r.owner=6;r.d={mk({3,6}),mk({9,12}),mk({10,15})};r.b={0,bit(4),bit(7)};
  r.h={mk({0,1,4,5,7,8}),mk({3,4,10,11,13,14}),mk({6,7,9,11,16,17})};
 }else if(typ==3){ // path: 0->1->2, separate paired-row sets for H0,H2
  r.owner=7;r.d={mk({9,12}),mk({0,15}),mk({3,18})};r.b={bit(1),bit(4),0};
  r.h={mk({0,1,10,11,13,14}),mk({1,2,3,4,16,17}),mk({4,5,6,7,19,20})};
 }else if(typ==4){ // path, H0,H2 share another donor row3
  r.owner=6;r.d={mk({9,12}),mk({0,15}),mk({3,10})};r.b={bit(1),bit(4),0};
  r.h={mk({0,1,10,11,13,14}),mk({1,2,3,4,16,17}),mk({4,5,6,7,9,11})};
 }else if(typ==5||typ==6){ // path with external arc 2->0, not necessarily good
  r.owner=6;r.d={mk({6,9}),mk({0,12}),mk({3,15})};r.b={bit(1),bit(4),0};
  r.h={mk({0,1,7,8,10,11}),mk({1,2,3,4,13,14}),mk({4,5,6,7,16,17})};
  if(typ==6)r.h.push_back(mk({7,18,19})); // bad 2->0 implies intersection 7 lies P(f2)
 }else abort();
 for(int i=0;i<=r.owner;i++)r.x.push_back(mk({3*i,3*i+1,3*i+2}));
 for(int i=0;i<3;i++){r.s[i]=3*r.owner+i;r.y[i]=r.d[i]|bit(r.s[i]);r.fp[i]=r.x[r.owner]^bit(r.s[i]);}return r;
}
int main(int argc,char**argv){int first=argc>1?atoi(argv[1]):0,last=argc>2?atoi(argv[2]):7;for(int typ=first;typ<last;typ++){Root r=make_root(typ);World w;w.bases=r.x;for(M y:r.y)w.bases.push_back(y);bool ok=true;for(M h:r.h)if(!add_line(r,w,{h,0})){ok=false;break;}if(!ok||!reverse_ok(r,w)){cout<<"ROOT EXCLUDED "<<typ<<endl;continue;}Solver sol(r);ofstream cert("motif144-"+to_string(typ)+".cert");bool ans=sol.prove(w,0,cert);cert<<"Z "<<ans<<'\n';cout<<"TYPE "<<typ<<" ans "<<ans<<" nodes "<<sol.st.nodes<<" branches "<<sol.st.branches<<" leaves "<<sol.st.leaves<<" depth "<<sol.st.depth<<" dfs "<<sol.st.dfs<<" limit "<<sol.limit<<endl;}}
