// Independent scalar marginal review for Q12 (m,r)=(78,39).
#include <array>
#include <vector>
#include <set>
#include <algorithm>
#include <iostream>
#include <cassert>
#include <functional>
using namespace std;
using I=__int128_t; constexpr int P=11,M=78,R=39;
I binom(int n,int k){if(k<0||k>n)return 0; I v=1;for(int j=1;j<=k;j++)v=v*(n-j+1)/j;return v;}
const I N=binom(M,R), T=N/P;
int md(I x,int p=P){int v=x%p;return v<0?v+p:v;}
int powm(int a,int k,int p=P){int b=1;while(k){if(k&1)b=b*a%p;a=a*a%p;k/=2;}return b;}
int inv(int a){assert(a%P);return powm(a,P-2);}
using V=array<int,P>;using Poly=array<int,R+1>;using DP=array<array<I,P>,R+1>;
Poly H[11],F[11],L[11];V moments{};set<V> residues, answers;long long nodes=0,leaves=0,highsolutions=0,modpass=0;
Poly conv(const Poly&a,const Poly&b){Poly c{};for(int i=1;i<=R;i++)if(a[i])for(int j=0;j+i<=R;j++)c[i+j]=(c[i+j]+a[i]*b[j])%P;return c;}
V canon(const V&a){V z=a;for(int u=1;u<P;u++)for(int t=0;t<P;t++){V b{};for(int x=0;x<P;x++)b[x]=a[(u*x+t)%P];z=min(z,b);}return z;}
void rec(int k){++nodes;if(k==P){++leaves;V a{};int s=0;for(int x=0;x<P;x++){I v=moments[0];for(int j=0;j<P;j++)v-=binom(P-1,j)*powm(md(-x),P-1-j)*moments[j];a[x]=md(v);s+=a[x];}if(s<=M&&(M-s)%P==0)residues.insert(canon(a));return;}
 Poly h{};for(int j=1;j<k;j++){auto z=conv(H[j],F[k-j]);int w=md(binom(k-1,j-1)*moments[j]);for(int i=0;i<=R;i++)h[i]=(h[i]+w*z[i])%P;}
 int target=k==P-1?md(-T):0;for(int a=0;a<P;a++){if(k==1&&a)continue;if((h[R]+a*L[k][R])%P!=target)continue;moments[k]=a;for(int i=0;i<=R;i++)F[k][i]=(h[i]+a*L[k][i])%P;rec(k+1);}}
DP dp(const V&a,I q){DP f{};f[0][0]=1;int t=0;for(int x=0;x<P;x++)for(int j=0;j<a[x];j++){++t;for(int k=min(t,R);k>0;k--)for(int y=0;y<P;y++)f[k][(x+y)%P]=(f[k][(x+y)%P]+f[k-1][y])%q;}return f;}
DP blocks(const DP&f,int b,int q){DP g{};for(int k=0;k<=R;k++)for(int y=0;y<P;y++)for(int j=0;j<=b&&P*j<=k;j++)g[k][y]=(g[k][y]+binom(b,j)*f[k-P*j][y])%q;return g;}
void lift(const V&a){int s=0;for(int v:a)s+=v;int b=(M-s)/P;auto f=dp(a,P*P),g=blocks(f,b,P*P);if(b==0){if(all_of(g[R].begin(),g[R].end(),[](I v){return v==T%(P*P);})){++modpass;answers.insert(canon(a));}return;}
 auto h=blocks(f,b-1,P);int A[12][12]{};for(int y=0;y<P;y++){for(int x=0;x<P;x++)for(int j=1;j<P;j++)A[y][x]=md(A[y][x]+(binom(P,j)/P)*h[R-j][md(y-j*x)]);assert((T-g[R][y])%P==0);A[y][P]=md((T-g[R][y])/P);}
 for(int x=0;x<P;x++)A[P][x]=1;A[P][P]=b;vector<int> piv,free;int r=0;for(int j=0;j<P;j++){int k=r;while(k<12&&!A[k][j])k++;if(k==12){free.push_back(j);continue;}for(int l=0;l<=P;l++)swap(A[k][l],A[r][l]);int u=inv(A[r][j]);for(int l=0;l<=P;l++)A[r][l]=A[r][l]*u%P;for(int i=0;i<12;i++)if(i!=r){int c=A[i][j];for(int l=0;l<=P;l++)A[i][l]=md(A[i][l]-c*A[r][l]);}piv.push_back(j);r++;}
 for(int i=r;i<12;i++)if(A[i][P])return;V x{};
 function<void(int,int)> search=[&](int k,int left){if(k==(int)free.size()){int sum=0;for(int j=0;j<r;j++){I u=A[j][P];for(int l:free)u-=A[j][l]*x[l];x[piv[j]]=md(u);sum+=x[piv[j]];}if(sum!=left)return;++highsolutions;V n{};for(int j=0;j<P;j++)n[j]=a[j]+P*x[j];auto f=dp(n,P*P);assert(all_of(f[R].begin(),f[R].end(),[](I v){return v==T%(P*P);}));answers.insert(canon(n));++modpass;return;}for(int v=0;v<=left;v++){x[free[k]]=v;search(k+1,left-v);}};search(0,b);}
// Finite scalar dyadic tests by literal exact indexed DP, with modular filters.
bool uniform(const vector<int>&n,I q){int d=n.size();vector<vector<I>>f(R+1,vector<I>(d));f[0][0]=1;int t=0;for(int x=0;x<d;x++)for(int j=0;j<n[x];j++){++t;for(int k=min(t,R);k>0;k--)for(int y=0;y<d;y++)f[k][(x+y)%d]=(f[k][(x+y)%d]+f[k-1][y])%q;}I u=(N/d)%q;return all_of(f[R].begin(),f[R].end(),[&](I v){return v==u;});}
bool dyadic(const vector<int>&n){ // necessary filter then literal exact nonnegative indexed coefficients
 return uniform(n,65521)&&uniform(n,N+1);}
vector<int> norm4(vector<int> a){vector<int>b=a;for(int u:{1,3})for(int t:{0,2}){vector<int>c(4);for(int i=0;i<4;i++)c[(u*i+t)%4]=a[i];b=max(b,c);}return b;}
void dyad(){for(int B:{15,31}){set<vector<int>> roots;int count4=0,count8=0;set<vector<int>> all8;for(int a=0;a<=78-B;a++)for(int b=0;b<=B;b++){vector<int> n={78-B-a,B-b,a,b};if(!dyadic(n))continue;++count4;roots.insert(norm4(n));}assert(roots.size()==1);auto n=*roots.begin();cout<<"B="<<B<<" C4 raw="<<count4<<" canonical";for(int a:n)cout<<' '<<a;cout<<endl;for(int a=0;a<=n[0];a++)for(int b=0;b<=n[1];b++)for(int c=0;c<=n[2];c++)for(int d=0;d<=n[3];d++){vector<int>v={n[0]-a,n[1]-b,n[2]-c,n[3]-d,a,b,c,d};if(!dyadic(v))continue;++count8;all8.insert(v);}assert(count8==36);int normalized=0;set<vector<int>> norm;for(auto v:all8){for(int s=0;s<2;s++)if(v[s+4]>v[s])for(int j=s;j<4;j+=2)swap(v[j],v[j+4]);norm.insert(v);}for(auto&v:all8)if(v[4]<=v[0]&&v[5]<=v[1])++normalized;assert(normalized==16);cout<<"C8 raw "<<count8<<" normalized "<<normalized<<" high split row ranges:";for(int j=0;j<4;j++){set<int>s;for(auto&v:all8)if(v[4]<=v[0]&&v[5]<=v[1])s.insert(v[j+4]);cout<<" [";for(int x:s)cout<<x<<',';cout<<']';}cout<<endl;}}
int main(){assert(N%P==0&&T%P!=0);for(int i=0;i<=R;i++)F[0][i]=md(binom(M,i));for(int j=1;j<P;j++){for(int a=1;a<=R;a++)H[j][a]=md((a%2?1:-1)*powm(a,j-1));L[j]=conv(H[j],F[0]);}moments[0]=M%P;rec(1);cout<<"nodes/leaves/residues "<<nodes<<' '<<leaves<<' '<<residues.size()<<endl;assert(residues.size()==1466);for(auto&a:residues)lift(a);cout<<"mod121 lifts "<<highsolutions<<" raw "<<modpass<<" canonical "<<answers.size()<<endl;int exact=0;for(auto&a:answers){auto f=dp(a,N+1);if(all_of(f[R].begin(),f[R].end(),[](I v){return v==T;})){++exact;for(auto x:a)cout<<x<<' ';cout<<endl;assert(a==V({7,7,7,7,7,7,7,7,7,7,8}));}}assert(exact==1);dyad();}
