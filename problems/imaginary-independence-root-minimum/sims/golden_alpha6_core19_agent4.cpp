// Exact reverse-clone closure for K7-free graphs on 19 vertices, c6 >= 869.
// Compile g++ -O3 -std=c++17 golden_alpha6_core19_agent4.cpp -o core19; ./core19
#include <bits/stdc++.h>
using namespace std;using U=uint32_t;using C=array<int,7>;
const int N=19;const U FULL=(1u<<N)-1;
using G=array<U,N>;
G base(bool defect){G a{};int part[N];int x=0;for(int j=0;j<6;j++)for(int k=0;k<(j==5?4:3);k++)part[x++]=j;for(int i=0;i<N;i++)for(int j=0;j<i;j++)if(part[i]!=part[j]){a[i]|=1u<<j;a[j]|=1u<<i;}if(defect){a[0]^=1u<<15;a[15]^=1;}return a;}
int classify(G a){ // 0=balanced,1=balanced minus one 3--4 edge; -1=other.
 // Complement components: K3x5+K4, or K3x4 and one K3,K4 joined by one edge.
 U left=FULL;vector<pair<int,int>> comps;
 while(left){U done=0,front=left&-left;while(front){int v=__builtin_ctz(front);front&=front-1;if(done>>v&1)continue;done|=1u<<v;front|=(FULL&~(a[v]|(1u<<v)|done));}left&=~done;int e=0;for(U s=done;s;s&=s-1){int v=__builtin_ctz(s);e+=__builtin_popcount(done&~(a[v]|(1u<<v)));}comps.emplace_back(__builtin_popcount(done),e/2);}
 sort(comps.begin(),comps.end());if(comps==vector<pair<int,int>>{{3,3},{3,3},{3,3},{3,3},{3,3},{4,6}})return 0;
 if(comps!=vector<pair<int,int>>{{3,3},{3,3},{3,3},{3,3},{7,10}})return -1;
 // Check the 7-component is K3 and K4 with exactly one bridge.
 for(int i=0;i<N;i++)for(int j=0;j<i;j++)if(!(a[i]>>j&1)){G b=a;b[i]|=1u<<j;b[j]|=1u<<i;U left=FULL;vector<int> sizes;bool ok=true;while(left){int v=__builtin_ctz(left);U S=FULL&~b[v];int m=__builtin_popcount(S);for(U t=S;t;t&=t-1)if((FULL&~b[__builtin_ctz(t)])!=S){ok=false;break;}if(!ok)break;sizes.push_back(m);left&=~S;}sort(sizes.begin(),sizes.end());if(ok&&sizes==vector<int>{3,3,3,3,3,4})return 1;}
 return -1;
}
int main(){long long cnt[2][2]={};for(int mode=0;mode<2;mode++){G a=base(mode);assert(classify(a)==mode);for(int v=0;v<N;v++){U ns=FULL^(1u<<v);vector<U> adj;vector<int> label;for(int i=0;i<N;i++)if(i!=v){label.push_back(i);U b=a[i];U low=b&((1u<<v)-1),hi=(b>>(v+1))<<v;adj.push_back(low|hi);}const U M=1u<<(N-1);vector<C> c(M);c[0][0]=1;for(U s=1;s<M;s++){int i=__builtin_ctz(s);U r=s&(s-1);c[s]=c[r];U t=r&adj[i];for(int k=1;k<=6;k++)c[s][k]+=c[t][k-1];}int b=c[M-1][6];for(U s=0;s<M;s++){if(c[s][6]||b+c[s][5]<869)continue;G g=a;g[v]=0;for(int i=0;i<N;i++)if(i!=v)g[i]&=~(1u<<v);for(int j=0;j<N-1;j++)if(s>>j&1){int u=label[j];g[v]|=1u<<u;g[u]|=1u<<v;}int z=classify(g);if(z<0){cerr<<"NEW mode "<<mode<<" v "<<v<<" s "<<s<<" c6 "<<b+c[s][5]<<"\n";return 1;}cnt[mode][z]++;} }
 }assert(cnt[0][0]==39&&cnt[0][1]==420&&cnt[1][0]==7&&cnt[1][1]==114);
 cout<<"PASS predecessor classification; "<<cnt[0][0]<<","<<cnt[0][1]<<" from balanced; "<<cnt[1][0]<<","<<cnt[1][1]<<" from defect\n";}
