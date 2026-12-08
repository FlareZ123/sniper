#include <array>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using Mask=uint32_t;
struct Res{int connected=0,withroot=0,unique=0;map<vector<int>,int> types;};
vector<int> canon(int n,int p,int root,const int (&d)[9][9]){
  vector<int> left,right;int q=n-p;for(int u=0;u<n;++u) if(u!=root) (d[root][u]%2==0?left:right).push_back(u);
  vector<int> best; do{do{vector<int> code;code.push_back(left.size()+1);code.push_back(right.size());for(int v:right)code.push_back(d[root][v]==1);for(int u:left)for(int v:right)code.push_back(d[u][v]==1);if(best.empty()||code<best)best=code;}while(next_permutation(right.begin(),right.end()));}while(next_permutation(left.begin(),left.end()));return best;
}
int main(){for(int n=2;n<=8;++n){Res R;for(int p=1;p<=n/2;++p){int q=n-p;for(Mask m=0;m<(1u<<(p*q));++m){if(__builtin_popcount(m)<n-1)continue;int d[9][9];for(int i=0;i<n;++i)for(int j=0;j<n;++j)d[i][j]=(i==j?0:n+1);for(int i=0;i<p;++i)for(int j=0;j<q;++j)if((m>>(i*q+j))&1)d[i][j+p]=d[j+p][i]=1;for(int k=0;k<n;++k)for(int i=0;i<n;++i)for(int j=0;j<n;++j)d[i][j]=min(d[i][j],d[i][k]+d[k][j]);bool conn=true;for(int i=0;i<n;++i)conn&=d[0][i]<=n-1;if(!conn)continue;++R.connected;int nr=0,r=-1;for(int i=0;i<n;++i){bool ok=true;for(int j=0;j<n&&ok;++j)for(int k=j+1;k<n&&ok;++k){int cnt=0;for(int t=0;t<n;++t)cnt+=(d[i][t]+d[t][j]==d[i][j]&&d[i][t]+d[t][k]==d[i][k]&&d[j][t]+d[t][k]==d[j][k]);ok=(cnt==1);}if(ok){++nr;r=i;}}if(nr)++R.withroot;if(nr==1){++R.unique;++R.types[canon(n,p,r,d)];}}}cout<<n<<" connected="<<R.connected<<" withroot="<<R.withroot<<" unique="<<R.unique<<" types="<<R.types.size()<<'\n';for(auto &[c,k]:R.types){cout<<"  ";for(int x:c)cout<<x;cout<<" multiplicity="<<k<<'\n';}}}
