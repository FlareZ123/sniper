import sys
from pathlib import Path
src=Path(sys.argv[1]).read_text()
s=src.replace('unordered_map<U,int> mem[6];','''unordered_map<U,int> mem[6];
 static constexpr int K=12;
 const int lamb[K]={-3,-2,-1,1,2,-6,-8,-10,-12,-16,-20,-24};
 const int tau[K]={0,0,0,0,0,2,2,2,2,4,4,4};
 array<unordered_map<U,array<int,K>>,6> dualmem;
 int subset[6][1024][64]={};
 vector<int> supp;
 bool usehall=true;''')
s=s.replace('pc[z].push_back(cost(pat[z][i]));','''pc[z].push_back(cost(pat[z][i]));for(int u=1;u<64;u++)for(int a=0;a<6;a++)if(u>>a&1)subset[z][i][u]+=pat[z][i][a];''')
s=s.replace('upper[z][r]=u;lower[z][r]=r<h[z];','if(z==0&&r>=1)u=min(u,5);upper[z][r]=u;lower[z][r]=r<h[z];')
s=s.replace('v=move(reordered);mask=move(masks);','v=move(reordered);mask=move(masks);for(auto&x:v){int m=0;for(int z=0;z<6;z++)if(x[z]>0)m|=1<<z;supp.push_back(m);}')
pos=s.index(' int deficit(')
s=s[:pos]+''' array<int,K> dualmin(int z,vector<int>a){sort(a.rbegin(),a.rend());U key=1;for(int x:a)key=key*20+x;auto it=dualmem[z].find(key);if(it!=dualmem[z].end())return it->second;int k=a.size();array<int,K> ans{};
  for(int d=0;d<K;d++){int dp[14][20],nd[14][20];for(int j=0;j<14;j++)fill(dp[j],dp[j]+20,INF);dp[0][19]=0;
   for(int r=0;r<13;r++){for(int j=0;j<=k;j++)fill(nd[j],nd[j]+20,INF);for(int j=0;j<=min(r,k);j++){int best=INF;for(int x=19;x>=0;x--){best=min(best,dp[j][x]);if(best==INF||x<lower[z][r]||x>upper[z][r])continue;int val=best+pen[z][r][x]+(lamb[d]+tau[d]*r)*x;nd[j][x]=min(nd[j][x],val);if(j<k&&a[j]==x)nd[j+1][x]=min(nd[j+1][x],val);}}for(int j=0;j<=k;j++)copy(nd[j],nd[j]+20,dp[j]);}
   ans[d]=*min_element(dp[k],dp[k]+20);
  }if(dualmem[z].size()<100000)dualmem[z][key]=ans;return ans;
 }
 int dualslack(int M,int delta){array<int,K> sum{};for(int z=0;z<6;z++){vector<int>a;for(int i:path)a.push_back(v[i][z]);auto q=dualmin(z,move(a));for(int d=0;d<K;d++){if(q[d]>=INF)return -1;sum[d]+=q[d];}}
  int ans=INF;for(int d=0;d<K;d++){int rhs=2*(352-M)+702*tau[d]+247*lamb[d]-sum[d];if(rhs<0)return -1;ans=min(ans,rhs/(2+tau[d])-delta);}return ans;
 }
 int hall(Opt&op,int i){if(!usehall)return arc(op);int cnt[64]={};for(int j:path)cnt[supp[j]]++;cnt[supp[i]]++;for(int z=0;z<6;z++)for(int u=0;u<64;u++)if(u>>z&1)cnt[u]+=cnt[u^(1<<z)];vector<int> us;for(int u=1;u<63;u++)if(cnt[u])us.push_back(u);
  for(int b=0;b<6;b++){for(int a:elems(op[b])){bool ok=true;for(int u:us)if(subset[b][a][u]<cnt[u]){ok=false;break;}if(!ok)clear(op[b],a);}if(!nonempty(op[b]))return INF;}return arc(op);
 }
''' +s[pos:]
s=s.replace('slack-=((rpc+1)/2);if(slack<0)', 'slack-=((rpc+1)/2);slack=min(slack,dualslack(M,pathdef()));if(slack<0)')
s=s.replace('int mm=arc(o);if(mm>cap){optprune++;continue;}path.push_back(i);','int mm=hall(o,i);if(mm>cap){optprune++;continue;}path.push_back(i);')
# Replace expensive large stack field by heap allocation: solver object allocated on stack in original main.
s=s.replace('int subset[6][1024][64]={};','array<vector<array<int,64>>,6> subset;')
s=s.replace('pc[z].push_back(cost(pat[z][i]));for(int u=', 'pc[z].push_back(cost(pat[z][i]));subset[z].push_back({});for(int u=')
Path(sys.argv[2]).write_text(s)
