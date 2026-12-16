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
struct Bits{U m[4]={};void set(int x){m[x>>6]|=1ULL<<(x&63);}bool overlaps(const Bits&b)const{return (m[0]&b.m[0])||(m[1]&b.m[1])||(m[2]&b.m[2])||(m[3]&b.m[3]);}};
Bits forbid[256][256];
bool rank2(const vector<int>&T,const Bits&mask,int b){for(int h=1;h<256;h++){if(mask.overlaps(forbid[b][h]))continue;int piv[8]={};bool ok=true;for(int t:T){int p=trace[h][t],q=trace[M[b][h]][t];int row=((p?0:M[b][t])^(q?t:0))|(p<<8);while(row&255){int k=31-__builtin_clz(row&255);if(!piv[k]){piv[k]=row;row=0;break;}row^=piv[k];}if(row){ok=false;break;}}if(!ok)continue;for(int k=1;k<256;k++)if(k!=h){bool yes=true;for(int v:piv)if(v&&trace[k][v&255]!=(v>>8)){yes=false;break;}if(yes)return true;}}return false;}
int main(int argc,char**argv){for(int a=0;a<256;a++)for(int b=0;b<256;b++){M[a][b]=mul(a,b);if(M[a][b]==1)I[a]=b;}for(int a=0;a<256;a++){int x=a,t=0;for(int j=0;j<8;j++){t^=x;x=M[x][x];}assert(t==0||t==1);Tr[a]=t;}for(int a=0;a<256;a++)for(int b=0;b<256;b++)trace[a][b]=Tr[M[a][b]];for(int b=1;b<256;b++)for(int h=1;h<256;h++)for(int t=1;t<256;t++)if(trace[h][t]&&!trace[M[b][h]][t])forbid[b][h].set(t);auto Es=reps(2);auto Ps=reps(4);assert(Es.size()==43&&Ps.size()==791&&Es[40][2]==188);for(int p:Ps[790]){int z=p;for(int j=0;j<4;j++)z=M[z][z];assert(z==p);}// Possible orbit triples for distinct planes in a binary 3-space.
map<vector<int>,int> eid;for(int i=0;i<43;i++)for(int x:Es[i])if(x){vector<int>Q;for(int y:Es[i])Q.push_back(M[y][I[x]]);sort(Q.begin(),Q.end());eid[Q]=i;}assert(eid.size()==127);
auto orbit=[&](vector<int>H){int x=H[1];for(int&y:H)y=M[y][I[x]];sort(H.begin(),H.end());return eid.at(H);};U trip[43][43]={};auto Ts=reps(3);assert(Ts.size()==381);for(auto&T:Ts){set<vector<int>>planes;for(int x:T)if(x)for(int y:T)if(y&&x!=y)planes.insert(span({x,y}));assert(planes.size()==7);vector<int>v;for(auto&H:planes)v.push_back(orbit(H));for(int i=0;i<7;i++)for(int j=0;j<7;j++)for(int k=0;k<7;k++)if(i!=j&&i!=k&&j!=k)trip[v[i]][v[j]]|=1ULL<<v[k];}
unordered_map<Key,U,Hash>cache;Stats st;int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):43;bool full=argc>3&&atoi(argv[3]);map<int,U>hist;for(int ei=lo;ei<hi;ei++){auto E=Es[ei];U good[256]={};int ng=0;for(int r=2;r<256;r++){auto S=span({E[1],E[2],M[r][E[1]],M[r][E[2]]});if(S.size()!=16)continue;st.full++;U g=(1ULL<<43)-1;bool seen[256]={};for(int x:S)seen[x]=true;for(int x=1;x<256;x++)if(!seen[x]){vector<int>C;for(int y:S){C.push_back(x^y);seen[x^y]=true;}Key k=canon(C);auto it=cache.find(k);U v;if(it==cache.end()){v=bad(k,Es,st);cache.emplace(k,v);}else{st.hits++;v=it->second;}g&=~v;if(!g&&!full)break;}good[r]=g;ng+=__builtin_popcountll(g);}for(int r=2;r<256;r++)assert(good[r]==good[I[r]]);uint64_t total=0,zero=0,noTriple=0,possible=0,refined=0,fltests=0,fptests=0,ranktests=0;map<vector<U>,U>hist2;for(int pi=0;pi<790;pi++){auto&P=Ps[pi];set<vector<int>>Ls;for(int x:P)if(x)for(int y:P)if(y&&x!=y)Ls.insert(span({x,y}));assert(Ls.size()==35);for(auto&L:Ls){total++;bool seen[256]={};for(int p:L)seen[p]=true;vector<U>masks;vector<int>cs;for(int x:P)if(!seen[x]){U m=(1ULL<<43)-1;for(int p:L){int t=x^p;seen[t]=true;for(int q:L)if(q)m&=~good[M[t][I[q]]];}masks.push_back(m);cs.push_back(x);}assert(masks.size()==3);auto mm=masks;sort(mm.begin(),mm.end());if(!mm[0]){zero++;continue;}bool ok=false;for(U u=mm[0];u&&!ok;u&=u-1){int i=__builtin_ctzll(u);for(U v=mm[1];v&&!ok;v&=v-1){int j=__builtin_ctzll(v);if(trip[i][j]&mm[2])ok=true;}}if(!ok){noTriple++;continue;}possible++;hist2[mm]++;
 // Normalize at a scalar point d in L; residual maps do not change under shear.
 int d=L[1],l=M[L[2]][I[d]],p1=M[cs[0]][I[d]],p2=M[cs[1]][I[d]],p3=p1^p2;assert(l!=0&&l!=1);int third=-1;for(int j=0;j<3;j++)for(int z:L)if((cs[j]^z)==M[d][p3])third=j;assert(third==2);int ps[3]={p1,p2,p3};
 auto SL=span({E[1],E[2],M[l][E[1]],M[l][E[2]]});bool seenF[256]={};for(int x:SL)seenF[x]=true;vector<int>fls;for(int x=1;x<256;x++)if(!seenF[x]){fls.push_back(x);for(int y:SL)seenF[x^y]=true;}
 int q[256],rep[64],nq=0;fill(q,q+256,-1);for(int x=0;x<256;x++)if(q[x]<0){rep[nq]=x;for(int y:E)q[x^y]=nq;nq++;}assert(nq==64);
 bool survivor=false;for(int fl:fls){fltests++;U refinedMask[3][64]={};for(int j=0;j<3;j++)for(int fi=0;fi<64;fi++){int f=rep[fi];fptests++;Bits tmask;vector<int>T;bool seenT[256]={},valid=true;for(int z:{0,1,l,l^1})for(int y:{1,l,l^1}){int fz=(z==l||z==(l^1))?fl:0,fy=y==1?0:fl,r=M[ps[j]^z][I[y]];auto S=span({E[1],E[2],M[r][E[1]],M[r][E[2]]});for(int x:S){int den=f^fz^M[r][fy]^x;if(!den){valid=false;break;}int t=I[den];if(!seenT[t]){seenT[t]=true;tmask.set(t);T.push_back(t);}}if(!valid)break;}if(!valid)continue;for(U u=masks[j];u;u&=u-1){int h=__builtin_ctzll(u);ranktests++;if(rank2(T,tmask,Es[h][2]))refinedMask[j][fi]|=1ULL<<h;}}
 for(int f1=0;f1<64&&!survivor;f1++)if(refinedMask[0][f1])for(int f2=0;f2<64&&!survivor;f2++)if(refinedMask[1][f2]){U m1=refinedMask[0][f1],m2=refinedMask[1][f2],m3=refinedMask[2][q[rep[f1]^rep[f2]]];if(!m3)continue;for(U u=m1;u&&!survivor;u&=u-1)for(U v=m2;v&&!survivor;v&=v-1)if(trip[__builtin_ctzll(u)][__builtin_ctzll(v)]&m3)survivor=true;}
 if(survivor){cout<<"REFINED "<<ei<<" "<<pi<<" L "<<L[1]<<" "<<L[2]<<" "<<fl<<endl;break;}}
 if(survivor)refined++;
}}cout<<"GROUND2 "<<ei<<" "<<E[2]<<" "<<total<<" "<<zero<<" "<<noTriple<<" "<<possible<<" "<<refined<<" "<<fltests<<" "<<fptests<<" "<<ranktests<<endl;for(auto &[ms,n]:hist2){cout<<"MASKS "<<ei<<" "<<ms[0]<<" "<<ms[1]<<" "<<ms[2]<<" "<<n<<endl;}}
}
