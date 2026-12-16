// Exact exclusion of rational positive weight-7 cycles of mean < 11/2.
// C++17; q capped at 16 for bounded 128-bit arithmetic.
#include <iostream>
#include <vector>
#include <algorithm>
#include <numeric>
#include <cstdint>
#include <cstdlib>
using namespace std; using I=__int128_t; using ll=long long;
const ll P=7; int q,B; vector<int>d; vector<I> pw;ll leaves, nodes, candidates;
void test(I a,I e){
  ++leaves; I tr=a+e;
  for(int k=0;k<=q;k++)if(tr==pw[k]+pw[q-k])++candidates;
}
void rec(int j,int sum,int maxd,I a,I b,I c,I e,I D,I Dprev){
  ++nodes;if(j==q){if((ll)d.back()*d.front()>P)test(a,e);return;}
  int remain=q-j;
  // Positive full cyclic orbit implies integer-started prefix has a larger positive pivot D/Dprev.
  // Remaining digits sum > P*Dprev/D + (remain-1)*2sqrt(P), use strict rational lower bound 529/100.
  if(j>0 && I(100*(B-sum)-529*(remain-1))*D<=I(100*P)*Dprev)return;
  int lo=1;if(j>0){lo=int(P*Dprev/D)+1;lo=max(lo,int(P/d.back())+1);}
  int hi=min(maxd,B-sum-(remain-1));
  if(j==0)lo=7;
  for(int z=lo;z<=hi;z++){
    I nd=(j==0?I(z):z*D-P*Dprev);if(nd<=0)continue;
    d.push_back(z);
    rec(j+1,sum+z,j==0?z:maxd,z*a-P*c,z*b-P*e,a,b,nd,j==0?I(1):D);
    d.pop_back();
  }
}
int main(int argc,char**argv){
  int maxq=argc>1?atoi(argv[1]):16;
  if(maxq<2||maxq>16)return 2;
  pw={1};for(int i=1;i<=maxq;i++)pw.push_back(P*pw.back());
  ll totalnodes=0,totalleaves=0;
  for(q=2;q<=maxq;q++){
    B=(11*q-1)/2;leaves=nodes=candidates=0;
    rec(0,0,B,1,0,0,1,1,0);
    cout<<"q="<<q<<" B="<<B<<" nodes="<<nodes<<" leaves="<<leaves
        <<" trace_matches="<<candidates<<endl;
    if(candidates)return 1;
    totalnodes+=nodes;totalleaves+=leaves;
  }
  cout<<"total nodes="<<totalnodes<<" total leaves="<<totalleaves<<" PASS"<<endl;
}
