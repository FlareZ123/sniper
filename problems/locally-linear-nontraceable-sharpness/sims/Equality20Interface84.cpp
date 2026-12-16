// Independent exact two-terminal forest-interface census of order <=20
// locally linear equality graphs with dumbbell dual core; analytic theta
// types are checked separately. No favorable-edge pruning or global DFS.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <tuple>
#include <utility>
#include <vector>
using namespace std;
using U=uint32_t;
using W=uint16_t;
using E=pair<int,int>;
int pop(U x){return __builtin_popcount(x);} int low(U x){return __builtin_ctz(x);} U bit(int i){return U(1)<<i;}
struct Graph{
 int n; array<U,20> a{};
 explicit Graph(int n=0):n(n){}
 void add(int u,int v){assert(u!=v);a[u]|=bit(v);a[v]|=bit(u);}
 void del(int u,int v){a[u]&=~bit(v);a[v]&=~bit(u);}
 void triangle(int u,int v,int w){add(u,v);add(v,w);add(w,u);}
 int ear(E e){int w=n++; assert(n<=20);add(e.first,w);add(e.second,w);return w;}
 bool has(int u,int v)const{return (a[u]&bit(v))!=0;}
 int m()const{int s=0;for(int u=0;u<n;u++)s+=pop(a[u]);return s/2;}
 U component(U s)const{assert(s);U todo=s&-s,seen=0;while(todo){int u=low(todo);todo&=todo-1;if(seen&bit(u))continue;seen|=bit(u);todo|=a[u]&s&~seen;}return seen;}
 bool local(int d)const{
  if(component(bit(n)-1)!=bit(n)-1)return false;
  for(int u=0;u<n;u++){U s=a[u];if(pop(s)<d||component(s)!=s)return false;int one=0;for(U t=s;t;t&=t-1){int k=pop(a[low(t)]&s);if(k==1)one++;else if(k!=2)return false;}if(one!=2)return false;}
  return true;
 }
 vector<E> boundary()const{vector<E>v;for(int j=1;j<n;j++)for(int i=0;i<j;i++)if(has(i,j)&&pop(a[i]&a[j])==1)v.emplace_back(i,j);return v;}
 vector<int> lengths()const{Graph b(n);for(auto[u,v]:boundary())b.add(u,v);for(int i=0;i<n;i++)assert(pop(b.a[i])==2);vector<int>ls;U rem=bit(n)-1;while(rem){U c=b.component(rem);ls.push_back(pop(c));rem^=c;}sort(ls.begin(),ls.end());return ls;}
};
// State (degrees at ordered terminals, connected flag). Every component
// of a spanning linear forest meets one of the terminals; all vertices,
// including isolated terminals, are present. Edge sets of pieces disjoint.
int state(int x,int y,int c){return 2*(3*x+y)+c;}
int deg0(int s){return s/6;} int deg1(int s){return (s/2)%3;} int con(int s){return s%2;}
U mark[18],trans[2][2][18],compat[18];
U mapset(U s,const U* map){U r=0;for(;s;s&=s-1)r|=map[low(s)];return r;}
void prepare(){
 for(int s=0;s<18;s++){
  int x=deg0(s),y=deg1(s),c=con(s);if(c&&(!x||!y))continue;
  mark[s]=bit(s);if(!c&&x<2&&y<2)mark[s]|=bit(state(x+1,y+1,1));
  for(int t=0;t<18;t++)if((!con(t)||(deg0(t)&&deg1(t)))&&x+deg0(t)<=2&&y+deg1(t)<=2&&(c+con(t)==1))compat[s]|=bit(t);
  for(int side=0;side<2;side++)for(int ear=0;ear<2;ear++){
   int N=3+ear;vector<E>edges={{0,2},{1,2}};if(ear){edges.emplace_back(side,3);edges.emplace_back(2,3);}
   for(U sel=0;sel<bit(edges.size());sel++){
    array<int,4> d={x,y,0,0},p={0,1,2,3};if(c)p[1]=0;
    auto root=[&](int i){while(i!=p[i])i=p[i];return i;};
    bool ok=true;for(int j=0;j<(int)edges.size();j++)if(sel&bit(j)){auto[u,v]=edges[j];if(++d[u]>2||++d[v]>2||root(u)==root(v)){ok=false;break;}p[root(v)]=root(u);}
    if(!ok)continue;int u=side==0?2:0,v=side==1?2:1,ru=root(u),rv=root(v);
    for(int z=0;z<N;z++)if(root(z)!=ru&&root(z)!=rv)ok=false;
    if(ok)trans[side][ear][s]|=bit(state(d[u],d[v],ru==rv));
   }
  }
 }
}
// Three exact Held-Karp tables, with initial vertex category 0,1,other.
// A partition of vertices into two terminal-containing parts yields all
// two-component path signatures without assuming any geometric property.
U signatures(const Graph&g){
 int n=g.n;assert(n<=14);U all=bit(n)-1;
 vector<array<W,3>> D(all+1);D[1][0]=1;D[2][1]=2;
 for(int v=2;v<n;v++)D[bit(v)][2]=W(bit(v));
 for(U S=1;S<=all;S++){
  auto d=D[S];for(int c=0;c<3;c++)for(U ends=d[c];ends;ends&=ends-1){int v=low(ends);for(U q=g.a[v]&~S;q;q&=q-1){U w=q&-q;D[S|w][c]|=W(w);}}
 }
 U result=0;
 if(D[all][0]&2)result|=bit(state(1,1,1));
 if(D[all][0]&~U(3))result|=bit(state(1,2,1));
 if(D[all][1]&~U(3))result|=bit(state(2,1,1));
 if(D[all][2]&~U(3))result|=bit(state(2,2,1));
 for(U S=1;S<=all;S+=4){ // S contains terminal 0, not terminal 1
  U T=all^S,ds=0,dt=0;
  if(S==1)ds=1;else{if(D[S][0])ds|=2;if(D[S][2]&~U(1))ds|=4;}
  if(T==2)dt=1;else{if(D[T][1])dt|=2;if(D[T][2]&~U(2))dt|=4;}
  for(U i=ds;i;i&=i-1)for(U j=dt;j;j&=j-1)result|=bit(state(low(i),low(j),0));
 }
 return result;
}
struct Annulus{Graph g;vector<E>edges;string word;vector<U>sig;};
vector<Annulus> makeAnnuli(int n){
 vector<Annulus>ans;
 for(U w=1;w<bit(n);w+=2){int p=pop(w),q=n-p;if(p<4||q<4)continue;Graph g(n);int i=0,j=0;string word;
  for(int t=0;t<n;t++)if(w&bit(t)){int ni=(i+1)%p;g.triangle(i,ni,p+j);i=ni;word+='O';}else{int nj=(j+1)%q;g.triangle(i,p+j,p+nj);j=nj;word+='I';}
  assert(i==0&&j==0);
  if(g.m()!=2*n||!g.local(3)||pop(g.a[0]&g.a[1])!=1)continue;
  assert((g.lengths()==vector<int>{min(p,q),max(p,q)}));auto e=g.boundary();e.erase(find(e.begin(),e.end(),E{0,1}));assert(e.size()==size_t(n-1));
  ans.push_back({g,e,word,vector<U>(bit(n-1))});
 }
 return ans;
}
vector<U> masks[15][7]; vector<Annulus> ann[15];
void precompute(int n){
 ann[n]=makeAnnuli(n);
 for(U m=0;m<bit(n-1);m++)if(pop(m)<=14-n)masks[n][pop(m)].push_back(m);
 #pragma omp parallel for schedule(dynamic,4)
 for(int i=0;i<(int)ann[n].size();i++){
  auto& A=ann[n][i];Graph base=A.g;base.del(0,1);
  for(int k=0;k<=14-n;k++)for(U m:masks[n][k]){Graph g=base;for(U q=m;q;q&=q-1)g.ear(A.edges[low(q)]);A.sig[m]=signatures(g);}
 }
 uint64_t nm=0;for(int k=0;k<=14-n;k++)nm+=masks[n][k].size();cerr<<"ANN "<<n<<" "<<ann[n].size()<<" profiles="<<nm*ann[n].size()<<"\n";
}
// Produce the actual graph only for a negative interface result.
Graph glued(const Annulus&A,const Annulus&B,int c,U turn,U ma,U mb,U mc){
 Graph g=A.g;int u=0,v=1;vector<E>ear;
 for(U q=ma;q;q&=q-1)ear.push_back(A.edges[low(q)]);
 for(int t=0;t<c-1;t++){int w=g.n++;g.triangle(u,v,w);int side=(turn>>t)&1;if(mc&bit(t))ear.emplace_back(side?v:u,w);if(side)v=w;else u=w;}
 array<int,20> f{};f[0]=u;f[1]=v;for(int i=2;i<B.g.n;i++)f[i]=g.n++;
 for(int j=1;j<B.g.n;j++)for(int i=0;i<j;i++)if(B.g.has(i,j))g.add(f[i],f[j]);
 for(U q=mb;q;q&=q-1){auto[x,y]=B.edges[low(q)];ear.emplace_back(f[x],f[y]);}
 for(E e:ear)g.ear(e);return g;
}
// Canonical exact 190-bit code. Root every ordered triangle, propagate
// across triangle edges, always scan known ordered vertex pairs in
// lexicographic (larger label, smaller label) order.
string canon(const Graph&g){
 string best;
 for(int u=0;u<g.n;u++)for(U js=g.a[u];js;js&=js-1){int v=low(js);for(U ks=g.a[u]&g.a[v];ks;ks&=ks-1){int w=low(ks);vector<int> order={u,v,w};U known=bit(u)|bit(v)|bit(w);
  while(order.size()<size_t(g.n)){size_t old=order.size();for(size_t j=1;j<order.size();j++)for(size_t i=0;i<j;i++)if(g.has(order[i],order[j])){U common=g.a[order[i]]&g.a[order[j]],unknown=common&~known;if((common&known)&&pop(unknown)==1){order.push_back(low(unknown));known|=unknown;}}assert(order.size()>old);}
  string code;for(int j=1;j<g.n;j++)for(int i=0;i<j;i++)code+=g.has(order[i],order[j])?'1':'0';if(best.empty()||code<best)best=code;
 }}return best;
}
bool hamilton(const Graph&g){U all=bit(g.n)-1;vector<U>D(all+1);for(int v=0;v<g.n;v++)D[bit(v)]=bit(v);for(U s=1;s<=all;s++)for(U t=D[s];t;t&=t-1)for(U q=g.a[low(t)]&~s;q;q&=q-1){U w=q&-q;D[s|w]|=w;}return D[all]!=0;}
int cutmax(const Graph&g){U all=bit(g.n)-1;vector<uint8_t>D(all+1);int best=0;for(U s=1;s<=all;s++){D[s]=1+D[s^g.component(s)];best=max(best,int(D[s])+pop(s)-g.n);}return best;}
struct Negative{Graph g;char kind;int a,b,c;};
map<string,Negative> neg;
void insertNegative(const Graph&g,char kind,int a,int b,int c){
 if(g.n!=20){cerr<<"SMALL_NEG "<<g.n<<"\n";abort();}
 assert(g.local(2)&&g.m()==43&&g.lengths().size()==3&&g.lengths()[0]>=4);
 string key=canon(g);if(!neg.count(key)){assert(!hamilton(g));neg.emplace(key,Negative{g,kind,a,b,c});}
}
uint64_t corecount=0,profilecount=0,negativecount=0;map<tuple<int,int,int>,array<uint64_t,3>>counts;
void scanDumbbells(){
 for(int a=8;a<=14;a++)for(int b=a;b<=14;b++)for(int c=1;a+b+c<=23;c++){
  int r=a+b+c-3,k=20-r,l=c-1;auto& C=counts[{a,b,c}];
  // Every global profile with at most k ears, including all smaller orders.
  for(U turn=0;turn<bit(l);turn++)for(auto&A:ann[a]){
   // Precompute compatible B state masks for each (A mask, connector mask).
   for(int i=0;i<=k;i++)for(U ma:masks[a][i])for(U mc=0;mc<bit(l);mc++){
    int h=pop(mc);if(i+h>k)continue;U s=mapset(A.sig[ma],mark);for(int t=0;t<l;t++)s=mapset(s,trans[(turn>>t)&1][(mc>>t)&1]);U accept=mapset(s,compat);
    for(auto&B:ann[b])for(int j=0;i+h+j<=k;j++)for(U mb:masks[b][j]){
     C[1]++;if(accept&B.sig[mb])continue;C[2]++;auto g=glued(A,B,c,turn,ma,mb,mc);insertNegative(g,'D',a,b,c);
    }
   }
  }
  C[0]=uint64_t(ann[a].size())*ann[b].size()*bit(l);corecount+=C[0];profilecount+=C[1];negativecount+=C[2];
  cout<<"D "<<a<<" "<<b<<" "<<c<<" "<<C[0]<<" "<<C[1]<<" "<<C[2]<<"\n";cout.flush();
 }
}
// The only analytic theta case: X,Y,Z all C4; branch triangles share
// fixed cross edge xy, Z corners opposite, each strip wraps C4 and
// advances two Z edges. Use each of the four possible run triples.
void scanTheta(){
 array<array<int,3>,4> types={{{2,0,2},{1,2,1},{1,1,2},{2,1,1}}};
 for(auto X:types)for(auto Y:types){Graph g(12);g.triangle(0,4,8);g.triangle(0,4,10);
  auto strip=[&](int off,array<int,3>t,array<int,3>z){int i=0;for(int j=0;j<3;j++){for(int k=0;k<t[j];k++){int ni=(i+1)%4;g.triangle(off+i,off+ni,z[j]);i=ni;}if(j<2)g.triangle(off+i,z[j],z[j+1]);}assert(i==0);};
  strip(0,X,{8,9,10});strip(4,Y,{8,11,10});assert(g.local(3)&&g.m()==27&&g.lengths()==vector<int>({4,4,4}));
  // Eight forced edges; the analytic favorable-edge lemma excludes smaller masks.
  vector<E> e={{0,1},{0,3},{4,5},{4,7},{8,9},{9,10},{10,11},{8,11}};
  for(auto[u,v]:e)assert(g.has(u,v)&&pop(g.a[u]&g.a[v])==1);
  Graph f=g;for(auto edge:e)f.ear(edge);insertNegative(f,'T',4,4,4);
 }
}
int main(int argc,char**argv){prepare();int lim=argc>1?stoi(argv[1]):14;for(int n=8;n<=lim;n++)precompute(n);if(lim<14)return 0;scanDumbbells();scanTheta();cout<<"TOTAL_D "<<corecount<<" "<<profilecount<<" "<<negativecount<<"\n";
 // Check all canonical negatives independently for component maxima.
 map<tuple<char,int,vector<int>>,int> classes;
 for(auto&[key,rec]:neg){int h=cutmax(rec.g);auto l=rec.g.lengths();classes[{rec.kind,h,l}]++;cout<<"NEG "<<rec.kind<<" "<<rec.a<<" "<<rec.b<<" "<<rec.c<<" "<<h<<" ";for(int v:l)cout<<v<<",";cout<<" "<<key<<"\n";}
 for(auto&[k,v]:classes){auto[t,h,l]=k;cout<<"CLASS "<<t<<" "<<h<<" ";for(int i:l)cout<<i<<",";cout<<" "<<v<<"\n";}cout<<"DONE "<<neg.size()<<"\n";
}
