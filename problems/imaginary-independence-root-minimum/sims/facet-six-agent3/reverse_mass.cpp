#include <bits/stdc++.h>
using namespace std;using ll=long long;using i128=__int128_t;
ll C[40][40],T[40],U[40][6];int n,r,capA,capB;ll nodes=0,leaves=0,valid=0;ll failKK=0,failBound=0,failCost=0;ll c[40],a[40],low[6];ll best=LLONG_MAX;vector<ll> bestc; i128 hr[40][2][40];bool usehull=false;
i128 flo128(i128 x,i128 y){assert(y>0);return x/y-(x%y<0);}
i128 ceil128(i128 x,i128 y){return -flo128(-x,y);}
i128 read128(){string s;cin>>s;assert(!s.empty());i128 v=0;bool neg=s[0]=='-';for(int i=neg;i<(int)s.size();i++){assert(isdigit(s[i]));v=10*v+s[i]-'0';}return neg?-v:v;}
ll shadow(ll x,int k){if(!x)return 0;ll ans=0;int b=n;for(int j=k;j>=1&&x;j--){while(b>=j&&C[b][j]>x)b--;if(b<j)return LLONG_MAX/4;ans+=C[b][j-1];x-=C[b][j];b--;}if(x)return LLONG_MAX/4;return ans;}
ll floorq(ll x,ll y){assert(y>0);ll q=x/y;return q-(x%y<0);}
ll ceilq(ll x,ll y){return -floorq(-x,y);}
// support directions of residual low coefficients, using weighted positive/negative caps.
// A remaining high digit of cost j contributes U[j] to low; choose c_i low to pay it off.
struct Dir{array<ll,6> w; ll minv[40],maxv[40];};vector<Dir> dirs;
constexpr ll SCALE=360360LL; // lcm 1..15, for r<=15; use arbitrary rounding for other j
void initdirs(){
 vector<array<ll,6>> ws;
 for(int k=1;k<=5;k++){array<ll,6>w{};w[k]=k;ws.push_back(w);}
 // all nonempty subset sums of weighted low coefficients; additional signed patterns
 for(int m=1;m<32;m++){array<ll,6>w{};for(int k=1;k<=5;k++)if(m>>(k-1)&1)w[k]=k;ws.push_back(w);}
 for(int i=1;i<=5;i++)for(int j=i+1;j<=5;j++){array<ll,6>w{};w[i]=i;w[j]=-j;ws.push_back(w);}
 // If c_i (low digits) are included in remaining cost, equation low = completed low - contributions.
 // Need current low = sum_{i<=5} e_i c_i - sum_{6<=k<=j} U_k c_k.
 for(auto w:ws){Dir d;d.w=w;ll lo=0,hi=0;for(int k=1;k<=5;k++){lo=min(lo,floorq(SCALE*w[k],k));hi=max(hi,ceilq(SCALE*w[k],k));}d.minv[5]=lo;d.maxv[5]=hi;for(int k=6;k<=r;k++){ll v=0;for(int i=1;i<=5;i++)v-=w[i]*U[k][i];lo=min(lo,floorq(SCALE*v,k));hi=max(hi,ceilq(SCALE*v,k));d.minv[k]=lo;d.maxv[k]=hi;}dirs.push_back(d);}
}
bool cost(int j,int pa,int pb,int D){ // remaining signed derivative D
 int pmin=max(0,D),pmax=min(pa,pb+D);if(pmin>pmax)return false;
 for(auto&d:dirs){ll v=0;for(int i=1;i<=5;i++)v+=d.w[i]*low[i];ll lo=d.minv[j],hi=d.maxv[j]; // lo<=0<=hi so pmax extremizes
 i128 mx=(i128)pmax*hi-(i128)(pmax-D)*lo,mn=(i128)pmax*lo-(i128)(pmax-D)*hi;
 i128 s=(i128)SCALE*v;if(s<mn||s>mx)return false;
 }
 return true;
}
void dfs(int j,int pa,int pb,int D){nodes++;
 if(!cost(j,pa,pb,D)){failCost++;return;}
 if(j==5){leaves++;ll p=0,b=0;for(int i=1;i<=5;i++){p+=i*max(0LL,low[i]);b+=i*max(0LL,-low[i]);}if(p>pa||b>pb)return;assert(p-b==D);for(int i=0;i<=5;i++)c[i]=low[i];ll ac[40]={};for(int i=0;i<=r;i++)for(int k=i;k<=r;k++)ac[i]+=C[k][i]*c[k];if(ac[0]!=1||ac[1]!=n){cerr<<"BAD"<<endl;abort();}
 for(int i=2;i<=r;i++){if(ac[i]<C[r][i]||ac[i]>T[i])return;if(ac[i-1]<shadow(ac[i],i))return;}
 {ll d=2*ac[2]/n,z=2*ac[2]%n;if(3*ac[3]<(n-z)*d*d+z*(d+1)*(d+1)-n*ac[2])return;}
 if(usehull)for(int j=2;j<=5;j++)for(int t=0;t<2;t++){i128 v=hr[j][t][0];for(int k=j;k<=r;k++)v+=hr[j][t][k]*ac[k];if(v<0)return;}
 if(n>r){ll E=max(0LL,ac[2]-C[r][2]-C[n-r][2]);int m=n-r,q=E/m,s=E%m;if(q>r||q==r&&s)return;for(int i=2;i<=r;i++)if(ac[i]<C[r][i]+(m-s)*C[q][i-1]+s*C[q+1][i-1])return;}
 valid++;if(getenv("PRINT_ALL")){cout<<"PROFILE";for(int i=0;i<=r;i++)cout<<" "<<ac[i];cout<<endl;}ll mass=capA-pa+p;if(mass<best){best=mass;bestc.assign(c,c+r+1);cerr<<"LIVE mass="<<mass<<" c=";for(ll x:bestc)cerr<<x<<",";cerr<<" a=";for(int i=0;i<=r;i++)cerr<<ac[i]<<",";cerr<<endl;}return;}
 ll known=a[j],l=max<ll>(-pb/j,C[r][j]-known),h=min<ll>(pa/j,T[j]-known);if(j<r)l=max(l,shadow(a[j+1],j+1)-known);else l=max(1LL,l);if(j==r-1)l=max(l,-c[r]*(c[r]-1)/2);
 if(usehull)for(int t=0;t<2;t++){i128 *w=hr[j][t],s=w[0]+w[j]*known;for(int k=j+1;k<=r;k++)s+=w[k]*a[k];if(w[j]>0){i128 z=ceil128(-s,w[j]);if(z>h){failBound++;return;}if(z>l)l=(ll)z;}else if(w[j]<0){i128 z=flo128(s,-w[j]);if(z<l){failBound++;return;}if(z<h)h=(ll)z;}else if(s<0){failBound++;return;}}

 if(l>h){failBound++;return;}
 // directional supports can further restrict c_j before branching (currently checked by child).
 for(ll z=l;z<=h;z++){c[j]=z;for(int i=0;i<=j;i++)a[i]+=C[j][i]*z;for(int i=0;i<=5;i++)low[i]+=U[j][i]*z;dfs(j-1,pa-j*max(0LL,z),pb-j*max(0LL,-z),D-j*z);for(int i=0;i<=5;i++)low[i]-=U[j][i]*z;for(int i=0;i<=j;i++)a[i]-=C[j][i]*z;}
}
int main(int argc,char**argv){n=atoi(argv[1]);r=atoi(argv[2]);capA=atoi(argv[3]);capB=capA-n;assert(n<=28&&r>=6&&r<=n&&capA>=n&&capA<=280);for(int i=0;i<40;i++){C[i][0]=1;for(int j=1;j<=i;j++)C[i][j]=(i?C[i-1][j-1]+C[i-1][j]:0);}int q=n/r,e=n%r;T[0]=1;for(int k=0;k<r;k++)for(int j=k+1;j>=1;j--)T[j]+=(q+(k<e))*T[j-1];
 ll G[6]={5,-10,9,-4,1,0},p[4]={1,0,0,0};for(int j=0;j<=r;j++){if(j>=6){ll v=-j+p[1]+2*p[2]+3*p[3],u=-1+p[0]+p[1]+p[2]+p[3]-v;for(int k=0;k<=5;k++)U[j][k]=-(k<4?p[k]:0)+u*G[k]+(k?v*G[k-1]:0);}ll z[4]={-5*p[3],p[0]+10*p[3],p[1]-9*p[3],p[2]+4*p[3]};copy(z,z+4,p);}for(int i=0;i<=5;i++)low[i]=(1-n)*G[i]+(i?n*G[i-1]:0);if(argc>=5){usehull=true;for(int j=r;j>=2;j--)for(int t=0;t<2;t++)for(int k=0;k<=r;k++)hr[j][t][k]=read128();}initdirs();dfs(r,capA,capB,n);cout<<"DONE n="<<n<<" r="<<r<<" A="<<capA<<" nodes="<<nodes<<" leaves="<<leaves<<" valid="<<valid<<" costrej="<<failCost<<" boundrej="<<failBound<<" best="<<(best==LLONG_MAX?-1:best)<<endl;}
