// Exact boundary-anchor diagnostic; g++ -O3 -std=c++17 terminal_anchor_agent15.cpp -o check
// ./check 1000000 [restricted=0/1]. Fixed seed, same random inputs for both runs.
#include <bits/stdc++.h>
using namespace std; using M=uint32_t;
int n,u,z,y; M U,Z,Y,A,all,adj[24];
int pop(M x){return __builtin_popcount(x);}int bit(M x){return __builtin_ctz(x);}
void edge(int i,int j){adj[i]|=1u<<j;adj[j]|=1u<<i;}
bool bip(M S){
 M un=S;while(un){M q=un&-un,c[2]={q,0};int k=0;un^=q;
 while(q){M nf=0;while(q){int v=bit(q);q&=q-1;M nb=adj[v]&S;
 if(nb&c[k])return false;nf|=nb&un;}c[k^1]|=nf;un&=~nf;q=nf;k^=1;}}
 return true;
}
bool good(M S,int limit){
 int cost=pop(S);if(cost>limit)return false;M dom=S,un=S;
 while(un){M q=un&-un,C=q;un^=q;while(q){int v=bit(q);q&=q-1;M nb=adj[v];dom|=nb;
 M nf=nb&un;un&=~nf;q|=nf;C|=nf;}if(!(C&(U|Z)))return false;if(!(C&Z)&&++cost>limit)return false;}
 return !(Y&~dom)&&cost+pop(U&~dom)<=limit;
}
int main(int argc,char**argv){
 int N=argc>1?atoi(argv[1]):1000000;bool restricted=argc>2&&atoi(argv[2]);mt19937 gen(1503184);long long hard=0;
 for(int it=0;it<N;it++){
  u=1+gen()%5;z=gen()%6;y=1+gen()%8;n=u+z+y;U=(1u<<u)-1;Z=((1u<<z)-1)<<u;Y=((1u<<y)-1)<<(u+z);A=1u<<n;all=A-1;memset(adj,0,sizeof adj);
  for(int i=u;i<u+z;i++)edge(i,n);int pu=gen()%101,pz=gen()%101,py=gen()%101;
  for(int i=u+z;i<n;i++){edge(i,gen()%u);for(int j=0;j<u;j++)if(gen()%100<pu)edge(i,j);
   for(int j=u;j<u+z;j++)if(gen()%100<pz)edge(i,j);for(int j=u+z;j<i;j++)if(gen()%100<py)edge(i,j);}
  int k=0;vector<M> bs;for(M S=Y;S;S=(S-1)&Y)if(pop(S)>=k&&bip(S|U|Z|A)){if(pop(S)>k){k=pop(S);bs.clear();}bs.push_back(S);}
  // All U and their private parents is a valid set of cost 2u, even under restriction.
  if(k>=u)continue;hard++;bool ok=false;
  if(!restricted){for(M S=0;S<=all;S++)if(good(S,u+k)){ok=true;break;}}
  else for(M b:bs){M T=U|Z|b;for(M S=T;;S=(S-1)&T){if(good(S,u+k)){ok=true;break;}if(!S)break;}if(ok)break;}
  if(!ok){cout<<"COUNTER "<<it<<" u="<<u<<" z="<<z<<" y="<<y<<" k="<<k<<"\n";for(int i=0;i<=n;i++)for(int j=i+1;j<=n;j++)if(adj[i]>>j&1)cout<<i<<","<<j<<" ";cout<<"\n";return 1;}
 }
 cout<<"PASS "<<N<<" hard="<<hard<<" restricted="<<restricted<<"\n";
}
