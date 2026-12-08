// Rigorous lower interval transfer, using a common power-of-two scale per horizon.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <vector>
using namespace std;using I=__int128_t;using S=int64_t;using U=uint64_t;
U powi(U n,int t){U z=1;while(t--){assert(z<=numeric_limits<U>::max()/n);z*=n;}return z;}
using Q=array<int,16>;
bool decode(U id,int t,int L,Q&q,int&sent){sent=0;U bits=0;for(int j=0;j<t;j++){q[j]=id%(L+1);id/=L+1;if(q[j]==L)sent++;else{U b=U(1)<<q[j];if(bits&b)return false;bits|=b;}}return true;}
struct Layer{int L,B,t;U N,tailN;vector<S>a;Layer(int t,int L):L(L),B(L+1),t(t),N(powi(B,t)),tailN(powi(B,t-1)),a(N){}};
S floor_shift(I x,int s){I d=I(1)<<s;I y=x>=0?x/d:-((-x+d-1)/d);assert(y>=numeric_limits<S>::min()&&y<=numeric_limits<S>::max());return S(y);}
int main(int argc,char**argv){assert(argc==5);int t=atoi(argv[1]),n=atoi(argv[2]),upper=atoi(argv[3]),maxh=atoi(argv[4]);assert(0<t&&t<n&&n<64&&t<16);int L=min(n,t+1);Layer a(t,L);Q q;int sent;S mx=1;for(U id=0;id<a.N;id++)if(decode(id,t,L,q,sent)){int r=0;while(r<L&&find(q.begin(),q.begin()+t,r)!=q.begin()+t)r++;a.a[id]=upper?t-(n-t)*r:(n-t+1)*r-(t-1);mx=max(mx,abs(a.a[id]));}
 int first=-1,exponent=0;bool prefixes=true;for(int h=1;h<=maxh;h++){
   int K=a.L;L=min(n,t+h+1);Layer b(t,L);int shift=0;I ub=I(n)*mx;while(ub>(I(1)<<59)){ub=(ub+1)/2;shift++;}exponent+=shift;S newmx=1,minv=numeric_limits<S>::max();U states=0,bad=0;array<bool,64>occ{};array<int,64>vac{};array<S,64>w{};array<int,64>g{};
   auto save=[&](U id,I val,int sent){S x=floor_shift(val,shift);b.a[id]=x;newmx=max(newmx,abs(x));if(sent<=n-L){states++;minv=min(minv,x);if(x<(upper?0:1))bad++;}};
   for(U id=0;id<b.tailN;id++)if(decode(id,t-1,L,q,sent)){
      U tail=0,p=1;for(int j=0;j<t-1;j++){tail+=U(min(K,q[j]))*p;p*=K+1;if(q[j]<L)occ[q[j]]=true;}assert(p==a.tailN);
      I total=I(a.a[tail+U(K)*p])*(n-L);int nv=0;
      for(int x=0;x<L;x++)if(!occ[x]){vac[nv++]=x;w[x]=a.a[tail+U(min(K,x))*p];}
      for(int j=0;j<nv;j++){int x=vac[j];g[x]=(j+1<nv?vac[j+1]:L)-x;total+=I(g[x])*w[x];}
      U off=id*b.B;save(off+L,total,sent+1);for(int j=0;j<nv;j++){int x=vac[j];save(off+x,total+I(g[x])*(I(j?w[vac[j-1]]:0)-w[x]),sent);}
      for(int j=0;j<t-1;j++)if(q[j]<L)occ[q[j]]=false;
   }
   a=move(b);mx=newmx;S empty=a.a.back();if(h>=t&&empty<(upper?0:1))prefixes=false;
   if(!bad&&first<0)first=h;
   cout<<"t="<<t<<" n="<<n<<" h="<<h<<" scale=2^"<<exponent<<" states="<<states<<" bad="<<bad<<" min="<<minv<<" empty="<<empty<<endl;
   if(first>=0&&h>=first+t-1){cout<<"FINAL t="<<t<<" n="<<n<<" k="<<first<<" upper="<<upper<<" "<<(prefixes?"PASS":"FAIL_PREFIX")<<endl;return prefixes?0:1;}
 }
 cout<<"FINAL t="<<t<<" n="<<n<<" upper="<<upper<<" FAIL_HORIZON"<<endl;return 1;
}
