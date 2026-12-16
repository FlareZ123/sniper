// Exact two-sided seam test. Compile C++17 with assertions enabled.
#include "m4_agent9_common.hpp"
struct Side {
 vector<Graph> G; vector<unordered_map<int,vector<int>>> pred; vector<vector<int>> reach;
 Side(Automaton&a,vector<int>S,vector<int>const&w){
  reach.push_back(S);
  for(int sym:w){
   unordered_map<int,vector<int>> mp;vector<int>T;vector<char> seen(a.pos.size());
   for(int s:S)for(int t:a.get(s,sym)){
    mp[reversed(a,t)].push_back(reversed(a,s));
    if(!seen[t])seen[t]=1,T.push_back(t);
   }
   for(auto&[s,v]:mp){sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());}
   sort(T.begin(),T.end());auto z=a.sy.at(sym);
   for(auto&[d,i]:z.D)i=z.n-1-i-d;
   G.emplace_back(z.n,z.D);assert(G.back().connected&&G.back().n<64);
   pred.push_back(move(mp));S=move(T);reach.push_back(S);
  }
 }
};
struct Solver {
 Automaton&a;Side &L,&R;int M;vector<unsigned char> occ[2];long long nodes=0;
 Solver(Automaton&a,Side&L,Side&R,int M):a(a),L(L),R(R),M(M){for(auto&o:occ)o.resize(2*M+1);}
 bool used(int side,int x,bool flip){if(flip)side^=1,x=-x;assert(abs(x)<=M);return occ[side][x+M];}
 void place(int side,int x,bool flip,bool put){if(flip)side^=1,x=-x;assert(abs(x)<=M);assert(occ[side][x+M]!=put);occ[side][x+M]=put;}
 struct End{int state,shift;bool fixed;};
 struct Part {
  Solver&e;Automaton&a;const Graph&g;bool flip;int il,ir,sl,sr,xl,xr;vector<int>x;ull assigned=0;int cnt=0;int rootShift;vector<int> right;
  Part(Solver&e,const Graph&g,bool f,int il,int ir,int sl,int sr,int xl,int xr):e(e),a(e.a),g(g),flip(f),il(il),ir(ir),sl(sl),sr(sr),xl(xl),xr(xr),x(g.n),right(g.n,-1){
   int s=flip?sl:sr;rootShift=flip?xl:xr;
   for(int j=0;j<4;j++){
    x[j]=a.pos[s][j]+rootShift;x[g.h+j]=a.pos[s][4+j]+rootShift;
    assert(e.used(0,x[j],flip)&&e.used(1,x[g.h+j],flip));
    assigned|=(1ULL<<j)|(1ULL<<(g.h+j));right[g.h-4+j]=j;right[2*g.h-4+j]=4+j;
   }cnt=8;
  }
  bool ok(int i,int z){
   bool s=g.side(i);if(e.used(s,z,flip))return false;
   int count=0;for(int p:a.p)count+=e.used(!s,z+(s?-p:p),flip);
   if(count!=__builtin_popcountll(g.mask[i]&assigned))return false;
   ull rem=g.mask[i]&assigned;while(rem){int j=__builtin_ctzll(rem);rem&=rem-1;if(!a.has(s?z-x[j]:x[j]-z))return false;}
   return true;
  }
  vector<End> filter(vector<End>const&v,int i,int z){
   if(right[i]<0)return v;vector<End>F;
   for(auto u:v){int d=z-a.pos[u.state][right[i]];if(!u.fixed||u.shift==d){u.shift=d;u.fixed=true;F.push_back(u);}}return F;
  }
  bool dfs(vector<End>const&E){
   nodes();
   if(cnt==g.n){assert(E.size()==1&&E[0].fixed);auto t=E[0];return flip?e.search(il-1,ir,t.state,sr,t.shift,xr):e.search(il,ir-1,sl,t.state,xl,t.shift);}
   int best=-1,nb=6,degree=-1;array<int,5> poss{};ull rem=((1ULL<<g.n)-1)&~assigned;
   while(rem){
    int i=__builtin_ctzll(rem);rem&=rem-1;ull ad=g.mask[i]&assigned;if(!ad)continue;
    int j=__builtin_ctzll(ad),na=0;array<int,5>q{};bool s=g.side(i);
    for(int p:a.p){int z=x[j]+(s?p:-p);if(!ok(i,z))continue;
     if(right[i]>=0){bool good=false;for(auto u:E)if(!u.fixed||u.shift+a.pos[u.state][right[i]]==z){good=true;break;}if(!good)continue;}q[na++]=z;}
    if(!na)return false;
    int deg=(int)g.adj[i].size()+2*__builtin_popcountll(ad)+(right[i]>=0?2:0);
    if(na<nb||(na==nb&&deg>degree)){best=i;nb=na;poss=q;degree=deg;if(nb==1)break;}
   }
   assert(best>=0);assigned|=1ULL<<best;cnt++;
   for(int j=0;j<nb;j++){
    int z=poss[j];x[best]=z;e.place(g.side(best),z,flip,1);auto F=filter(E,best,z);
    bool found=!F.empty()&&dfs(F);e.place(g.side(best),z,flip,0);
    if(found){cnt--;assigned^=1ULL<<best;return true;}
   }cnt--;assigned^=1ULL<<best;return false;
  }
  void nodes(){e.nodes++;}
  bool run(vector<int>const&ends){
   vector<End>E;for(int s:ends)E.push_back({s,0,false});
   for(int i=0;i<g.n;i++)if((assigned>>i&1)&&right[i]>=0)E=filter(E,i,x[i]);
   return !E.empty()&&dfs(E);
  }
 };
 bool search(int il,int ir,int sl,int sr,int xl,int xr){
  nodes++;if(il<0&&ir<0)return true;const vector<int>*l=nullptr,*r=nullptr;
  if(il>=0){auto it=L.pred[il].find(sl);if(it==L.pred[il].end())return false;l=&it->second;}
  if(ir>=0){auto it=R.pred[ir].find(sr);if(it==R.pred[ir].end())return false;r=&it->second;}
  bool flip=!r||(l&&make_pair(l->size(),L.G[il].n)<=make_pair(r->size(),R.G[ir].n));
  if(flip){Part P(*this,L.G[il],true,il,ir,sl,sr,xl,xr);return P.run(*l);}
  Part P(*this,R.G[ir],false,il,ir,sl,sr,xl,xr);return P.run(*r);
 }
 bool test(){
  auto&A=L.reach.back(),&B=R.reach.back();
  for(int s:A)if(binary_search(B.begin(),B.end(),reversed(a,s))){
   auto&q=a.pos[s];for(int j=0;j<4;j++){place(0,q[j],false,1);place(1,q[j+4],false,1);}
   bool yes=search((int)L.G.size()-1,(int)R.G.size()-1,reversed(a,s),s,-q[3],0);
   for(int j=0;j<4;j++){place(0,q[j],false,0);place(1,q[j+4],false,0);}
   if(yes)return true;
  }return false;
 }
};
int main(int argc,char**argv){
 assert(argc==2);ifstream f(argv[1]);assert(f);string code;set<string>seen;int total=0;long long vertices=0,edges=0;
 while(f>>code){
  assert(seen.insert(code).second);int tail;assert(bool(f>>tail)&&tail>0);auto L=readword(f),R=readword(f);
  P p=parse(code);checkpal(p);Automaton a(p);auto S=initial_prefix(a);
  long long cells=2*1376-4,e=2*3881-7;
  for(auto w:{L,R})for(int s:w){auto z=a.sy.at(s);cells+=z.n-4;e+=3*(z.n-4)-z.D.size();}
  int at;auto A=S,B=S;int nL=max(0,(int)L.size()-tail),nR=max(0,(int)R.size()-tail);
  A=runword(a,A,vector<int>(L.begin(),L.begin()+nL),at);B=runword(a,B,vector<int>(R.begin(),R.begin()+nR),at);
  L.erase(L.begin(),L.begin()+nL);R.erase(R.begin(),R.begin()+nR);
  Side l(a,A,L),r(a,B,R);int N=4;for(auto&G:l.G)N+=G.h-4;for(auto&G:r.G)N+=G.h-4;
  Solver solver(a,l,r,(2*N+12)*p[4]+1);assert(!solver.test());
  cout<<code<<" UNSAT nodes "<<solver.nodes<<" cells "<<N<<" vertices "<<2*cells<<" edges "<<e<<endl;
  total++;vertices+=2*cells;edges+=e+1;
 }
 assert(total>0);cout<<"PASS "<<total<<" exclusions; add "<<vertices<<" vertices and "<<edges<<" edges (including joins)\n";
}
