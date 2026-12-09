#include <bits/stdc++.h>
using namespace std;using U=uint32_t;const int N=40;double x[N][N][N];int idx[N][N][N];U unit[N][N];double cap[N][N],res[N][N];int parent[N],Q[N];int n;
int main(int argc,char**argv){n=atoi(argv[1]);int M;cin>>M;for(int k=1;k<=n;k++){x[k][0][k]=1;idx[k][0][k]=-1;x[k][k-1][k]=1;idx[k][k-1][k]=-1;}for(int i=0;i<M;i++){int p,k,q;double a;cin>>p>>k>>q>>a;x[k][p][q]=a;idx[k][p][q]=i;}for(int k=1;k<=n;k++)for(int p=0;p<k;p++)for(int q=k;q<=n;q++)if(x[k][p][q]>=1-1e-9)unit[k][p]|=U(1)<<q;
 U W=U(1)<<n;vector<U> reach(W);reach[0]=1;set<vector<int>> cuts;long long flowcalls=0,viol=0;double worst=1;int maxcuts=argc>2?atoi(argv[2]):1000000;for(U w=1;w<W;w++){int k=32-__builtin_clz(w);U u=w^(U(1)<<(k-1)),r=0;for(U s=reach[u];s;s&=s-1)r|=unit[k][__builtin_ctz(s)];reach[w]=r;if(r>>k&1)continue;
 int ks[N],cnt=0;for(U s=w;s;s&=s-1)ks[cnt++]=__builtin_ctz(s)+1;
 memset(cap,0,sizeof(cap));for(int j=0;j<cnt;j++){int b=ks[j],lo=j?ks[j-1]:0,hi=j?b-1:0,top=j+1<cnt?ks[j+1]-1:b;for(int p=lo;p<=hi;p++)for(int q=b;q<=top;q++)cap[p][q]=x[b][p][q];}
 memcpy(res,cap,sizeof(cap));double flow=0;U seen=0;flowcalls++;
 while(flow<1-1e-7){int a=0,b=0;Q[b++]=0;seen=1;parent[0]=-1;while(a<b&&!(seen>>k&1)){int v=Q[a++];for(int j=1;j<=k;j++)if(!(seen>>j&1)&&res[v][j]>1e-10){seen|=U(1)<<j;parent[j]=v;Q[b++]=j;}}if(!(seen>>k&1))break;double d=1-flow;for(int j=k;parent[j]>=0;j=parent[j])d=min(d,res[parent[j]][j]);if(d<=1e-10)break;for(int j=k;parent[j]>=0;j=parent[j]){int i=parent[j];res[i][j]-=d;res[j][i]+=d;}flow+=d;}
 if(flow>=1-1e-7)continue;vector<int> c;double val=0;for(int j=0;j<cnt;j++){int b=ks[j],lo=j?ks[j-1]:0,hi=j?b-1:0,top=j+1<cnt?ks[j+1]-1:b;for(int p=lo;p<=hi;p++)if(seen>>p&1)for(int q=b;q<=top;q++)if(!(seen>>q&1)){val+=x[b][p][q];assert(idx[b][p][q]>=0);c.push_back(idx[b][p][q]);}}
 if(val>=1-1e-7)continue;sort(c.begin(),c.end());assert(!c.empty());cuts.insert(c);viol++;worst=min(worst,val);if((int)cuts.size()>=maxcuts)break;
 }
 cerr<<"flowcalls "<<flowcalls<<" violated "<<viol<<" distinct "<<cuts.size()<<" worst "<<worst<<"\n";for(auto&c:cuts){for(int i:c)cout<<i<<' ';cout<<'\n';}
}
