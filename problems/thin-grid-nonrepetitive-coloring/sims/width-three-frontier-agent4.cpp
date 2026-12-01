#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <numeric>
#include <random>
#include <string>
#include <vector>
using namespace std;
using ll=long long;
const string witness="103431324010203040131214401023342120014431302210423031204142030142403231120242031323404213141032120342403121403310142023212304143424301040213032143421030421102043231103314121040203010342404131012143202421030102040213101434042313230043302014240034412034320412103242030141303242021434102314121040203312141203342213101424303132340012403234412101343";
struct Check {
 int n; vector<int> col; vector<array<int,4>> adj; vector<int> deg;
 vector<int> comp,stamp,used,inL,inR;
 int serial=0,cc=0; ll visits=0;
 Check(const string&s):n(s.size()),col(n),adj(n),deg(n),comp(n*n),stamp(n*n),used(n),inL(n),inR(n){
  for(int i=0;i<n;i++){col[i]=s[i]-'0';
   for(int j:{i-3,i+3,i%3?i-1:-1,i%3<2?i+1:-1})if(j>=0&&j<n)adj[i][deg[i]++]=j;}
 }
 template<class F> void next(int s,F f){
  int x=s/n,y=s%n;
  for(int i=0;i<deg[x];i++){int u=adj[x][i];
   for(int j=0;j<deg[y];j++){int v=adj[y][j];if(u!=v&&col[u]==col[v])f(u*n+v,u,v);}}
 }
 bool dfs(int z,int a){
  ++visits;int x=z/n,y=z%n;if(x==a)return true;
  for(int i=0;i<deg[x];i++){int u=adj[x][i];if(used[u])continue;
   for(int j=0;j<deg[y];j++){int v=adj[y][j];if(u==v||used[v]||stamp[u*n+v]!=serial)continue;
    used[u]=used[v]=1;if(dfs(u*n+v,a))return true;used[u]=used[v]=0;}}
  return false;
 }
 bool badcomp(int s){
  ++cc;vector<int> q{s};comp[s]=cc;vector<int> left,right;
  for(size_t i=0;i<q.size();i++){int z=q[i],x=z/n,y=z%n;
   if(inL[x]!=cc){inL[x]=cc;left.push_back(x);}
   if(inR[y]!=cc){inR[y]=cc;right.push_back(y);}
   next(z,[&](int w,int u,int v){if(!comp[w]){comp[w]=cc;q.push_back(w);}});}
  for(int a:left)for(int j=0;j<deg[a];j++){int b=adj[a][j];if(inR[b]!=cc)continue;
   ++serial;vector<int> flood;
   for(int y:right){int z=a*n+y;if(y!=b&&comp[z]==cc){stamp[z]=serial;flood.push_back(z);}}
   for(size_t i=0;i<flood.size();i++)next(flood[i],[&](int z,int x,int y){
    if(stamp[z]!=serial&&x!=a&&x!=b&&y!=a){stamp[z]=serial;flood.push_back(z);}});
   for(int x:left)if(x!=a&&stamp[x*n+b]==serial){used[x]=used[b]=1;
    if(dfs(x*n+b,a))return true;used[x]=used[b]=0;}
  }
  return false;
 }
 bool bad(int start){
  for(int x=start;x<n;x++)for(int j=0;j<deg[x];j++)if(col[x]==col[adj[x][j]])return true;
  for(int x=start;x<n;x++)for(int y=0;y<n;y++)
   if(x!=y&&col[x]==col[y]&&!comp[x*n+y])if(badcomp(x*n+y))return true;
  return false;
 }
};
ll tests=0,visits=0,nodes=0;string best;int goal=200;ll nodeLimit=0;
mt19937_64 rng(712773);
bool ok(const string&s,int fresh=3){
 ++tests;
 for(int k:{9,18,36})if(s.size()>3*k){string t=s.substr(s.size()-3*k);
  Check c(t);bool fail=c.bad(t.size()-fresh);visits+=c.visits;if(fail)return false;}
 Check c(s);bool fail=c.bad(max(0,(int)s.size()-fresh));visits+=c.visits;return !fail;
}
void record(const string&s){if(s.size()>best.size()){best=s;
 cerr<<"best "<<best.size()/3<<" tests "<<tests<<" visits "<<visits<<" nodes "<<nodes<<"\n";
 ofstream("width-three-best.txt")<<best<<"\n";}}
bool extend(string&s){
 ++nodes;record(s);if(s.size()>=3*goal)return true;if(nodeLimit&&nodes>nodeLimit)return false;
 int n=s.size();vector<string> candidates;
 for(char a='0';a<'5';a++)if(n==0||a!=s[n-3])
 for(char b='0';b<'5';b++)if(b!=a&&(n==0||b!=s[n-2]))
 for(char c='0';c<'5';c++)if(c!=b&&(n==0||c!=s[n-1]))candidates.push_back(string{a,b,c});
 shuffle(candidates.begin(),candidates.end(),rng);
 for(const auto&t:candidates){s+=t;if(ok(s)&&extend(s))return true;s.resize(n);
  if(nodeLimit&&nodes>nodeLimit)return false;}
 return false;
}
int main(int argc,char**argv){
 string s=argc>1?argv[1]:witness;
 if(argc>2)goal=stoi(argv[2]);if(argc>3)nodeLimit=stoll(argv[3]);if(argc>4)rng.seed(stoull(argv[4]));
 assert(s.size()%3==0);for(char c:s)assert(c>='0'&&c<='4');
 Check checker(s);bool bad=checker.bad(0);assert(!bad);
 cout<<"length "<<s.size()/3<<" full check visits "<<checker.visits<<" PASS\n";
 if(argc==1||goal<0){if(argc==1)assert(s.size()==345&&checker.visits==130802691);return 0;}
 extend(s);cerr<<"done best "<<best.size()/3<<" nodes "<<nodes<<" tests "<<tests<<"\n";cout<<best<<"\n";
}
