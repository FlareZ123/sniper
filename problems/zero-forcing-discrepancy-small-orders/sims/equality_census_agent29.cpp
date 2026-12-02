// Enumerate chronological k-seed frontier graphs, exact subset DP and canonical codes.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using U=uint32_t;
int n,k;U all;array<U,8> a;array<int,4> f;uint64_t total,connected,eq;set<U> can,can_connected;
void edge(int x,int y){a[x]^=1U<<y;a[y]^=1U<<x;}
U canonical(){array<int,8> p;for(int i=0;i<n;i++)p[i]=i;sort(p.begin(),p.begin()+n,[](int x,int y){return popcount(a[x])<popcount(a[y]);});array<int,9> bound{};int b=0;bound[b++]=0;for(int i=1;i<n;i++)if(popcount(a[p[i]])!=popcount(a[p[i-1]]))bound[b++]=i;bound[b]=n;U best=~U(0);auto visit=[&](auto&&self,int i)->void{if(i==b){U code=0;int t=0;for(int y=1;y<n;y++)for(int x=0;x<y;x++,t++)if(a[p[x]]>>p[y]&1)code|=1U<<t;best=min(best,code);return;}int s=bound[i],e=bound[i+1];sort(p.begin()+s,p.begin()+e);do{self(self,i+1);}while(next_permutation(p.begin()+s,p.begin()+e));};visit(visit,0);return best;}
void inspect(){total++;U seen=1,prev=0;while(seen!=prev){prev=seen;U x=seen;while(x){int i=countr_zero(x);x&=x-1;seen|=a[i];}}bool con=seen==all;if(con)connected++;
 bool ok[256]{};ok[0]=true;int mx=0;
 for(U w=1;w<=all;w++){U b=all^w;while(b){int i=countr_zero(b);b&=b-1;U t=a[i]&w;if(has_single_bit(t)&&ok[w^t]){ok[w]=true;mx=max(mx,popcount(w));break;}}}
 int z=n-mx;if(z!=k)return;
 int d=n;for(U w=0;w<=all;w++)if(ok[w]&&popcount(w)<d){bool maximal=true;U b=all^w;while(b){U t=b&-b;b^=t;if(ok[w|t]){maximal=false;break;}}if(maximal)d=popcount(w);}
 if(z+d!=6)return;eq++;U code=canonical();can.insert(code);if(con)can_connected.insert(code);}
void gen(int v){if(v==n){inspect();return;}for(int i=0;i<k;i++){int x=f[i];edge(x,v);for(int m=0;m<(1<<(k-1));m++){int b=0;for(int j=0;j<k;j++)if(j!=i){if(m>>b&1)edge(f[j],v);b++;}f[i]=v;gen(v+1);f[i]=x;b=0;for(int j=0;j<k;j++)if(j!=i){if(m>>b&1)edge(f[j],v);b++;}}edge(x,v);}}
int main(int argc,char**argv){n=argc>1?atoi(argv[1]):8;k=argc>2?atoi(argv[2]):3;if(n<1||n>8||k<1||k>4||k>n)return 1;all=(1U<<n)-1;int e=k*(k-1)/2;for(int m=0;m<(1<<e);m++){int t=0;for(int i=0;i<k;i++){f[i]=i;for(int j=0;j<i;j++,t++)if(m>>t&1)edge(i,j);}gen(k);t=0;for(int i=0;i<k;i++)for(int j=0;j<i;j++,t++)if(m>>t&1)edge(i,j);}cout<<"n="<<n<<" k="<<k<<" generated="<<total<<" connected="<<connected<<" equality="<<eq<<" classes="<<can.size()<<" connected_classes="<<can_connected.size()<<"\n";for(U code:can)cout<<code<<"\n";}
