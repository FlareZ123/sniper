#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using namespace std;using T=array<int,3>;using B=vector<uint64_t>;
vector<T> choices(int n){vector<T> out;for(int a=0;a<n+1;a++)for(int b=a+1;b<n+2;b++)for(int c=b+1;c<n+3;c++){T s={a,b,c};int next=n;bool ok=true;for(int u:s)if(u>=n&&u!=next++)ok=false;if(ok)out.push_back(s);}return out;}
int extend(T s,int n){return max(n,s[2]+1);}
vector<B> masks(int n,T s){int N=1<<n,W=(N+63)/64;vector<B>m(8,B(W));for(int x=0;x<N;x++){int p=0;for(int i=0;i<3;i++)p|=((x>>s[i])&1)<<i;m[p][x/64]|=1ull<<(x%64);}return m;}
void fwht(vector<int>&a){for(int w=1;w<(int)a.size();w*=2)for(int i=0;i<(int)a.size();i+=2*w)for(int j=0;j<w;j++){int u=a[i+j],v=a[i+j+w];a[i+j]=u+v;a[i+j+w]=u-v;}}
int pc(unsigned x){return __builtin_popcount(x);}
int main(){T C={0,1,2};long long conf=0,cases=0,mass=0,surv=0;map<vector<int>,long long>hist;int minSingle=4,minAnchor=4;int maxn=0;
for(T D:choices(3))if(D!=C)for(T E:choices(extend(D,3)))if(E!=C&&E!=D)for(T F:choices(extend(E,extend(D,3))))if(F!=C&&F!=D&&F!=E){
 int n=extend(F,extend(E,extend(D,3))),N=1<<n,W=(N+63)/64;conf++;auto cm=masks(n,C),dm=masks(n,D),em=masks(n,E),fm=masks(n,F);B h(W);for(int q=0;q<8;q++)for(int r=0;r<8;r++)for(int s=0;s<8;s++){
  cases++;int count=0;for(int w=0;w<W;w++){h[w]=(cm[0][w]|dm[q][w])&(em[r][w]|fm[s][w]);count+=__builtin_popcountll(h[w]);}int excess=count-N/8;if(excess<0)continue;mass++;
  vector<int>v(N);for(int x=0;x<N;x++)v[x]=(h[x/64]>>(x%64))&1;fwht(v);
  int eligible=0,large=0,sat4=0,sat5=0,sat6=0,deg=0;bool bad=false;for(int t=1;t<N;t++){int k=pc(t),mag=abs(v[t]);if(mag)deg=max(deg,k);if(k>4&&mag>excess){bad=true;break;}if(k==4){if(mag>=N/16-excess&&mag<=N/16+excess)eligible++;else if(mag>excess){bad=true;break;}if(mag)large++;}if(mag==excess&&mag){if(k==4)sat4++;if(k==5)sat5++;if(k==6)sat6++;}}
  if(bad||(excess<N/16&&eligible<10))continue;surv++;maxn=max(maxn,n);hist[{n,excess*128/N,large,sat4,sat5,sat6,deg}]++;
  assert(excess==N/16&&(n==4||n==5));assert(large==1&&sat4==1&&sat5==n-4&&sat6==0&&deg==n);
  if(n==4){vector<int>g(N);for(int x=0;x<N;x++)g[x]=(h[x/64]>>(x%64))&1;
   auto essential=[&](vector<int> G){int e=0;for(int i=0;i<4;i++){bool yes=false;for(int x=0;x<N;x++)if(G[x]!=G[x^(1<<i)])yes=true;e+=yes;}return e;};
   for(int p=0;p<16;p++)if((pc(p)%2?-1:1)*v[15]<0){auto G=g;G[p]++;minSingle=min(minSingle,essential(G));}
   array<int,4> order={0,1,2,3};do{for(int flip=0;flip<16;flip++){if((pc(flip)%2?-1:1)*v[15]>=0)continue;auto G=g;int x=flip;G[x]++;for(int i=3;i>=0;i--){x^=1<<order[i];G[x]++;}minAnchor=min(minAnchor,essential(G));}}while(next_permutation(order.begin(),order.end()));
  }
 }
}
assert(conf==6328&&cases==3239936&&mass==55800&&surv==96&&maxn==5);assert(minSingle==2&&minAnchor==3);
cout<<"min essential single "<<minSingle<<" anchor "<<minAnchor<<"\n";cout<<"configs "<<conf<<" cases "<<cases<<" mass "<<mass<<" surviving "<<surv<<" maxn "<<maxn<<"\n";for(auto [k,v]:hist){for(auto x:k)cout<<x<<" ";cout<<": "<<v<<"\n";}
}
