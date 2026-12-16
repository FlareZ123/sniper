#include <bits/stdc++.h>
using namespace std;using U=__uint128_t;
struct Hash{size_t operator()(U x)const{return uint64_t(x)^(uint64_t(x>>64)*0x9e3779b97f4a7c15ull);}};
int edge[5][5],slot[5][5],alpha[1024];bool bip[1024];vector<array<int,5>> pms,ru[5];vector<array<int,4>> p4;int jl[11],jk[11];
int get(U s,int u,int b){return u==b?0:(s>>(16*b+4*slot[b][u]))&15;}
int labelMask(int c,int x,int J){int r=0;for(int u=0;u<5;u++)if(u!=c&&(((x>>(4*slot[c][u]))&15)&J)==J)r|=1<<u;return r;}
// Encode all eleven graphs: G_J for J subset of 4 target labels, |J|>=2.
array<int,11> graphs(U s){array<int,11>g{};for(int c=0;c<5;c++)for(int d=c+1;d<5;d++)for(int j=0;j<11;j++)if(labelMask(c,s>>(16*c)&65535,jl[j])&labelMask(d,s>>(16*d)&65535,jl[j]))g[j]|=1<<edge[c][d];return g;}
bool valid(const array<int,11>&g){for(int j=0;j<11;j++)if(jk[j]==4?!bip[g[j]]:alpha[g[j]]<jk[j])return false;return true;}
// Allow arbitrary terminal injection label -> current color. This relaxation is invariant under S5.
bool target(U s){for(auto p:pms){bool ok=true;int seen=0;for(int j=0;j<4;j++){int c=p[j],v=0;for(int u=0;u<5;u++)if(get(s,u,c)>>j&1)v|=1<<u;if(seen&v){ok=false;break;}seen|=v;}if(ok)return true;}return false;}
U canon(U s){U z=s;for(auto p:pms){U t=0;for(int b=0;b<5;b++)for(int u=0;u<5;u++)if(u!=b)t|=U(get(s,u,b))<<(16*p[b]+4*slot[p[b]][p[u]]);z=min(z,t);}return z;}
vector<int> opts(U s,int c){int a[5][5];for(int u=0;u<5;u++)for(int b=0;b<5;b++)a[u][b]=get(s,u,b);vector<int> out;
 for(auto f:ru[c]){int v=0;for(int b=0;b<5;b++)if(b!=c){int x=0;for(int u=0;u<5;u++)if(f[u]!=b)x|=a[u][b];v|=x<<(4*slot[c][b]);}out.push_back(v);}
 sort(out.begin(),out.end());out.erase(unique(out.begin(),out.end()),out.end());vector<int> z;for(int x:out){bool ok=true;for(int y:z)if((x&y)==y){ok=false;break;}if(ok)z.push_back(x);}return z;}
int mcanon(int m){int z=m;for(auto p:p4)for(auto q:p4){int v=0;for(int a=0;a<4;a++)for(int c=0;c<4;c++)if(m>>(4*a+c)&1)v|=1<<(4*p[a]+q[c]);z=min(z,v);}return z;}
void print(U s){cout<<" cols";for(int c=0;c<5;c++)cout<<" "<<int(s>>(16*c)&65535);cout<<"\n";}
int run(int m,int maxsteps,size_t cap){unordered_set<U,Hash>S;int init=0;for(auto r:ru[0]){U s=0;for(int a=1;a<5;a++){int v=15^((m>>(4*(a-1)))&15);for(int b=0;b<5;b++)if(a!=b&&r[b]!=a)s|=U(v)<<(16*b+4*slot[b][a]);}if(valid(graphs(s))){S.insert(canon(s));init++;}}
 unordered_set<U,Hash>seen=S;cout<<"mask "<<m<<" initial "<<init<<" canonical "<<S.size()<<endl;
 for(int t=0;t<=maxsteps;t++){cerr<<"mask "<<m<<" layer "<<t<<" frontier "<<S.size()<<" visited "<<seen.size()<<endl;for(U s:S)if(target(s)){cout<<"mask "<<m<<" RELAXED TARGET "<<t<<" visited "<<seen.size();print(s);return 1;}if(S.empty()){cout<<"mask "<<m<<" NO TARGET ever visited "<<seen.size()<<endl;return 0;}if(seen.size()>cap){cout<<"mask "<<m<<" CAP visited "<<seen.size()<<endl;return -1;}
  unordered_set<U,Hash>raw;bool capped=false;uint64_t branches=0;
  for(U s:S){vector<int> O[5];for(int c=0;c<5;c++)O[c]=opts(s,c);int chosen[5]={};int chosenmask[5][11]={};function<void(int,array<int,11>,U)>dfs=[&](int c,array<int,11>g,U x){if(capped)return;if(c==5){raw.insert(x);branches++;if(raw.size()>cap*8)capped=true;return;}for(int v:O[c]){auto h=g;for(int l=0;l<11;l++){int vm=labelMask(c,v,jl[l]);chosenmask[c][l]=vm;for(int d=0;d<c;d++)if(vm&chosenmask[d][l])h[l]|=1<<edge[c][d];}if(!valid(h))continue;chosen[c]=v;dfs(c+1,h,x|(U(v)<<(16*c)));}};dfs(0,{},0);if(capped)break;}
  cerr<<"mask "<<m<<" raw "<<raw.size()<<" branches "<<branches<<endl;if(capped){cout<<"mask "<<m<<" CAP raw "<<raw.size()<<endl;return -1;}unordered_set<U,Hash>next;for(U x:raw){U y=canon(x);if(seen.insert(y).second)next.insert(y);}S.swap(next);
 }
 cout<<"mask "<<m<<" STEP CAP\n";return -1;
}
int main(int argc,char**argv){int maxsteps=20;size_t cap=200000;int k=0;for(int a=0;a<5;a++){int j=0;for(int b=0;b<5;b++)if(a!=b)slot[a][b]=j++;for(int b=a+1;b<5;b++)edge[a][b]=edge[b][a]=k++;}
 int j=0;for(int J=1;J<16;J++)if(__builtin_popcount((unsigned)J)>=2){jl[j]=J;jk[j++]=__builtin_popcount((unsigned)J);}assert(j==11);
 for(int g=0;g<1024;g++){bool ind[32];for(int s=0;s<32;s++){bool yes=true;for(int a=0;a<5;a++)for(int b=a+1;b<5;b++)if((s>>a&1)&&(s>>b&1)&&(g>>edge[a][b]&1))yes=false;ind[s]=yes;if(yes)alpha[g]=max(alpha[g],__builtin_popcount((unsigned)s));}for(int s=0;s<32;s++)if(ind[s]&&ind[31^s])bip[g]=true;}
 array<int,5>p{0,1,2,3,4};do{pms.push_back(p);}while(next_permutation(p.begin(),p.end()));array<int,4>q{0,1,2,3};do{p4.push_back(q);}while(next_permutation(q.begin(),q.end()));
 for(int c=0;c<5;c++){array<int,5>r;function<void(int)>rec=[&](int i){if(i==5){ru[c].push_back(r);return;}for(int b=0;b<5;b++)if(b!=i&&b!=c){r[i]=b;rec(i+1);}};rec(0);assert(ru[c].size()==324);}
 if(argc>1){for(int i=1;i<argc;i++)run(atoi(argv[i]),maxsteps,cap);return 0;}
 int reps=0; for(int m=0;m<65536;m++)if(__builtin_popcount((unsigned)m)<=3&&mcanon(m)==m){++reps;assert(run(m,maxsteps,cap)==0);} assert(reps==11); cout<<"all 11 mask shapes excluded: PASS\n";
}
