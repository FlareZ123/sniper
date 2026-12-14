// Exhaustive exact shared row-space check for the five-exterior equality case.
// Agent1, 2026-12-14. Enumerates every 3-dimensional subspace of F5^5
// in its unique reduced row-echelon basis and tests all projected systems.
// Input: number of systems; for each, number of modes, number of rows,
// and rows of (5 * modes) coefficients followed by their right-hand side.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Vec=vector<int>;using Mat=vector<Vec>;
struct System{int modes;Mat a;};
vector<System> S;uint8_t submul[5][5][5];int inverses[]={0,1,3,2,4};
long long tested=0,survivors=0;vector<int> fails;
bool consistent(const System&s,const array<array<int,5>,3>&W){
 int n=3*s.modes;vector<vector<uint8_t>> B(n);vector<uint8_t> row(n+1);
 for(auto&old:s.a){
  for(int m=0;m<s.modes;m++)for(int l=0;l<3;l++){
   int val=0;for(int j=0;j<5;j++)val+=old[5*m+j]*W[l][j];row[3*m+l]=val%5;
  }
  row[n]=old.back();int i;
  for(i=0;i<n;i++)if(row[i]){
   int x=row[i];if(B[i].empty()){
    int inv=inverses[x];for(int j=i;j<=n;j++)row[j]=row[j]*inv%5;B[i]=row;break;
   }
   row[i]=0;for(int j=i+1;j<=n;j++)row[j]=submul[x][B[i][j]][row[j]];
  }
  if(i==n&&row[n])return false;
 }
 return true;
}
void run(array<array<int,5>,3>&W){
 tested++;for(int q=0;q<int(S.size());q++)if(!consistent(S[q],W)){fails[q]++;return;}
 survivors++;cout<<"survivor "<<survivors;for(auto&r:W){cout<<" [";for(int a:r)cout<<a<<",";cout<<"]";}cout<<"\n";
}
void entries(array<array<int,5>,3>&W,const vector<pair<int,int>>&free,int k){
 if(k==int(free.size())){run(W);return;}
 auto [i,j]=free[k];for(int a=0;a<5;a++){W[i][j]=a;entries(W,free,k+1);}
}
int main(){
 int k;cin>>k;S.resize(k);fails.resize(k);for(auto&s:S){int r;cin>>s.modes>>r;s.a.assign(r,Vec(5*s.modes+1));for(auto&row:s.a)for(int&a:row)cin>>a;}assert(cin);
 for(int x=0;x<5;x++)for(int b=0;b<5;b++)for(int a=0;a<5;a++)submul[x][b][a]=(25+a-x*b)%5;
 for(int a=0;a<3;a++)for(int b=a+1;b<4;b++)for(int c=b+1;c<5;c++){
  array<int,3> piv={a,b,c};array<array<int,5>,3>W={};vector<pair<int,int>>free;
  for(int i=0;i<3;i++){W[i][piv[i]]=1;for(int j=piv[i]+1;j<5;j++)if(j!=a&&j!=b&&j!=c)free.push_back({i,j});}
  entries(W,free,0);
 }
 cout<<"tested "<<tested<<" survive "<<survivors<<"\n";for(int i=0;i<k;i++)cout<<"Q "<<i<<" reject "<<fails[i]<<"\n";
 assert(tested==20306);
}
