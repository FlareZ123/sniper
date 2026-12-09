#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <random>
#include <vector>
using namespace std; using M=uint32_t;
// Test P4 count formula independently against vertex-subset Hamilton path DP.
bool p4(const vector<int>& z,int flags){
 int a=z[0],b=z[1],c=z[2],d=z[3],l[4];
 for(int i=0;i<4;i++)l[i]=(flags>>i&1)?(z[i]>0):z[i];
 if(a+b+c+d==0)return false;
 if(c+d==0)return l[0]<=b+1&&l[1]<=a+1;
 if(a+b==0)return l[2]<=d+1&&l[3]<=c+1;
 return l[0]<=b&&l[3]<=c&&l[1]+l[3]<=a+c+1&&l[0]+l[2]<=b+d+1;
}
struct Graph{
 int n; vector<M>a,e;vector<uint8_t>sz,mx;
 Graph(int n):n(n),a(n),e(1u<<n),sz(1u<<n),mx(1u<<n){}
 void add(int i,int j){a[i]|=1u<<j;a[j]|=1u<<i;}
 void dp(){for(M s=1;s<(1u<<n);++s){sz[s]=__builtin_popcount(s);if(!(s&(s-1))){e[s]=s;mx[s]=1;continue;}int m=0;for(M q=s;q;q&=q-1){M b=q&-q;int i=__builtin_ctz(b);if(e[s^b]&a[i])e[s]|=b;m=max(m,(int)mx[s^b]);}mx[s]=e[s]?sz[s]:m;}}
 bool bad(int r){for(M u=1;u<(1u<<n);++u)if(sz[u]==r-1){M E=0,all=(1u<<n)-1;for(M q=all^u;q;q&=q-1){M b=q&-q;if(e[u|b])E|=b;}if(E&&mx[all^E]>=r)return true;}return false;}
};
// Compute exchange failures directly from count vectors for a generic type graph.
struct CountDP{
 int k,total;vector<int> cap,stride,adj,sz,mx,end;vector<bool>bad;
 CountDP(vector<int> cap,vector<int>adj):k(cap.size()),total(1),cap(cap),stride(k),adj(adj){int n=0;for(int i=0;i<k;i++){stride[i]=total;total*=cap[i]+1;n+=cap[i];}sz.resize(total);mx.resize(total);end.resize(total);bad.resize(n+1);}
 vector<int> decode(int s){vector<int>z(k);for(int i=0;i<k;i++)z[i]=s/stride[i]%(cap[i]+1);return z;}
 void dp(){for(int s=1;s<total;s++){auto z=decode(s);int p=0,m=0;for(int i=0;i<k;i++)if(z[i]){sz[s]+=z[i];int v=s-stride[i];if(v==0|| (end[v]&adj[i]))p|=1<<i;m=max(m,mx[v]);}end[s]=p;mx[s]=p?sz[s]:m;}
 for(int u=0;u<total;u++){auto z=decode(u);int r=sz[u]+1;if(r>=(int)bad.size()||bad[r])continue;bool ext=false;int v=total-1;for(int i=0;i<k;i++)if(z[i]<cap[i]&&end[u+stride[i]]){ext=true;v-=(cap[i]-z[i])*stride[i];}if(ext&&mx[v]>=r)bad[r]=true;}}
};
int main(){uint64_t cases=0,subsets=0,ranks=0;mt19937 rng(673595084);
 for(int flag=0;flag<16;flag++)for(int a=1;a<=3;a++)for(int b=1;b<=3;b++)for(int c=1;c<=3;c++)for(int d=1;d<=3;d++){
  vector<int> cap={a,b,c,d},type;for(int i=0;i<4;i++)for(int j=0;j<cap[i];j++)type.push_back(i);Graph g(type.size());vector<int> adj(4);for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(abs(i-j)==1||(i==j&&(flag>>i&1)))adj[i]|=1<<j;
  for(int i=0;i<g.n;i++)for(int j=i+1;j<g.n;j++)if(adj[type[i]]>>type[j]&1)g.add(i,j);g.dp();CountDP t(cap,adj);t.dp();
  for(M s=1;s<(1u<<g.n);s++){vector<int>z(4);int idx=0;for(M q=s;q;q&=q-1){int i=__builtin_ctz(q);z[type[i]]++;idx+=t.stride[type[i]];}assert(bool(g.e[s])==p4(z,flag));assert(bool(g.e[s])==bool(t.end[idx]));subsets++;}
  for(int r=2;r<=g.n;r++){assert(g.bad(r)==t.bad[r]);ranks++;}cases++;
 }
 for(int tt=0;tt<1500;tt++){
  int k=2+rng()%5;vector<int>cap(k),adj(k),type;for(int i=0;i<k;i++){cap[i]=1+rng()%2;for(int j=0;j<cap[i];j++)type.push_back(i);for(int j=0;j<=i;j++)if(rng()%2){adj[i]|=1<<j;adj[j]|=1<<i;}}
  Graph g(type.size());for(int i=0;i<g.n;i++)for(int j=i+1;j<g.n;j++)if(adj[type[i]]>>type[j]&1)g.add(i,j);g.dp();CountDP t(cap,adj);t.dp();for(M s=1;s<(1u<<g.n);s++){int idx=0;for(M q=s;q;q&=q-1)idx+=t.stride[type[__builtin_ctz(q)]];assert(bool(g.e[s])==bool(t.end[idx]));subsets++;}for(int r=2;r<=g.n;r++){assert(g.bad(r)==t.bad[r]);ranks++;}cases++;
 }
 cout<<"type tests: "<<cases<<" graphs "<<subsets<<" nonempty subsets "<<ranks<<" rank comparisons PASS\n";
 for(int h=3;h<=8;++h){Graph g(2*h+3);int n=g.n,w=n-4,a=n-3,b=n-2,c=n-1;for(int u=0;u<h;u++)for(int j=h;j<w;j++)g.add(u,j);g.add(w,0);g.add(w,2);g.add(a,0);g.add(b,1);g.add(c,2);g.dp();int ev=0,od=0;M C=(1u<<h)-1,D=((1u<<w)-1)^C,S=(1u<<a)|(1u<<b)|(1u<<c);for(M z=1;z<(1u<<n);z++){if(g.sz[z]==2*h){bool pred=(z&C)==C&&__builtin_popcount(z&S)<=1;assert(bool(g.e[z])==pred);ev+=pred;}if(g.sz[z]==2*h+1){bool pred=false;if((z&C)==C){int d=__builtin_popcount(z&D);M sp=z&S;pred=(d==h-1&&__builtin_popcount(z&~(C|D))==2)||(d==h-2&&(z>>w&1)&&__builtin_popcount(sp)==2&&((z>>b)&1));}assert(bool(g.e[z])==pred);od+=pred;}}assert(g.mx.back()==2*h+1);for(int r=3;r<=2*h+1;r++)assert(g.bad(r)==(r!=2*h));cout<<"bipartite h="<<h<<" even="<<ev<<" odd="<<od<<" exact spectrum PASS\n";}
}
