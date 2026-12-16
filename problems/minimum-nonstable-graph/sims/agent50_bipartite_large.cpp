// Orbit-reduced bipartite census for sides 8 and 9; connected graphs only.
// Compile g++ -O3 -march=native -std=c++17 agent50_bipartite_large.cpp -o biplarge
// Run ./biplarge 8 20 16; ./biplarge 9 20 18
#define main tree_main
#include "agent50_tree_hurwitz.cpp"
#undef main
#include <functional>
int a,lim,lowN=13,highN=21,cnt[512],pc[512],pr[512],lb[512],bc[32][32];
using IDs=vector<int>; vector<array<uint16_t,512>> perms;vector<IDs> layer;
long long orbitcount=0,testedcover=0,failures=0,nodes[10]{},rejects[10]{};
void checkprofile(int b,int m){if(b<lowN-a||b>highN-a||m<a+b-1)return;
 ++orbitcount;
 unsigned adjB[9]{},adjA[21]{};int j=0;
 for(int s=1;s<(1<<a);s++)if(cnt[s]){unsigned bb=((1u<<cnt[s])-1u)<<j;for(int u=s;u;u&=u-1)adjB[__builtin_ctz(u)]|=bb;for(int i=0;i<cnt[s];i++)adjA[j++]=s;}
 assert(j==b);
 unsigned seenA=1,seenB=0,frontA=1;while(frontA){unsigned fB=0;for(unsigned u=frontA;u;u&=u-1)fB|=adjB[__builtin_ctz(u)];fB&=~seenB;seenB|=fB;frontA=0;for(unsigned u=fB;u;u&=u-1)frontA|=adjA[__builtin_ctz(u)];frontA&=~seenA;seenA|=frontA;}
 if(seenA!=(1u<<a)-1||seenB!=(1u<<b)-1)return;
 uint16_t uni[512]{};int hist[10][22]{};hist[0][b]=1;
 for(int s=1;s<(1<<a);s++){uni[s]=uni[pr[s]]|adjB[lb[s]];++hist[pc[s]][b-__builtin_popcount((unsigned)uni[s])];}
 Poly p;for(int k=0;k<=a;k++)for(int u=0;u<=b;u++)if(hist[k][u]){p.d=max(p.d,u+k);for(int i=0;i<=u;i++)p.c[i+k]+=int64_t(hist[k][u])*bc[u][i];}
 ++testedcover;Poly q=strip(p);if(!interval_pass(q)){++fallback;int r=exact(q);if(r!=1){++failures;cout<<"FAIL a="<<a<<" b="<<b<<" m="<<m<<" status="<<r<<" cnt=";for(int s=1;s<(1<<a);s++)cout<<cnt[s]<<",";cout<<" p=";printpoly(p);cout<<"\n"<<flush;}}
}
void layers(int d,int b,int m,const IDs& group);
void layerrec(int d,int i,int b,int m,const IDs& group,const array<array<uint64_t,2>,126>& pred){
 if(b>highN-a||m>lim||b+(lim-m)/d<lowN-a)return;
 auto& L=layer[d];
 if(i==(int)L.size()){
  ++nodes[d];if(group.size()==1){layers(d+1,b,m,group);return;}
  IDs stabilizer;stabilizer.reserve(group.size());for(int id:group){auto& p=perms[id];int cmp=0;for(int s:L){int t=cnt[p[s]];if(t!=cnt[s]){cmp=t<cnt[s]?-1:1;break;}}
   if(cmp<0){++rejects[d];return;}if(cmp==0)stabilizer.push_back(id);
  }
  layers(d+1,b,m,stabilizer);return;
 }
 int s=L[i],lo=0;for(int w=0;w<2;w++)for(uint64_t u=pred[i][w];u;u&=u-1){int j=64*w+__builtin_ctzll(u);lo=max(lo,cnt[L[j]]);}
 int mx=min((lim-m)/d,highN-a-b);for(int v=lo;v<=mx;v++){cnt[s]=v;layerrec(d,i+1,b+v,m+v*d,group,pred);}cnt[s]=0;
}
void layers(int d,int b,int m,const IDs& group){if(d>a||lim-m<d){checkprofile(b,m);return;}
 if(b+(lim-m)/d<lowN-a)return;
 array<array<uint64_t,2>,126> pred{};if(group.size()>1){int pos[512]{};for(int j=0;j<(int)layer[d].size();j++)pos[layer[d][j]]=j;for(int id:group){auto&p=perms[id];for(int i=0;i<(int)layer[d].size();i++){int s=layer[d][i];if(p[s]!=s){int j=pos[p[s]];assert(j>i);pred[j][i/64]|=1ull<<(i%64);break;}}}}
 layerrec(d,0,b,m,group,pred);
}
void singles(int i,int lo,int b){if(i==a){IDs group;for(int id=0;id<(int)perms.size();id++){bool ok=true;for(int j=0;j<a;j++)if(cnt[1<<j]!=cnt[perms[id][1<<j]]){ok=false;break;}if(ok)group.push_back(id);}layers(2,b,b,group);return;}int mx=min((lim-b)/(a-i),highN-a-b);for(int j=lo;j<=mx;j++){cnt[1<<i]=j;singles(i+1,j,b+j);}cnt[1<<i]=0;}
int main(int argc,char**argv){
 static_assert(numeric_limits<double>::is_iec559&&sizeof(double)==8);assert(fegetround()==FE_TONEAREST);
 assert(argc>=3);a=atoi(argv[1]);lim=atoi(argv[2]);if(argc>=4)lowN=atoi(argv[3]);if(argc>=5)highN=atoi(argv[4]);assert(8<=a&&a<=9&&lim<=20&&2*a<=lowN&&lowN<=highN&&highN<=21);
 layer.resize(a+1);for(int s=0;s<(1<<a);s++){pc[s]=__builtin_popcount(s);if(s){pr[s]=s&(s-1);lb[s]=__builtin_ctz(s);}layer[pc[s]].push_back(s);}
 for(int n=0;n<32;n++){bc[n][0]=bc[n][n]=1;for(int j=1;j<n;j++)bc[n][j]=bc[n-1][j-1]+bc[n-1][j];}
 vector<int> p(a);iota(p.begin(),p.end(),0);do{array<uint16_t,512> z{};for(int s=1;s<(1<<a);s++){int b=__builtin_ctz(s);z[s]=z[s^(1<<b)]|(1<<p[b]);}perms.push_back(z);}while(next_permutation(p.begin(),p.end()));
 auto t=chrono::steady_clock::now();singles(0,0,0);
 cerr<<"BIPARTITE a="<<a<<" lim="<<lim<<" orbits="<<orbitcount<<" connected="<<testedcover<<" fallback="<<fallback<<" fail="<<failures<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<"\n";
 for(int d=2;d<=a;d++)cerr<<"layer "<<d<<" nodes="<<nodes[d]<<" rejects="<<rejects[d]<<"\n";return failures?1:0;
}
