// Agent145: independent exact checker for the original and new greedy DAGs.
#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <set>
#include <sstream>
#include <stdexcept>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint32_t;using Q=uint64_t;
U bit(int x){return U(1)<<x;}
int pc(U x){return __builtin_popcount(x);}
int lo(U x){return __builtin_ctz(x);}
void req(bool ok,const char* s){if(!ok)throw runtime_error(s);}
vector<U> flats;
void init(){
 // Independent dual rank-two equations, unlike the RM generator.
 set<U> ss;
 for(int u=1;u<32;u++)for(int v=u+1;v<32;v++){
  array<U,4> masks{};
  for(int x=0;x<32;x++)masks[(pc(u&x)%2)+2*(pc(v&x)%2)]|=bit(x);
  for(U f:masks){req(pc(f)==8,"wrong flat size");ss.insert(f);}
 }
 flats.assign(ss.begin(),ss.end());
 req(flats.size()==620,"flat count");
 for(int p=0;p<32;p++){int n=0;for(U f:flats)n+=bool(f&bit(p));req(n==155,"point degree");}
}
struct Edge{int p;U map;};
struct Node{char type;vector<Edge> edges;};
Q hexnum(const string&s){size_t z=0;req(!s.empty()&&s.find_first_not_of("0123456789abcdefABCDEF")==string::npos,"bad hex");Q k=stoull(s,&z,16);req(z==s.size(),"bad hex tail");return k;}
array<int,32> image(U m){
 req(m<(U(1)<<30),"map overflow");
 array<int,32> f{};f[0]=m&31;
 U seen=0;
 for(int i=1;i<32;i++){int j=lo(U(i));f[i]=f[i^(1<<j)]^((m>>(5*(j+1)))&31);}
 for(int x:f){req(!(seen&bit(x)),"singular map");seen|=bit(x);}
 req(seen==~U(0),"nonpermutation");
 return f;
}
U pull(U raw,const array<int,32>&f){U out=0;for(int i=0;i<32;i++)if(raw&bit(f[i]))out|=bit(i);return out;}
using Sig=array<unsigned,9>;
struct Info{array<Sig,32> score{};unsigned phi=0;bool viable=false;bool win=false;};
Info info(U a,U b,int depth,bool viable_filter,bool skip1=false){
 Info g; U free=~(a|b);
 for(U f:flats)if(!(f&b)){
  int rem=pc(f&free);
  if(!rem){g.win=true;continue;}
  bool possible=rem<=16-pc(a);g.viable|=possible;
  if(viable_filter&&!possible)continue;
  unsigned w=1u<<(8-rem);g.phi+=w;
  for(U t=f&free;t;t&=t-1){int p=lo(t);g.score[p][0]+=w;if(rem<=depth&&!(skip1&&rem==1))g.score[p][rem]++;}
 }
 return g;
}
Sig maxscore(const Info&g,U free){Sig m{};for(U t=free;t;t&=t-1)m=max(m,g.score[lo(t)]);return m;}
void negative(const vector<int>&moves,int depth,bool viable,bool skip1){
 U a=0,b=0;
 for(size_t i=0;i<moves.size();i++){
  int p=moves[i];req(p>=0&&p<32&&!((a|b)&bit(p)),"illegal counterexample move");
  Info g=info(a,b,depth,viable,skip1);req(!g.win,"premature counterexample end");
  if(i%2==0)a|=bit(p);
  else{req(g.score[p]==maxscore(g,~(a|b)),"counterexample nonmaximal reply");b|=bit(p);}
 }
 req(info(a,b,depth,viable,skip1).win,"counterexample has no Maker flat");
}
int main(int argc,char**argv){
 try{
  req(argc==3,"usage verifier MODE FILE; MODE original, viable2, raw4");
  string mode=argv[1];bool original=mode=="original",viable=mode=="viable2";
  req(original||viable||mode=="raw4","bad mode");
  int depth=viable?2:4;init();
  ifstream f(argv[2]);req(bool(f),"open failed");string row;req(bool(getline(f,row)),"no header");
  req(row==(original?"affine-mb-dag-v1":"affine-weight-dag-v1"),"bad header");
  unordered_map<Q,Node> dag;
  while(getline(f,row)){
   istringstream in(row);string ks,ts,ps,ms;req(bool(in>>ks>>ts)&&ts.size()==1,"bad row");
   Q k=hexnum(ks);Node n{ts[0],{}};
   while(in>>ps){req(bool(in>>ms),"unpaired move");Q p=hexnum(ps),m=hexnum(ms);req(p<32&&m<(Q(1)<<30),"edge out of range");n.edges.push_back({int(p),U(m)});}
   req(dag.emplace(k,move(n)).second,"duplicate key");
  }
  req(dag.count(0),"missing root");
  unordered_set<Q> seen{0};vector<Q> pending{0};
  uint64_t edges=0,t=0,pot=0,m=0,g=0,ties=0;
  for(size_t i=0;i<pending.size();i++){
   Q k=pending[i];U a=U(k),b=U(k>>32),free=~(a|b);
   bool maker=pc(a)==pc(b);
   req(!(a&b)&&(maker||pc(a)==pc(b)+1)&&pc(a)<=16,"illegal state");
   auto &n=dag.at(k);auto h=info(a,b,depth,viable);req(!h.win,"Maker already wins");
   U expected=0;
   if(n.type=='T'){req(!h.viable&&n.edges.empty(),"bad terminal");++t;}
   else if(n.type=='P'){req(!original&&n.edges.empty(),"bad potential node");auto mx=maxscore(h,free);req(h.phi+(maker?mx[0]:0)<256,"unsafe potential terminal");++pot;}
   else if(n.type=='M'){req(maker&&free,"wrong Maker turn");expected=free;++m;}
   else if(n.type=='G'){req(!original&&!maker&&free,"wrong greedy turn");Sig mx=maxscore(h,free);for(U q=free;q;q&=q-1)if(h.score[lo(q)]==mx)expected|=bit(lo(q));++g;ties+=pc(expected)>1;}
   else if(n.type=='B'){req(original&&!maker&&n.edges.size()==1,"wrong original Breaker node");expected=bit(n.edges[0].p);++g;}
   else req(false,"unknown node type");
   U checked=0;
   for(auto e:n.edges){
    U u=bit(e.p);req((expected&u)&&(free&u)&&!(checked&u),"uncovered/duplicate/illegal edge");checked|=u;
    auto perm=image(e.map);U ca=pull(a|(maker?u:0),perm),cb=pull(b|(maker?0:u),perm);
    req(pc(ca|cb)==pc(a|b)+1,"bad depth");
    Q child=Q(ca)|(Q(cb)<<32);req(dag.count(child),"missing child");++edges;
    if(seen.insert(child).second)pending.push_back(child);
   }
   req(checked==expected,"missing universal edge");
  }
  req(seen.size()==dag.size(),"unreachable entries");
  negative({0,1,2,4,6,7,5,3,8,16,9,17,20,22,23,24,21,25,29,18,28,30,14,19,31,13,10},1,true,false);
  negative({0,1,2,4,6,7,5,3,8,16,17,31,26,13,20,15,29,14,25,23,10,19,9,24,22,21,30,28,18},3,false,false);
  negative({0,1,2,4,6,7,5,3,8,16,17,31,26,13,20,15,14,22,27,25,29,18,19,12,21},2,true,true);
  cout<<"PASS "<<mode<<" nodes="<<seen.size()<<" edges="<<edges<<" T="<<t<<" P="<<pot<<" M="<<m<<" B/G="<<g<<" ties="<<ties<<"; 3 explicit greedy counterplays validated\n";
 }catch(const exception&e){cerr<<e.what()<<endl;return 1;}
}
