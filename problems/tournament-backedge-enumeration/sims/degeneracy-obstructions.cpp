// Exact canonical enumeration of minimal non-k-in-degenerate tournaments, k=0,1,2.
// See im-results/degeneracy-obstructions-agent42.md for the completeness proof.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std; using M=uint64_t;
struct Rep{int n; M mask; vector<int>d; vector<vector<int>> aut; bool a[8][8]{};};
vector<Rep> reps(int n){M lim=M(1)<<(n*(n-1)/2);vector<bool>seen(lim);vector<Rep>out;for(M mask=0;mask<lim;mask++)if(!seen[mask]){Rep r{};r.n=n;r.mask=mask;r.d.assign(n,0);int k=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++,k++){r.a[j][i]=(mask>>k)&1;r.a[i][j]=!r.a[j][i];r.d[i]+=r.a[j][i];r.d[j]+=r.a[i][j];}vector<int>p(n);iota(p.begin(),p.end(),0);do{M z=0;int b=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++,b++)z|=M(r.a[p[j]][p[i]])<<b;seen[z]=1;if(z==mask)r.aut.push_back(p);}while(next_permutation(p.begin(),p.end()));out.push_back(move(r));}return out;}
struct Test{int k,s,u,n;const Rep&A;const Rep&B;int rows[16]{};bool a[16][16]{};int d[16]{};int seed=-1;long long feasible=0,critical=0,canonical=0;Test(int k_,const Rep&A_,const Rep&B_):k(k_),s(A_.n),u(B_.n),n(s+u),A(A_),B(B_){for(int i=0;i<s;i++)for(int j=0;j<s;j++)a[i][j]=A.a[i][j];for(int i=0;i<u;i++)for(int j=0;j<u;j++)a[s+i][s+j]=B.a[i][j];for(int i=0;i<s;i++){d[i]=k+1;bool seen[16]={};seen[i]=1;for(int rep=0;rep<s;rep++)for(int x=0;x<s;x++)if(seen[x])for(int y=0;y<s;y++)if(a[x][y])seen[y]=1;int total=0;for(int x=0;x<s;x++)total+=seen[x];if(seed<0||total<reach(seed))seed=i;}}
int reach(int i){bool seen[16]={};seen[i]=1;for(int rep=0;rep<s;rep++)for(int x=0;x<s;x++)if(seen[x])for(int y=0;y<s;y++)if(a[x][y])seen[y]=1;int total=0;for(int x=0;x<s;x++)total+=seen[x];return total;}
bool peel(int v){int e[16];copy(d,d+n,e);bool removed[16]={};int q[16],st=0,en=0;q[en++]=v;removed[v]=1;while(st<en){int x=q[st++];for(int y=0;y<n;y++)if(!removed[y]&&a[x][y]&&--e[y]<=k){removed[y]=1;q[en++]=y;}}return en==n;}
void rec(int i){if(i<s){int r=k+1-A.d[i];for(int z=0;z<(1<<u);z++)if(__builtin_popcount((unsigned)z)==r){for(int j=0;j<u;j++)if(z>>j&1)rows[j]|=1<<i;rec(i+1);for(int j=0;j<u;j++)rows[j]&=~(1<<i);}return;}
for(int j=0;j<u;j++){if(!rows[j])return;d[s+j]=B.d[j]+s-__builtin_popcount((unsigned)rows[j]);if(d[s+j]<k+2)return;for(int i=0;i<s;i++){a[s+j][i]=(rows[j]>>i)&1;a[i][s+j]=!a[s+j][i];}}feasible++;bool yes=peel(seed);
bool all=true;for(int i=0;i<n;i++)all &= peel(i);assert(all==yes);
unsigned in[16]={};for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(a[j][i])in[i]|=1u<<j;bool brute=true;for(unsigned mask=1;mask<(1u<<n)-1&&brute;mask++){bool core=true;for(int i=0;i<n;i++)if((mask>>i&1)&&__builtin_popcount(mask&in[i])<=k){core=false;break;}if(core)brute=false;}assert(brute==yes);
if(!yes)return;critical++;M z=0;for(int j=0;j<u;j++)z|=M(rows[j])<<(s*j);for(auto &p:A.aut)for(auto &q:B.aut){M w=0;for(int j=0;j<u;j++)for(int i=0;i<s;i++)if(rows[q[j]]>>p[i]&1)w|=M(1)<<(s*j+i);if(w<z)return;}canonical++;cout<<n<<","<<s<<","<<A.mask<<","<<B.mask<<","<<z<<"\n";
}};
int main(int argc,char**argv){int k=argc>1?atoi(argv[1]):2;assert(k>=0&&k<=2);vector<vector<Rep>>R(2*k+4);for(int n=0;n<(int)R.size();n++){R[n]=reps(n);cerr<<"iso "<<n<<" = "<<R[n].size()<<"\n";}cout<<"n,s,S_mask,U_mask,cross_mask\n";for(int n=2*k+3;n<=(k+2)*(k+3)/2;n++){long long total=0;for(int s=3;s<=min(2*k+3,n);s++){int u=n-s,capacity=(k+1)*s-s*(s-1)/2;if(u>capacity||u>=R.size())continue;long long feas=0,crit=0,canon=0;for(auto&A:R[s]){bool good=true;for(int d:A.d)if(d>k+1||d==s-1||k+1-d>u)good=false;if(!good)continue;for(auto&B:R[u]){Test t(k,A,B);t.rec(0);feas+=t.feasible;crit+=t.critical;canon+=t.canonical;}}if(feas||crit||canon)cerr<<"n="<<n<<" s="<<s<<" feasible="<<feas<<" critical="<<crit<<" canonical="<<canon<<"\n";total+=canon;}cerr<<"TOTAL n="<<n<<" count="<<total<<"\n";}}
