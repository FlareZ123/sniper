#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <functional>
#include <fstream>
#include <iostream>
#include <numeric>
#include <set>
#include <string>
#include <tuple>
#include <unordered_set>
#include <vector>
using namespace std;
using M=uint64_t;
int pc(M a){return __builtin_popcountll(a);}int low(M a){return __builtin_ctzll(a);}M bit(int i){return M(1)<<i;}
constexpr int A=0,B=1,C=2,D=3,E=4,F=5,S=6,T=7,Z=8,G=9,H=10,J=11;
constexpr int nshared=12;constexpr M shared=(M(1)<<nshared)-1;
M mk(initializer_list<int> xs){M r=0;for(int x:xs)r|=bit(x);return r;}
struct Line{M p,f;int tag;};
struct World{vector<Line> lines;vector<M> bases;};
using State=vector<M>;
struct Root{int gp,dp,rp,buffer;State x,y;World wx,wy;};
struct Move{int side,i,j,a,b;M tr1,tr2;};
struct Stats{long long nodes=0,branches=0,leaves=0,dfs=0;int depth=0;};
bool legal(const World&w,M r){for(auto l:w.lines)if((l.p&r)==r)return false;return true;}
bool known(const World&w,M r){return find(w.bases.begin(),w.bases.end(),r)!=w.bases.end();}
bool add(World&w,Line l){
 bool again=true;while(again){again=false;for(int j=0;j<(int)w.lines.size();j++)if(pc(l.p&w.lines[j].p)>=2){l.p|=w.lines[j].p;l.f|=w.lines[j].f;l.tag|=w.lines[j].tag;w.lines.erase(w.lines.begin()+j);again=true;break;}}
 if(l.p&l.f)return false;
 for(M r:w.bases)if((r&l.p)==r)return false;
 w.lines.push_back(l);return true;
}
bool sync(World&x,World&y){
 bool again=true;while(again){again=false;for(int side=0;side<2;side++){
  const World&src=side?y:x;World&dst=side?x:y;
  for(M r:src.bases)if((r&shared)==r&&!known(dst,r)){if(!legal(dst,r))return false;dst.bases.push_back(r);again=true;}
  for(auto l:src.lines){l.p&=shared;l.f&=shared;if(pc(l.p)<2)continue;bool done=false;for(auto t:dst.lines)if((t.p&l.p)==l.p&&(t.f&l.f)==l.f&&(t.tag&l.tag)==l.tag){done=true;break;}if(!done){if(!add(dst,l))return false;again=true;}}
 }}return true;
}
vector<M> pairs(M r){vector<M> p;for(M v=r;v;v&=v-1)p.push_back(r^bit(low(v)));return p;}
M row_of(const State&z,int p){for(M r:z)if(r&bit(p))return r;assert(false);return 0;}
bool contains_line_point(const World&w,M pair,M p){for(auto l:w.lines)if((l.p&pair)==pair&&(l.p&p))return true;return false;}
// All necessary mixed-witness options at j. The other reverse witnesses are forced at roots.
bool reverse_j(const Root&r,const World&wx,const World&wy){
 M Xi=r.x[1],Yi=r.y[1],AI=mk({G,H}),DI=mk({A,F});
 bool hit=contains_line_point(wx,AI,Yi);
 for(M q:pairs(Xi))for(M p:pairs(Yi)){
  if(hit&&(q!=AI||p!=DI))continue;
  int a=low(q),b=low(q^bit(a));M ra=row_of(r.y,a),rb=row_of(r.y,b);
  if(ra==rb||ra==Yi||rb==Yi)continue;
  M line=p|(ra^bit(a))|(rb^bit(b));M forbid=AI|q;if(q!=AI||p!=DI)forbid|=Xi;
  World x=wx,y=wy;if(!add(y,{line,forbid,0}))continue;if(sync(x,y))return true;
 }return false;
}
bool checks(const Root&r,const World&x,const World&y){
 // The two forward demanded labels cannot both be paired points on a source line.
 for(auto L:x.lines){for(M dem:{mk({D,E}),mk({A,F})})if((L.p&dem)==dem){bool both=true;for(M q=dem;q;q&=q-1){int p=low(q);if(pc(L.p&row_of(r.x,p))<2)both=false;}if(both)return false;}}
 // If H_j contains both s and z, the head would be dirty.
 for(auto L:x.lines){if((L.p&mk({G,H,S,Z}))==mk({G,H,S,Z}))return false;
   if(r.dp!=2&&(L.p&mk({A,B,S}))==mk({A,B,S}))return false;}
 return reverse_j(r,x,y);
}
void print_state(const State&s){for(M r:s)cerr<<r<<' ';}
int relaxed(const State&x,const State&y,int goal){
 if(goal<2)return 3-pc(x[goal]&y[goal]&shared);
 int q[3][3]={};M xx=x[0]|x[1],yy=y[0]|y[1];
 for(int i=0;i<2;i++)for(M z=x[i];z;z&=z-1){M p=bit(low(z));int j=(p&shared)?((p&y[0])?0:(p&y[1])?1:2):2;q[i][j]++;}
 for(int j=0;j<2;j++)for(M z=y[j];z;z&=z-1){M p=bit(low(z));if(!(p&shared)||!(p&xx))q[2][j]++;}
 int n=0,c=0;for(int i=0;i<3;i++)for(int j=0;j<3;j++)if(i!=j)n+=q[i][j];
 for(int i=0;i<3;i++)for(int j=i+1;j<3;j++)c+=min(q[i][j],q[j][i]);
 assert((n-2*c)%3==0);return n-c-(n-2*c)/3;
}
string key(const State&x,const State&y,int rem,int phase){string s; s.reserve(8*(x.size()+y.size())+2);s.push_back(rem);s.push_back(phase);for(auto* p:{&x,&y}){State v=*p;sort(v.begin()+2,v.end());for(M r:v)for(int z=0;z<8;z++)s.push_back((r>>(8*z))&255);}return s;}
struct Solver{
 Root r;Stats st;long long nodeLimit=150000,dfsLimit=3000000;vector<Move> path;unordered_set<string> seen;long long currentDFS=0;bool limit=false;int goal=2;
 Solver(Root rr):r(move(rr)){}
 bool dfs(State&x,State&y,const World&wx,const World&wy,int rem,int phase){
  st.dfs++;if(++currentDFS>dfsLimit){limit=true;return false;}int lb=relaxed(x,y,goal);if(!lb)return true;if(lb>rem||!rem)return false;
  string ky=key(x,y,rem,phase);if(!seen.insert(move(ky)).second)return false;
  if(!phase&&dfs(x,y,wx,wy,rem,1))return true;if(limit)return false;
  State& z=phase?y:x;const World& w=phase?wy:wx;
  struct Candidate{Move m;int lb,unknown;};vector<Candidate> cand;
  for(int i=0;i<(int)z.size();i++)for(int j=i+1;j<(int)z.size();j++){
   if(goal<2&&i!=goal&&j!=goal&&lb==rem)continue;
   if(goal==2&&i>=2&&lb==rem)continue;
   M ri=z[i],rj=z[j];for(M ai=ri;ai;ai&=ai-1)for(M bj=rj;bj;bj&=bj-1){int a=low(ai),b=low(bj);M t1=ri^bit(a)^bit(b),t2=rj^bit(a)^bit(b);if(!legal(w,t1)||!legal(w,t2))continue;z[i]=t1;z[j]=t2;int nl=relaxed(x,y,goal);z[i]=ri;z[j]=rj;if(nl>rem-1)continue;cand.push_back({{phase,i,j,a,b,t1,t2},nl,(!known(w,t1))+(!known(w,t2))});}
  }
  sort(cand.begin(),cand.end(),[](auto a,auto b){return tie(a.lb,a.unknown)<tie(b.lb,b.unknown);});
  for(auto c:cand){Move m=c.m;M ri=z[m.i],rj=z[m.j];z[m.i]=m.tr1;z[m.j]=m.tr2;path.push_back(m);if(dfs(x,y,wx,wy,rem-1,phase))return true;path.pop_back();z[m.i]=ri;z[m.j]=rj;if(limit)return false;}
  return false;
 }
 bool find(const World&wx,const World&wy){for(int g:{0,1,2}){goal=g;State x=r.x,y=r.y;path.clear();seen.clear();currentDFS=0;limit=false;if(dfs(x,y,wx,wy,g<2?3:6,0))return true;if(limit&&g==2)return false;}return false;}
 bool prove(World wx,World wy,int depth,ostream*cert=nullptr){
  if(++st.nodes>nodeLimit){limit=true;return false;}st.depth=max(st.depth,depth);
  if(!find(wx,wy)){
   cerr<<"RESIDUAL "<<r.gp<<' '<<r.dp<<' '<<r.rp<<" depth "<<depth<<" limit "<<limit<<" X ";print_state(r.x);cerr<<" Y ";print_state(r.y);cerr<<" XL ";for(auto l:wx.lines)cerr<<l.p<<':'<<l.f<<':'<<l.tag<<' ';cerr<<" YL ";for(auto l:wy.lines)cerr<<l.p<<':'<<l.f<<':'<<l.tag<<' ';cerr<<" XB ";print_state(wx.bases);cerr<<" YB ";print_state(wy.bases);cerr<<'\n';return false;
  }
  vector<Move> moves=path;if(cert){*cert<<"P "<<goal<<' '<<moves.size();for(auto m:moves)*cert<<' '<<m.side<<' '<<m.i<<' '<<m.j<<' '<<m.a<<' '<<m.b;*cert<<'\n';}
  bool any=false;for(auto m:moves)for(M tr:{m.tr1,m.tr2}){World& w=m.side?wy:wx;if(known(w,tr))continue;World wnew=w;if(add(wnew,{tr,0,0})){
    World xx=m.side?wx:wnew,yy=m.side?wnew:wy;if(sync(xx,yy)&&checks(r,xx,yy)){
     any=true;st.branches++;if(cert)*cert<<"B "<<m.side<<' '<<tr<<'\n';if(!prove(xx,yy,depth+1,cert))return false;}
   }w.bases.push_back(tr);assert(sync(wx,wy));
  }if(!any)st.leaves++;if(cert)*cert<<"E\n";return true;
 }
};
vector<vector<M>> groupings(){vector<vector<M>> out;vector<M> g;int marks[]={B,C,Z,G,H,J};function<void(int)> f=[&](int i){if(i==6){out.push_back(g);return;}M p=bit(marks[i]);for(int j=0;j<(int)g.size();j++){if(pc(g[j])==3)continue;g[j]|=p;f(i+1);g[j]^=p;}g.push_back(p);f(i+1);g.pop_back();};f(0);return out;}
bool make_root(Root& r,const vector<M>& groups,int gp,int dp,int rp){
 r={};r.gp=gp;r.dp=dp;r.rp=rp;int nx=nshared,ny=nshared;
 auto anonX=[&](){return bit(nx++);};auto anonY=[&](){return bit(ny++);};
 auto fillx=[&](M p){while(pc(p)<3)p|=anonX();return p;};auto filly=[&](M p){while(pc(p)<3)p|=anonY();return p;};
 M Xi=mk({A,B,C}),Xj=mk({G,H,J}),Xd=fillx(bit(D)),Xe=fillx(bit(E)),Xf=fillx(bit(F)),Xr=mk({S,T,Z}),Yi=mk({D,E,S}),Yj=mk({A,F,T});
 r.x={Xi,Xj,Xd,Xe,Xf,Xr};r.y={Yi,Yj};for(M z:groups)r.y.push_back(filly(z));
 r.wx.bases=r.x;r.wy.bases=r.y;
 M L0=mk({A,B})|(Xd^bit(D))|(Xe^bit(E)),L1=mk({B,C,G,H})|(Xf^bit(F));
 if(!add(r.wx,{L0,mk({C,D,E}),1})||!add(r.wx,{L1,mk({A,F,J}),2}))return false;
 // Both demands on L=ft; s and a off L. Goodness b off P(s).
 if(!add(r.wx,{mk({D,E,F,T}),mk({A,S}),4})||!add(r.wx,{mk({T,Z}),mk({B,S}),16}))return false;
 // Reverse witness of i: center {d,e}, with any q of X_i.
 M q=pairs(Xi)[dp]; // omitted point dp=0 -> {b,c}; dp=1 -> {a,c}; dp=2 -> {a,b}.
 int u=low(q),v=low(q^bit(u));M Yu=row_of(r.y,u),Yv=row_of(r.y,v);
 if(Yu==Yv||Yu==Yi||Yv==Yi)return false;
 M forbi=mk({A,B})|q;if(q!=mk({A,B}))forbi|=Xi;
 if(!add(r.wy,{mk({D,E})|(Yu^bit(u))|(Yv^bit(v)),forbi,32}))return false;
 // Reverse witness R: demands z and either s or t.
 M Yz=row_of(r.y,Z),line=(rp?mk({A,F}):mk({D,E}))|(Yz^bit(Z));
 M forb=rp?mk({T,Z}):mk({S,Z});
 if(!add(r.wy,{line,forb,64}))return false;
 // If K_R=af, d,e are not on it (both lie on distinct ft).
 if(rp&&!add(r.wy,{mk({A,F}),mk({D,E,T,Z}),64}))return false;

 return sync(r.wx,r.wy)&&checks(r,r.wx,r.wy);
}
int main(int argc,char**argv){int mode=argc>1?atoi(argv[1]):0;int start=argc>2?atoi(argv[2]):0,end=argc>3?atoi(argv[3]):1000000;long long n=0,ok=0,bad=0,excluded=0,nodes=0,branches=0,leaves=0,dfs=0;int dep=0;auto tm=chrono::steady_clock::now();ofstream cert;if(mode==1)cert.open("mixed-two-"+to_string(start)+"-"+to_string(end)+".cert");auto gs=groupings();
 for(int gp=0;gp<(int)gs.size();gp++)for(int dp=0;dp<3;dp++)for(int rp=0;rp<2;rp++){Root r;if(!make_root(r,gs[gp],gp,dp,rp)){excluded++;continue;}int ix=n++;if(ix<start||ix>=end)continue;
  Solver sol(r);bool ans;if(mode==0)ans=sol.find(r.wx,r.wy);else{cert<<"R "<<ix<<' '<<gp<<' '<<dp<<' '<<rp<<'\n';ans=sol.prove(r.wx,r.wy,0,&cert);cert<<"Z "<<ans<<'\n';cert.flush();}
  if(ans)ok++;else bad++;nodes+=sol.st.nodes;branches+=sol.st.branches;leaves+=sol.st.leaves;dfs+=sol.st.dfs;dep=max(dep,sol.st.depth);
  cout<<"root "<<ix<<' '<<gp<<' '<<dp<<' '<<rp<<" ans "<<ans<<" nodes "<<sol.st.nodes<<" dfs "<<sol.st.dfs<<" depth "<<sol.st.depth<<" limit "<<sol.limit<<endl;
 }
 cout<<"TOTAL groupings "<<gs.size()<<" roots "<<n<<" excluded "<<excluded<<" ok "<<ok<<" bad "<<bad<<" nodes "<<nodes<<" branches "<<branches<<" leaves "<<leaves<<" dfs "<<dfs<<" depth "<<dep<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-tm).count()<<endl;return bad?2:0;
}
