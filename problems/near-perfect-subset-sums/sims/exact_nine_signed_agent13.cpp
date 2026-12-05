// Exact moment recurrence for joint C_p x C_2 projections with balanced signs.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std; using I=__int128_t;
const int R=9,MAXP=150,MAXM=280;
int p,m,iv[MAXP],fac[MAXP],ipow[R+1][MAXP],LC[R+1][MAXP],P[MAXP],Q[MAXP],E[R+1][MAXP];
I C[MAXM+1][R+1]; vector<int> ns,bs;int64_t nodes=0,leaves=0,integer_lifts=0,exact_pass=0;
int mod(int64_t x){x%=p;if(x<0)x+=p;return x;}
int power(int x,int a){int r=1;for(;a;a>>=1,x=x*x%p)if(a&1)r=r*x%p;return r;}
void lift(int x,int rem,const vector<vector<int>>& opts){
 if(x==p){if(rem)return;integer_lifts++;
   // Exact signed r-subset counts by p-sum.
   vector<vector<I>>dp(R+1,vector<I>(p));dp[0][0]=1;
   for(int a=0;a<p;a++){vector<I>cf(R+1);for(int k=0;k<=R;k++)for(int j=0;j<=k;j++)cf[k]+=(j%2?-1:1)*C[bs[a]][j]*C[ns[a]-bs[a]][k-j];
    for(int k=R;k>=1;k--)for(int j=1;j<=min(ns[a],k);j++)if(cf[j])for(int y=0;y<p;y++)dp[k][(y+j*a)%p]+=dp[k-j][y]*cf[j];}
   for(I v:dp[R])if(v)return;
   exact_pass++;cout<<"joint pass:";for(int a:ns)cout<<" "<<a;cout<<" ;";for(int a:bs)cout<<" "<<a;cout<<"\n";return;
 }
 for(int b:opts[x])if(b<=rem){bs[x]=b;lift(x+1,rem-b,opts);}
}
void terminal(){leaves++;vector<int> w(p);w[0]=mod(-Q[p-1]*fac[p-1]);for(int x=1;x<p;x++){int z=0;for(int k=1;k<p;k++)z=mod(z-Q[k]*fac[k]*power(x,p-1-k));w[x]=z;}
 vector<vector<int>>opts(p);for(int x=0;x<p;x++){for(int b=0;b<=ns[x];b++)if(mod(ns[x]-2*b)==w[x])opts[x].push_back(b);if(opts[x].empty())return;}
 lift(0,m/2,opts);
}
void recur(int k){
 if(k==p){terminal();return;}
 nodes++;Q[k]=0;E[0][k]=0;
 // Base values at unknown Q_k=0. E[j][k] uses previously computed E[j-a][k].
 for(int j=1;j<=R;j++){int64_t z=0;for(int a=1;a<=j;a++){
   const int *M=(a%2?Q:P);int64_t zz=0;for(int l=0;l<=k;l++)zz+=(int64_t)ipow[a][l]*M[l]%p*E[j-a][k-l];
   z+=(a%2?1:-1)*zz;
 }E[j][k]=mod(z*iv[j]);}
 if(LC[R][k]==0&&E[R][k]!=0)return;
 int v=LC[R][k]?mod(-E[R][k]*iv[LC[R][k]]):0;
 int lo=v,hi=LC[R][k]?v:p-1;
 // Sign interchange lets the first nonzero signed moment lie in 1..(p-1)/2.
 bool allzero=true;for(int l=1;l<k;l++)if(Q[l]){allzero=false;break;}
 if(allzero)hi=min(hi,(p-1)/2);
 int base[R+1];for(int j=0;j<=R;j++)base[j]=E[j][k];
 for(int u=lo;u<=hi;u++){Q[k]=u;for(int j=1;j<=R;j++)E[j][k]=mod(base[j]+LC[j][k]*u);assert(E[R][k]==0);recur(k+1);}
}
void run(const vector<int>& n){ns=n;bs.resize(p);m=0;for(int a:n)m+=a;assert(m%2==0&&m<=MAXM);
 for(int k=0;k<p;k++){int64_t x=0;for(int a=0;a<p;a++)x+=(int64_t)n[a]*power(a,k);P[k]=mod(mod(x)*iv[fac[k]]);Q[k]=0;}
 for(int j=0;j<=R;j++)for(int k=0;k<p;k++)E[j][k]=0;
 E[0][0]=1;for(int j=2;j<=R;j+=2)E[j][0]=mod((j/2%2?-1:1)*(int64_t)(C[m/2][j/2]%p));
 for(int j=1;j<=R;j++)for(int k=1;k<p;k++){int z=0;for(int a=1;a<=j;a+=2)z=mod(z+power(a,k-1)*E[j-a][0]);LC[j][k]=z;}
 recur(1);
}
int main(int argc,char**argv){assert(argc==2);p=stoi(argv[1]);assert(p>R&&p<MAXP);for(int x=1;x<p;x++)iv[x]=power(x,p-2);fac[0]=1;for(int k=1;k<p;k++)fac[k]=fac[k-1]*k%p;
 for(int a=1;a<=R;a++)for(int k=0;k<p;k++)ipow[a][k]=power(a,k);
 C[0][0]=1;for(int n=1;n<=MAXM;n++){C[n][0]=1;for(int k=1;k<=R;k++)C[n][k]=C[n-1][k-1]+C[n-1][k];}
 vector<int> n(p);int patterns=0;while(cin>>n[0]){for(int j=1;j<p;j++)cin>>n[j];run(n);patterns++;}
 cout<<"p "<<p<<" patterns "<<patterns<<" nodes "<<nodes<<" moment_leaves "<<leaves<<" integer_lifts "<<integer_lifts<<" joint_pass "<<exact_pass<<endl;
}
