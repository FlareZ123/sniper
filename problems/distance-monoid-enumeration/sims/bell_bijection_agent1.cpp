// Luo-Sheng Conjecture 3.6: exact finite diagnostic, not used in the proof.
// g++ -O3 -std=c++17 bell_bijection_agent1.cpp -o /tmp/bell
// for n in $(seq 1 10); do /tmp/bell "$n"; done
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <set>
#include <algorithm>
using namespace std;
using Table=vector<vector<int>>;using Word=vector<int>;
Table decode(const Word& w){
 int n=int(w.size())-1; Table a(n+1,vector<int>(n+1));
 vector<int> cls(n+1),top(n+1);int j=0;
 for(int x=1;x<=n;x++){assert(w[x]>=1&&w[x]<=j+1);j=max(j,w[x]);cls[x]=j;top[j]=x;}
 for(int x=0;x<=n;x++)a[x][0]=a[0][x]=x;
 for(int x=1;x<=n;x++)for(int y=x;y<=n;y++){
  int i=cls[x],j=cls[y],z=top[j];
  if(i<j)for(int t=y;t<top[j];t++)if(w[t+1]>i){z=t;break;}
  a[x][y]=a[y][x]=z;
 }
 return a;
}
// Direct block-minimum formula, independent of class decoding above.
Table decode_minima(const Word& w){
 int n=int(w.size())-1; vector<int> first(n+2),mu(n+2);mu[n+1]=n+1;
 for(int x=1;x<=n;x++){if(!first[w[x]])first[w[x]]=x;mu[x]=first[w[x]];}
 Table a(n+1,vector<int>(n+1));for(int x=0;x<=n;x++)a[x][0]=a[0][x]=x;
 for(int x=1;x<=n;x++)for(int y=x;y<=n;y++){int z=y;while(mu[z+1]<=x)z++;assert(z<=n);a[x][y]=a[y][x]=z;}
 return a;
}
Word encode_minima(const Table& a){
 int n=int(a.size())-1;Word w(n+1);int j=0;
 for(int t=1;t<=n;t++){int mu=1;while(mu<t&&a[mu][t-1]==t-1)mu++;w[t]=mu==t?++j:w[mu];}
 return w;
}
Word encode(const Table& a){
 int n=int(a.size())-1; Word w(n+1);vector<int> tops(1,0);
 for(int x=1;x<=n;){int j=int(tops.size()),e=a[x][x];assert(x<=e&&e<=n);tops.push_back(e);w[x]=j;
  for(int y=x;y<=e;y++)assert(a[y][y]==e);
  for(int y=x;y<e;y++){int i=1;while(i<j&&a[tops[i]][y]==y)i++;w[y+1]=i;}
  x=e+1;
 }
 return w;
}
bool arch2(const Table& a){int n=int(a.size())-1;for(int x=1;x<=n;x++)for(int y=x;y<=n;y++)for(int z=y;z<=n;z++)if(a[x][a[y][z]]!=a[y][z])return false;return true;}
void checklaw(const Table& a){int n=int(a.size())-1;
 for(int x=0;x<=n;x++)for(int y=0;y<=n;y++){
  assert(a[x][0]==x&&a[x][y]==a[y][x]&&a[x][y]>=max(x,y)&&a[x][y]<=n);
  if(x<n)assert(a[x][y]<=a[x+1][y]);
  for(int z=0;z<=n;z++)assert(a[a[x][y]][z]==a[x][a[y][z]]);
 }
 assert(arch2(a));
}
uint64_t wcount,acount,allcount;set<Word> seen;vector<uint64_t> hist;int n;Word w;
void words(int x,int j){if(x>n){auto a=decode(w);checklaw(a);assert(a==decode_minima(w)&&encode(a)==w&&encode_minima(a)==w);assert(seen.insert(w).second);hist[j]++;wcount++;
  if(n>0){Word p(w.begin(),w.end()-1);auto b=decode(p);for(int u=0;u<n;u++)for(int v=0;v<n;v++)assert(b[u][v]==min(n-1,a[u][v]));}return;}
 for(int i=1;i<=j+1;i++){w[x]=i;words(x+1,max(i,j));}}
// Independent enumeration of all order-preserving commutative t-norm tables,
// with row-completion associativity pruning. Reverse order to distance monoids.
int a[14][14];vector<pair<int,int>> cells;
bool rowok(int r){for(int i=1;i<=r;i++)for(int j=max(i,r);j<n;j++)for(int k=j;k<n;k++){
 int x=a[a[i][j]][k];if(x!=a[a[i][k]][j])return false;if(j==r&&x!=a[a[j][k]][i])return false;}return true;}
void monoids(size_t p){if(p==cells.size()){allcount++;Table m(n+1,vector<int>(n+1));for(int i=0;i<=n;i++)for(int j=0;j<=n;j++)m[i][j]=n-a[n-i][n-j];if(!arch2(m))return;
 checklaw(m);auto w=encode(m);assert(decode(w)==m&&decode_minima(w)==m&&encode_minima(m)==w);assert(seen.erase(w)==1);acount++;return;}
 auto [i,j]=cells[p];int lo=max(a[i-1][j],a[i][j-1]);for(int x=lo;x<=i;x++){a[i][j]=a[j][i]=x;if(j!=n-1||rowok(i))monoids(p+1);}}
int main(int argc,char**argv){n=argc>1?stoi(argv[1]):9;assert(n>=1&&n<=12);w.resize(n+1);hist.resize(n+1);words(1,0);
 for(int i=0;i<=n;i++)a[i][n]=a[n][i]=i;
 for(int i=1;i<n;i++)for(int j=i;j<n;j++)cells.emplace_back(i,j);
 monoids(0);assert(wcount==acount&&seen.empty());
 vector<uint64_t>s(n+1);s[0]=1;for(int i=1;i<=n;i++){for(int j=i;j>=1;j--)s[j]=s[j-1]+j*s[j];s[0]=0;}assert(hist==s);
 cout<<"n="<<n<<" all="<<allcount<<" Bell="<<wcount<<" Stirling:";for(int j=1;j<=n;j++)cout<<" "<<hist[j];cout<<" PASS\n";
}
/*
2026-12-02 exact run:
n=1 all=1 Bell=1 Stirling: 1 PASS
n=2 all=2 Bell=2 Stirling: 1 1 PASS
n=3 all=6 Bell=5 Stirling: 1 3 1 PASS
n=4 all=22 Bell=15 Stirling: 1 7 6 1 PASS
n=5 all=94 Bell=52 Stirling: 1 15 25 10 1 PASS
n=6 all=451 Bell=203 Stirling: 1 31 90 65 15 1 PASS
n=7 all=2386 Bell=877 Stirling: 1 63 301 350 140 21 1 PASS
n=8 all=13775 Bell=4140 Stirling: 1 127 966 1701 1050 266 28 1 PASS
n=9 all=86417 Bell=21147 Stirling: 1 255 3025 7770 6951 2646 462 36 1 PASS
n=10 all=590489 Bell=115975 Stirling: 1 511 9330 34105 42525 22827 5880 750 45 1 PASS
*/
