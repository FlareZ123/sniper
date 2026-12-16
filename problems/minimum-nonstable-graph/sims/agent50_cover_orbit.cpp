// Exhaustive independence-polynomial stability census for small vertex covers.
// Compile: g++ -O3 -std=c++17 agent50_cover_orbit.cpp -o cover
// Run: ./cover 5 20 10 5 12; ./cover 5 20 10 13 21
#define main tree_main
#include "agent50_tree_hurwitz.cpp"
#undef main
#include <functional>
int a,lim,induced,lowN=13,highN=21,cnt[128],pc[128],bc[32][32];
using IDs=vector<int>; vector<array<int,128>> perms;vector<IDs> layer;
long long testedcover=0,profiles=0,failures=0,nodes[8]{},rejects[8]{};
struct Cov{unsigned F;IDs S;};vector<vector<Cov>> covers;vector<pair<int,int>> pairs;
void checkprofile(int b,int m){if(b<lowN-a||b>highN-a)return;
 int min_e=max(0,a+b-1-m),max_e=min(induced,lim-m);if(min_e>max_e)return;++profiles;
 int z[128];copy(cnt,cnt+(1<<a),z);
 for(int bit=0;bit<a;bit++)for(int s=0;s<(1<<a);s++)if(s>>bit&1)z[s]+=z[s^(1<<bit)];
 for(int e=min_e;e<=max_e;e++)for(auto&f:covers[e]){
  Poly p;for(int s:f.S){int u=z[((1<<a)-1)^s],k=pc[s];p.d=max(p.d,u+k);for(int j=0;j<=u;j++)p.c[j+k]+=bc[u][j];}
  ++testedcover;Poly q=strip(p);if(!interval_pass(q)){++fallback;int r=exact(q);if(r!=1){++failures;cout<<"FAIL a="<<a<<" b="<<b<<" m="<<m+e<<" F="<<f.F<<" status="<<r<<" cnt=";for(int s=1;s<(1<<a);s++)cout<<cnt[s]<<",";cout<<" p=";printpoly(p);cout<<"\n"<<flush;}}
 }
}
void layers(int d,int b,int m,const IDs& group);
void layerrec(int d,int i,int b,int m,const IDs& group,const array<uint64_t,40>& pred){
 if(b>highN-a||m>lim||b+(lim-m)/d<lowN-a)return;
 auto& L=layer[d];
 if(i==(int)L.size()){
  ++nodes[d];if(group.size()==1){layers(d+1,b,m,group);return;}
  IDs stabilizer;stabilizer.reserve(group.size());for(int id:group){auto& p=perms[id];int cmp=0;for(int s:L){int t=cnt[p[s]];if(t!=cnt[s]){cmp=t<cnt[s]?-1:1;break;}}
   if(cmp<0){++rejects[d];return;}if(cmp==0)stabilizer.push_back(id);
  }
  layers(d+1,b,m,stabilizer);return;
 }
 int s=L[i],lo=0;for(uint64_t u=pred[i];u;u&=u-1){int j=__builtin_ctzll(u);lo=max(lo,cnt[L[j]]);}
 int mx=min((lim-m)/d,highN-a-b);for(int v=lo;v<=mx;v++){cnt[s]=v;layerrec(d,i+1,b+v,m+v*d,group,pred);}cnt[s]=0;
}
void layers(int d,int b,int m,const IDs& group){if(d>a||lim-m<d){checkprofile(b,m);return;}
 if(b+(lim-m)/d<lowN-a)return;
 array<uint64_t,40> pred{};if(group.size()>1){int pos[128]{};for(int j=0;j<(int)layer[d].size();j++)pos[layer[d][j]]=j;for(int id:group){auto&p=perms[id];for(int i=0;i<(int)layer[d].size();i++){int s=layer[d][i];if(p[s]!=s){int j=pos[p[s]];assert(j>i);pred[j]|=1ull<<i;break;}}}}
 layerrec(d,0,b,m,group,pred);
}
void singles(int i,int lo,int b){if(i==a){IDs group;for(int id=0;id<(int)perms.size();id++){bool ok=true;for(int j=0;j<a;j++)if(cnt[1<<j]!=cnt[perms[id][1<<j]]){ok=false;break;}if(ok)group.push_back(id);}layers(2,b,b,group);return;}int mx=min((lim-b)/(a-i),highN-a-b);for(int j=lo;j<=mx;j++){cnt[1<<i]=j;singles(i+1,j,b+j);}cnt[1<<i]=0;}
int main(int argc,char**argv){
 static_assert(numeric_limits<double>::is_iec559&&sizeof(double)==8);assert(fegetround()==FE_TONEAREST);
 assert(argc>=4);a=atoi(argv[1]);lim=atoi(argv[2]);induced=atoi(argv[3]);if(argc>=5)lowN=atoi(argv[4]);if(argc>=6)highN=atoi(argv[5]);assert(1<=a&&a<=5&&lim<=20&&a<=lowN&&lowN<=highN&&highN<=21);
 layer.resize(a+1);for(int s=0;s<(1<<a);s++){pc[s]=__builtin_popcount(s);layer[pc[s]].push_back(s);}
 for(int n=0;n<32;n++){bc[n][0]=bc[n][n]=1;for(int j=1;j<n;j++)bc[n][j]=bc[n-1][j-1]+bc[n-1][j];}
 vector<int> p(a);iota(p.begin(),p.end(),0);do{array<int,128> z{};for(int s=1;s<(1<<a);s++){int b=__builtin_ctz(s);z[s]=z[s^(1<<b)]|(1<<p[b]);}perms.push_back(z);}while(next_permutation(p.begin(),p.end()));
 for(int i=0;i<a;i++)for(int j=i+1;j<a;j++)pairs.push_back({i,j});induced=min(induced,(int)pairs.size());covers.resize(induced+1);
 for(unsigned f=0;f<(1u<<pairs.size());f++)if(__builtin_popcount(f)<=induced){Cov c{f,{}};for(int s=0;s<(1<<a);s++){bool ok=true;for(int j=0;j<(int)pairs.size();j++)if(f>>j&1){auto [u,v]=pairs[j];if((s>>u&1)&&(s>>v&1)){ok=false;break;}}if(ok)c.S.push_back(s);}covers[__builtin_popcount(f)].push_back(c);}
 auto t=chrono::steady_clock::now();singles(0,0,0);
 cerr<<"ORBIT COVER a="<<a<<" lim="<<lim<<" induced="<<induced<<" profiles="<<profiles<<" tested="<<testedcover<<" fallback="<<fallback<<" fail="<<failures<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<"\n";
 for(int d=2;d<=a;d++)cerr<<"layer "<<d<<" nodes="<<nodes[d]<<" rejects="<<rejects[d]<<"\n";return failures?1:0;
}
