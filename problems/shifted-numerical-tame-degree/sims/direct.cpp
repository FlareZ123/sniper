#include <algorithm>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
// Exact independent computation: unbounded coin DP on actual shifted atoms,
// no normalization by offsets, and maximum bullet length for allowed support.
int main(){
 int n,m;while(cin>>n>>m){vector<int>g(m);for(auto& x:g){cin>>x;x+=n;}
 int U=n*g.back()+2*g.back();vector<int>mn(U+1,1000000000);mn[0]=0;int run=0,F=-1,limit=0;
 for(int x=1;x<=U;x++){for(int y:g)if(x>=y)mn[x]=min(mn[x],mn[x-y]+1);if(mn[x]>=1000000000){F=x;run=0;}else run++;if(run>=n&&limit==0)limit=F+2*g.back();if(limit>0&&x>=limit)break;}
 assert(limit>0&&limit<=U);
 auto in=[&](int x){return x>=0&&mn[x]<1000000000;};
 vector<vector<int>> masks(1<<m);int ans=0;
 for(int j=0;j<m;j++)for(int s=g[j];s<=limit;s++)if(in(s-g[j])){
   int mask=0;for(int i=0;i<m;i++)if(i!=j&&!in(s-g[j]-g[i]))mask|=1<<i;
   if(!mask)continue;
   auto &v=masks[mask];if(v.empty()){
    v.assign(limit+1,-1000000000);v[0]=0;
    for(int x=1;x<=limit;x++)for(int i=0;i<m;i++)if((mask>>i&1)&&x>=g[i])v[x]=max(v[x],v[x-g[i]]+1);
   }
   if(v[s]>0)ans=max(ans,max(v[s],1+mn[s-g[j]]));
 }
 cout<<n<<" "<<ans<<" "<<F<<"\n"<<flush;
 }
}
