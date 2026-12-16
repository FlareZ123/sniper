// Exhaustive binary F256 extension census for consecutive Moore kernels.
// Independent RREF enumeration and distinct field representation.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
#include <algorithm>
#include <random>
#include <numeric>
#include <omp.h>
using namespace std;
using Vec=array<int,6>;using Mask=array<uint64_t,4>;
int M[256][256],I[256],P[8][256],powers[255];
int mul(int a,int b){int x=0;for(int j=0;j<8;j++)if(b>>j&1)x^=a<<j;for(int j=14;j>=8;j--)if(x>>j&1)x^=0x11d<<(j-8);return x;}
void setup(){for(int a=0;a<256;a++)for(int b=0;b<256;b++)M[a][b]=mul(a,b);for(int a=1;a<256;a++){int n=0;for(int b=1;b<256;b++)if(M[a][b]==1){I[a]=b;n++;}assert(n==1);}for(int a=0;a<256;a++){P[0][a]=a;for(int j=1;j<8;j++)P[j][a]=M[P[j-1][a]][P[j-1][a]];assert(M[P[7][a]][P[7][a]]==a);}set<int>S;int x=1;for(int j=0;j<255;j++){powers[j]=x;S.insert(x);x=M[x][2];}assert(x==1&&S.size()==255);}
vector<vector<int>> spaces(int r){vector<vector<int>>out;for(int piv=0;piv<256;piv++){if(__builtin_popcount((unsigned)piv)!=r)continue;vector<int>p;for(int j=0;j<8;j++)if(piv>>j&1)p.push_back(j);vector<pair<int,int>>free;for(int i=0;i<r;i++)for(int j=p[i]+1;j<8;j++)if(!(piv>>j&1))free.push_back({i,j});for(int k=0;k<(1<<(int)free.size());k++){vector<int>x;for(int j:p)x.push_back(1<<j);for(int j=0;j<(int)free.size();j++)if(k>>j&1)x[free[j].first]|=1<<free[j].second;out.push_back(x);}}return out;}
// Evaluate the Moore rows on each binary (r+1)-space. Row-reduce the r
// rows to obtain their unique orthogonal evaluation vector, then evaluate
// each quotient monomial against it. This computes a forbidden form.
vector<Vec> normals(int r,const vector<int>&D,const vector<int>&E,const vector<vector<int>>&B){set<Vec>H;for(auto u:B){int A[8][8]{};for(int i=0;i<r;i++)for(int j=0;j<=r;j++)A[i][j]=P[D[i]][u[j]];vector<int>p;int v=0;for(int j=0;j<=r&&v<r;j++){int t=v;while(t<r&&!A[t][j])t++;if(t==r)continue;for(int k=0;k<=r;k++)swap(A[v][k],A[t][k]);int z=I[A[v][j]];for(int k=0;k<=r;k++)A[v][k]=M[z][A[v][k]];for(int i=0;i<r;i++)if(i!=v){int c=A[i][j];for(int k=0;k<=r;k++)A[i][k]^=M[c][A[v][k]];}p.push_back(j);v++;}assert(v==r);int t=0;while(find(p.begin(),p.end(),t)!=p.end())t++;int w[8]{};w[t]=1;for(int i=0;i<r;i++)w[p[i]]=A[i][t];Vec h{};for(int i=0;i<(int)E.size();i++)for(int j=0;j<=r;j++)h[i]^=M[w[j]][P[E[i]][u[j]]];int i=0;while(i<(int)E.size()&&!h[i])i++;assert(i<(int)E.size());int z=I[h[i]];for(auto& x:h)x=M[z][x];H.insert(h);}return vector<Vec>(H.begin(),H.end());}
struct Line{array<uint8_t,4>a{};uint8_t b=0;};struct Chart{int n=0;bool empty=false;array<vector<Line>,4>R;};
Chart restrictRows(const vector<Vec>&H,int d,int i,int j,int c){Chart C;C.n=d-j-1;array<set<array<int,5>>,4>S;for(auto h:H){int b=h[i]^M[c][h[j]],last=-1;for(int k=0;k<C.n;k++)if(h[j+1+k])last=k;if(last<0){if(!b){C.empty=true;return C;}continue;}int z=I[h[j+1+last]];array<int,5>a{};a[4]=M[b][z];for(int k=0;k<last;k++)a[k]=M[h[j+1+k]][z];S[last].insert(a);}for(int k=0;k<C.n;k++){for(auto a:S[k]){Line L;L.b=a[4];for(int l=0;l<k;l++)L.a[l]=a[l];C.R[k].push_back(L);}mt19937 rng(801+k);shuffle(C.R[k].begin(),C.R[k].end(),rng);}return C;}
Mask cover(const vector<Line>&R,const array<int,4>&x,int k){Mask C{};int n=0;for(auto h:R){int v=h.b;for(int i=0;i<k;i++)v^=M[h.a[i]][x[i]];C[v>>6]|=1ULL<<(v&63);if((++n&15)==0&&(C[0]&C[1]&C[2]&C[3])==UINT64_MAX)break;}return C;}
struct Result{array<uint64_t,4>visited{};uint64_t leaves=0;};
void dfs(const Chart&C,array<int,4>&x,int k,Result&R){R.visited[k]++;Mask mask=cover(C.R[k],x,k);for(int z=0;z<4;z++){uint64_t free=~mask[z];while(free){int bit=__builtin_ctzll(free);free&=free-1;x[k]=64*z+bit;if(k+1==C.n)R.leaves++;else dfs(C,x,k+1,R);}}}
Result run(const Chart&C){Result R;if(C.empty)return R;if(!C.n){R.leaves=1;return R;}array<int,4>x{};if(C.n<3){dfs(C,x,0,R);return R;}auto mask=cover(C.R[0],x,0);R.visited[0]=1;array<Result,256>parts{};
#pragma omp parallel for schedule(dynamic)
for(int a=0;a<256;a++){if(mask[a>>6]>>(a&63)&1)continue;array<int,4>y{};y[0]=a;dfs(C,y,1,parts[a]);}for(auto r:parts){R.leaves+=r.leaves;for(int k=1;k<4;k++)R.visited[k]+=r.visited[k];}return R;}
int main(){setup();int expect[]={0,0,97155,200787,97155,10795,255};for(int r=2;r<=6;r++){auto B=spaces(r+1);assert(B.size()==expect[r]);for(int s:{1,3}){vector<int>D,E;for(int j=0;j<r;j++)D.push_back(j*s%8);for(int j=0;j<8;j++)if(find(D.begin(),D.end(),j)==D.end())E.push_back(j);auto H=normals(r,D,E,B);assert(H.size()==B.size());int d=E.size();vector<int>mono;for(int i=0;i<d;i++)if(all_of(H.begin(),H.end(),[i](auto h){return h[i]!=0;}))mono.push_back(E[i]);vector<int>want={(8-s)%8,r*s%8};sort(want.begin(),want.end());assert(mono==want);uint64_t charts=0,leaves=0;array<uint64_t,4>vis{};cout<<"r="<<r<<" s="<<s<<" spaces="<<B.size()<<" monomials="<<mono[0]<<","<<mono[1]<<"\n"<<flush;for(int i=0;i<d;i++)for(int j=i+1;j<d;j++){int g=gcd((1<<E[j])-(1<<E[i]),255);for(int k=0;k<g;k++){auto C=restrictRows(H,d,i,j,powers[k]);auto R=run(C);charts++;leaves+=R.leaves;for(int l=0;l<4;l++)vis[l]+=R.visited[l];if(R.leaves)cout<<"SURVIVING CHART "<<E[i]<<","<<E[j]<<" coset="<<k<<" leaves="<<R.leaves<<"\n";}}cout<<"r="<<r<<" s="<<s<<" charts="<<charts<<" visited=";for(auto x:vis)cout<<x<<",";cout<<" nonmonomial survivors="<<leaves<<"\n"<<flush;assert(leaves==0);}}cout<<"PASS\n";}
