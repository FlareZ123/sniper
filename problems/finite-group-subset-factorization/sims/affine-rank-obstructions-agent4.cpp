#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
using Mat=array<int,4>; using Word=array<int,5>; using V=array<int,2>; using Z=__int128_t;
const Mat I{1,0,0,1};
Mat mul(Mat a,Mat b){return {(a[0]*b[0]+a[1]*b[2])%5,(a[0]*b[1]+a[1]*b[3])%5,(a[2]*b[0]+a[3]*b[2])%5,(a[2]*b[1]+a[3]*b[3])%5};}
Mat inv(Mat a){return {a[3],(5-a[1])%5,(5-a[2])%5,a[0]};}
V act(Mat a,V x){return {(a[0]*x[0]+a[1]*x[1])%5,(a[2]*x[0]+a[3]*x[1])%5};}
vector<Mat> H; int mt[24][24], perm[24][25][25]; vector<Word> orbits;
void init(){set<Mat> Q{I};Mat j{0,1,4,0},k{0,2,2,0};for(int z=0;z<8;z++){auto T=Q;for(auto a:T)Q.insert(mul(a,j)),Q.insert(mul(a,k));}assert(Q.size()==8);H.push_back(I);for(int a=0;a<5;a++)for(int b=0;b<5;b++)for(int c=0;c<5;c++)for(int d=0;d<5;d++){Mat h{a,b,c,d};if((a*d-b*c+25)%5!=1||h==I)continue;bool ok=true;for(auto q:Q)if(!Q.count(mul(mul(h,q),inv(h))))ok=false;if(ok)H.push_back(h);}assert(H.size()==24);
for(int a=0;a<24;a++)for(int b=0;b<24;b++){auto p=mul(H[a],H[b]);mt[a][b]=find(H.begin(),H.end(),p)-H.begin();assert(mt[a][b]<24);}
int z=find(H.begin(),H.end(),Mat{4,0,0,4})-H.begin();assert(z<24);int outside=0;for(int a=0;a<24;a++){if(Q.count(H[a]))continue;outside++;int a3=mt[mt[a][a]][a];assert(a3==0||a3==z);}assert(outside==16);
for(int h=0;h<24;h++)for(int v=0;v<25;v++)for(int x=0;x<25;x++){auto y=act(H[h],{x/5,x%5});perm[h][v][x]=((y[0]+v/5)%5)*5+(y[1]+v%5)%5;}
set<Word> seen;for(int a=0;a<24;a++)for(int b=a;b<24;b++)for(int c=b;c<24;c++)for(int d=c;d<24;d++){Word w{0,a,b,c,d};if(seen.count(w))continue;orbits.push_back(w);for(int l=0;l<24;l++)for(int r=0;r<24;r++){Word t;for(int i=0;i<5;i++)t[i]=mt[mt[l][w[i]]][r];sort(t.begin(),t.end());seen.insert(t);}}assert(orbits.size()==413);}
using IM=array<array<int,25>,25>; using ZM=array<array<Z,25>,25>;
IM matrix(const Word&w,const Word&v){IM A{};for(int i=0;i<5;i++)for(int x=0;x<25;x++)A[perm[w[i]][v[i]][x]][x]++;return A;}
int rank2(const IM&A){uint32_t rows[25]={};for(int i=0;i<25;i++)for(int j=0;j<25;j++)if(A[i][j]&1)rows[i]|=1u<<j;int r=0;for(int x=0;x<25;x++){int y=r;for(;y<25&&!(rows[y]&(1u<<x));y++);if(y==25)continue;swap(rows[y],rows[r]);for(y=r+1;y<25;y++)if(rows[y]&(1u<<x))rows[y]^=rows[r];r++;}return r;}
int rankmod(IM A,int p){int iv[32]={};for(int a=1;a<p;a++)for(int b=1;b<p;b++)if(a*b%p==1)iv[a]=b;int r=0;for(int x=0;x<25;x++){int y=r;for(;y<25&&A[y][x]%p==0;y++);if(y==25)continue;swap(A[y],A[r]);int f=iv[A[r][x]%p];for(y=r+1;y<25;y++){int a=A[y][x]*f%p;if(a)for(int j=x+1;j<25;j++)A[y][j]=(A[y][j]+p*p-a*A[r][j])%p;A[y][x]=0;}r++;}return r;}
struct R{ZM A;vector<int> piv,free;Z det;};
R exact(const IM&B,int n=25){R out{};auto&A=out.A;for(int i=0;i<n;i++)for(int j=0;j<n;j++)A[i][j]=B[i][j];Z prev=1;int r=0;for(int x=0;x<n;x++){int y=r;for(;y<n&&A[y][x]==0;y++);if(y==n){out.free.push_back(x);continue;}swap(A[y],A[r]);Z p=A[r][x];for(y=r+1;y<n;y++){for(int j=x+1;j<n;j++){Z t=p*A[y][j]-A[y][x]*A[r][j];assert(t%prev==0);A[y][j]=t/prev;}A[y][x]=0;}prev=p;out.piv.push_back(x);r++;}out.det=prev;return out;}
bool unit(const Word&w){IM A{};for(auto h:w)for(int x=0;x<24;x++)A[mt[h][x]][x]++;return exact(A,24).piv.size()==24;}
int mod(int x,int q){int a=x%q;return a<0?a+q:a;}
int inverse(int a,int q){int s=0,t=1,b=q;while(a){int k=b/a,u=b-k*a;b=a;a=u;u=s-k*t;s=t;t=u;}assert(b==1);return mod(s,q);}
int val(int x,int q){int a=1;while(a<q&&x%(5*a)==0)a*=5;return a;}
bool zsolve(IM A,int q){int b[25];fill(b,b+25,1);for(int k=0;k<25;k++){int p=q,r=-1,c=-1;for(int i=k;i<25;i++)for(int j=k;j<25;j++){int z=val(A[i][j],q);if(z<p){p=z;r=i;c=j;}if(p==1)break;}if(p==q){for(int i=k;i<25;i++)if(b[i])return false;return true;}swap(A[k],A[r]);swap(b[k],b[r]);for(int i=k;i<25;i++)swap(A[i][k],A[i][c]);if(b[k]%p)return false;int small=q/p,u=inverse(A[k][k]/p,small);for(int i=k+1;i<25;i++){assert(A[i][k]%p==0);int f=mod((A[i][k]/p)*u,small);for(int j=k+1;j<25;j++)A[i][j]=mod(A[i][j]-f*A[k][j],q);A[i][k]=0;b[i]=mod(b[i]-f*b[k],q);}}return true;}
Z gcdz(Z a,Z b){if(a<0)a=-a;if(b<0)b=-b;while(b){Z t=a%b;a=b;b=t;}return a;}
vector<Z> ker1(const R&Rr,const IM&B){assert(Rr.piv.size()==24&&Rr.free.size()==1);auto&A=Rr.A;vector<Z> u(25);u[Rr.free[0]]=Rr.det;for(int r=23;r>=0;r--){int c=Rr.piv[r];Z s=0;for(int j=c+1;j<25;j++)s+=A[r][j]*u[j];assert(s%A[r][c]==0);u[c]=-s/A[r][c];}Z d=0;for(auto a:u)d=gcdz(d,a);assert(d>0);for(auto&a:u)a/=d;for(int i=0;i<25;i++)if(u[i]){if(u[i]<0)for(auto&a:u)a=-a;break;}Z sum=0;for(auto a:u)sum+=a;assert(sum==0);for(int i=0;i<25;i++){Z s=0;for(int j=0;j<25;j++)s+=B[i][j]*u[j];assert(s==0);}return u;}
int mod5(Z a){int r=a%5;return r<0?r+5:r;}
bool norm(const Word& v){for(int i=0;i<5;i++)if(v[i]){int x=v[i]/5;return x?x==1:v[i]%5==1;}return true;}
map<pair<vector<int>,int>,bool> dpCache;
bool normDP(const vector<int>&vals,int target){auto key=make_pair(vals,target);auto it=dpCache.find(key);if(it!=dpCache.end())return it->second;set<pair<int,int>> D{{0,0}};for(int i=0;i<25;i++){set<pair<int,int>> E;for(auto [s,q]:D)for(int k:vals)if(q+k*k<=target)E.insert({s+k,q+k*k});D=move(E);}return dpCache[key]=D.count({0,target});}
int main(int argc,char**argv){init();int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):413;map<pair<int,int>,long long> hr,hz;long long total=0,s2=0,s3=0,s7=0,s11=0,sing=0,zs[5]={},k1=0,both=0,normpass=0,un=0,units=0,unitpass=0,unitnorm=0;map<int,long long> uh;for(int o=lo;o<hi;o++){auto w=orbits[o];int support=1;for(int i=1;i<5;i++)support+=w[i]!=w[i-1];if(support<3)continue;bool pu=unit(w);int j=1;while(w[j]==w[0])j++;array<int,3> k;int n=0;for(int i=0;i<5;i++)if(i&&i!=j)k[n++]=i;assert(n==3);for(int a=0;a<25;a++)for(int b=0;b<25;b++)for(int c=0;c<25;c++){Word v{};v[k[0]]=a;v[k[1]]=b;v[k[2]]=c;if(!norm(v))continue;bool ok=true;for(int i=0;i<5;i++)for(int z=0;z<i;z++)if(w[i]==w[z]&&v[i]==v[z])ok=false;if(!ok)continue;total++;auto A=matrix(w,v);if(rank2(A)==25)continue;s2++;if(rankmod(A,3)==25)continue;s3++;if(rankmod(A,7)==25)continue;s7++;if(rankmod(A,11)==25)continue;s11++;auto Rr=exact(A);int rank=Rr.piv.size();if(rank==25)continue;sing++;hr[{support,rank}]++;int q=5;for(int i=0;i<5;i++,q*=5){if(!zsolve(A,q)){ok=false;break;}zs[i]++;}if(!ok)continue;hz[{support,rank}]++;if(rank!=24)continue;k1++;if(pu)units++;auto u=ker1(Rr,A);int aa=mod5(u[0]);ok=aa!=0;for(auto x:u)if(mod5(x)!=aa)ok=false;if(!ok)continue;int kk=1;while(kk*aa%5!=1)kk++;for(auto x:u)if(kk*x< -24||kk*x>96||(kk-5)*x< -24||(kk-5)*x>96)ok=false;if(!ok)continue;both++;if(pu)unitpass++;int norm2=0;for(auto x:u){assert(x>=-24&&x<=24);norm2+=int(x*x);}if(norm2*kk*(5-kk)>2400)continue;normpass++;if(60000%norm2)continue;vector<int> vals;for(int t=-120;t<=120;t++)if(mod(t-kk,5)==0){bool good=true;for(auto x:u)if(t*x< -24||t*x>96)good=false;if(good)vals.push_back(t);}if(!normDP(vals,60000/norm2))continue;un++;uh[support]++;if(pu)unitnorm++;
// Print surviving rank-one uniform-partner normalized candidates for reuse.
cout<<o<<' '<<pu;for(int i=0;i<5;i++)cout<<' '<<w[i]<<':'<<v[i];cout<<'\n';}}
cerr<<"TOTAL "<<total<<" mod2 "<<s2<<" mod3 "<<s3<<" mod7 "<<s7<<" mod11 "<<s11<<" singular "<<sing<<'\n';for(auto [k,v]:hr)cerr<<"RANK "<<k.first<<' '<<k.second<<' '<<v<<'\n';cerr<<"Z";for(auto z:zs)cerr<<' '<<z;cerr<<'\n';for(auto [k,v]:hz)cerr<<"ZRANK "<<k.first<<' '<<k.second<<' '<<v<<'\n';cerr<<"KERNEL1 "<<k1<<" both "<<both<<" norm "<<normpass<<" uniform "<<un<<" units "<<units<<" unit-both "<<unitpass<<" unit-uniform "<<unitnorm<<'\n';for(auto [k,v]:uh)cerr<<"UNIFORM "<<k<<' '<<v<<'\n';return 0;}
