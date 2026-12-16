#include <array>
#include <bitset>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <numeric>
#include <vector>
#include <cstdlib>
using namespace std;
constexpr int K=1024;
using Bits=bitset<K>;
struct Counts {uint64_t bases=0,shapes=0,placements=0,overlaps=0,survivors=0; Counts& operator+=(const Counts&o){bases+=o.bases;shapes+=o.shapes;placements+=o.placements;overlaps+=o.overlaps;survivors+=o.survivors;return *this;}};
int main(int argc,char**argv){
 int m=argc>=2?atoi(argv[1]):4; if(m<3||m>7)return 2;
 const int g0=2*m-2; Counts total;
 for(int L=m;L<=g0;++L){
  if(argc>=3&&atoi(argv[2])!=L)continue;
  vector<int>B(m);B.front()=0;B.back()=L;
  function<void(int,int)> choices=[&](int i,int lo){
   if(i<m-1){for(int b=lo;b<=L-(m-1-i);++b){B[i]=b;choices(i+1,b+1);}return;}
   int gcdB=0;for(int b:B)gcdB=gcd(gcdB,b);if(gcdB!=1)return;
   vector<int> ref;for(auto it=B.rbegin();it!=B.rend();++it)ref.push_back(L-*it);if(B>ref)return;
   bool adj=false;for(int j=1;j<m;++j)adj|=B[j]==B[j-1]+1;assert(adj);
   const int M=3*L+1;
   assert(m*M+(m-1)*(L-1)+2*L<K);
   vector<int> W;for(int c=-L;c<=2*L;++c){bool present=false;
    for(int a:B)for(int b:B)for(int e:B)present|=(a+b-e==c);
    bool isB=false;for(int b:B)isB|=(b==c);
    if(present&&!isB)W.push_back(c);
   }
   Counts cnt;vector<int> lengths(m),gaps(m),expanded(m);
   auto sums=[&](const Bits&a){Bits s;for(int b:B)s|=a<<b;return s;};
   auto scan=[&](int R){
    ++cnt.shapes;Bits A; vector<int> occ;int end=0;
    for(int j=0;j<R;++j){int start=end+gaps[j];end=start+expanded[j];for(int k=start;k<end;++k){A.set(k);occ.push_back(k);}}
    if(int(occ.size())<2*m)return;
    Bits S=sums(A);assert(int(S.count()-A.count())==g0);
    Bits T=A;for(int b:B)T&=A>>b;
    if(T.none())return;
    cnt.placements+=T.count();
    Bits P,F;
    for(int w:W){
     Bits U=w>=0?(A>>w):(A<<(-w));U&=T;
     if(U.none())continue;
     P|=U;
     Bits D=A&~(w>=0?(S>>w):(S<<(-w)));
     size_t d=D.count();
     if(d<size_t(m))F|=U;
    }
    cnt.overlaps+=P.count();Bits good=P&~F;cnt.survivors+=good.count();
    if(good.any()){
     for(int t:occ)if(good[t]){cout<<"SURVIVOR B=";for(int b:B)cout<<b<<",";cout<<" t="<<t<<" A=";for(int z:occ)cout<<z<<",";cout<<"\n";}
    }
   };
   function<void(int,int)> expand=[&](int j,int R){if(j==R){scan(R);return;}int a=lengths[j];for(int len=a;len<=(a==L?M:a);++len){expanded[j]=len;expand(j+1,R);}};
   function<void(int,int,int,Bits)> base=[&](int R,int end,int N,Bits A){int g=int(sums(A).count())-N;if(g>g0)return;
    if(g==g0){++cnt.bases;expand(0,R);}if(R==m)return;
    for(int gap=(R?1:0);gap<=(R?L-1:0);++gap)for(int len=1;len<=L;++len){int start=end+gap;Bits next=A;for(int j=start;j<start+len;++j)next.set(j);lengths[R]=len;gaps[R]=gap;base(R+1,start+len,N+len,next);}
   };
   base(0,0,0,Bits());
   cout<<"B=";for(int b:B)cout<<b<<",";cout<<" bases="<<cnt.bases<<" shapes="<<cnt.shapes<<" placements="<<cnt.placements<<" overlaps="<<cnt.overlaps<<" survivors="<<cnt.survivors<<endl;
   total+=cnt;
  };choices(1,1);
 }
 cout<<"TOTAL m="<<m<<" bases="<<total.bases<<" shapes="<<total.shapes<<" placements="<<total.placements<<" overlaps="<<total.overlaps<<" survivors="<<total.survivors<<endl;
 return total.survivors?1:0;
}
