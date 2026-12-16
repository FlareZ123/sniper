#include <bits/stdc++.h>
using namespace std;
using ll=long long; using cd=complex<long double>;
struct Edge{int u,v,d;};
struct Path{uint64_t mask,verts;int d; vector<int> seq;};
int main(int argc,char**argv){int N=argc>1?atoi(argv[1]):100000,seed=argc>2?atoi(argv[2]):81212;mt19937_64 rng(seed);long long neg=0,onepol=0,multipol=0,evals=0;int maxpaths=0;for(int tt=0;tt<N;tt++){
 int n=4+rng()%6;vector<Edge>E;vector<vector<int>> adj(n);for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(rng()%100<55){adj[i].push_back(E.size());E.push_back({i,j,(int)(rng()%4)});}int m=E.size();vector<Path>P;vector<int> seq={0};function<void(int,uint64_t,uint64_t,int)>dfs=[&](int u,uint64_t mask,uint64_t verts,int d){if(u==n-1){P.push_back({mask,verts,d,seq});return;}for(auto e:adj[u]){auto z=E[e];seq.push_back(z.v);dfs(z.v,mask|(1ull<<e),verts|(1ull<<z.v),(d+z.d)%4);seq.pop_back();}};dfs(0,0,1,0);if(P.empty())continue;int ph=0;for(auto&p:P)ph|=1<<p.d;if(ph!=15)continue;
 auto adjacent=[&](Path&a,Path&b){auto V=a.verts&b.verts;int diff=0;int x=0,y=0;while(x+1<(int)a.seq.size()&&y+1<(int)b.seq.size()){int ox=x++,oy=y++;while(!(V>>a.seq[x]&1))x++;while(!(V>>b.seq[y]&1))y++;if(x-ox!=1||y-oy!=1){diff++;}if(diff>1)return false;}return diff==1;};
 vector<int> pol(P.size()); bool yes=false;int allpol=0;for(int i=0;i<(int)P.size();i++)if(P[i].d==0){for(int j=0;j<(int)P.size();j++)if(P[j].d%2&&adjacent(P[i],P[j]))pol[i]|=P[j].d==1?1:2;if(pol[i]==3){yes=true;break;}if(!pol[i]){cerr<<"unexpected no polarity\n";return 3;}allpol|=pol[i];}if(yes)continue;
 for(int i=0;i<(int)P.size();i++)if(pol[i])for(int j=i+1;j<(int)P.size();j++)if(pol[j]&&pol[i]!=pol[j]&&adjacent(P[i],P[j])){yes=true;break;}if(yes)continue;
 neg++;if(allpol==3)multipol++;else onepol++;maxpaths=max(maxpaths,(int)P.size());
 vector<int>w(m),v(P.size());
 for(int trial=0;trial<100;trial++){
   for(int e=0;e<m;e++)w[e]=(int)(rng()%7)-3;
   int lo=1000;for(int p=0;p<(int)P.size();p++){int z=0;for(auto b=P[p].mask;b;b&=b-1)z+=w[__builtin_ctzll(b)];v[p]=z;lo=min(lo,z);}
   using I=__int128_t;array<I,4> total{};vector<array<I,4>> used(m);for(int p=0;p<(int)P.size();p++){I z=(I)1<<(v[p]-lo);total[P[p].d]+=z;for(auto b=P[p].mask;b;b&=b-1)used[__builtin_ctzll(b)][P[p].d]+=z;}
   for(int e=0;e<m;e++){I ai=used[e][1]-used[e][3],ar=used[e][0]-used[e][2],bi=total[1]-total[3]-ai,br=total[0]-total[2]-ar;if(ai*bi<0){I det=ai*br-bi*ar;if((det>0)==(ai>0)&&det){cout<<"FOUND "<<tt<<" n="<<n<<" paths="<<P.size()<<" pol="<<allpol<<" e="<<e<<"\n";for(int k=0;k<m;k++)cout<<E[k].u<<" "<<E[k].v<<" "<<E[k].d<<" "<<w[k]<<"\n";for(int k=0;k<(int)P.size();k++){cout<<P[k].d<<" "<<pol[k]<<": ";for(int u:P[k].seq)cout<<u<<",";cout<<"\n";}return 0;}}evals++;}
 }
 if(tt%10000==0)cerr<<tt<<" neg "<<neg<<"\n";
}cout<<"negative graphs="<<neg<<" single="<<onepol<<" mixed="<<multipol<<" edge trials="<<evals<<" maxpaths="<<maxpaths<<"\n";
}
