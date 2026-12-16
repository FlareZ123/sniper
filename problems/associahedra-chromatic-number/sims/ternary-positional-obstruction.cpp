#define main wood_checker_main
#include "wood-state-quotient.cpp"
#undef main
#include <numeric>
struct DSU{vector<int> p,sz,par;DSU(int n):p(n),sz(n,1),par(n){iota(p.begin(),p.end(),0);}pair<int,int> find(int x){if(p[x]==x)return {x,0};auto [r,v]=find(p[x]);par[x]^=v;p[x]=r;return {r,par[x]};}bool edge(int x,int y){auto [r,a]=find(x);auto [s,b]=find(y);if(r==s)return a!=b;if(sz[r]<sz[s])swap(r,s);p[s]=r;par[s]=1^a^b;sz[r]+=sz[s];return true;}};
int main(int argc,char**argv){int n=argc>1?atoi(argv[1]):9;assert(n>=2&&n<=10);gen(n);vector<int> pow3(n+1,1);for(int i=1;i<=n;i++)pow3[i]=3*pow3[i-1];int caseNo=0;
vector<vector<int>> expected={{0},{72,162,198,108,0},{78,204,414,420,102,0},{81,222,480,504,96,0}};
for(auto [e,d,t]:vector<array<int,3>>{{1,1,0},{1,-1,0},{-1,-1,0},{-1,-1,1}}){cout<<"case "<<e<<","<<d<<","<<t<<endl;int tab[3][3];for(int a=0;a<3;a++)for(int b=0;b<3;b++)tab[a][b]=(e*a+d*b+t+6)%3;
vector<vector<uint8_t>> good(n+1);good[1].resize(3);for(int k=2;k<=n;k++){int count=pow3[k];good[k].resize(count);int inherited=0, newGood=0;for(int w=0;w<count;w++){if(good[k-1][w/3]||good[k-1][w%pow3[k-1]]){good[k][w]=1;inherited++;continue;}vector<vector<vector<uint8_t>>> r(k,vector<vector<uint8_t>>(k+1));for(int i=0;i<k;i++)r[i][1]={(uint8_t)(w/pow3[i]%3)};for(int m=2;m<=k;m++)for(int i=0;i+m<=k;i++)for(auto a:T[m])r[i][m].push_back(tab[r[i][a.k][a.i]][r[i+a.k][m-a.k][a.j]]);DSU uf(T[k].size());for(auto [x,y]:E[k])if(r[0][k][x]==r[0][k][y]&&!uf.edge(x,y)){good[k][w]=1;newGood++;break;}}
int bad=count-inherited-newGood;cout<<k<<" words="<<count<<" inherited="<<inherited<<" new="<<newGood<<" bad="<<bad<<endl;
if(k>=4)assert(bad==expected[caseNo].at(k-4));
if(!bad)break;}caseNo++;}
}
