#include <array>
#include <algorithm>
#include <bitset>
#include <cassert>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using Law=array<int,8>; using Vec=array<int,2>;using Bits=bitset<256>;
int p;
int mod(int x){x%=p;return x<0?x+p:x;}
int inv(int x){for(int y=1;y<p;y++)if(mod(x*y)==1)return y;assert(false);return 0;}
Vec sc(int k,Vec x){return {mod(k*x[0]),mod(k*x[1])};}
Vec mv(const Law&l,Vec x,Vec y){Vec v={0,0};for(int i=0;i<2;i++)for(int j=0;j<2;j++)for(int k=0;k<2;k++)v[k]=mod(v[k]+x[i]*y[j]*l[4*i+2*j+k]);return v;}
int det(Vec x,Vec y){return mod(x[0]*y[1]-x[1]*y[0]);}
Vec coords(Vec u,Vec v,Vec w){int d=inv(det(u,v));return {mod(det(w,v)*d),mod(det(u,w)*d)};}
Law transform(const Law&l,Vec u,Vec v){array<Vec,2> b={u,v};Law z;for(int i=0;i<2;i++)for(int j=0;j<2;j++){auto w=coords(u,v,mv(l,b[i],b[j]));z[4*i+2*j]=w[0];z[4*i+2*j+1]=w[1];}return z;}
int encode(const Law&l){int v=0;for(int i=7;i>=0;i--)v=v*p+l[i];return v;}
Law decode(int z){Law l;for(int i=0;i<8;i++){l[i]=z%p;z/=p;}return l;}
int pw(int a,int n){int z=1;while(n--)z*=a;return z;}
struct R{Bits a,b;};
R add(R x,R y){if(p==2)return {x.a^y.a,{}};Bits x0=~(x.a|x.b),y0=~(y.a|y.b);return {(x0&y.a)|(x.a&y0)|(x.b&y.b),(x0&y.b)|(x.b&y0)|(x.a&y.a)};}
R sca(int c,R x){if(c==0)return {};if(c==1)return x;assert(p==3&&c==2);return {x.b,x.a};}
R product(R x,R y){return {(x.a&y.a)|(x.b&y.b),(x.a&y.b)|(x.b&y.a)};}
R low(R x,Bits m){return {x.a&m,x.b&m};}
R shift(R x,int k){if(k>=0)return {x.a<<k,x.b<<k};return {x.a>>(-k),x.b>>(-k)};}
R mul(const Law&l,R x,R y,int N,Bits mask){R a=low(x,mask),b=shift(x,-N),c=low(y,mask),d=shift(y,-N);array<R,4> v={product(a,c),product(a,d),product(b,c),product(b,d)};R e{},f{};for(int i=0;i<4;i++){e=add(e,sca(l[2*i],v[i]));f=add(f,sca(l[2*i+1],v[i]));}f=shift(f,N);return {e.a|f.a,e.b|f.b};}
int actual(const Law&l,int n){int N=pw(p,2*n);assert(2*N<=256);Bits mask;for(int i=0;i<N;i++)mask[i]=1;vector<R>B;array<R,256> piv{};array<bool,256> has{};auto insert=[&](R x){while((x.a|x.b).any()){int i=(x.a|x.b)._Find_first();if(!has[i]){if(x.b[i])swap(x.a,x.b);has[i]=true;piv[i]=x;B.push_back(x);return;}int c=x.a[i]?1:2;x=add(x,sca(p-c,piv[i]));}};
 for(int j=0;j<n;j++){R x{};for(int k=0;k<N;k++){int t=k/pw(p,2*j),a=t%p,b=(t/p)%p;if(a==1)x.a[k]=1;if(a==2)x.b[k]=1;if(b==1)x.a[N+k]=1;if(b==2)x.b[N+k]=1;}insert(x);}
 for(size_t i=0;i<B.size();i++)for(size_t j=0;j<=i;j++){R x=B[i],y=B[j];insert(mul(l,x,y,N,mask));if(i!=j)insert(mul(l,y,x,N,mask));}return B.size();}
int expected(const Law&l,int n,int aut,vector<Vec>lines){int Q=pw(p,n),T=Q-1,sigma=0;bool idem=false,nil=false;vector<Vec>ideals;for(auto u:lines){auto z=mv(l,u,u);if(det(u,z)==0){sigma++;if(z==Vec{0,0})nil=true;else idem=true;}bool ideal=true;for(Vec v:{Vec{1,0},Vec{0,1}})if(det(u,mv(l,u,v))||det(u,mv(l,v,u)))ideal=false;if(ideal)ideals.push_back(u);}int G=T*(Q+1-sigma);assert(G%aut==0);
 if(ideals.empty())return 2*G/aut+idem*T+nil*n;
 if(ideals.size()>=2)return idem*T+nil*n;
 Vec v=ideals[0],e=det(Vec{1,0},v)?Vec{1,0}:Vec{0,1};Vec ee=coords(e,v,mv(l,e,e)),vv=coords(e,v,mv(l,v,v));if(ee[0]){e=sc(inv(ee[0]),e);ee=coords(e,v,mv(l,e,e));}int a=ee[0],c=ee[1];assert(a==0||a==1);
 if(vv[1])return T+(1-a)*n+G/aut;
 int b=coords(e,v,mv(l,e,v))[1],d=coords(e,v,mv(l,v,e))[1];if(b||d){bool eps=mod(b+d-a)==0&&c==0;return n+a*T+(n-eps)*T;}
 assert(a==0&&c!=0);return n+n*(n+1)/2;
}
int main(int argc,char**argv){p=argc>1?atoi(argv[1]):2;int maxn=argc>2?atoi(argv[2]):2;assert(p==2||p==3);vector<Vec>all,lines;for(int i=0;i<p;i++)for(int j=0;j<p;j++)if(i||j)all.push_back({i,j});for(int t=0;t<p;t++)lines.push_back({1,t});lines.push_back({0,1});int L=pw(p,8),nr=0,count=0,checks=0;vector<bool>seen(L);for(int k=0;k<L;k++){if(seen[k])continue;Law l=decode(k);int aut=0,orb=0;for(auto u:all)for(auto v:all)if(det(u,v)){int z=encode(transform(l,u,v));if(z==k)aut++;if(!seen[z]){seen[z]=true;orb++;}}assert(orb*aut==(p*p-1)*(p*p-p));count+=orb;nr++;
 for(int n=1;n<=maxn;n++){int a=actual(l,n),b=expected(l,n,aut,lines);if(a!=b){cerr<<"mismatch q="<<p<<" law="<<k<<" n="<<n<<" actual="<<a<<" predicted="<<b<<endl;return 1;}checks++;}}
 assert(count==L);cout<<"PASS q="<<p<<" laws="<<count<<" orbits="<<nr<<" ranks=1.."<<maxn<<" checks="<<checks<<endl;}
