// Independent finite signed-moment reconstruction for central r=4,5,8,9,11.
// Output: r p, then p negative and p positive indexed multiplicities.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
using ll=long long;
using Poly=vector<int>;
int p,r,B,m;ll N;
int mod(ll x){int a=x%p;return a<0?a+p:a;}
int powm(int x,int k){int a=1;for(;k;k/=2,x=mod(ll(x)*x))if(k&1)a=mod(ll(a)*x);return a;}
ll choose(int n,int k){ll a=1;for(int i=1;i<=k;i++)a=a*(n-i+1)/i;return a;}
Poly mult(const Poly&a,const Poly&b){Poly c(r+1);for(int i=0;i<=r;i++)for(int j=0;j+i<=r;j++)c[i+j]=mod(c[i+j]+a[i]*b[j]);return c;}
void add(Poly&a,const Poly&b,int c){for(int i=0;i<=r;i++)a[i]=mod(a[i]+c*b[i]);}
Poly factor(int np,int nm,int sig){Poly a(r+1);a[0]=1;for(int i=0;i<np+nm;i++)for(int k=r;k>0;k--)a[k]=mod(a[k]+(i<np?1:sig)*a[k-1]);return a;}
vector<int> neg,pos,M,P;
vector<Poly> F[2],H[2];
ll classes,leaves,lifts,exact;
vector<int> canon(const vector<int>& a){vector<int> best=a;for(int u=2;u<p;u++){vector<int>b(p);for(int x=0;x<p;x++)b[x*u%p]=a[x];best=min(best,b);}return best;}
bool uniform(){int d=2*p;vector<vector<ll>> a(r+1,vector<ll>(d));a[0][0]=1;
 for(int x=0;x<p;x++)for(int s=0;s<2;s++){
  int z=x+p*((x%2)^s),n=(s?neg[x]:pos[x]);for(int i=0;i<n;i++)for(int k=r;k>0;k--)for(int y=0;y<d;y++)a[k][(y+z)%d]+=a[k-1][y];
 }
 for(ll x:a[r])if(x!=N/d)return false;
 return true;
}
void emit(){lifts++;if(!uniform())return;exact++;cout<<r<<' '<<p;for(int x:neg)cout<<' '<<x;for(int x:pos)cout<<' '<<x;cout<<'\n';}
void lift(int x,int left){if(!left){emit();return;}for(int i=x;i<p;i++){pos[i]+=p;lift(i,left-1);pos[i]-=p;}}
void finish(){leaves++;pos.assign(p,0);int count=0;for(int x=0;x<p;x++){int z=m-B;for(int k=0;k<p;k++)z=mod(z-powm(x,p-1-k)*P[k]);pos[x]=z;count+=z;}if(count<=m-B&&(m-B-count)%p==0)lift(0,(m-B-count)/p);}
// Raw derivative recurrence; compute each sign independently, then intersect
// the two scalar equations in the new positive moment P_k.
void solve(int k){if(k==p){finish();return;}
 Poly base[2],lin[2],hm[2],hp[2];int rhs[2],coef[2];
 for(int s=0;s<2;s++){
  base[s]=Poly(r+1);hm[s]=Poly(r+1);hp[s]=Poly(r+1);
  for(int l=1;l<k;l++)add(base[s],mult(F[s][k-l],H[s][l]),mod(choose(k-1,l-1)));
  for(int a=1;a<=r;a++){int v=powm(a,k-1);if(a%2==0)v=mod(-v);hp[s][a]=v;hm[s][a]=mod(v*M[k]*(s&&a%2?-1:1));}
  add(base[s],mult(F[s][0],hm[s]),1);lin[s]=mult(F[s][0],hp[s]);
  int target=(!s&&k==p-1)?mod(-N/p):0;
  rhs[s]=mod(target-base[s][r]);coef[s]=lin[s][r];
 }
 for(int x=0;x<p;x++)if(mod(coef[0]*x)==rhs[0]&&mod(coef[1]*x)==rhs[1]){
  P[k]=x;for(int s=0;s<2;s++){F[s][k]=base[s];add(F[s][k],lin[s],x);H[s][k]=hm[s];add(H[s][k],hp[s],x);}solve(k+1);
 }
}
void process(){if(neg!=canon(neg))return;classes++;M.assign(p,0);P.assign(p,0);P[0]=m-B;
 for(int k=0;k<p;k++)for(int x=0;x<p;x++)M[k]=mod(M[k]+neg[x]*powm(x,k));
 assert(M[1]==0);for(int s=0;s<2;s++){F[s]=vector<Poly>(p,Poly(r+1));H[s]=F[s];F[s][0]=factor(m-B,B,s?-1:1);}assert(F[0][0][r]==0&&F[1][0][r]==0);solve(1);
}
void enumerate(int x,int rem,int moment){if(x==p-1){neg[x]=rem;if(mod(moment+x*rem)==0)process();return;}for(int n=0;n<=rem;n++){neg[x]=n;enumerate(x+1,rem-n,mod(moment+x*n));}}
int main(){for(auto [rr,pp]:vector<pair<int,int>>{{4,7},{5,7},{8,13},{9,17},{11,19}}){r=rr;p=pp;m=2*r;N=choose(m,r);int q=1;while(N%(2*q)==0)q*=2;assert(N%p==0&&N%(p*p)!=0);int J=0;while(choose(m-J,r-J)%2==0)J++;assert(J==q-1);for(B=q-1;B<=r;B+=q){classes=leaves=lifts=exact=0;neg.assign(p,0);enumerate(0,B,0);cerr<<r<<' '<<p<<' '<<B<<" classes "<<classes<<" leaves "<<leaves<<" lifts "<<lifts<<" exact "<<exact<<'\n';}}}
