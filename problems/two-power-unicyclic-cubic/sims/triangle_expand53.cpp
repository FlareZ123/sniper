// Every 0/1 triangle expansion of a Hamiltonian cubic core of order <=16.
#include <bits/stdc++.h>
using namespace std; using U=uint32_t; using V=uint64_t;
int n,mate[32],adj[32][3],cost[32][32];
V labeled,canonical,testedCycles;bool found=false;vector<U> cand;constexpr U ONE=1u<<31;
int pcount(int len,int x){int c=0;for(int p=4;p<=len+2*x;p*=2)if(len+x<=p){int j=p-len-x;c+=j==0||j==x?1:2;if(c>=2)return 2;}return c;}
bool canon(){for(int s=0;s<n;s++)for(int dir:{1,-1}){if(s==0&&dir==1)continue;for(int i=0;i<n;i++){int j=(s+dir*i+n)%n;int m=(dir*(mate[j]-s)+n)%n;if(m<mate[i])return false;if(m>mate[i])break;}}return true;}
void filter(U mask,int len){++testedCycles;size_t out=0;for(U u:cand){int x=__builtin_popcount(u&mask),c=cost[len][x]+(u>>31);if(c<=1)cand[out++]=(u&~ONE)|(c?ONE:0);}cand.resize(out);}
void dfs(int root,int v,U vis,int len,int first){if(cand.empty())return;for(int w:adj[v]){if(w==root){if(len>=3&&first<v)filter(vis,len);}else if(w>root&&!(vis>>w&1))dfs(root,w,vis|1u<<w,len+1,len==1?w:first);if(cand.empty())return;}}
void test(){++labeled;if(!canon())return;++canonical;for(int i=0;i<n;i++){adj[i][0]=(i+1)%n;adj[i][1]=(i+n-1)%n;adj[i][2]=mate[i];}cand.resize(1u<<n);iota(cand.begin(),cand.end(),0u);
 for(int i=0;i<n&&!cand.empty();i++)dfs(i,i,1u<<i,1,-1);
 if(!cand.empty()){found=true;cout<<"FOUND n="<<n<<" candidates="<<cand.size()<<"\n";for(int i=0;i<n;i++)cout<<mate[i]<<',';cout<<'\n';for(U u:cand)cout<<"p="<<(u>>31)<<" mask="<<(u&~ONE)<<" order="<<n+2*__builtin_popcount(u&~ONE)<<'\n';cout.flush();}
}
void gen(U rem){if(found)return;if(!rem){test();return;}int i=__builtin_ctz(rem);rem^=1u<<i;U choices=rem&~(1u<<((i+1)%n))&~(1u<<((i+n-1)%n));while(choices&&!found){int j=__builtin_ctz(choices);choices^=1u<<j;mate[i]=j;mate[j]=i;gen(rem^(1u<<j));}}
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):16;int minn=argc>2?atoi(argv[2]):4;if(maxn>16||minn<4||maxn%2||minn%2||maxn<minn)return 2;for(n=minn;n<=maxn&&!found;n+=2){for(int l=3;l<=n;l++)for(int x=0;x<=l;x++)cost[l][x]=pcount(l,x);labeled=canonical=testedCycles=0;gen((1u<<n)-1);cerr<<"n="<<n<<" labeled="<<labeled<<" dihedral="<<canonical<<" testedCycles="<<testedCycles<<" found="<<found<<'\n';}return found?1:0;}
