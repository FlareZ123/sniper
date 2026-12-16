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
using M=uint32_t;
int pc(M a){return __builtin_popcount(a);}int low(M a){return __builtin_ctz(a);}M bit(int i){return M(1)<<i;}
constexpr int A=0,B=1,C=2,D=3,X=4,Y=5,U=6,V=7,S=8,T=9;
constexpr int nshared=12;constexpr M shared=(1<<nshared)-1;
M mk(initializer_list<int> xs){M r=0;for(int x:xs)r|=bit(x);return r;}
struct Line{M p,f;int tag;};
struct World{vector<Line> lines;vector<M> bases;};
using State=vector<M>;
struct Root{int fp,g,di,dj,pi,pj;State x,y;World wx,wy;bool mutual;};
struct Move{int side,i,j,a,b;M tr1,tr2;};
struct Stats{long long nodes=0,branches=0,leaves=0,dfs=0;int depth=0;};
bool legal(const World&w,M r){for(auto l:w.lines)if((l.p&r)==r)return false;return true;}
bool known(const World&w,M r){return find(w.bases.begin(),w.bases.end(),r)!=w.bases.end();}
bool add(World&w,Line l,bool mutual){
 bool again=true;while(again){again=false;for(int j=0;j<(int)w.lines.size();j++)if(pc(l.p&w.lines[j].p)>=2){l.p|=w.lines[j].p;l.f|=w.lines[j].f;l.tag|=w.lines[j].tag;w.lines.erase(w.lines.begin()+j);again=true;break;}}
 if(pc(l.p)>9||(l.p&l.f)||((l.tag&6)==6&&!mutual))return false;
 for(M r:w.bases)if((r&l.p)==r)return false;
 w.lines.push_back(l);return true;
}
bool sync(World&x,World&y,bool mutual){
 // The ten marked points are the same in both endpoints. Anonymous points are
 // deliberately not identified; project only the marked subset of each line.
 bool again=true;while(again){again=false;for(int side=0;side<2;side++){
  const World&src=side?y:x;World&dst=side?x:y;
  for(M r:src.bases)if((r&shared)==r&&!known(dst,r)){if(!legal(dst,r))return false;dst.bases.push_back(r);again=true;}
  for(auto l:src.lines){l.p&=shared;l.f&=shared;if(pc(l.p)<2)continue;bool done=false;for(auto t:dst.lines)if((t.p&l.p)==l.p&&(t.f&l.f)==l.f&&(t.tag&l.tag)==l.tag){done=true;break;}if(!done){if(!add(dst,l,mutual))return false;again=true;}}
 }}return true;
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
string key(const State&x,const State&y,int rem,int phase){string s; s.reserve(4*(x.size()+y.size())+2);s.push_back(rem);s.push_back(phase);for(auto* p:{&x,&y}){State v=*p;sort(v.begin()+2,v.end());for(M r:v)for(int z=0;z<4;z++)s.push_back((r>>(8*z))&255);}return s;}
struct Solver{
 Root r;Stats st;long long nodeLimit=1000000,dfsLimit=3000000;vector<Move> path;unordered_set<string> seen;long long currentDFS=0;bool limit=false;int goal=2;
 Solver(Root rr):r(move(rr)){}
 bool dfs(State&x,State&y,const World&wx,const World&wy,int rem,int phase){
  st.dfs++;if(++currentDFS>dfsLimit){limit=true;return false;}int lb=relaxed(x,y,goal);if(!lb)return true;if(lb>rem||!rem)return false;
  string ky=key(x,y,rem,phase);if(!seen.insert(move(ky)).second)return false;
  if(!phase&&dfs(x,y,wx,wy,rem,1))return true;if(limit)return false;
  State& z=phase?y:x;const World& w=phase?wy:wx;
  struct C{Move m;int lb,unknown;};vector<C> cand;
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
   cerr<<"RESIDUAL "<<r.fp<<' '<<r.g<<' '<<r.di<<' '<<r.dj<<' '<<r.pi<<' '<<r.pj<<" depth "<<depth<<" limit "<<limit<<" X ";print_state(r.x);cerr<<" Y ";print_state(r.y);cerr<<" XL ";for(auto l:wx.lines)cerr<<l.p<<':'<<l.f<<':'<<l.tag<<' ';cerr<<" YL ";for(auto l:wy.lines)cerr<<l.p<<':'<<l.f<<':'<<l.tag<<' ';cerr<<" XB ";print_state(wx.bases);cerr<<" YB ";print_state(wy.bases);cerr<<'\n';return false;
  }
  vector<Move> moves=path;if(cert){*cert<<"P "<<goal<<' '<<moves.size();for(auto m:moves)*cert<<' '<<m.side<<' '<<m.i<<' '<<m.j<<' '<<m.a<<' '<<m.b;*cert<<'\n';}
  bool any=false;for(auto m:moves)for(M tr:{m.tr1,m.tr2}){World& w=m.side?wy:wx;if(known(w,tr))continue;World wnew=w;if(add(wnew,{tr,0,0},r.mutual)){
    World xx=m.side?wx:wnew,yy=m.side?wnew:wy;if(sync(xx,yy,r.mutual)){
     any=true;st.branches++;if(cert)*cert<<"B "<<m.side<<' '<<tr<<'\n';if(!prove(xx,yy,depth+1,cert))return false;}
   }w.bases.push_back(tr);assert(sync(wx,wy,r.mutual));
  }if(!any)st.leaves++;if(cert)*cert<<"E\n";return true;
 }
};
vector<M> pairs(M r){vector<M> p;for(M v=r;v;v&=v-1)p.push_back(r^bit(low(v)));return p;}
M row_of(const State&z,int p){for(M r:z)if(r&bit(p))return r;assert(false);return 0;}
bool make_root(Root& r,int fp,int g,int di,int dj,int pi,int pj,int buffer){
 r={};r.fp=fp;r.g=g;r.di=di;r.dj=dj;r.pi=pi;r.pj=pj;int nx=nshared,ny=nshared;
 auto anonX=[&](){return bit(nx++);};auto anonY=[&](){return bit(ny++);};
 M Xi=mk({A,B,X}),Xj=mk({C,D,Y}),Yi=mk({Y,U,S}),Yj=mk({X,V,T});r.x={Xi,Xj};r.y={Yi,Yj};
 // Free labels: pp (same), pq (own), qp (cross); one paired and
 // one external (off/on L); external same/different (both off or s on L).
 M p=bit(U),q=bit(V); bool extOnS=(fp==9||fp==10),extOnT=(fp==5||fp==6);
 if(fp==0)p|=mk({S,T});if(fp==1){p|=bit(S);q|=bit(T);}if(fp==2){p|=bit(T);q|=bit(S);}
 if(fp==3||fp==5)p|=bit(S);if(fp==4||fp==6)q|=bit(S);
 while(pc(p)<3)p|=anonX();while(pc(q)<3)q|=anonX();r.x.push_back(p);r.x.push_back(q);
 if(fp>=3&&fp<=6)r.x.push_back(bit(T)|anonX()|anonX());
 else if(fp==7||fp==9)r.x.push_back(mk({S,T})|anonX());
 else if(fp==8||fp==10){r.x.push_back(bit(S)|anonX()|anonX());r.x.push_back(bit(T)|anonX()|anonX());}
 for(int i=0;i<buffer;i++)r.x.push_back((i<2?bit(10+i):anonX())|anonX()|anonX());
 M Lx=mk({A,B,C,D})|(p^bit(U))|(q^bit(V));assert(pc(Lx)==8);if(extOnS)Lx|=bit(S);if(extOnT)Lx|=bit(T);M Ly=Lx&shared;M off=shared&~Ly;
 vector<M> groups;if(g==0)groups={bit(A),bit(B),bit(C),bit(D)};if(g==1)groups={mk({A,C}),bit(B),bit(D)};if(g==2)groups={mk({A,C}),mk({B,D})};
 for(M z:groups){while(pc(z)<3)z|=anonY();r.y.push_back(z);}for(int i=0;i<buffer;i++)r.y.push_back((i<2?bit(10+i):anonY())|anonY()|anonY());
 M demands[2]={pairs(Xi)[di],pairs(Xj)[dj]},sel[2]={pairs(Yi)[pi],pairs(Yj)[pj]};M rows[2]={Xi,Xj},targets[2]={Yi,Yj};M normalD[2]={mk({A,B}),mk({C,D})},normalP[2]={mk({Y,U}),mk({X,V})};bool matching[2]={demands[0]==normalD[0]&&sel[0]==normalP[0],demands[1]==normalD[1]&&sel[1]==normalP[1]};
 r.mutual=bool(demands[0]&(Yj^sel[1]))&&bool(demands[1]&(Yi^sel[0]));r.wx.bases=r.x;r.wy.bases=r.y;
 if(!add(r.wx,{Lx,0,1},r.mutual)||!add(r.wy,{Ly,off,1},r.mutual))return false;
 for(int i=0;i<2;i++){
  if((targets[i]&Ly)&&!matching[i])return false;
  int a=low(demands[i]),b=low(demands[i]^bit(a));M ra=row_of(r.y,a),rb=row_of(r.y,b);if(ra==rb||ra==targets[i]||rb==targets[i])return false;
  M line=sel[i]|(ra^bit(a))|(rb^bit(b));if(pc(line)!=6)return false;M forbid=normalD[i]|demands[i];if(!matching[i])forbid|=rows[i];
  if(!add(r.wy,{line,forbid,2<<i},r.mutual))return false;
  if(!add(r.wx,{line&shared,forbid&shared,2<<i},r.mutual))return false;
 }
 return sync(r.wx,r.wy,r.mutual);
}
int main(int argc,char**argv){int mode=argc>1?atoi(argv[1]):0;int start=argc>2?atoi(argv[2]):0,end=argc>3?atoi(argv[3]):1000000;int buffer=argc>4?atoi(argv[4]):1;long long n=0,ok=0,bad=0,excluded=0,nodes=0,branches=0,leaves=0,dfs=0;int dep=0;auto tm=chrono::steady_clock::now();ofstream cert;if(mode==1)cert.open("mixed9-"+to_string(start)+"-"+to_string(end)+"-"+to_string(buffer)+".cert");
 for(int fp=0;fp<11;fp++)for(int g=0;g<3;g++)for(int di=0;di<3;di++)for(int dj=0;dj<3;dj++)for(int pi=0;pi<3;pi++)for(int pj=0;pj<3;pj++){
  Root r;if(!make_root(r,fp,g,di,dj,pi,pj,buffer)){excluded++;continue;}int ix=n++;if(ix<start||ix>=end)continue;
  Solver sol(r);bool ans;if(mode==0)ans=sol.find(r.wx,r.wy);else{cert<<"R "<<ix<<' '<<fp<<' '<<g<<' '<<di<<' '<<dj<<' '<<pi<<' '<<pj<<'\n';ans=sol.prove(r.wx,r.wy,0,&cert);cert<<"Z "<<ans<<'\n';cert.flush();}
  if(ans)ok++;else bad++;nodes+=sol.st.nodes;branches+=sol.st.branches;leaves+=sol.st.leaves;dfs+=sol.st.dfs;dep=max(dep,sol.st.depth);
  cout<<"root "<<ix<<' '<<fp<<' '<<g<<' '<<di<<' '<<dj<<' '<<pi<<' '<<pj<<" ans "<<ans<<" nodes "<<sol.st.nodes<<" dfs "<<sol.st.dfs<<" depth "<<sol.st.depth<<" limit "<<sol.limit<<endl;
 }
 cout<<"TOTAL roots "<<n<<" excluded "<<excluded<<" ok "<<ok<<" bad "<<bad<<" nodes "<<nodes<<" branches "<<branches<<" leaves "<<leaves<<" dfs "<<dfs<<" depth "<<dep<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-tm).count()<<endl;return bad?2:0;
}
