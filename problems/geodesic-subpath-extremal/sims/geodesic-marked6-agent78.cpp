#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;using ll=long long;
const int K=5*3*3*5;
int a,x,y,z,b,row[16],adj[24],typ[24],dist[24],root,nv; ll nodes;int sig[K],used[K],nu;
struct Case{int n,r,s,X,Y,Z;ll den=1,ww[K]={},best=0;};
vector<Case>* cases;
ll choose(int x,int y){if(x<y||y<0)return 0;ll z=1;for(int i=1;i<=y;++i)z=z*(x-i+1)/i;return z;}
ll target(int n){int t=n%3,k=(n-(t==0?6:t==1?10:8))/3;ll p=1;for(int i=0;i<k;++i)p*=3;return ((t==0?121:t==1?529:253)*p+66*k+(t==0?-9:t==1?31:11))/4;}
void walk(int u,int type){if(u>root){if(sig[type]++==0)used[nu++]=type;}if(dist[u]==6)return;for(int m=adj[u];m;m&=m-1){int v=__builtin_ctz(m);if(dist[v]==dist[u]+1)walk(v,type+typ[v]);}}
void score(){++nodes;fill(adj,adj+nv,0);for(int i=0;i<a;++i){adj[i]=row[i]<<a;for(int m=row[i];m;m&=m-1)adj[a+__builtin_ctz(m)]|=1<<i;}
 nu=0;for(root=0;root<nv;++root){int q[24],h=0,t=0;fill(dist,dist+nv,-1);q[t++]=root;dist[root]=0;while(h<t){int u=q[h++];if(dist[u]==6)continue;for(int m=adj[u];m;m&=m-1){int v=__builtin_ctz(m);if(dist[v]<0){dist[v]=dist[u]+1;q[t++]=v;}}}walk(root,typ[root]);}
 for(Case &c:*cases){ll val=c.n*c.den;for(int j=0;j<nu;++j){int k=used[j];assert(c.ww[k]>0);val+=c.ww[k]*sig[k];}c.best=max(c.best,val);}for(int j=0;j<nu;++j)sig[used[j]]=0;}
vector<int> valid;
void rec(int i,int lo,int cut){if(i==a){score();return;}for(int t=lo;t<(int)valid.size();++t){int v=valid[t];int bad=(v>>1)&~v&((1<<(b-1))-1);if(bad&~cut)continue;row[i]=v;rec(i+1,t,cut|((v^(v>>1))&((1<<(b-1))-1)));}}
void setup(Case &c){for(int i=0;i<=min(c.r-2,4);++i)for(int j=0;j<=min(c.X,2);++j)for(int k=0;k<=min(c.Y,2);++k)for(int l=0;l<=min(c.Z,4);++l){if(i+j+k+l>7)continue;ll d=choose(a-2,i)*choose(x,j)*choose(y,k)*choose(z,l);assert(d);c.den=lcm(c.den,d);}for(int i=0;i<=min(c.r-2,4);++i)for(int j=0;j<=min(c.X,2);++j)for(int k=0;k<=min(c.Y,2);++k)for(int l=0;l<=min(c.Z,4);++l)if(i+j+k+l<=7){ll d=choose(a-2,i)*choose(x,j)*choose(y,k)*choose(z,l);c.ww[45*i+15*j+5*k+l]=choose(c.r-2,i)*choose(c.X,j)*choose(c.Y,k)*choose(c.Z,l)*(c.den/d);}}
int main(int argc,char**argv){int n=atoi(argv[1]);map<array<int,4>,vector<Case>> all;
 if(argc==7){int r=atoi(argv[2]),X=atoi(argv[3]),Y=atoi(argv[4]),Z=atoi(argv[5]),aa=atoi(argv[6]);int s=n-r;assert(X>0&&Y>=X&&Z>0&&X+Y+Z==s&&aa<=r&&aa>=min(r-2,4)+2&&s<=10);all[{aa,X,Y,Z}].push_back({n,r,s,X,Y,Z});}
 else {assert(argc==2);for(int r=4;r<=n-3;++r){int s=n-r;for(int X=1;X<s;++X)for(int Y=X;Y<s-X;++Y){int Z=s-X-Y;array<int,4> key={min(r-2,4)+2,min(X,2),min(Y,2),min(Z,4)};all[key].push_back({n,r,s,X,Y,Z});}}}
 ll global=0;int open=0;for(auto &[key,cs]:all){a=key[0];x=key[1];y=key[2];z=key[3];b=x+y+z;nv=a+b;assert(nv<=24&&b<=10);cases=&cs;for(Case &c:cs)setup(c);int X=((1<<x)-1)<<(y+z),Y=((1<<y)-1)<<z;row[0]=X;row[1]=Y;for(int i=0;i<a;++i)typ[i]=i<2?0:45;for(int j=0;j<b;++j)typ[a+j]=j<z?1:j<y+z?5:15;valid.clear();for(int mask=0;mask<(1<<b);++mask)if(!(mask&X)||!(mask&Y))valid.push_back(mask);nodes=0;rec(2,0,(1<<(z-1))|(1<<(y+z-1)));ll best=0;int nr=0;for(Case &c:cs){ll U=c.best/c.den;best=max(best,U);global=max(global,U);if(U>=target(n)){++nr;++open;cout<<"OPEN "<<c.r<<" "<<c.s<<" "<<c.X<<" "<<c.Y<<" "<<c.Z<<" U "<<U<<"\n";}}cout<<"sample "<<a<<","<<x<<","<<y<<","<<z<<" cases "<<cs.size()<<" nodes "<<nodes<<" max "<<best<<" OPEN "<<nr<<endl;}
 cout<<n<<" U "<<global<<" L "<<target(n)<<" OPEN profiles "<<open<<endl;}
