#include <bits/stdc++.h>
using namespace std; using u64=unsigned long long; using u128=__uint128_t; using i128=__int128_t;
struct Stats {u128 num,den; int m;};
Stats calc(int n, vector<unsigned>& pred, int x){
 int N=1<<n,F=N-1; vector<u64>A(N),B(N); vector<unsigned char>I(N); A[0]=1;I[0]=1;
 for(int s=0;s<N;s++) if(I[s]) for(int v=0;v<n;v++){int bit=1<<v;if(!(s&bit)&&!(pred[v]&~(unsigned)s)){int t=s|bit;I[t]=1;A[t]+=A[s];}}
 B[F]=1; for(int s=F-1;s>=0;s--) if(I[s]) for(int v=0;v<n;v++){int bit=1<<v;if(!(s&bit)&&!(pred[v]&~(unsigned)s))B[s]+=B[s|bit];}
 u64 e=A[F],s1=0,s2=0,w2=0;
 for(int s=0;s<N;s++) if(I[s]&&!(s&(1<<x))&&!(pred[x]&~(unsigned)s)){
  int k=__builtin_popcount((unsigned)s)+1;u64 c=A[s]*B[s|(1<<x)];s1+=k*c;s2+=u64(k)*k*c;w2+=A[s]*B[s];
 }
 unsigned succ=0;for(int v=0;v<n;v++)if(pred[v]&(1u<<x))succ|=1u<<v;
 int m=1+__builtin_popcount(pred[x])+__builtin_popcount(succ);
 return {u128(e)*s2-u128(s1)*s1,u128(2)*w2*e,m};
}
vector<unsigned> sample(int n,mt19937_64&rng){vector<int>p(n);iota(p.begin(),p.end(),0);shuffle(p.begin(),p.end(),rng);vector<unsigned>pr(n);double ps[]={.08,.12,.18,.25,.35,.45,.55,.65,.75,.85};double q=ps[rng()%10];uniform_real_distribution<double>d(0,1);for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(d(rng)<q)pr[p[j]]|=1u<<p[i];for(int k=0;k<n;k++)for(int v=0;v<n;v++)if(pr[v]&(1u<<k))pr[v]|=pr[k];return pr;}
int comp(int n,vector<unsigned>&p,int x){vector<unsigned>a(n);for(int v=0;v<n;v++)for(int u=0;u<n;u++)if(p[v]&(1u<<u)){a[v]|=1u<<u;a[u]|=1u<<v;}unsigned seen=1u<<x,fr=seen;while(fr){int v=__builtin_ctz(fr);fr&=fr-1;unsigned nw=a[v]&~seen;seen|=nw;fr|=nw;}return __builtin_popcount(seen);}
int main(){mt19937_64 rng(520215);for(int n:{10,11,12,13}){int tested=0;long double best=0;vector<unsigned>bestp;int bestx=0,bestm=0,bestq=0;for(int it=0;it<30000;it++){auto p=sample(n,rng);int x=rng()%n;auto s=calc(n,p,x);int t=n-s.m;if(t<3||comp(n,p,x)!=n)continue;int q=max(1,s.m-2);if(!(q&1))q--;if(q<1)q=1;i128 lhs=i128(8)*(q+2)*s.num,rhs=i128(q+1)*(n-q)*s.den;if(lhs>rhs){cout<<"COUNTER n="<<n<<" it="<<it<<" x="<<x<<" m="<<s.m<<" q="<<q<<" pred=";for(auto v:p)cout<<v<<",";cout<<"\n";return 0;}long double rat=(long double)lhs/(long double)rhs;if(rat>best){best=rat;bestp=p;bestx=x;bestm=s.m;bestq=q;}tested++;}cout<<"n="<<n<<" tested="<<tested<<" best="<<setprecision(12)<<best<<" m="<<bestm<<" q="<<bestq<<" x="<<bestx<<" pred=";for(auto v:bestp)cout<<v<<",";cout<<"\n";}}
