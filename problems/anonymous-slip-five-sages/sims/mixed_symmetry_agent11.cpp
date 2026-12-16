// Exact checks of the four Klein-four cases. Mode 4 is the cyclic trivial-action witness.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
using View=array<int,3>; using Seat=array<int,5>; using Tab=array<int,3>; using Cstr=vector<pair<int,Tab>>;
array<Seat,4> rel; int rev[4];
View act(View x,int k){for(int &a:x)if(a!=5)a=rel[k][a];if(rev[k])reverse(x.begin(),x.end());return x;}
int flip[4],w[]={1,6,36};
pair<View,int> canon(View x){pair<View,int> best={x,0};for(int k=0;k<4;k++){auto y=act(x,k);if(y<best.first)best={y,flip[k]};}return best;}
vector<Cstr> constraints; int nv; long long nodes=0,fail=0;vector<int> model;
bool dfs(vector<int> dom){nodes++;while(true){bool changed=false;for(auto &cs:constraints){int count=0,unk=0,vi=-1;Tab vtab{};for(auto [i,t]:cs){int m=dom[i],a=__builtin_ctz(m);bool fixed=true;for(int b=a+1;b<3;b++)if((m&(1<<b))&&t[b]!=t[a])fixed=false;if(fixed)count+=t[a];else{unk++;vi=i;vtab=t;}}
 if(!unk){if(!count){fail++;return false;}}
 else if(unk==1){int m=dom[vi];for(int c=0;c<3;c++)if((m&(1<<c))&&count+vtab[c]==0)m&=~(1<<c);if(!m){fail++;return false;}if(m!=dom[vi]){dom[vi]=m;changed=true;}}
 }if(!changed)break;}
 int best=-1,bscore=-1,bd=4;vector<int> score(nv);for(auto&cs:constraints){int unk=0;for(auto [i,t]:cs)if(__builtin_popcount(dom[i])>1)unk++;if(unk>1){int w=1<<(max(0,8-unk));for(auto [i,t]:cs)if(__builtin_popcount(dom[i])>1)score[i]+=w;}}
 for(int i=0;i<nv;i++){int d=__builtin_popcount(dom[i]);if(d>1&&(d<bd||(d==bd&&score[i]>bscore))){best=i;bscore=score[i];bd=d;}}
 if(best<0){model=dom;return true;}for(int c=0;c<3;c++)if(dom[best]&(1<<c)){auto nd=dom;nd[best]=1<<c;if(dfs(nd))return true;}return false;
}
int main(int argc,char**argv){assert(argc==2);int mode=atoi(argv[1]);assert(mode>=0&&mode<6);const Seat e={0,1,2,3,4},g={1,0,3,2,4};
 if(mode<4){Seat h=e;if(mode==2)h={1,0,2,3,4};if(mode==3)h={2,3,0,1,4};Seat gh;for(int a=0;a<5;a++)gh[a]=g[h[a]];rel={e,g,h,gh};rev[0]=rev[1]=0;rev[2]=rev[3]=1;flip[0]=0;flip[1]=(mode==1);flip[2]=(mode!=1);flip[3]=flip[1]^flip[2];}
 else {Seat h={2,3,1,0,4};Seat h2,h3;for(int a=0;a<5;a++){h2[a]=h[h[a]];h3[a]=h[h2[a]];}assert(h2==g);rel={e,h,h2,h3};rev[0]=rev[2]=0;rev[1]=rev[3]=1;flip[0]=flip[2]=0;flip[1]=flip[3]=(mode==5);}
 map<View,int> id;vector<array<View,5>> raw;vector<array<pair<int,int>,5>> cv;Seat p={0,1,2,3,4};do{array<View,5>a;array<pair<int,int>,5>b;for(int j=0;j<5;j++){a[j]={j?p[j-1]:5,p[j],j<4?p[j+1]:5};auto [v,f]=canon(a[j]);if(!id.count(v)){int k=id.size();id[v]=k;}b[j]={id[v],f};}raw.push_back(a);cv.push_back(b);}while(next_permutation(p.begin(),p.end()));nv=id.size();set<Cstr> C;
 int pairs=0;for(int i=0;i<120;i++)for(int j=i+1;j<120;j++){bool same=false;for(auto x:raw[i])for(auto y:raw[j])same|=x==y;if(!same)continue;pairs++;map<int,Tab> c;for(auto[x,f]:cv[i])for(int a=0;a<3;a++)c[x][a]+=w[f&&a<2?1-a:a];for(auto[x,f]:cv[j])for(int a=0;a<3;a++)c[x][a]-=w[f&&a<2?1-a:a];Cstr a;for(auto [i,t]:c)if(t!=Tab{})a.push_back({i,t});if(a.empty()){assert(mode==4);cout<<"immediate contradiction\n";return 0;}Cstr b=a;for(auto&x:b)for(auto&k:x.second)k=-k;C.insert(min(a,b));}constraints.assign(C.begin(),C.end());vector<int> dom(nv,7);int fixed=0;for(auto [v,i]:id){for(int k=1;k<4;k++)if(act(v,k)==v&&flip[k])dom[i]=4;if(dom[i]==4)fixed++;}assert(pairs==1260);for(int i=0;i<nv;i++)if(dom[i]==7){dom[i]=5;break;}
 cout<<nv<<" variables, "<<fixed<<" fixed, "<<constraints.size()<<" constraints\n"<<flush;bool sat=dfs(dom);cout<<(sat?"SAT":"UNSAT")<<" nodes "<<nodes<<" fail "<<fail<<"\n";if(mode<4){const int N[]={26,26,28,27},F[]={2,2,6,4},C[]={580,746,580,580};const long long D[]={64626,92928,10725,1},L[]={36503,53642,6427,1};assert(!sat&&nv==N[mode]&&fixed==F[mode]&&constraints.size()==C[mode]&&nodes==D[mode]&&fail==L[mode]);}if(sat){for(auto [v,i]:id)cout<<v[0]<<" "<<v[1]<<" "<<v[2]<<" "<<__builtin_ctz(model[i])<<"\n";}}
