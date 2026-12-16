#include <algorithm>
#include <array>
#include <iostream>
#include <numeric>
#include <vector>
#include <cstdlib>
using namespace std; using I=long long;
constexpr int N=18;
array<int,N> m{};
I checked=0,parity=0,cutPass=0,jdmPass=0,nodes=0;
struct Pair {int i,j,cost,cap;};
// Exhaustive necessary-condition relaxation. No graphicality test.
void eval(I L,I S,I T){
 ++checked; if((L&1)||L<2*(N-1)||L*T==S*S)return;++parity;
 I V=L*T-S*S, budget=(32*V)/(843*L);
 int d[N]={},c[N]={},a[N]={},k=0;
 for(int j=1;j<N;j++)if(m[j]){d[k]=j;c[k]=m[j];a[k++]=m[j]*j;}
 int target[N]={};
 int cnt=0,A=0;I lower=0;
 for(int j=0;j<k-1;j++){
   cnt+=c[j];A+=a[j];int l=max({1,A-cnt*(cnt-1),int(L)-A-(N-cnt)*(N-cnt-1),2*cnt-A,2*(N-cnt)-int(L)+A});
   if((l-A)&1)++l; target[j]=l;lower+=I(l)*(d[j+1]-d[j])*(d[j+1]-d[j]);
 }
 if(lower>budget)return;
 ++cutPass;
 vector<int> lo(k),r(k),cap(k),x;
 vector<Pair>ps;
 for(int j=0;j<k;j++){
  int l=max({1,a[j]-c[j]*(c[j]-1),2*c[j]-a[j]});if((l-a[j])&1)++l;lo[j]=l;
  for(int z=j+1;z<k;z++){
   int cp=min({c[j]*c[z],a[j],a[z]});ps.push_back({j,z,(d[j]-d[z])*(d[j]-d[z]),cp});cap[j]+=cp;cap[z]+=cp;
  }
 }
 sort(ps.begin(),ps.end(),[](auto p,auto q){return p.cost>q.cost;});
 x.resize(ps.size());
 auto rec=[&](auto&&self,int h,I D)->void{
  ++nodes;
  for(int j=0;j<k;j++)if(r[j]>a[j]||r[j]+cap[j]<lo[j])return;
  if(h==(int)ps.size()){
    for(int j=0;j<k;j++)if((a[j]-r[j])&1)return;
    for(int j=0;j<k-1;j++){
      int t=0;for(int z=0;z<h;z++)if(ps[z].i<=j&&j<ps[z].j)t+=x[z];if(t<target[j])return;
    }
    ++jdmPass;
    if(843*D*L<32*V){cerr<<"BETTER RELAXATION\n";for(int j=0;j<k;j++)cerr<<d[j]<<":"<<c[j]<<" ";cerr<<D<<" "<<L<<" "<<V<<"\n";exit(2);}
    cout<<"equal:";for(int j=0;j<k;j++)cout<<" "<<d[j]<<":"<<c[j];cout<<" D,L,V="<<D<<","<<L<<","<<V<<" cross";for(int z=0;z<h;z++)cout<<" "<<ps[z].i<<":"<<ps[z].j<<":"<<x[z];cout<<"\n";return;
  }
  auto p=ps[h];cap[p.i]-=p.cap;cap[p.j]-=p.cap;
  int l=max({0,lo[p.i]-r[p.i]-cap[p.i],lo[p.j]-r[p.j]-cap[p.j]});
  int u=min({p.cap,a[p.i]-r[p.i],a[p.j]-r[p.j],int((budget-D)/p.cost)});
  for(int v=l;v<=u;v++){r[p.i]+=v;r[p.j]+=v;x[h]=v;self(self,h+1,D+v*p.cost);r[p.i]-=v;r[p.j]-=v;}
  cap[p.i]+=p.cap;cap[p.j]+=p.cap;
 };
 rec(rec,0,0);
}
void rec(int j,int left,I L,I S,I T){
 if(j==N-1){m[j]=left;eval(L+left*j,S+left*j*j,T+left*j*j*j);return;}
 for(int q=0;q<=left;q++){m[j]=q;rec(j+1,left-q,L+q*j,S+q*j*j,T+q*j*j*j);}
}
int main(){rec(1,N,0,0,0);cout<<"histograms="<<checked<<" nonregular parity="<<parity<<" cut pass="<<cutPass<<" nodes="<<nodes<<" equal joint tables="<<jdmPass<<"\n";return jdmPass!=1;}
