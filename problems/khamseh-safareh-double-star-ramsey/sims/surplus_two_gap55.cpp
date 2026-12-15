// Exact universal six-effective-unit three-row gap. No LP solver.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <vector>
using namespace std;
using I=int64_t;
constexpr int MAX=5;
int p;
vector<array<int,MAX>> rows;
int idx[MAX];
I bases=0,positive=0,best_num=1,best_den=1;
void solve() {
 ++bases;
 I m[MAX][MAX+1]{};
 for(int i=0;i<p;i++){for(int j=0;j<p;j++)m[i][j]=rows[idx[i]][j];m[i][p]=1;}
 I prev=1;
 for(int k=0;k<p;k++){
  int piv=k;while(piv<p&&!m[piv][k])++piv;
  if(piv==p)return;
  if(piv!=k)for(int j=0;j<=p;j++)swap(m[piv][j],m[k][j]);
  I d=m[k][k];
  for(int i=0;i<p;i++)if(i!=k){
   I b=m[i][k];
   for(int j=0;j<=p;j++)if(j!=k){
    I v=d*m[i][j]-b*m[k][j];
    assert(v%prev==0);
    m[i][j]=v/prev;
   }
   m[i][k]=0;
  }
  prev=d;
 }
 I signed_den=m[0][0]; assert(signed_den!=0);
 I sign=signed_den>0?1:-1,den=signed_den*sign;
 array<I,MAX>num{};
 for(int i=0;i<p;i++){
  assert(m[i][i]==signed_den);
  for(int j=0;j<p;j++)if(i!=j)assert(m[i][j]==0);
  num[i]=m[i][p]*sign;
 }
 for(int i=0;i<p;i++){
  I v=0;for(int j=0;j<p;j++)v+=rows[idx[i]][j]*num[j];
  assert(v==den);
 }
 for(int i=0;i<p;i++)if(num[i]<=0)return;
 ++positive;
 function<void(int,int,I)> rec=[&](int i,int left,I obj){
  if(i==p){
   I gap=6*den-3*obj;
   if(gap>0){
    assert(8*gap>=den); // gap/(3 den) >= 1/24
    if(gap*best_den<best_num*3*den){best_num=gap;best_den=3*den;}
   }
   return;
  }
  for(int add=0;add<=left;add++)rec(i+1,left-add,obj+(1+add)*num[i]);
 };
 rec(0,5-p,0);
}
void enum_bases(int k,int st){
 if(k==p){solve();return;}
 for(int i=st;i+(p-k)<=int(rows.size());i++){idx[k]=i;enum_bases(k+1,i+1);}
}
int main(){
 const I expected_bases[]={3,36,969,46376,3478761};
 const I expected_positive[]={3,20,330,10985,617866};
 for(p=1;p<=5;p++){
  rows.clear();array<int,MAX>r{};
  function<void(int,int)>gen=[&](int j,int left){
   if(j==p){if(left<3)rows.push_back(r);return;}
   for(int i=0;i<=left;i++){r[j]=i;gen(j+1,left-i);}
  };
  gen(0,3);bases=positive=0;enum_bases(0,0);
  assert(bases==expected_bases[p-1]&&positive==expected_positive[p-1]);
  cout<<"p "<<p<<" rows "<<rows.size()<<" bases "<<bases<<" positive "<<positive<<" cumulative gap "<<best_num<<"/"<<best_den<<"\n";
 }
 assert(24*best_num==best_den);
 cout<<"EXACT SIX-UNIT GAP 1/24 PASS\n";
}
