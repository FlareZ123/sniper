// Exhaustive determinant-signature counts, independent of module decomposition.
// g++ -O3 -std=c++17 complete_check.cpp -o check; ./check 2 6; ./check 3 5
#include <iostream>
#include <vector>
#include <string>
#include <unordered_set>
#include <array>
#include <cassert>
using namespace std;
int p,q,n, mul[128][128], sub[128][128], inv[128], cj[128];
int a[10][10];
vector<pair<int,int>> pairs;
unordered_set<string> seen;
long long tested;
int det(int mask){
  int t[10][10], ix[10],k=0;
  for(int i=0;i<n;i++)if(mask>>i&1)ix[k++]=i;
  for(int i=0;i<k;i++)for(int j=0;j<k;j++)t[i][j]=a[ix[i]][ix[j]];
  int d=1;
  for(int j=0;j<k;j++){
    int i=j;
    while(i<k && t[i][j]==0)++i;
    if(i==k)return 0;
    if(i!=j){for(int l=j;l<k;l++)swap(t[i][l],t[j][l]);d=sub[0][d];}
    d=mul[d][t[j][j]];
    int w=inv[t[j][j]];
    for(int r=j+1;r<k;r++)if(t[r][j]){
      int v=mul[t[r][j]][w];
      for(int l=j+1;l<k;l++)t[r][l]=sub[t[r][l]][mul[v][t[j][l]]];
    }
  }
  assert(d<p);
  return d;
}
void rec(int h){
  if(h==(int)pairs.size()){
    string sig;
    for(int m=0;m<(1<<n);m++)if(__builtin_popcount((unsigned)m)>=2)sig.push_back((char)det(m));
    seen.insert(sig);tested++;return;
  }
  auto [i,j]=pairs[h];
  for(int x=1;x<q;x++){a[i][j]=x;a[j][i]=cj[x];rec(h+1);}
}
int main(int argc,char**argv){
  if(argc!=3)return 1;
  p=stoi(argv[1]);q=p*p;n=stoi(argv[2]);
  assert(q<=128 && n<=9 && n>=2);
  int d=1;
  if(p!=2){bool sq[128]={};for(int i=0;i<p;i++)sq[i*i%p]=1;while(sq[d])d++;}
  for(int x=0;x<q;x++)for(int y=0;y<q;y++){
    int A=x%p,B=x/p,C=y%p,E=y/p;
    mul[x][y]=(A*C+d*B*E)%p + p*((A*E+B*C+(p==2?B*E:0))%p);
    sub[x][y]=(A-C+p)%p+p*((B-E+p)%p);
    if(mul[x][y]==1)inv[x]=y;
  }
  for(int x=0;x<q;x++){
    cj[x]=(p==2?(x%p+x/p)%p+p*(x/p):x%p+p*((p-x/p)%p));
    if(x)assert(mul[x][inv[x]]==1);
  }
  for(int i=1;i<n;i++)a[i][0]=a[0][i]=1;
  for(int i=1;i<n;i++)for(int j=i+1;j<n;j++)pairs.emplace_back(i,j);
  rec(0);
  cout << "p="<<p<<" n="<<n<<" normalized assignments="<<tested<<" distinct determinant signatures="<<seen.size()<<"\n";
}
