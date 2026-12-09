// Exact signed even-subgraph expansion for arbitrary signed pair constraints.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <random>
#include <vector>
using namespace std; using I=int64_t;
struct Diagram {vector<vector<int>> cyc;vector<array<int,2>> D; vector<int> T;};
struct DSU{vector<int> p;DSU(int n):p(n){iota(p.begin(),p.end(),0);}int root(int x){return p[x]==x?x:p[x]=root(p[x]);}void join(int a,int b){p[root(a)]=root(b);}};
struct Contract {int n,free;vector<array<int,2>> edges;vector<int> mark;unsigned on=0,off=0;};
Contract contract(const Diagram& d,unsigned selected){
 int m=d.D.size(),n=0;vector<int> vertex(2*m,-1),mark,inv(m,-1),in(2*m,-1),out(2*m,-1);vector<array<int,2>> edges;int free=0;
 for(int i=0;i<m;i++)if(selected>>i&1){inv[i]=n++;for(int v:d.D[i])vertex[v]=inv[i];mark.push_back(find(d.T.begin(),d.T.end(),i)!=d.T.end());}
 for(auto& c:d.cyc){vector<int> W;for(int v:c)if(vertex[v]>=0)W.push_back(v);if(W.empty()){free++;continue;}
  for(int j=0;j<(int)W.size();j++){int a=W[j],b=W[(j+1)%W.size()];out[a]=edges.size();in[b]=edges.size();edges.push_back({vertex[a],vertex[b]});}
 }
 int p=d.T[0],u=d.D[p][0],v=d.D[p][1];unsigned on=(1u<<in[u])|(1u<<out[u]),off=(1u<<in[v])|(1u<<out[v]);return {n,free,edges,mark,on,off};
}
struct Coeff {I count=0,H=0,near=0;};
Coeff coefficient(const Contract& q){
 Coeff ans;if(q.on&q.off)return ans;unsigned M=1u<<q.edges.size();
 for(unsigned F=0;F<M;F++)if((F&q.on)==q.on&&!(F&q.off)){
  vector<int> deg(q.n),tR(q.n),tB(q.n);DSU r(q.n),b(q.n);
  for(int i=0;i<(int)q.edges.size();i++){auto [u,v]=q.edges[i];if(F>>i&1){deg[u]++;deg[v]++;r.join(u,v);}else b.join(u,v);}
  bool ok=true;for(int u=0;u<q.n;u++){if((deg[u]&1)||(q.mark[u]&&deg[u]!=2)){ok=false;break;}if(q.mark[u]){tR[r.root(u)]^=1;tB[b.root(u)]^=1;}}
  if(!ok||find(tR.begin(),tR.end(),1)!=tR.end()||find(tB.begin(),tB.end(),1)!=tB.end())continue;
  int c=0;for(int u=0;u<q.n;u++)c+=(r.root(u)==u)+(b.root(u)==u);assert(c>=2);ans.count+=I(1)<<(c-2);ans.H+=c==2;ans.near+=c==3;
 }
 ans.count<<=2*q.free;if(q.free)ans.H=ans.near=0;return ans;
}
Coeff expansion(const Diagram& d){
 int m=d.D.size();unsigned T=0;for(int i:d.T)T|=1u<<i;unsigned O=((1u<<m)-1)^T;Coeff a;
 for(unsigned U=O;;U=(U-1)&O){auto c=coefficient(contract(d,U|T));int sign=__builtin_popcount(O^U)%2?-1:1;a.count+=sign*c.count;a.H+=sign*c.H;a.near+=sign*c.near;if(!U)break;}
 assert((a.count-a.H-2*a.near)%4==0);return a;
}
I literal(const Diagram& d){
 int m=d.D.size(),n=2*m;vector<int> pred(n),col(n,-1),owner(n),mark(m);for(auto& C:d.cyc)for(int j=0;j<(int)C.size();j++)pred[C[(j+1)%C.size()]]=C[j];
 vector<array<int,4>> E(m);for(int i=0;i<m;i++){auto [u,v]=d.D[i];E[i]={pred[u],u,pred[v],v};}for(int i:d.T)mark[i]=1;int p=d.T[0];for(int c=0;c<4;c++){int e=E[p][c];if(col[e]>=0)return 0;col[e]=c;}
 auto ok=[&](){for(int i=0;i<m;i++){auto [a,b,c,e]=E[i];int A=col[a],B=col[b],C=col[c],D=col[e];if(A>=0&&B>=0&&A==B)return false;if(C>=0&&D>=0&&C==D)return false;if(mark[i]){array<int,4>x={A,B,C,D};for(int j=0;j<4;j++)for(int k=0;k<j;k++)if(x[j]>=0&&x[j]==x[k])return false;}else if(A>=0&&B>=0&&C>=0&&D>=0&& !((A==C&&B==D)||(A==D&&B==C)))return false;}return true;};
 auto rec=[&](auto&& self)->I{if(!ok())return 0;int best=-1,score=-1;for(int i=0;i<n;i++)if(col[i]<0){int s=0;for(auto e:E)if(find(e.begin(),e.end(),i)!=e.end())for(int x:e)s+=col[x]>=0;if(s>score){best=i;score=s;}}if(best<0)return 1;I z=0;for(int c=0;c<4;c++){col[best]=c;z+=self(self);}col[best]=-1;return z;};return rec(rec);
}
Diagram prism(const vector<int>& blue){
 int n=blue.size();vector<int> red(n);iota(red.begin(),red.end(),0);vector<int>S(2*n,-1),map(2*n,-1);Diagram d;int id=0;for(int i=0;i<2*n;i++)if(i%n)map[i]=id++;
 for(int layer=0;layer<2;layer++){auto& a=layer?blue:red;for(int j=1;j<n;j+=2){int u=layer*n+a[j],v=layer*n+a[j+1];S[u]=v;S[v]=u;}for(int j=2;j<n-1;j+=2)d.D.push_back({map[layer*n+a[j]],map[layer*n+a[j+1]]});d.T.push_back(d.D.size());d.D.push_back({map[layer*n+a[1]],map[layer*n+a[n-1]]});}
 vector<int> seen(2*n);for(int v=0;v<2*n;v++)if(v%n&&!seen[v]){vector<int> C;int u=v,phase=0;do{assert(!seen[u]);seen[u]=1;C.push_back(map[u]);u=phase?(u+n)%(2*n):S[u];phase^=1;}while(u!=v);d.cyc.push_back(C);}return d;
}
void print(const vector<int>& x){for(int i:x)cout<<i<<' ';}
int main(){uint64_t cases=0,multi=0,newmulti=0;bool ex=false;
 for(int n:{5,7}){vector<int>b(n);iota(b.begin(),b.end(),0);do{auto d=prism(b);auto z=expansion(d);auto v=literal(d);assert(z.count==v);cases++;if(d.cyc.size()>1){multi++;if(z.count%4==2){newmulti++;if(!ex){ex=true;cout<<"MULTI example: ";print(b);cout<<" count="<<z.count<<" H="<<z.H<<" near="<<z.near<<" cycles="<<d.cyc.size()<<'\n';}}}}while(next_permutation(b.begin()+1,b.end()));cout<<"PASS prism n="<<n<<" cumulative "<<cases<<" multi="<<multi<<" mod4=2 "<<newmulti<<'\n';}
 mt19937 gen(43);for(int trial=0;trial<1000;trial++){int m=2+gen()%5,n=2*m;vector<int> V(n);iota(V.begin(),V.end(),0);shuffle(V.begin(),V.end(),gen);Diagram d;for(int j=0;j<n;j+=2)d.D.push_back({V[j],V[j+1]});int t=2*(1+gen()%(m/2));for(int j=0;j<t;j++)d.T.push_back(j);shuffle(V.begin(),V.end(),gen);int j=0;while(j<n){int rem=n-j;int len=rem<=3?rem:2+gen()%(rem-2);d.cyc.emplace_back(V.begin()+j,V.begin()+j+len);j+=len;}auto z=expansion(d);auto v=literal(d);assert(z.count==v);cases++;}
 cout<<"PASS "<<cases<<" total literal/expansion comparisons including 1000 arbitrary diagrams\n";
}
