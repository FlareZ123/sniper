#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <functional>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
constexpr int p=17,inf=17;
using Mask=uint32_t;
using E=array<uint8_t,18>;
using Perm=array<uint8_t,18>;
int mod(int x){ x%=17;return x<0?x+17:x; }
int inv[17];
vector<Perm> perms;
Mask permute(Mask m,const Perm&pi){Mask o=0;while(m){int i=__builtin_ctz(m);m&=m-1;o|=1u<<pi[i];}return o;}
E permute(const E &e,const Perm &pi){E o{};for(int i=0;i<18;i++)o[pi[i]]=e[i];return o;}
void prep(){for(int i=1;i<17;i++)for(int j=1;j<17;j++)if(i*j%17==1)inv[i]=j;
for(int a=0;a<17;a++)for(int b=0;b<17;b++)for(int c=0;c<17;c++)for(int d=0;d<17;d++){
 if(mod(a*d-b*c)==0)continue;int f=a?a:b?b:c?c:d;if(f!=1)continue;
 Perm pi{};for(int t=0;t<18;t++){int n=t==17?a:mod(a*t+b),s=t==17?c:mod(c*t+d);pi[t]=s?mod(n*inv[s]):17;}perms.push_back(pi);
}assert(perms.size()==4896);}
// All heights are B*x for n x d matrix B (first 2 zero, next 3 eliminated).
// Homogeneous quadrics Q0,Q1 in x from weighted second moments. Enumerate
// projective prefixes and solve the first nonzero quadratic in final variable.
struct Check {
 int n,d;vector<int> t,w;int B[18][11]{},Q[2][11][11]{};int x[11]{},z[18]{};
 uint64_t prefixes=0,survivors=0;int status=0;int cap;
 Check(const E&e,int cap_):cap(cap_){assert(e[17]>0);for(int a=0;a<17;a++)if(e[a]==0){t.push_back(a);int b=1;for(int r=0;r<17;r++)for(int k=0;k<e[r];k++)b=mod(b*(a-r));assert(b);w.push_back(b);}n=t.size();d=n-5;assert(d>0);
 // Solve 3 first-moment equations for heights at E[2..4]. Lagrange
 // polynomials ell_i evaluated on t[j] isolate unknown w_i z_i.
 for(int j=0;j<d;j++){B[j+5][j]=1;for(int i=2;i<=4;i++){
 int l=1;for(int k=2;k<=4;k++)if(k!=i)l=mod(l*(t[j+5]-t[k])*inv[mod(t[i]-t[k])]);
 B[i][j]=mod(-w[j+5]*l*inv[w[i]]);
 }}
 for(int j=0;j<d;j++)for(int k=j;k<d;k++)for(int a=0;a<2;a++){
 int s=0;for(int i=0;i<n;i++)s+=w[i]*(a?t[i]:1)*B[i][j]*B[i][k]; Q[a][j][k]=mod((j==k?1:2)*s);
 }
 }
 bool actual(){int s=0;for(int i=0;i<n;i++){int v=0;for(int j=0;j<d;j++)v+=B[i][j]*x[j];z[i]=mod(v);s+=w[i]*z[i]*z[i]*z[i];}if(mod(s))return false;
 // Check all lines by anchored slopes. Vertical lines have one site.
 for(int i=0;i<n;i++){int cnt[17]{};for(int j=i+1;j<n;j++){int a=mod((z[j]-z[i])*inv[mod(t[j]-t[i])]);if(++cnt[a]>=cap)return false;}}
 return true;}
 bool last(){prefixes++;int A[2]={},C[2]={},D[2]={};for(int a=0;a<2;a++){A[a]=Q[a][d-1][d-1];int c=0,b=0;for(int j=0;j<d-1;j++){b+=Q[a][j][d-1]*x[j];for(int k=j;k<d-1;k++)c+=Q[a][j][k]*x[j]*x[k];}C[a]=mod(c);D[a]=mod(b);}for(int j=0;j<17;j++){if(mod(A[0]*j*j+D[0]*j+C[0])||mod(A[1]*j*j+D[1]*j+C[1]))continue; x[d-1]=j;survivors++;if(actual())return true;}return false;}
 bool dfs(int j,bool chosen){if(j==d-1){if(chosen)return last();x[j]=1;prefixes++;if(Q[0][j][j]||Q[1][j][j])return false;survivors++;return actual();}if(!chosen){x[j]=0;if(dfs(j+1,false))return true;x[j]=1;return dfs(j+1,true);}for(int k=0;k<17;k++){x[j]=k;if(dfs(j+1,true))return true;}return false;}
 bool run(){return dfs(0,false);}
};
// Representatives of root support orbits containing infinity. For each support,
// multiplicities modulo its stabilizer. Projectivities transport the relation.
int main(int argc,char**argv){prep();int cmin=argc>1?atoi(argv[1]):8,cmax=argc>2?atoi(argv[2]):11;int cap=argc>3?atoi(argv[3]):6;for(int c=cmin;c<=cmax;c++){
 vector<char> seen(1<<18);uint64_t ns=0,ne=0,yes=0,no=0,pr=0,sv=0; auto start=chrono::steady_clock::now();
 for(Mask m=(1<<17);m<(1<<18);m++)if(__builtin_popcount(m)==c&&!seen[m]){
  ns++;vector<Perm> stab;for(auto &pi:perms){Mask mm=permute(m,pi);seen[mm]=1;if(mm==m)stab.push_back(pi);}vector<int> r;for(int i=0;i<18;i++)if(m>>i&1)r.push_back(i);E e{};
  function<void(int,int)> rec=[&](int j,int sum){if(j==c){if(sum)return;for(auto &pi:stab)if(permute(e,pi)<e)return;ne++;Check f(e,cap);bool ok=f.run();pr+=f.prefixes;sv+=f.survivors;(ok?yes:no)++;if(ok){for(int i=0;i<18;i++)cout<<int(e[i])<<(i==17?'\n':' ');}return;}for(int k=1;k<=cap-1;k++)if(sum-k>=c-j-1&&sum-k<=(cap-1)*(c-j-1)){e[r[j]]=k;rec(j+1,sum-k);}e[r[j]]=0;};rec(0,13);
 }
 cerr<<"c="<<c<<" support="<<ns<<" profiles="<<ne<<" yes="<<yes<<" no="<<no<<" prefixes="<<pr<<" quadratic="<<sv<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<'\n';
 }}
