// Agent 24, 2026-12-03. Exhaustive inverse-twist mask obstruction.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using U=uint32_t;
constexpr int A=32,d=5;
int m[A][A], inv[A], tr[A];
int dot(int a,int b){return __builtin_parity(unsigned(a&b));}
int ev(U a,int w){int z=0;for(int j=0;j<d;j++)if(w>>j&1)z^=(a>>(d*j))&31;return z;}
U pack(array<int,d> c){U a=0;for(int j=0;j<d;j++)a|=U(c[j])<<(d*j);return a;}
U norm(U p,int t){array<int,d> c{};int s=inv[ev(p,t)];for(int j=0;j<d;j++)c[j]=m[s][ev(p,m[t][1<<j])];return pack(c);}
int main(){
 for(int a=0;a<A;a++)for(int b=0;b<A;b++){int v=a,x=b,z=0;while(x){if(x&1)z^=v;v<<=1;if(v&32)v^=37;x>>=1;}m[a][b]=z;}
 for(int a=1;a<A;a++){for(int b=1;b<A;b++)if(m[a][b]==1){assert(!inv[a]);inv[a]=b;}assert(inv[a]);}
 for(int a=0;a<A;a++){int z=0,x=a;for(int j=0;j<d;j++){z^=x;x=m[x][x];}assert(z<=1);tr[a]=z;}
 array<U,A> lin{};for(int f=0;f<A;f++)for(int w=0;w<A;w++)if(dot(f,w))lin[f]|=1u<<w;
 long normalized=0, reps=0, feasible=0, totaldelta=0, fullExcluded=0;map<pair<int,int>,int> counts;map<int,int> nullities;
 for(int b=2;b<A;b++)for(int c=1;c<A;c++)for(int e=1;e<A;e++)for(int f=1;f<A;f++){
  array<int,d> cols={1,b,c,e,f};U p=pack(cols);bool seen[A]={};bool ok=true;for(int w=0;w<A;w++){int v=ev(p,w);if(seen[v]){ok=false;break;}seen[v]=true;}if(!ok)continue;normalized++;
  bool canonical=true;for(int t=1;t<A;t++)if(norm(p,t)<p){canonical=false;break;}if(!canonical)continue;reps++;
  // Homogeneous core equation Tr(t^-1 delta(pi(t)^-1))=0.
  array<U,25> basis{};vector<U> ker;for(int t=1;t<A;t++){U row=0;int w=inv[ev(p,t)];for(int j=0;j<d;j++)if(w>>j&1)for(int r=0;r<d;r++)if(tr[m[inv[t]][1<<r]])row|=1u<<(d*j+r);while(row){int j=31-__builtin_clz(row);if(basis[j])row^=basis[j];else{basis[j]=row;break;}}}
  // Solve pivot bits in ascending order after choosing free bits.
  for(int j=0;j<25;j++)if(!basis[j]){U v=1u<<j;for(int i=j+1;i<25;i++)if(basis[i]&&__builtin_parity(basis[i]&v))v|=1u<<i;ker.push_back(v);}
  assert(ker.size()<=15);
  int nInv=0;for(U s=1;s<(1u<<ker.size());s++){U del=0;for(unsigned i=0;i<ker.size();i++)if(s>>i&1)del^=ker[i];for(int t=1;t<A;t++)assert(!tr[m[inv[t]][ev(del,inv[ev(p,t)])]]);bool z=false;for(int w=1;w<A;w++)if(!ev(del,w)){z=true;break;}if(!z)nInv++;}
  if(!nInv)continue;feasible++;totaldelta+=nInv;nullities[ker.size()]++;
  // Distances of all nonzero component masks of the inverse twist from linear masks.
  int pinv[A]={};for(int t=0;t<A;t++)pinv[ev(p,t)]=t;
  int n0=0,n2=0;map<int,int> hist;
  for(int c=1;c<A;c++){U g=0;for(int w=1;w<A;w++)if(tr[m[c][inv[pinv[inv[w]]]]])g|=1u<<w;assert(__builtin_popcount(g)==16);int best=32;for(int f=1;f<A;f++)best=min(best,__builtin_popcount(g^lin[f]));assert(best%2==0);if(best==0)n0++;if(best==2)n2++;hist[best]++;}
  assert((hist==map<int,int>{{6,2},{8,10},{10,16},{12,3}}));
  counts[{n0,n2}]++;if(n0==0&&n2==0)fullExcluded++;
  cout<<"rep="<<p<<" nullity="<<ker.size()<<" invertible="<<nInv<<" n0="<<n0<<" n2="<<n2<<"\n";
 }
 cout<<"normalized="<<normalized<<" reps="<<reps<<" feasible="<<feasible<<" delta="<<totaldelta<<" no-near="<<fullExcluded<<"\n";
 for(auto [k,v]:counts)cout<<"distance profile "<<k.first<<","<<k.second<<": "<<v<<"\n";
 for(auto [k,v]:nullities)cout<<"nullity "<<k<<": "<<v<<"\n";
 assert(normalized==322560&&reps==10410&&feasible==25&&totaldelta==50&&fullExcluded==25);
}
