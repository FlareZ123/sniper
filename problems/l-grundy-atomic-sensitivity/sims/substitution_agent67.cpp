// g++ -O3 -std=c++17 substitution_agent67.cpp -o check && ./check
#include <bits/stdc++.h>
using namespace std; using U=uint32_t;using G=vector<U>;
int pc(U x){return __builtin_popcount(x);}int ct(U x){return __builtin_ctz(x);}
int gamma(const G& N){int n=N.size();U A=(1u<<n)-1;vector<U> cov(A+1);vector<bool> dp(A+1);dp[0]=1;int best=0;for(U S=0;S<=A;S++){if(S){U x=S&-S;cov[S]=cov[S^x]|N[ct(x)];}if(!dp[S])continue;best=max(best,pc(S));for(U Q=A^S;Q;Q&=Q-1){U x=Q&-Q;if((N[ct(x)]|x)&~cov[S])dp[S|x]=true;}}return best;}
G makeG(int n,U m){G G0(n);int b=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++,b++)if(m>>b&1){G0[i]|=1u<<j;G0[j]|=1u<<i;}return G0;}
bool iso(const G& G0){return find(G0.begin(),G0.end(),0)!=G0.end();}
G subst(const G&B,const vector<G>&H){int n=B.size();vector<int> o(n+1);for(int i=0;i<n;i++)o[i+1]=o[i]+H[i].size();assert(o[n]<=20);G R(o[n]);for(int i=0;i<n;i++)for(int x=0;x<(int)H[i].size();x++){U &M=R[o[i]+x];M=H[i][x]<<o[i];for(int j=0;j<n;j++)if(B[i]>>j&1)M|=((1u<<H[j].size())-1)<<o[j];}return R;}
int formula(const G&B,const vector<G>&H){int n=B.size();U A=(1u<<n)-1,K=0;vector<int>L(n);for(int i=0;i<n;i++){L[i]=gamma(H[i]);if(!iso(H[i]))K|=1u<<i;}vector<U> open(A+1);vector<int>dp(A+1,-1);dp[0]=0;int best=0;for(U S=0;S<=A;S++){if(S){U x=S&-S;open[S]=open[S^x]|B[ct(x)];}if(dp[S]<0)continue;best=max(best,dp[S]);U cov=open[S]|(S&K);for(U Q=A^S;Q;Q&=Q-1){U x=Q&-Q;int i=ct(x);if((B[i]|x)&~cov)dp[S|x]=max(dp[S|x],dp[S]+((open[S]&x)?1:L[i]));}}return best;}
int main(){vector<G>mods;for(int n=1;n<=3;n++)for(U m=0;m<(1u<<(n*(n-1)/2));m++)mods.push_back(makeG(n,m));long long exhaust=0,randoms=0,joins=0;
for(int n=1;n<=4;n++){int q=n<=3?mods.size():3;int p=1;for(int i=0;i<n;i++)p*=q;for(U m=0;m<(1u<<(n*(n-1)/2));m++){G B=makeG(n,m);for(int k=0;k<p;k++){int t=k;vector<G>H;for(int i=0;i<n;i++){H.push_back(mods[t%q]);t/=q;}assert(gamma(subst(B,H))==formula(B,H));exhaust++;if(n==2&&m==1){assert(gamma(subst(B,H))==max(gamma(H[0])+int(iso(H[0])),gamma(H[1])+int(iso(H[1]))));joins++;}}}}
mt19937_64 rng(67);for(int t=0;t<5000;t++){int n=1+rng()%6;G B=makeG(n,rng());vector<G>H;int N=0;for(int i=0;i<n;i++){int a=1+rng()%4;if(N+a+(n-i-1)>16)a=1;H.push_back(makeG(a,rng()));N+=a;}assert(gamma(subst(B,H))==formula(B,H));randoms++;}
cout<<"exhaustive="<<exhaust<<" random="<<randoms<<" join_pairs="<<joins<<" PASS\n";
}
