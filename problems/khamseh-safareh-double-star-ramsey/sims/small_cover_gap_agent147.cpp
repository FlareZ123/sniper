// Exhaustive exact small row-sum cover-gap checks.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using I=std::int64_t;
using Row=std::array<I,5>;
using Mat=std::array<Row,5>;
int n,target,rs,ws;
std::vector<Row> rows,weights;
std::array<int,5> choice;
I tested,nonsingular,positive,below,gap_num,gap_den;
I det(Mat a){
 I sign=1,prev=1;
 for(int k=0;k<n-1;++k){
  int p=k;while(p<n&&a[p][k]==0)++p;if(p==n)return 0;
  if(p!=k){std::swap(a[p],a[k]);sign=-sign;}
  I pivot=a[k][k];
  for(int i=k+1;i<n;++i){
   for(int j=k+1;j<n;++j){I q=a[i][j]*pivot-a[i][k]*a[k][j];assert(q%prev==0);a[i][j]=q/prev;}
   a[i][k]=0;
  }
  prev=pivot;
 }
 return sign*a[n-1][n-1];
}
void rowgen(Row&r,int i,int rem){
 if(i==n){if(std::accumulate(r.begin(),r.begin()+n,I(0))>0)rows.push_back(r);return;}
 for(int a=0;a<=rem;++a){r[i]=a;rowgen(r,i+1,rem-a);}
}
void weightgen(Row&r,int i,int rem){
 if(i==n){weights.push_back(r);return;}
 for(int a=1;a<=rem-(n-i-1);++a){r[i]=a;weightgen(r,i+1,rem-a);}
}
void check(){
 ++tested;Mat a{};for(int i=0;i<n;++i)a[i]=rows[choice[i]];
 I d=det(a);if(!d)return;++nonsingular;Row num{};
 for(int j=0;j<n;++j){
  Mat b=a;for(int i=0;i<n;++i)b[i][j]=1;
  num[j]=det(b);if(d<0)num[j]=-num[j];if(num[j]<=0)return;
 }
 ++positive;if(d<0)d=-d;
 for(const Row&w:weights){
  I s=0;for(int j=0;j<n;++j)s+=w[j]*num[j];
  if(s>=target*d)continue;++below;I g=target*d-s;
  if(24*g<d){std::cerr<<"FAIL p="<<n<<" gap="<<g<<"/"<<d<<"\n";std::exit(1);}
  if(g*gap_den<gap_num*d){I q=std::gcd(g,d);gap_num=g/q;gap_den=d/q;}
 }
}
void combinations(int pos,int start){
 if(pos==n){check();return;}
 for(int j=start;j<=int(rows.size())-(n-pos);++j){choice[pos]=j;combinations(pos+1,j+1);}
}
void run(int maxn,int rsum,int wsum,int t,I expected){
 rs=rsum;ws=wsum;target=t;
 tested=nonsingular=positive=below=0;gap_num=target;gap_den=1;
 for(n=1;n<=maxn;++n){
  rows.clear();weights.clear();Row r{};rowgen(r,0,rs);weightgen(r,0,ws);
  I before=tested;combinations(0,0);
  std::cout<<"p="<<n<<" rows="<<rows.size()<<" weights="<<weights.size()<<" matrices="<<tested-before<<"\n";
 }
 assert(tested==expected);assert(gap_num==1&&gap_den==24);
 std::cout<<"PASS matrices="<<tested<<" nonsingular="<<nonsingular<<" positive="<<positive<<" below="<<below<<" minimum_gap="<<gap_num<<"/"<<gap_den<<"\n";
}
int main(){run(5,3,5,2,3526145);run(3,4,3,1,6079);}
