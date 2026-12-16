#include <bits/stdc++.h>
using namespace std; using U=uint32_t;
int p,q,n; int L[32],R[32]; long long cnt; int best; vector<int> bl,br;
int score(){
 U up[32]{}, mu[32][32]{}; U am=(1u<<p)-1,bm=((1u<<q)-1)<<p, t=1u<<(p+q);
 for(int i=0;i<p;i++){up[i]= (am&~((1u<<i)-1)) | (bm &~((1u<<(p+R[i]))-1)) |t;}
 for(int j=0;j<q;j++){up[p+j]= (bm&~((1u<<(p+j))-1))|t;for(int i=0;i<p;i++)if(L[i]>j)up[p+j]|=1u<<i;}
 up[p+q]=t;
 for(int a=0;a<n;a++)for(int x=0;x<=a;x++){U z=up[a]&up[x],u=z&am,v=z&bm;u&=-u;v&=-v; if(u&&v){if(up[__builtin_ctz(u)]&v)v=0;else if(up[__builtin_ctz(v)]&u)u=0;} mu[a][x]=mu[x][a]=(u|v)?(u|v):t;}
 int m=0;for(int a=0;a<n;a++)for(int b=a+1;b<n;b++){int z=0;for(int x=0;x<n;x++)if(x!=a&&x!=b&&(mu[a][x]&mu[b][x]))z++;m=max(m,z);if(m>=best)return m;}return m;
}
void rec(int i,int l,int r){if(i==p){cnt++;int m=score();if(m<best){best=m;bl.assign(L,L+p);br.assign(R,R+p);}return;}for(int x=l;x<=q;x++)for(int y=max(x,r);y<=q;y++){L[i]=x;R[i]=y;rec(i+1,x,y);}}
int main(int argc,char**argv){int N=argc>1?atoi(argv[1]):12;if(N<2||N>16){cerr<<"Choose 2<=N<=16\n";return 1;}for(n=2;n<=N;n++){best=n;cnt=0;int bp=0,bq=0;vector<int> lastl,lastr;for(p=n-1;p>=(n-1+1)/2;p--){q=n-1-p;int was=best;rec(0,0,0);if(best<was){bp=p;bq=q;lastl=bl;lastr=br;}}cout<<n<<" "<<cnt<<" "<<best<<" p,q="<<bp<<","<<bq<<" L=";for(auto x:lastl)cout<<x<<",";cout<<" R=";for(auto x:lastr)cout<<x<<",";cout<<endl;}}
