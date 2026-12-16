// Exact conditional C5 fixed-center hit-budget census (Agent 21).
#include <bits/stdc++.h>
using namespace std;
using Mask=unsigned;
int V[2][5][5][5],nvar;
vector<pair<int,int>> fixedEdges;
struct Board{vector<pair<int,int>> e;};
vector<array<int,5>> maps;
void init(){
 for(int side=0;side<2;side++)for(int a=1;a<5;a++)for(int y=0;y<5;y++){
  vector<int> row;for(int x=0;x<5;x++)if(x!=a&&x!=y)row.push_back(V[side][a][y][x]=++nvar);
  for(int x:row)for(int z:row)if(x<z)fixedEdges.push_back({-x,-z});
 }
 for(int a=1;a<5;a++)for(int b=1;b<5;b++)if(b!=1)for(int c=1;c<5;c++)if(c!=2)for(int d=1;d<5;d++)if(d!=3)for(int e=1;e<5;e++)if(e!=4)maps.push_back({a,b,c,d,e});
}
int id(int x){return 2*(abs(x)-1)+(x<0);}
bool check(array<Board,16>& boards,Mask skip){
 int N=2*nvar; vector<vector<int>> g(N),rg(N);
 auto add=[&](int a,int b){int x=id(a),y=id(b);g[x^1].push_back(y);rg[y].push_back(x^1);g[y^1].push_back(x);rg[x].push_back(y^1);};
 for(auto [a,b]:fixedEdges)add(a,b);
 for(int i=0;i<16;i++)if(!(skip>>i&1))for(auto [a,b]:boards[i].e)add(a,b);
 vector<int> order,comp(N,-1);vector<char> vis(N);function<void(int)>dfs=[&](int x){vis[x]=1;for(int y:g[x])if(!vis[y])dfs(y);order.push_back(x);};
 for(int i=0;i<N;i++)if(!vis[i])dfs(i);
 function<void(int,int)> rev=[&](int x,int c){comp[x]=c;for(int y:rg[x])if(comp[y]<0)rev(y,c);};
 int j=0;for(auto it=order.rbegin();it!=order.rend();it++)if(comp[*it]<0)rev(*it,j++);
 for(int i=0;i<N;i+=2)if(comp[i]==comp[i+1])return false;
 return true;
}
int main(int argc,char**argv){
 init();int cap=argc>1?atoi(argv[1]):12;int checked=0,passed=0,patterns=0;map<int,int> hist;
 int lo=argc>2?atoi(argv[2]):0,hi=argc>3?atoi(argv[3]):maps.size();
 vector<array<int,5>> perms;array<int,5> p={0,1,2,3,4};do{perms.push_back(p);}while(next_permutation(p.begin()+1,p.end()));
 auto rename=[](auto m,auto p){array<int,5> n;for(int x=0;x<5;x++)n[p[x]]=p[m[x]];return n;};
 for(int li=lo;li<hi;li++){
  auto L=maps[li];if(any_of(perms.begin(),perms.end(),[&](auto p){return rename(L,p)<L;}))continue;
  vector<array<int,5>> stab;for(auto p:perms)if(rename(L,p)==L)stab.push_back(p);
  for(auto R:maps){if(any_of(stab.begin(),stab.end(),[&](auto p){return rename(R,p)<R;}))continue;patterns++;
   array<Board,16> B;Mask must=0;
   for(int a=1;a<5;a++)for(int c=1;c<5;c++){
    int i=4*(a-1)+c-1;int A=0,T=0;for(int x=0;x<5;x++)if(x!=a&&L[x]!=a)A|=1<<x;for(int y=0;y<5;y++)if(y!=c&&R[y]!=c)T|=1<<y;
    for(int x=0;x<5;x++)if(A>>x&1)for(int y=0;y<5;y++)if((T>>y&1)&&x!=y)B[i].e.push_back({V[0][a][y][x],V[1][c][x][y]});
    if((int)B[i].e.size()>__builtin_popcount(A)+__builtin_popcount(T))must|=1u<<i;
   }
   int z=__builtin_popcount(must);if(z>cap)continue;checked++;
   vector<int> free;for(int i=0;i<16;i++)if(!(must>>i&1))free.push_back(i);
   bool ok=false;Mask chosen=0;function<void(int,int,Mask)>dfs=[&](int j,int k,Mask m){if(ok)return;if(k==0){if(check(B,m)){ok=true;chosen=m;}return;}if((int)free.size()-j<k)return;for(int l=j;l<=(int)free.size()-k;l++)dfs(l+1,k-1,m|(1u<<free[l]));};
   int opt=z;for(;opt<=cap&&!ok;opt++)dfs(0,opt-z,must);
   if(ok){passed++;hist[opt-1]++;cout<<"PASS forced="<<z<<" cost="<<opt-1<<" skip="<<chosen<<" L=";for(int x:L)cout<<x;cout<<" R=";for(int x:R)cout<<x;cout<<endl;}
  }
 }
 cerr<<"patterns "<<patterns<<" checked "<<checked<<" passed "<<passed<<endl;for(auto [z,n]:hist)cerr<<z<<":"<<n<<" ";cerr<<endl;
 if(cap>=12&&lo==0&&hi==(int)maps.size()){
  assert(patterns==4383&&checked==4383&&passed==4383);
  map<int,int> expected={{4,56},{5,275},{6,872},{7,1283},{8,1006},{9,601},{10,280},{11,10}};assert(hist==expected);
 }
}
