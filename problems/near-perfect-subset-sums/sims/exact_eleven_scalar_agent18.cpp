#include <bits/stdc++.h>
using namespace std;
constexpr int M=22,R=11,P=64601; int Q,W; long long tested=0,modpass=0,expass=0;set<vector<int>> good;
using Poly=array<int,R+1>;
int pw(int a,int k){int b=1;while(k){if(k&1)b=(long long)b*a%P;a=(long long)a*a%P;k>>=1;}return b;}
long long C[23][12];int powers[32];Poly factor[32][23];
vector<int> canon(const vector<int>&v){vector<int>w(Q),b=v;for(int a=1;a<Q;a++)if(gcd(a,Q)==1)for(int t=0;t<Q;t++){for(int x=0;x<Q;x++)w[(a*x+t)%Q]=v[x];b=min(b,w);}return b;}
Poly mult(const Poly&a,int x){Poly b=a;for(int k=R;k>=1;k--)b[k]=(b[k]+(long long)x*b[k-1])%P;return b;}
bool uniform(const vector<int>&v){long long dp[R+1][32]{};dp[0][0]=1;for(int x=0;x<Q;x++)for(int k=R;k>=1;k--)for(int a=1;a<=min(k,v[x]);a++)for(int s=0;s<Q;s++)dp[k][(s+a*x)%Q]+=C[v[x]][a]*dp[k-a][s];for(int s=0;s<Q;s++)if(dp[R][s]!=C[M][R]/Q)return false;return true;}
void test(vector<int>&v,const Poly&a,int x,int n){tested++;long long k=0;for(int j=0;j<=min(n,R);j++)k+=(long long)a[R-j]*factor[x][n][j];if(k%P)return;modpass++;if(uniform(v)){expass++;good.insert(canon(v));}}
int main(int argc,char**argv){assert(argc==2);Q=atoi(argv[1]);assert(Q==19&&(P-1)%Q==0&&Q<=32);for(int d=2;d*d<=P;d++)assert(P%d);for(int n=0;n<=M;n++){C[n][0]=1;for(int k=1;k<=R;k++)C[n][k]=(n==0?0:C[n-1][k-1]+C[n-1][k]);}assert(C[M][R]%Q==0);for(int a=2;a<P;a++){W=pw(a,(P-1)/Q);if(pw(W,Q)!=1)continue;bool ok=1;for(int d=1;d<Q;d++)if(Q%d==0&&pw(W,d)==1)ok=0;if(ok)break;}assert(W!=1&&pw(W,Q)==1);for(int x=0;x<Q;x++){powers[x]=pw(W,x);for(int n=0;n<=M;n++){factor[x][n][0]=1;for(int k=1;k<=R;k++)factor[x][n][k]=C[n][k]%P*(long long)pw(powers[x],k)%P;}}
 vector<int> v(Q);
 // prime Q>R, normalize minimum to 0 and maximum to 1, factor full copies
 assert(Q>R);for(int lo=0;lo<=M/Q;lo++)for(int hi=lo+1;hi<=M-(Q-1)*lo;hi++){int h=hi-lo,rem=M-Q*lo-h;if(rem<0||rem>(Q-2)*h)continue;v[0]=lo;v[1]=hi;Poly a=factor[1][h];function<void(int,int,Poly)> rec=[&](int x,int n,Poly a){if(x==Q-1){if(n<0||n>h)return;v[x]=lo+n;test(v,a,x,n);return;}int low=max(0,n-(Q-1-x)*h),high=min(h,n);Poly b=a;for(int k=0;k<low;k++)b=mult(b,powers[x]);for(int k=low;k<=high;k++){v[x]=lo+k;rec(x+1,n-k,b);b=mult(b,powers[x]);}};rec(2,rem,a);}
 cerr<<"q="<<Q<<" tested="<<tested<<" modpass="<<modpass<<" uniform="<<expass<<" orbits="<<good.size()<<"\n";assert(tested==3794957654LL&&modpass==59060&&expass==154&&good.size()==6);for(auto v:good){for(auto x:v)cout<<x<<' ';cout<<'\n';}}
