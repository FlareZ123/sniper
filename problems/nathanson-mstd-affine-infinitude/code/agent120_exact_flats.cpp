#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;
using Key=__uint128_t;
constexpr int P=65521, MAXD=7, MAXN=10;
using V=array<uint16_t,MAXD>;
using Config=array<V,MAXN>;
struct Rel{int a,b; array<int,MAXD> coeff; bool root;};
struct Pair {int i,j;};
vector<Pair> S,D;
vector<Rel> R;
array<int,P> inv;
int N,CAP,BASE,CORE,OUT; bool center;
uint64_t nodes[MAXD+1]{},prune[MAXD+1]{},witnesses=0;
chrono::steady_clock::time_point t_begin;
int mod(int64_t x){x%=P;return x<0?x+P:x;}
uint16_t sub(uint16_t a,uint16_t b){return a>=b?a-b:a+P-b;}
uint16_t add(uint16_t a,uint16_t b){int x=a+b;return x>=P?x-P:x;}
Key pack(const V& v,int d){Key k=0;for(int i=d-1;i>=0;i--) k=(k<<16)|v[i];return k;}
V unpack(Key k,int d){V v{};for(int i=0;i<d;i++){v[i]=k&65535;k>>=16;}return v;}
Key direction(V v,int d){int i=0;while(i<d&&!v[i])i++;if(i==d)return 0;int t=inv[v[i]];for(int j=i;j<d;j++)v[j]=uint64_t(v[j])*t%P;return pack(v,d);}
Key unoriented(V v,int d){int i=0;while(i<d&&!v[i])i++;if(i==d)return 0;if(v[i]>P/2)for(int j=i;j<d;j++)if(v[j])v[j]=P-v[j];return pack(v,d);}
void printkey(Key k){while(k){cout<<int(k&65535)<<',';k>>=16;}}
void report(){cerr<<"elapsed "<<chrono::duration<double>(chrono::steady_clock::now()-t_begin).count()<<" nodes";for(int d=2;d<=BASE;d++)cerr<<' '<<d<<':'<<nodes[d];cerr<<" prune";for(int d=2;d<=BASE;d++)cerr<<' '<<d<<':'<<prune[d];cerr<<" witnesses "<<witnesses<<'\n';}
int max_root=-1, min_root=0; uint64_t limit=0,total=0;
void search(const Config& A,int d,int start,vector<int>& path){
 nodes[d]++;total++;
 if(limit&&total>limit){report();exit(3);}
 array<V,55> sums{}; array<Key,55> sk{};array<Key,45> dk{};
 for(int i=0;i<(int)S.size();i++){auto [a,b]=S[i];for(int j=0;j<d;j++)sums[i][j]=add(A[a][j],A[b][j]);sk[i]=pack(sums[i],d);}
 sort(sk.begin(),sk.begin()+S.size());int ns=0,mult=0,maxmult=0;
 for(int i=0;i<(int)S.size();i++){if(i==0||sk[i]!=sk[i-1]){ns++;mult=1;}else mult++;maxmult=max(maxmult,mult);}
 if(CAP&&maxmult>CAP){prune[d]++;return;}
 for(int i=0;i<(int)D.size();i++){auto [a,b]=D[i];V v{};for(int j=0;j<d;j++)v[j]=sub(A[a][j],A[b][j]);dk[i]=unoriented(v,d);if(dk[i]==0){prune[d]++;return;}}
 sort(dk.begin(),dk.begin()+D.size());int nd=unique(dk.begin(),dk.begin()+D.size())-dk.begin();
 if(ns>2*nd+1){
  witnesses++;cout<<"WITNESS n "<<N<<" d "<<d<<" S "<<ns<<" D "<<2*nd+1<<" maxmult "<<maxmult<<" path";for(int i:path)cout<<' '<<i;cout<<"\n";
  for(int i=0;i<N;i++){for(int j=0;j<d;j++)cout<<A[i][j]<<' ';cout<<'\n';}cout.flush();report();exit(0);
 }
 if(d<=2||ns<=3*N-3){return;}
 // Every child is the quotient by one nonzero projective direction of an original additive relation.
 // Canonical augmentation: choose its least indexed relation not already zero.
 vector<pair<Key,int>> dirs;dirs.reserve(R.size());
 for(int i=0;i<(int)R.size();i++){V v{};for(int j=0;j<d;j++)v[j]=sub(sums[R[i].a][j],sums[R[i].b][j]);Key k=direction(v,d);if(k)dirs.push_back({k,i});}
 sort(dirs.begin(),dirs.end());
 // Preclude quotients that identify two points.
 array<Key,45> bad{};for(int i=0;i<(int)D.size();i++){auto [a,b]=D[i];V v{};for(int j=0;j<d;j++)v[j]=sub(A[a][j],A[b][j]);bad[i]=direction(v,d);}sort(bad.begin(),bad.begin()+D.size());
 for(int i=0;i<(int)dirs.size();){int j=i+1;while(j<(int)dirs.size()&&dirs[j].first==dirs[i].first)j++;
  auto [key,idx]=dirs[i];i=j;if(idx<start)continue;
  if(d==BASE&&(!R[idx].root||idx<min_root||(max_root>=0&&idx>max_root)))continue;
  if(binary_search(bad.begin(),bad.begin()+D.size(),key))continue;
  V v=unpack(key,d);int p=0;while(!v[p])p++;assert(v[p]==1);
  Config B{};for(int a=0;a<N;a++){int k=0;for(int z=0;z<d;z++)if(z!=p){B[a][k++]=sub(A[a][z],uint64_t(A[a][p])*v[z]%P);}}
  path.push_back(idx);search(B,d-1,idx+1,path);path.pop_back();
  if(d==BASE){cerr<<"root "<<idx<<" completed ";report();}
 }
}
array<int,MAXD> canon(array<int,MAXD> c){int g=0;for(int i=0;i<BASE;i++)g=gcd(g,abs(c[i]));if(!g)return c;for(int i=0;i<BASE;i++)c[i]/=g;int i=0;while(!c[i])i++;if(c[i]<0)for(int j=0;j<BASE;j++)c[j]=-c[j];return c;}
array<int,MAXD> orb(array<int,MAXD> c){for(int i=0;i<CORE;i++)c[i]=abs(c[i]);sort(c.begin(),c.begin()+CORE);sort(c.begin()+CORE,c.begin()+BASE);auto q=c;for(int i=CORE;i<BASE;i++)q[i]=-q[i];sort(q.begin()+CORE,q.begin()+BASE);return min(c,q);}
int main(int argc,char**argv){
 if(argc<5){cerr<<"usage n pairs center cap [minroot maxroot limit]\n";return 1;}
 N=atoi(argv[1]);CORE=atoi(argv[2]);center=atoi(argv[3]);CAP=atoi(argv[4]);OUT=N-2*CORE-int(center);BASE=CORE+OUT;assert(BASE<=MAXD&&N<=MAXN&&OUT>=0);if(argc>5)min_root=atoi(argv[5]);if(argc>6)max_root=atoi(argv[6]);if(argc>7)limit=stoull(argv[7]);
 inv[1]=1;for(int i=2;i<P;i++)inv[i]=P-int64_t(P/i)*inv[P%i]%P;
 vector<array<int,MAXD>> orig;for(int i=0;i<CORE;i++){array<int,MAXD> v{};v[i]=1;orig.push_back(v);v[i]=-1;orig.push_back(v);}if(center)orig.push_back({});for(int i=0;i<OUT;i++){array<int,MAXD> v{};v[CORE+i]=1;orig.push_back(v);}assert((int)orig.size()==N);
 for(int i=0;i<N;i++)for(int j=i;j<N;j++)S.push_back({i,j});for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)D.push_back({i,j});
 vector<array<int,MAXD>> sums;for(auto [i,j]:S){auto v=orig[i];for(int k=0;k<BASE;k++)v[k]+=orig[j][k];sums.push_back(v);}
 set<array<int,MAXD>> seen,bad;for(auto [i,j]:D){auto v=orig[i];for(int k=0;k<BASE;k++)v[k]-=orig[j][k];bad.insert(canon(v));}
 map<array<int,MAXD>,pair<int,int>> rels;
 for(int i=0;i<(int)S.size();i++)for(int j=i+1;j<(int)S.size();j++){auto v=sums[i];for(int k=0;k<BASE;k++)v[k]-=sums[j][k];v=canon(v);if(v==array<int,MAXD>{}||bad.count(v))continue;rels.try_emplace(v,i,j);}
 // Fixed lexicographic original directions: each orbit representative is its least index.
 set<array<int,MAXD>> orbits;int rootn=0;for(auto &[v,ij]:rels){bool first=orbits.insert(orb(v)).second;R.push_back({ij.first,ij.second,v,first});rootn+=first;}
 Config A{};for(int i=0;i<N;i++)for(int j=0;j<BASE;j++)A[i][j]=mod(orig[i][j]);
 cerr<<"N "<<N<<" corepairs "<<CORE<<" center "<<center<<" BASE "<<BASE<<" cap "<<CAP<<" rels "<<R.size()<<" rootorbits "<<rootn<<"\n";
 cerr<<"root indices";for(int i=0;i<(int)R.size();i++)if(R[i].root)cerr<<' '<<i;cerr<<'\n';
 t_begin=chrono::steady_clock::now();vector<int> path;search(A,BASE,0,path);report();cout<<"NO WITNESS in requested root range\n";
}
