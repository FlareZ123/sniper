#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <functional>
#include <fstream>
#include <iostream>
#include <string>
#include <tuple>
#include <unordered_set>
#include <vector>
using namespace std;
using M=uint64_t;using Rows=vector<M>;
int pc(M a){return __builtin_popcountll(a);}int low(M a){return __builtin_ctzll(a);}M bit(int i){return M(1)<<i;}
M mk(initializer_list<int> xs){M r=0;for(int x:xs)r|=bit(x);return r;}
enum{A,B,C,G,H,J,D,E,F,T,S,U,V};
constexpr int NS=13;constexpr M shared=(M(1)<<NS)-1;
struct Line{M p,f;};struct World{vector<Line> lines;vector<M> bases;};
struct Root{int type,gp,ip,rp;Rows x,y;World wx,wy;M owner,qi;};
struct Move{int side,i,j,a,b;M tr1,tr2;};struct Stats{long long nodes=0,branches=0,leaves=0,dfs=0;int depth=0;};
vector<M> pairs(M r){vector<M> p;for(M v=r;v;v&=v-1)p.push_back(r^bit(low(v)));return p;}
M row_of(const Rows&z,int p){for(M r:z)if(r&bit(p))return r;assert(false);return 0;}
bool legal(const World&w,M r){for(auto l:w.lines)if((l.p&r)==r)return false;return true;}
bool known(const World&w,M r){return find(w.bases.begin(),w.bases.end(),r)!=w.bases.end();}
bool add(World&w,Line l){if(pc(l.p)<2)return false;bool again=true;while(again){again=false;for(int j=0;j<(int)w.lines.size();j++)if(pc(l.p&w.lines[j].p)>=2){l.p|=w.lines[j].p;l.f|=w.lines[j].f;w.lines.erase(w.lines.begin()+j);again=true;break;}}
 if(l.p&l.f)return false;for(M r:w.bases)if((r&l.p)==r)return false;w.lines.push_back(l);return true;}
bool sync(World&x,World&y){bool again=true;while(again){again=false;for(int side=0;side<2;side++){
 const World&src=side?y:x;World&dst=side?x:y;
 for(M r:src.bases)if((r&shared)==r&&!known(dst,r)){if(!legal(dst,r))return false;dst.bases.push_back(r);again=true;}
 for(auto l:src.lines){l.p&=shared;l.f&=shared;if(pc(l.p)<2)continue;bool done=false;for(auto t:dst.lines)if((t.p&l.p)==l.p&&(t.f&l.f)==l.f){done=true;break;}if(!done){if(!add(dst,l))return false;again=true;}}
 }}return true;}
bool pair_restrictions(const World&w,const Rows&z,M demands){for(auto L:w.lines){M paired=0;for(M R:z)if(pc(L.p&R)==2)paired|=R&L.p;if(pc(paired&demands)>1)return false;}return true;}
bool viable(const Root&r,World x,World y,M q){return sync(x,y)&&pair_restrictions(x,r.x,mk({D,E}))&&pair_restrictions(x,r.x,mk({A,F,T}))&&pair_restrictions(y,r.y,r.qi)&&pair_restrictions(y,r.y,q);}
bool reverse_j(const Root&r,const World&wx,const World&wy){
 M Xi=r.x[1],Yi=r.y[1],AI=mk({G,H}),L=mk({D,E,F,T});
 M q=AI; M ra=row_of(r.y,G),rb=row_of(r.y,H),Yc=row_of(r.y,C),Yb=row_of(r.y,B);
 if(ra==rb||ra==Yi||rb==Yi||Yc==Yb||Yc==Yi||Yc==r.y[0])return false;
 M w=bit(J),Yw=row_of(r.y,J),pw=Yw^w;
 for(M p:{mk({A,F}),mk({A,T})}){
  M z=p^bit(A),line=p|(ra^bit(G))|(rb^bit(H));
  World x=wx,y=wy;
  if(!add(y,{line,AI})||!add(y,{pw,w|z})||!add(y,{L|(Yc^bit(C)),mk({A,B,C,S})}))continue;
  if(!sync(x,y))continue;
  if(pair_restrictions(x,r.x,mk({D,E}))&&pair_restrictions(x,r.x,mk({A,F,T}))&&pair_restrictions(y,r.y,mk({A,B,C}))&&pair_restrictions(y,r.y,q))return true;
 }
 return false;
}
bool checks(const Root&r,const World&x,const World&y){
 // Forward tail is clean. Its actual H_i cannot equal P_X(s).
 M p=r.owner^bit(S);for(auto L:x.lines){if((L.p&(mk({A,B})|p))==(mk({A,B})|p))return false;if(r.ip && (L.p&mk({A,B,S}))==mk({A,B,S}))return false;}
 return pair_restrictions(x,r.x,mk({D,E}))&&pair_restrictions(x,r.x,mk({A,F,T}))&&pair_restrictions(y,r.y,r.qi)&&reverse_j(r,x,y);
}
int relaxed(const Rows&x,const Rows&y,int goal){if(goal<2)return 3-pc(x[goal]&y[goal]&shared);int q[3][3]={};M xx=x[0]|x[1];for(int i=0;i<2;i++)for(M z=x[i];z;z&=z-1){M p=bit(low(z));int j=(p&shared)?((p&y[0])?0:(p&y[1])?1:2):2;q[i][j]++;}for(int j=0;j<2;j++)for(M z=y[j];z;z&=z-1){M p=bit(low(z));if(!(p&shared)||!(p&xx))q[2][j]++;}int n=0,c=0;for(int i=0;i<3;i++)for(int j=0;j<3;j++)if(i!=j)n+=q[i][j];for(int i=0;i<3;i++)for(int j=i+1;j<3;j++)c+=min(q[i][j],q[j][i]);assert((n-2*c)%3==0);return n-c-(n-2*c)/3;}
string key(const Rows&x,const Rows&y,int rem,int phase){string s;s.reserve(8*(x.size()+y.size())+2);s.push_back(rem);s.push_back(phase);for(auto* p:{&x,&y}){Rows v=*p;sort(v.begin()+2,v.end());for(M r:v)for(int z=0;z<8;z++)s.push_back((r>>(8*z))&255);}return s;}
struct Solver{Root r;Stats st;long long nodeLimit=150000,dfsLimit=3000000;vector<Move> path;unordered_set<string> seen;long long currentDFS=0;bool limit=false;int goal=2;Solver(Root rr):r(move(rr)){}
 bool dfs(Rows&x,Rows&y,const World&wx,const World&wy,int rem,int phase){st.dfs++;if(++currentDFS>dfsLimit){limit=true;return false;}int lb=relaxed(x,y,goal);if(!lb)return true;if(lb>rem||!rem)return false;if(!seen.insert(key(x,y,rem,phase)).second)return false;if(!phase&&dfs(x,y,wx,wy,rem,1))return true;if(limit)return false;
 Rows&z=phase?y:x;const World&w=phase?wy:wx;struct Candidate{Move m;int lb,unknown;};vector<Candidate> cand;
 for(int i=0;i<(int)z.size();i++)for(int j=i+1;j<(int)z.size();j++){if(goal<2&&i!=goal&&j!=goal&&lb==rem)continue;if(goal==2&&i>=2&&lb==rem)continue;M ri=z[i],rj=z[j];for(M ai=ri;ai;ai&=ai-1)for(M bj=rj;bj;bj&=bj-1){int a=low(ai),b=low(bj);M t1=ri^bit(a)^bit(b),t2=rj^bit(a)^bit(b);if(!legal(w,t1)||!legal(w,t2))continue;z[i]=t1;z[j]=t2;int nl=relaxed(x,y,goal);z[i]=ri;z[j]=rj;if(nl>rem-1)continue;cand.push_back({{phase,i,j,a,b,t1,t2},nl,(!known(w,t1))+(!known(w,t2))});}}
 sort(cand.begin(),cand.end(),[](auto a,auto b){return tie(a.lb,a.unknown)<tie(b.lb,b.unknown);});for(auto c:cand){Move m=c.m;M ri=z[m.i],rj=z[m.j];z[m.i]=m.tr1;z[m.j]=m.tr2;path.push_back(m);if(dfs(x,y,wx,wy,rem-1,phase))return true;path.pop_back();z[m.i]=ri;z[m.j]=rj;if(limit)return false;}return false;}
 bool find(const World&wx,const World&wy){for(int g:{0,1,2}){goal=g;Rows x=r.x,y=r.y;path.clear();seen.clear();currentDFS=0;limit=false;if(dfs(x,y,wx,wy,g<2?3:6,0))return true;if(limit&&g==2)return false;}return false;}
 bool prove(World wx,World wy,int depth,ostream&cert){if(++st.nodes>nodeLimit){limit=true;return false;}st.depth=max(st.depth,depth);if(!find(wx,wy)){cerr<<"RESIDUAL "<<r.type<<' '<<r.gp<<' '<<r.ip<<' '<<r.rp<<" depth "<<depth<<" limit "<<limit<<" X ";for(M a:r.x)cerr<<a<<' ';cerr<<" Y ";for(M a:r.y)cerr<<a<<' ';cerr<<" XL ";for(auto a:wx.lines)cerr<<a.p<<':'<<a.f<<' ';cerr<<" YL ";for(auto a:wy.lines)cerr<<a.p<<':'<<a.f<<' ';cerr<<" XB ";for(M a:wx.bases)cerr<<a<<' ';cerr<<" YB ";for(M a:wy.bases)cerr<<a<<' ';cerr<<'\n';return false;}
 vector<Move> moves=path;cert<<"P "<<goal<<' '<<moves.size();for(auto m:moves)cert<<' '<<m.side<<' '<<m.i<<' '<<m.j<<' '<<m.a<<' '<<m.b;cert<<'\n';bool any=false;for(auto m:moves)for(M tr:{m.tr1,m.tr2}){World&w=m.side?wy:wx;if(known(w,tr))continue;World wnew=w;if(add(wnew,{tr,0})){World xx=m.side?wx:wnew,yy=m.side?wnew:wy;if(sync(xx,yy)&&checks(r,xx,yy)){any=true;st.branches++;cert<<"B "<<m.side<<' '<<tr<<'\n';if(!prove(xx,yy,depth+1,cert))return false;}}w.bases.push_back(tr);assert(sync(wx,wy));}if(!any)st.leaves++;cert<<"E\n";return true;}
};
vector<vector<M>> groupings(int type){vector<vector<M>> out;vector<M> g;vector<int> marks={B,C,G,H,J,U};if(type==2)marks.push_back(V);function<void(int)> f=[&](int i){if(i==(int)marks.size()){out.push_back(g);return;}M p=bit(marks[i]);for(int j=0;j<(int)g.size();j++){if(pc(g[j])==3)continue;g[j]|=p;f(i+1);g[j]^=p;}g.push_back(p);f(i+1);g.pop_back();};f(0);return out;}
bool make_root(Root&r,const vector<M>&groups,int type,int gp,int ip,int rp){r={};r.type=type;r.gp=gp;r.ip=ip;r.rp=rp;int nx=NS,ny=NS;auto fillx=[&](M p){while(pc(p)<3)p|=bit(nx++);return p;};auto filly=[&](M p){while(pc(p)<3)p|=bit(ny++);return p;};
 M Xi=mk({A,B,C}),Xj=mk({G,H,J}),Xd=type==0?mk({D,S,U}):fillx(bit(D)),Xe=fillx(bit(E)),Xf=type==1?mk({F,S,U}):fillx(bit(F)),Xt=fillx(bit(T)),Yi=mk({D,E,S}),Yj=mk({A,F,T});
 r.x={Xi,Xj,Xd,Xe,Xf,Xt};if(type==2)r.x.push_back(mk({S,U,V}));r.owner=type==0?Xd:type==1?Xf:r.x.back();M off=0;r.y={Yi,Yj};for(M z:groups)r.y.push_back(filly(z));r.wx.bases=r.x;r.wy.bases=r.y;
 M L0=mk({A,B})|(Xd^bit(D))|(Xe^bit(E)),L1=mk({B,C,G,H})|(Xf^bit(F))|(Xt^bit(T));
 if(!add(r.wx,{L0,mk({C,D,E})|off})||!add(r.wx,{L1,mk({A,F,T,J})|off}))return false;
 if(!add(r.wx,{mk({D,E,F,T}),mk({A,B,S})})||!add(r.wx,{r.owner^bit(S),mk({B,S})}))return false;
 // A38: K_i = P_Y(a), with a eligible as reverse demand; choose one companion b or c.
 r.qi=mk({A,ip?C:B});M Yq=row_of(r.y,ip?C:B);M fi=mk({A,B})|r.qi;if(ip)fi|=Xi;
 if(!add(r.wy,{mk({D,E,F,T})|(Yq^bit(ip?C:B)),fi}))return false;
 // If X_i intersects Y_i's line, matching is forced; here qi=a,c is impossible if s lies on H_i.
 if(type==0&&ip)return false;
 // Reverse witness of free owner: all its labels lie in known target rows, so enumerate its demand pair.
 M q=pairs(r.owner)[rp];int u=low(q),v=low(q^bit(u));M Yu=row_of(r.y,u),Yv=row_of(r.y,v);if(Yu==Yv)return false;
 if(!add(r.wy,{(Yu^bit(u))|(Yv^bit(v)),q}))return false;
 return sync(r.wx,r.wy)&&checks(r,r.wx,r.wy);
}
int main(int argc,char**argv){int type=argc>1?atoi(argv[1]):0,mode=argc>2?atoi(argv[2]):0,start=argc>3?atoi(argv[3]):0,end=argc>4?atoi(argv[4]):1000000;long long n=0,ok=0,bad=0,excluded=0,nodes=0,branches=0,leaves=0,dfs=0;int dep=0;auto tm=chrono::steady_clock::now();ofstream cert;if(mode)cert.open("bigood42-nobuf-"+to_string(type)+"-"+to_string(start)+"-"+to_string(end)+".cert");auto gs=groupings(type);
 for(int gp=0;gp<(int)gs.size();gp++)for(int ip=0;ip<1;ip++)for(int rp=0;rp<3;rp++){Root r;if(!make_root(r,gs[gp],type,gp,ip,rp)){excluded++;continue;}int ix=n++;if(ix<start||ix>=end)continue;Solver sol(r);bool ans;if(mode==0)ans=sol.find(r.wx,r.wy);else{cert<<"R "<<ix<<' '<<gp<<' '<<ip<<' '<<rp<<'\n';ans=sol.prove(r.wx,r.wy,0,cert);cert<<"Z "<<ans<<'\n';cert.flush();}if(ans)ok++;else bad++;nodes+=sol.st.nodes;branches+=sol.st.branches;leaves+=sol.st.leaves;dfs+=sol.st.dfs;dep=max(dep,sol.st.depth);cout<<"root "<<ix<<' '<<gp<<' '<<ip<<' '<<rp<<" ans "<<ans<<" nodes "<<sol.st.nodes<<" dfs "<<sol.st.dfs<<" depth "<<sol.st.depth<<" limit "<<sol.limit<<endl;}
 cout<<"TOTAL type "<<type<<" groupings "<<gs.size()<<" roots "<<n<<" excluded "<<excluded<<" ok "<<ok<<" bad "<<bad<<" nodes "<<nodes<<" branches "<<branches<<" leaves "<<leaves<<" dfs "<<dfs<<" depth "<<dep<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-tm).count()<<endl;return bad?2:0;}
