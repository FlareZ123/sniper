// Exact C++17 certificate for girth-17 corner discharging.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
// Core state 3*b+p: label b, unique selected port p.
// Interface state 2*b+s: label b, selection indicator s at a given port.
bool R[5][4][4];
int support[5][3][3][64];
vector<int> domains[5][3], minimal[5];
bool vbad[5][5][5], ebad[5][5][5][5][5];
int port(int u,int p){return 2*(u/3)+(u%3==p);}
void initialize(){
 for(int l=1;l<=4;l++)for(int x=0;x<(1<<l);x++)if(!(x&(x<<1)))
  for(int b=0;b<2;b++)R[l][2*b+(x&1)][2*(b^((l-__builtin_popcount(x))&1))+(x>>(l-1)&1)]=true;
 for(int l=1;l<=4;l++)for(int p=0;p<3;p++)for(int q=0;q<3;q++)for(int m=0;m<64;m++)
  for(int u=0;u<6;u++)if(m>>u&1)for(int v=0;v<6;v++)if(R[l][port(u,p)][port(v,q)])support[l][p][q][m]|=1<<v;
 for(int l=1;l<=4;l++)for(int p=0;p<3;p++){
  set<int>s;for(int e=0;e<4;e++){int m=0;for(int u=0;u<6;u++)if(R[l][port(u,p)][e])m|=1<<u;s.insert(m);}
  domains[l][p]=vector<int>(s.begin(),s.end());
  if(p==0)for(int m:s){bool min=true;for(int n:s)if(n!=m&&(n&m)==n)min=false;if(min)minimal[l].push_back(m);}
 }
 // An added internal edge can be glued using two compatible exterior domains.
 for(int l=1;l<=4;l++){
  bool rectangle=false;
  for(int m:domains[l][0])for(int n:domains[l][0]){bool ok=true;for(int u=0;u<6;u++)if(m>>u&1)if((support[l][0][0][1<<u]&n)!=n)ok=false;rectangle|=ok;}
  assert(rectangle);
 }
 // Exact singleton and pair nonuniversality tables.
 for(int x=1;x<=4;x++)for(int y=1;y<=4;y++)for(int z=1;z<=4;z++){
  for(int a:domains[x][0])for(int b:domains[y][1])for(int c:domains[z][2])if(!(a&b&c))vbad[x][y][z]=true;
  if(!vbad[x][y][z])assert(1+(2*x-3)+(2*y-3)+(2*z-3)>0);
 }
 for(int l=1;l<=4;l++)for(int x=1;x<=4;x++)for(int y=1;y<=4;y++)for(int z=1;z<=4;z++)for(int w=1;w<=4;w++){
  for(int a:domains[x][1])for(int b:domains[y][2])for(int c:domains[z][1])for(int d:domains[w][2])
   if(!(support[l][0][0][a&b]&(c&d)))ebad[l][x][y][z][w]=true;
  if(!ebad[l][x][y][z][w])assert(2+2*l-1+(2*x-3)+(2*y-3)+(2*z-3)+(2*w-3)>0);
 }
}
bool cycleok(const vector<int>&w,const vector<int>&d){
 int n=w.size();for(int u=0;u<6;u++)if(d[0]>>u&1){int m=1<<u;for(int i=0;i<n-1&&m;i++)m=support[w[i]][2][1][m]&d[i+1];if(support[w[n-1]][2][1][m]>>u&1)return true;}return false;
}
bool universal(const vector<int>&w,const vector<int>&a){
 vector<int>d(w.size());auto rec=[&](auto&&self,int i)->bool{if(i==(int)w.size())return cycleok(w,d);for(int m:minimal[a[i]]){d[i]=m;if(!self(self,i+1))return false;}return true;};return rec(rec,0);
}
int main(){
 initialize();
 const int table[10][4]={{0,-12,-2,-16},{6,0,-9,-16},{1,0,-6,-12},{8,4,-3,-6},{0,0,-6,-12},{9,3,-3,-9},{12,6,0,-6},{12,6,0,-6},{15,9,3,-16},{12,12,32,0}};
 int f[5][5][5]={},k=0;
 for(int x=1;x<=4;x++)for(int y=x;y<=4;y++){for(int a=1;a<=4;a++)f[x][y][a]=f[y][x][a]=table[k][a-1];k++;}
 for(int x=1;x<=4;x++)for(int y=1;y<=4;y++)for(int a=1;a<=4;a++){
  assert(f[x][y][a]+f[y][a][x]+f[a][x][y]==0);assert(f[x][y][a]>=-16);
 }
 assert(42*4-16*10>=0); // all faces of length >=10, including nonsimple walks
 vector<array<int,3>>T;vector<int>F;
 for(int x=1;x<=4;x++)for(int y=1;y<=4;y++)for(int a=1;a<=4;a++)if(vbad[x][y][a]){T.push_back({x,y,a});F.push_back(f[x][y][a]);}
 int m=T.size();vector<vector<int>>N(m);
 for(int i=0;i<m;i++)for(int j=0;j<m;j++){
  auto[p,q,a]=T[i];auto[r,s,b]=T[j];if(q==r&&ebad[q][p][a][s][b])N[i].push_back(j);
 }
 const int expected[5]={732,8608,11461,915,0};
 for(int n=5;n<=9;n++){
  long long total=0;int threshold=42*(6-n);vector<int>w(n),a(n),path(n);
  for(int t=0;t<m;t++){
   // dp[l][v][g] = minimum additional corner charge of l next corners
   // starting after v, ending adjacent to t, with outgoing length sum >=g.
   const int INF=10000;
   int dp[10][64][18];for(int l=0;l<=n;l++)for(int v=0;v<m;v++)for(int g=0;g<=17;g++)dp[l][v][g]=INF;
   for(int v=0;v<m;v++)if(find(N[v].begin(),N[v].end(),t)!=N[v].end())dp[0][v][0]=0;
   for(int l=1;l<n;l++)for(int v=0;v<m;v++)for(int g=0;g<=17;g++)for(int u:N[v]){
    int rest=dp[l-1][u][max(0,g-T[u][1])];if(rest!=INF)dp[l][v][g]=min(dp[l][v][g],F[u]+rest);
   }
   path[0]=t;
   auto rec=[&](auto&&self,int i,int last,int g,int cost)->void{
    if(dp[n-i][last][g]==INF||cost+dp[n-i][last][g]>=threshold)return;
    if(i==n){
     assert(g==0&&find(N[last].begin(),N[last].end(),t)!=N[last].end());
     for(int j=0;j<n;j++){w[j]=T[path[j]][1];a[j]=T[path[j]][2];}
     total++;assert(universal(w,a));return;
    }
    for(int u:N[last]){if(u<t)continue;path[i]=u;self(self,i+1,u,max(0,g-T[u][1]),cost+F[u]);}
   };
   rec(rec,1,t,max(0,17-T[t][1]),F[t]);
  }
  assert(total==expected[n-5]);cout<<"face length "<<n<<": "<<total<<" negative-charge profiles, all universally extendable\n";
 }
 cout<<"PASS girth-17 corner certificate\n";
}
