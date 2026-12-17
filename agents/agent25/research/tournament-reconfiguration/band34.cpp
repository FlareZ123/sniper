#include <array>
#include <vector>
#include <iostream>
#include <cstdint>
#include <queue>
using namespace std;
using Mask=unsigned;
struct Result {bool pass; vector<Mask> path;};
Result reach(int n, const array<Mask,10>& a,Mask A,Mask B, bool getPath=false){
  int N=1<<n;
  bool good[1024]={};
  vector<Mask> states;
  for(Mask m=0;m<(Mask)N;++m){int p=__builtin_popcount(m);if(p<3||p>4)continue; bool ok=true; for(Mask t=m;t;t&=t-1){int i=__builtin_ctz(t); Mask other=m^(1u<<i);Mask jmask=a[i]&other;while(jmask){int j=__builtin_ctz(jmask);jmask&=jmask-1; if(a[j]&other&~a[i]&(N-1)){ok=false;break;}}if(!ok)break;} if(ok)good[m]=true;}
  // Correct triangle test: for an arc i->j, a[j] reaches a vertex l
  // not in a[i] and different from i, so l->i. other excludes i.
  int prev[1024];fill(prev,prev+N,-1);prev[A]=A; Mask q[1024];int h=0,t=0;q[t++]=A;
  if(!good[A]||!good[B])abort();
  auto add=[&](Mask m, Mask from){if(good[m]&&prev[m]<0){prev[m]=from;q[t++]=m;}};
  while(h<t){Mask m=q[h++];if(m==B){vector<Mask> path;if(getPath){for(Mask x=B;;x=prev[x]){path.push_back(x);if(x==A)break;}}return {true,path};}
    int p=__builtin_popcount(m);
    if(p==4){for(Mask s=m;s;s&=s-1)add(m^(s&-s),m);}else{
      for(Mask s=(N-1)^m;s;s&=s-1)add(m|(s&-s),m);
      for(Mask s=m;s;s&=s-1){int i=__builtin_ctz(s);for(Mask v=a[i]&~m;v;v&=v-1)add((m^(1u<<i))|(v&-v),m);}
    }
  }
  return {false,{}};
}
int main(){
  long long total=0;
  for(int t=0;t<=4;++t){long long checked=0;for(Mask U=0;U<16;++U)if(__builtin_popcount(U)==t)for(Mask V=0;V<16;++V)if(__builtin_popcount(V)==t){
    // Fix A's order 0,1,2,3; identify intersection in ascending order in B.
    vector<int> common;for(int i=0;i<4;i++)if(U>>i&1)common.push_back(i);int c=0,off=4;vector<int> B;for(int j=0;j<4;j++)B.push_back(V>>j&1?common[c++]:off++);
    int n=off;array<Mask,10> fixed{};for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)fixed[i]|=1u<<j;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)fixed[B[i]]|=1u<<B[j];
    vector<pair<int,int>> free;for(int i=0;i<4;i++)if(!(U>>i&1))for(int j=4;j<n;j++)free.push_back({i,j}); Mask bm=0;for(int x:B)bm|=1u<<x;
    for(Mask f=0;f<(1u<<free.size());++f){array<Mask,10>a=fixed;for(unsigned p=0;p<free.size();++p){auto [i,j]=free[p];if(f>>p&1)a[i]|=1u<<j;else a[j]|=1u<<i;}
      if(!reach(n,a,15,bm).pass){cerr<<"FAIL t="<<t<<" U="<<U<<" V="<<V<<" f="<<f<<" masks ";for(int i=0;i<n;++i)cerr<<a[i]<<",";cerr<<" B="<<bm<<"\n";return 1;}checked++;
    }
  }total+=checked;cout<<"intersection "<<t<<" checked "<<checked<<endl;}
  cout<<"TOTAL "<<total<<endl;
}
