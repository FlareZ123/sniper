#include <bits/stdc++.h>
using namespace std; using ll=long long; using I=__int128_t;
long long tested=0, checks=0; double maxratio=0; vector<int> maxp; int maxx=-1;
void check(const vector<int>&p){int n=p.size(),N=1<<n,full=N-1; vector<int> succ(n);for(int j=0;j<n;j++)for(int i=0;i<j;i++)if(p[j]>>i&1)succ[i]|=1<<j;
 vector<ll> F(N),B(N);F[0]=1;B[full]=1;
 for(int s=0;s<N;s++)if(F[s])for(int j=0;j<n;j++)if(!(s>>j&1)&&!(p[j]&~s))F[s|1<<j]+=F[s];
 for(int s=full-1;s>=0;s--)if(F[s])for(int j=0;j<n;j++)if(!(s>>j&1)&&!(p[j]&~s))B[s]+=B[s|1<<j];
 ll E=F[full]; vector<ll>S(n),S2(n),W(n);for(int x=0;x<n;x++)if(!succ[x])W[x]=(n+1)*E;
 for(int s=0;s<N;s++)if(F[s]){int k=__builtin_popcount((unsigned)s)+1;for(int j=0;j<n;j++)if(!(s>>j&1)&&!(p[j]&~s)){int z=s|1<<j;ll w=F[s]*B[z];S[j]+=w*k;S2[j]+=w*k*k;
 for(int x=0;x<n;x++){if((p[x]>>j&1)&&!(p[x]&~z))W[x]-=w*k;if((succ[x]>>j&1)&&!(succ[x]&s))W[x]+=w*k;}}}
 tested++;for(int x=0;x<n;x++){I v=(I)S2[x]*E-(I)S[x]*S[x];I L=v*(2*(n+1)*E+W[x]);I R=(I)(W[x]-2*E)*S[x]*((n+1)*E-S[x]);checks++;
 if(L>R){cerr<<"COUNTEREXAMPLE n="<<n<<" E="<<E<<" x="<<x<<" S="<<S[x]<<" S2="<<S2[x]<<" W="<<W[x]<<" pred=";for(int a:p)cerr<<a<<",";cerr<<"\n";exit(1);} if(R>0){double rat=(long double)L/(long double)R;if(rat>maxratio){maxratio=rat;maxp=p;maxx=x;}}}
}
void rec(vector<int>&p,int n){int j=p.size();if(j==n){check(p);return;}for(int m=0;m<(1<<j);m++){bool ok=1;for(int i=0;i<j;i++)if((m>>i&1)&&(p[i]&~m)){ok=0;break;}if(ok){p.push_back(m);rec(p,n);p.pop_back();}}}
int main(int argc,char**argv){int n=argc>1?atoi(argv[1]):7;int reps=argc>2?atoi(argv[2]):0;if(n<1||n>14||reps<0)return 2;vector<int> p;if(!reps)rec(p,n);else{mt19937_64 gen(123456);for(int t=0;t<reps;t++){p.assign(n,0);double rho=0.01+0.98*generate_canonical<double,53>(gen);for(int j=0;j<n;j++)for(int i=0;i<j;i++)if(generate_canonical<double,53>(gen)<rho)p[j]|=(1<<i)|p[i];check(p);}}
 cout<<"tested="<<tested<<" checks="<<checks<<" max ratio="<<setprecision(16)<<maxratio<<" max x="<<maxx<<" pred=";for(int a:maxp)cout<<a<<",";cout<<"\n";
}
