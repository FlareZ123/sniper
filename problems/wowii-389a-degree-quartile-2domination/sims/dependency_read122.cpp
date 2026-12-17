// Exact bounded shared-seed certificate; Python generates all multihypergraphs.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <map>
#include <chrono>
using namespace std;
using I=__int128_t;
using L=long long;
const int N=8, MAXD=40;
struct State {array<int,N> j; L w;};
struct Prof {int n=0; array<array<array<L,3>,MAXD+1>,MAXD+1> maxq{}; vector<array<L,3>> q;};
Prof pp[5];
int r,R,pn,pd;
L powL(L a,int b){L x=1;while(b--)x*=a;return x;}
I powI(I a,int b){I x=1;while(b--)x*=a;return x;}
I capA,capB,den;
long long nodes;
array<int,N> h,lo,hi;
vector<State> states;
pair<I,I> eval() {
 array<array<L,3>,N> qs;
 for(int i=0;i<r;i++)qs[i]=pp[h[i]].maxq[lo[i]][hi[i]];
 I A=0,B=0;
 for(auto const& st:states){
  L q[N]; I pre[N+1],suf[N+1]; pre[0]=1;suf[r]=1;
  for(int i=0;i<r;i++){q[i]=qs[i][st.j[i]];pre[i+1]=pre[i]*q[i];}
  for(int i=r-1;i>=0;i--)suf[i]=suf[i+1]*q[i];
  I a=pre[r],b=-(r-1)*a;
  for(int i=0;i<r;i++)b+=R*pre[i]*suf[i+1];
  A+=I(st.w)*a;B+=I(st.w)*b;
 }
 return {A,B};
}
void visit(){
 nodes++;
 auto [A,B]=eval();
 if(A*R<=capA*den && B*R<=capB*den)return;
 int k=-1,span=-1;
 for(int i=0;i<r;i++)if(hi[i]-lo[i]>1){int s=hi[i]-lo[i];if(s>span){span=s;k=i;}}
 if(k<0){cerr<<"Bound failed for r="<<r<<"\n";abort();}
 int l=lo[k],u=hi[k],mid=(l+u)/2;
 hi[k]=mid;visit();hi[k]=u;lo[k]=mid;visit();lo[k]=l;
}
int main(){
 ios::sync_with_stdio(false);cin.tie(nullptr);
 int cap,maxr;cin>>pn>>pd>>R>>cap>>maxr;
 assert(pn==1&&pd==4&&R==1000&&cap<=3&&maxr<=8);
 for(int k=1;k<=cap;k++){
  auto &v=pp[k];cin>>v.n;assert(v.n>0&&v.n<MAXD);v.q.resize(v.n);
  for(auto &q:v.q)for(int j=0;j<3;j++){cin>>q[j];assert(q[j]>=0&&q[j]<=R);}
  for(int l=0;l<v.n;l++){array<L,3> a{};for(int u=l+1;u<=v.n;u++){for(int j=0;j<3;j++)a[j]=max(a[j],v.q[u-1][j]);v.maxq[l][u]=a;}}
 }
 for(r=2;r<=maxr;r++){
  int count,initialA,initialB;cin>>count>>initialA>>initialB;capA=initialA;capB=initialB;nodes=0;
  auto start=chrono::steady_clock::now();
  for(int t=0;t<count;t++){
   int m;cin>>m;assert(m<=12);vector<int> pat(m);for(int &v:pat)cin>>v;
   h.fill(0);for(int v:pat)for(int i=0;i<r;i++)h[i]+=(v>>i)&1;
   for(int i=0;i<r;i++){assert(h[i]>0&&h[i]<=cap);lo[i]=0;hi[i]=pp[h[i]].n;}
   map<array<int,N>,L> ws;
   for(int z=0;z<(1<<m);z++){
    int k=__builtin_popcount((unsigned)z);array<int,N> j{};
    for(int a=0;a<m;a++)if((z>>a)&1)for(int i=0;i<r;i++)j[i]=min(2,j[i]+((pat[a]>>i)&1));
    ws[j]+=powL(pn,k)*powL(pd-pn,m-k);
   }
   states.clear();for(auto [j,w]:ws)states.push_back({j,w});den=powI(pd,m)*powI(R,r);
   visit();
  }
  cout<<"r "<<r<<" patterns "<<count<<" caps(thousandths) "<<(long long)capA<<" "<<(long long)capB<<" nodes "<<nodes<<" time "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
 }
 assert(cin.good() || cin.eof());
}
