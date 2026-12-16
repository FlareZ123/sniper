#include <algorithm>
#include <cassert>
#include <iostream>
#include <array>
#include <vector>
using namespace std;using V=vector<int>;
struct FF{
 int p,n=8,Q,M;
 array<int,8> c;array<int,9> pows;V ex,lg;vector<array<unsigned char,8>> dig;
 FF(int p_,array<int,8> c_):p(p_),c(c_){pows[0]=1;for(int i=1;i<=n;i++)pows[i]=pows[i-1]*p;Q=pows[n];M=Q-1;dig.resize(Q);for(int a=0;a<Q;a++){int t=a;for(int j=0;j<n;j++){dig[a][j]=t%p;t/=p;}}lg.assign(Q,-1);ex.resize(M);int x=1;for(int j=0;j<M;j++){assert(x&&lg[x]==-1);ex[j]=x;lg[x]=j;x=times_g(x);}assert(x==1);}
 int add(int a,int b){int z=0;for(int i=0;i<n;i++)z+=((dig[a][i]+dig[b][i])%p)*pows[i];return z;}
 int times_g(int a){int v=a/pows[n-1];int z=0;for(int i=0;i<n;i++){int t=(i?dig[a][i-1]:0)-v*c[i];z+=((t%p+p)%p)*pows[i];}return z;}
 int prod(int a,int b){return a&&b?ex[(lg[a]+lg[b])%M]:0;}
};
void check(int q,array<int,8> c,int n){FF F(q,c);const int M=F.M,S=M/(q-1),D=S/n;vector<V> Zs(D);for(int j=0;j<S;j++){int t=0,e=j;for(int k=0;k<8;k++){t=F.add(t,F.ex[e]);e=(1LL*e*q)%M;}if(!t)Zs[j%D].push_back(j/D);}V order(D);for(int i=0;i<D;i++)order[i]=i;sort(order.begin(),order.end(),[&](int a,int b){return Zs[a].size()<Zs[b].size();});cout<<"q "<<q<<" projective n "<<n<<" min pattern "<<Zs[order[0]].size()<<endl;V seen(n,-1);int stamp=0,maxUsed=0,minMissing=n;long long tests=0;for(int t=1;t<n;t++){bool ok=0;for(int ia=0;ia<D&&!ok;ia++)for(int ib=0;ib<D&&!ok;ib++){auto&A=Zs[order[ia]];auto&B=Zs[order[ib]];int count=0;++stamp;tests++;for(int x:A){for(int y:B){int z=(x-t*y)%n;if(z<0)z+=n;if(seen[z]!=stamp){seen[z]=stamp;count++;}}if(count==n)break;}if(count<n){ok=1;maxUsed=max(maxUsed,max(ia,ib));minMissing=min(minMissing,n-count);}}assert(ok);}cout<<"all "<<n-1<<" ratios pass; minimum witnessed missing "<<minMissing<<", pattern-pair tests "<<tests<<endl;}
int main(){check(3,{2,2,1,1,0,2,2,2},41);check(5,{3,0,1,3,3,1,2,4},313);}
