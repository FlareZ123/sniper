#include "m4_agent9_common.hpp"
constexpr int RAD=160, NB=2*RAD+1;
using Bits=bitset<NB>;
struct Mask{
 array<Bits,2>b;
 void set(int side,int x){if(abs(x)<=RAD)b[side].set(x+RAD);}
 bool hits(Mask const&o)const{return (b[0]&o.b[0]).any()||(b[1]&o.b[1]).any();}
 bool subset(Mask const&o)const{return (b[0]&~o.b[0]).none()&&(b[1]&~o.b[1]).none();}
 void join(Mask const&o){for(int i=0;i<2;i++)b[i]|=o.b[i];}
 void meet(Mask const&o){for(int i=0;i<2;i++)b[i]&=o.b[i];}
 int count()const{return b[0].count()+b[1].count();}
 int distance(Mask const&o)const{return (b[0]^o.b[0]).count()+(b[1]^o.b[1]).count();}
 Mask shift(int d)const{Mask z;for(int i=0;i<2;i++)z.b[i]=d>=0?b[i]>>d:b[i]<<(-d);return z;}
 Mask reflect(int d)const{Mask z;for(int i=0;i<2;i++)for(size_t j=b[i]._Find_first();j<NB;j=b[i]._Find_next(j))z.set(1-i,d-(int(j)-RAD));return z;}
};
struct State{int id;Mask F,O;};
struct Place{int dst,delta;Mask added,F,O;};
struct Engine{
 Automaton&a;int cap;bool close;map<pair<int,int>,vector<Place>>cache;size_t entries=0;long long dfsnodes=0,transfers=0,closures=0,cut=0,merges=0;Bits left,right;vector<Mask> anchors,seeds;vector<int> seedTail;
 Engine(Automaton&a,int cap=4,bool close=true):a(a),cap(cap),close(close),anchors(a.states.size()),seeds(a.states.size()),seedTail(a.states.size()){
  assert(cap>=1);int m=a.p[4];for(int i=0;i<m;i++)left.set(i),right.set(NB-1-i);
  for(int s=0;s<(int)a.states.size();s++){auto&q=a.pos[s];for(int j=0;j<4;j++){anchors[s].set(0,q[j]);anchors[s].set(1,q[j+4]);for(int p:a.p){anchors[s].set(0,q[j+4]-p);int z=q[j]+p;if(z<-RAD)seedTail[s]|=1;else if(z>RAD)seedTail[s]|=2;else seeds[s].set(1,z);}}}
 }
 // Future vertices attach to the prefix only through the four V anchor vertices.
 // Block anchors and all V-neighbours of anchor U's. Two saturated tail nodes
 // overapproximate arbitrary paths outside the tracked interval.
 bool closure(State &s){if(!close)return true;closures++;s.F.join(anchors[s.id]);Bits A=~s.F.b[0],B=~s.F.b[1],v,u=seeds[s.id].b[1]&B;int tails=seedTail[s.id];
  for(;;){Bits vv=v,uu=u;int t=tails;
   if((v&right).any())tails|=2;if((u&left).any())tails|=1;
   for(int p:a.p){vv|=u>>p;uu|=v<<p;}
   if(tails&1)uu|=left;if(tails&2)vv|=right;
   vv&=A;uu&=B;if(vv==v&&uu==u&&t==tails)break;v=vv;u=uu;
  }
  // The opposite fixed prefix alone has > NB sites on each side.
  if(!tails){cut++;return false;}
  s.F.b[0]|=~v;s.F.b[1]|=~u;return true;
 }
 struct Enum{Engine&e;Automaton&a;Graph const&g;vector<ll>x;ull assigned=0;int count=0;vector<Place>out;Enum(Engine&e,int s,int sym):e(e),a(e.a),g(a.G[sym]),x(g.n){auto&q=a.pos[s];for(int j=0;j<4;j++){x[j]=q[j];x[g.h+j]=q[4+j];assigned|=(1ULL<<j)|(1ULL<<(g.h+j));}count=8;}
 bool ok(int i,ll z){bool s=g.side(i);ull rem=assigned;while(rem){int j=__builtin_ctzll(rem);rem&=rem-1;if(s==g.side(j)){if(x[j]==z)return false;}else if(a.has(s?z-x[j]:x[j]-z)!=bool(g.mask[i]>>j&1))return false;}return true;}
 void dfs(){e.dfsnodes++;if(count==g.n){ull w=0;int t=g.h-4;for(int i=t;i<g.h;i++){if(i>t)w=w*5+a.color(x[g.h+i]-x[i-1]);w=w*5+a.color(x[g.h+i]-x[i]);}Place p{};p.dst=a.lookup(w);p.delta=x[g.h+t];for(int i=0;i<g.n;i++){int side=g.side(i),cell=i%g.h;if(cell>=4)p.added.set(side,x[i]);if(cell<t){int z=x[i]-p.delta;p.O.set(side,z);p.F.set(side,z);for(int c:a.p)p.F.set(1-side,z+(side?-c:c));}}out.push_back(move(p));return;}int best=-1,nb=6,degree=-1;P poss{};ull rem=((1ULL<<g.n)-1)&~assigned;while(rem){int i=__builtin_ctzll(rem);rem&=rem-1;ull ad=g.mask[i]&assigned;if(!ad)continue;int j=__builtin_ctzll(ad),na=0;P q{};bool s=g.side(i);for(ll c:a.p){ll z=x[j]+(s?c:-c);if(ok(i,z))q[na++]=z;}if(!na)return;if(na<nb||(na==nb&&(int)g.adj[i].size()>degree)){best=i;nb=na;poss=q;degree=g.adj[i].size();if(nb==1)break;}}assert(best>=0);assigned|=1ULL<<best;count++;for(int j=0;j<nb;j++){x[best]=poss[j];dfs();}count--;assigned^=1ULL<<best;}
 };
 vector<Place>const&get(int s,int sym){auto key=make_pair(s,sym);auto it=cache.find(key);if(it!=cache.end())return it->second;Enum x(*this,s,sym);x.dfs();entries+=x.out.size();return cache.emplace(key,move(x.out)).first->second;}
 bool covers(State const&a,State const&b){return a.F.subset(b.F)&&a.O.subset(b.O);}
 void insert(vector<State>&v,State s){for(auto const&t:v)if(covers(t,s))return;v.erase(remove_if(v.begin(),v.end(),[&](State const&t){return covers(s,t);}),v.end());v.push_back(move(s));if((int)v.size()<=cap)return;
  int x=0,y=1,best=INT_MAX;for(int i=0;i<(int)v.size();i++)for(int j=i+1;j<(int)v.size();j++){int d=v[i].F.distance(v[j].F)+v[i].O.distance(v[j].O);if(d<best)best=d,x=i,y=j;}
  State t=v[x];t.F.meet(v[y].F);t.O.meet(v[y].O);v.erase(v.begin()+y);v.erase(v.begin()+x);merges++;insert(v,move(t));
 }
 vector<State>step(vector<State>const&S,int sym){assert(sym>=0&&sym<(int)a.sy.size());if(entries>250000){cache.clear();entries=0;}vector<vector<State>> buckets(a.states.size());vector<int> used;for(auto const&s:S)for(auto const&p:get(s.id,sym)){transfers++;if(s.F.hits(p.added))continue;State t{p.dst,s.F.shift(p.delta),s.O.shift(p.delta)};t.F.join(p.F);t.O.join(p.O);auto&v=buckets[t.id];if(v.empty())used.push_back(t.id);insert(v,move(t));}sort(used.begin(),used.end());vector<State>T;for(int id:used){vector<State>v;for(auto&s:buckets[id])if(closure(s))insert(v,move(s));for(auto&s:v)T.push_back(move(s));}return T;}
 vector<State>reflect(vector<State>const&S){vector<State>T;T.reserve(S.size());for(auto const&s:S){auto&q=a.pos[s.id];T.push_back({reversed(a,s.id),s.F.reflect(q[3]),s.O.reflect(q[3])});}sort(T.begin(),T.end(),[](auto const&a,auto const&b){return a.id<b.id;});return T;}
 long long compat(vector<State>const&L,vector<State>const&R){size_t i=0,j=0;long long n=0;while(i<L.size()&&j<R.size()){if(L[i].id<R[j].id)i++;else if(R[j].id<L[i].id)j++;else{int id=L[i].id;size_t ii=i,jj=j;while(ii<L.size()&&L[ii].id==id)ii++;while(jj<R.size()&&R[jj].id==id)jj++;bool ok=false;for(size_t a=i;a<ii&&!ok;a++)for(size_t b=j;b<jj&&!ok;b++)if(!L[a].F.hits(R[b].O)&&!R[b].F.hits(L[a].O))ok=true;n+=ok;i=ii;j=jj;}}return n;}
 vector<State>init(vector<int>const&S){vector<State>Q;for(int s:S){State v{s,{},{}};if(closure(v))Q.push_back(move(v));}return Q;}

 vector<State>history(int mode){int at;auto seq=word4;auto start=runword(a,a.initial(),longword(),at);assert(!start.empty());int n=seq.size();if(mode>=0){int k=min(mode,n);if(k<n){vector<int> pre(seq.begin(),seq.end()-k);start=runword(a,move(start),pre,at);seq.erase(seq.begin(),seq.end()-k);}}else{start=a.initial();auto w=longword();w.insert(w.end(),seq.begin(),seq.end());seq=move(w);}auto t=init(start);for(int sym:seq){t=step(t,sym);if(t.empty())break;}return t;}
};
struct WordState{vector<int>w;vector<State>s;};
string ws(vector<int>const&w){string o=to_string(w.size());for(int x:w)o+=' '+to_string(x);return o;}
long long rngseed=231953;
int main(int argc,char**argv){assert(argc>=3);string cmd=argv[1];if(cmd=="replay"){assert(argc==4);auto seen=readexcluded(argv[2]);ifstream f(argv[3]);assert(f);string s;int count=0;long long total=0,N=0,E=0;while(f>>s){assert(seen.insert(s).second);int cap,mode;assert(bool(f>>cap>>mode));P p=parse(s);checkpal(p);Automaton a(p);auto S=initial_prefix(a);Engine e(a,cap);auto L=readword(f),R=readword(f);auto A=e.history(mode),B=A;for(int x:L)A=e.step(A,x);for(int x:R)B=e.step(B,x);assert(e.compat(A,e.reflect(B))==0);total+=e.dfsnodes;long long cells=2*1376-4,edges=2*3881-7;for(auto const&w:{L,R})for(int x:w){auto z=a.sy.at(x);cells+=z.n-4;edges+=3*(z.n-4)-z.D.size();}N+=2*cells;E+=edges+1;count++;cout<<s<<" "<<A.size()<<" "<<B.size()<<" "<<e.dfsnodes<<" "<<e.cut<<" "<<e.merges<<endl;}cout<<"PASS "<<count<<" history targets, "<<total<<" nodes; add "<<N<<" vertices "<<E<<" edges"<<endl;return 0;}
 assert(cmd=="search");P p=parse(argv[2]);int cap=argc>3?atoi(argv[3]):4,trials=argc>4?atoi(argv[4]):10,mode=argc>5?atoi(argv[5]):236;W=4;Automaton a(p);auto S=initial_prefix(a);Engine e(a,cap);mt19937 gen(rngseed+123456*p[1]+p[2]*78+p[3]*1254+p[4]);auto base=e.history(mode);auto reflex=e.reflect(base);long long best=e.compat(base,reflex);cerr<<argv[2]<<" initial "<<base.size()<<" compat "<<best<<endl;
 auto report=[&](WordState const&L,WordState const&R){cout<<argv[2]<<" "<<cap<<" "<<mode<<" "<<ws(L.w)<<" "<<ws(R.w)<<endl;cerr<<"FOUND nodes="<<e.dfsnodes<<" merges="<<e.merges<<" closures="<<e.closures<<" cut="<<e.cut<<endl;};
 WordState init{{},base};if(!best){report(init,init);return 0;}
 // First try long full runs: closures can make these strictly stronger than local words.
 vector<WordState>pool{init};WordState t=init;for(int i=1;i<=36;i++){t.s=e.step(t.s,0);t.w.push_back(0);if(i==1||i%4==0){for(auto const&v:pool){auto k=e.compat(t.s,e.reflect(v.s));if(k<best)best=k;if(!k){report(t,v);return 0;}}pool.push_back(t);}}cerr<<"full-run best "<<best<<endl;
 // Alternating coordinate descent over independently generated words; each test is a valid necessary relaxation.
 for(int it=0;it<trials;it++){
  WordState L=pool[gen()%pool.size()],R=pool[gen()%pool.size()];auto rv=e.reflect(R.s);long long score=e.compat(L.s,rv);if(!score){report(L,R);return 0;}
  for(int round=0;round<12;round++){
   bool side=round%2;WordState &cur=side?R:L;const WordState &opp=side?L:R;auto oppref=e.reflect(opp.s);long long local=LLONG_MAX;WordState winner;
   for(int j=0;j<12;j++){int sym=j==0?0:gen()%a.sy.size();WordState z=cur;z.w.push_back(sym);z.s=e.step(z.s,sym);int guard=(j%3==0)?0:(j%3==1?3:6);for(int g=0;g<guard;g++){z.w.push_back(0);z.s=e.step(z.s,0);}auto v=e.compat(z.s,oppref);if(!v){if(side)report(opp,z);else report(z,opp);return 0;}if(v<local||(v==local&&z.s.size()<winner.s.size())){local=v;winner=move(z);}}
   cur=move(winner);if(local<best){best=local;cerr<<"best "<<best<<" trial "<<it<<" round "<<round<<" sizes "<<L.s.size()<<" "<<R.s.size()<<" words "<<L.w.size()<<" "<<R.w.size()<<endl;}
  }
 }
 cerr<<"NONE best="<<best<<" nodes="<<e.dfsnodes<<" closures="<<e.closures<<" cut="<<e.cut<<" merges="<<e.merges<<endl;
}
