#include <array>
#include <vector>
#include <algorithm>
#include <cstdint>
#include <cassert>
#include <iostream>
#include <set>
#include <map>
#include <unordered_map>
#include <numeric>
#include <fstream>
using namespace std;
using U=uint64_t;
int M[256][256],I[256],Tr[256],trace[256][256];
int mul(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&256)a^=283;}return c;}
vector<int> span(const vector<int>&B){vector<int>S{0};for(int b:B){int n=S.size();for(int i=0;i<n;i++)S.push_back(S[i]^b);}sort(S.begin(),S.end());S.erase(unique(S.begin(),S.end()),S.end());return S;}
vector<vector<int>> spaces(int n,int d){set<vector<int>>S{{0}};for(int k=0;k<d;k++){set<vector<int>>T;for(const auto&s:S)for(int b=1;b<(1<<n);b++)if(!binary_search(s.begin(),s.end(),b)){vector<int>v=s;for(int x:s)v.push_back(x^b);sort(v.begin(),v.end());T.insert(v);}S=move(T);}return {S.begin(),S.end()};}
vector<vector<int>> reps(int d){set<vector<int>>seen;vector<vector<int>>R;for(auto V:spaces(7,d-1)){vector<int>P;for(int v:V){P.push_back(2*v);P.push_back(2*v+1);}if(seen.count(P))continue;R.push_back(P);for(int z:P)if(z){vector<int>S;for(int v:P)S.push_back(M[I[z]][v]);sort(S.begin(),S.end());seen.insert(S);}}return R;}
using Key=array<uint8_t,16>;
struct Hash {size_t operator()(const Key&k)const{U h=1469598103934665603ULL;for(auto c:k){h^=c;h*=1099511628211ULL;}return h;}};
Key canon(const vector<int>&C){assert(C.size()==16);Key best;best.fill(255);for(int x:C){assert(x);Key k;for(int j=0;j<16;j++)k[j]=M[I[x]][C[j]];sort(k.begin(),k.end());best=min(best,k);}return best;}
struct Stats{U tests=0,rank1=0,rank2=0,good=0,hits=0,ratio=0,full=0,fastbad=0;};
// Bit i is set iff a nonzero residual with image in plane orbit i exists.
// Scalar conjugation normalizes its image plane; scalar right-composition
// normalizes the affine coset without changing that image plane.
U bad(const Key&k,const vector<vector<int>>&Es,Stats&st){int T[16];for(int j=0;j<16;j++)T[j]=I[k[j]];uint16_t pat[256]={};for(int h=1;h<256;h++){for(int j=0;j<16;j++)pat[h]|=trace[h][T[j]]<<j;if(!pat[h]){st.rank1++;return (1ULL<<43)-1;}}U mask=0;
 for(int i=0;i<43;i++){auto&E=Es[i];int b=E[2];assert(b!=0&&b!=1);int bT[16];for(int j=0;j<16;j++)bT[j]=M[b][T[j]];for(int h=1;h<256;h++){uint16_t p=pat[h],q=pat[M[b][h]];if(p&~q)continue;st.tests++;
 int piv[8]={};bool ok=true;int rank=0;for(int j=0;j<16;j++){int lhs=((p>>j)&1?0:bT[j])^((q>>j)&1?T[j]:0),row=lhs|(((p>>j)&1)<<8);while(row&255){int b=31-__builtin_clz(row&255);if(!piv[b]){piv[b]=row;rank++;row=0;break;}row^=piv[b];}if(row){ok=false;break;}}if(ok){st.rank2++;mask|=1ULL<<i;break;}}}if(!mask)st.good++;return mask;}
int main(int argc,char**argv){for(int a=0;a<256;a++)for(int b=0;b<256;b++){M[a][b]=mul(a,b);if(M[a][b]==1)I[a]=b;}for(int a=0;a<256;a++){int x=a,t=0;for(int j=0;j<8;j++){t^=x;x=M[x][x];}assert(t==0||t==1);Tr[a]=t;}for(int a=0;a<256;a++)for(int b=0;b<256;b++)trace[a][b]=Tr[M[a][b]];auto Es=reps(2);auto Ps=reps(4);assert(Es.size()==43&&Ps.size()==791&&Es[40][2]==188);for(int p:Ps[790]){int z=p;for(int j=0;j<4;j++)z=M[z][z];assert(z==p);}unordered_map<Key,U,Hash>cache;Stats st;int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):43;bool full=argc>3&&atoi(argv[3]);map<int,U>hist;for(int ei=lo;ei<hi;ei++){auto E=Es[ei];U good[256]={};int ng=0;for(int r=2;r<256;r++){auto S=span({E[1],E[2],M[r][E[1]],M[r][E[2]]});if(S.size()!=16)continue;st.full++;U g=(1ULL<<43)-1;bool seen[256]={};for(int x:S)seen[x]=true;for(int x=1;x<256;x++)if(!seen[x]){vector<int>C;for(int y:S){C.push_back(x^y);seen[x^y]=true;}Key k=canon(C);auto it=cache.find(k);U v;if(it==cache.end()){v=bad(k,Es,st);cache.emplace(k,v);}else{st.hits++;v=it->second;}g&=~v;if(!g&&!full)break;}good[r]=g;ng+=__builtin_popcountll(g);}for(int r=2;r<256;r++)assert(good[r]==good[I[r]]);int connected=0,large=0,small=0;uint64_t totalok=0,totalbad=0;for(int hi=0;hi<43;hi++)for(int pi=0;pi<791;pi++){auto P=Ps[pi];int d[16];iota(d,d+16,0);auto root=[&](int i){while(i!=d[i])i=d[i];return i;};vector<pair<int,int>>edges;int index[256];for(int i=0;i<16;i++)index[P[i]]=i;for(int p=1;p<16;p++)for(int q=p+1;q<16;q++){int r=M[P[p]][I[P[q]]];if((good[r]>>hi)&1){d[root(p)]=root(q);edges.push_back({p,q});}}int sz[16]={};for(int p=1;p<16;p++)sz[root(p)]++;int l=*max_element(sz,sz+16);hist[l]++;if(l==15){connected++;totalok+=15;continue;}else if(l>=8)large++;else small++;
 int fail=0;for(int v=1;v<16;v++){uint16_t K=1|(1<<v);while(true){uint16_t old=K;for(auto[p,q]:edges){int x=index[P[p]^P[q]];if((K>>p&1)||(K>>q&1)||(K>>x&1))K|=(1<<p)|(1<<q);}for(int i=0;i<16;i++)if(K>>i&1)for(int j=0;j<16;j++)if(K>>j&1)K|=1<<index[P[i]^P[j]];if(K==old||K==65535)break;}if(K==65535)totalok++;else{totalbad++;fail++;if(hi!=40&&pi!=790)cout<<"IMAGEEX "<<ei<<" "<<hi<<" "<<pi<<" "<<Es[hi][2]<<" "<<P[v]<<" "<<__builtin_popcount(K)<<endl;}}
 if(fail&&hi!=40&&pi!=790)cout<<"IMAGECASE "<<ei<<" "<<hi<<" "<<pi<<" "<<Es[hi][2]<<" "<<fail<<endl;
 }cout<<"IMAGECOUNT "<<ei<<" "<<totalok<<" "<<totalbad<<endl;cout<<"E "<<ei<<" "<<E[2]<<" GOOD "<<ng<<" connected "<<connected<<"/"<<43*791<<" large "<<large<<" small "<<small<<" cache "<<cache.size()<<" r1 "<<st.rank1<<" r2 "<<st.rank2<<" goodCosets "<<st.good<<" tests "<<st.tests<<endl;}for(auto [k,v]:hist)cout<<k<<":"<<v<<" ";cout<<endl;}
