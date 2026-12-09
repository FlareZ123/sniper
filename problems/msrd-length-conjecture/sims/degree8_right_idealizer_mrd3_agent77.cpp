// Exact F256 MRD3 classification with right idealizer containing F4.
// F16 case is independently checked by its finer residue decomposition.
#include <array>
#include <vector>
#include <set>
#include <algorithm>
#include <cassert>
#include <iostream>
#include <cstdint>
#include <random>
#include <omp.h>
using namespace std;
int M[256][256],P[8][256],I[256];
int mul(int a,int b){int x=0;for(int j=0;j<8;j++)if(b>>j&1)x^=a<<j;for(int j=14;j>=8;j--)if(x>>j&1)x^=0x11d<<(j-8);return x;}
void setup(){for(int a=0;a<256;a++)for(int b=0;b<256;b++)M[a][b]=mul(a,b);for(int a=1;a<256;a++){int n=0;for(int b=1;b<256;b++)if(M[a][b]==1){I[a]=b;n++;}assert(n==1);}for(int a=0;a<256;a++){P[0][a]=a;for(int j=1;j<8;j++)P[j][a]=M[P[j-1][a]][P[j-1][a]];assert(M[P[7][a]][P[7][a]]==a);}}
vector<array<int,3>> spaces(){vector<array<int,3>>out;for(int p=0;p<8;p++)for(int q=p+1;q<8;q++)for(int r=q+1;r<8;r++){array<int,3>piv={p,q,r};vector<pair<int,int>>S;for(int i=0;i<3;i++)for(int j=piv[i]+1;j<8;j++)if(find(piv.begin(),piv.end(),j)==piv.end())S.push_back({i,j});for(int k=0;k<(1<<(int)S.size());k++){array<int,3>x={1<<p,1<<q,1<<r};for(int l=0;l<(int)S.size();l++)if(k>>l&1)x[S[l].first]|=1<<S[l].second;out.push_back(x);}}assert(out.size()==97155);mt19937 rng(777);shuffle(out.begin(),out.end(),rng);return out;}
struct F{int a,b;array<uint8_t,256>v{};};
vector<F> maps(int r){vector<F>out;for(int b=0;b<=256;b++){F f;f.a=b==256?0:1;f.b=b==256?1:b;set<int>S;for(int x=0;x<256;x++){f.v[x]=M[f.a][P[r][x]]^M[f.b][P[r+4][x]];S.insert(f.v[x]);}if(S.size()==256)out.push_back(f);}assert(out.size()==240);return out;}
void census16(){setup();auto B=spaces();for(int r=1;r<=3;r++)for(int s=r+1;s<=3;s++){auto F=maps(r),G=maps(s);vector<array<int,4>>wins;
#pragma omp parallel for schedule(dynamic)
for(int i=0;i<(int)F.size();i++){const auto&f=F[i];for(const auto&g:G){bool ok=true;for(auto u:B){auto [a,b,c]=u;int A=M[b][f.v[c]]^M[c][f.v[b]],D=M[a][f.v[c]]^M[c][f.v[a]],C=M[a][f.v[b]]^M[b][f.v[a]];if((M[A][g.v[a]]^M[D][g.v[b]]^M[C][g.v[c]])==0){ok=false;break;}}if(ok){
#pragma omp critical
wins.push_back({f.a,f.b,g.a,g.b});}}}sort(wins.begin(),wins.end());assert(wins.size()==2);for(auto w:wins)assert(w[0]+w[1]==1 && w[2]+w[3]==1);cout<<"residues "<<r<<","<<s<<" candidates="<<F.size()*G.size()<<" survivors="<<wins.size()<<"\n";for(auto w:wins)cout<<"  "<<w[0]<<","<<w[1]<<" ; "<<w[2]<<","<<w[3]<<"\n";cout<<flush;}cout<<"PASS\n";}

vector<array<int,3>> reps;
void pencils(){setup();vector<int> F4;for(int x=0;x<256;x++)if(P[2][x]==x)F4.push_back(x);vector<int>L;for(int x=1;x<256;x++){bool good=true;for(int t:F4)if(t&&M[t][x]<x)good=false;if(good)L.push_back(x);}assert(L.size()==85);int cnt=0,mon=0;set<array<int,3>> wins;for(int i=0;i<3;i++){int n=i==0?65536:i==1?256:1;for(int j=0;j<n;j++){array<int,3>a{};a[i]=1;for(int k=i+1;k<3;k++)a[k]=(j>>(8*(k-i-1)))&255;bool seen[256]={},ok=true;for(int x:L){int v=M[I[x]][M[a[0]][P[2][x]]^M[a[1]][P[4][x]]^M[a[2]][P[6][x]]];if(seen[v]){ok=false;break;}seen[v]=true;}if(ok){wins.insert(a);cnt++;if((a[0]!=0)+(a[1]!=0)+(a[2]!=0)==1)mon++;}}}assert(cnt==14792 && mon==2);cout<<"pencils "<<cnt<<" monomial "<<mon<<endl;
int basis[4]={1,2,4,8};int C[4][8]{};
for(int i=0;i<4;i++){for(int j=0;j<4;j++)C[i][j]=P[2*j][basis[i]];C[i][i+4]=1;}
for(int j=0;j<4;j++){int t=j;while(t<4&&!C[t][j])t++;assert(t<4);for(int k=0;k<8;k++)swap(C[t][k],C[j][k]);int z=I[C[j][j]];for(int k=0;k<8;k++)C[j][k]=M[z][C[j][k]];for(int i=0;i<4;i++)if(i!=j){int z=C[i][j];for(int k=0;k<8;k++)C[i][k]^=M[z][C[j][k]];}}
auto extract=[&](const array<int,256>& v){array<int,3>a{};for(int j=0;j<3;j++)for(int i=0;i<4;i++)a[j]^=M[C[j+1][i+4]][v[basis[i]]];return a;};
int orb=0;while(!wins.empty()){auto a=*wins.begin();reps.push_back(a);int sz=0;set<array<int,3>>equiv;auto scalars=[&](array<int,3>a){for(int t=1;t<256;t++){array<int,3>b;for(int j=0;j<3;j++)b[j]=M[a[j]][P[2*j+2][t]];int i=0;while(!b[i])i++;int inv=I[b[i]];for(auto& x:b)x=M[x][inv];equiv.insert(b);}};scalars(a);
array<int,256> fv{};for(int x=0;x<256;x++)fv[x]=M[a[0]][P[2][x]]^M[a[1]][P[4][x]]^M[a[2]][P[6][x]];
for(int l=0;l<256;l++){array<int,256> inv;inv.fill(-1);bool ok=true;for(int x=0;x<256;x++){int y=fv[x]^M[l][x];if(inv[y]!=-1){ok=false;break;}inv[y]=x;}if(ok)scalars(extract(inv));}for(auto b:equiv)sz+=wins.erase(b);assert(sz==(int)equiv.size());cout<<"orbit "<<++orb<<" size "<<sz<<" rep "<<a[0]<<","<<a[1]<<","<<a[2]<<endl;}}

// Test all odd projective extension rows. For each projective affine chart
// split forbidden hyperplanes by last nonzero coefficient; recursively cover
// the final variable by 256-bit masks. Full mask prunes exactly.
struct Rule{array<int,3>a{};int b=0;};
using Mask=array<uint64_t,4>;
struct Chart{int n=0;bool empty=false;array<vector<Rule>,3>H;};
Chart chart(const vector<array<int,4>>&H,int i){Chart C;C.n=3-i;array<set<array<int,4>>,3>S;for(auto h:H){int b=h[i],last=-1;for(int j=0;j<C.n;j++)if(h[i+1+j])last=j;if(last<0){if(!b){C.empty=true;return C;}continue;}int z=I[h[i+1+last]];array<int,4>a{};a[3]=M[b][z];for(int j=0;j<last;j++)a[j]=M[h[i+1+j]][z];S[last].insert(a);}for(int j=0;j<C.n;j++){for(auto a:S[j]){Rule r;r.b=a[3];for(int l=0;l<j;l++)r.a[l]=a[l];C.H[j].push_back(r);}mt19937 rng(777+j);shuffle(C.H[j].begin(),C.H[j].end(),rng);}return C;}
Mask cover(const vector<Rule>&H,const array<int,3>&x,int k){Mask C{};int n=0;for(auto h:H){int v=h.b;for(int i=0;i<k;i++)v^=M[h.a[i]][x[i]];C[v>>6]|=1ULL<<(v&63);if((++n&15)==0&&(C[0]&C[1]&C[2]&C[3])==UINT64_MAX)break;}return C;}
void dfs(const Chart&C,array<int,3>&x,int k,vector<array<int,3>>&wins){Mask mask=cover(C.H[k],x,k);for(int z=0;z<4;z++){uint64_t free=~mask[z];while(free){int bit=__builtin_ctzll(free);free&=free-1;x[k]=64*z+bit;if(k+1==C.n)wins.push_back(x);else dfs(C,x,k+1,wins);}}}
vector<array<int,3>> solve(const Chart&C){if(C.empty)return {};if(!C.n)return {array<int,3>{}};array<int,3>x{};vector<array<int,3>>wins;if(C.n<3){dfs(C,x,0,wins);return wins;}auto mask=cover(C.H[0],x,0);array<vector<array<int,3>>,256>parts;
#pragma omp parallel for schedule(dynamic)
for(int a=0;a<256;a++){if(mask[a>>6]>>(a&63)&1)continue;array<int,3>y{};y[0]=a;dfs(C,y,1,parts[a]);}for(auto&r:parts)wins.insert(wins.end(),r.begin(),r.end());return wins;}
int main(){cout<<"F16 decomposition check\n";census16();cout<<"F4 decomposition check\n";pencils();assert(reps.size()==6);auto B=spaces();for(auto f:reps){array<int,256>v{};for(int x=0;x<256;x++)v[x]=M[f[0]][P[2][x]]^M[f[1]][P[4][x]]^M[f[2]][P[6][x]];set<array<int,4>> S;for(auto u:B){auto [a,b,c]=u;int A=M[b][v[c]]^M[c][v[b]],D=M[a][v[c]]^M[c][v[a]],C=M[a][v[b]]^M[b][v[a]];array<int,4>h{};for(int j=0;j<4;j++)h[j]=M[A][P[2*j+1][a]]^M[D][P[2*j+1][b]]^M[C][P[2*j+1][c]];int i=0;while(i<4&&!h[i])i++;assert(i<4);int z=I[h[i]];for(auto& x:h)x=M[z][x];S.insert(h);}vector<array<int,4>>H(S.begin(),S.end());cout<<"pencil "<<f[0]<<","<<f[1]<<","<<f[2]<<" hyperplanes="<<H.size()<<endl;uint64_t count=0;for(int i=0;i<4;i++){auto w=solve(chart(H,i));count+=w.size();for(auto x:w){array<int,4> g{};g[i]=1;for(int j=i+1;j<4;j++)g[j]=x[j-i-1];cout<<"  g="<<g[0]<<","<<g[1]<<","<<g[2]<<","<<g[3]<<"\n";}}assert(count==(f==array<int,3>{0,0,1}?2:0));cout<<"survivors="<<count<<endl;}cout<<"PASS\n";}
