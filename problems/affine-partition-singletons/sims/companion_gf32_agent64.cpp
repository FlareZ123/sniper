// Exact companion-block census. g++ -O3 -std=c++17 this.cpp -o companion_gf32
// Run ./companion_gf32 5 37
#include <bits/stdc++.h>
using namespace std;
using U64=uint64_t;
int H,Q,poly,N,M;vector<vector<int>>mul;vector<int>tr,K,base;
int fm(int a,int b){int z=0;while(b){if(b&1)z^=a;b>>=1;a<<=1;if(a&Q)a^=poly;}return z;}
vector<vector<vector<U64>>>ok; const U64 BAD=1;
vector<int>F,G,X;long long nodes[16];
int maxg=-1; long long sol=0;
void dfs(int k,U64 used){nodes[k]++;if(k==N){sol++;int c=__builtin_popcountll(used);if(c>maxg){maxg=c;cerr<<"MAX "<<c<<" F";for(int i=0;i<k;i++)cerr<<" "<<F[1<<i];cerr<<" G";for(int i=0;i<k;i++)cerr<<" "<<G[1<<i];cerr<<"\n";}return;}int l=1<<k;
 for(int f:K)for(int g:K){U64 mask=used;bool valid=true;for(int j=0;j<l;j++){int a=F[j]^f,b=G[j]^g;U64 r=ok[X[j+l]][a][b];if(r==BAD||(mask&r)){valid=false;break;}mask|=r;F[j+l]=a;G[j+l]=b;}if(valid)dfs(k+1,mask);}
}
int main(int argc,char**argv){assert(argc==3);H=atoi(argv[1]);Q=1<<H;poly=stoi(argv[2]);N=H-1;M=1<<N;assert(Q<=64);mul.resize(Q,vector<int>(Q));tr.resize(Q);for(int a=0;a<Q;a++)for(int b=0;b<Q;b++)mul[a][b]=fm(a,b);for(int a=0;a<Q;a++){int z=a,v=0;for(int i=0;i<H;i++)v^=z,z=mul[z][z];tr[a]=v;if(!v)K.push_back(a);}X={0};for(int a:K)if(find(X.begin(),X.end(),a)==X.end()){base.push_back(a);int l=X.size();for(int i=0;i<l;i++)X.push_back(X[i]^a);}cerr<<"basis";for(int a:base)cerr<<" "<<a;cerr<<"\n";
 ok.resize(Q,vector<vector<U64>>(Q,vector<U64>(Q,BAD)));for(int x:K)if(x){int c=0;for(int f:K)for(int g:K){U64 r=0;bool bad=false;for(int t=1;t<Q;t++)if(!(x^mul[t][f]^mul[mul[t][t]][g])){if(t==1||!tr[mul[t][g]]){bad=true;break;}r|=1ull<<t;}if(!bad){ok[x][f][g]=r;c++;}}cerr<<"x "<<x<<" options "<<c<<"\n";}
 F.resize(M);G.resize(M);dfs(0,0);cerr<<"solutions "<<sol<<" max "<<maxg<<" nodes";for(int i=0;i<=N;i++)cerr<<" "<<nodes[i];cerr<<"\n";
}
