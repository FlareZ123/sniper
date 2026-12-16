#include <bits/stdc++.h>
using namespace std; using U=__uint128_t;
constexpr int R=11,L=13,P=65521; int Q,M,W;
struct Poly{int a[R+1][7]{};};
struct Z{int a,b;}; Z mul(Z x,Z y){return {(x.a*y.a+2*x.b*y.b)%L,(x.a*y.b+x.b*y.a)%L};}
Z zp(Z x,int n){Z y{1,0};while(n){if(n&1)y=mul(x,y);x=mul(x,x);n>>=1;}return y;}
Z root13[7];
U C(int n,int k){if(k<0||k>n)return 0;U a=1;for(int j=1;j<=k;j++)a=a*(n-j+1)/j;return a;}
int pw(int a,int k){int b=1;while(k){if(k&1)b=(long long)b*a%P;a=(long long)a*a%P;k>>=1;}return b;}
Poly mult(const Poly&a,int x,int n){Poly b;int c[R+1];for(int j=0;j<=R;j++)c[j]=C(n,j)%L;for(int k=0;k<=R;k++)for(int j=0;j<=k;j++)if(c[j])for(int s=0;s<Q;s++)b.a[k][(s+j*x)%Q]=(b.a[k][(s+j*x)%Q]+a.a[k-j][s]*c[j])%L;return b;}
struct Rec{Poly poly;uint8_t v[7]{};int a[R+1]{},b[R+1]{};};
vector<Rec> A[L],B[L];
void gen(int h,int i,int sum,Poly p,uint8_t*v,vector<Rec>*out){if(i==h){Rec r;r.poly=p;copy(v,v+Q,r.v);if(Q==7)for(int k=0;k<=R;k++){int a=0,b=0;for(int s=0;s<Q;s++){a+=p.a[k][s]*root13[s].a;b+=p.a[k][s]*root13[s].b;}r.a[k]=a%L;r.b[k]=b%L;}out[sum%L].push_back(r);return;}for(int n=0;n<L;n++){v[i]=n;gen(h,i+1,sum+n,mult(p,i,n),v,out);}}
bool test13(const Rec&a,const Rec&b){if(Q==7){int x=0,y=0;for(int k=0;k<=R;k++){x+=a.a[k]*b.a[R-k]+2*a.b[k]*b.b[R-k];y+=a.a[k]*b.b[R-k]+a.b[k]*b.a[R-k];}if(x%L||y%L)return false;}int c[7]={};for(int k=0;k<=R;k++)for(int i=0;i<Q;i++)for(int j=0;j<Q;j++)c[(i+j)%Q]+=a.poly.a[k][i]*b.poly.a[R-k][j];for(int i=1;i<Q;i++)if((c[i]-c[0])%L)return false;return true;}
vector<int> canon(const vector<int>&v){vector<int>w(Q),b=v;for(int a=1;a<Q;a++)for(int t=0;t<Q;t++){for(int x=0;x<Q;x++)w[(a*x+t)%Q]=v[x];b=min(b,w);}return b;}
using Ppoly=array<int,R+1>;vector<Ppoly> factor[7];
void prepP(){for(int a=2;a<P;a++){W=pw(a,(P-1)/Q);if(W!=1&&pw(W,Q)==1)break;}assert(W!=1&&pw(W,Q)==1);for(int x=0;x<Q;x++){factor[x].resize(M+1);for(int n=0;n<=M;n++)for(int k=0;k<=R;k++)factor[x][n][k]=(long long)(C(n,k)%P)*pw(W,x*k)%P;}}
bool testP(const vector<int>&v){Ppoly a{};a[0]=1;for(int x=0;x<Q-1;x++){Ppoly b{};for(int k=0;k<=R;k++){long long s=0;for(int j=0;j<=k;j++)s+=(long long)a[k-j]*factor[x][v[x]][j];b[k]=s%P;}a=b;}long long s=0;for(int k=0;k<=R;k++)s+=(long long)a[R-k]*factor[Q-1][v[Q-1]][k];return s%P==0;}
bool uniform(const vector<int>&v){U dp[R+1][7]{};dp[0][0]=1;for(int x=0;x<Q;x++)for(int k=R;k>=1;k--)for(int a=1;a<=min(k,v[x]);a++){U c=C(v[x],a);for(int s=0;s<Q;s++)dp[k][(s+a*x)%Q]+=c*dp[k-a][s];}U target=C(M,R)/Q;for(int s=0;s<Q;s++)if(dp[R][s]!=target)return false;return true;}
int main(int argc,char**argv){assert(argc==3);Q=atoi(argv[1]);M=atoi(argv[2]);assert(Q==5||Q==7);assert(C(M,R)%Q==0);if(Q==7){Z w{0,0};for(int a=0;a<L;a++)for(int b=0;b<L;b++){Z u=zp({a,b},24);if((u.a!=1||u.b!=0)&&(u.a||u.b)){w=u;break;}}assert(zp(w,7).a==1&&zp(w,7).b==0&&(w.a!=1||w.b));for(int i=0;i<7;i++)root13[i]=zp(w,i);}Poly p;p.a[0][0]=1;uint8_t v[7]{};gen(Q/2,0,0,p,v,A);fill(v,v+7,0);gen(Q,Q/2,0,p,v,B);set<vector<int>>residues;for(int i=0;i<L;i++)for(auto&a:A[i])for(auto&b:B[(M%L-i+L)%L])if(test13(a,b)){vector<int>w(Q);for(int j=0;j<Q;j++)w[j]=j<Q/2?a.v[j]:b.v[j];residues.insert(canon(w));}prepP();long long ct=0,mp=0,ex=0;set<vector<int>>good;for(auto w:residues){int rem=M-accumulate(w.begin(),w.end(),0);if(rem<0||rem%L)continue;function<void(int,int)> rec=[&](int j,int n){if(j==Q-1){w[j]+=L*n;ct++;if(testP(w)){mp++;if(uniform(w)){ex++;good.insert(canon(w));}}w[j]-=L*n;return;}for(int k=0;k<=n;k++){w[j]+=L*k;rec(j+1,n-k);w[j]-=L*k;}};rec(0,rem/L);}cerr<<"m="<<M<<" q="<<Q<<" residue orbits="<<residues.size()<<" lifted="<<ct<<" mod65521="<<mp<<" uniform="<<ex<<" orbits="<<good.size()<<"\n";for(auto w:good){for(auto x:w)cout<<x<<' ';cout<<'\n';}assert(good.size()==1&&*good.begin()==vector<int>(Q,M/Q));}
