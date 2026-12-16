#include <algorithm>
#include <cassert>
#include <iostream>
#include <random>
#include <vector>
using namespace std;using V=vector<int>;
struct FF{
 int p,n,Q; V c,pows,ex,lg;
 FF(int p_,int n_,mt19937 &rng):p(p_),n(n_),Q(1),c(n),pows(n+1){pows[0]=1;for(int i=1;i<=n;i++)pows[i]=pows[i-1]*p;Q=pows[n];V fac;int a=Q-1;for(int l=2;l*l<=a;l++)if(a%l==0){fac.push_back(l);while(a%l==0)a/=l;}if(a>1)fac.push_back(a);while(1){c[0]=1+rng()%(p-1);for(int i=1;i<n;i++)c[i]=rng()%p;if(pow(p,Q-1)!=1)continue;bool ok=1;for(int l:fac)if(pow(p,(Q-1)/l)==1){ok=0;break;}if(ok)break;}lg.assign(Q,-1);ex.resize(Q-1);int x=1;for(int j=0;j<Q-1;j++){assert(lg[x]==-1);ex[j]=x;lg[x]=j;x=times_g(x);}assert(x==1);}
 int encode(const V &v){int z=0;for(int i=0;i<n;i++)z+=((v[i]%p+p)%p)*pows[i];return z;} V decode(int a){V z(n);for(int i=0;i<n;i++){z[i]=a%p;a/=p;}return z;}
 int add(int a,int b){int z=0;for(int i=0;i<n;i++){z+=((a%p+b%p)%p)*pows[i];a/=p;b/=p;}return z;}
 int neg(int a){int z=0;for(int i=0;i<n;i++){z+=((p-a%p)%p)*pows[i];a/=p;}return z;}
 int times_g(int a){int v=a/pows[n-1];int z=0;for(int i=0;i<n;i++){int t=(i? a/pows[i-1]%p:0)-v*c[i];z+=((t%p+p)%p)*pows[i];}return z;}
 int mul(int a,int b){auto x=decode(a),y=decode(b);V z(2*n-1);for(int i=0;i<n;i++)for(int j=0;j<n;j++)z[i+j]+=x[i]*y[j];for(int i=2*n-2;i>=n;i--){int v=(z[i]%p+p)%p;for(int j=0;j<n;j++)z[i-n+j]-=v*c[j];}return encode(z);}
 int pow(int a,int e){int z=1;while(e){if(e&1)z=mul(z,a);a=mul(a,a);e>>=1;}return z;}
 int prod(int a,int b){return a&&b?ex[(lg[a]+lg[b])%(Q-1)]:0;}
};
int main(){mt19937 rng(19);for(int q:{2,3,4,5,7,8,9,11,13}){int p=(q==4||q==8)?2:q==9?3:q;int a=q==4||q==9?2:q==8?3:1;FF F(p,6*a,rng);long long M=F.Q-1,S=M/(q-1),n=q*q-q+1,D=S/n;vector<int> counts(D);for(int j=0;j<S;j++){int t=0,e=j;for(int k=0;k<6;k++){t=F.add(t,F.ex[e]);e=(1LL*e*q)%M;}if(!t)counts[j%D]++;}int holes=0,tri=0;for(int j=0;j<D;j++){long long e=1LL*j*n%M;int u=F.ex[e],w=F.ex[e*q%M],v=F.ex[e*q*q%M];bool inK=e*q*q*q%M==e;bool trace0=F.add(u,F.add(w,v))==0;int delta=F.add(F.prod(u,u),F.neg(F.prod(v,w)));bool sq=delta&&1LL*F.lg[delta]*((q-1)/2)%M==0;bool predict=q%2&&inK&&trace0&&sq;if(inK&&trace0)tri++;if(!counts[j])holes++;assert((counts[j]==0)==predict);}int expect=q%2==0?0:q%3==0?q:q%3==1?(q-1)/2:(q+1)/2;assert(holes==expect);cout<<"q "<<q<<" n "<<n<<" projective cosets "<<D<<" triangular "<<tri<<" holes "<<holes<<" expected "<<expect<<endl;for(int d=1;d<=q+1;d++)if((q+1)%d==0){int nd=d*n,proj=nd/std::gcd(nd,q-1),Dd=S/proj;vector<int> big(Dd);for(int j=0;j<D;j++)big[j%Dd]+=counts[j];bool zero=*min_element(big.begin(),big.end())==0;assert(zero==(q%2&&d<=2));cout<<"  d "<<d<<" h zero "<<zero<<endl;}}}
