#include <vector>
#include <algorithm>
#include <numeric>
#include <iostream>
#include <cstdint>
using namespace std;
using I=int64_t;
using Row=vector<I>;
vector<Row> options(int n,int E,int i){vector<Row> out;Row r(n);r[i]=1;auto dfs=[&](auto&&self,int j,int k)->void{if(j==n){if(k==0)out.push_back(r);return;}if(j==i){self(self,j+1,k);return;}for(int t=0;t<=k;t++){r[j]=-t;self(self,j+1,k-t);}r[j]=0;};dfs(dfs,0,E);return out;}
struct Quot {vector<Row> m;bool independent;};
Quot quotient(const vector<Row>& A){int n=A[0].size();vector<Row> m(n,Row(n));bool ind=false;for(int x=0;x<n;x++)for(int y=x+1;y<n;y++){m[x][y]=A[0][x]*A[1][y]-A[0][y]*A[1][x];if(m[x][y])ind=true;}return {m,ind};}
I rowgcd(const Quot&q,const Row&o,const Row&A,int n){Row r=o;for(int i=0;i<n;i++)r[i]-=A[i];I g=0;for(int x=0;x<n;x++)for(int y=x+1;y<n;y++)for(int z=y+1;z<n;z++){I a=q.m[x][y]*r[z]-q.m[x][z]*r[y]+q.m[y][z]*r[x];g=gcd(g,a);if(g==1)return 1;}return g;}
bool sorted1(const Row&a){for(int i=4;i<(int)a.size();i++)if(a[i]<a[i-1])return false;return true;}
bool sorted2(const Row&a,const Row&b){for(int i=4;i<(int)a.size();i++)if(a[i]==a[i-1]&&b[i]<b[i-1])return false;return true;}
bool sorted3(const Row&a,const Row&b,const Row&c){for(int i=4;i<(int)a.size();i++)if(a[i]==a[i-1]&&b[i]==b[i-1]&&c[i]<c[i-1])return false;return true;}
bool covers(const Row&a,const Row&b,const Row&c){for(int i=0;i<(int)a.size();i++)if(!a[i]&&!b[i]&&!c[i])return false;return true;}
void scan(int n,int E=3){vector<vector<Row>> opts;for(int i=0;i<n;i++)opts.push_back(options(n,E,i));vector<int> global(101);uint64_t can=0,ind=0,passed=0,rowsTested=0;
 for(const auto&a:opts[0]){if(!sorted1(a))continue;
  for(const auto&b:opts[1]){if(!sorted2(a,b))continue;
   for(const auto&c:opts[2]){if(!sorted3(a,b,c)||!covers(a,b,c))continue;can++;
    Row ba=b,ca=c;for(int j=0;j<n;j++){ba[j]-=a[j];ca[j]-=a[j];}auto q=quotient({ba,ca});if(!q.independent)continue;ind++;
    vector<int> poss;for(int d=2;d<=100;d++)poss.push_back(d);
    for(int i=3;i<n&&!poss.empty();i++){
     vector<int> valid(101);int count=0;
     for(const auto&r:opts[i]){I g=rowgcd(q,r,a,n);rowsTested++;for(int d:poss)if(!valid[d]&&g%d==0){valid[d]=1;count++;}if(count==(int)poss.size())break;}
     poss.erase(remove_if(poss.begin(),poss.end(),[&](int d){return !valid[d];}),poss.end());
    }
    if(!poss.empty()){passed++;for(int d:poss)global[d]=1;}
   }
  }
 }
 cout<<"n="<<n<<" E="<<E<<" opts="<<opts[0].size()<<" canonical="<<can<<" independent="<<ind<<" pass="<<passed<<" rowsTested="<<rowsTested<<" d=";for(int d=2;d<=100;d++)if(global[d])cout<<d<<",";cout<<"\n"<<flush;
}
int main(){for(int n=5;n<=12;n++)scan(n);}
