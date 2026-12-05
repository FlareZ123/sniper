// Exhaustive independent L-sequence DP / ZTD closure comparison and sensitivity checks.
// g++ -O3 -std=c++17 atomic_sensitivity_agent67.cpp -o check && ./check
#include <cassert>
#include <iostream>
#include <vector>
#include <cstdint>
using namespace std; using U=uint32_t; using G=vector<U>;
int pc(U x){return __builtin_popcount(x);} int ct(U x){return __builtin_ctz(x);}
int gamma(const G& N){int n=N.size();U A=(1u<<n)-1;vector<U> cov(A+1);vector<bool> dp(A+1);dp[0]=true;int best=0;for(U S=0;S<=A;S++){if(S){U x=S&-S;cov[S]=cov[S^x]|N[ct(x)];}if(!dp[S])continue;best=max(best,pc(S));for(U Q=A^S;Q;Q&=Q-1){U x=Q&-Q;if((N[ct(x)]|x)&~cov[S])dp[S|x]=true;}}return best;}
int ztd(const G& N){int n=N.size();U A=(1u<<n)-1;int best=n;for(U S=0;S<=A;S++){if(pc(S)>=best)continue;U W=A^S;while(W){U old=W;for(int i=0;i<n;i++){U T=N[i]&W;if(!T)W&=~(1u<<i);else if(!(T&(T-1)))W^=T;}if(W==old)break;}if(!W)best=pc(S);}return best;}
G delE(G N,int i,int j){N[i]^=1u<<j;N[j]^=1u<<i;return N;}
G delV(const G& N,int i){G M;U mask=(1u<<i)-1;for(int j=0;j<(int)N.size();j++)if(i!=j)M.push_back((N[j]&mask)|((N[j]>>(i+1))<<i));return M;}
bool con(const G& N){if(N.empty())return true;U W=1,old=0;while(old!=W){old=W;for(U S=W;S;S&=S-1)W|=N[ct(S)];}return W==(1u<<N.size())-1;}
int main(){long long graphs=0,edges=0,verts=0;int bicon=0;for(int n=0;n<=6;n++){int m=n*(n-1)/2;vector<int> D(1u<<m);for(U x=0;x<D.size();x++){G N(n);int b=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++,b++)if((x>>b)&1){N[i]|=1u<<j;N[j]|=1u<<i;}D[x]=gamma(N);assert(D[x]==n-ztd(N));graphs++;}for(U x=0;x<D.size();x++){for(U s=x;s;s&=s-1){U y=x^(s&-s);assert(abs(D[x]-D[y])<=1);edges++;}G N(n);int b=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++,b++)if((x>>b)&1){N[i]|=1u<<j;N[j]|=1u<<i;}for(int i=0;i<n;i++){int d=gamma(delV(N,i))-D[x];assert(d>=-2&&d<=0);verts++;}if(n>=3&&con(N)){bool ok=true;int E=0,V=0;for(int i=0;i<n;i++){auto M=delV(N,i);if(!con(M))ok=false;V|=1<<(gamma(M)-D[x]+2);for(int j=i+1;j<n;j++)if(N[i]>>j&1)E|=1<<(gamma(delE(N,i,j))-D[x]+1);}if(ok&&E==7&&V==7)bicon++;}}}
G K{30,13,11,7,1};assert(gamma(K)==4);assert(gamma(delE(K,0,4))==3);assert(gamma(delE(K,1,2))==5);assert(gamma(delE(K,0,1))==4);assert(gamma(delV(K,4))==2);assert(gamma(delV(K,1))==4);assert(gamma(delV(K,0))==3);
G H{98,97,72,84,104,83,63};assert(gamma(H)==6);assert(gamma(delE(H,0,1))==6);assert(gamma(delE(H,2,3))==7);assert(gamma(delE(H,4,5))==5);assert(gamma(delV(H,0))==5);assert(gamma(delV(H,3))==6);assert(gamma(delV(H,4))==4);for(int i=0;i<7;i++){assert(con(delV(H,i)));for(int j=i+1;j<7;j++)if(H[i]>>j&1)assert(con(delE(H,i,j)));}cout<<"graphs="<<graphs<<" edge_deletions="<<edges<<" vertex_deletions="<<verts<<" biconnected_joint_witnesses_le6="<<bicon<<"; K4+leaf and 7-vertex witness verified\n";}
