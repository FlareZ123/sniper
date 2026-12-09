// Matching-peel conjecture diagnostic. g++ -O3 -std=c++17
#include <bits/stdc++.h>
using namespace std; using M=uint32_t;
int m,n; M a[20],b[20], c[20];
int pc(M x){return __builtin_popcount(x);}
int ct(M x){return __builtin_ctz(x);}
int alpha(M y){if(!y)return 0;int x=ct(y);return max(alpha(y&~(1u<<x)),1+alpha(y&~((1u<<x)|a[x])));}
int match(M s, M allowed){
  int u[20];fill(u,u+m,-1);
  auto dfs=[&](auto&&self,int y,M &seen)->bool{
    M t=b[y]&allowed&~seen;
    while(t){int x=ct(t);t&=t-1;if(seen>>x&1)continue;seen|=1u<<x;
      if(u[x]<0||self(self,u[x],seen)){u[x]=y;return true;}}
    return false;
  };
  int z=0;while(s){int y=ct(s);s&=s-1;M seen=0;z+=dfs(dfs,y,seen);}return z;
}
int test(){
  M all=(1u<<n)-1;int al=alpha(all);M active=0;for(int y=0;y<n;y++)active|=b[y];
  if(pc(active)<=al)return 0;
  // Enumerate by numeric mask, returning a witness size, not guaranteed minimum.
  for(M s=1;s<=all;s++){
    if(pc(s)>m)continue;M dom=s,t=s;
    while(t){int y=ct(t);t&=t-1;dom|=a[y];}
    M allowed=0;for(int u=0;u<m;u++)if((c[u]&~dom)==0)allowed|=1u<<u;
    if(pc(allowed)<pc(s))continue;
    if(match(s,allowed)==pc(s))return pc(s);
  }return -1;
}
int main(int argc,char**argv){
  mt19937_64 rng(38180);int trials=argc>1?atoi(argv[1]):100000;
  bool unique=argc>2&&string(argv[2])=="unique";
  map<int,int>counts;
  for(int z=0;z<trials;z++){
    m=3+rng()%8;n=3+rng()%12;fill(a,a+n,0);fill(b,b+n,0);fill(c,c+m,0);
    int p=unique?0:3+rng()%40;int q=3+rng()%80;
    for(int y=0;y<n;y++){
      for(int u=0;u<m;u++)if(rng()%100<p){b[y]|=1u<<u;c[u]|=1u<<y;}
      if(!b[y]){int u=rng()%m;b[y]|=1u<<u;c[u]|=1u<<y;}
    }
    for(int i=0;i<n;i++)for(int j=0;j<i;j++)if(rng()%100<q){a[i]|=1u<<j;a[j]|=1u<<i;}
    int d=test();counts[d]++;
    if(d<0){
      cout<<"FAIL "<<z<<" "<<m<<" "<<n<<" alpha="<<alpha((1u<<n)-1)<<"\n";
      for(int i=0;i<n;i++)cout<<"Y"<<i<<" U "<<b[i]<<" Y "<<a[i]<<"\n";
      return 1;
    }
    if(z%10000==0)cerr<<z<<"\n";
  }
  cout<<"PASS "<<trials<<"\n";for(auto [d,k]:counts)cout<<d<<" "<<k<<"\n";
}
