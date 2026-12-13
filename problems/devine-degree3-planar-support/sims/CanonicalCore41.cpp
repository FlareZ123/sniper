// Agent 41: exhaustive mixed cores with six terminals and <=4 nonleaf interiors.
// g++ -O3 -std=c++17 CanonicalCore41.cpp -o canonical
// ./canonical 9 11              # complete three-interior relation census
// ./canonical 9 11 count        # orbit-count-only crosscheck
// ./canonical 8 10 count        # reproduces A119's labeled count
#include <boost/graph/adjacency_list.hpp>
#include <boost/graph/boyer_myrvold_planar_test.hpp>
#include <bits/stdc++.h>
using namespace std;
using U=uint64_t;
using G=boost::adjacency_list<boost::vecS,boost::vecS,boost::undirectedS>;
struct K {
 U a=0,b=0,c=0;
 bool operator==(const K&o)const{return a==o.a&&b==o.b&&c==o.c;}
 bool operator<(const K&o)const{return tie(a,b,c)<tie(o.a,o.b,o.c);}
 bool has(int i)const{return i<64?(a>>i)&1:i<128?(b>>(i-64))&1:(c>>(i-128))&1;}
 void add(int i){if(i<64)a|=1ULL<<i;else if(i<128)b|=1ULL<<(i-64);else c|=1ULL<<(i-128);}
 bool any(K o)const{return(a&o.a)||(b&o.b)||(c&o.c);}
 K operator|(K o)const{return{a|o.a,b|o.b,c|o.c};}
};
struct Hash{size_t operator()(K k)const{U z=k.a^(k.b*0x9e3779b97f4a7c15ULL)^(k.c*0xbf58476d1ce4e5b9ULL);z^=z>>30;z*=0xbf58476d1ce4e5b9ULL;z^=z>>27;return z;}};
int N=9;vector<int>objects,edges;int oid[1<<10],eid[1<<10];K opair[200];
vector<array<U,3>> choices;vector<array<int,6>>orders;int orderid[46656];
U allmask,rim[60];vector<array<int,4>>badtests;vector<vector<int>>vertices;
long long calls=0,hits=0,graphcalls=0;unordered_map<K,U,Hash>gc;
int pop(int x){return __builtin_popcount((unsigned)x);}
int ordcode(array<int,6> x){
 int i=find(x.begin(),x.end(),0)-x.begin();array<int,6>y,z;
 for(int j=0;j<6;j++){y[j]=x[(i+j)%6];z[j]=x[(i-j+6)%6];}
 auto a=min(y,z);int c=0;for(int k:a)c=c*6+k;return c;
}
void setup(int n){
 N=n;assert(6<=N&&N<=10);
 memset(oid,-1,sizeof(oid));memset(eid,-1,sizeof(eid));
 vertices.resize(1<<N);for(int m=0;m<(1<<N);m++)for(int i=0;i<N;i++)if(m>>i&1)vertices[m].push_back(i);
 for(int m=0;m<(1<<N);m++)if(pop(m)==2){eid[m]=edges.size();edges.push_back(m);}
 for(int m=0;m<(1<<N);m++)if(pop(m)==2||pop(m)==3){
  int j=objects.size();oid[m]=j;objects.push_back(m);array<U,3>cs{};auto v=vertices[m];
  for(int a:v)for(int b:v)if(a<b)opair[j].add(eid[(1<<a)|(1<<b)]);
  for(int i=0;i<(int)v.size();i++)for(int k:v)if(k!=v[i])cs[i]|=1ULL<<eid[(1<<k)|(1<<v[i])];
  if(v.size()==2)cs[2]=cs[0];choices.push_back(cs);
 }
 memset(orderid,-1,sizeof(orderid));array<int,6>a{0,1,2,3,4,5};
 do{if(a[1]>a[5])continue;int i=orders.size();orders.push_back(a);orderid[ordcode(a)]=i;for(int k=0;k<6;k++)rim[i]|=1ULL<<eid[(1<<a[k])|(1<<a[(k+1)%6])];}while(next_permutation(a.begin()+1,a.end()));
 assert(orders.size()==60);allmask=(1ULL<<60)-1;
 for(int i=0;i<60;i++)for(int q=0;q<2;q++){
  array<int,6> a=orders[i];rotate(a.begin(),a.begin()+q,a.end());array<int,4> z{i};
  for(int k=0;k<3;k++){auto b=a;swap(b[2*k],b[2*k+1]);z[k+1]=orderid[ordcode(b)];}
  badtests.push_back(z);
 }
}
struct Can{K code;array<int,10>perm;uint64_t aut=0;};
// Invariant incidence refinement, then *all* permutations of residual color cells.
// Twins have identical incident-object lists and their permutations are redundant.
Can canonical(const vector<int>&O,bool isgraph=false){
 int color[10],nc[10];for(int i=0;i<N;i++)color[i]=(i>=6);
 vector<int>inc[10];for(int m:O)for(int v:vertices[m])inc[v].push_back(m);
 while(true){
  array<vector<int>,10>sig;
  for(int i=0;i<N;i++){
   sig[i].push_back(color[i]);vector<int>l;
   for(int m:inc[i]){
    int z=pop(m)*100;auto v=vertices[m^(1<<i)];
    if(v.size()==1)z+=color[v[0]];
    else z+=10*min(color[v[0]],color[v[1]])+max(color[v[0]],color[v[1]]);
    l.push_back(z);
   }
   sort(l.begin(),l.end());sig[i].insert(sig[i].end(),l.begin(),l.end());
  }
  array<int,10> idx;iota(idx.begin(),idx.end(),0);
  sort(idx.begin(),idx.begin()+N,[&](int a,int b){return sig[a]<sig[b];});
  int k=0;for(int j=0;j<N;j++){if(j&&sig[idx[j]]!=sig[idx[j-1]])k++;nc[idx[j]]=k;}
  bool same=true;for(int i=0;i<N;i++)if(color[i]!=nc[i])same=false;
  copy(nc,nc+N,color);if(same)break;
 }
 vector<vector<int>>cells;
 for(int i=0;i<N;i++){if((int)cells.size()<=color[i])cells.resize(color[i]+1);cells[color[i]].push_back(i);}
 Can best{{~0ULL,~0ULL,~0ULL},{},0};array<int,10>p{};
 uint64_t tf=1;
 for(auto cell:cells){map<vector<int>,int> t;for(int v:cell)t[inc[v]]++;for(auto [l,n]:t)for(int j=2;j<=n;j++)tf*=j;}
 vector<vector<vector<int>>> perms;
 for(auto cell:cells){
  vector<vector<int>>v;sort(cell.begin(),cell.end());
  do{
   bool ok=true;
   for(int a=0;a<(int)cell.size();a++)for(int b=a+1;b<(int)cell.size();b++)
    if(cell[a]>cell[b]&&inc[cell[a]]==inc[cell[b]])ok=false;
   if(ok)v.push_back(cell);
  }while(next_permutation(cell.begin(),cell.end()));
  perms.push_back(move(v));
 }
 auto dfs=[&](auto&&self,int c,int at)->void{
  if(c==(int)cells.size()){
   K k;for(int m:O){int q=0;for(int v:vertices[m])q|=1<<p[v];k.add(isgraph?eid[q]:oid[q]);}
   if(k<best.code)best={k,p,1};else if(k==best.code)best.aut++;
   return;
  }
  for(auto&v:perms[c]){for(int j=0;j<(int)v.size();j++)p[v[j]]=at+j;self(self,c+1,at+v.size());}
 };
 dfs(dfs,0,0);best.aut*=tf;return best;
}
vector<int>decode(K k,bool isgraph=false){vector<int>r;auto&a=isgraph?edges:objects;for(int i=0;i<(int)a.size();i++)if(k.has(i))r.push_back(a[i]);return r;}
bool planar(U e,bool hub){
 calls++;G g(N+hub);
 while(e){int k=__builtin_ctzll(e);e&=e-1;auto&v=vertices[edges[k]];boost::add_edge(v[0],v[1],g);}
 if(hub)for(int i=0;i<6;i++)boost::add_edge(N,i,g);
 return boost::boyer_myrvold_planarity_test(g);
}
U graphorder(U e){
 graphcalls++;vector<int>E;for(U f=e;f;f&=f-1)E.push_back(edges[__builtin_ctzll(f)]);
 auto can=canonical(E,true);auto it=gc.find(can.code);U m;
 if(it!=gc.end()){hits++;m=it->second;}
 else{
  U z=can.code.a;m=0;
  if(planar(z,true))for(int i=0;i<60;i++)if(planar(z|rim[i],true))m|=1ULL<<i;
  gc.emplace(can.code,m);
 }
 if(m==0||m==allmask)return m;
 U r=0;for(int i=0;i<60;i++){auto a=orders[i];for(int &x:a)x=can.perm[x];if(m>>orderid[ordcode(a)]&1)r|=1ULL<<i;}return r;
}
U relation(vector<int>&O){
 U m=0;vector<int>T;
 for(int x:O){if(pop(x)==2)m|=1ULL<<eid[x];else T.push_back(oid[x]);}
 U got=0;
 auto dfs=[&](auto&&self,int i,U e)->void{
  if(got==allmask)return;
  if(i==(int)T.size()){got|=graphorder(e);return;}
  for(U x:choices[T[i]])self(self,i+1,e|x);
 };
 dfs(dfs,0,m);return got;
}
string show(vector<int>O){string s;for(int m:O){s+=' ';for(int x:vertices[m])s+=char('a'+x);}return s;}
bool testbad(U m,vector<int>&O){
 for(auto t:badtests)if(!(m>>t[0]&1)&&(m>>t[1]&1)&&(m>>t[2]&1)&&(m>>t[3]&1)){
  cout<<"FOUND "<<show(O)<<" mask "<<m<<" base ";for(int v:orders[t[0]])cout<<char('a'+v);
  cout<<" indexes ";for(int i:t)cout<<i<<" ";cout<<endl;return true;
 }
 return false;
}
int main(int argc,char**argv){
 setup(argc>1?atoi(argv[1]):9);int maxlayer=argc>2?atoi(argv[2]):20;
 bool countonly=argc>3&&string(argv[3])=="count";gc.reserve(1000000);
 unordered_set<K,Hash>cur,nxt;cur.insert(K{});long long tested=0,orbit=0;
 uint64_t permcount=720;for(int j=2;j<=N-6;j++)permcount*=j;
 for(int layer=0;layer<=maxlayer;layer++){
  cerr<<"layer "<<layer<<" unique "<<cur.size()<<" tested "<<tested<<" graphcache "<<gc.size()<<" calls "<<calls<<endl;
  if(cur.empty())break;long long layerct=0;
  for(K k:cur){
   auto O=decode(k);int deg[10]{},vm=0;K used;
   for(int m:O){vm|=m;used=used|opair[oid[m]];for(int v:vertices[m])deg[v]++;}
   bool eligible=vm==(1<<N)-1;for(int v=6;v<N;v++)eligible&=deg[v]>=2;
   if(eligible){
    tested++;auto c=canonical(O);assert(c.code==k&&permcount%c.aut==0);orbit+=permcount/c.aut;
    if(!countonly){U m=relation(O);if(testbad(m,O))return 1;}
   }
   if(layer<maxlayer)for(int j=0;j<(int)objects.size();j++){
    int m=objects[j];if((vm&&!(m&vm))||used.any(opair[j]))continue;
    bool ok=true;for(int v:vertices[m])if(deg[v]>=(v<6?2:3))ok=false;if(!ok)continue;
    // Unused same-color vertices are freely interchangeable.
    for(int v:vertices[m])if(!deg[v])for(int w=(v<6?0:6);w<v;w++)if(!deg[w]&&!(m>>w&1))ok=false;
    if(!ok)continue;auto P=O;P.push_back(m);nxt.insert(canonical(P).code);
   }
   if(++layerct%10000==0)cerr<<"  processed "<<layerct<<"/"<<cur.size()<<" next "<<nxt.size()<<" tested "<<tested<<" gc "<<gc.size()<<" calls "<<calls<<endl;
  }
  cur.swap(nxt);nxt.clear();
 }
 if(!cur.empty()){cerr<<"TRUNCATED before empty layer\n";return 2;}
 cout<<"COMPLETE orbit "<<orbit<<" tested "<<tested<<" graphcache "<<gc.size()<<" calls "<<calls<<" hits "<<hits<<" graphcalls "<<graphcalls<<endl;
}
