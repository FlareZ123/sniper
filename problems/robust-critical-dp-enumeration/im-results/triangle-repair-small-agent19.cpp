// Exact triangle repair certificate for q=5,6,7,8.
// Build: g++ -O3 -std=c++17 triangle-repair-small-agent19.cpp -o check && ./check
#include <algorithm>
#include <cassert>
#include <climits>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
constexpr int N=8;
int val[N][N][N],q;
// Exact min of sum_c val[c][V(c)][T(c)] over two permutations.
int two_assign(){
 int full=(1<<q)-1,S=1<<q;
 vector<int> dp(S*S,INT_MAX/4);dp[0]=0;
 for(int a=0;a<=full;a++)for(int b=0;b<=full;b++){
  int c=__builtin_popcount((unsigned)a);if(c!=__builtin_popcount((unsigned)b)||c==q||dp[a*S+b]==INT_MAX/4)continue;
  for(int v=0;v<q;v++)if(!(a>>v&1))for(int t=0;t<q;t++)if(!(b>>t&1)){
   int &dst=dp[(a|(1<<v))*S+(b|(1<<t))];dst=min(dst,dp[a*S+b]+val[c][v][t]);
  }
 }
 return dp[full*S+full];
}
int min_relax(){int s=0;for(int c=0;c<q;c++){int m=INT_MAX;for(int v=0;v<q;v++)for(int t=0;t<q;t++)m=min(m,val[c][v][t]);s+=m;}return s>0?s:two_assign();}
int path_repair(){
 int best=INT_MAX, n=0, B=q-3,A=(q-2)*B+1;
 // b=0 and x=1. Relabel d,t fixing b so z is identity or (0 z(0)).
 for(int k=0;k<q;k++){
  int z[N];iota(z,z+q,0);swap(z[0],z[k]);
  for(int tb=0;tb<q;tb++)for(int tx=0;tx<q;tx++)if(tb!=tx){
   int D[N][N][N]={};
   for(int c=0;c<q;c++)for(int v=0;v<q;v++)for(int d=1;d<q;d++){
    for(int a=1;a<q;a++)if(a!=c)for(int t=0;t<q;t++)if(t!=d){
     int dif=t==tx?1:t==tb?-(a!=1):(a==1);
     D[c][v][d]+=dif*(q-__builtin_popcount((1u<<a)|(1u<<v)|(1u<<z[t])));
    }
   }
   for(int da=0;da<q;da++){
    // d_a=p^{-1}(b); for each c allow d_b=s^{-1}(c) independently.
    for(int c=0;c<q;c++)for(int v=0;v<q;v++)for(int t=0;t<q;t++){
     int mn=INT_MAX;
     for(int db=0;db<q;db++){
      int sum=0;for(int d=1;d<q;d++)if(d!=t){
       int al=d==da,be=d==db;
       int R=A+B*(al+be)+al*be+(D[c][v][d]>=0?-1+max(al,be):1);
       sum+=R*D[c][v][d];
      }
      mn=min(mn,sum);
     }val[c][v][t]=mn;
    }
    int lo=min_relax();best=min(best,lo);n++;assert(lo>0);
   }
  }
 }
 cout<<"q="<<q<<" path cases="<<n<<" minimum certified lower bound="<<best<<endl;return best;
}
int pair_outer(){
 int B=q-3,lmin=(q-1)*B*B+2*B,lmax=(q-1)*B*B+4*B+2;
 int best=INT_MAX,n=0;
 // b=0,x=P(b)=1; y=R(b),z=R(x).
 for(int y=0;y<q;y++)for(int z=0;z<q;z++)if(y!=z){
  for(int c=0;c<q;c++)for(int sc=0;sc<q;sc++)for(int tc=0;tc<q;tc++){
   int sum=0,na=q-2+(c==0);
   for(int d=1;d<q;d++)if(d!=tc){
    int yi=(y==d||y==sc),zi=(z==d||z==sc);
    int dif=d==1?q-2+(d==sc)-(1-yi):yi-zi;
    sum+=na*dif*(dif>=0?lmin:lmax);
   }
   val[c][sc][tc]=sum;
  }
  int lo=min_relax();best=min(best,lo);n++;assert(lo>0);
 }
 cout<<"q="<<q<<" pair outer cases="<<n<<" minimum certified lower bound="<<best<<endl;return best;
}
int pair_middle(){
 int B=q-3,lmin=(q-1)*B*B+2*B,lmax=(q-1)*B*B+4*B+2;
 // For each moved x=0 -> y=1, sum over b,c,d; minimize over T.
 for(int c=0;c<q;c++)for(int tc=0;tc<q;tc++){
  int sum=0;for(int b=0;b<q;b++)for(int d=0;d<q;d++)if(d!=b&&d!=tc){
   int dif=(b==0||d==0)*((tc==0||d==0)-(tc==1||d==1));
   sum+=(q-2+(b==c))*dif*(dif>=0?lmin:lmax);
  }
  for(int v=0;v<q;v++)val[c][v][tc]=sum;
 }
 int lo=two_assign();assert(lo>0);cout<<"q="<<q<<" pair middle minimum certified lower bound="<<lo<<endl;return lo;
}
int main(){for(q=5;q<=8;q++){path_repair();pair_outer();pair_middle();}}
